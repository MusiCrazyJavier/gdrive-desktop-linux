<p align="center">
  <img src="assets/icons/hicolor/128x128/apps/io.github.junior9283.GDriveDesktopLinux.png" alt="gdrive-desktop-linux icon" width="128">
</p>

# gdrive-desktop-linux

![Version](https://img.shields.io/badge/versi%C3%B3n-1.4.33-blue)
![Status](https://img.shields.io/badge/estado-estable-brightgreen)
![License](https://img.shields.io/badge/licencia-GPL--3.0-green)
![Language](https://img.shields.io/badge/Rust-%E2%9C%93-b7410e)
[![CI](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MusiCrazyJavier/gdrive-desktop-linux?label=release)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/MusiCrazyJavier/gdrive-desktop-linux/total?label=downloads)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases)

**Languages:** [Spanish](README.md) · [Portuguese (Brazil)](README.pt-BR.md) · [English](README.en.md) · [Chinese (Simplified)](README.zh-CN.md) · [Hindi](README.hi.md) · [Arabic](README.ar.md) · [French](README.fr.md) · [Russian](README.ru.md) · [Náhuat](README.nah.md) · [Maya](README.yua.md) · [Mixtec](README.mix.md) · [Tsotsil](README.tzo.md)

**Unofficial** Google Drive client for Linux, written in Rust, with the same behavior,
look, and features as Google Drive for desktop (Windows version).

> **Fork:** this repository (`MusiCrazyJavier/gdrive-desktop-linux`) maintains the original project's
> code, its documentation translated into Spanish, and builds with the `es-MX` translation, file
> manager integration, and security fixes. Builds are published in the
> [fork's releases](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases). The original
> Portuguese project is at
> [`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux).

---

## Why this project exists

Google offers Google Drive for desktop only for Windows and macOS. On Linux, the current options
are mounting Drive with generic command-line tools or using only the browser. Neither offers the
official app's experience: install, sign in, and have a folder where files live in the cloud until
you open them, with a tray icon, "Available offline," and folder backups.

This project aims to fill that gap with a **native Linux app**, built from scratch.

## What the app does

<p align="center">
  <img src="docs/imagens/en/janela-principal.png" alt="Main window: top bar with online search, pause, gear, and account; collapsible sidebar and Home cards" width="720">
</p>

| Area | Status |
|---|---|
| **Drive folder** | ✅ All of My Drive in `~/Google Drive/Mi unidad` and shared drives in `~/Google Drive/Unidades compartidas` (when the account has any); files live in the cloud and are downloaded only when you open them (and only the chunks read). In Mirror mode, My Drive is kept completely in a folder on the computer. |
| **Offline** | ✅ "Available offline" on files and folders, and "Online only" to free up space instantly; changes made without internet are uploaded when the connection returns. |
| **Sync** | ✅ Automatic uploads and downloads, a queue that survives restarts, conflicts saved in Lost and Found, trash (restoring is dragging back), bandwidth limits, and pause. |
| **Google documents** | ✅ Documents, Spreadsheets, and Presentations appear in the folder and open in the browser on double-click; in synced folders they can be converted to Microsoft Office (`.docx`, `.xlsx`, `.pptx`) or OpenDocument (`.odt`, `.ods`, `.odp`) from Preferences › Settings, and local changes go back to the same Google Doc. |
| **Tray and window** | ✅ Tray icon, minimal main window with expandable online search, pause button, and "More options" gear in the top bar, button to collapse the sidebar before search, activity and history merged with queue status and All/Synced/Deleted filters, unified Preferences with a sidebar (My computer, Google Drive, Settings, Offline files, Shared with me, Shared drives —with List and Manage tabs—, Error list, Notification preferences, and About, with Links centered at the end of About), notifications, and account menu with photo and storage usage. |
| **Languages** | ✅ Spanish (Mexico), Portuguese (Brazil), and English are included in the installation; Mandarin Chinese, Hindi, Modern Standard Arabic, French, Russian, Náhuat, Maya, Mixtec, and Tsotsil are downloaded from the repository when selected. In Preferences › Settings › Language, "Automatic" takes the system language; the window, menus, notices, and notifications use the chosen language. |
| **First use** | ✅ Client ID guide inside the app, with buttons that open each Google Cloud page, Summary of what was chosen, and a tour of the main window. |
| **Thumbnails** | ✅ Images show thumbnails in Dolphin and other file managers, using Google's thumbnails, without downloading the files. |
| **Cloud browser** | ✅ In the main window's sidebar: lists My Drive, Shared with me, and enabled shared drives with breadcrumbs, filter by folder, open on the web, copy link, share, move to trash, and the **New** menu to create folders, Documents, Spreadsheets, or Presentations; created or opened items stay in **Recent**. |
| **Headless mode (server)** | ✅ `gdrive-desktop-linuxd --headless` (or `GDL_HEADLESS=1`): syncs computer folders without mounting FUSE or desktop integrations, with credentials in a private file; the CLI lets you sign in, add/remove folders, change their direction, and edit preferences. |
| **Context menu** | ✅ Open in browser, copy link (with the notice of who can open it), add Drive shortcut, add a folder to Synced Folders (the only option in folders not yet synced), offline / online only on the mount and local synced folders, new Document, Spreadsheet, or Presentation, refresh, and trash, in Dolphin, Nautilus, Nemo, Caja, Thunar, and COSMIC Files. |
| **Sharing and versions** | ✅ From the context menu: Share window (people, roles, general access, and link), Manage versions (download, restore, keep forever), and Office files opened in Documents, Spreadsheets, or Presentations. |
| **Installation and uninstallation** | ✅ `.deb`, `.rpm`, Arch, and `.tar.gz` packages, and an uninstaller with the option to also erase the computer's data. |
| **Status icons** | ✅ In the cloud, downloaded (cached), offline (pinned), syncing, conflicted, and error, in Dolphin (also in the computer's synced folders) and in Nautilus, Nemo, and Caja for Drive files. The Drive folder is excluded from KDE's indexer (Baloo), which would download everything to read it. |
| **Backup and mirror** | ✅ Computer folders synced with "Computers" in Drive, My Drive in Mirror mode (a complete copy in a common folder, with switching back to Stream) and backup of USB drives and memory cards when connected. |
| **Accounts** | ✅ Up to 4 Google accounts at once, each with its own folder (which can be changed), switched from the account menu. |
| **Shared drives** | ✅ In each account's folder and in Preferences › Shared drives, with two tabs: the list of drives (open in folder or on the web) and "Manage shared drives" to enable/disable, create a new one, and save. |
| **Protection and recovery** | ✅ Files rewritten with virus-like encryption appearance, or mass-renamed to encryption extensions, pause uploads and ask for confirmation; damaged local data is rebuilt from Drive, with pending edits saved in Lost and Found, which can be moved in full to a chosen folder. |
| **Notices** | ✅ No permission, locked account, storage almost full, disk full, uploads stopped for days, recovered items, Drive limits, sign-in blocked by the organization, items moved to where other people see them, new app version, and others; each type can be disabled in notification preferences. Notices with actions display the text above and buttons separately, and disappear from the list as soon as they are handled. |
| **Updates** | ✅ When a new version is found, the app offers **Update now** or **Later** (in the notification, tray, and Preferences › About) and installs itself, verifying the project's signature. |
| **Diagnostics and feedback** | ✅ Detailed log, diagnostics information package without tokens or emails, Send feedback (issue already filled in), and crash report, sent only by you. |
| **AI assistants** | ✅ MCP server: status and link of a path, watched folders, Share window with the email already filled in, and adding folders to sync. |

The complete and detailed list is in the specification in [`docs/`](docs/).

### Screens

| Main window | Sync activity |
|---|---|
| ![Main window with online search, pause, gear, account, and collapsible sidebar](docs/imagens/en/janela-principal.png) | ![Activity and history merged with queue status and All, Synced, and Deleted filters](docs/imagens/en/atividade.png) |
| **Sign-in (first use)** | **Online search** |
| ![Client ID guide on first use](docs/imagens/en/primeiro-uso.png) | ![Expandable results of the search in the top bar](docs/imagens/en/pesquisa.png) |
| **Account menu** | **More options menu (gear)** |
| ![Account menu with photo, storage usage, and "Add another account"](docs/imagens/en/menu-da-conta.png) | ![More options menu with feedback, diagnostics, Preferences, and About](docs/imagens/en/mais-opcoes.png) |
| **Preferences › Google Drive** | **Preferences › Settings** |
| ![Google Drive section of Preferences with the unified sidebar](docs/imagens/en/preferencias.png) | ![Settings section of Preferences with the unified sidebar](docs/imagens/en/configuracoes.png) |
| **Preferences › My computer** | **Preferences › Offline files** |
| ![My computer section with folders, devices, and exclusions](docs/imagens/en/meu-computador.png) | ![Offline files section with the disk usage bar and pinned items](docs/imagens/en/arquivos-off-line.png) |
| **Preferences › Shared with me** | **Preferences › Shared drives** |
| ![Shared with me section with buttons aligned in a grid](docs/imagens/en/compartilhados.png) | ![Shared drives with List and Manage tabs; the list opens each drive in the folder or on the web](docs/imagens/en/visao-drives.png) |
| **Preferences › Shared drives › Manage** | **Preferences › Mirror My Drive** |
| ![Manage shared drives tab with a key for each drive and New shared drive](docs/imagens/en/drives-compartilhados.png) | ![Dialog to mirror My Drive with the size to download and free space](docs/imagens/en/espelhar.png) |
| **Preferences › Notification preferences** | **Preferences › Error list** |
| ![Notification preferences section with a key per notice family](docs/imagens/en/notificacoes.png) | ![Error list section of Preferences](docs/imagens/en/erros.png) |
| **Share** | **Manage versions** |
| ![Share window with people, roles, and general access](docs/imagens/en/compartilhar.png) | ![Saved versions of a file, from current to oldest](docs/imagens/en/versoes.png) |
| **Add Drive shortcut** | **Preferences › About** |
| ![Shortcut folder choice: My Drive and shared drives](docs/imagens/en/adicionar-atalho.png) | ![About section in Preferences with version, license, and quick links at the end](docs/imagens/en/sobre.png) |
| **Uninstall** | **Send feedback** |
| ![Window asking whether to also erase the computer's data](docs/imagens/en/desinstalar.png) | ![Send feedback: type, description, and optional diagnostics package](docs/imagens/en/feedback.png) |
| **First-use summary** | **Main window tour** |
| ![Summary with the account, My Drive mode, and chosen folders](docs/imagens/en/resumo.png) | ![Tour bubble over the Home cards](docs/imagens/en/tour.png) |

## How it works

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

### Inevitable differences from the official app

- **Cloud updates:** arrive in seconds, but not instantly. The official app uses an internal Google
  notification channel that isn't available to third parties.
- **Sign-in:** never uses the official app's identity. In the gdrive-desktop-linux variant, each
  person creates their own client ID in Google Cloud, with the guide inside the app or the
  [step-by-step guide](docs/guia-client-id.md); GeraSync uses the project's client ID, included in
  the build.
- **Notices when moving to shared folders:** the official app asks before moving; a mounted folder
  cannot ask in the middle of an `mv`, so the notice arrives right after, saying who can now see the
  item (and it can be disabled).
- **File versions:** instead of a hidden folder with versions, the context menu opens the "Manage
  versions" window (download, restore, keep forever).
- **Trash:** the folder's `.Papelera de Drive` is read-only; to restore, drag the item to a Drive
  folder (or use the file manager's trash, which sends it to Drive's).
- **Crash report:** never leaves on its own. With automatic reporting enabled, the app offers to
  send it after a crash and you review it first.
- **Folder backups:** the public API doesn't create the "Computers" section of Drive. Backups stay
  in `Mi unidad/Computadoras/<nombre-de-la-computadora>/`, and the app's folder displays "Computers"
  like the original.
- **Network folders (NAS):** can be synced like computer folders: they are compared every 6 hours (without inotify) and default to Upload only (backup); Mirroring still does not accept network volumes.
- **Google Docs conversion:** optional and disabled by default in Preferences › Settings › Google Docs; Documents, Spreadsheets, and Presentations are saved as Microsoft Office or OpenDocument in synced folders and changes go back to Google. The Stream mount keeps the pointers and the format is changed without restarting (edited local copies are kept as separate binary files).
- **"Add to mirror" in Dolphin's menu:** doesn't exist, because on Linux Mirror is always for the
  whole My Drive (not chosen folders).
- **Global shortcut:** uses only the XDG GlobalShortcuts portal, which Plasma 6 and GNOME 48 already
  implement; without the portal, the shortcut is disabled and Preferences says so.
- **"Ask Gemini" in Dolphin's menu:** there's no public address to open a file in Gemini; the main
  window's card leads to the Gemini page.
- **No 4 GB per-file limit** of the Windows virtual drive: here the limit is the cloud's.
- **Left out:** Office real-time presence, Outlook/Meet add-ins, and Google Photos backup
  (discontinued by Google).

The full specification is at
[`docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md`](docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md).

## Two variants: gdrive-desktop-linux and GeraSync

The original project's releases ship installers for two variants of the same code. Choose one (or
both: they coexist on the same computer, each with its own folder, data, service, and icon). Builds
from this fork publish the `gdrive-desktop-linux` variant; GeraSync remains in the original
project's releases.

| | **gdrive-desktop-linux** | **GeraSync** |
|---|---|---|
| Sign-in | you create your own client ID in Google Cloud ([guide](docs/guia-client-id.md)) | install and sign in: the official client ID is included |
| Release files | `gdrive-desktop-linux*` | `gerasync*` |
| Folder | `~/Google Drive` | `~/GeraSync` |
| Website | this page | [gerasync.solusapp.net](https://gerasync.solusapp.net/) |

GeraSync is under Google verification. Until it completes, the sign-in screen shows the unverified
app warning (click Advanced and then Access GeraSync) and the 100-Google-account limit for apps
under verification applies. The application materials are in
[`docs/verificacao-google/`](docs/verificacao-google/checklist.md).

## How to install

**1. Install.** Download from the [fork's releases page](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
the file for your distribution (64-bit, x86_64). For GeraSync, use the releases of the
[original project](https://github.com/junior9283/gdrive-desktop-linux/releases/latest) and change
`gdrive-desktop-linux` to `gerasync` in the file name:

| Distribution | File | How to install |
|---|---|---|
| Ubuntu 22.04+, Debian 12+, Mint, Pop!_OS | `.deb` | `sudo apt install ./gdrive-desktop-linux_*.deb` |
| Fedora, Nobara, openSUSE | `.rpm` | `sudo dnf install ./gdrive-desktop-linux-*.rpm` (openSUSE: `sudo zypper install --allow-unsigned-rpm ./…rpm`) |
| Arch, Manjaro, EndeavourOS, CachyOS | `.pkg.tar.zst` | `sudo pacman -U ./gdrive-desktop-linux-*.pkg.tar.zst` |
| Any other | `.tar.gz` | install FUSE 3 and WebKitGTK 4.1 from your distribution; then `tar -xzf gdrive-desktop-linux-*.tar.gz` and `./gdrive-desktop-linux-*/install.sh` (installs to `~/.local`, no root) |

The release's `SHA256SUMS` verifies the downloaded files
(`sha256sum -c --ignore-missing SHA256SUMS`), and `SHA256SUMS.minisig` verifies `SHA256SUMS` itself
with the project key (the same one the app uses before self-updating):

```bash
minisign -Vm SHA256SUMS -P RWSng4WRLLYchbPzxW1yOVFLdoN0ZBk/PGbzVnNqrHhe29e2b8dFJIYq
```

**Updates.** Once a day (and when opening Preferences › About) the app looks for a new version on
GitHub. If it finds one, it offers **Update now** or **Later** (in the notification, the tray menu,
and Preferences › About): it downloads the package for your format, verifies the signature, and
installs it (system packages ask for the administrator password; `.tar.gz` doesn't). Whoever built
the code only receives the notice and the release link.

<details>
<summary>Or compile the code</summary>

Dependencies (Rust 1.99 or later, FUSE 3, and the window libraries):

```bash
# Fedora/Nobara
sudo dnf install fuse3 webkit2gtk4.1-devel libsoup3-devel librsvg2-devel dbus-devel
# Debian/Ubuntu
sudo apt install fuse3 libwebkit2gtk-4.1-dev librsvg2-dev libdbus-1-dev build-essential
```

Build and install for your user, without root (in `~/.local`):

```bash
scripts/install-dev.sh                 # compila en release e instala
scripts/install-dev.sh --dry-run       # solo muestra lo que instalaría
scripts/install-dev.sh --prefix /otro/lugar
```

It installs the four programs (service, CLI, tray, and window), the user service (systemd), D-Bus
activation of the service and window, the applications menu shortcut, `.gdoc` pointer opening,
icons, and the context menu extension for Nautilus, Nemo, Caja, and Thunar. The Dolphin plugins
(menu and status badges) are built with `integrations/dolphin/build.sh` (CMake and KF6);
`scripts/package.sh` does it automatically and includes them in the packages (or use
`--dolphin PASTA`), and `install-dev.sh` installs them in `~/.local`.

`scripts/package.sh dist` generates the same release installers (requires
[nfpm](https://nfpm.goreleaser.com)).

GeraSync is built with `--flavor gerasync` in both scripts (`scripts/install-dev.sh --flavor
gerasync`, `scripts/package.sh --flavor gerasync dist`) and needs the client ID in the
`GERASYNC_CLIENT_ID` and `GERASYNC_CLIENT_SECRET` variables; to test without it,
`GERASYNC_ALLOW_FAKE_CREDS=1` uses a fake one (which doesn't sign in).
`scripts/cargo-gerasync.sh` runs any cargo command in that variant (e.g.
`scripts/cargo-gerasync.sh test --workspace`).

</details>

**Uninstall:** from the **Uninstall Google Drive** item in the applications menu or from the
**Uninstall…** button in Preferences › About. The window asks whether to also erase this computer's
data (connected account, cache, offline files, thumbnails, and preferences; Lost and Found copies
remain) and, if the app came from a package, the system asks for the administrator password. From
the store or the terminal (`apt remove`, `dnf remove`, `pacman -R`) only the programs are removed
and the data remains, as is standard on Linux; anyone who installed via `.tar.gz` can also run
`./uninstall.sh`.

**2. Open:** look for **Google Drive** in the applications menu (or run
`gdrive-desktop-linux-tray`). The tray starts the service and, without an account, opens first use,
which guides the creation of your client ID step by step, with buttons that open each Google Cloud
page and copy the values (the same walkthrough as the [guide](docs/guia-client-id.md)). Then, paste
the client ID and secret and sign in in the browser. The folder appears at
`~/Google Drive/Mi unidad`. Other accounts are added from the account menu ("Add another account")
and get their own folder, `~/Google Drive (<email>)`.

In the tray: sync status, pause/resume, quick search (also via the global shortcut, if the KDE
portal accepts it), offline files, error list, preferences, and quit; tray shortcuts open the
corresponding section of the Preferences window.

The main window has a top bar with online search (results appear in a drop-down list without opening
another window), the Pause/Resume button, the "More options" gear, and the account in the corner;
before search is the button that collapses the sidebar to icons. The sidebar contains Home, Sync
activity, Connected folders, and Notifications. Activity and History are merged: at the top you see
the current queue status, below are the **All**, **Synced**, and **Deleted** filters, and a single
list with icon, name, path, size, date, and status; clicking any row opens its containing folder (for
deleted items it tries the available local folder and, if it no longer exists, shows a notice).
Preferences are a single window with a sidebar: My computer, Google Drive, Settings, Offline files,
Shared with me, Shared drives, Error list, Notification preferences, and About. Shared drives has
two tabs at the top: the list of drives and "Manage shared drives"; when there are no drives, the
notice is centered in the box. Links (Drive on the web, FAQ, help, privacy, and terms) are centered
at the end of About, without a caption, with two rows and tight line spacing when the window is
narrow. The content of each section goes in a rounded frame in the same tone as the search bar. In
Shared with me the buttons of each row align in invisible grid cells, with "Add Drive shortcut"
always on two lines and service error messages translated into Spanish.

**Context menu:** on files and folders in My Drive, shared drives, and local synced folders, the
**Google Drive** submenu appears with open in browser, share, copy link, manage versions, add Drive
shortcut, Available offline / Online only (checked according to current state), new Google
Document, Spreadsheet, or Presentation in the folder, refresh the folder, and view trash. In a
folder that isn't synced yet the submenu shows only **Add to Synced Folders**; when syncing finishes
the full menu appears, also outside the mount. In the "Shared drives" folder it creates a new drive
and opens the "Manage shared drives" tab inside Shared drives. The **Show in the file manager's
Places** option in Preferences adds the Drive folder to Dolphin's Places and to the favorites of
Nautilus, Nemo, Caja, and Thunar.

| File manager | How it works |
|---|---|
| Dolphin (KDE Plasma 6) | plugin included in the `.deb`, `.rpm`, and Arch packages (the context menu and status badges). `scripts/package.sh` builds it automatically if CMake and KF6 are available, or takes `--dolphin PASTA`; `scripts/install-dev.sh` (install to `~/.local`, from source) also builds and installs it, and saves `QT_PLUGIN_PATH` in `~/.config/environment.d` (takes effect in the next session; `--no-dolphin` skips it). It isn't included in the `.tar.gz`: Qt only looks for plugins in system folders |
| Nautilus (GNOME, Ubuntu, Pop!_OS 22.04, Zorin), Nemo (Cinnamon, Mint), Caja (MATE), Thunar (Xfce) | extension included in all formats; requires the file manager's Python package: `nautilus-python`/`python3-nautilus`, `nemo-python`/`python3-nemo`, `python3-caja`/`python-caja`, or `thunarx-python`. In Nautilus, Nemo, and Caja it also shows the status badges of Drive files |
| COSMIC Files (Pop!_OS 24.04) | doesn't accept extensions or submenus: the service adds standalone actions, with "Google Drive:" in the name, and warns when the item isn't from Drive |

There is also a CLI:

| Command | What it does |
|---|---|
| `login` / `status [--account <correo>]` | signs in to an account / shows account, folder, and pending uploads |
| `pin <ruta>` / `unpin <ruta>` | makes available offline / online only |
| `pause` / `resume` | pauses and resumes syncing |
| `lost-and-found` | lists the edits saved due to conflict |
| `logout [--account <correo> \| --all] [--finish \| --move <carpeta> \| --discard]` | signs out one account or all, deciding what to do with pending uploads (Lost and Found is never deleted) |
| `open-pointer <archivo>` | opens a `.gdoc`, `.gsheet`… in the browser (used by double-click) |
| `menu-action <acción> <ruta>…` | runs a context menu action (used by COSMIC Files) |
| `uninstall [--purge] [--yes]` | uninstalls the app; `--purge` also erases this computer's data (disconnects the account first) |

**MCP server:** the `gdrive-desktop-linux-mcp` program lets a Model Context Protocol–compatible AI
assistant (Claude Desktop, Claude Code, and others) query and organize Drive through the app's
service, without its own credentials: sync status of a path, web link, watched folders, open the
Share window with an email already filled in (nothing is shared until you confirm), and add a folder
to sync — `backup` (copy to "Computers", the folder stays where it is) or `stream` (the folder goes
to My Drive and a link remains in its place; the original goes to the system trash). To register an
MCP client:

```json
{
  "mcpServers": {
    "google-drive": { "command": "gdrive-desktop-linux-mcp" }
  }
}
```

In Claude Code: `claude mcp add google-drive -- gdrive-desktop-linux-mcp`.

Known limitations:

- **Vim and Neovim** (with the default `backupcopy=auto`) save by renaming the original and creating
  another: content isn't lost, but in Drive the file gets a new ID and the old one goes to trash
  (shared links from the old one stop working). With `set backupcopy=yes` the ID is preserved.
- A folder created here that hasn't been uploaded yet and is sent to trash disappears only from this
  computer.
- An account that hasn't finished the first read of Drive yet and fails to upload on startup (no
  internet or expired sign-in) is left out of the list until the next startup.
- In Mirror mode, shared drives remain in the Google Drive folder (in Stream), as in the original.

Manual test script (and what has already been verified): [docs/testes](docs/testes/README.md).

## Roadmap

Each stage ships working before the next.

| Version | Stage |
|---|---|
| 0.0.x | Design and specification |
| 0.1 | Engine: virtual folder, cache, sync, and offline mode |
| 0.2 | Tray, window, first use with sign-in, and preferences |
| 0.3 | Google thumbnails in the file manager |
| 0.4 | Installers for the distributions and uninstaller |
| 0.5 | Context menu in all file managers |
| 0.6 | Performance: idle CPU, large folders, parallel downloads and uploads |
| 0.7 | Full Dolphin: status icons, share and versions windows |
| 0.8 | Multiple accounts and shared drives |
| 0.9 | Folder backup, connected folders, mirror mode, and devices |
| 0.10 | Diagnostics and feedback, remaining notifications, MCP server, remaining policies, ransomware, and database recovery |
| 0.11 | Last elements of the window, tray, and Preferences; welcome tour; Drive limits with their own message |
| 1.0 | Parity with the Windows version, item by item in the [parity matrix](docs/paridade.md) |
| 1.1 | 1.0 leftovers: rare races fixed and error badge on computer folders |
| 1.2 | Robustness: unmounting, folder changes, and notices don't wait forever; permission errors in computer folders with their own text |
| 1.3 | GeraSync, the second variant, which works without creating a client ID |
| 1.4 | Automatic update: **Update now** or **Later**, with signed releases ← **we are here** |

## Versioning

The project follows [Semantic Versioning](https://semver.org/lang/es/) (`MAYOR.MENOR.CORRECCIÓN`).
Every change is recorded in the [CHANGELOG](CHANGELOG.md), and each published version receives a
`vX.Y.Z` tag.

## How to contribute

Contributions are welcome, whether code, tests, translation, documentation, or usage reports. The
best way to help is to use the app and open an *issue* with what went wrong or with suggestions.
Before submitting code, check how to run tests in [docs/testes](docs/testes/README.md).

One rule applies to everyone: **no code, text, icon, font, or other file from Google** may enter
the repository. The official app's behavior can be studied and described, but the implementation
must be your own.

## FAQ

**Is it official?** No. The project has no affiliation with Google.

**Is it safe?** The app only accesses your account through Google's public API, with your
authorization (OAuth), and the code is open for anyone to review.

**Why Rust?** For memory safety and performance in a service that runs all the time and manipulates
your files.

## Legal notice

This project is not affiliated with Google LLC and is not endorsed by it. "Google Drive" and
"Google Photos" are trademarks of Google LLC and are mentioned here only to indicate compatibility.

## License

[GNU GPL v3.0](LICENSE): you may use, study, modify, and redistribute the app. Distributed modified
versions must also be open source.
