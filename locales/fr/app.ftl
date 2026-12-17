# BeeZip's app, in French (fr).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (fr): the words this translation uses throughout.
# archive → archive (feminine)
# entry → entrée
# item → élément
# file → fichier
# folder → dossier
# extract → extraire
# compress → compresser
# add → ajouter
# open → ouvrir
# test → tester
# convert → convertir
# repair → réparer (the command: Réparer)
# mend → réparer
# recovery data → données de récupération
# recovery key → clé de récupération
# password → mot de passe
# key → clé
# public key → clé publique
# private key → clé privée
# contact → contact
# certificate → certificat
# signature / sign → signature / signer
# signer → signataire
# fingerprint → empreinte
# encrypt / encrypted → chiffrer / chiffré
# unlock → déverrouiller
# way in → accès (invariable: un accès, des accès)
# overwrite → remplacer
# skip → ignorer
# job → tâche
# job window → fenêtre de tâche
# version → version
# damaged → endommagé
# damaged place → endroit endommagé
# settings → paramètres (Windows' app: Paramètres)
# preview → aperçu
# preview pane → volet de visualisation
# right-click menu → menu contextuel
# Explorer → Explorateur de fichiers
# open as a folder → ouvrir comme dossier
# mark of the web → marque du Web (the setting: Marque de téléchargement)
# packed → compressé
# solid → solide
# volume → volume
# compact → compacter
# level → niveau
# thread → thread
# benchmark → banc d'essai
# tab → onglet
# command palette → palette de commandes
# This PC → Ce PC
# security key → clé de sécurité
# post-quantum / classic → post-quantique / classique
# Projected File System → Projected File System (Windows' own name, untranslated)
# sizes → o, Ko, Mo, Go, To, Po, as French Windows writes them
# Typography: a no-break space (U+00A0) before : ; ? ! % and inside « », and between a
# number and its unit.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip n'a pas trouvé l'élément.
error-UnsupportedFormat = BeeZip ne peut pas ouvrir ce type de fichier.
error-UnsupportedOperation = BeeZip ne peut pas faire cela avec cette archive.
error-PasswordRequired = Un mot de passe est nécessaire.
error-WrongPassword = Le mot de passe est incorrect.
error-Corrupt = L'archive est endommagée.
error-OutsideSandbox = C'est en dehors des dossiers où BeeZip peut écrire ici.
error-KeyRequired = C'est chiffré, et rien ici ne permet de l'ouvrir.
error-SignatureRequired = Ce n'est pas signé par le signataire requis.
error-Conflict = Un élément existe déjà à cet endroit.
error-LimitExceeded = Cela dépasse l'une des limites de BeeZip.
error-Cancelled = Annulé.
error-BackendUnavailable = Un composant dont BeeZip a besoin pour cela n'est pas disponible.
error-Io = La lecture ou l'écriture d'un fichier a échoué.
error-Unsafe = Des entrées ont été laissées de côté : il aurait été dangereux de les extraire.
error-InvalidArgs = BeeZip a reçu une demande qu'il ne peut pas traiter.
error-Internal = Une erreur s'est produite dans BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } entrée endommagée ({ $what })
   *[other] { $count } entrées endommagées ({ $what })
}
error-already-exists = `{ $path }` existe déjà
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } entrée dangereuse a été ignorée
   *[other] { $count } entrées dangereuses ont été ignorées
} ; { $files ->
    [one] { $files } fichier extrait dans { $dest }
   *[other] { $files } fichiers extraits dans { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` n'a pas été extrait : { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. L'archive contient des données de récupération, qui peuvent la réparer : { $command }
error-recovery-mends = { $error }. L'archive est endommagée à { $places ->
    [one] { $places } endroit
   *[other] { $places } endroits
} ({ $size }), et les données de récupération peuvent la réparer : { $command }
error-recovery-mends-itself = { $error }. Les données de récupération elles-mêmes sont endommagées à { $places ->
    [one] { $places } endroit
   *[other] { $places } endroits
}, et elles peuvent réparer l'archive : { $command }
error-recovery-too-much = { $error }. L'archive est endommagée à { $places ->
    [one] { $places } endroit
   *[other] { $places } endroits
} ({ $size }), soit plus que ce que les données de récupération réparent (jusqu'à { $most } endroits, ou { $run } d'affilée) : elles ne peuvent donc pas la réparer
error-recovery-too-much-itself = { $error }. Les données de récupération elles-mêmes sont endommagées à { $places ->
    [one] { $places } endroit
   *[other] { $places } endroits
}, soit plus que ce qu'elles réparent (jusqu'à { $most } endroits, ou { $run } d'affilée) : elles ne peuvent donc pas réparer l'archive
error-recovery-no-damage = { $error }. Ses données de récupération ne trouvent aucun dégât dans ce qu'elles couvrent : elles ne peuvent donc pas y remédier

## The welcome screen, shown with no archive open.

welcome-drop-here = Déposez des fichiers ici
welcome-drop-to-open = Déposez pour ouvrir
welcome-intro = Déposez une archive pour la parcourir, ou des fichiers et des dossiers pour les compresser dans une nouvelle archive. BeeZip lit les zip, 7z, RAR, tar et fichiers compressés, y compris les archives fractionnées.
welcome-open = Ouvrir une archive…
welcome-open-as-folder = Ouvrir comme dossier…
welcome-open-as-folder-title = Afficher une archive comme un dossier utilisable par n'importe quel programme
welcome-new = Nouvelle archive…
welcome-settings = Paramètres
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K affiche toutes les commandes.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Ouvrir les archives avec BeeZip ?
default-app-choose = Choisir BeeZip…
default-app-not-now = Pas maintenant
default-app-close = Fermer
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows vous permet de choisir BeeZip pour chaque type que vous utilisez, sur la page de BeeZip dans Paramètres.
default-app-windows-settings = Windows vous permet de choisir BeeZip pour chaque type que vous utilisez, dans Paramètres → Applications → Applications par défaut.
default-app-other = BeeZip devient l'application des fichiers zip, 7z, tar et des autres archives qu'il lit.
default-app-macos = BeeZip devient l'application des fichiers zip, 7z, tar et des autres archives qu'il lit. macOS peut vous demander de confirmer.
default-app-choosing = Choix de BeeZip
default-app-another = Une autre application

opening-title = Ouverture des archives
opening-description = { $platform ->
    [windows] L'application avec laquelle l'Explorateur de fichiers ouvre chaque type d'archive.
    [macos] L'application avec laquelle le Finder ouvre chaque type d'archive.
   *[other] L'application avec laquelle votre gestionnaire de fichiers ouvre chaque type d'archive.
}
opening-now = Actuellement
opening-checking = Vérification…
opening-check-failed = Impossible de vérifier : { $error }
opening-unknown = Le système n'indique pas quelle application ouvre chaque type.
opening-windows-asks = Windows demande
opening-no-app = Aucune application
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip du Microsoft Store
opening-copy-in = BeeZip dans { $folder }
opening-another-copy = Une autre copie de BeeZip
opening-no-types = Aucun type pour l'instant
opening-not-installed = Cette copie de BeeZip n'est pas installée : elle ne modifie donc pas les types de fichiers.
opening-default-apps = Applications par défaut
opening-default-apps-title = La page de BeeZip dans les Paramètres de Windows, où vous le choisissez pour chaque type
opening-with-beezip = Ouvrir les archives avec BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Paramètres
settings-description = Les modifications sont enregistrées au fur et à mesure.
settings-created-later = (créé lorsque vous modifiez un paramètre)
settings-open-config = Ouvrir config.toml
settings-opening-config = Ouverture de config.toml
settings-show-in-folder = Afficher dans le dossier
settings-showing-config = Affichage de config.toml
settings-done = Terminé
settings-load-failed = Impossible de lire les paramètres : { $error }
settings-config-broken = config.toml est inutilisable : BeeZip utilise donc les valeurs par défaut jusqu'à ce qu'il soit corrigé. Modifier un paramètre ici corrige le fichier s'il est encore en TOML valide.
settings-paths-none = Aucun

settings-appearance = Apparence
settings-theme = Thème
settings-theme-hint = { $platform ->
    [macos] « Système » suit le mode clair ou sombre de macOS.
    [linux] « Système » suit le mode clair ou sombre du système.
   *[windows] « Système » suit le mode clair ou sombre de Windows.
}
theme-system = Système
theme-light = Clair
theme-dark = Sombre

settings-language = Langue
settings-language-system = { $platform ->
    [macos] Comme macOS ({ $name })
    [linux] Comme le système ({ $name })
   *[windows] Comme Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] L'application, ses fenêtres de tâche, le menu de l'Explorateur de fichiers et le volet de visualisation. La ligne de commande reste en anglais.
   *[other] L'application. La ligne de commande reste en anglais.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Traduit par Claude (IA).
settings-language-correct = Proposer une correction
settings-language-pseudo = Pseudo-langue, pour les tests

settings-extracting = Extraction
settings-extract-overwrite = Un fichier existe déjà
overwrite-ask = Demander
overwrite-always = Le remplacer
overwrite-newer = Le remplacer si la copie de l'archive est plus récente
overwrite-rename = Conserver les deux, en renommant le nouveau
overwrite-never = Conserver le fichier existant
settings-links = Liens
settings-links-hint = Si cette option est désactivée, les liens symboliques et physiques d'une archive sont ignorés.
settings-links-check = Créer les liens que contient une archive
settings-motw = Marque de téléchargement
settings-motw-hint = { $platform ->
    [macos] macOS vérifie une application marquée comme téléchargée depuis Internet avant sa première ouverture.
   *[other] Windows avertit avant d'ouvrir les fichiers marqués comme téléchargés depuis Internet.
}
settings-motw-all = { $platform ->
    [macos] La conserver sur les fichiers extraits, comme Utilitaire d'archive
   *[other] La conserver sur les fichiers extraits, comme l'Explorateur de fichiers
}
settings-motw-none = Ne pas l'appliquer
settings-names = Encodage des noms
settings-names-hint = Pour les noms qu'une archive stocke sous forme d'octets : les zip sans l'indicateur UTF-8, et les tar. Chaque onglet peut choisir le sien.
settings-threads = Threads
settings-extract-threads-hint = Pour les zip et xz. 0 signifie un par cœur ; 1 n'en utilise qu'un.

settings-editing = Modification
settings-editing-description = Ajout de fichiers à une archive, depuis la boîte de dialogue d'ajout ou beezip add.
settings-edit-overwrite = Une entrée existe déjà

settings-creating = Création
settings-create-threads-hint = 0 signifie un par cœur.
settings-recovery = Données de récupération
settings-recovery-hint = Pour les nouvelles archives .bhive, depuis Nouvelle archive et la ligne de commande : ces données permettent à Réparer de reconstruire octet par octet les parties endommagées.
settings-codec = Codec pour fichier unique
settings-codec-hint = Ce qu'utilise beezip compress quand aucun codec n'est indiqué.

settings-levels = Niveaux de compression
settings-levels-description = { $platform ->
    [windows] Le niveau auquel BeeZip compresse quand vous n'en choisissez pas, par exemple depuis le menu de l'Explorateur de fichiers ou la ligne de commande. Nouvelle archive et Ajouter des fichiers démarrent aussi à ce niveau. Un niveau bas est plus rapide ; un niveau élevé donne des fichiers plus petits. Tant que vous ne déplacez pas un curseur, chaque format garde son propre niveau par défaut.
   *[other] Le niveau auquel BeeZip compresse quand vous n'en choisissez pas, par exemple depuis la ligne de commande. Nouvelle archive et Ajouter des fichiers démarrent aussi à ce niveau. Un niveau bas est plus rapide ; un niveau élevé donne des fichiers plus petits. Tant que vous ne déplacez pas un curseur, chaque format garde son propre niveau par défaut.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Pour { $what }.
settings-levels-and = { $first }, et { $second }
settings-levels-files = les fichiers { $list }
settings-levels-streams = les flux { $name }
settings-levels-archives = les archives { $list }
settings-levels-default-of = Le niveau par défaut de { $name } est { $level }.
level-default = { $level } (par défaut)
level-reset = Rétablir le niveau par défaut de { $name }
level-reset-all-title = Rétablir les valeurs par défaut
level-reset-title = Rétablir la valeur par défaut, { $level }

settings-limits = Limites
settings-limits-description = Ce qui arrête les bombes zip et les archives incontrôlables. Un champ vide rétablit la limite par défaut.
settings-expansion = Expansion
settings-expansion-hint = Le facteur maximal dont une archive peut grossir : taille décompressée divisée par taille compressée.
settings-entries = Entrées
settings-entries-hint = Le nombre maximal d'entrées qu'une archive peut contenir.
settings-memory = Mémoire du décodeur
settings-memory-hint = En Mo, pour chaque décodeur.
settings-total = Taille totale
settings-total-hint = Le maximum qu'une tâche peut décompresser, en octets.
settings-unlimited = Illimité

settings-job-windows = Fenêtres de tâche
settings-job-windows-description = Le menu de l'Explorateur de fichiers en ouvre une à chaque clic : Extraire ici, Tester l'archive, Ajouter à…
settings-when-done = Une fois terminé
settings-close-when-done = Fermer la fenêtre après une réussite où rien n'a été ignoré ni renommé

settings-store = Microsoft Store
settings-store-description = Le Microsoft Store maintient cette copie de BeeZip à jour.
settings-store-local-cache = Ces paramètres se trouvent dans le dossier propre au package du Store, que Windows supprime lors de la désinstallation de BeeZip.
settings-updates = Mises à jour
settings-updates-description = BeeZip demande à GitHub sa dernière version. Une mise à jour n'est téléchargée et installée que lorsque vous cliquez dessus.
settings-look-for-updates = Rechercher des mises à jour
settings-updates-check = Au démarrage de BeeZip, au plus une fois par jour

settings-mcp = Serveur MCP
settings-mcp-description = Pour beezip mcp, qu'utilisent les assistants IA. Ses options --root et --read-only l'emportent sur ces paramètres.
settings-mcp-roots = Peut écrire dans
settings-mcp-roots-hint = Un dossier par ligne. Sans aucun dossier, les assistants peuvent lire les archives mais ne peuvent rien écrire.
settings-read-only = Lecture seule
settings-read-only-check = Ne proposer que les commandes qui n'écrivent rien

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Menu de l'Explorateur de fichiers
explorer-description = Les éléments de BeeZip dans le menu contextuel de l'Explorateur de fichiers, et son volet de visualisation, pour votre compte Windows.
explorer-menu = Menu
explorer-checking = Vérification…
explorer-only-windows = Le menu de l'Explorateur de fichiers n'existe que sous Windows.
explorer-check-failed = Impossible de vérifier le menu : { $error }
explorer-installed-top = Installé : éléments au premier niveau
explorer-installed-submenu = Installé : un sous-menu « BeeZip »
explorer-installed-modern-dev = Installé : menu de Windows 11, en tant que package de développement
explorer-installed-modern = Installé : menu de Windows 11
explorer-from-store = Fourni par le package du Microsoft Store
explorer-not-installed = Non installé
explorer-other-store = BeeZip du Microsoft Store est aussi installé : l'Explorateur de fichiers affiche donc deux menus BeeZip. Désinstallez l'un des deux.
explorer-other-installer = BeeZip installé par le programme d'installation ou une copie portable a aussi un menu : l'Explorateur de fichiers affiche donc deux menus BeeZip. Désinstallez l'un des deux, ou retirez son menu dans ses paramètres.
explorer-install-question = Ajouter BeeZip au menu contextuel de l'Explorateur de fichiers ?
explorer-install = Installer
explorer-repair-question = Enregistrer à nouveau le menu de BeeZip dans l'Explorateur de fichiers ? Cela répare un menu qui ne fonctionne plus.
explorer-repair = Réparer
explorer-remove-question = Retirer BeeZip du menu contextuel de l'Explorateur de fichiers ? Ces paramètres sont conservés, pour une prochaine installation.
explorer-remove = Retirer
explorer-cancel = Annuler
explorer-layout = Disposition
explorer-layout-modern-hint = Le menu propre à Windows 11 affiche toujours un sous-menu.
explorer-layout-hint = Si cette option est désactivée, chaque élément est au premier niveau du menu.
explorer-layout-check = Afficher les éléments dans un sous-menu « BeeZip »
explorer-items = Éléments
explorer-items-hint = Les éléments propres aux archives ne s'affichent que pour les archives.
explorer-preview = Volet de visualisation
explorer-preview-store-hint = Le volet de visualisation de l'Explorateur de fichiers (Alt+P) liste le contenu de l'archive sélectionnée. Le package du Microsoft Store fournit toujours son aperçu : si cette option est désactivée, le volet indique donc que les aperçus sont désactivés.
explorer-preview-hint = Le volet de visualisation de l'Explorateur de fichiers (Alt+P) liste le contenu de l'archive sélectionnée, même si une autre application ouvre ce type.
explorer-preview-check = Afficher le contenu des archives dans le volet de visualisation
explorer-preview-skipped = { $count ->
    [one] { $types } garde l'aperçu d'une autre application.
   *[other] { $types } gardent l'aperçu d'une autre application.
}
menu-item-open = Ouvrir avec BeeZip
menu-item-open-folder = Ouvrir comme dossier
menu-item-extract-here = Extraire ici
menu-item-extract-folder = Extraire vers « a\ »
menu-item-extract-to = Extraire vers…
menu-item-test = Tester l'archive
menu-item-close-folder = Fermer (sur un dossier ouvert)
menu-item-add-zip = Ajouter à « a.zip »
menu-item-add-bhive = Ajouter à « a.bhive »
menu-item-add-7z = Ajouter à « a.7z »
menu-item-add-tar-zst = Ajouter à « a.tar.zst »
menu-item-compress-to = Compresser vers…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Ouvrir cette archive avec son mot de passe nécessite { $need } Go de mémoire, soit plus de la moitié des { $total } Go de cet ordinateur. D'autres programmes risquent de ralentir jusqu'à la fin de l'opération.
memory-question-ask = Utiliser autant de mémoire ?
memory-use = L'utiliser
memory-dont = Ne pas l'ouvrir
update-store = Le Microsoft Store maintient cette copie de BeeZip à jour.
update-not-built = Cette version de BeeZip ne recherche pas de mises à jour.
update-off = La recherche de mises à jour est désactivée dans les paramètres.
update-portable = Une copie portable de BeeZip n'installe pas les mises à jour : téléchargez la nouvelle version depuis la bannière.
update-none = Aucune mise à jour à installer : recherchez d'abord des mises à jour.
# { $error } is the updater's own message, in English.
update-download-failed = Impossible de télécharger la mise à jour vers la version { $version } : { $error }
update-install-failed = Impossible d'installer la mise à jour vers la version { $version } : { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } o
size-kib = { $n } Ko
size-mib = { $n } Mo
size-gib = { $n } Go
size-tib = { $n } To
size-pib = { $n } Po
# A speed: "36.4 MiB/s".
rate = { $size }/s
# How long a job has left, roughly.
duration-seconds = { $s } s
duration-minutes = { $m } min
duration-hours = { $h } h { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Thème : { $theme }
# Beside the theme in use now.
palette-current = actuel

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Auto : UTF-8, sinon la page de codes de Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, États-Unis (437)
encoding-cp850 = DOS, Europe occidentale (850)
encoding-cp852 = DOS, Europe centrale (852)
encoding-cp866 = DOS, cyrillique (866)
encoding-cp932 = Japonais, Shift-JIS (932)
encoding-euc-jp = Japonais, EUC-JP
encoding-cp936 = Chinois simplifié, GBK (936)
encoding-gb18030 = Chinois simplifié, GB18030
encoding-cp950 = Chinois traditionnel, Big5 (950)
encoding-cp949 = Coréen (949)
encoding-cp874 = Thaï (874)
encoding-cp1250 = Windows, Europe centrale (1250)
encoding-cp1251 = Windows, cyrillique (1251)
encoding-cp1252 = Windows, Europe occidentale (1252)
encoding-cp1253 = Windows, grec (1253)
encoding-cp1254 = Windows, turc (1254)
encoding-cp1255 = Windows, hébreu (1255)
encoding-cp1256 = Windows, arabe (1256)
encoding-cp1257 = Windows, balte (1257)
encoding-cp1258 = Windows, vietnamien (1258)
encoding-koi8-r = Cyrillique, KOI8-R
encoding-koi8-u = Cyrillique, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Cyrillique (ISO 8859-5)
encoding-iso-8859-7 = Grec (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Impossible de lire { $name } : { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } tâche est en cours. L'annuler et quitter ?
   *[other] { $count } tâches sont en cours. Les annuler et quitter ?
}
close-guard-close-question = { $count ->
    [one] { $count } tâche est en cours. L'annuler et fermer ?
   *[other] { $count } tâches sont en cours. Les annuler et fermer ?
}
close-guard-quit = Annuler et quitter
close-guard-close = Annuler et fermer
close-guard-keep-working = Continuer

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Lecture de { $name }
job-adding = Ajout de { $name }
job-deleting = Suppression de { $name }
job-exporting = Exportation de { $name }
job-making = Création de { $name }

## Buttons many dialogs share.

dialog-done = Terminé
dialog-cancel = Annuler
dialog-close = Fermer
dialog-browse = Parcourir…
dialog-dismiss = Masquer

## A tab's name encoding.

encoding-as-settings = Comme dans les paramètres
encoding-hint = Pour les noms qu'une archive stocke sous forme d'octets : les zip sans l'indicateur UTF-8, et les tar. Choisissez-en un autre si les noms semblent incorrects.
encoding-title = Encodage des noms de { $name }
encoding-read-as = Lire les noms en

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Désactivé
recovery-amount-suggested = { $amount } (suggéré)
# { $run } is a size: "31.2 MiB".
recovery-mends = de quoi réparer jusqu'à { $places ->
    [one] { $places } endroit endommagé
   *[other] { $places } endroits endommagés
}, ou { $run } d'affilée
recovery-mends-each-part = de quoi réparer jusqu'à { $places ->
    [one] { $places } endroit endommagé
   *[other] { $places } endroits endommagés
}, ou { $run } d'affilée, dans chacune de ses { $parts } parties
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = La dernière modification n'est pas couverte : { $size } écrits par une version de BeeZip sans données de récupération.
recovery-no-damage = Aucun dégât dans ce que couvrent les données de récupération.
recovery-damaged-own = Dégâts à { $count ->
    [one] { $count } endroit
   *[other] { $count } endroits
} des données de récupération elles-mêmes
recovery-damaged = Dégâts à { $count ->
    [one] { $count } endroit
   *[other] { $count } endroits
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where } ; les données de récupération peuvent y remédier.
recovery-damage-too-much = { $where } : plus que ce que les données de récupération réparent (jusqu'à { $places ->
    [one] { $places } endroit
   *[other] { $places } endroits
}, ou { $run } d'affilée).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } bloc
   *[other] { $count } blocs
} des données de récupération elles-mêmes
repair-places = { $count ->
    [one] { $count } endroit endommagé
   *[other] { $count } endroits endommagés
} ({ $size })
repair-places-and-own = { $places } et { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Réparation de { $name } sur place : reconstruction de { $rebuilt }
repair-mended-into = Réparation de { $name } dans { $out } : reconstruction de { $rebuilt }
repair-couldnt-mend = Impossible de réparer { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } partie plus endommagée que ce que ses données de récupération réparent, laissée telle quelle
   *[other] { $count } parties plus endommagées que ce que leurs données de récupération réparent, laissées telles quelles
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Retour de { $name } à la version { $version } ; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = retour de { $name } à la version { $version } ; { $before } → { $after }
repair-join = { $first } ; { $second }
repair-not-needed-checked = { $name } n'avait pas besoin de réparation : ses données de récupération ne trouvent aucun dégât
repair-not-needed = { $name } n'avait pas besoin de réparation

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Mot de passe
slot-recovery-key = Clé de récupération
slot-public-key = Clé publique
slot-post-quantum-key = Clé publique post-quantique
slot-rsa-certificate = Certificat RSA
slot-ec-p256 = Certificat EC ou Ce PC (P-256)
slot-ec-p384 = Certificat EC (P-384)
slot-security-key = Clé de sécurité ou Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Ce PC
way-security-key = Clé de sécurité
way-ec-p256 = Certificat EC (P-256)

recipient-empty = Collez une clé publique ou tapez le nom d'un contact.
recipient-private-key = C'est une clé privée : quiconque la possède peut ouvrir ce qu'elle ouvre. Collez plutôt la clé publique (age1…).
recipient-signing-key = C'est une clé de signature (bzsig1…) : elle vérifie des signatures, et les archives ne peuvent pas être chiffrées pour elle.
recipient-unknown = Ce n'est ni une clé publique (age1… ou age1pq1…) ni le nom d'un contact.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (la vôtre)

protection-only-here-this-pc = Ce PC ne l'ouvre que sur cet ordinateur. Ajoutez aussi un mot de passe, une clé de récupération, une clé de sécurité ou la clé de quelqu'un, pour pouvoir l'ouvrir ailleurs.
protection-only-here-hello = Windows Hello ne l'ouvre que sur cet ordinateur. Ajoutez aussi un mot de passe, une clé de récupération, une clé de sécurité ou la clé de quelqu'un, pour pouvoir l'ouvrir ailleurs.
protection-only-here-both = Ce PC et Windows Hello ne l'ouvrent que sur cet ordinateur. Ajoutez aussi un mot de passe, une clé de récupération, une clé de sécurité ou la clé de quelqu'un, pour pouvoir l'ouvrir ailleurs.
protection-others-could-forge = Quiconque peut l'ouvrir pourrait aussi créer une archive que votre mot de passe ouvre.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject } : { $warning }
protection-quantum-resists = Résiste aux ordinateurs quantiques : chaque accès est post-quantique.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Ne résiste pas aux ordinateurs quantiques : { $names } utilise des clés classiques.
   *[other] Ne résiste pas aux ordinateurs quantiques : { $names } utilisent des clés classiques.
}

recovery-key-length = Une clé de récupération compte 48 chiffres ; celle-ci en compte { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Le groupe { $group } ({ $digits }) contient une faute de frappe.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Environ { $bits } bits : très faible, deviné en un instant.
strength-weak = Environ { $bits } bits : faible. Quatre mots aléatoires ou plus sont plus sûrs.
strength-good = Environ { $bits } bits : bon.
strength-strong = Environ { $bits } bits : fort.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Vérification du Projected File System de Windows
folders-turning-on-projfs = Activation du Projected File System de Windows
folders-extracting-into = Extraction de { $name } dans un dossier
folders-opening-as = Ouverture de { $name } comme dossier
folders-opening = Ouverture de { $name }
folders-closing = Fermeture de { $name }
folders-pick-title = Ouvrir comme dossier
folders-left-out-links = { $count ->
    [one] { $count } lien
   *[other] { $count } liens
}
folders-left-out-names = { $count ->
    [one] { $count } nom non pris en charge par Windows
   *[other] { $count } noms non pris en charge par Windows
}
folders-left-out-unsafe = { $count ->
    [one] { $count } chemin dangereux
   *[other] { $count } chemins dangereux
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } n'est pas affiché
   *[other] { $list } ne sont pas affichés
}
folders-open-already = L'archive était déjà ouverte, dans { $path }
folders-opened-copy = Une copie, extraite dans { $path } ; Fermer la supprime
folders-opened-in = Dans { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } est ouvert comme copie
folders-open-as-folder = { $name } est ouvert comme dossier
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] le fichier que vous avez ajouté
        [changed] le fichier que vous avez modifié
       *[both] le fichier que vous avez ajouté ou modifié
    }
   *[other] { $whose ->
        [added] les { $count } fichiers que vous avez ajoutés
        [changed] les { $count } fichiers que vous avez modifiés
       *[both] les { $count } fichiers que vous avez ajoutés ou modifiés
    }
}
# { $subject } is the phrase above.
folders-added-put = BeeZip a placé { $subject } dans { $archive }
folders-added-moved = BeeZip a déplacé { $subject } vers { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = BeeZip a déplacé { $subject } vers { $folder }, l'ajout à { $archive } ayant échoué : { $why }
folders-added-deleted = BeeZip a supprimé { $subject }
folders-closed = { $name } fermé
# { $line } is what became of the files, from the phrases above.
folders-closed-line = { $name } fermé. { $line }
folders-closed-unchanged = { $name } fermé, mais l'archive n'a pas changé
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Ce dossier contient { $count } fichier que vous avez ajouté. La fermeture supprime le dossier.
        [changed] Ce dossier contient { $count } fichier que vous avez modifié. La fermeture supprime le dossier.
       *[both] Ce dossier contient { $count } fichier que vous avez ajouté ou modifié. La fermeture supprime le dossier.
    }
   *[other] { $whose ->
        [added] Ce dossier contient { $count } fichiers que vous avez ajoutés. La fermeture supprime le dossier.
        [changed] Ce dossier contient { $count } fichiers que vous avez modifiés. La fermeture supprime le dossier.
       *[both] Ce dossier contient { $count } fichiers que vous avez ajoutés ou modifiés. La fermeture supprime le dossier.
    }
}
folders-item-changed = { $name } (modifié)
folders-item-gone = { $name } (supprimé)
folders-close-title = Fermer un dossier
folders-none-open = Aucune archive n'est ouverte comme dossier.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } était resté ouvert lors du dernier arrêt de BeeZip ou de Windows, et il est maintenant fermé. Les fichiers que vous avez ajoutés ou modifiés se trouvent dans { $where }.
folders-cleaned-several = { $count } dossiers étaient restés ouverts lors du dernier arrêt de BeeZip ou de Windows, et ils sont maintenant fermés. Les fichiers que vous avez ajoutés ou modifiés se trouvent dans { $where }.
folders-cleaned-one = Un dossier était resté ouvert lors du dernier arrêt de BeeZip ou de Windows, et il est maintenant fermé. Les fichiers que vous avez ajoutés ou modifiés se trouvent dans { $where }.
folders-kept-title = Fichiers ajoutés ou modifiés conservés

job-extracting = Extraction de { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Extraction de { $what } depuis { $name }
job-extracting-items-from = { $count ->
    [one] Extraction de { $count } élément depuis { $name }
   *[other] Extraction de { $count } éléments depuis { $name }
}
job-measuring = Mesure de { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Glisser hors de l'archive
drag-changed-since-signed = L'archive a été modifiée après sa signature : ses fichiers ne peuvent donc pas être glissés hors de l'archive. Extrayez-les depuis cette fenêtre si vous les voulez quand même.
drag-too-big = Cela représente { $size }, plus que les { $cap } qu'accepte un glisser-déposer : l'Explorateur de fichiers cesserait de répondre jusqu'à la fin de l'extraction. Extrayez plutôt depuis cette fenêtre.

## Unlocking an encrypted archive.

unlock-kept = BeeZip garde cette archive déverrouillée jusqu'à la fermeture de son onglet, et n'enregistre jamais ce que vous tapez.

job-opening = Ouverture de { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Mise à jour de { $what } dans { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Clé de signature BeeZip (ML-DSA-65 et Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = un algorithme que BeeZip ne connaît pas
# Whom a signature is from, inside the lines below.
signer-you = { $name } (vous)
signer-expired = { $name }, dont le certificat a expiré
signer-revoked = { $name }, dont le certificat a été révoqué
signer-unknown = un signataire inconnu
signer-own-key = { $name } (votre clé de signature)
signer-certificate = { $subject } (certificat)
signatures-changed = Modifié après la signature
signatures-unchecked = { $count ->
    [one] Signé, mais la signature n'a pas pu être vérifiée
   *[other] Signé, mais les signatures n'ont pas pu être vérifiées
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Signé par { $signers }
signatures-signed-by-unchecked = Signé par { $signers } ; { $count ->
    [one] { $count } autre signature n'a pas pu être vérifiée
   *[other] { $count } autres signatures n'ont pas pu être vérifiées
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Sa signature est aussi supprimée. BeeZip propose ensuite de signer à nouveau l'archive avec votre clé { $keys }.
   *[other] Ses { $count } signatures sont aussi supprimées. BeeZip propose ensuite de signer à nouveau l'archive avec votre clé { $keys }.
}
signatures-dropped = { $count ->
    [one] Sa signature est aussi supprimée : seul son signataire peut signer à nouveau l'archive.
   *[other] Ses { $count } signatures sont aussi supprimées : seuls ses signataires peuvent signer à nouveau l'archive.
}

keys-reading = Lecture de vos clés
certificates-reading = Lecture de vos certificats
certificate-expired-warning = son certificat a expiré, ce qui ne l'empêche pas d'ouvrir l'archive
certificate-untrusted-warning = le système ne fait pas confiance à son certificat, ce qui ne l'empêche pas d'ouvrir l'archive

## Changing an archive.

edit-earlier-version = Une version antérieure est en lecture seule.
edit-reading = Lecture de l'archive…
delete-question-one = Supprimer { $name } de { $archive } ?
delete-question = { $count ->
    [one] Supprimer { $count } élément de { $archive } ?
   *[other] Supprimer { $count } éléments de { $archive } ?
}
rename-empty = Un nom ne peut pas être vide.
rename-separator = Un nom ne peut contenir ni / ni \.
rename-dots = Un nom ne peut pas être { $name }.

## The Open dialog's file types.

filter-archives = Archives
filter-all-files = Tous les fichiers

## The main window.

app-not-archive = { $name } n'est pas une archive
app-not-archive-pack = BeeZip peut le compresser dans une nouvelle archive : déposez-le sur la fenêtre.
app-open-title = Ouvrir une archive
app-opening = Ouverture
app-update-title = Mettre à jour depuis un dossier
app-recovery-data-title = Ajouter des données de récupération
app-recovery-data-not-now = { $name } ne peut pas recevoir de données de récupération pour l'instant.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Seule une archive .bhive contient des données de récupération ; { $name } est au format { $format }.
app-still-reading = { $name } est encore en cours de lecture.
app-protection-title = Qui peut l'ouvrir
app-protection-earlier = { $name } est une version antérieure : modifiez qui peut ouvrir l'archive depuis son propre onglet.
app-protection-not-encrypted = { $name } n'est pas une archive .bhive chiffrée : il n'y a aucun accès à modifier.
app-sign-title = Signer
app-sign-not-now = { $name } ne peut pas être signé pour l'instant.
app-sign-only-bhive = Seule une archive .bhive peut être signée ; { $name } est au format { $format }.
app-drop-cant-edit = { $name } ne peut pas être modifié : déposez pour compresser les fichiers dans une nouvelle archive
app-drop-add = Déposez pour ajouter à { $name }
app-drop-open = Déposez une archive pour l'ouvrir, ou des fichiers pour les compresser

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Suppr

## The command palette's actions. { $name } is the open archive's name.

palette-open = Ouvrir une archive…
palette-open-as-folder = Ouvrir une archive comme dossier…
palette-new = Nouvelle archive…
palette-extract = Extraire { $name }…
palette-test = Tester { $name }
palette-open-folder = Ouvrir { $name } comme dossier
palette-add-files = Ajouter des fichiers à { $name }…
palette-add-folder = Ajouter un dossier à { $name }…
palette-update = Mettre à jour { $name } depuis un dossier…
palette-rename = Renommer dans { $name }
palette-delete = Supprimer la sélection de { $name }
palette-convert = Convertir { $name }…
palette-info = Informations sur { $name }
palette-encoding = Encodage des noms de { $name }…
palette-protection = Qui peut ouvrir { $name }…
palette-sign = Signer { $name }…
palette-recovery-data = Ajouter des données de récupération à { $name }…
palette-repair = Réparer { $name }…
palette-close = Fermer { $name }
palette-bench = Banc d'essai des codecs…
palette-settings = Paramètres…
palette-about = À propos de BeeZip

job-testing = Test de { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Ajouter des fichiers à { $name }
browser-pick-folder-title = Ajouter un dossier à { $name }
browser-test-damaged = { $name } est endommagé
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Chaque entrée reste lisible.
browser-test-ok = { $name } est intact
browser-test-checked = { $count ->
    [one] { $count } entrée vérifiée ({ $size }).
   *[other] { $count } entrées vérifiées ({ $size }).
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Chemin
browser-up = Dossier parent
browser-up-title = Dossier parent (Retour arrière)
browser-listing-cancelled = Le listage a été annulé.
browser-couldnt-open = Impossible d'ouvrir { $name }
browser-list-again = Lister à nouveau
browser-open-left = Ouvrir ce qui reste
browser-open-left-hint = La fin de cette archive manque. BeeZip peut quand même lister et extraire les fichiers de ce qui est là.
browser-opening = Ouverture de { $name }…
browser-extract-title = Extraire (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Extraire { $count } élément
   *[other] Extraire { $count } éléments
}
browser-extract-all = Extraire tout
browser-test-title = Tester l'intégrité de l'archive
browser-test = Tester
browser-open-folder = Ouvrir comme dossier
browser-open-folder-title = Ouvrir comme dossier : l'Explorateur de fichiers affiche les fichiers de l'archive, et n'importe quel programme peut les ouvrir
browser-info = Informations sur l'archive
browser-add-files = Ajouter des fichiers…
browser-add-folder = Ajouter un dossier…
browser-update = Mettre à jour depuis un dossier…
browser-rename = Renommer
browser-rename-title = Renommer (F2)
browser-delete = Supprimer
browser-delete-title = Supprimer (Suppr)
browser-convert = Convertir…
browser-convert-title = Convertir dans un autre format…
browser-sign = Signer…
browser-sign-title = Signer, ou retirer des signatures…
browser-resize-tree = Redimensionner l'arborescence des dossiers
browser-resize-preview = Redimensionner l'aperçu
browser-items = { $count ->
    [one] { $count } élément
   *[other] { $count } éléments
}
browser-selected = { $count ->
    [one] { $count } sélectionné
   *[other] { $count } sélectionnés
}
browser-version-of = Version { $version } sur { $versions }, lecture seule
browser-version = Version { $version }, lecture seule
browser-cut-short = La dernière modification a été interrompue
browser-missing-volumes = Tous les volumes ne sont pas là
browser-short-volumes = Tous les volumes ne sont pas complets
browser-incomplete = Incomplet : affichage de ce qui reste
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Non modifiable : { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } compressé en { $packed }{ $encrypted ->
    [yes] , chiffré
   *[no] { "" }
}{ $solid ->
    [yes] , solide
   *[no] { "" }
}

job-listing = Listage de { $name }
job-compacting = Compactage de { $name }
job-repairing = Réparation de { $name }
job-reading-versions = Lecture des versions de { $name }

## An archive's info.

info-reading = Lecture…
info-format = Format
info-version = Version
# After the version: "3 of 5, read-only".
info-read-only = , lecture seule
info-levels = Niveaux
info-entries = Entrées
info-entries-value = { $entries } : { $files ->
    [one] { $files } fichier
   *[other] { $files } fichiers
}, { $dirs ->
    [one] { $dirs } dossier
   *[other] { $dirs } dossiers
}, { $links ->
    [one] { $links } lien
   *[other] { $links } liens
}
info-size = Taille
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } compressé en { $packed } ({ $ratio })
info-methods = Méthodes
info-encryption = Chiffrement
# { $names } is yes when the names are encrypted too.
info-encryption-none = Aucun
info-encryption-some = Certaines entrées{ $names ->
    [yes] , noms compris
   *[no] { "" }
}
info-encryption-all = Toutes les entrées{ $names ->
    [yes] , noms compris
   *[no] { "" }
}
info-solid = Solide
info-solid-blocks = { $solid ->
    [yes] Oui
   *[no] Non
} ({ $count ->
    [one] { $count } bloc
   *[other] { $count } blocs
})
info-yes = Oui
info-no = Non
info-sfx = Auto-extractible
info-volumes = Volumes
info-missing-volumes = Volumes manquants
info-missing-volumes-hint = Les fichiers dont une partie des octets s'y trouve ne peuvent pas être extraits. Les autres, si.
info-short-volumes = Volumes tronqués
info-short-volumes-hint = Les fichiers dont une partie des octets se trouve après la fin de ces volumes ne peuvent pas être extraits. Les autres, si.
info-locked = Verrouillée
info-locked-value = Oui, contre les modifications
info-recovery-record = Enregistrement de récupération
info-comment = Commentaire
info-note = Remarque

## A .bhive's versions, in its info.

versions-of = { $version } sur { $versions }
versions-repair-question = Réparer { $name } ?
versions-repair-body = Une modification de l'archive a été interrompue. BeeZip la ramène à la version { $version }, la dernière complète, telle qu'elle était avant cette modification. Ce que la modification a écrit est perdu.
versions-repair-body-size = Une modification de l'archive a été interrompue. BeeZip la ramène à la version { $version }, la dernière complète, telle qu'elle était avant cette modification. Ce que la modification a écrit ({ $size }) est perdu.
versions-repair = Réparer
versions-repair-button = Réparer…
versions-cut-short = Une modification de { $name } a été interrompue.
versions-cut-short-shown = BeeZip affiche la version { $version }, la dernière complète. Les { $size } que la modification a laissés après elle peuvent être supprimés.
versions-cut-short-shown-earlier = BeeZip affiche la version { $version }, la dernière complète. Les { $size } que la modification a laissés après elle peuvent être supprimés. Ouvrez l'onglet de l'archive elle-même pour la réparer.
versions-title = Versions
versions-description = Chaque modification s'ajoute au fichier et conserve la version précédente, qui peut être ouverte en lecture seule jusqu'au compactage de l'archive.
versions-written = Date d'écriture
versions-signed = Signée
versions-open = Ouvrir
versions-current = (actuelle)
versions-not-recorded = Non enregistrée
versions-shown-here = Affichée ici
versions-open-current = Ouvrir la version actuelle
versions-open-version = Ouvrir la version { $version }
versions-open-version-title = Ouvrir la version { $version }, en lecture seule, dans un onglet
versions-earlier-use = Les versions antérieures occupent
versions-compact = Compacter…
compact-title = Compacter { $name } ?
compact-description = BeeZip réécrit l'archive sans ce que seules ses versions antérieures utilisent. Les versions qu'il ne conserve pas ne peuvent plus être ouvertes ensuite.
compact-description-size = BeeZip réécrit l'archive sans ce que seules ses versions antérieures utilisent ({ $size } s'il n'en conserve aucune). Les versions qu'il ne conserve pas ne peuvent plus être ouvertes ensuite.
compact = Compacter
compact-keep = Versions antérieures à conserver
compact-keep-none = Seule la version actuelle est conservée.
compact-keep-some = { $count ->
    [one] La version actuelle est conservée, avec la précédente.
   *[other] La version actuelle est conservée, avec les { $count } précédentes.
}
compact-recovery-own = Conserver les siennes : { $amount }
compact-recovery-none = Aucune, comme maintenant
compact-recovery-off = Désactivées : les omettre
compact-recovery-off-hint = L'archive compactée n'en a pas.
compact-recovery-own-hint = Un seul bloc pour toute l'archive compactée, avec la même quantité.

## The tab strip.

tabs-label = Archives ouvertes
tabs-open = Ouvrir
tabs-open-title = Ouvrir une archive (Ctrl+O)
tabs-new = Nouvelle archive
tabs-new-title = Nouvelle archive (Ctrl+N)
tabs-commands = Commandes
tabs-commands-title = Toutes les commandes (Ctrl+K)

## The entry list's columns.

column-name = Nom
column-size = Taille
column-packed = Compressé
column-modified = Modifié le
column-method = Méthode
column-crc = CRC
column-encrypted = Chiffré
column-name-sort = Trier par nom
column-size-sort = Trier par taille
column-packed-sort = Trier par taille compressée
column-modified-sort = Trier par date de modification
column-method-sort = Trier par méthode
column-crc-sort = Trier par CRC
column-encrypted-sort = Trier par chiffrement
# { $share } is a percentage: "36%".
entries-packed-share = { $share } de sa taille
entries-loading = Chargement

## The folder tree.

tree-label = Dossiers
tree-open = Développer { $name }
tree-close = Réduire { $name }
tree-failed = Impossible de lister ce dossier.

job-planning = Planification de { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Comme dans les paramètres : { $value }

## The extract dialog.

extract-title = Extraire { $name }
extract = Extraire
extract-to-title = Extraire vers
extract-show-plan = Afficher le plan
extract-changed-since-signed = { $name } a été modifié après sa signature : ce que vous extrayez n'est peut-être pas ce que le signataire a créé.
extract-anyway = L'extraire quand même
extract-destination = Destination
extract-smart = Dans un dossier portant le nom de l'archive, si elle contient plus d'un élément
extract-all-entries = Toutes les entrées
extract-selected-none = Entrées sélectionnées (aucune)
extract-selected = Entrées sélectionnées ({ $count })
extract-existing = Fichiers existants
extract-overwrite-ask = Demander à chaque fois
extract-overwrite-always = Remplacer
extract-overwrite-newer = Remplacer si la copie de l'archive est plus récente
extract-overwrite-rename = Conserver les deux (renommer le nouveau)
extract-overwrite-never = Ignorer
extract-password-hint = Uniquement pour les entrées chiffrées.
extract-strip = Retirer des dossiers
extract-strip-hint = Retirer ce nombre de dossiers au début de chaque chemin.
extract-links = Créer les liens symboliques qui restent dans la destination
extract-plan-empty = Rien ne serait extrait.
extract-plan = { $count ->
    [one] { $count } entrée serait écrite :
   *[other] { $count } entrées seraient écrites :
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (ignoré : { $why })

job-converting = Conversion de { $name } en { $output }
job-creating = Création de { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Aucun
level-name-fast = Rapide
level-name-balanced = Équilibré
level-name-high = Élevé
level-name-max = Max
level-note-none = Pas de compression
level-note-fast = zstd 3 : le plus rapide
level-note-balanced = zstd 6 : rapide et compact
level-note-high = LZMA2 : plus compact, beaucoup plus lent
level-note-max = LZMA2 : le plus compact, le plus lent
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } est le plus rapide, { $max } le plus compact
# { $value } is a level, or a level's name.
create-default = Par défaut : { $value }.
create-default-configured = Par défaut : { $value }, d'après les paramètres.
create-recovery-hint = Ces données permettent à Réparer de reconstruire octet par octet les parties endommagées de l'archive.
create-recovery-hint-off = Ces données permettent à Réparer de reconstruire octet par octet les parties endommagées de l'archive. Désactivées par défaut.
create-recovery-hint-configured = Ces données permettent à Réparer de reconstruire octet par octet les parties endommagées de l'archive. Par défaut : { $amount }, d'après les paramètres.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (version { $version })
convert-keep-ways = Conserver les accès
convert-keep-ways-count = { $count ->
    [one] Conserver les accès : { $count } accès
   *[other] Conserver les accès : ses { $count } accès
}
create-no-inputs = Ajoutez des fichiers ou des dossiers à compresser.
create-no-output = Choisissez où l'enregistrer.
convert-drops-encryption-password = { $name } est chiffré : donnez un mot de passe à la nouvelle archive, ou écrivez ses entrées sans mot de passe.
convert-drops-encryption-way = { $name } est chiffré : donnez un accès à la nouvelle archive, ou écrivez ses entrées sans chiffrement.
convert-drops-encryption-format = { $name } est chiffré et le format { $format } ne peut pas l'être : écrivez ses entrées sans mot de passe, ou choisissez un autre format.
create-weaker-zip = Le chiffrement zip laisse lisibles les noms, les tailles et les dates, et ses mots de passe se devinent vite. Une archive .bhive cache tout et ralentit chaque tentative.
create-weaker-7z = Le chiffrement 7z ne détecte pas les octets modifiés, et ses mots de passe se devinent plus vite. Une archive .bhive cache tout et ralentit chaque tentative.
create-use-bhive = Utiliser .bhive
inputs-add-files-title = Ajouter des fichiers
inputs-add-folders-title = Ajouter des dossiers
inputs-label = Fichiers et dossiers
inputs-list = Sources
inputs-empty = Ajoutez des fichiers ou des dossiers, ou déposez-les ici.
inputs-remove = Retirer { $name }
convert-title = Convertir { $name }
convert = Convertir
create = Créer
create-instead = Les fichiers vont plutôt dans une nouvelle archive.
convert-source = Source
create-save-as = Enregistrer sous
create-level = Niveau
create-solid = Compresser les fichiers ensemble : plus petit, mais plus lent pour lire un seul fichier
create-threads-hint = Vide pour utiliser le paramètre de la configuration ; 0 signifie un par cœur.
create-password-hint = Laissez vide pour ne pas chiffrer.
create-zipcrypto = ZipCrypto (faible, pour les anciens outils)
create-encrypt-names = Chiffrer aussi les noms de fichiers
convert-who-can-open = Qui peut l'ouvrir
convert-keeps-ways-hint = La nouvelle archive s'ouvre comme { $name }. « Qui peut l'ouvrir » permet de changer cela ensuite.
convert-new-ways = Nouveaux accès, choisis ci-dessous
convert-decrypt = Écrire les entrées chiffrées de { $name } sans mot de passe
convert-or-password = Ou donnez un mot de passe à la nouvelle archive ci-dessus.
convert-or-way = Ou donnez un accès à la nouvelle archive ci-dessus.
convert-cant-encrypt = Le format { $format } ne peut pas être chiffré.
create-volumes = Diviser en volumes
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Une taille comme 100m, 4g ou 700MB. Vide pour un seul fichier.
create-volumes-none = Aucun
create-exclude = Exclure
create-exclude-hint = Un modèle par ligne, comme *.tmp ou node_modules.

job-adding-to = Ajout à { $name }
job-checking = Vérification de { $name }
job-updating = Mise à jour de { $name }

## Adding files to an archive.

edit-overwrite-ask = Demander à chaque fois
edit-overwrite-always = Remplacer l'entrée de l'archive
edit-overwrite-newer = La remplacer si le fichier est plus récent
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Conserver les deux, en ajoutant le nouveau sous le nom « nom (1) »
edit-overwrite-never = Ignorer le fichier
add-no-inputs = Ajoutez des fichiers ou des dossiers à y placer.
add-password-names = Tapez le mot de passe de l'archive : ses noms sont chiffrés.
add-password-new = Tapez un mot de passe pour les nouveaux fichiers, ou ne les chiffrez pas.
add-names-encrypted-hint = Les noms de l'archive sont chiffrés : les nouveaux fichiers prennent donc son mot de passe.
add-unencrypted-hint = Les nouveaux fichiers sont ajoutés sans chiffrement, à côté des fichiers chiffrés.
add-encrypt = Chiffrer les nouveaux fichiers
add-title = Ajouter à { $name }
add = Ajouter
add-into = Dans le dossier
add-into-hint = Un dossier dans l'archive ; vide pour la racine. Il est créé s'il n'existe pas.
add-into-top = La racine de l'archive
add-already-there = Déjà présent
add-already-there-hint = Quand l'archive contient une entrée avec le chemin d'un fichier.
add-method-hint = Pour les nouveaux fichiers.
add-level-whole = Toute l'archive est recompressée à ce niveau.
add-level-own = Le niveau propre à l'archive, { $level }.
add-protection = Protection
add-protection-hint = Les nouveaux fichiers sont chiffrés comme le reste, et les mêmes accès les ouvrent. Pour changer qui peut l'ouvrir, utilisez « Qui peut l'ouvrir ».
add-drops-signatures = { $count ->
    [one] L'ajout modifie son contenu : sa signature est donc supprimée. Signez à nouveau l'archive ici.
   *[other] L'ajout modifie son contenu : ses { $count } signatures sont donc supprimées. Signez à nouveau l'archive ici.
}
add-sign-hint = Signer l'archive une fois les fichiers ajoutés.

## Updating an archive from a folder.

update-title = Mettre à jour { $name } depuis un dossier
update-no-folder = Choisissez le dossier à partir duquel la mettre à jour.
update-nothing = Rien à mettre à jour : l'archive correspond au dossier.
update-new = Nouveau
update-changed = Modifié
update-unchanged = Inchangé
update-gone = Disparu
update-description = Les nouveaux fichiers sont ajoutés et ceux qui ont changé sont remplacés. Le reste de l'archive n'est pas touché.
update = Mettre à jour
update-folder = Dossier
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Ses fichiers se trouvent dans l'archive sous { $path }/, comme Ajouter un dossier les enregistre.
update-folder-placeholder = Le dossier sur le disque
update-into-hint = Le dossier de l'archive dans lequel il a été ajouté ; vide pour la racine.
update-changes = Modifications
update-remove = Retirer les fichiers qui ont disparu
update-content = Comparer le contenu (plus lent)
update-content-hint = Un fichier dont les octets diffèrent est considéré comme modifié.
update-time-hint = Un fichier dont la taille ou la date de modification diffère est considéré comme modifié.
update-protection-hint = Les nouveaux fichiers sont chiffrés comme le reste, et les mêmes accès les ouvrent.
update-drops-signatures = { $count ->
    [one] La mise à jour modifie son contenu : sa signature est donc supprimée. Signez à nouveau l'archive ici.
   *[other] La mise à jour modifie son contenu : ses { $count } signatures sont donc supprimées. Signez à nouveau l'archive ici.
}
update-sign-hint = Signer l'archive une fois mise à jour.
update-plan = Ce qui changerait
update-checking = Vérification de { $name }…
update-more = { $count ->
    [one] { $count } autre modification
   *[other] { $count } autres modifications
}

job-deleting-from = Suppression dans { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Renommage de { $what } dans { $name }

sign-again-deleting = La suppression a retiré ses signatures. Signer à nouveau l'archive ?
sign-again-renaming = Le renommage a retiré ses signatures. Signer à nouveau l'archive ?
delete-cant-undo = Cette action est irréversible.
rename-question = Renommer { $from } en { $to } ?
rename-new-name = Nouveau nom pour { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } a été modifié
changed-question = Le mettre à jour dans { $name } ?

## A program opened from an archive.

run-title = Exécuter { $name } depuis { $archive } ?
run-description = Les programmes provenant d'archives peuvent endommager votre ordinateur. Windows le vérifie d'abord, comme pour un téléchargement.
run = Exécuter

folders-list = Dossiers ouverts
folders-heading = Ouvertes comme dossiers
folders-copy-of = Une copie de { $archive }
folders-open-name = Ouvrir { $name }
folders-open-in-explorer = Ouvrir { $path } dans l'Explorateur de fichiers
folders-open = Ouvrir
folders-close-name = Fermer { $name }
folders-close-hint = Fermer : le dossier disparaît
folders-closing-busy = Fermeture…
folders-offer-title = Ouvrir { $name } comme dossier
folders-offer-description = Windows peut afficher les archives comme des dossiers grâce à son Projected File System, une fonctionnalité facultative. L'activer ? (Windows demande l'autorisation.)
folders-extract-instead = Extraire plutôt
folders-turn-on = Activer
folders-offer-note = « Extraire plutôt » place une copie de l'archive dans le dossier : elle occupe de l'espace disque, et « Fermer » la supprime.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows doit d'abord redémarrer
folders-no-projfs-restart = Son Projected File System est activé, et affichera les archives comme des dossiers après le redémarrage de Windows. BeeZip peut plutôt extraire une copie de { $name } dans le dossier.
folders-no-projfs-declined-title = Le Projected File System n'a pas été activé
folders-no-projfs-declined = Windows n'a pas obtenu l'autorisation de l'activer. BeeZip peut plutôt extraire une copie de { $name } dans le dossier.
folders-no-projfs-unsupported-title = Cette version de Windows ne peut pas afficher les archives comme des dossiers
folders-no-projfs-unsupported = Son Projected File System n'est pas disponible ici. BeeZip peut plutôt extraire une copie de { $name } dans le dossier.
folders-no-projfs-failed-title = Impossible d'utiliser le Projected File System
folders-no-projfs-failed = BeeZip peut plutôt extraire une copie de { $name } dans le dossier.
folders-copy-note = La copie occupe de l'espace disque, et « Fermer » la supprime.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = l'archive
folders-move-title = Déplacer les fichiers de { $name } vers
folders-close-question = Fermer { $name } ?
folders-keep = Conserver
folders-put = Mettre dans l'archive
folders-move = Déplacer…
folders-your-files = Vos fichiers
folders-more = { $count ->
    [one] et { $count } autre
   *[other] et { $count } autres
}
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] « Conserver » le place dans « { $folder } », à côté du dossier. « Déplacer… » le place dans un dossier de votre choix.
   *[other] « Conserver » les place dans « { $folder } », à côté du dossier. « Déplacer… » les place dans un dossier de votre choix.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] « Mettre dans l'archive » le place dans { $archive }, et en retire ce qui a disparu du dossier.
       *[other] « Mettre dans l'archive » les place dans { $archive }, et en retire ce qui a disparu du dossier.
    }
   *[no] { $count ->
        [one] « Mettre dans l'archive » le place dans { $archive }.
       *[other] « Mettre dans l'archive » les place dans { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Laissez vide pour ne pas définir de mot de passe.
password-hide = Masquer le mot de passe
password-show = Afficher le mot de passe
password-suggest = En suggérer un
password-suggest-hint = Six mots aléatoires : environ 77 bits
password-cost = Coût par tentative
password-cost-standard = Standard : environ 0,3 s pour ouvrir, nécessite 1 Go de mémoire
password-cost-strong = Fort : environ 1 s pour ouvrir, nécessite 2 Go de mémoire
filter-certificates = Certificats
filter-certificates-with-keys = Certificats avec clés
recipients-pick-title = Chiffrer pour des certificats
recipients-label = Personnes et clés
recipients-hint = Chiffrez pour la clé publique ou le certificat de quelqu'un : cette personne ouvre l'archive avec sa clé privée.
recipients-chips = Chiffré pour
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… ou age1pq1…, ou le nom d'un contact
recipients-input = Clé publique ou contact
recipients-add-contact = Ajouter un contact
recipients-add-contact-option = Ajouter un contact…
recipients-add-certificate = Ajouter un certificat
recipients-add-certificate-option = Ajouter un certificat…
certificate-file = Fichier de certificat…
protection-recovery-key = Créer une clé de récupération : 48 chiffres qui l'ouvrent quand tout le reste échoue, affichés une seule fois
protection-this-pc = Permettre à ce PC de l'ouvrir, avec une clé stockée dans son TPM qui ne le quitte jamais
protection-pin = Code PIN pour Ce PC
protection-pin-placeholder = Un code PIN (facultatif)
protection-pin-hint = Le TPM protège un code PIN contre les tentatives répétées. Sans code PIN, toute personne connectée à ce PC avec votre compte peut l'ouvrir.
protection-security-key = Permettre à une clé de sécurité de l'ouvrir : Windows demande de toucher la clé
protection-windows-hello = Permettre à Windows Hello de l'ouvrir : votre visage, une empreinte digitale ou son code PIN, sur ce PC uniquement
sign-with-pick-title = Signer avec un fichier de certificat
sign-with = Signer avec
sign-with-hint = Une signature montre qui a créé l'archive, et que rien n'y a changé depuis.
sign-with-chips = Signé avec
sign-with-none = Aucune clé de signature : créez-en une dans les paramètres
sign-with-dont = Ne pas signer
sign-with-add = Ajouter un signataire…

job-reading-who-can-open = Lecture des accès de { $name }
job-removing-way = Retrait d'un accès à { $name }
job-adding-ways = Ajout d'accès à { $name }
job-new-key = Création d'une nouvelle clé pour { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind } : { $label }
new-key-title = Créer une nouvelle clé
new-key-description = Chaque fichier est à nouveau scellé sous une nouvelle clé et chaque accès est reconstruit : quiconque a conservé l'ancienne clé ne peut donc pas ouvrir les versions ultérieures.
new-key-recipients = Reconstruire les accès de ces personnes ? L'archive indique qui elles sont, mais quiconque détenait sa clé a pu modifier cela : vérifiez chaque clé ou certificat.
new-key-recipients-list = Destinataires
new-key-recipient-own = { $way }, votre clé { $name }
new-key-recipient-contact = { $way }, votre contact { $name }
new-key-certificate = Seul le sujet du certificat est connu ici, tel que l'archive l'indique : vérifiez auprès de son propriétaire avant de reconstruire cet accès.
new-key-password-hint = { $count ->
    [one] Tapez à nouveau son mot de passe, ou un nouveau : l'ancien ne peut pas être relu. Laissez vide pour supprimer le mot de passe.
   *[other] Tapez à nouveau son mot de passe, ou un nouveau : l'ancien ne peut pas être relu. L'archive a { $count } mots de passe ; la nouvelle clé n'en a qu'un. Laissez vide pour supprimer le mot de passe.
}
new-key-recovery-key = La clé de récupération est remplacée par une nouvelle, affichée une seule fois : l'ancienne cesse de fonctionner.
new-key-security-key = Chaque clé de sécurité doit être touchée.
new-key-windows-hello = Windows Hello demande votre visage, une empreinte digitale ou son code PIN.
new-key-this-pc = Ce PC peut demander son code PIN.
new-key-keep-portable = Conservez au moins un accès qui fonctionne sur une autre machine.
who-remove-question = Retirer { $way } de { $name } ?
who-remove-body = Cet accès n'ouvrira plus l'archive. Quelqu'un qui l'a ouverte auparavant a pu en conserver la clé : une nouvelle clé l'empêche d'ouvrir les versions ultérieures.
remove = Retirer
who-title = Qui peut ouvrir { $name }
who-new-key-hint = Tout sceller sous une nouvelle clé
who-new-key = Nouvelle clé…
who-add-to-archive = Ajouter à l'archive
who-add-way = Ajouter un accès…
who-reading = Lecture…
who-ways = Accès
who-your-key = (votre clé { $name })
who-contact = (contact { $name })
who-this-pc-only = Sur ce PC uniquement.
who-post-quantum = Post-quantique.
who-classic = Classique : un ordinateur quantique pourrait l'ouvrir.
who-last-stays = Le dernier accès qui fonctionne sur une autre machine reste
who-resists-quantum = Résiste aux ordinateurs quantiques : chaque accès est post-quantique.
who-doesnt-resist-quantum = Ne résiste pas aux ordinateurs quantiques : certains accès utilisent des clés classiques.
who-removing-note = Retirer un accès ne revient pas à le reprendre : quelqu'un qui a ouvert l'archive auparavant a pu en conserver la clé. Une nouvelle clé l'empêche d'ouvrir les versions ultérieures.
who-add-password = Ajouter un mot de passe
who-add-password-hint = Laissez vide pour n'ajouter aucun mot de passe.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Utiliser une clé de sécurité ou Windows Hello
unlock-use-this-pc = Utiliser Ce PC ou votre certificat
unlock-use-certificate = Utiliser votre certificat
unlock-use-key = Utiliser votre clé
unlock-use-password = Utiliser le mot de passe
unlock-use-recovery-key = Utiliser la clé de récupération
unlock-note-security-key = Windows demande une pression sur la clé, un code PIN ou votre visage.
unlock-note-pin = Windows peut demander un code PIN.
unlock-with-this-pc = Déverrouiller avec Ce PC
unlock-pin-warning = Windows bloque le TPM pendant quelques heures après plusieurs codes PIN incorrects. En cas de doute, ouvrez l'archive autrement.
unlock = Déverrouiller
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title } : l'archive est chiffrée.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = L'archive ne s'est pas ouverte : { $reason }
unlock-failed = L'archive ne s'est pas ouverte. Réessayez, ou utilisez un autre accès.
unlock-recovery-key-hint = 48 chiffres, en 8 groupes de 6.
unlock-here = Sur cette machine
unlock-elsewhere = Autres accès
unlock-not-here = { $way } : pas sur cette machine
unlock-this-job = BeeZip utilise ce que vous tapez pour cette tâche uniquement, et ne l'enregistre jamais.

job-signing = Signature de { $name }
job-removing-signatures = Retrait des signatures de { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Clé de récupération BeeZip pour { $name }
recovery-key-sheet-opens = Elle ouvre { $path } quand tous les autres accès échouent.
recovery-key-sheet-keep-away = Quiconque la possède peut ouvrir l'archive : conservez-la en lieu sûr, loin de l'archive.
recovery-key-sheet-keep = Quiconque la possède peut ouvrir l'archive : conservez-la en lieu sûr.
recovery-key-copied = Copiée. Collez-la en lieu sûr avant de copier autre chose.
recovery-key-no-clipboard = Impossible d'accéder au Presse-papiers. Sélectionnez la clé et copiez-la.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } clé de récupération.txt
recovery-key-saved = Enregistrée dans { $path }. Conservez le fichier ailleurs qu'à côté de l'archive.
recovery-key-saving = Enregistrement de la clé de récupération
recovery-key-printed = Envoyée à l'imprimante. Conservez la page en lieu sûr.
recovery-key-title = Votre clé de récupération
recovery-key-description = Elle ouvre { $name } quand tous les autres accès échouent. BeeZip l'affiche cette seule fois et ne la conserve pas.
recovery-key-copy = Copier
recovery-key-save = Enregistrer…
recovery-key-print = Imprimer…
recovery-key-keep-hint = Quiconque la possède peut ouvrir l'archive. Conservez-la loin de l'archive : sur papier, ou dans un gestionnaire de mots de passe.
recovery-key-noted = Je l'ai notée

## Signing a .bhive.

sign-title = Signer { $name }
sign-description = Une signature montre qui a créé le contenu de l'archive, et que rien n'y a changé depuis. Modifier qui peut l'ouvrir conserve les signatures ; modifier ses fichiers les supprime.
sign = Signer
sign-its-signatures = Ses signatures
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Retirer la signature de { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Vos clés qui l'ont déjà signée : { $names }.

job-adding-contact = Ajout de { $name } à vos contacts

## A .bhive's signatures.

signature-status-valid = Valide
signature-status-changed = Ne correspond pas : l'archive a été modifiée après sa signature
signature-status-unknown-algorithm = Vérification impossible : un algorithme que BeeZip ne connaît pas
signature-status-not-checked = Vérification impossible
contact-added = { $name } est un contact
contact-added-body = Ses signatures affichent désormais son nom.
contact-adding = Ajout du contact
contact-name = Nom du contact
contact-name-placeholder = Son nom
contact-add = Ajouter aux contacts
signature-check-certificate = Le système ne fait pas confiance à ce certificat. Vérifiez son empreinte, { $fingerprint }, auprès du signataire, par téléphone ou en personne, avant de l'ajouter.
signature-check-fingerprint = Vérifiez l'empreinte auprès du signataire, par téléphone ou en personne, avant de l'ajouter.
signatures-title = Signatures de { $name }
signature-signed-by = Signé par
signature-certificate-for = Certificat de
signature-as-certificate-says = { $subject }, selon le certificat
signature-status = État
signature-known = Connu
signature-not-known = Non : ni l'une de vos clés, ni celle d'un contact, ni un certificat approuvé par le système
signature-fingerprint = Empreinte
signature-certificate-fingerprint = Empreinte du certificat
signature-issued-by = Émis par
signature-algorithm = Algorithme
signature-algorithm-post-quantum = { $name }, post-quantique
signature-signed-at = Signé le
signature-claimed = { $time }, selon le signataire : non prouvé
signature-note = Remarque
# { $note } comes from the engine, in English.
signature-cant-add = Impossible de l'ajouter à vos contacts : { $note }.
signature-untrusted = Le système ne fait pas confiance à ce certificat. Vérifiez l'empreinte auprès du signataire avant de faire confiance à ce qu'il a signé.
signature = Signature
signature-line-certificate-for = certificat de { $subject }
signature-details = Détails…

job-adding-recovery-data = Ajout de données de récupération à { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } semble endommagé. Ses données de récupération pourraient le réparer.
damage-looks-because = { $name } semble endommagé : { $message }. Ses données de récupération pourraient le réparer.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name } : { $line }
damage-line-more = { $name } : { $line } { $more }
damage-lost = Ce qu'elles ne peuvent pas réparer est perdu : { $message }.
damage-reads-in-full = Chaque entrée reste entièrement lisible.
damage-uncovered = { $name } est endommagé là où ses données de récupération ne le couvrent pas.
damage-uncovered-because = { $name } est endommagé là où ses données de récupération ne le couvrent pas : { $message }.
damage = Dégâts
repair-button = Réparer…
damage-has-recovery-data = L'archive contient des données de récupération, qui pourraient la réparer.
recovery-remove-question = Retirer les données de récupération de { $name } ?
recovery-remove-body = BeeZip réécrit l'archive sans elles, comme lors d'un compactage. « Réparer » ne pourra ensuite plus remédier à ses dégâts.
recovery-none = Aucune
recovery-add-button = Ajouter des données de récupération…
recovery-remove-hint = Réécrire l'archive sans ses données de récupération
recovery-remove-button = Retirer…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Il y a désormais { $mends } ; { $before } → { $after }.
recovery-added = Données de récupération ajoutées à { $name }
recovery-add-title = Ajouter des données de récupération à { $name }
recovery-add-description = Les données de récupération permettent à Réparer de reconstruire octet par octet les parties endommagées de l'archive. Elles sont ajoutées à la fin du fichier : elles ne nécessitent donc aucun mot de passe, conservent les signatures et n'ajoutent aucune version.
recovery-adding = Ajout…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = L'archive contient actuellement des données de récupération : { $line }. Ce que vous ajoutez couvre toute l'archive ; ce qu'elle contient reste jusqu'au compactage de l'archive.
recovery-amount = Quantité
recovery-amount-hint = Une part de la taille de l'archive. Plus elle est grande, plus les dégâts réparables sont importants, et plus le fichier grossit d'autant.

## Repairing a damaged .bhive.

repair-no-file = Choisissez le fichier à écrire.
repair-same-file = Choisissez un autre fichier, ou réparez l'archive sur place.
repair-lost = { $count ->
    [one] { $count } partie était plus endommagée que ce que les données de récupération réparent, et a été laissée telle quelle : les fichiers dont des octets s'y trouvent sont illisibles.
   *[other] { $count } parties étaient plus endommagées que ce que les données de récupération réparent, et ont été laissées telles quelles : les fichiers dont des octets s'y trouvent sont illisibles.
}
repair-cut-short = Une modification de l'archive avait été interrompue : l'archive réparée est ramenée à la version { $version }, la dernière complète ({ $before } → { $after }).
repair-nothing-mended = Rien dans { $name } n'a pu être réparé.
repair-nothing-needed = Rien dans { $name } n'avait besoin d'être réparé.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Reconstruction octet par octet de { $rebuilt }.
repair-mended-where-it-is = { $name } est réparé là où il se trouve.
repair-title = Réparer { $name }
repair-showing = Affichage de l'archive réparée
repair-open-it = L'ouvrir
repair-mended-archive-label = L'archive réparée :
repair-description = BeeZip compare l'archive à ses données de récupération et reconstruit octet par octet ce qui est endommagé.
repair-repairing = Réparation…
repair = Réparer
repair-mended-archive = Archive réparée
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = À côté, sous le nom { $name }
repair-to-file = Dans un autre fichier
repair-the-mended-archive = L'archive réparée
repair-in-place = Par-dessus { $name }, sur place
repair-failing-disk = Sur un disque défaillant, un nouveau fichier ailleurs est plus sûr.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Annulé. Les fichiers dont l'écriture avait commencé ont été supprimés.
job-cancelled = Annulé.
# A line in a job's copied log.
job-log-warning = Avertissement : { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text } ; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Modifierait { $count } entrée dans { $name }
   *[other] Modifierait { $count } entrées dans { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {" ; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] { $count } fichier ajouté
   *[other] { $count } fichiers ajoutés
}
edit-replaced = { $count ->
    [one] { $count } entrée remplacée
   *[other] { $count } entrées remplacées
}
edit-removed = { $count ->
    [one] { $count } entrée supprimée
   *[other] { $count } entrées supprimées
}
edit-renamed = { $count ->
    [one] { $count } entrée renommée
   *[other] { $count } entrées renommées
}
# The last part was added files.
edit-done-to = { $parts } à { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } dans { $name }
# The last part was removed entries.
edit-done-from = { $parts } de { $name }
edit-nothing = Rien n'a changé dans { $name }
edit-unchanged = { $count ->
    [one] { $count } fichier inchangé
   *[other] { $count } fichiers inchangés
}
edit-in-place = enregistré sur place
edit-copied = { $count ->
    [one] { $count } entrée copiée telle quelle
   *[other] { $count } entrées copiées telles quelles
}
edit-recompressed = { $count ->
    [one] { $count } entrée recompressée
   *[other] { $count } entrées recompressées
}
edit-skipped = { $count ->
    [one] { $count } fichier ignoré
   *[other] { $count } fichiers ignorés
}
edit-unencrypted = { $count ->
    [one] { $count } nouveau fichier non chiffré
   *[other] { $count } nouveaux fichiers non chiffrés
}
summary-volumes = { $count ->
    [one] { $count } volume
   *[other] { $count } volumes
}
summary-extract-would = { $count ->
    [one] Extrairait { $count } entrée dans { $dest }
   *[other] Extrairait { $count } entrées dans { $dest }
}
summary-skipped = { $count ->
    [one] { $count } ignoré
   *[other] { $count } ignorés
}
summary-renamed = { $count ->
    [one] { $count } renommé
   *[other] { $count } renommés
}
summary-extracted = { $count ->
    [one] { $count } fichier extrait, { $size }, dans { $dest }
   *[other] { $count } fichiers extraits, { $size }, dans { $dest }
}
summary-create-would = { $count ->
    [one] Ajouterait { $count } entrée
   *[other] Ajouterait { $count } entrées
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Écrit dans { $what } : { $count } fichier, compressé de { $before } à { $after } ({ $ratio })
   *[other] Écrit dans { $what } : { $count } fichiers, compressés de { $before } à { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } entrée intacte ({ $size } lus)
   *[other] Les { $count } entrées sont intactes ({ $size } lus)
}
summary-versions = { $count ->
    [one] { $count } version
   *[other] { $count } versions
}
summary-versions-cut-short = { $count ->
    [one] { $count } version ; la dernière modification a été interrompue
   *[other] { $count } versions ; la dernière modification a été interrompue
}
summary-compacted = { $count ->
    [one] Compactage de { $name } : { $count } version conservée
   *[other] Compactage de { $name } : { $count } versions conservées
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Données de récupération ajoutées à { $name } : { $mends }
summary-convert-would = { $count ->
    [one] Écrirait { $count } entrée
   *[other] Écrirait { $count } entrées
}
summary-converted = { $count ->
    [one] Écrit dans { $what } : { $count } fichier, de { $before } à { $after }
   *[other] Écrit dans { $what } : { $count } fichiers, de { $before } à { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text } ; { $count } entrée que le format ne peut pas contenir a été omise
   *[other] { $text } ; { $count } entrées que le format ne peut pas contenir ont été omises
}
summary-opened = Ouvert : { $path }
summary-wrote = Écrit : { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } accès, post-quantique
       *[other] { $count } accès, tous post-quantiques
    }
    [some] { $count ->
        [one] { $count } accès, classique
       *[other] { $count } accès, dont certains classiques
    }
   *[none] { $count ->
        [one] { $count } accès
       *[other] { $count } accès
    }
}
summary-signatures = { $count ->
    [0] Plus aucune signature
    [one] { $count } signature désormais
   *[other] { $count } signatures désormais
}
summary-folders = { $count ->
    [one] { $count } dossier ouvert
   *[other] { $count } dossiers ouverts
}
summary-projfs-on = Projected File System de Windows : activé
summary-projfs-off = Projected File System de Windows : désactivé
summary-projfs-restart_needed = Projected File System de Windows : activé après le redémarrage de Windows
summary-projfs-unsupported = Projected File System de Windows : non disponible ici
summary-enabled-on = Projected File System de Windows activé
summary-enabled-restart_needed = Projected File System de Windows activé : il fonctionnera après le redémarrage de Windows
summary-enabled-declined = Le Projected File System de Windows n'a pas été activé : Windows n'a pas obtenu l'autorisation
summary-key-made = Clé créée : { $name } ({ $fingerprint })
summary-key-added = Ajouté : { $name } ({ $fingerprint })
summary-key-deleted = Supprimé : { $name }
summary-key-exported = Clé exportée
summary-keys = { $count ->
    [one] { $count } clé
   *[other] { $count } clés
}
summary-certificates = { $count ->
    [one] { $count } certificat
   *[other] { $count } certificats
}
job-no-clipboard = Impossible d'accéder au Presse-papiers
job-no-clipboard-body = Sélectionnez plutôt le texte de la tâche et copiez-le.
job-copy-hint = Copier le titre, le résultat et le journal de la tâche
job-copied = Copié
job-progress-bytes = { $done } sur { $total }
job-progress-entries = { $count ->
    [one] { $done } sur { $count } entrée
   *[other] { $done } sur { $count } entrées
}
job-progress-entries-done = { $count ->
    [one] { $count } entrée
   *[other] { $count } entrées
}
job-not-done = Non terminé
job-hide-log = Masquer le journal
job-log = Journal ({ $count })
job-show-report = Afficher le rapport
job-log-label = { $title } : journal
job-log-more = { $count ->
    [one] { $count } ligne de plus : « Copier » copie tout le journal.
   *[other] { $count } lignes de plus : « Copier » copie tout le journal.
}
jobs-none = Aucune tâche
jobs-finished = { $count ->
    [one] { $count } tâche terminée
   *[other] { $count } tâches terminées
}
jobs-running = { $count ->
    [one] { $count } tâche en cours
   *[other] { $count } tâches en cours
}
jobs = Tâches
jobs-resize = Redimensionner le panneau des tâches
jobs-clear = Effacer les tâches terminées
jobs-hide = Masquer
jobs-show = Afficher
jobs-list = Liste des tâches

## The report of an extraction that met unsafe entries.

report-title = Entrées qui n'ont pas été extraites telles quelles
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title } : { $error }
report-skipped = Ignorées ({ $count })
report-renamed = Renommées ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = est devenu
report-empty = Le rapport est vide.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Rien n'a été écrit. Ce qui ne peut pas être réparé est perdu ; l'extraction récupère quand même chaque fichier que les dégâts n'atteignent pas.
job-window-not-extracted = Non extrait : l'archive a été modifiée après sa signature.
job-window-changed-title = { $name } a été modifié après sa signature
job-window-dont-extract = Ne pas extraire
job-window-extract-anyway = L'extraire quand même
job-window-changed-warning = Ce que vous extrayez n'est peut-être pas ce que le signataire a créé.
job-window-already-there = { $name } existe déjà
job-window-skip = Ignorer
job-window-keep-both = Conserver les deux
job-window-replace = Remplacer
job-window-add-to-it = Y ajouter
job-window-add-to-it-hint = « Y ajouter » ajoute les fichiers à l'archive existante, en demandant quoi faire de ceux qu'elle contient déjà.
job-window-keep-both-hint = « Conserver les deux » écrit { $name } à côté.
# How long a job has left: "2 min left".
job-time-left = Temps restant : { $time }
job-window-open-folder = Ouvrir le dossier
job-window-skipped = Ignoré : l'archive est restée telle quelle.
job-window-done = Terminé
job-window-cancelled = Annulé
job-window-failed = Échec : { $title }
job-window-some-failed = { $failed ->
    [one] Terminé, avec { $failed } échec sur { $count }
   *[other] Terminé, avec { $failed } échecs sur { $count }
}
# Which step runs: "2 of 3".
job-window-position = { $position } sur { $count }
job-window-results = Résultats

## Password and overwrite prompts.

password-needed = Mot de passe requis
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title } : « { $name } » est chiffré.
password-this-job = BeeZip l'utilise pour cette tâche uniquement, et ne l'enregistre jamais.
overwrite-Replace = Remplacer
overwrite-ReplaceAll = Tout remplacer
overwrite-Skip = Ignorer
overwrite-SkipAll = Tout ignorer
overwrite-Rename = Conserver les deux
overwrite-already-in = { $name } existe déjà dans { $archive }
overwrite-exists = Un fichier portant ce nom existe déjà
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = « Remplacer » met le nouveau fichier à sa place ; « Conserver les deux » l'ajoute sous un nouveau nom, comme « nom (1).txt ».
overwrite-extracting-hint = « Conserver les deux » l'extrait sous un nouveau nom, comme « nom (1).txt ».

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = tous
bench-cell-all-threads = { $cell }, tous les threads
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } thread
   *[other] { $cell }, { $count } threads
}
bench-mbps = { $speed } Mo/s
bench-seconds = { $seconds } s
bench-speed-across = Vitesse affichée
bench-compression-speed = Vitesse de compression
bench-decompression-speed = Vitesse de décompression
bench-codecs = Codecs
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 thread · ■ quelques threads · ◆ tous les threads
bench-empty = Chaque cellule s'affiche ici dès qu'elle est terminée.
bench-axis-compression = Vitesse de compression, Mo/s (échelle logarithmique)
bench-axis-decompression = Vitesse de décompression, Mo/s (échelle logarithmique)
bench-axis-size = Taille après compression (plus petite en haut)
bench-tip-size = { $percent } de la taille ({ $size })
bench-tip-compressing = Compression : { $speed }, { $memory } de mémoire
bench-tip-decompressing = Décompression : { $speed }, { $memory } de mémoire
bench-results = Résultats du banc d'essai
bench-codec = Codec
bench-compressing = Compression
bench-decompressing = Décompression
bench-memory-compressing = Mémoire en compression
bench-memory-decompressing = Mémoire en décompression
bench-time = Durée
# { $error } comes from the engine, in English.
bench-cell-failed = Échec : { $error }
bench-grid-default = Les codecs et niveaux courants (environ 10 secondes)
bench-grid-full = Chaque codec à chaque niveau (quelques minutes)
bench-grid-threads = zstd et xz sur 1, 4 et tous les threads (64 Mo, environ une minute)
bench = Banc d'essai
bench-pick-title = Banc d'essai sur un fichier
bench-description = Chaque codec compresse et décompresse un échantillon en mémoire. Rien n'est écrit.
bench-sample = Échantillon
bench-sample-own = Celui de BeeZip : 8 Mo de texte, de JSON, de code, de tables binaires et d'octets aléatoires
bench-sample-file = Un fichier, lu en 16 tranches réparties sur toute sa longueur
bench-file = Fichier
bench-cells-label = Cellules
bench-cancelled = { $cells ->
    [one] Annulé après { $cells } cellule, { $secs } s.
   *[other] Annulé après { $cells } cellules, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } cellule en { $secs } s, sur { $cpus } processeurs logiques.
   *[other] { $cells } cellules en { $secs } s, sur { $cpus } processeurs logiques.
}
bench-failed = { $count } en échec.
bench-cell-of = Cellule { $cell } sur { $count } : { $current }
bench-preparing = Préparation de l'échantillon…

## About BeeZip, and the update banner.

about-notices-failed = Impossible de charger les avis. THIRD_PARTY_NOTICES.md se trouve à côté de BeeZip.exe.
about-loading = Chargement…
about-checking = Vérification…
about-up-to-date = BeeZip { $version } est la dernière version.
about-available-download = BeeZip { $version } est disponible : la bannière sous les onglets permet de le télécharger.
about-available-install = BeeZip { $version } est disponible : la bannière sous les onglets permet de l'installer.
about-store = Le Microsoft Store maintient cette copie de BeeZip à jour.
about-check = Rechercher des mises à jour
about-update-check = Recherche de mises à jour
about-title = À propos de BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, build { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, build { $profile }, commit { $commit }.
about-license = Sous licence MIT ou Apache-2.0, au choix.
about-formats = Formats
about-read = Lecture
about-encrypt = Chiffrement
about-codecs = Codecs : { $codecs }. Chaque format peut être divisé en volumes (« a.zip.001 »…), et une archive fractionnée s'ouvre depuis n'importe laquelle de ses parties.
about-notices = Avis de tiers
update-downloading-share = Téléchargement… { $share }
update-downloading = Téléchargement…
update-waiting = { $count ->
    [one] En attente de la fin d'une tâche…
   *[other] En attente de la fin de { $count } tâches…
}
update-installing = Installation ; BeeZip redémarre…
update-available = BeeZip { $version } est disponible.
update-whats-new = Nouveautés
update-download = Télécharger
update-when-jobs-finish = Mettre à jour à la fin des tâches
update-and-restart = Mettre à jour et redémarrer

## Copy as CLI.

cli-no-clipboard = Impossible d'accéder au Presse-papiers. Sélectionnez la ligne ci-dessus et copiez-la.
cli-copy-hint = Copier la commande beezip qui fait la même chose
cli-copy = Copier en tant que commande
cli-password-left-out = Le mot de passe est omis ; la commande le demande.

## The preview pane.

preview-too-big = Cette image dépasse 16 Mo : elle est trop grande pour l'aperçu. Extrayez-la pour l'ouvrir.
preview-cancelled = L'aperçu a été annulé.
preview-first-64k = Affichage des 64 premiers Ko.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Certains octets n'étaient pas en UTF-8 et s'affichent comme �.
preview-load-more = Charger la suite
preview-sha256-no-clipboard = Sélectionnez plutôt le SHA-256 et copiez-le.
preview-copy-sha256 = Copier le SHA-256
preview-copy-sha256-hint = Copier le SHA-256 du fichier
preview-select = Sélectionnez un fichier pour en afficher l'aperçu.
preview-solid = Cette archive est solide : l'aperçu d'un fichier décode tout ce qui est stocké avant lui dans son bloc, ce qui peut prendre un moment.
preview-files = Aperçu des fichiers

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Commandes
palette-placeholder = Tapez une commande ou une action…
palette-no-match = Aucune commande ne correspond.
# The list of what matches what was typed, for screen readers.
palette-matches = Suggestions
form-no-arguments = Cette commande ne prend aucun argument.
form-choose = Choisir…
form-default = Par défaut
form-one-per-line = Un par ligne

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (double-cliquez pour la largeur par défaut)
splitter-hint-height = { $label } (double-cliquez pour la hauteur par défaut)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Ouvre les archives, post-quantique (age1pq1…)
key-kind-classic = Ouvre les archives, classique (age1…), pour les anciens outils age
key-kind-signing = Signe les archives (bzsig1…)
key-kind-short-post-quantum = Ouvre les archives, post-quantique
key-kind-short-classic = Ouvre les archives, classique
key-kind-short-signing = Signe les archives
key-kind-short-certificate = Certificat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, émis par { $issuer }
contact-certificate-self = { $who }, auto-signé
contact-certificate-until = { $text }, jusqu'au { $day }
contact-certificate-expired = { $text }, expiré le { $day }
keys-sealed-windows = Les clés privées sont scellées par Windows pour votre compte, et ne quittent jamais ce PC sauf si vous les sauvegardez.
keys-sealed-macos = Les clés privées sont conservées dans votre trousseau de session, et ne quittent jamais ce Mac sauf si vous les sauvegardez.
keys-sealed-other = Les clés privées sont conservées dans des fichiers que vous seul pouvez lire, comme age et ssh le font pour les leurs.
keys-no-clipboard-body = Cliquez sur la fenêtre et réessayez.
keys-backup-title = Sauvegarder { $name }
keys-backup-description = Quiconque la possède peut ouvrir ce que la clé ouvre, ou signer en votre nom. Conservez-la hors ligne, en lieu sûr.
keys-private-copied = Clé privée copiée
keys-certificate-copied = Certificat de { $name } copié
keys-public-copied = Clé publique de { $name } copiée
keys-show-private-question = Afficher la clé privée de { $name } ?
keys-show-private-body = { $signing ->
    [yes] Quiconque la possède peut ouvrir ce qu'elle ouvre, ou signer en votre nom.
   *[no] Quiconque la possède peut ouvrir ce qu'elle ouvre.
}
keys-show-it = L'afficher
keys-delete-own-signing = Vous ne pourrez plus signer avec cette clé.
keys-delete-own = Les archives que seule cette clé ouvre ne pourront plus être ouvertes.
keys-delete-contact = Les archives que vous créez ne proposeront plus ce contact.
keys-delete-question = Supprimer { $name } ?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, date d'ajout : { $date }
# { $reason } comes from the system, in English.
keys-refused = Ses signatures sont reconnues ; impossible de chiffrer des archives pour ce contact : { $reason }
keys-copy-certificate = Copier le certificat de { $name }
keys-copy-public = Copier la clé publique de { $name }
keys-copy-certificate-hint = Copier le certificat (PEM)
keys-copy-public-hint = Copier la clé publique, pour la partager
keys-backup-hint = Afficher la clé privée, pour une sauvegarde
keys-backup = Sauvegarder…
keys-delete-name = Supprimer { $name }
keys-ready = La clé { $name } est prête
keys-ready-signing = Choisissez-la sous « Signer avec ».
keys-ready-share = Partagez sa clé publique pour que d'autres puissent chiffrer pour vous.
keys-make = Créer une clé
keys-name-placeholder = Un nom, par exemple Travail
keys-what-for = Utilisation
keys-make-button = Créer
keys-add = Ajouter une clé ou un certificat
filter-keys-certificates = Clés et certificats
keys-one-of-yours = { $name } est l'une de vos clés
keys-add-hint = Une clé publique (age1…, age1pq1…, bzsig1…) ou le certificat de quelqu'un (.cer, .crt, .der, .pem) devient un contact ; une clé privée devient l'une des vôtres.
keys-whose = À qui elle appartient
keys-paste-instead = Coller plutôt
keys-key = Clé
keys-paste-placeholder = Collez la clé ou le certificat ici
keys-from-file = À partir d'un fichier…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Chiffrement et signature possibles
certificate-can-encrypt = Chiffrement possible
certificate-can-sign = Signature possible
certificate-cant = Inutilisable
certificate-key-software = sa clé privée est ici
certificate-key-smart-card = sa clé privée est sur une carte à puce
certificate-key-tpm = sa clé privée est dans le TPM
certificate-key-file = sa clé privée est dans un fichier
certificate-no-key = pas de clé privée ici
certificate-untrusted = non approuvé par le système
certificate-expired = expiré
certificates-list-failed = Impossible de lister les certificats : { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Aucun certificat de Personnel ou d'Autres personnes ne peut chiffrer ni signer.
certificates-none-macos = Aucun certificat de votre trousseau ne peut chiffrer ni signer.
certificates-none-other = Sous Linux, les certificats proviennent de fichiers : choisissez-en un sous « Personnes et clés ».
certificates-title = Certificats
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Émis par { $issuer }, { $algorithm }, jusqu'au { $date }
certificate-line-store = Émis par { $issuer }, { $algorithm }, jusqu'au { $date }, dans { $store }
certificate-store-other-people = Autres personnes
certificate-store-personal = Personnel
certificate-cant-encrypt = Chiffrement impossible : { $reason }
keys-yours = Vos clés
# { $sealed } says where the private keys are kept.
keys-yours-description = Les clés pour lesquelles des archives peuvent être chiffrées, et celles qui les signent. { $sealed }
keys-list-failed = Impossible de lister vos clés : { $error }
keys-none = Aucune clé pour l'instant.
keys-contacts = Contacts
keys-contacts-description = Les clés publiques et les certificats d'autres personnes, par nom, pour chiffrer pour elles et reconnaître leurs signatures.
keys-no-contacts = Aucun contact pour l'instant.
certificates-description = Les certificats du système qui peuvent chiffrer ou signer des archives.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = chemin qui remonte avec « .. »
skip-reason-outside-dest = hors de la destination
skip-reason-links-disabled = liens désactivés
skip-reason-link-outside = lien vers l'extérieur
skip-reason-link-target-missing = cible du lien introuvable
skip-reason-invalid-path = chemin non valide
skip-reason-unsupported = non pris en charge
skip-reason-unreadable = illisible
skip-reason-exists = existe déjà
skip-reason-not-newer = pas plus récent
skip-reason-blocked = bloqué
skip-reason-link-failed = échec de création du lien
