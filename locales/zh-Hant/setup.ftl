# BeeZip's installer and packages, in Traditional Chinese (zh-Hant).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# CONTRIBUTING.md says how to translate it. The installer's own buttons and
# pages are NSIS's and Tauri's, in their own translations.

## What Windows, macOS and Linux show of BeeZip outside its windows: Windows' Settings (Default
## apps), the Microsoft Store package, and Linux's app menus and file managers.

# What BeeZip does, in a few words.
setup-description = 開啟、解壓縮及建立壓縮檔
# Linux's name for the kind of app BeeZip is.
setup-generic-name = 壓縮檔管理員
# Words people search Linux's app menus with, each followed by ";". Keep zip, 7z, rar and tar.
setup-keywords = 壓縮檔;封存;zip;7z;rar;tar;解壓縮;解壓;壓縮;
# A file type Linux doesn't know yet: a comic book in an ACE archive (.cba).
setup-type-cba = 漫畫壓縮檔（ACE 容器）

## Windows' installer.

# The x64 installer asks this before its first page, on a PC with an ARM processor (Snapdragon X
# and the like), where BeeZip's x64 version runs but Explorer can't load its menu or its preview
# pane. Yes installs the x64 version anyway; No closes the installer. "x64" and "ARM64" are the
# names on BeeZip's downloads: keep them as they are.
setup-x64-on-arm =
    這部電腦使用以 ARM 為基礎的處理器。若要使用檔案總管右鍵功能表中的 BeeZip 項目及其預覽窗格，請改用 BeeZip 的 ARM64 安裝程式。

    仍要安裝 x64 版本嗎？
