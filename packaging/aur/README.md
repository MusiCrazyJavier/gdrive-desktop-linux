# Paquete AUR: `gdrive-desktop-linux-bin`

`gdrive-desktop-linux-bin/PKGBUILD` empaqueta el `.pkg.tar.zst` ya compilado y firmado de la
release del fork, sin recompilar Rust. Depende de `fuse3`, `webkit2gtk-4.1` y `dbus`; `kio` y
`python-gobject` son opcionales para el menú contextual y las extensiones de los gestores de
archivos.

## Probar el paquete localmente

```sh
cd packaging/aur/gdrive-desktop-linux-bin
makepkg -f
sudo pacman -U gdrive-desktop-linux-bin-1.4.34-1-x86_64.pkg.tar.zst
```

## Actualizar para una release nueva

1. Actualiza `pkgver` y `pkgrel` en `PKGBUILD`.
2. Copia el SHA-256 del `.pkg.tar.zst` nuevo desde `SHA256SUMS` de la release a `sha256sums`.
3. Regenera `.SRCINFO`:

```sh
cd packaging/aur/gdrive-desktop-linux-bin
makepkg --printsrcinfo > .SRCINFO
```

> La release **v1.4.34** todavía no está publicada: `sha256sums` queda como
> `PENDING_RELEASE_SHA256` a propósito. Al publicar la release, sustituye ese valor por el
> SHA-256 real del `.pkg.tar.zst` en `SHA256SUMS`, regenera `.SRCINFO` y solo entonces sube el
> paquete al AUR.

## Publicar en el AUR

El AUR es un repositorio Git por paquete y requiere una cuenta con clave SSH registrada:

```sh
git clone ssh://aur@aur.archlinux.org/gdrive-desktop-linux-bin.git
cp PKGBUILD .SRCINFO gdrive-desktop-linux-bin/
cd gdrive-desktop-linux-bin
git add PKGBUILD .SRCINFO
git commit -m "Update to 1.4.34"
git push
```

El paquete se instala con `paru -S gdrive-desktop-linux-bin` o `yay -S gdrive-desktop-linux-bin`.
