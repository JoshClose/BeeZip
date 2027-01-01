; Installer hooks for Tauri's NSIS template (docs/M3.md §5.5, M4 §9): put $INSTDIR\bin, which
; holds beezip.exe, on the user's PATH and add BeeZip to Explorer's menu and its preview pane
; (docs/M16.md §4.1), register BeeZip for Windows' Default apps, and on uninstall take them away
; again. `cargo xtask dist` defines BEEZIP_SHELL_DLL and BEEZIP_PREVIEW_DLL, this version's menu
; and preview DLLs, BEEZIP_REGISTERED_APP and BEEZIP_CAPABILITIES, BEEZIP_ARCH (the installer's
; architecture, x64 or arm64), and BEEZIP_DESCRIPTION and BEEZIP_X64_ON_ARM in each of the
; installer's languages, from locales/<tag>/setup.ftl (docs/M19.md §4).
;
; PowerShell edits PATH rather than NSIS, whose strings hold 1 024 characters in its default
; build: a longer PATH would be cut. The script reads the value unexpanded (so %USERPROFILE%
; and the like survive) and writes it back as REG_EXPAND_SZ. It keeps empty segments, so a
; trailing `;` survives and uninstalling gives back exactly the PATH there was. Deleting a
; variable that doesn't exist then makes .NET broadcast WM_SETTINGCHANGE, so new shells see it.
;
; The folder reaches the script through the BEEZIP_BIN environment variable, so no path needs
; quoting. In NSIS strings `$$` is a literal `$`; the script has no double quotes.

; The x64 installer on a PC with an ARM processor (docs/M20.md §3.3): BeeZip runs there,
; emulated, but Explorer is ARM64 and can't load x64 DLLs, so BeeZip's menu and the preview pane
; wouldn't appear. Before the first page it says so and asks whether to install the x64 version
; anyway; No closes the installer, as Cancel does. MUI2 calls MUI_CUSTOMFUNCTION_GUIINIT from
; .onGUIInit, after Tauri's .onInit has picked the language and before any page. A silent install
; (/S) never gets there, and goes on; nor does a passive one (/P, as Tauri's updater runs it, with
; /UPDATE): an old x64 copy updating itself goes on, and its next update moves it to ARM64
; (update.rs). The Var for those modes comes after this file, so the command line is read here.
; ${IsNativeARM64} is x64.nsh's, which Tauri's template includes first: the native machine, from
; IsWow64Process2, since the installer itself runs as x86 on both.
!if "${BEEZIP_ARCH}" == "x64"
  !define MUI_CUSTOMFUNCTION_GUIINIT BeeZipX64OnArm
  Function BeeZipX64OnArm
    ${IfNot} ${IsNativeARM64}
      Return
    ${EndIf}
    Push $R0
    ClearErrors
    ${GetOptions} $CMDLINE "/P" $R0
    ${IfNot} ${Errors}
      Pop $R0
      Return
    ${EndIf}
    ClearErrors
    ${GetOptions} $CMDLINE "/UPDATE" $R0
    ${IfNot} ${Errors}
      Pop $R0
      Return
    ${EndIf}
    Pop $R0
    MessageBox MB_YESNO|MB_ICONEXCLAMATION "$(BEEZIP_X64_ON_ARM)" /SD IDYES IDYES beezip_x64_on_arm_go_on
    ; NSIS's exit code for an install the user cancelled.
    SetErrorLevel 1
    Quit
    beezip_x64_on_arm_go_on:
  FunctionEnd
!endif

