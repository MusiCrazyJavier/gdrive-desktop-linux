# Тексты GeraSync (`--cfg gerasync`), заменяющие тексты из `main.ftl` и `ui.ftl`: название приложения
# и вход без Client ID. Тексты о сервисе Google остаются без изменений.

# ui.ftl
about-name = GeraSync
about-unofficial = GeraSync — неофициальный клиент Google Drive, не связанный с Google и не одобренный ею.
quit-title = Выйти из GeraSync?
onboarding-files-text = GeraSync — это папка по пути { $path }. Откройте её в Dolphin и пользуйтесь как любой другой.
onboarding-offline-command = gerasync pin <path>
onboarding-sign-in-text = Нажмите «Продолжить»: в браузере откроется страница входа Google.
onboarding-waiting-unverified = Если видите «Google hasn't verified this app», нажмите «Дополнительно», затем «Перейти к GeraSync»: проверка Google ещё не завершена. Ваши данные передаются только между этим компьютером и Google.
pref-drive-folder = Папка GeraSync
onboarding-summary-mount = Папка GeraSync
folder-refused-nested = Эта папка уже находится внутри синхронизируемой папки или папки GeraSync.
folder-refused-contains = Эта папка содержит синхронизируемую папку или папку GeraSync.
mirror-config-text = Копия всего «Моего диска» остаётся в этой папке на вашем компьютере и доступна даже без интернета. Общие диски остаются в папке GeraSync.
uninstall-title = Удалить GeraSync?
uninstall-body = Программы будут удалены с этого компьютера, и папка GeraSync больше не появится. Ваши файлы в Google Drive, в облаке, не затрагиваются.
uninstall-done = GeraSync удалён
share-missing = Откройте это окно из меню GeraSync в файловом менеджере.
versions-missing = Откройте это окно из меню GeraSync в файловом менеджере.

# main.ftl
login-page-title = GeraSync
notify-title = GeraSync
notify-offline-body = GeraSync снова начнёт синхронизацию, когда появится подключение. Файлы, доступные офлайн, по-прежнему открываются.
notify-disk-low-body = Осталось { $free } МБ. GeraSync освободил из кэша всё, что смог.
cli-uninstall-confirm = Удалить GeraSync с этого компьютера? [y/N]
cli-uninstall-done = GeraSync удалён.
cli-no-service = Служба GeraSync не запущена ({ $error }).
tray-no-service = Служба GeraSync не запущена
tray-open-folder = Открыть папку GeraSync
tray-hotkey-search = Открыть поиск по GeraSync
window-home = GeraSync
window-uninstall = Удалить GeraSync
