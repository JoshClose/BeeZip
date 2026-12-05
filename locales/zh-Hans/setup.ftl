# BeeZip's installer and packages, in Simplified Chinese (zh-Hans).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# CONTRIBUTING.md says how to translate it. The installer's own buttons and
# pages are NSIS's and Tauri's, in their own translations.

## What Windows, macOS and Linux show of BeeZip outside its windows: Windows' Settings (Default
## apps), the Microsoft Store package, and Linux's app menus and file managers.

# What BeeZip does, in a few words.
setup-description = 打开、解压缩和创建压缩包
# Linux's name for the kind of app BeeZip is.
setup-generic-name = 压缩包管理器
# Words people search Linux's app menus with, each followed by ";". Keep zip, 7z, rar and tar.
setup-keywords = 压缩包;归档;存档;zip;7z;rar;tar;解压缩;解压;压缩;
# A file type Linux doesn't know yet: a comic book in an ACE archive (.cba).
setup-type-cba = 漫画压缩包（ACE 容器）

## Windows' installer.

# The x64 installer asks this before its first page, on a PC with an ARM processor (Snapdragon X
# and the like), where BeeZip's x64 version runs but Explorer can't load its menu or its preview
# pane. Yes installs the x64 version anyway; No closes the installer. "x64" and "ARM64" are the
# names on BeeZip's downloads: keep them as they are.
setup-x64-on-arm =
    这台电脑使用基于 ARM 的处理器。若要使用文件资源管理器右键菜单中的 BeeZip 项及其预览窗格，请改用 BeeZip 的 ARM64 安装程序。

    仍要安装 x64 版本吗？