!macro NSIS_HOOK_POSTINSTALL
  System::Call 'Kernel32::SetEnvironmentVariable(t "BEEZIP_BIN", t "$INSTDIR\bin")'
  nsExec::ExecToLog `powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "$$d = $$env:BEEZIP_BIN.TrimEnd('\'); $$k = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey('Environment'); $$p = [string]$$k.GetValue('Path', '', 'DoNotExpandEnvironmentNames'); $$parts = [System.Collections.Generic.List[string]]$$p.Split(';'); if (-not ($$parts | Where-Object { $$_.TrimEnd('\') -eq $$d })) { if ($$parts[$$parts.Count - 1] -eq '') { $$parts.Insert($$parts.Count - 1, $$d) } else { $$parts.Add($$d) }; $$k.SetValue('Path', ($$parts -join ';'), 'ExpandString'); [Environment]::SetEnvironmentVariable('BEEZIP_PATH_REFRESH', $$null, 'User') }"`
  Pop $0
  ; Explorer's menu, for this user (docs/M4.md §5.3): on Windows 11, its own menu when this
  ; installer carries the signed package (`xtask dist --sign-dev`) and Windows trusts its
  ; certificate, and otherwise the classic menu. Then the preview pane's handler, on each type
  ; below whose preview isn't another app's, unless `[shell] preview` is off. It also deletes the
  ; DLLs an older version left, or has Windows delete them at the next sign-in while Explorer or
  ; the preview host still holds them (§5.6).
  nsExec::ExecToLog `"$INSTDIR\bin\beezip.exe" shell install --dll "$INSTDIR\${BEEZIP_SHELL_DLL}" --preview-dll "$INSTDIR\${BEEZIP_PREVIEW_DLL}" --app "$INSTDIR\BeeZip.exe"`
  Pop $0
  ; Each file type's own icon, which `cargo xtask dist` renders into filetypes\ (BEEZIP_FILE_ICON).
  !insertmacro BEEZIP_FOR_EACH_ASSOCIATION BEEZIP_FILE_ICON
  ; BeeZip's capabilities, for this user (pre-1.0 item 9): with them, Windows 11's Settings has a
  ; page for BeeZip, ms-settings:defaultapps?registeredAppUser=BeeZip, where each type is chosen,
  ; and the app's Choose BeeZip button opens it. HKCU whatever SHCTX is, since that page reads the
  ; current user's. The file types are written anew, so an upgrade's list replaces the last one.
  ; `cargo xtask dist` defines the name and the key, from beezip_commands::associations.
  WriteRegStr HKCU "${BEEZIP_CAPABILITIES}" "ApplicationName" "BeeZip"
  WriteRegStr HKCU "${BEEZIP_CAPABILITIES}" "ApplicationDescription" "$(BEEZIP_DESCRIPTION)"
  WriteRegStr HKCU "${BEEZIP_CAPABILITIES}" "ApplicationIcon" `"$INSTDIR\BeeZip.exe",0`
  DeleteRegKey HKCU "${BEEZIP_CAPABILITIES}\FileAssociations"
  !insertmacro BEEZIP_FOR_EACH_ASSOCIATION BEEZIP_CAPABILITY
  WriteRegStr HKCU "Software\RegisteredApplications" "${BEEZIP_REGISTERED_APP}" "${BEEZIP_CAPABILITIES}"
  ; Then Explorer is told the associations changed, so it draws the icons without a restart.
  System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
!macroend

; One file type among BeeZip's capabilities: its extension, and the class Tauri's APP_ASSOCIATE
; made for it.
!macro BEEZIP_CAPABILITY EXT FILECLASS
  WriteRegStr HKCU "${BEEZIP_CAPABILITIES}\FileAssociations" ".${EXT}" "${FILECLASS}"
!macroend

; Tauri's APP_ASSOCIATE gives every file type BeeZip.exe's own icon; this gives each its icon in
; filetypes\, a page labelled with its extension. Uninstalling deletes the class, icon and all.
!macro BEEZIP_FILE_ICON EXT FILECLASS
  WriteRegStr SHCTX "Software\Classes\${FILECLASS}\DefaultIcon" "" `"$INSTDIR\filetypes\${EXT}.ico",0`
!macroend

