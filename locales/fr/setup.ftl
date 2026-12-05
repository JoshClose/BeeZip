# BeeZip's installer and packages, in French (fr).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# CONTRIBUTING.md says how to translate it. The installer's own buttons and
# pages are NSIS's and Tauri's, in their own translations.

## What Windows, macOS and Linux show of BeeZip outside its windows: Windows' Settings (Default
## apps), the Microsoft Store package, and Linux's app menus and file managers.

# What BeeZip does, in a few words.
setup-description = Ouvrir, extraire et créer des archives
# Linux's name for the kind of app BeeZip is.
setup-generic-name = Gestionnaire d'archives
# Words people search Linux's app menus with, each followed by ";". Keep zip, 7z, rar and tar.
setup-keywords = archive;zip;7z;rar;tar;extraire;compresser;décompresser;
# A file type Linux doesn't know yet: a comic book in an ACE archive (.cba).
setup-type-cba = Archive de bande dessinée (conteneur ACE)

## Windows' installer.

# The x64 installer asks this before its first page, on a PC with an ARM processor (Snapdragon X
# and the like), where BeeZip's x64 version runs but Explorer can't load its menu or its preview
# pane. Yes installs the x64 version anyway; No closes the installer. "x64" and "ARM64" are the
# names on BeeZip's downloads: keep them as they are.
setup-x64-on-arm =
    Ce PC est équipé d'un processeur ARM. Pour les éléments de BeeZip dans le menu contextuel de l'Explorateur de fichiers et son volet de visualisation, utilisez plutôt le programme d'installation ARM64 de BeeZip.

    Installer quand même la version x64 ?
