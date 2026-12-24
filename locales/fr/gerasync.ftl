# Textes de GeraSync (`--cfg gerasync`) qui remplacent ceux de `main.ftl` et `ui.ftl` : le nom
# de l'application et la connexion sans ID client. Les textes concernant le service Google restent tels quels.

# ui.ftl
about-name = GeraSync
about-unofficial = GeraSync est un client Google Drive non officiel et n'est ni affilié à Google ni approuvé par Google.
quit-title = Quitter GeraSync ?
onboarding-files-text = GeraSync est un dossier situé dans { $path }. Ouvrez-le dans Dolphin et utilisez-le comme n'importe quel autre dossier.
onboarding-offline-command = gerasync pin <chemin>
onboarding-sign-in-text = Cliquez sur Continuer : votre navigateur ouvre la page de connexion Google.
onboarding-waiting-unverified = Si vous voyez « Google n'a pas vérifié cette application », cliquez sur Paramètres avancés puis sur Accéder à GeraSync : la vérification de Google n'est pas encore terminée. Vos données circulent uniquement entre cet ordinateur et Google.
pref-drive-folder = Dossier GeraSync
onboarding-summary-mount = Dossier GeraSync
folder-refused-nested = Ce dossier se trouve déjà dans un dossier synchronisé ou dans le dossier GeraSync.
folder-refused-contains = Ce dossier contient un dossier synchronisé ou le dossier GeraSync.
mirror-config-text = Une copie de tout Mon Drive reste dans ce dossier sur votre ordinateur, disponible même sans Internet. Les drives partagés restent dans le dossier GeraSync.
uninstall-title = Désinstaller GeraSync ?
uninstall-body = Les programmes sont supprimés de cet ordinateur et le dossier GeraSync n'apparaît plus. Vos fichiers dans Google Drive, dans le cloud, ne sont pas touchés.
uninstall-done = GeraSync désinstallé
share-missing = Ouvrez cette fenêtre depuis le menu GeraSync de votre gestionnaire de fichiers.
versions-missing = Ouvrez cette fenêtre depuis le menu GeraSync de votre gestionnaire de fichiers.

# main.ftl
login-page-title = GeraSync
notify-title = GeraSync
notify-offline-body = GeraSync se synchronisera de nouveau une fois la connexion rétablie. Les fichiers disponibles hors ligne s'ouvrent toujours.
notify-disk-low-body = Il reste { $free } Mo. GeraSync a libéré ce qu'il a pu du cache.
cli-uninstall-confirm = Désinstaller GeraSync de cet ordinateur ? [o/N]
cli-uninstall-done = GeraSync a été désinstallé.
cli-no-service = Le service GeraSync n'est pas en cours d'exécution ({ $error }).
tray-no-service = Le service GeraSync n'est pas en cours d'exécution
tray-open-folder = Ouvrir le dossier GeraSync
tray-hotkey-search = Ouvrir la recherche GeraSync
window-home = GeraSync
window-uninstall = Désinstaller GeraSync