; File associations. On uninstall, Tauri's APP_UNASSOCIATE writes back the default it saved at
; install time, even when that was nothing, and leaves its `_backup` value: the empty default then
; hides the machine-wide handler (Windows' own ArchiveFolder). And if another app has taken an
; extension since, it puts the stale value back over it. So before it runs, the backup becomes
; what the extension has now, when that isn't BeeZip; and afterwards the backup value goes, as
; does a default that is empty or still BeeZip's, and a key that is then empty.
; `cargo xtask dist` appends BEEZIP_FOR_EACH_ASSOCIATION, generated from formats.list.

!macro BEEZIP_KEEP_CURRENT EXT FILECLASS
  ReadRegStr $R0 SHCTX "Software\Classes\.${EXT}" ""
  StrCmp $R0 "${FILECLASS}" +2 0
  WriteRegStr SHCTX "Software\Classes\.${EXT}" "${FILECLASS}_backup" "$R0"
!macroend

; An upgrade runs APP_ASSOCIATE again, which saves the current default as the backup: by then
; BeeZip's own, so the default from before BeeZip was lost (M3 #51). Before it runs, each
; extension whose default is still BeeZip's gets its saved backup back as the default, for
; APP_ASSOCIATE to save again.
!macro BEEZIP_RESTORE_BACKUP EXT FILECLASS
  ReadRegStr $R0 SHCTX "Software\Classes\.${EXT}" ""
  StrCmp $R0 "${FILECLASS}" 0 +3
  ReadRegStr $R1 SHCTX "Software\Classes\.${EXT}" "${FILECLASS}_backup"
  WriteRegStr SHCTX "Software\Classes\.${EXT}" "" "$R1"
!macroend

; A running CLI (docs/M6.md §9.3): a `beezip mcp` server, which Claude Desktop starts, or a long
; CLI job holds bin\beezip.exe open, and Tauri's CheckIfAppIsRunning looks only at BeeZip.exe, so
; copying the new CLI would fail. A running exe can't be replaced or deleted, but it can be moved
; within its volume: it goes to %TEMP% (on the volume of %LOCALAPPDATA%, as M4 does with the
; menu's DLL), and an HKCU RunOnce value deletes it at the next sign-in. The process keeps
; running from there until its client restarts it.
; On install (COPY_BACK 1) an unlocked copy is put back at once, so an install cancelled later
; (CheckIfAppIsRunning's question comes after this hook) still leaves a working CLI; the
; installer then overwrites the copy. On uninstall (COPY_BACK 0) it just goes, so the install
; folder can too.
!macro BEEZIP_MOVE_LOCKED_CLI COPY_BACK
  IfFileExists "$INSTDIR\bin\beezip.exe" 0 beezip_cli_done_${COPY_BACK}
  ClearErrors
  FileOpen $R0 "$INSTDIR\bin\beezip.exe" a
  IfErrors beezip_cli_locked_${COPY_BACK}
  FileClose $R0
  Goto beezip_cli_done_${COPY_BACK}
  beezip_cli_locked_${COPY_BACK}:
  System::Call 'kernel32::GetTickCount() i .R0'
  StrCpy $R1 "$TEMP\BeeZip-cli-$R0.exe"
  ClearErrors
  Rename "$INSTDIR\bin\beezip.exe" "$R1"
  ; Not moved (another volume?): the copy fails as it did before.
  IfErrors beezip_cli_done_${COPY_BACK}
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\RunOnce" "BeeZip-cli-$R0" `cmd.exe /d /c del /f /q "$R1"`
  !if ${COPY_BACK} == 1
    CopyFiles /SILENT "$R1" "$INSTDIR\bin\beezip.exe"
  !endif
  beezip_cli_done_${COPY_BACK}:
!macroend

; Someone else with BeeZip.exe open: Explorer reading its icon, or a virus scanner. Right after
; these hooks, Tauri's CheckIfAppIsRunning asks Restart Manager who has it open, and takes anyone
; for a running BeeZip: a silent install or uninstall closes them (Explorer too), and when it
; can't, as with a service, it aborts before it copies or deletes anything; one with a window asks
; whether to close BeeZip, which isn't running. They let go in a moment, so wait for that, up to
; 10 s. A running BeeZip isn't waited for: the check is there for it. Restart Manager names it by
; its exe's description, the product's name.
; RM_PROCESS_INFO is 668 bytes, in x86 as in x64: the process's id and start time (12), its name
; (256 WCHARs), its service's name (64 WCHARs), and four 32-bit values. Past 16 of them RmGetList
; answers ERROR_MORE_DATA, which counts as someone else.
!macro BEEZIP_WAIT_FOR_OTHERS WHERE
  IfFileExists "$INSTDIR\${MAINBINARYNAME}.exe" 0 beezip_others_done_${WHERE}
  System::Call 'kernel32::GetTickCount() i .R5'
  beezip_others_look_${WHERE}:
  StrCpy $R4 0
  !insertmacro RestartManager_StartSession $R0
  ${If} $R0 != ""
    !insertmacro RestartManager_RegisterFile $R0 "$INSTDIR\${MAINBINARYNAME}.exe"
    ${If} $0 = 0
      System::Alloc 10688 ; 16 * 668
      Pop $R1
      System::Call 'RSTRTMGR::RmGetList(i R0, *i .r1, *i 16 r2, p R1, *i .r3) i .r0'
      ${If} $0 = 234 ; ERROR_MORE_DATA
        StrCpy $R4 1
      ${ElseIf} $0 = 0
        StrCpy $R2 $R1
        ${While} $2 > 0
          System::Call '*$R2(i, i, i, &w256 .R3)'
          ${If} $R3 != "${PRODUCTNAME}"
            StrCpy $R4 1
          ${EndIf}
          IntPtrOp $R2 $R2 + 668
          IntOp $2 $2 - 1
        ${EndWhile}
      ${EndIf}
      System::Free $R1
    ${EndIf}
    !insertmacro RestartManager_EndSession $R0
  ${EndIf}
  ${If} $R4 = 1
    System::Call 'kernel32::GetTickCount() i .R3'
    IntOp $R3 $R3 - $R5
    ${If} $R3 < 10000
      Sleep 250
      Goto beezip_others_look_${WHERE}
    ${EndIf}
  ${EndIf}
  beezip_others_done_${WHERE}:
!macroend

!macro NSIS_HOOK_PREINSTALL
  !insertmacro BEEZIP_FOR_EACH_ASSOCIATION BEEZIP_RESTORE_BACKUP
  !insertmacro BEEZIP_MOVE_LOCKED_CLI 1
  !insertmacro BEEZIP_WAIT_FOR_OTHERS install
!macroend

!macro BEEZIP_CLEAN_UP EXT FILECLASS
  DeleteRegValue SHCTX "Software\Classes\.${EXT}" "${FILECLASS}_backup"
  ReadRegStr $R0 SHCTX "Software\Classes\.${EXT}" ""
  StrCmp $R0 "" +2 0
  StrCmp $R0 "${FILECLASS}" 0 +2
  DeleteRegValue SHCTX "Software\Classes\.${EXT}" ""
  DeleteRegKey /ifempty SHCTX "Software\Classes\.${EXT}"
!macroend

!macro NSIS_HOOK_POSTUNINSTALL
  !insertmacro BEEZIP_FOR_EACH_ASSOCIATION BEEZIP_CLEAN_UP
  ; BeeZip's capabilities, and the keys above them when nothing else is left in them.
  DeleteRegValue HKCU "Software\RegisteredApplications" "${BEEZIP_REGISTERED_APP}"
  DeleteRegKey /ifempty HKCU "Software\RegisteredApplications"
  DeleteRegKey HKCU "${BEEZIP_CAPABILITIES}"
  DeleteRegKey /ifempty HKCU "Software\BeeZip"
  System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  ; The menu and the preview go first, while beezip.exe is still there. A DLL Explorer or the
  ; preview host holds is moved out of $INSTDIR, so the folder can go. It takes each type's
  ; ShellEx key with it, so BEEZIP_CLEAN_UP finds the type's key empty once its default goes.
  nsExec::ExecToLog `"$INSTDIR\bin\beezip.exe" shell uninstall`
  Pop $0
  !insertmacro BEEZIP_MOVE_LOCKED_CLI 0
  !insertmacro BEEZIP_FOR_EACH_ASSOCIATION BEEZIP_KEEP_CURRENT
  System::Call 'Kernel32::SetEnvironmentVariable(t "BEEZIP_BIN", t "$INSTDIR\bin")'
  nsExec::ExecToLog `powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "$$d = $$env:BEEZIP_BIN.TrimEnd('\'); $$k = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment', $$true); if ($$k) { $$p = [string]$$k.GetValue('Path', '', 'DoNotExpandEnvironmentNames'); $$all = $$p.Split(';'); $$parts = @($$all | Where-Object { $$_.TrimEnd('\') -ne $$d }); if ($$parts.Count -ne $$all.Count) { $$k.SetValue('Path', ($$parts -join ';'), 'ExpandString'); [Environment]::SetEnvironmentVariable('BEEZIP_PATH_REFRESH', $$null, 'User') } }"`
  Pop $0
  ; Last, so nothing comes between the wait and Tauri's check.
  !insertmacro BEEZIP_WAIT_FOR_OTHERS uninstall
!macroend
