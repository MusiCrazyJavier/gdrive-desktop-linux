<p align="center">
  <img src="assets/icons/hicolor/128x128/apps/io.github.junior9283.GDriveDesktopLinux.png" alt="Icône de gdrive-desktop-linux" width="128">
</p>

# gdrive-desktop-linux

![Version](https://img.shields.io/badge/versi%C3%B3n-1.4.31-blue)
![État](https://img.shields.io/badge/estado-estable-brightgreen)
![Licence](https://img.shields.io/badge/licencia-GPL--3.0-green)
![Langage](https://img.shields.io/badge/Rust-%E2%9C%93-b7410e)
[![CI](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MusiCrazyJavier/gdrive-desktop-linux?label=release)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/MusiCrazyJavier/gdrive-desktop-linux/total?label=downloads)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases)

**Langues :** [Español](README.md) · [Português (Brasil)](README.pt-BR.md) · [English](README.en.md) · [中文（简体）](README.zh-CN.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Русский](README.ru.md) · [Náhuat](README.nah.md) · [Maya](README.yua.md) · [Mixteco](README.mix.md) · [Tsotsil](README.tzo.md)

Client **non officiel** de Google Drive pour Linux, écrit en Rust, avec le même comportement,
la même apparence et les mêmes fonctionnalités que Google Drive pour ordinateur (version Windows).

> **Fork :** ce dépôt (`MusiCrazyJavier/gdrive-desktop-linux`) maintient le code du projet
> original, sa documentation traduite en espagnol et des compilations avec la traduction `es-MX`,
> l'intégration avec les gestionnaires de fichiers et les corrections de sécurité. Les compilations
> sont publiées dans les [releases du fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases).
> Le projet original en portugais se trouve dans
> [`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux).

---

## Pourquoi ce projet existe

Google ne propose Google Drive pour ordinateur que pour Windows et macOS. Sous Linux, les options
actuelles consistent à monter Drive avec des outils génériques en ligne de commande ou à utiliser
uniquement le navigateur. Aucune n'offre l'expérience de l'application officielle : installer, se
connecter et disposer d'un dossier où les fichiers vivent dans le cloud jusqu'à ce que vous les
ouvriez, avec une icône dans la zone de notification, « Disponible hors ligne » et la sauvegarde de
dossiers.

Ce projet veut combler ce vide avec une application **native Linux**, conçue de zéro.

## Ce que fait l'application

<p align="center">
  <img src="docs/imagens/fr/janela-principal.png" alt="Fenêtre principale : barre supérieure avec recherche en ligne, pause, engrenage et compte ; barre latérale réductible et cartes d'Accueil" width="720">
</p>

| Domaine | État |
|---|---|
| **Dossier Drive** | ✅ Tout Mon Drive dans `~/Google Drive/Mi unidad` et les drives partagés dans `~/Google Drive/Unidades compartidas` (lorsque le compte en possède) ; les fichiers vivent dans le cloud et ne sont téléchargés que lorsque vous les ouvrez (et uniquement les portions lues). En mode Miroir, Mon Drive est entièrement présent dans un dossier de l'ordinateur. |
| **Hors ligne** | ✅ « Disponible hors ligne » sur les fichiers et dossiers, et « En ligne uniquement » pour libérer instantanément de l'espace ; les modifications effectuées sans Internet sont téléversées au retour de la connexion. |
| **Synchronisation** | ✅ Téléversement et téléchargement automatiques, file d'attente qui survit aux redémarrages, conflits enregistrés dans Lost and Found, corbeille (restaurer se fait en glissant l'élément de retour), limites de bande passante et mise en pause. |
| **Documents Google** | ✅ Les Documents, Feuilles de calcul et Présentations apparaissent dans le dossier et s'ouvrent dans le navigateur par un double-clic ; dans les dossiers synchronisés, ils peuvent être convertis en Microsoft Office (`.docx`, `.xlsx`, `.pptx`) ou OpenDocument (`.odt`, `.ods`, `.odp`) depuis Préférences › Paramètres, et les modifications locales reviennent au même Document Google. |
| **Zone de notification et fenêtre** | ✅ Icône dans la zone de notification, fenêtre principale minimaliste avec recherche en ligne déroulante, bouton de pause et engrenage « Plus d'options » dans la barre supérieure, bouton pour réduire la barre latérale avant la recherche, activité et historique fusionnés avec état de la file d'attente et filtres Tout/Synchronisés/Supprimés, Préférences unifiées avec menu latéral (Mon ordinateur, Google Drive, Paramètres, Fichiers hors ligne, Partagés avec moi, Drives partagés —avec les onglets Liste et Gérer—, Liste des erreurs, Préférences de notification et À propos, avec les Liens centrés à la fin de À propos), notifications et menu du compte avec photo et utilisation de l'espace. |
| **Langues** | ✅ L'espagnol (Mexique), le portugais (Brésil) et l'anglais sont inclus dans l'installation ; le chinois mandarin, l'hindi, l'arabe standard moderne, le français, le russe, le náhuat, le maya, le mixteco et le tsotsil sont téléchargés depuis le dépôt lorsqu'ils sont choisis. Dans Préférences › Paramètres › Langue, « Automatique » utilise la langue du système ; la fenêtre, les menus, les avis et les notifications utilisent la langue choisie. |
| **Première utilisation** | ✅ Guide de l'ID client intégré à l'application, avec des boutons qui ouvrent chaque page de Google Cloud, un Récapitulatif des choix et une visite guidée de la fenêtre principale. |
| **Vignettes** | ✅ Les images s'affichent avec une vignette dans Dolphin et d'autres gestionnaires de fichiers, en utilisant les vignettes de Google, sans télécharger les fichiers. |
| **Navigateur cloud** | ✅ Dans la barre latérale de la fenêtre principale : liste Mon Drive, Partagés avec moi et les drives partagés activés avec un fil d'Ariane, filtre par dossier, ouvrir sur le Web, copier le lien, partager, déplacer vers la corbeille et le menu **Nouveau** pour créer des dossiers, Documents, Feuilles de calcul ou Présentations ; ce qui est créé ou ouvert reste dans **Récents**. |
| **Mode headless (serveur)** | ✅ `gdrive-desktop-linuxd --headless` (ou `GDL_HEADLESS=1`) : synchronise les dossiers de l'ordinateur sans monter FUSE ni intégrations de bureau, avec les identifiants dans un fichier privé ; la CLI permet de se connecter, d'ajouter ou de retirer des dossiers, de changer leur sens de synchronisation et de modifier les préférences. |
| **Menu contextuel** | ✅ Ouvrir dans le navigateur, copier le lien (avec l'avis indiquant qui peut ouvrir), ajouter un raccourci à Drive, ajouter un dossier aux Dossiers synchronisés (seule option pour les dossiers pas encore synchronisés), hors ligne / en ligne uniquement sur le point de montage et dans les dossiers synchronisés locaux, nouveau Document, Feuille de calcul ou Présentation, actualiser et corbeille, dans Dolphin, Nautilus, Nemo, Caja, Thunar et COSMIC Files. |
| **Partage et versions** | ✅ Depuis le menu contextuel : fenêtre Partager (personnes, rôles, accès général et lien), Gérer les versions (télécharger, restaurer, conserver pour toujours) et fichiers Office ouverts dans Documents, Feuilles de calcul ou Présentations. |
| **Installation et désinstallation** | ✅ Paquets `.deb`, `.rpm`, Arch et `.tar.gz`, et un désinstalleur avec l'option de supprimer aussi les données de l'ordinateur. |
| **Icônes d'état** | ✅ Dans le cloud, téléchargé (en cache), hors ligne (épinglé), en cours de synchronisation, en conflit et en erreur, dans Dolphin (aussi dans les dossiers synchronisés de l'ordinateur) et dans Nautilus, Nemo et Caja pour les fichiers Drive. Le dossier Drive reste hors de l'indexeur de KDE (Baloo), qui téléchargerait tout pour le lire. |
| **Sauvegarde et miroir** | ✅ Dossiers de l'ordinateur synchronisés avec « Ordinateurs » dans Drive, Mon Drive en mode Miroir (copie complète dans un dossier ordinaire, avec le retour possible à Diffusion) et sauvegarde des clés USB et cartes mémoire lorsqu'elles sont connectées. |
| **Comptes** | ✅ Jusqu'à 4 comptes Google à la fois, chacun avec son dossier (modifiable), échangeables depuis le menu du compte. |
| **Drives partagés** | ✅ Dans le dossier de chaque compte et dans Préférences › Drives partagés, avec deux onglets : la liste des drives (ouvrir dans le dossier ou sur le Web) et « Gérer les drives partagés » pour activer/désactiver, en créer un nouveau et enregistrer. |
| **Protection et récupération** | ✅ Les fichiers réécrits avec une apparence de chiffrement par un virus, ou renommés en masse avec des extensions de chiffrement, mettent les téléversements en pause et demandent confirmation ; les données locales endommagées sont reconstruites depuis Drive, avec les modifications en attente enregistrées dans Lost and Found, qui peut être déplacé en entier vers un dossier choisi. |
| **Avis** | ✅ Absence d'autorisation, compte bloqué, stockage presque plein, disque plein, téléversements bloqués depuis des jours, éléments récupérés, limites de Drive, connexion bloquée par l'organisation, éléments déplacés à des endroits où d'autres personnes les voient, nouvelle version de l'application et les autres, chaque type peut être désactivé dans les préférences de notification. Les avis avec actions s'affichent avec le texte en haut et les boutons à part, et disparaissent de la liste dès qu'ils sont traités. |
| **Mises à jour** | ✅ Lorsqu'une nouvelle version est trouvée, l'application propose **Mettre à jour maintenant** ou **Plus tard** (dans la notification, la zone de notification et Préférences › À propos) et s'installe seule, en vérifiant la signature du projet. |
| **Diagnostic et commentaires** | ✅ Journalisation détaillée, paquet d'informations de diagnostic sans jetons ni adresses e-mail, Envoyer un commentaire (ticket déjà rempli) et rapport de plantage, envoyé uniquement par vous. |
| **Assistants IA** | ✅ Serveur MCP : état et lien d'un chemin, dossiers surveillés, fenêtre Partager avec l'adresse e-mail déjà saisie et ajout de dossiers à la synchronisation. |

La liste complète et détaillée se trouve dans la spécification sous [`docs/`](docs/).

### Écrans

| Fenêtre principale | Activité de synchronisation |
|---|---|
| ![Fenêtre principale avec recherche en ligne, pause, engrenage, compte et barre latérale réductible](docs/imagens/fr/janela-principal.png) | ![Activité et historique fusionnés avec état de la file d'attente et filtres Tout, Synchronisés et Supprimés](docs/imagens/fr/atividade.png) |
| **Connexion (première utilisation)** | **Recherche en ligne** |
| ![Guide de l'ID client lors de la première utilisation](docs/imagens/fr/primeiro-uso.png) | ![Résultats déroulants de la recherche dans la barre supérieure](docs/imagens/fr/pesquisa.png) |
| **Menu du compte** | **Menu Plus d'options (engrenage)** |
| ![Menu du compte avec la photo, l'utilisation de l'espace et « Ajouter un autre compte »](docs/imagens/fr/menu-da-conta.png) | ![Menu Plus d'options avec commentaires, diagnostic, Préférences et À propos](docs/imagens/fr/mais-opcoes.png) |
| **Préférences › Google Drive** | **Préférences › Paramètres** |
| ![Section Google Drive des Préférences avec le menu latéral unifié](docs/imagens/fr/preferencias.png) | ![Section Paramètres des Préférences avec le menu latéral unifié](docs/imagens/fr/configuracoes.png) |
| **Préférences › Mon ordinateur** | **Préférences › Fichiers hors ligne** |
| ![Section Mon ordinateur avec dossiers, appareils et exclusions](docs/imagens/fr/meu-computador.png) | ![Section Fichiers hors ligne avec la barre d'utilisation du disque et les éléments épinglés](docs/imagens/fr/arquivos-off-line.png) |
| **Préférences › Partagés avec moi** | **Préférences › Drives partagés** |
| ![Section Partagés avec moi avec les boutons alignés en grille](docs/imagens/fr/compartilhados.png) | ![Drives partagés avec les onglets Liste et Gérer ; la liste ouvre chaque drive dans le dossier ou sur le Web](docs/imagens/fr/visao-drives.png) |
| **Préférences › Drives partagés › Gérer** | **Préférences › Miroir de Mon Drive** |
| ![Onglet Gérer les drives partagés avec une clé pour chaque drive et Nouveau drive partagé](docs/imagens/fr/drives-compartilhados.png) | ![Boîte de dialogue pour mettre Mon Drive en miroir avec la taille à télécharger et l'espace libre](docs/imagens/fr/espelhar.png) |
| **Préférences › Préférences de notification** | **Préférences › Liste des erreurs** |
| ![Section Préférences de notification avec une clé par famille d'avis](docs/imagens/fr/notificacoes.png) | ![Section Liste des erreurs des Préférences](docs/imagens/fr/erros.png) |
| **Partager** | **Gérer les versions** |
| ![Fenêtre Partager avec les personnes, les rôles et l'accès général](docs/imagens/fr/compartilhar.png) | ![Versions enregistrées d'un fichier, de l'actuelle à la plus ancienne](docs/imagens/fr/versoes.png) |
| **Ajouter un raccourci à Drive** | **Préférences › À propos** |
| ![Choix du dossier du raccourci : Mon Drive et les drives partagés](docs/imagens/fr/adicionar-atalho.png) | ![Section À propos dans les Préférences avec la version, la licence et les liens rapides à la fin](docs/imagens/fr/sobre.png) |
| **Désinstaller** | **Envoyer un commentaire** |
| ![Fenêtre demandant s'il faut aussi supprimer les données de l'ordinateur](docs/imagens/fr/desinstalar.png) | ![Envoyer un commentaire : le type, la description et le paquet de diagnostic facultatif](docs/imagens/fr/feedback.png) |
| **Récapitulatif de la première utilisation** | **Visite guidée de la fenêtre principale** |
| ![Récapitulatif avec le compte, le mode Mon Drive et les dossiers choisis](docs/imagens/fr/resumo.png) | ![Bulle de la visite guidée sur les cartes d'Accueil](docs/imagens/fr/tour.png) |

## Fonctionnement

```
┌──────────────────────────┐      ┌───────────────────────────────┐
│ Interfaz (Tauri)         │      │ Administradores de archivos   │
│ bandeja, inicio de       │      │ (complemento de Dolphin,      │
│ sesión, preferencias,    │      │  extensión GTK: menú          │
│ actividad                │      │  contextual)                  │
└────────────┬─────────────┘      └───────────────┬───────────────┘
             │              D-Bus                 │
┌────────────┴────────────────────────────────────┴───────────────┐
│ Motor (servicio en Rust)                                         │
│  • carpeta virtual vía FUSE (archivos bajo demanda)              │
│  • base SQLite con los metadatos de todo el Drive                │
│  • caché en bloques (solo se descargan los tramos leídos)        │
│  • cola de subidas que sobrevive reinicios y caídas de red       │
│  • sincronización de cambios y resolución de conflictos          │
└────────────────────────────────┬─────────────────────────────────┘
                                 │ HTTPS + OAuth 2.0
                        API de Google Drive (pública)
```

### Différences inévitables par rapport à l'application officielle

- **Mises à jour depuis le cloud :** elles arrivent en quelques secondes, mais pas instantanément.
  L'application officielle utilise un canal de notification interne de Google qui n'est pas
  disponible pour les tiers.
- **Connexion :** n'utilise jamais l'identité de l'application officielle. Dans la variante
  gdrive-desktop-linux, chaque personne crée son propre ID client dans Google Cloud, avec le guide
  intégré à l'application ou le [guide pas à pas](docs/guia-client-id.md) ; GeraSync utilise l'ID
  client du projet, inclus dans la compilation.
- **Avis lors du déplacement vers des dossiers partagés :** l'application officielle demande avant
  de déplacer ; un dossier monté ne peut pas demander au milieu d'un `mv`, l'avis arrive donc juste
  après, en indiquant qui a désormais accès à l'élément (et il peut être désactivé).
- **Versions d'un fichier :** au lieu d'un dossier caché contenant les versions, le menu contextuel
  ouvre la fenêtre « Gérer les versions » (télécharger, restaurer, conserver pour toujours).
- **Corbeille :** la `.Papelera de Drive` du dossier est en lecture seule ; pour restaurer, faites
  glisser l'élément vers un dossier de Drive (ou utilisez la corbeille du gestionnaire de fichiers,
  qui envoie vers celle de Drive).
- **Rapport de plantage :** ne part jamais tout seul. Avec le rapport automatique activé,
  l'application propose de l'envoyer après un plantage et vous le relisez avant.
- **Sauvegardes de dossiers :** l'API publique ne crée pas la section « Ordinateurs » de Drive. Les
  sauvegardes restent dans `Mi unidad/Computadoras/<nombre-de-la-computadora>/`, et le dossier de
  l'application affiche « Ordinateurs » comme dans l'originale.
- **Dossiers réseau (NAS) :** peuvent être synchronisés comme les dossiers de l'ordinateur : ils sont
  comparés toutes les 6 heures (sans inotify) et sont par défaut en mode Téléverser uniquement
  (sauvegarde) ; le Miroir n'accepte toujours pas les volumes réseau.
- **Conversion des Documents Google :** facultative et désactivée par défaut dans Préférences › Paramètres › Documents Google ; les Documents, Feuilles de calcul et Présentations sont enregistrés comme Microsoft Office ou OpenDocument dans les dossiers synchronisés et les modifications reviennent à Google. Le montage Diffusion conserve les pointeurs et le format se change sans redémarrage (les copies locales modifiées sont conservées comme fichiers binaires à part).
- **« Ajouter au miroir » dans le menu de Dolphin :** n'existe pas, car sous Linux le Miroir porte
  toujours sur tout Mon Drive (pas sur des dossiers choisis).
- **Raccourci global :** utilise uniquement le portail XDG GlobalShortcuts, que Plasma 6 et
  GNOME 48 implémentent déjà ; sans le portail, le raccourci reste désactivé et les Préférences
  l'indiquent.
- **« Demander à Gemini » dans le menu de Dolphin :** il n'existe pas d'adresse publique pour ouvrir
  un fichier dans Gemini ; la carte de la fenêtre principale mène à la page de Gemini.
- **Sans la limite de 4 Go par fichier** de l'unité virtuelle de Windows : ici la limite est celle
  du cloud.
- **Restent exclus :** présence en temps réel d'Office, compléments Outlook/Meet et sauvegarde vers
  Google Photos (abandonnée par Google).

La spécification complète se trouve dans
[`docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md`](docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md).

## Deux variantes : gdrive-desktop-linux et GeraSync

Les releases du projet original fournissent les installateurs de deux variantes du même code.
Choisissez-en une (ou les deux : elles cohabitent sur le même ordinateur, chacune avec son propre
dossier, ses données, son service et son icône). Les compilations de ce fork publient la variante
`gdrive-desktop-linux` ; GeraSync reste dans les releases du projet original.

| | **gdrive-desktop-linux** | **GeraSync** |
|---|---|---|
| Connexion | vous créez votre propre ID client dans Google Cloud ([guide](docs/guia-client-id.md)) | installez et connectez-vous : l'ID client officiel est inclus |
| Fichiers de la release | `gdrive-desktop-linux*` | `gerasync*` |
| Dossier | `~/Google Drive` | `~/GeraSync` |
| Site | cette page | [gerasync.solusapp.net](https://gerasync.solusapp.net/) |

GeraSync est en cours de vérification par Google. Jusqu'à la fin de cette vérification, l'écran de
connexion affiche l'avis d'application non vérifiée (cliquez sur Paramètres avancés puis sur
Accéder à GeraSync) et applique la limite de 100 comptes Google pour les applications en cours de
vérification. La documentation de la demande se trouve dans
[`docs/verificacao-google/`](docs/verificacao-google/checklist.md).

## Installation

**1. Installer.** Téléchargez sur la [page des releases du fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
le fichier correspondant à votre distribution (64 bits, x86_64). Pour GeraSync, utilisez les
releases du [projet original](https://github.com/junior9283/gdrive-desktop-linux/releases/latest) et
remplacez `gdrive-desktop-linux` par `gerasync` dans le nom du fichier :

| Distribution | Fichier | Installation |
|---|---|---|
| Ubuntu 22.04+, Debian 12+, Mint, Pop!_OS | `.deb` | `sudo apt install ./gdrive-desktop-linux_*.deb` |
| Fedora, Nobara, openSUSE | `.rpm` | `sudo dnf install ./gdrive-desktop-linux-*.rpm` (openSUSE : `sudo zypper install --allow-unsigned-rpm ./…rpm`) |
| Arch, Manjaro, EndeavourOS, CachyOS | `.pkg.tar.zst` | `sudo pacman -U ./gdrive-desktop-linux-*.pkg.tar.zst` |
| Toute autre | `.tar.gz` | installez FUSE 3 et WebKitGTK 4.1 de la distribution ; puis `tar -xzf gdrive-desktop-linux-*.tar.gz` et `./gdrive-desktop-linux-*/install.sh` (installe dans `~/.local`, sans root) |

Le `SHA256SUMS` de la release vérifie les fichiers téléchargés
(`sha256sum -c --ignore-missing SHA256SUMS`), et le `SHA256SUMS.minisig` vérifie `SHA256SUMS`
lui-même avec la clé du projet (la même que l'application utilise avant de se mettre à jour seule) :

```bash
minisign -Vm SHA256SUMS -P RWSng4WRLLYchbPzxW1yOVFLdoN0ZBk/PGbzVnNqrHhe29e2b8dFJIYq
```

**Mises à jour.** Une fois par jour (et à l'ouverture de Préférences › À propos), l'application
recherche une nouvelle version sur GitHub. Si elle en trouve une, elle propose **Mettre à jour
maintenant** ou **Plus tard** (dans la notification, le menu de la zone de notification et
Préférences › À propos) : elle télécharge le paquet adapté à votre format, vérifie la signature et
l'installe (les paquets système demandent le mot de passe administrateur ; le `.tar.gz`, non). Celui
qui a compilé le code reçoit seulement l'avis et le lien de la version.

<details>
<summary>Ou compiler le code</summary>

Dépendances (Rust 1.99 ou ultérieur, FUSE 3 et les bibliothèques de fenêtre) :

```bash
# Fedora/Nobara
sudo dnf install fuse3 webkit2gtk4.1-devel libsoup3-devel librsvg2-devel dbus-devel
# Debian/Ubuntu
sudo apt install fuse3 libwebkit2gtk-4.1-dev librsvg2-dev libdbus-1-dev build-essential
```

Compiler et installer pour votre utilisateur, sans root (dans `~/.local`) :

```bash
scripts/install-dev.sh                 # compila en release e instala
scripts/install-dev.sh --dry-run       # solo muestra lo que instalaría
scripts/install-dev.sh --prefix /otro/lugar
```

Installe les quatre programmes (service, CLI, zone de notification et fenêtre), le service
utilisateur (systemd), l'activation du service et de la fenêtre par D-Bus, le raccourci dans le menu
des applications, l'ouverture des pointeurs `.gdoc`, les icônes et l'extension du menu contextuel
pour Nautilus, Nemo, Caja et Thunar. Les compléments Dolphin (menu et insignes d'état) sont compilés
avec `integrations/dolphin/build.sh` (CMake et KF6) ; `scripts/package.sh` le fait seul et les
inclut dans les paquets (ou utilise `--dolphin PASTA`), et `install-dev.sh` les installe dans
`~/.local`.

`scripts/package.sh dist` génère les mêmes installateurs que la release (nécessite
[nfpm](https://nfpm.goreleaser.com)).

GeraSync se compile avec `--flavor gerasync` dans les deux scripts (`scripts/install-dev.sh --flavor
gerasync`, `scripts/package.sh --flavor gerasync dist`) et nécessite l'ID client dans les variables
`GERASYNC_CLIENT_ID` et `GERASYNC_CLIENT_SECRET` ; pour tester sans lui,
`GERASYNC_ALLOW_FAKE_CREDS=1` en utilise un faux (qui ne permet pas de se connecter).
`scripts/cargo-gerasync.sh` exécute n'importe quelle commande cargo dans cette variante (p. ex.
`scripts/cargo-gerasync.sh test --workspace`).

</details>

**Désinstaller :** depuis l'élément **Désinstaller Google Drive** du menu des applications ou depuis
le bouton **Désinstaller…** dans Préférences › À propos. La fenêtre demande s'il faut aussi
supprimer les données de cet ordinateur (compte connecté, cache, fichiers hors ligne, vignettes et
préférences ; les copies de Lost and Found restent) et, si l'application provient d'un paquet, le
système demande le mot de passe administrateur. Depuis la boutique ou le terminal (`apt remove`,
`dnf remove`, `pacman -R`), seuls les programmes sont retirés et les données restent, comme c'est la
norme sous Linux ; celui qui a installé par `.tar.gz` peut aussi exécuter `./uninstall.sh`.

**2. Ouvrir :** recherchez **Google Drive** dans le menu des applications (ou exécutez
`gdrive-desktop-linux-tray`). La zone de notification démarre le service et, sans compte, ouvre la
première utilisation, qui guide la création de votre ID client étape par étape, avec des boutons qui
ouvrent chaque page de Google Cloud et copient les valeurs (le même pas à pas que le
[guide](docs/guia-client-id.md)). Ensuite, collez l'ID client et le secret et connectez-vous dans
le navigateur. Le dossier apparaît dans `~/Google Drive/Mi unidad`. Les autres comptes s'ajoutent
depuis le menu du compte (« Ajouter un autre compte ») et reçoivent leur propre dossier,
`~/Google Drive (<correo>)`.

Dans la zone de notification : état de la synchronisation, pause/reprise, recherche rapide (aussi
par le raccourci global, si le portail KDE l'accepte), fichiers hors ligne, liste des erreurs,
préférences et quitter ; les entrées de la zone de notification ouvrent la section correspondante
de la fenêtre Préférences.

La fenêtre principale comporte une barre supérieure avec la recherche en ligne (les résultats
apparaissent dans une liste déroulante sans ouvrir d'autre fenêtre), le bouton Pause/Reprendre,
l'engrenage « Plus d'options » et le compte dans le coin ; avant la recherche se trouve le bouton
qui réduit la barre latérale en icônes. La barre latérale contient Accueil, Activité de
synchronisation, Dossiers connectés et Notifications. Activité et Historique sont fusionnés : en
haut s'affiche l'état actuel de la file d'attente, en dessous les filtres **Tout**,
**Synchronisés** et **Supprimés**, et une liste unique avec icône, nom, chemin, taille, date et
état ; un clic sur n'importe quelle ligne ouvre son dossier parent (pour les éléments supprimés,
l'application tente d'ouvrir le dossier local disponible et, s'il n'existe plus, affiche un avis).
Les Préférences sont une seule fenêtre avec menu latéral : Mon ordinateur, Google Drive,
Paramètres, Fichiers hors ligne, Partagés avec moi, Drives partagés, Liste des erreurs,
Préférences de notification et À propos. Drives partagés comporte deux onglets en haut : la liste
des drives et « Gérer les drives partagés » ; lorsqu'il n'y a aucun drive, l'avis est centré dans
l'encadré. Les Liens (Drive sur le Web, questions fréquentes, aide, confidentialité et conditions)
sont centrés à la fin de À propos, sans légende, sur deux rangées et avec un interligne réduit
lorsque la fenêtre est étroite. Le contenu de chaque section se trouve dans un cadre arrondi de la
couleur de la barre de recherche. Dans Partagés avec moi, les boutons de chaque ligne sont alignés
dans des cellules de grille invisibles, avec « Ajouter un raccourci à Drive » toujours sur deux
lignes et les messages d'erreur du service traduits en espagnol.

**Menu contextuel :** dans les fichiers et dossiers de Mon Drive, des drives partagés et des
dossiers synchronisés locaux apparaît le sous-menu **Google Drive**, avec ouvrir dans le navigateur,
partager, copier le lien, gérer les versions, ajouter un raccourci à Drive, Disponible hors ligne /
En ligne uniquement (coché selon l'état actuel), nouveau Document, Feuille de calcul ou Présentation
Google dans le dossier, actualiser le dossier et voir la corbeille. Dans un dossier qui n'est pas
encore synchronisé, le sous-menu affiche seulement **Ajouter aux Dossiers synchronisés** ; une fois
la synchronisation terminée, le menu complet apparaît, y compris en dehors du point de montage.
Dans le dossier « Drives partagés », il crée un nouveau drive et ouvre l'onglet « Gérer les drives
partagés » dans Drives partagés. L'option **Afficher dans
les Emplacements du gestionnaire de fichiers** des Préférences ajoute le dossier Drive aux
Emplacements de Dolphin et aux favoris de Nautilus, Nemo, Caja et Thunar.

| Gestionnaire | Fonctionnement |
|---|---|
| Dolphin (KDE Plasma 6) | complément fourni dans les paquets `.deb`, `.rpm` et Arch (le menu contextuel et les insignes d'état). `scripts/package.sh` le compile automatiquement si CMake et KF6 sont présents, ou prend `--dolphin PASTA` ; `scripts/install-dev.sh` (installation dans `~/.local`, depuis le code source) le compile et l'installe aussi, et enregistre `QT_PLUGIN_PATH` dans `~/.config/environment.d` (valable à la prochaine session ; `--no-dolphin` l'omet). Il n'est pas fourni dans le `.tar.gz` : Qt ne cherche les compléments que dans les dossiers du système |
| Nautilus (GNOME, Ubuntu, Pop!_OS 22.04, Zorin), Nemo (Cinnamon, Mint), Caja (MATE), Thunar (Xfce) | extension fournie dans tous les formats ; nécessite le paquet Python du gestionnaire : `nautilus-python`/`python3-nautilus`, `nemo-python`/`python3-nemo`, `python3-caja`/`python-caja` ou `thunarx-python`. Dans Nautilus, Nemo et Caja, elle affiche aussi les emblèmes d'état des fichiers Drive |
| COSMIC Files (Pop!_OS 24.04) | n'accepte ni extensions ni sous-menus : le service fournit les actions séparées, avec « Google Drive: » dans le nom, et prévient lorsque l'élément ne provient pas de Drive |

Il existe aussi une CLI :

| Commande | Fonction |
|---|---|
| `login` / `status [--account <correo>]` | se connecte à un compte / affiche le compte, le dossier et les téléversements en attente |
| `pin <ruta>` / `unpin <ruta>` | rend disponible hors ligne / en ligne uniquement |
| `pause` / `resume` | met en pause et reprend la synchronisation |
| `lost-and-found` | liste les modifications enregistrées à cause d'un conflit |
| `logout [--account <correo> \| --all] [--finish \| --move <carpeta> \| --discard]` | déconnecte un compte ou tous, en décidant du sort des téléversements en attente (Lost and Found n'est jamais supprimé) |
| `open-pointer <archivo>` | ouvre un `.gdoc`, `.gsheet`… dans le navigateur (utilisé par le double-clic) |
| `menu-action <acción> <ruta>…` | exécute une action du menu contextuel (utilisé par COSMIC Files) |
| `uninstall [--purge] [--yes]` | désinstalle l'application ; `--purge` supprime aussi les données de cet ordinateur (déconnectez le compte avant) |

**Serveur MCP :** le programme `gdrive-desktop-linux-mcp` permet à un assistant IA compatible avec
Model Context Protocol (Claude Desktop, Claude Code et autres) de consulter et d'organiser Drive
via le service de l'application, sans identifiants propres : état de synchronisation d'un chemin,
lien Web, dossiers surveillés, ouverture de la fenêtre Partager avec une adresse e-mail déjà saisie
(rien n'est partagé sans votre confirmation) et ajout d'un dossier à la synchronisation — `backup`
(copie dans « Ordinateurs », le dossier reste où il est) ou `stream` (le dossier va dans Mon Drive
et un lien reste à sa place ; l'original va dans la corbeille du système). Pour enregistrer un
client MCP :

```json
{
  "mcpServers": {
    "google-drive": { "command": "gdrive-desktop-linux-mcp" }
  }
}
```

Dans Claude Code : `claude mcp add google-drive -- gdrive-desktop-linux-mcp`.

Limitations connues :

- **Vim et Neovim** (avec la valeur par défaut `backupcopy=auto`) enregistrent en renommant
  l'original et en créant un autre fichier : le contenu n'est pas perdu, mais dans Drive le fichier
  obtient un nouvel ID et l'ancien va dans la corbeille (les liens partagés de l'ancien ne
  fonctionnent plus). Avec `set backupcopy=yes`, l'ID est conservé.
- Un dossier créé ici qui n'a pas encore été téléversé et qui est mis à la corbeille disparaît
  uniquement de cet ordinateur.
- Un compte qui n'a pas encore terminé la première lecture de Drive et qui n'arrive pas à
  téléverser au démarrage (sans Internet ou avec une session expirée) reste absent de la liste
  jusqu'au démarrage suivant.
- En mode Miroir, les drives partagés restent dans le dossier Google Drive (en Diffusion), comme
  dans l'originale.

Script de test manuel (et ce qui a déjà été vérifié) : [docs/testes](docs/testes/README.md).

## Feuille de route

Chaque étape est opérationnelle avant la suivante.

| Version | Étape |
|---|---|
| 0.0.x | Conception et spécification |
| 0.1 | Moteur : dossier virtuel, cache, synchronisation et mode hors ligne |
| 0.2 | Zone de notification, fenêtre, première utilisation avec connexion et préférences |
| 0.3 | Vignettes de Google dans le gestionnaire de fichiers |
| 0.4 | Installateurs pour les distributions et désinstalleur |
| 0.5 | Menu contextuel dans tous les gestionnaires |
| 0.6 | Performances : CPU au repos, dossiers volumineux, téléchargements et téléversements en parallèle |
| 0.7 | Dolphin complet : icônes d'état, fenêtres de partage et de versions |
| 0.8 | Comptes multiples et drives partagés |
| 0.9 | Sauvegarde de dossiers, dossiers connectés, mode miroir et appareils |
| 0.10 | Diagnostic et commentaires, notifications restantes, serveur MCP, politiques restantes, rançongiciels et récupération de la base de données |
| 0.11 | Derniers éléments de la fenêtre, de la zone de notification et des Préférences ; visite guidée de bienvenue ; limites de Drive avec message dédié |
| 1.0 | Parité avec la version Windows, élément par élément dans la [matrice de parité](docs/paridade.md) |
| 1.1 | Points en attente de la 1.0 : courses rares corrigées et insigne d'erreur dans les dossiers de l'ordinateur |
| 1.2 | Robustesse : le démontage, le changement de dossier et les avis n'attendent pas indéfiniment ; erreurs d'autorisation dans les dossiers de l'ordinateur avec texte dédié |
| 1.3 | GeraSync, la deuxième variante, qui entre sans créer d'ID client |
| 1.4 | Mise à jour automatique : **Mettre à jour maintenant** ou **Plus tard**, avec des releases signées ← **nous sommes ici** |

## Versionnage

Le projet suit le [Versionnage sémantique](https://semver.org/lang/es/) (`MAYOR.MENOR.CORRECCIÓN`).
Chaque modification est consignée dans le [CHANGELOG](CHANGELOG.md), et chaque version publiée
reçoit une étiquette `vX.Y.Z`.

## Comment contribuer

Les contributions sont bienvenues, qu'il s'agisse de code, de tests, de traduction, de documentation
ou de récits d'utilisation. La meilleure façon d'aider est d'utiliser l'application et d'ouvrir un
*issue* avec ce qui a mal fonctionné ou des suggestions. Avant d'envoyer du code, consultez la façon
d'exécuter les tests dans [docs/testes](docs/testes/README.md).

Une règle vaut pour tous : **aucun code, texte, icône, police ou autre fichier de Google** ne peut
entrer dans le dépôt. Le comportement de l'application officielle peut être étudié et décrit, mais
l'implémentation doit être la nôtre.

## Questions fréquentes

**Est-ce officiel ?** Non. Le projet n'a aucun lien avec Google.

**Est-ce sûr ?** L'application accède uniquement à votre compte via l'API publique de Google, avec
votre autorisation (OAuth), et le code est ouvert pour que chacun puisse l'examiner.

**Pourquoi Rust ?** Pour la sécurité mémoire et les performances d'un service qui tourne en
permanence et manipule vos fichiers.

## Mention légale

Ce projet n'a aucun lien avec Google LLC et ne bénéficie pas de son approbation. « Google Drive »
et « Google Photos » sont des marques déposées de Google LLC et sont mentionnées ici uniquement
pour indiquer une compatibilité.

## Licence

[GNU GPL v3.0](LICENSE) : vous pouvez utiliser, étudier, modifier et redistribuer l'application. Les
versions modifiées distribuées doivent aussi être open source.
