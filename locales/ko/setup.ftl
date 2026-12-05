# BeeZip's installer and packages, in Korean (ko).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# CONTRIBUTING.md says how to translate it. The installer's own buttons and
# pages are NSIS's and Tauri's, in their own translations.

## What Windows, macOS and Linux show of BeeZip outside its windows: Windows' Settings (Default
## apps), the Microsoft Store package, and Linux's app menus and file managers.

# What BeeZip does, in a few words.
setup-description = 압축 파일 열기, 압축 풀기 및 만들기
# Linux's name for the kind of app BeeZip is.
setup-generic-name = 압축 관리자
# Words people search Linux's app menus with, each followed by ";". Keep zip, 7z, rar and tar.
setup-keywords = 압축;압축 파일;압축 풀기;압축 해제;아카이브;zip;7z;rar;tar;
# A file type Linux doesn't know yet: a comic book in an ACE archive (.cba).
setup-type-cba = 만화책 압축 파일(ACE 컨테이너)

## Windows' installer.

# The x64 installer asks this before its first page, on a PC with an ARM processor (Snapdragon X
# and the like), where BeeZip's x64 version runs but Explorer can't load its menu or its preview
# pane. Yes installs the x64 version anyway; No closes the installer. "x64" and "ARM64" are the
# names on BeeZip's downloads: keep them as they are.
setup-x64-on-arm =
    이 PC에는 ARM 기반 프로세서가 있습니다. 파일 탐색기의 오른쪽 클릭 메뉴에 있는 BeeZip 항목과 BeeZip 미리 보기 창을 사용하려면 BeeZip의 ARM64용 설치 프로그램을 사용하세요.

    그래도 x64 버전을 설치하시겠습니까?
