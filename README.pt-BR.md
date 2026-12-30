<p align="center">
  <img src="assets/icons/hicolor/128x128/apps/io.github.junior9283.GDriveDesktopLinux.png" alt="Ícone do gdrive-desktop-linux" width="128">
</p>

# gdrive-desktop-linux

![Versão](https://img.shields.io/badge/versi%C3%B3n-1.4.33-blue)
![Estado](https://img.shields.io/badge/estado-estable-brightgreen)
![Licença](https://img.shields.io/badge/licencia-GPL--3.0-green)
![Linguagem](https://img.shields.io/badge/Rust-%E2%9C%93-b7410e)
[![CI](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MusiCrazyJavier/gdrive-desktop-linux?label=release)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/MusiCrazyJavier/gdrive-desktop-linux/total?label=downloads)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases)

**Idiomas:** [Espanhol](README.md) · [Português (Brasil)](README.pt-BR.md) · [Inglês](README.en.md) · [Chinês (Simplificado)](README.zh-CN.md) · [Hindi](README.hi.md) · [Árabe](README.ar.md) · [Francês](README.fr.md) · [Russo](README.ru.md) · [Náhuat](README.nah.md) · [Maya](README.yua.md) · [Mixteco](README.mix.md) · [Tsotsil](README.tzo.md)

Cliente **não oficial** do Google Drive para Linux, escrito em Rust, com o mesmo comportamento,
aparência e funcionalidades do Google Drive para computador (versão Windows).

> **Fork:** este repositório (`MusiCrazyJavier/gdrive-desktop-linux`) mantém o código do projeto
> original, sua documentação traduzida para o espanhol e compilações com a tradução `es-MX`, a
> integração com gerenciadores de arquivos e as correções de segurança. As compilações são publicadas
> nas [releases do fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases). O
> projeto original em português está em
> [`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux).

---

## Por que este projeto existe

O Google oferece o Google Drive para computador apenas para Windows e macOS. No Linux, as opções
atuais são montar o Drive com ferramentas genéricas de linha de comando ou usar apenas o navegador.
Nenhuma oferece a experiência do app oficial: instalar, fazer login e ter uma pasta na qual os
arquivos vivem na nuvem até você abri-los, com ícone na bandeja, «Disponível off-line» e backup
de pastas.

Este projeto quer preencher essa lacuna com um app **nativo para Linux**, feito do zero.

## O que o app faz

<p align="center">
  <img src="docs/imagens/pt-BR/janela-principal.png" alt="Janela principal: barra superior com busca on-line, pausa, engrenagem e conta; barra lateral recolhível e cartões de Início" width="720">
</p>

| Área | Estado |
|---|---|
| **Pasta do Drive** | ✅ Todo o Meu Drive em `~/Google Drive/Meu Drive` e as unidades compartilhadas em `~/Google Drive/Unidades compartilhadas` (quando a conta tem alguma); os arquivos vivem na nuvem e são baixados só quando você os abre (e só os trechos lidos). No modo Réplica, o Meu Drive fica completo em uma pasta do computador. |
| **Off-line** | ✅ «Disponível off-line» em arquivos e pastas, e «Somente on-line» para liberar espaço na hora; as alterações feitas sem internet são enviadas quando a conexão volta. |
| **Sincronização** | ✅ Envio e download automáticos, fila que sobrevive a reinicializações, conflitos salvos em Lost and Found, lixeira (restaurar é arrastar de volta), limites de largura de banda e pausa. |
| **Documentos do Google** | ✅ Documentos, Planilhas e Apresentações aparecem na pasta e abrem no navegador com duplo clique; nas pastas sincronizadas podem ser convertidos para Microsoft Office (`.docx`, `.xlsx`, `.pptx`) ou OpenDocument (`.odt`, `.ods`, `.odp`) em Preferências › Configurações, e as alterações locais voltam ao mesmo Documento do Google. |
| **Bandeja e janela** | ✅ Ícone na bandeja, janela principal minimalista com busca on-line expansível, botão de pausa e engrenagem de «Mais opções» na barra superior, botão para recolher a barra lateral antes da busca, atividade e histórico fundidos com estado da fila e filtros Todos/Sincronizados/Excluídos, Preferências unificadas com menu lateral (Meu computador, Google Drive, Configurações, Arquivos off-line, Compartilhados comigo, Unidades compartilhadas —com abas Lista e Gerenciar—, Lista de erros, Preferências de notificações e Sobre, com os Links centralizados no final de Sobre), notificações e menu da conta com foto e uso do espaço. |
| **Idiomas** | ✅ Espanhol (México), português (Brasil) e inglês vêm incluídos na instalação; chinês mandarim, hindi, árabe padrão moderno, francês, russo, náuat, maia, mixteco e tsotsil são baixados do repositório ao escolhê-los. Em Preferências › Configurações › Idioma, «Automático» usa o idioma do sistema; a janela, os menus, os avisos e as notificações usam o idioma escolhido. |
| **Primeiro uso** | ✅ Guia do ID de cliente dentro do app, com botões que abrem cada página do Google Cloud, Resumo do escolhido e tour pela janela principal. |
| **Miniaturas** | ✅ As imagens aparecem com miniatura no Dolphin e em outros gerenciadores de arquivos, usando as miniaturas do Google, sem baixar os arquivos. |
| **Navegador de nuvem** | ✅ Na barra lateral da janela principal: lista Meu Drive, Compartilhados comigo e as unidades compartilhadas habilitadas com migalhas de pão, filtro por pasta, abrir na web, copiar link, compartilhar, mover para a lixeira e o menu **Novo** para criar pastas, Documentos, Planilhas ou Apresentações; o que é criado ou aberto fica em **Recentes**. |
| **Modo headless (servidor)** | ✅ `gdrive-desktop-linuxd --headless` (ou `GDL_HEADLESS=1`): sincroniza pastas do computador sem montar FUSE nem integrações de desktop, com credenciais em arquivo privado; a CLI permite fazer login, adicionar, remover ou mudar o sentido das pastas e editar preferências. |
| **Menu de contexto** | ✅ Abrir no navegador, copiar link (com o aviso de quem pode abrir), adicionar atalho do Drive, adicionar uma pasta às Pastas Sincronizadas (única opção em pastas ainda não sincronizadas), off-line / somente on-line na montagem e nas pastas sincronizadas locais, novo Documento, Planilha ou Apresentação, atualizar e lixeira, no Dolphin, Nautilus, Nemo, Caja, Thunar e COSMIC Files. |
| **Compartilhar e versões** | ✅ No menu de contexto: janela Compartilhar (pessoas, papéis, acesso geral e link), Gerenciar versões (baixar, restaurar, manter para sempre) e arquivos do Office abertos em Documentos, Planilhas ou Apresentações. |
| **Instalação e desinstalação** | ✅ Pacotes `.deb`, `.rpm`, Arch e `.tar.gz`, e um desinstalador com a opção de apagar também os dados do computador. |
| **Ícones de estado** | ✅ Na nuvem, baixado (em cache), off-line (fixado), sincronizando, em conflito e com erro, no Dolphin (também nas pastas sincronizadas do computador) e no Nautilus, Nemo e Caja para os arquivos do Drive. A pasta do Drive fica fora do indexador do KDE (Baloo), que baixaria tudo para ler. |
| **Backup e réplica** | ✅ Pastas do computador sincronizadas com «Computadores» no Drive, Meu Drive no modo Réplica (cópia completa em uma pasta comum, com a troca de volta para Transmissão) e backup de pen drives e cartões de memória quando conectam. |
| **Contas** | ✅ Até 4 contas do Google ao mesmo tempo, cada uma com sua pasta (que pode ser alterada), trocadas pelo menu da conta. |
| **Unidades compartilhadas** | ✅ Na pasta de cada conta e em Preferências › Unidades compartilhadas, com duas abas: a lista de unidades (abrir na pasta ou na web) e «Gerenciar unidades compartilhadas» para ativar/desativar, criar uma nova e salvar. |
| **Proteção e recuperação** | ✅ Arquivos reescritos com aparência de criptografia por um vírus, ou renomeados em massa para extensões de criptografia, pausam os envios e pedem confirmação; dados locais corrompidos são refeitos a partir do Drive, com as edições pendentes salvas em Lost and Found, que pode ser levado completo para uma pasta escolhida. |
| **Avisos** | ✅ Sem permissão, conta bloqueada, armazenamento quase cheio, disco cheio, envios parados há dias, itens recuperados, limites do Drive, login bloqueado pela organização, itens movidos para onde outras pessoas os veem, nova versão do app e os demais, cada tipo pode ser desativado nas preferências de notificações. Os avisos com ações aparecem com o texto em cima e os botões separados, e somem da lista assim que são tratados. |
| **Atualizações** | ✅ Ao encontrar uma versão nova, o app oferece **Atualizar agora** ou **Depois** (na notificação, na bandeja e em Preferências › Sobre) e se instala sozinho, verificando a assinatura do projeto. |
| **Diagnóstico e feedback** | ✅ Log detalhado, pacote de informações de diagnóstico sem tokens nem e-mails, Enviar feedback (issue já preenchida) e relatório de falhas, enviado só por você. |
| **Assistentes de IA** | ✅ Servidor MCP: estado e link de um caminho, pastas monitoradas, janela Compartilhar com o e-mail já preenchido e adicionar pastas à sincronização. |

A lista completa e detalhada está na especificação em [`docs/`](docs/).

### Telas

| Janela principal | Atividade de sincronização |
|---|---|
| ![Janela principal com busca on-line, pausa, engrenagem, conta e barra lateral recolhível](docs/imagens/pt-BR/janela-principal.png) | ![Atividade e histórico fundidos com estado da fila e filtros Todos, Sincronizados e Excluídos](docs/imagens/pt-BR/atividade.png) |
| **Login (primeiro uso)** | **Busca on-line** |
| ![Guia do ID de cliente no primeiro uso](docs/imagens/pt-BR/primeiro-uso.png) | ![Resultados expansíveis da busca na barra superior](docs/imagens/pt-BR/pesquisa.png) |
| **Menu da conta** | **Menu de mais opções (engrenagem)** |
| ![Menu da conta com a foto, o uso do espaço e «Adicionar outra conta»](docs/imagens/pt-BR/menu-da-conta.png) | ![Menu de mais opções com comentários, diagnóstico, Preferências e Sobre](docs/imagens/pt-BR/mais-opcoes.png) |
| **Preferências › Google Drive** | **Preferências › Configurações** |
| ![Seção Google Drive das Preferências com o menu lateral unificado](docs/imagens/pt-BR/preferencias.png) | ![Seção Configurações das Preferências com o menu lateral unificado](docs/imagens/pt-BR/configuracoes.png) |
| **Preferências › Meu computador** | **Preferências › Arquivos off-line** |
| ![Seção Meu computador com pastas, dispositivos e exclusões](docs/imagens/pt-BR/meu-computador.png) | ![Seção Arquivos off-line com a barra de uso do disco e os itens fixados](docs/imagens/pt-BR/arquivos-off-line.png) |
| **Preferências › Compartilhados comigo** | **Preferências › Unidades compartilhadas** |
| ![Seção Compartilhados comigo com os botões alinhados em grade](docs/imagens/pt-BR/compartilhados.png) | ![Unidades compartilhadas com as abas Lista e Gerenciar; a lista abre cada unidade na pasta ou na web](docs/imagens/pt-BR/visao-drives.png) |
| **Preferências › Unidades compartilhadas › Gerenciar** | **Preferências › Replicar Meu Drive** |
| ![Aba Gerenciar unidades compartilhadas com uma chave para cada unidade e Nova unidade compartilhada](docs/imagens/pt-BR/drives-compartilhados.png) | ![Diálogo para replicar o Meu Drive com o tamanho a baixar e o espaço livre](docs/imagens/pt-BR/espelhar.png) |
| **Preferências › Preferências de notificações** | **Preferências › Lista de erros** |
| ![Seção Preferências de notificações com uma chave por família de aviso](docs/imagens/pt-BR/notificacoes.png) | ![Seção Lista de erros das Preferências](docs/imagens/pt-BR/erros.png) |
| **Compartilhar** | **Gerenciar versões** |
| ![Janela Compartilhar com as pessoas, os papéis e o acesso geral](docs/imagens/pt-BR/compartilhar.png) | ![Versões salvas de um arquivo, da atual à mais antiga](docs/imagens/pt-BR/versoes.png) |
| **Adicionar atalho do Drive** | **Preferências › Sobre** |
| ![Escolha da pasta do atalho: Meu Drive e as unidades compartilhadas](docs/imagens/pt-BR/adicionar-atalho.png) | ![Seção Sobre das Preferências com a versão, a licença e os links rápidos no final](docs/imagens/pt-BR/sobre.png) |
| **Desinstalar** | **Enviar feedback** |
| ![Janela que pergunta se os dados do computador também serão apagados](docs/imagens/pt-BR/desinstalar.png) | ![Enviar feedback: o tipo, a descrição e o pacote de diagnóstico opcional](docs/imagens/pt-BR/feedback.png) |
| **Resumo do primeiro uso** | **Tour da janela principal** |
| ![Resumo com a conta, o modo do Meu Drive e as pastas escolhidas](docs/imagens/pt-BR/resumo.png) | ![Balão do tour sobre os cartões de Início](docs/imagens/pt-BR/tour.png) |

## Como funciona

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

### Diferenças inevitáveis em relação ao app oficial

- **Atualizações pela nuvem:** chegam em segundos, mas não na hora. O app oficial usa um
  canal de notificação interno do Google que não está disponível para terceiros.
- **Login:** nunca usa a identidade do app oficial. Na variante gdrive-desktop-linux,
  cada pessoa cria seu próprio ID de cliente no Google Cloud, com o guia dentro do app ou o
  [guia passo a passo](docs/guia-client-id.md); o GeraSync usa o ID de cliente do projeto, incluído
  na compilação.
- **Avisos ao mover para pastas compartilhadas:** o app oficial pergunta antes de mover; uma pasta
  montada não consegue perguntar no meio de um `mv`, então o aviso chega logo depois, dizendo
  quem passou a ver o item (e pode ser desativado).
- **Versões de um arquivo:** em vez de uma pasta oculta com as versões, o menu de contexto
  abre a janela «Gerenciar versões» (baixar, restaurar, manter para sempre).
- **Lixeira:** a `.Lixeira do Drive` da pasta é somente leitura; para restaurar, arraste o
  item para uma pasta do Drive (ou use a lixeira do gerenciador de arquivos, que envia para a
  do Drive).
- **Relatório de falhas:** nunca sai sozinho. Com o relatório automático ativado, o app oferece
  enviá-lo depois de uma falha e você revisa antes.
- **Backups de pastas:** a API pública não cria a seção «Computadores» do Drive. Os backups
  ficam em `Meu Drive/Computadores/<nome-do-computador>/`, e a pasta do app mostra
  «Computadores» como no original.
- **Pastas de rede (NAS):** podem ser sincronizadas como as pastas do computador: são comparadas a cada 6 horas (sem inotify) e, por padrão, usam Só enviar (backup); a Réplica continua sem aceitar volumes de rede.
- **Conversão de Documentos do Google:** opcional e desativada de fábrica em Preferências › Configurações › Documentos do Google; Documentos, Planilhas e Apresentações são salvos como Microsoft Office ou OpenDocument nas pastas sincronizadas e as alterações voltam ao Google. A montagem Transmissão mantém os ponteiros e o formato é trocado sem reiniciar (as cópias locais editadas são mantidas como arquivos binários separados).
- **«Adicionar à réplica» no menu do Dolphin:** não existe, porque no Linux a Réplica é sempre
  do Meu Drive completo (não de pastas escolhidas).
- **Atalho global:** usa só o portal XDG GlobalShortcuts, que o Plasma 6 e o GNOME 48 já implementam;
  sem o portal, o atalho fica desativado e as Preferências dizem isso.
- **«Perguntar ao Gemini» no menu do Dolphin:** não há endereço público para abrir um arquivo no
  Gemini; o cartão da janela principal leva à página do Gemini.
- **Sem o limite de 4 GB por arquivo** da unidade virtual do Windows: aqui o limite é o da
  nuvem.
- **Ficam de fora:** presença em tempo real do Office, complementos do Outlook/Meet e backup no
  Google Fotos (descontinuado pelo Google).

A especificação completa está em
[`docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md`](docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md).

## Duas variantes: gdrive-desktop-linux e GeraSync

Os releases do projeto original trazem os instaladores de duas variantes do mesmo código. Escolha
uma (ou as duas: convivem no mesmo computador, cada uma com sua própria pasta, dados, serviço e
ícone). As compilações deste fork publicam a variante `gdrive-desktop-linux`; o GeraSync continua
nos releases do projeto original.

| | **gdrive-desktop-linux** | **GeraSync** |
|---|---|---|
| Login | você cria seu próprio ID de cliente no Google Cloud ([guia](docs/guia-client-id.md)) | instale e faça login: o ID de cliente oficial já vem incluído |
| Arquivos do release | `gdrive-desktop-linux*` | `gerasync*` |
| Pasta | `~/Google Drive` | `~/GeraSync` |
| Site | esta página | [gerasync.solusapp.net](https://gerasync.solusapp.net/) |

O GeraSync está em verificação pelo Google. Até terminar, a tela de login mostra
o aviso de app não verificado (clique em Avançado e depois em Acessar o GeraSync) e aplica o
limite de 100 contas do Google para apps em verificação. O material do pedido está em
[`docs/verificacao-google/`](docs/verificacao-google/checklist.md).

## Como instalar

**1. Instalar.** Baixe da [página de releases do fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
o arquivo da sua distribuição (64 bits, x86_64). Para o GeraSync, use os releases do
[projeto original](https://github.com/junior9283/gdrive-desktop-linux/releases/latest) e troque
`gdrive-desktop-linux` por `gerasync` no nome do arquivo:

| Distribuição | Arquivo | Como instalar |
|---|---|---|
| Ubuntu 22.04+, Debian 12+, Mint, Pop!_OS | `.deb` | `sudo apt install ./gdrive-desktop-linux_*.deb` |
| Fedora, Nobara, openSUSE | `.rpm` | `sudo dnf install ./gdrive-desktop-linux-*.rpm` (openSUSE: `sudo zypper install --allow-unsigned-rpm ./…rpm`) |
| Arch, Manjaro, EndeavourOS, CachyOS | `.pkg.tar.zst` | `sudo pacman -U ./gdrive-desktop-linux-*.pkg.tar.zst` |
| Qualquer outra | `.tar.gz` | instale FUSE 3 e WebKitGTK 4.1 da distribuição; depois `tar -xzf gdrive-desktop-linux-*.tar.gz` e `./gdrive-desktop-linux-*/install.sh` (instala em `~/.local`, sem root) |

O `SHA256SUMS` do release verifica os arquivos baixados
(`sha256sum -c --ignore-missing SHA256SUMS`), e o `SHA256SUMS.minisig` verifica o próprio
`SHA256SUMS` com a chave do projeto (a mesma que o app usa antes de se atualizar sozinho):

```bash
minisign -Vm SHA256SUMS -P RWSng4WRLLYchbPzxW1yOVFLdoN0ZBk/PGbzVnNqrHhe29e2b8dFJIYq
```

**Atualizações.** Uma vez por dia (e ao abrir Preferências › Sobre) o app procura uma versão nova
no GitHub. Se encontrar, oferece **Atualizar agora** ou **Depois** (na notificação, no menu da
bandeja e em Preferências › Sobre): baixa o pacote do seu formato, verifica a assinatura e instala
(os pacotes do sistema pedem a senha de administrador; o `.tar.gz` não). Quem compilou o
código só recebe o aviso e o link da versão.

<details>
<summary>Ou compilar o código</summary>

Dependências (Rust 1.99 ou posterior, FUSE 3 e as bibliotecas da janela):

```bash
# Fedora/Nobara
sudo dnf install fuse3 webkit2gtk4.1-devel libsoup3-devel librsvg2-devel dbus-devel
# Debian/Ubuntu
sudo apt install fuse3 libwebkit2gtk-4.1-dev librsvg2-dev libdbus-1-dev build-essential
```

Compilar e instalar para seu usuário, sem root (em `~/.local`):

```bash
scripts/install-dev.sh                 # compila em release e instala
scripts/install-dev.sh --dry-run       # só mostra o que instalaria
scripts/install-dev.sh --prefix /otro/lugar
```

Instala os quatro programas (serviço, CLI, bandeja e janela), o serviço de usuário (systemd),
a ativação do serviço e da janela por D-Bus, o atalho no menu de aplicativos,
a abertura dos ponteiros `.gdoc`, os ícones e a extensão do menu de contexto para Nautilus,
Nemo, Caja e Thunar. Os complementos do Dolphin (menu e selos de estado) são compilados com
`integrations/dolphin/build.sh` (CMake e KF6); `scripts/package.sh` faz isso sozinho e os inclui nos
pacotes (ou use `--dolphin PASTA`), e `install-dev.sh` os instala em `~/.local`.

`scripts/package.sh dist` gera os mesmos instaladores do release (requer
[nfpm](https://nfpm.goreleaser.com)).

O GeraSync é compilado com `--flavor gerasync` nos dois scripts (`scripts/install-dev.sh --flavor
gerasync`, `scripts/package.sh --flavor gerasync dist`) e precisa do ID de cliente nas variáveis
`GERASYNC_CLIENT_ID` e `GERASYNC_CLIENT_SECRET`; para testar sem ele, `GERASYNC_ALLOW_FAKE_CREDS=1`
usa um falso (que não faz login). `scripts/cargo-gerasync.sh` executa qualquer comando de cargo
nessa variante (p. ex. `scripts/cargo-gerasync.sh test --workspace`).

</details>

**Desinstalar:** pelo item **Desinstalar Google Drive** do menu de aplicativos ou pelo
botão **Desinstalar…** em Preferências › Sobre. A janela pergunta se também apaga os dados
deste computador (conta conectada, cache, arquivos off-line, miniaturas e preferências; as
cópias do Lost and Found ficam) e, se o app veio de um pacote, o sistema pede a senha de
administrador. Na loja ou no terminal (`apt remove`, `dnf remove`, `pacman -R`) só saem os
programas e os dados ficam, como é o padrão no Linux; quem instalou por `.tar.gz` também
pode executar `./uninstall.sh`.

**2. Abrir:** procure **Google Drive** no menu de aplicativos (ou execute
`gdrive-desktop-linux-tray`). A bandeja liga o serviço e, sem conta, abre o primeiro uso, que
guia a criação do seu ID de cliente parte por parte, com botões que abrem cada página do Google
Cloud e copiam os valores (o mesmo passo a passo do [guia](docs/guia-client-id.md)). Depois,
cole o ID de cliente e o segredo e faça login no navegador. A pasta aparece em
`~/Google Drive/Meu Drive`. Outras contas entram pelo menu da conta («Adicionar outra conta») e
recebem sua própria pasta, `~/Google Drive (<e-mail>)`.

Na bandeja: estado da sincronização, pausar/retomar, busca rápida (também pelo atalho
global, se o portal do KDE aceitar), arquivos off-line, lista de erros, preferências e sair;
os acessos da bandeja abrem a seção correspondente da janela de Preferências.

A janela principal tem uma barra superior com a busca on-line (os resultados aparecem em uma
lista expansível sem abrir outra janela), o botão Pausar/Retomar, a engrenagem de «Mais opções» e a
conta no canto; antes da busca está o botão que recolhe a barra lateral para ícones. A barra
lateral fica em Início, Atividade de sincronização, Pastas conectadas e Notificações. Atividade
e Histórico estão fundidos: em cima vê-se o estado atual da fila, embaixo os filtros **Todos**,
**Sincronizados** e **Excluídos**, e uma lista única com ícone, nome, caminho, tamanho, data e estado;
ao clicar em qualquer linha abre-se sua pasta contenedora (nos excluídos tenta-se a
pasta local disponível e, se não existir mais, mostra-se um aviso). As Preferências são uma única
janela com menu lateral: Meu computador, Google Drive, Configurações, Arquivos off-line,
Compartilhados comigo, Unidades compartilhadas, Lista de erros, Preferências de notificações e Sobre.
Unidades compartilhadas tem duas abas no topo: a lista de unidades e
«Gerenciar unidades compartilhadas»; quando não há unidades, o aviso fica centralizado no quadro.
Os Links (Drive na web, perguntas frequentes, ajuda, privacidade e termos) vão centralizados no
final de Sobre, sem legenda, com duas linhas e espaçamento curto quando a janela é estreita. O
conteúdo de cada seção fica em um quadro arredondado do tom da barra de busca. Em Compartilhados
comigo os botões de cada linha se alinham em células invisíveis de grade, com «Adicionar atalho
do Drive» sempre em duas linhas e as mensagens de erro do serviço traduzidas para o espanhol.

**Menu de contexto:** nos arquivos e pastas do Meu Drive, das unidades compartilhadas e das
pastas sincronizadas locais aparece o submenu **Google Drive**, com abrir no navegador,
compartilhar, copiar link, gerenciar versões, adicionar atalho do Drive, Disponível off-line /
Somente on-line (marcado conforme o estado atual), novo Documento, Planilha ou
Apresentação do Google na pasta, atualizar a pasta e ver a lixeira. Em uma pasta que
ainda não está sincronizada, o submenu mostra só **Adicionar às Pastas Sincronizadas**; quando a
sincronização termina, aparece o menu completo, também fora da montagem. Na pasta «Unidades
compartilhadas» cria uma unidade nova e abre a aba «Gerenciar unidades compartilhadas» dentro
de Unidades compartilhadas. A opção **Mostrar nos
Locais do gerenciador de arquivos** das Preferências adiciona a pasta do Drive aos Locais
do Dolphin e aos favoritos do Nautilus, Nemo, Caja e Thunar.

| Gerenciador | Como funciona |
|---|---|
| Dolphin (KDE Plasma 6) | complemento que vem nos pacotes `.deb`, `.rpm` e Arch (o menu de contexto e os selos de estado). `scripts/package.sh` o compila automaticamente se houver CMake e KF6, ou usa `--dolphin PASTA`; `scripts/install-dev.sh` (instalação em `~/.local`, a partir do código-fonte) também o compila e instala, e salva `QT_PLUGIN_PATH` em `~/.config/environment.d` (vale na próxima sessão; `--no-dolphin` o omite). No `.tar.gz` não vem: o Qt só procura complementos nas pastas do sistema |
| Nautilus (GNOME, Ubuntu, Pop!_OS 22.04, Zorin), Nemo (Cinnamon, Mint), Caja (MATE), Thunar (Xfce) | extensão que vem em todos os formatos; precisa do pacote de Python do gerenciador: `nautilus-python`/`python3-nautilus`, `nemo-python`/`python3-nemo`, `python3-caja`/`python-caja` ou `thunarx-python`. No Nautilus, Nemo e Caja mostra também os emblemas de estado dos arquivos do Drive |
| COSMIC Files (Pop!_OS 24.04) | não aceita extensões nem submenus: o serviço coloca as ações soltas, com «Google Drive:» no nome, e avisam quando o item não é do Drive |

Também há uma CLI:

| Comando | O que faz |
|---|---|
| `login` / `status [--account <correo>]` | faz login em uma conta / mostra conta, pasta e envios pendentes |
| `pin <ruta>` / `unpin <ruta>` | deixa disponível off-line / somente on-line |
| `pause` / `resume` | pausa e retoma a sincronização |
| `lost-and-found` | lista as edições salvas por conflito |
| `logout [--account <correo> \| --all] [--finish \| --move <carpeta> \| --discard]` | encerra uma conta ou todas, decidindo o que fazer com os envios pendentes (o Lost and Found nunca é apagado) |
| `open-pointer <archivo>` | abre um `.gdoc`, `.gsheet`… no navegador (usado pelo duplo clique) |
| `menu-action <acción> <ruta>…` | executa uma ação do menu de contexto (usado pelo COSMIC Files) |
| `uninstall [--purge] [--yes]` | desinstala o app; `--purge` apaga também os dados deste computador (desconecta a conta antes) |

**Servidor MCP:** o programa `gdrive-desktop-linux-mcp` permite que um assistente de IA compatível
com Model Context Protocol (Claude Desktop, Claude Code e outros) consulte e organize o Drive através
do serviço do app, sem credenciais próprias: estado de sincronização de um caminho, link web,
pastas monitoradas, abrir a janela Compartilhar com um e-mail já preenchido (nada é compartilhado sem
que você confirme) e adicionar uma pasta à sincronização — `backup` (cópia em «Computadores», a
pasta fica onde está) ou `stream` (a pasta vai para o Meu Drive e um link fica no lugar; a
original vai para a lixeira do sistema). Para registrar um cliente MCP:

```json
{
  "mcpServers": {
    "google-drive": { "command": "gdrive-desktop-linux-mcp" }
  }
}
```

Em Claude Code: `claude mcp add google-drive -- gdrive-desktop-linux-mcp`.

Limitações conhecidas:

- **Vim e Neovim** (com o valor padrão `backupcopy=auto`) salvam renomeando o original e
  criando outro: o conteúdo não se perde, mas no Drive o arquivo ganha um ID novo e o antigo
  vai para a lixeira (os links compartilhados do antigo param de funcionar). Com `set backupcopy=yes`
  o ID é preservado.
- Uma pasta criada aqui que ainda não foi enviada e é mandada para a lixeira desaparece só deste
  computador.
- Uma conta que ainda não terminou a primeira leitura do Drive e não consegue enviar ao iniciar (sem
  internet ou com o login vencido) fica fora da lista até a próxima inicialização.
- No modo Réplica, as unidades compartilhadas continuam na pasta do Google Drive (em
  Transmissão), como no original.

Roteiro de teste manual (e o que já foi verificado): [docs/testes](docs/testes/README.md).

## Roteiro

Cada etapa sai funcionando antes da seguinte.

| Versão | Etapa |
|---|---|
| 0.0.x | Design e especificação |
| 0.1 | Motor: pasta virtual, cache, sincronização e modo off-line |
| 0.2 | Bandeja, janela, primeiro uso com login e preferências |
| 0.3 | Miniaturas do Google no gerenciador de arquivos |
| 0.4 | Instaladores para as distribuições e desinstalador |
| 0.5 | Menu de contexto em todos os gerenciadores |
| 0.6 | Desempenho: CPU em repouso, pastas grandes, downloads e envios em paralelo |
| 0.7 | Dolphin completo: ícones de estado, janelas de compartilhar e de versões |
| 0.8 | Várias contas e unidades compartilhadas |
| 0.9 | Backup de pastas, pastas conectadas, modo réplica e dispositivos |
| 0.10 | Diagnóstico e feedback, notificações restantes, servidor MCP, políticas restantes, ransomware e recuperação do banco de dados |
| 0.11 | Últimos itens da janela, da bandeja e das Preferências; tour de boas-vindas; limites do Drive com mensagem própria |
| 1.0 | Paridade com a versão Windows, item por item na [matriz de paridade](docs/paridade.md) |
| 1.1 | Pendências da 1.0: corridas raras corrigidas e selo de erro nas pastas do computador |
| 1.2 | Robustez: a desmontagem, a troca de pasta e os avisos não esperam sem fim; erros de permissão nas pastas do computador com texto próprio |
| 1.3 | GeraSync, a segunda variante, que entra sem criar ID de cliente |
| 1.4 | Atualização automática: **Atualizar agora** ou **Depois**, com releases assinados ← **estamos aqui** |

## Versionamento

O projeto segue o [Versionamento Semântico](https://semver.org/lang/es/) (`MAIOR.MENOR.CORREÇÃO`).
Toda alteração é registrada no [CHANGELOG](CHANGELOG.md), e cada versão publicada recebe uma tag
`vX.Y.Z`.

## Como contribuir

As contribuições são bem-vindas, seja em código, testes, tradução, documentação ou relatos
de uso. A melhor forma de ajudar é usar o app e abrir uma *issue* com o que deu errado ou com
sugestões. Antes de enviar código, veja como executar os testes em
[docs/testes](docs/testes/README.md).

Uma regra vale para todos: **nenhum código, texto, ícone, fonte ou outro arquivo do Google** pode
entrar no repositório. O comportamento do app oficial pode ser estudado e descrito, mas a
implementação precisa ser própria.

## Perguntas frequentes

**É oficial?** Não. O projeto não tem vínculo com o Google.

**É seguro?** O app só acessa sua conta através da API pública do Google, com sua
autorização (OAuth), e o código é aberto para que qualquer pessoa o revise.

**Por que Rust?** Pela segurança de memória e o desempenho em um serviço que fica rodando
o tempo todo e manipula seus arquivos.

## Aviso legal

Este projeto não tem vínculo com a Google LLC nem conta com seu endosso. «Google Drive» e «Google
Fotos» são marcas registradas da Google LLC e são mencionadas aqui apenas para indicar compatibilidade.

## Licença

[GNU GPL v3.0](LICENSE): você pode usar, estudar, modificar e redistribuir o app. As versões
modificadas distribuídas também precisam ter o código aberto.
