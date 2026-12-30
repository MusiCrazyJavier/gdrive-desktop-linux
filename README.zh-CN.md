<p align="center">
  <img src="assets/icons/hicolor/128x128/apps/io.github.junior9283.GDriveDesktopLinux.png" alt="gdrive-desktop-linux 图标" width="128">
</p>

# gdrive-desktop-linux

![版本](https://img.shields.io/badge/versi%C3%B3n-1.4.32-blue)
![状态](https://img.shields.io/badge/estado-estable-brightgreen)
![许可证](https://img.shields.io/badge/licencia-GPL--3.0-green)
![语言](https://img.shields.io/badge/Rust-%E2%9C%93-b7410e)
[![CI](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MusiCrazyJavier/gdrive-desktop-linux?label=release)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/MusiCrazyJavier/gdrive-desktop-linux/total?label=downloads)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases)

**语言：** [Español](README.md) · [Português (Brasil)](README.pt-BR.md) · [English](README.en.md) · [中文（简体）](README.zh-CN.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Русский](README.ru.md) · [Náhuat](README.nah.md) · [Maya](README.yua.md) · [Mixteco](README.mix.md) · [Tsotsil](README.tzo.md)

面向 Linux 的**非官方** Google Drive 客户端，使用 Rust 编写，行为、
外观和功能与 Google Drive 桌面版（Windows 版）相同。

> **Fork：** 本仓库（`MusiCrazyJavier/gdrive-desktop-linux`）维护原项目的代码、翻译为西班牙语的文档，
> 以及使用 `es-MX` 翻译的构建、文件管理器集成和安全修复。构建版本发布在
> [分支的 releases](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases)。葡萄牙语原项目位于
> [`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux)。

---

## 为什么会有这个项目

Google 仅为 Windows 和 macOS 提供 Google Drive 桌面版。在 Linux 上，目前的选择要么是用通用命令行工具挂载云端硬盘，要么只能使用浏览器。它们都无法提供官方应用那样的体验：安装、登录，然后拥有一个文件夹，其中的文件在你打开之前一直保存在云端，同时具备系统托盘图标、“可离线使用”和文件夹备份功能。

本项目希望用一款**原生 Linux 应用**从头打造，来填补这一空白。

## 应用功能

<p align="center">
  <img src="docs/imagens/zh-CN/janela-principal.png" alt="主窗口：顶部栏包含在线搜索、暂停、齿轮和账户；可折叠的侧边栏和“首页”卡片" width="720">
</p>

| 区域 | 状态 |
|---|---|
| **云端硬盘文件夹** | ✅ 整个“我的云端硬盘”位于 `~/Google Drive/Mi unidad`，共享云端硬盘位于 `~/Google Drive/Unidades compartidas`（当账户拥有共享云端硬盘时）；文件保存在云端，只在打开时下载（且只下载读取的片段）。在“镜像”模式下，“我的云端硬盘”的完整内容保存在计算机上的一个文件夹中。 |
| **离线** | ✅ 文件和文件夹可设为“可离线使用”，也可设为“仅在线”以立即释放空间；离线时所做的更改会在网络恢复后上传。 |
| **同步** | ✅ 自动上传与下载、重启后仍保留的队列、保存在失物招领中的冲突、回收站（拖回即可恢复）、带宽限制和暂停。 |
| **Google 文档** | ✅ 文档、表格和幻灯片会显示在文件夹中，双击即可在浏览器中打开；在同步文件夹中可从“首选项 › 设置”转换为 Microsoft Office（`.docx`、`.xlsx`、`.pptx`）或 OpenDocument（`.odt`、`.ods`、`.odp`），本地修改会回到同一个 Google 文档。 |
| **托盘与窗口** | ✅ 系统托盘图标；极简主窗口，带有可展开的在线搜索、暂停按钮和顶部栏中的“更多选项”齿轮；搜索栏前有折叠侧边栏的按钮；活动与历史记录合并，显示队列状态和“全部”“已同步”“已删除”筛选器；统一的“首选项”带侧边栏菜单（我的计算机、Google Drive、设置、离线文件、与我共享、共享云端硬盘——含“列表”和“管理”标签页、错误列表、通知首选项和关于，快捷链接居中显示在“关于”末尾）；通知和账户菜单显示头像与存储空间用量。 |
| **语言** | ✅ 安装时附带西班牙语（墨西哥）、葡萄牙语（巴西）和英语；简体中文、印地语、现代标准阿拉伯语、法语、俄语、纳瓦特尔语、玛雅语、米斯特克语和索西尔语会在选择时从仓库下载。在“首选项 › 设置 › 语言”中，“自动”会跟随系统语言；窗口、菜单、提示和通知都会使用所选语言。 |
| **首次使用** | ✅ 应用内提供 Client ID 指南，按钮可打开各个 Google Cloud 页面，还有所选设置的摘要以及主窗口导览。 |
| **缩略图** | ✅ 图片在 Dolphin 及其他文件管理器中显示为缩略图，使用 Google 的缩略图，无需下载文件。 |
| **云端浏览器** | ✅ 在主窗口的侧边栏中：以面包屑导航列出“我的云端硬盘”、“与我共享”和已启用的共享云端硬盘，可按文件夹筛选，在网页中打开、复制链接、共享、移至回收站和创建文件夹、Google 文档、表格或幻灯片。 |
| **无头模式（服务器）** | ✅ `gdrive-desktop-linuxd --headless`（或 `GDL_HEADLESS=1`）：同步计算机文件夹，无需挂载 FUSE，也不依赖桌面集成，凭据保存在私有文件中；CLI 可以登录、添加/移除文件夹或更改其同步方向，以及编辑首选项。 |
| **右键菜单** | ✅ 在浏览器中打开、复制链接（提示哪些人可以打开）、向云端硬盘添加快捷方式、将文件夹添加到同步文件夹（对尚未同步的文件夹是唯一选项）、在挂载点和本地同步文件夹中切换离线/仅在线、新建 Google 文档、表格或幻灯片、刷新和回收站，适用于 Dolphin、Nautilus、Nemo、Caja、Thunar 和 COSMIC Files。 |
| **共享与版本** | ✅ 通过右键菜单打开“共享”窗口（人员、角色、常规访问权限和链接）、“管理版本”（下载、恢复、永久保留），以及可在 Google 文档、表格或幻灯片中打开的 Office 文件。 |
| **安装与卸载** | ✅ `.deb`、`.rpm`、Arch 和 `.tar.gz` 软件包，以及可选择同时删除计算机数据的卸载程序。 |
| **状态图标** | ✅ 云端、已下载（已缓存）、离线（已固定）、同步中、冲突和错误状态，在 Dolphin 中（包括本地同步文件夹）以及 Nautilus、Nemo 和 Caja 中针对云端硬盘文件显示。云端硬盘文件夹被排除在 KDE 索引器（Baloo）之外，否则索引器会下载所有内容以便读取。 |
| **备份与镜像** | ✅ 计算机文件夹与云端硬盘中的“计算机”同步；“我的云端硬盘”支持镜像模式（完整副本保存在一个普通文件夹中，可切回流式传输）；连接 USB 存储器和存储卡时进行备份。 |
| **账户** | ✅ 最多同时使用 4 个 Google 账户，每个账户有自己的文件夹（可更改），可在账户菜单中切换。 |
| **共享云端硬盘** | ✅ 位于每个账户的文件夹中，也可在“首选项 › 共享云端硬盘”中管理，含两个标签页：云端硬盘列表（在文件夹或网页中打开）以及“管理共享云端硬盘”，用于启用/停用、新建和保存。 |
| **保护与恢复** | ✅ 文件被重写为类似病毒加密的样子，或被批量重命名为加密扩展名时，会暂停上传并要求确认；受损的本地数据会从云端硬盘重建，尚未上传的编辑内容保存到失物招领，还可将整个失物招领移至所选文件夹。 |
| **提醒** | ✅ 无权限、账户被阻止、存储空间将满、磁盘已满、上传停滞多日、项目已恢复、云端硬盘限制、组织阻止登录、项目被移到他人可见的位置、应用新版本等；每种类型都可在通知首选项中关闭。带操作的提醒会将文本显示在上方、按钮单独显示，处理后会立即从列表中消失。 |
| **更新** | ✅ 发现新版本时，应用会提供 **立即更新** 或 **稍后**（在通知、托盘和“首选项 › 关于”中），并自动安装，同时验证项目签名。 |
| **诊断与反馈** | ✅ 详细日志、不含令牌和电子邮件的诊断信息包、发送反馈（预填好的议题）和崩溃报告，且仅由你发送。 |
| **AI 助手** | ✅ MCP 服务器：路径的状态与链接、受监控的文件夹、已填好收件人的“共享”窗口，以及将文件夹添加到同步。 |

完整详细列表见 [`docs/`](docs/) 中的规范。

### 界面截图

| 主窗口 | 同步活动 |
|---|---|
| ![主窗口：带有在线搜索、暂停、齿轮、账户和可折叠侧边栏](docs/imagens/zh-CN/janela-principal.png) | ![活动与历史记录合并，显示队列状态及“全部”“已同步”“已删除”筛选器](docs/imagens/zh-CN/atividade.png) |
| **登录（首次使用）** | **在线搜索** |
| ![首次使用时的 Client ID 指南](docs/imagens/zh-CN/primeiro-uso.png) | ![顶部栏中可展开的搜索结果](docs/imagens/zh-CN/pesquisa.png) |
| **账户菜单** | **更多选项菜单（齿轮）** |
| ![账户菜单：含头像、存储空间用量和“添加其他账户”](docs/imagens/zh-CN/menu-da-conta.png) | ![更多选项菜单：含反馈、诊断、首选项和关于](docs/imagens/zh-CN/mais-opcoes.png) |
| **首选项 › Google Drive** | **首选项 › 设置** |
| ![首选项的 Google Drive 部分及统一的侧边栏菜单](docs/imagens/zh-CN/preferencias.png) | ![首选项的设置部分及统一的侧边栏菜单](docs/imagens/zh-CN/configuracoes.png) |
| **首选项 › 我的计算机** | **首选项 › 离线文件** |
| ![我的计算机部分：含文件夹、设备和排除项](docs/imagens/zh-CN/meu-computador.png) | ![离线文件部分：含磁盘用量条和已固定的项目](docs/imagens/zh-CN/arquivos-off-line.png) |
| **首选项 › 与我共享** | **首选项 › 共享云端硬盘** |
| ![与我共享部分，按钮按网格对齐](docs/imagens/zh-CN/compartilhados.png) | ![共享云端硬盘，含“列表”和“管理”标签页；列表可在文件夹或网页中打开每个云端硬盘](docs/imagens/zh-CN/visao-drives.png) |
| **首选项 › 共享云端硬盘 › 管理** | **首选项 › 镜像“我的云端硬盘”** |
| ![“管理共享云端硬盘”标签页，每个云端硬盘有一个开关，并有“新建共享云端硬盘”](docs/imagens/zh-CN/drives-compartilhados.png) | ![镜像“我的云端硬盘”对话框，显示待下载大小和可用空间](docs/imagens/zh-CN/espelhar.png) |
| **首选项 › 通知首选项** | **首选项 › 错误列表** |
| ![通知首选项部分，每种通知类型有一个开关](docs/imagens/zh-CN/notificacoes.png) | ![首选项的错误列表部分](docs/imagens/zh-CN/erros.png) |
| **共享** | **管理版本** |
| ![共享窗口：含人员、角色和常规访问权限](docs/imagens/zh-CN/compartilhar.png) | ![文件的已保存版本，从当前版本到最早版本](docs/imagens/zh-CN/versoes.png) |
| **向云端硬盘添加快捷方式** | **首选项 › 关于** |
| ![选择快捷方式所在文件夹：我的云端硬盘和共享云端硬盘](docs/imagens/zh-CN/adicionar-atalho.png) | ![首选项的关于部分：含版本、许可证和末尾的快捷链接](docs/imagens/zh-CN/sobre.png) |
| **卸载** | **发送反馈** |
| ![询问是否同时删除计算机数据的窗口](docs/imagens/zh-CN/desinstalar.png) | ![发送反馈：类型、描述和可选的诊断信息包](docs/imagens/zh-CN/feedback.png) |
| **首次使用摘要** | **主窗口导览** |
| ![摘要：含账户、“我的云端硬盘”模式和所选文件夹](docs/imagens/zh-CN/resumo.png) | ![主窗口卡片上的导览提示气泡](docs/imagens/zh-CN/tour.png) |

## 工作原理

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

### 与官方应用不可避免的差异

- **云端更新：** 几秒内到达，但并非即时。官方应用使用 Google 的内部通知通道，第三方无法使用。
- **登录：** 从不使用官方应用的身份标识。在 gdrive-desktop-linux 变体中，每个人都在 Google Cloud 中创建自己的 Client ID，可使用应用内指南或[分步指南](docs/guia-client-id.md)；GeraSync 使用项目自带的 Client ID，已包含在构建中。
- **移至共享文件夹时的提醒：** 官方应用会在移动前询问；已挂载的文件夹无法在执行 `mv` 过程中询问，因此提醒会在移动后立即出现，说明谁获得了该项目的查看权限（可关闭）。
- **文件版本：** 这里不采用隐藏的版本文件夹，而是由右键菜单打开“管理版本”窗口（下载、恢复、永久保留）。
- **回收站：** 文件夹中的 `.Papelera de Drive` 为只读；要恢复，请将项目拖到某个云端硬盘文件夹（或使用文件管理器的回收站，它会送入云端硬盘的回收站）。
- **崩溃报告：** 绝不会自动发送。启用自动报告后，应用会在崩溃后提供发送选项，由你先检查。
- **文件夹备份：** 公共 API 不会创建云端硬盘的“计算机”部分。备份位于 `Mi unidad/Computadoras/<nombre-de-la-computadora>/`，应用文件夹会像原版一样显示“计算机”。
- **网络文件夹（NAS）：** 可以像计算机文件夹一样同步：每 6 小时比较一次（不使用 inotify），默认使用“仅上传（备份）”；镜像仍不接受网络卷。
- **Google 文档转换：** 可选，出厂默认在“首选项 › 设置 › Google 文档”中关闭；文档、表格和幻灯片在同步文件夹中保存为 Microsoft Office 或 OpenDocument，修改会回到 Google。流式传输挂载保留指针，更改格式无需重启（已编辑的本地副本会作为单独的二进制文件保留）。
- **Dolphin 菜单中的“添加到镜像”：** 不存在，因为在 Linux 上镜像始终针对整个“我的云端硬盘”（而非所选文件夹）。
- **全局快捷键：** 仅使用 XDG GlobalShortcuts portal，Plasma 6 和 GNOME 48 已实现；若没有该 portal，快捷键将被禁用，首选项中会说明。
- **Dolphin 菜单中的“询问 Gemini”：** 没有可用于在 Gemini 中打开文件的公共地址；主窗口中的卡片会跳转到 Gemini 页面。
- **没有 Windows 虚拟驱动器的单文件 4 GB 限制：** 这里的限制是云端的限制。
- **不包含：** Office 实时状态、Outlook/Meet 插件以及 Google 相册备份（已被 Google 停止服务）。

完整规范位于
[`docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md`](docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md)。

## 两个变体：gdrive-desktop-linux 与 GeraSync

原项目的发布版本包含同一代码的两个变体安装程序。选择其中一个（或两个都选：它们可以共存于同一台计算机上，各自拥有独立的文件夹、数据、服务和图标）。本分支的构建发布 `gdrive-desktop-linux` 变体；GeraSync 仍在原项目的发布版本中。

| | **gdrive-desktop-linux** | **GeraSync** |
|---|---|---|
| 登录 | 你在 Google Cloud 中创建自己的 Client ID（[指南](docs/guia-client-id.md)） | 安装后即可登录：已内置官方 Client ID |
| 发布文件 | `gdrive-desktop-linux*` | `gerasync*` |
| 文件夹 | `~/Google Drive` | `~/GeraSync` |
| 网站 | 本页面 | [gerasync.solusapp.net](https://gerasync.solusapp.net/) |

GeraSync 正在接受 Google 验证。验证完成前，登录界面会显示未验证应用提醒（点击“高级”，然后点击“前往 GeraSync”），并适用 Google 对验证中应用的 100 个账户限制。申请材料位于 [`docs/verificacao-google/`](docs/verificacao-google/checklist.md)。

## 如何安装

**1. 安装。** 从[分支的发布页面](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)下载适用于你的发行版的文件（64 位，x86_64）。GeraSync 请使用[原项目](https://github.com/junior9283/gdrive-desktop-linux/releases/latest)的发布版本，并将文件名中的 `gdrive-desktop-linux` 替换为 `gerasync`：

| 发行版 | 文件 | 安装方法 |
|---|---|---|
| Ubuntu 22.04+、Debian 12+、Mint、Pop!_OS | `.deb` | `sudo apt install ./gdrive-desktop-linux_*.deb` |
| Fedora、Nobara、openSUSE | `.rpm` | `sudo dnf install ./gdrive-desktop-linux-*.rpm`（openSUSE：`sudo zypper install --allow-unsigned-rpm ./…rpm`） |
| Arch、Manjaro、EndeavourOS、CachyOS | `.pkg.tar.zst` | `sudo pacman -U ./gdrive-desktop-linux-*.pkg.tar.zst` |
| 其他任意发行版 | `.tar.gz` | 从发行版安装 FUSE 3 和 WebKitGTK 4.1；然后运行 `tar -xzf gdrive-desktop-linux-*.tar.gz` 和 `./gdrive-desktop-linux-*/install.sh`（安装到 `~/.local`，无需 root） |

发布版本中的 `SHA256SUMS` 用于校验下载的文件
（`sha256sum -c --ignore-missing SHA256SUMS`），`SHA256SUMS.minisig` 则使用项目密钥校验 `SHA256SUMS` 本身（与应用自动更新前使用的密钥相同）：

```bash
minisign -Vm SHA256SUMS -P RWSng4WRLLYchbPzxW1yOVFLdoN0ZBk/PGbzVnNqrHhe29e2b8dFJIYq
```

**更新。** 应用每天检查一次 GitHub 上的新版本（打开“首选项 › 关于”时也会检查）。如果找到新版本，会提供 **立即更新** 或 **稍后**（在通知、托盘菜单和“首选项 › 关于”中）：下载适合你格式的软件包，验证签名并安装（系统软件包会要求输入管理员密码；`.tar.gz` 则不会）。自行编译代码的用户只会收到通知和版本链接。

<details>
<summary>或从源代码编译</summary>

依赖项（Rust 1.99 或更高版本、FUSE 3 和窗口库）：

```bash
# Fedora/Nobara
sudo dnf install fuse3 webkit2gtk4.1-devel libsoup3-devel librsvg2-devel dbus-devel
# Debian/Ubuntu
sudo apt install fuse3 libwebkit2gtk-4.1-dev librsvg2-dev libdbus-1-dev build-essential
```

为当前用户编译并安装，无需 root（安装到 `~/.local`）：

```bash
scripts/install-dev.sh                 # compila en release e instala
scripts/install-dev.sh --dry-run       # solo muestra lo que instalaría
scripts/install-dev.sh --prefix /otro/lugar
```

会安装四个程序（服务、CLI、托盘和窗口）、用户级服务（systemd）、服务和窗口的 D-Bus 激活、应用菜单快捷方式、`.gdoc` 指针的打开方式、图标，以及 Nautilus、Nemo、Caja 和 Thunar 的右键菜单扩展。Dolphin 插件（菜单与状态徽章）通过 `integrations/dolphin/build.sh` 编译（需要 CMake 和 KF6）；`scripts/package.sh` 会自动编译它们并打包进软件包（或使用 `--dolphin PASTA`），而 `install-dev.sh` 会将其安装到 `~/.local`。

`scripts/package.sh dist` 会生成与发布版本相同的安装程序（需要
[nfpm](https://nfpm.goreleaser.com)）。

GeraSync 在两个脚本中通过 `--flavor gerasync` 编译（`scripts/install-dev.sh --flavor
gerasync`、`scripts/package.sh --flavor gerasync dist`），并需要将 Client ID 放入
`GERASYNC_CLIENT_ID` 和 `GERASYNC_CLIENT_SECRET` 变量；若要在没有它的情况下测试，
`GERASYNC_ALLOW_FAKE_CREDS=1` 会使用一个假的凭据（无法用于登录）。`scripts/cargo-gerasync.sh` 会在该变体中运行任意 cargo 命令
（例如 `scripts/cargo-gerasync.sh test --workspace`）。

</details>

**卸载：** 可通过应用菜单中的 **卸载 Google Drive** 项，或“首选项 › 关于”中的
**卸载…** 按钮执行。窗口会询问是否同时删除这台计算机上的数据（已连接的账户、缓存、离线文件、缩略图和首选项；失物招领中的副本会保留），如果应用来自软件包，系统会要求输入管理员密码。从商店或终端卸载（`apt remove`、`dnf remove`、`pacman -R`）只会移除程序，数据会保留，这是 Linux 的标准做法；通过 `.tar.gz` 安装的用户还可以运行 `./uninstall.sh`。

**2. 打开：** 在应用菜单中查找 **Google Drive**（或运行
`gdrive-desktop-linux-tray`）。托盘会启动服务；如果没有账户，则打开首次使用向导，逐步引导你创建 Client ID，每个按钮都会打开对应的 Google Cloud 页面并复制所需的值（与[指南](docs/guia-client-id.md)中的步骤相同）。之后粘贴 Client ID 和 Client secret，并在浏览器中登录。文件夹会出现在
`~/Google Drive/Mi unidad`。其他账户可从账户菜单（“添加其他账户”）登录，并获得各自的文件夹 `~/Google Drive (<correo>)`。

托盘中提供：同步状态、暂停/恢复、快速搜索（如果 KDE portal 支持，也可通过全局快捷键触发）、离线文件、错误列表、首选项和退出；托盘快捷项会打开“首选项”窗口中对应的部分。

主窗口顶部栏包含在线搜索（结果会显示在下拉列表中，不会打开新窗口）、暂停/恢复按钮、“更多选项”齿轮以及角落里的账户；搜索栏前是可将侧边栏折叠为图标的按钮。侧边栏包含首页、同步活动、已连接的文件夹和通知。活动与历史记录合并在一起：上方显示队列的当前状态，下方是 **全部**、**已同步** 和 **已删除** 筛选器，以及一个包含图标、名称、路径、大小、日期和状态的单一列表；点击任意一行会打开其所在文件夹（对于已删除的项目，会尝试打开本地仍可用的文件夹，如果已不存在则显示提醒）。首选项是一个带侧边栏菜单的单一窗口：我的计算机、Google Drive、设置、离线文件、与我共享、共享云端硬盘、错误列表、通知首选项和关于。“共享云端硬盘”顶部有两个标签页：云端硬盘列表和“管理共享云端硬盘”；没有云端硬盘时，提示居中显示在框内。快捷链接（网页版 Drive、常见问题、帮助、隐私权政策和使用条款）居中显示在“关于”末尾，没有标题；窗口较窄时分为两行并采用较小的行距。各部分的内容位于一个圆角边框中，背景色与搜索栏相同。“与我共享”中每一行的按钮对齐到不可见的网格单元格，“向云端硬盘添加快捷方式”始终分两行显示，服务返回的错误消息也已翻译为西班牙语。

**右键菜单：** 在“我的云端硬盘”、共享云端硬盘以及本地同步文件夹中的文件和文件夹上会出现 **Google Drive** 子菜单，包含在浏览器中打开、共享、复制链接、管理版本、向云端硬盘添加快捷方式、可离线使用/仅在线（根据当前状态勾选）、在文件夹中新建 Google 文档、表格或幻灯片、刷新文件夹以及查看回收站。对于尚未同步的文件夹，子菜单只显示 **添加到同步文件夹**；同步完成后会显示完整菜单，在挂载点之外也会显示。在“共享云端硬盘”文件夹中，可以新建云端硬盘，并打开“共享云端硬盘”中的“管理共享云端硬盘”标签页。“首选项”中的 **在文件管理器的“位置”中显示** 选项会将云端硬盘文件夹添加到 Dolphin 的“位置”以及 Nautilus、Nemo、Caja 和 Thunar 的收藏夹中。

| 文件管理器 | 工作方式 |
|---|---|
| Dolphin（KDE Plasma 6） | 随 `.deb`、`.rpm` 和 Arch 软件包提供的插件（右键菜单和状态徽章）。如果已安装 CMake 和 KF6，`scripts/package.sh` 会自动编译它，也可使用 `--dolphin PASTA`；`scripts/install-dev.sh`（从源代码安装到 `~/.local`）也会编译并安装它，并将 `QT_PLUGIN_PATH` 保存到 `~/.config/environment.d`（下次会话生效；`--no-dolphin` 可跳过）。`.tar.gz` 中不包含它：Qt 只会从系统文件夹中查找插件 |
| Nautilus（GNOME、Ubuntu、Pop!_OS 22.04、Zorin）、Nemo（Cinnamon、Mint）、Caja（MATE）、Thunar（Xfce） | 所有格式均附带该扩展；需要对应文件管理器的 Python 软件包：`nautilus-python`/`python3-nautilus`、`nemo-python`/`python3-nemo`、`python3-caja`/`python-caja` 或 `thunarx-python`。在 Nautilus、Nemo 和 Caja 中还会显示云端硬盘文件的状态徽章 |
| COSMIC Files（Pop!_OS 24.04） | 不支持扩展和子菜单：服务会放置独立操作，名称中带有“Google Drive:”，并在项目不属于云端硬盘时发出提醒 |

此外还提供 CLI：

| 命令 | 作用 |
|---|---|
| `login` / `status [--account <correo>]` | 登录账户 / 显示账户、文件夹和待上传内容 |
| `pin <ruta>` / `unpin <ruta>` | 设为可离线使用 / 仅在线 |
| `pause` / `resume` | 暂停和恢复同步 |
| `lost-and-found` | 列出因冲突而保存的编辑内容 |
| `logout [--account <correo> \| --all] [--finish \| --move <carpeta> \| --discard]` | 退出一个或所有账户，并决定如何处理待上传内容（失物招领永远不会被删除） |
| `open-pointer <archivo>` | 在浏览器中打开 `.gdoc`、`.gsheet`…（供双击使用） |
| `menu-action <acción> <ruta>…` | 执行右键菜单中的某个操作（供 COSMIC Files 使用） |
| `uninstall [--purge] [--yes]` | 卸载应用；`--purge` 还会删除这台计算机上的数据（请先断开账户） |

**MCP 服务器：** `gdrive-desktop-linux-mcp` 程序允许兼容 Model Context Protocol 的 AI 助手（Claude Desktop、Claude Code 等）通过应用的服务查询和整理云端硬盘，无需自己的凭据：查询某路径的同步状态、网页链接、受监控的文件夹、打开已填好收件人的“共享”窗口（未经你确认不会共享任何内容），以及将文件夹添加到同步——`backup`（复制到“计算机”，文件夹留在原处）或 `stream`（文件夹移至“我的云端硬盘”，原位置留下链接；原文件夹会被移至系统回收站）。要注册 MCP 客户端：

```json
{
  "mcpServers": {
    "google-drive": { "command": "gdrive-desktop-linux-mcp" }
  }
}
```

在 Claude Code 中：`claude mcp add google-drive -- gdrive-desktop-linux-mcp`。

已知限制：

- **Vim 和 Neovim**（默认 `backupcopy=auto`）会通过重命名原文件并创建新文件来保存：内容不会丢失，但在云端硬盘中文件会获得新的 ID，旧文件会进入回收站（旧文件的共享链接将失效）。设置 `set backupcopy=yes` 可保留 ID。
- 在此处创建但尚未上传的文件夹若被移到回收站，只会从这台计算机上消失。
- 尚未完成首次云端硬盘读取且启动时无法上传的账户（没有网络或登录已过期）会从列表中排除，直到下次启动。
- 在镜像模式下，共享云端硬盘仍位于 Google Drive 文件夹中（处于流式传输模式），与原版相同。

手动测试脚本（以及已验证的内容）：[docs/testes](docs/testes/README.md)。

## 路线图

每个阶段都会在下一阶段开始前完成并可用。

| 版本 | 阶段 |
|---|---|
| 0.0.x | 设计与规范 |
| 0.1 | 引擎：虚拟文件夹、缓存、同步和离线模式 |
| 0.2 | 托盘、窗口、带登录的首次使用和首选项 |
| 0.3 | 文件管理器中的 Google 缩略图 |
| 0.4 | 各发行版安装程序和卸载程序 |
| 0.5 | 所有文件管理器的右键菜单 |
| 0.6 | 性能：空闲 CPU、大文件夹、并行下载与上传 |
| 0.7 | Dolphin 完整功能：状态图标、共享窗口和版本窗口 |
| 0.8 | 多账户和共享云端硬盘 |
| 0.9 | 文件夹备份、已连接文件夹、镜像模式和设备 |
| 0.10 | 诊断与反馈、其余通知、MCP 服务器、其余策略、勒索软件和数据库恢复 |
| 0.11 | 窗口、托盘和首选项的最后细节；欢迎导览；带专属提示的云端硬盘限制 |
| 1.0 | 与 Windows 版本功能对齐，逐项见[功能对照矩阵](docs/paridade.md) |
| 1.1 | 1.0 的遗留问题：修复罕见竞态条件和计算机文件夹中的错误徽章 |
| 1.2 | 健壮性：卸载、更改文件夹和提醒不再无限等待；计算机文件夹的权限错误有专属提示 |
| 1.3 | GeraSync，第二个变体，无需创建 Client ID |
| 1.4 | 自动更新：**立即更新** 或 **稍后**，带签名的发布版本 ← **我们在这里** |

## 版本管理

项目遵循[语义化版本](https://semver.org/lang/es/)（`MAYOR.MENOR.CORRECCIÓN`）。
所有更改都记录在 [CHANGELOG](CHANGELOG.md) 中，每个已发布版本都会打上 `vX.Y.Z` 标签。

## 如何贡献

欢迎以代码、测试、翻译、文档或使用体验等形式参与贡献。帮助的最好方式是使用应用，并就出现的问题或建议提交 *issue*。提交代码前，请查看 [docs/testes](docs/testes/README.md) 中如何运行测试。

有一条规则适用于所有人：**任何 Google 的代码、文本、图标、字体或其他文件**都不得进入本仓库。可以研究和描述官方应用的行为，但实现必须由我们自己完成。

## 常见问题

**它是官方的吗？** 不是。本项目与 Google 没有任何关联。

**它安全吗？** 应用仅通过 Google 的公共 API 并在你的授权（OAuth）下访问你的账户，代码公开，任何人都可以审查。

**为什么用 Rust？** 因为这个服务会持续运行并处理你的文件，Rust 的内存安全性和性能都很出色。

## 法律声明

本项目与 Google LLC 无关，也未获得其认可。“Google Drive”和“Google 相册”是 Google LLC 的注册商标，此处提及仅用于说明兼容性。

## 许可证

[GNU GPL v3.0](LICENSE)：你可以使用、研究、修改和重新分发该应用。分发修改后的版本时也必须开源。
