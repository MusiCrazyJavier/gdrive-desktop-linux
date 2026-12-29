# Виртуальные папки точки монтирования
folder-my-drive = Мой диск
folder-shared-drives = Общие диски
folder-trash = .Корзина Диска
folder-lost-found = .Lost and Found
folder-canceled-uploads = .Отменённые загрузки
folder-shortcut-targets = .shortcut-targets-by-id

# Точка монтирования
conflict-word = конфликт
computers-folder = Компьютеры
mount-moved = Папка Диска открыта по пути { $path }

# Страница, открываемая в браузере после входа
login-page-title = Google Drive для Linux
login-success = Готово! Можете закрыть это окно и вернуться в приложение.
login-failure = Не удалось войти. Закройте это окно и попробуйте снова в приложении.

# Уведомления
notify-title = Google Drive
notify-account = Аккаунт: { $email }
notify-lost-found-title = Правка сохранена в «Потерянные и найденные»
notify-lost-found-body = Ваша версия { $name } не была загружена, потому что { $reason }. Она сохранена в «Потерянные и найденные».
notify-lost-found-move = Переместить всё в…
notify-lost-found-action = Просмотреть файлы
notify-folder-action = Показать папки
notify-folder-missing-title = Синхронизируемая папка не найдена
notify-folder-missing-body = Папка «{ $name }» не найдена, синхронизация остановлена. Если она была перемещена, выберите новое расположение в настройках.
notify-folder-no-permission-title = Нет прав на чтение папки
notify-folder-no-permission-body = Синхронизация папки «{ $name }» остановлена, так как приложение не может её прочитать.
notify-folder-moved-title = Синхронизируемая папка перемещена
notify-folder-moved-body = Папка «{ $name }» была перемещена, синхронизация остановлена. Выберите новое расположение в настройках.
notify-folder-mass-delete-title = Массовое удаление файлов
notify-folder-mass-delete-body = { $count } элементов из «{ $name }» будут отправлены в корзину. Ничего не удалено: подтвердите в настройках, если это было сделано намеренно.
notify-device-ask-title = Создать резервную копию этого устройства?
notify-device-ask-body = Подключено устройство «{ $name }». Создать резервную копию его файлов в Google Drive?
notify-device-always = Всегда создавать резервную копию
notify-device-ignore = Игнорировать это устройство
notify-device-ask-action = Создать копию
notify-device-done-title = Резервное копирование завершено
notify-device-done-body = Резервная копия «{ $name }» готова. Устройство можно безопасно извлечь.
notify-crash-title = Приложение неожиданно закрылось
notify-crash-body = Отправка отчёта поможет исправить проблему. В него не входят ваши файлы и данные для входа, а текст можно проверить перед отправкой.
notify-crash-action = Отправить отчёт
notify-device-error-title = Не удалось создать резервную копию
notify-device-error-body = Резервное копирование «{ $name }» не завершено: { $error }
notify-device-unreadable = не удалось прочитать устройство
reason-remote-changed = файл был изменён в облаке
reason-remote-deleted = файл был удалён в облаке
reason-no-permission = у вас больше нет прав на его редактирование
notify-offline-title = Нет подключения
notify-offline-body = Google Drive снова начнёт синхронизацию, когда появится подключение. Файлы, доступные офлайн, по-прежнему открываются.
notify-signed-out-title = Войдите в аккаунт снова
notify-signed-out-body = Google больше не принимает доступ для этого аккаунта. Файлы, уже сохранённые на этом компьютере, по-прежнему открываются, а всё сохранённое вами будет загружено после повторного входа.
notify-signed-out-action = Войти
notify-disk-low-title = Диск почти заполнен
notify-disk-low-body = Осталось { $free } МБ. Google Drive освободил из кэша всё, что смог.
notify-quota-title = Хранилище Google заполнено
notify-quota-body = Новые файлы и изменения не будут загружаться, пока вы не освободите место в аккаунте.
notify-upload-failed-title = Ошибка загрузки
notify-upload-failed-body = { $name }: { $error }
notify-shortcut-title = Ярлык создан
notify-shortcut-body = Google Docs нельзя копировать, поэтому вместо этого создан ярлык { $name }.
notify-paused-title = Синхронизация приостановлена
notify-paused-body = { $name } сохранён на этом компьютере и будет загружен после возобновления синхронизации.
notify-mute = Больше не показывать
notify-paused-action = Возобновить
notify-canceled-title = Загрузка отменена
notify-canceled-body = Ваша версия { $name } хранится в «Отменённых загрузках».
notify-canceled-action = Просмотреть файлы
notify-moved-shared-title = Файл перемещён на общий диск
notify-moved-shared-body = { $name } теперь принадлежит общему диску: видеть файл теперь могут все, у кого есть доступ к этому диску.
notify-moved-out-title = Файл перемещён с общего диска
notify-moved-out-body = { $name } покинул общий диск: люди, у которых был доступ только через диск, больше не могут его видеть.
notify-folder-move-title = Не удалось переместить папку
notify-folder-move-body = Google не позволяет переместить папку { $name } между «Моим диском» и общим диском отсюда. Сделайте это в Google Drive в браузере.
notify-move-failed-title = Перемещение не принято
notify-move-failed-body = Google Drive не принял перемещение или переименование «{ $name }». Объект вернулся на прежнее место.
notify-moved-folder-title = Файл перемещён в чужую папку
notify-moved-folder-body = { $name } теперь находится в папке «{ $folder }», принадлежащей другому пользователю: теперь файл могут видеть все, у кого есть доступ к этой папке.
notify-busy-drive-title = Высокая активность на общем диске
notify-busy-drive-body = На общем диске «{ $name }» одновременно произошло много изменений. Синхронизация может занять время.
notify-kind-moved-out-of-shared-drive = Файлы перемещены с общего диска
notify-kind-moved-to-shared-folder = Файлы перемещены в чужие папки
notify-kind-busy-shared-drive = Высокая активность на общем диске
notify-kind-moved-to-shared-drive = Файлы перемещены на общий диск
notify-kind-copied-as-shortcut = Google Docs скопированы как ярлыки
notify-kind-mount-moved = Папка Диска открыта в другом месте
notify-kind-resume-syncing = Файлы, сохранённые во время приостановки синхронизации
notify-kind-offline = Нет подключения к интернету
notify-no-permission-title = Действие отклонено в Drive
notify-no-permission-body = У вас нет прав, чтобы { $action } «{ $name }».
no-permission-create = создать
no-permission-move = переместить
no-permission-rename = переименовать
no-permission-delete = удалить
notify-quota-almost-title = Хранилище почти заполнено
notify-quota-almost-body = Аккаунт использует { $percent }% хранилища. Когда оно заполнится, новые файлы и изменения перестанут загружаться.
notify-uploads-stuck-title = Загрузки зависли
notify-uploads-stuck-body = { $count ->
    [1] Один файл ждёт загрузки больше 3 дней. Подробности — в разделе «Активность».
   *[other] { $count } файлов ждут загрузки больше 3 дней. Подробности — в разделе «Активность».
}
notify-local-disk-full-title = Диск компьютера заполнен
notify-local-disk-full-body = На диске нет места для сохранения файлов Диска. Освободите место, чтобы продолжить сохранение.
notify-account-disabled-title = Аккаунт заблокирован для Drive
notify-account-disabled-body = Администратор этого аккаунта заблокировал доступ к Drive. Синхронизация не работает, пока доступ не вернут; обратитесь к администратору.
notify-items-trashed-title = Элементы перемещены в корзину
notify-items-trashed-body = { $count ->
    [1] Один элемент покинул Drive и был перемещён в корзину компьютера.
   *[other] { $count } элементов покинули Drive и были перемещены в корзину компьютера.
}
notify-kind-quota-almost-full = Хранилище почти заполнено
notify-kind-uploads-stuck = Загрузки зависли на несколько дней
notify-kind-items-trashed = Элементы папки компьютера перемещены в корзину
notify-kind-no-permission = Действия отклонены из-за отсутствия прав
notify-new-version-title = Доступна новая версия
notify-new-version-body = Вышла версия { $version } приложения.
notify-new-version-action = Что нового
notify-update-now = Обновить сейчас
notify-update-later = Позже
notify-update-progress-title = Обновление до версии { $version }
notify-update-downloading = Загрузка и проверка новой версии…
notify-update-password = Введите пароль компьютера для установки.
notify-update-installing = Установка…
notify-update-failed-title = Не удалось обновить
notify-update-failed-network = Не удалось загрузить новую версию. Проверьте подключение к интернету; приложение предложит её снова позже.
notify-update-failed-verify = Загруженная версия не прошла проверку безопасности и не была установлена.
notify-update-failed-install = Установка не завершена. Ничего не изменилось; можно попробовать снова или установить со страницы релиза.
notify-updated-title = Обновлено до версии { $version }
notify-updated-body = Посмотрите, что изменилось в этой версии.
notify-items-recovered-title = Элементы восстановлены
notify-items-recovered-body = { $count ->
    [1] Данные приложения для этого аккаунта были повреждены. Правка, ещё не загруженная, сохранена в «Потерянные и найденные»; верните её, если она вам нужна.
   *[other] Данные приложения для этого аккаунта были повреждены. { $count } правок, ещё не загруженных, сохранены в «Потерянные и найденные»; верните их, если они вам нужны.
}
notify-suspicious-title = Подозрительная активность в ваших файлах
notify-suspicious-body = Много файлов изменилось так, будто их шифрует вирус. Загрузки для этого аккаунта приостановлены; предыдущие версии по-прежнему находятся в Drive.
notify-suspicious-action = Проверить
notify-suspicious-recognize = Я узнаю эту активность
notify-suspicious-allow = Разрешить синхронизацию

# Вход и выход
login-rejected = Аккаунту { $email } запрещено использовать этот компьютер.
shared-drives-pending = На диске, который вы отключили, есть файлы, ещё не загруженные. Дождитесь завершения загрузок (или включите диск обратно) и сохраните снова.
logout-pending = Есть { $count } элементов, которых ещё нет в Drive (ожидающие загрузки или копии в «Потерянные и найденные»). Выберите: завершить загрузки, переместить файлы в папку или отменить их; «Потерянные и найденные» никогда не удаляются.
reset-local-offline = Нет подключения к Google Drive. Локальные данные можно сбросить только когда компьютер в сети.
lost-found-moved-partly = { $count ->
    [1] Один элемент перемещён; остальные по-прежнему в «Потерянные и найденные».
   *[other] { $count } элементов перемещено; остальные по-прежнему в «Потерянные и найденные».
}
not-logged-in = Ни один аккаунт не подключён.
uninstall-signed-in = Отключите аккаунт перед удалением данных на этом компьютере: от выхода зависит, что произойдёт с ожидающими загрузками.
path-not-in-drive = { $path } не находится ни в «Моём диске», ни на общем диске.

# Временный CLI
cli-client-id = Client ID:
cli-client-secret = Секрет клиента:
cli-client-guide = Чтобы создать собственный Client ID, следуйте docs/guia-client-id.md.
cli-open-url = Откройте этот адрес в браузере, чтобы войти:
cli-login-ok = Аккаунт подключён: { $email }
cli-login-failed = Не удалось войти: { $error }
cli-service-gone = Служба закрыла соединение.
cli-uninstall-confirm = Удалить Google Drive с этого компьютера? [y/N]
cli-uninstall-unknown = Не удалось определить, как установлено приложение (ни пакетом, ни install.sh): запустите удаление из установленной программы.
cli-uninstall-cancelled = Удаление отменено: пароль администратора не подтверждён.
cli-uninstall-failed = Не удалось удалить пакет ({ $error }).
cli-uninstall-no-service = Предупреждение: служба не ответила, поэтому папка, запись автозапуска и данные могли остаться. { $error }
cli-uninstall-done = Google Drive удалён.
cli-no-service = Служба Google Drive не запущена ({ $error }).
cli-status-account = Аккаунт: { $account }
cli-status-mount = Папка: { $path }
cli-status-pending = Ожидают загрузки: { $count }
cli-status-paused = Синхронизация приостановлена
cli-status-offline = Нет подключения
cli-status-last-sync = Последняя синхронизация: { $when }
cli-status-errors = Ошибки: { $count }
cli-status-indexing = Первое чтение вашего Диска… (прочитано { $count } элементов)
cli-not-pointer = { $path } не является указателем Google Docs.
cli-menu-link = Ссылка на элемент (скопируйте её отсюда: нет программы для работы с буфером обмена)
cli-menu-failed = Не удалось это сделать
notify-cache-moving-title = Перемещение кэша
notify-cache-moving-body = Загруженные файлы перемещаются в { $path } ({ $percent }%). Диск откроется после завершения.
notify-cache-moved-title = Кэш перемещён
notify-cache-moved-body = Загруженные файлы теперь находятся в { $path }.
notify-link-copied-title = Ссылка скопирована
notify-link-restricted = Открыть эту ссылку могут только пользователи с доступом.
notify-link-anyone = Любой, у кого есть ссылка, может { $role }.
notify-link-domain = Любой пользователь { $domain } со ссылкой может { $role }.
link-role-reader = просматривать
link-role-commenter = комментировать
link-role-writer = редактировать
tray-synced = Всё актуально
tray-syncing = { $count ->
    [1] Синхронизация 1 файла
   *[other] Синхронизация файлов: { $count }
}
tray-offline = { $count ->
    [0] Нет подключения к интернету
   *[other] Нет подключения к интернету (осталось синхронизировать: { $count })
}
tray-paused = { $count ->
    [0] Приостановлено
   *[other] Приостановлено (осталось синхронизировать: { $count })
}
tray-quota-full = Хранилище заполнено
tray-needs-sign-in = Войдите в аккаунт снова
tray-error = { $count ->
    [1] 1 файл не удалось синхронизировать
   *[other] Не удалось синхронизировать файлов: { $count }
}
tray-signed-out = Вы не вошли в аккаунт
tray-starting = Подключение к вашему аккаунту…
tray-indexing = { $count ->
    [0] Первое чтение вашего Диска…
    [one] Первое чтение вашего Диска (прочитан 1 элемент)…
   *[other] Первое чтение вашего Диска (прочитано { $count } элементов)…
}
tray-accounts = Подключено аккаунтов: { $count }
tray-no-service = Служба Google Drive не запущена
tray-open-folder = Открыть папку Google Drive
tray-open-web = Открыть Google Drive в браузере
tray-search = Поиск
tray-pause = Приостановить синхронизацию
tray-resume = Возобновить синхронизацию
tray-offline-files = Файлы офлайн
tray-errors = { $count ->
    [0] Список ошибок
   *[other] Список ошибок ({ $count })
}
tray-preferences = Настройки
tray-about = О программе
tray-feedback = Отправить отзыв
tray-diagnostics = Создать диагностические данные
tray-shared-drives = Управление общими дисками
tray-verbose-on = Включить подробное журналирование
tray-verbose-off = Отключить подробное журналирование
tray-reset = Сбросить настройки
tray-disconnect-all = Отключить все аккаунты
tray-quit = Выход
tray-sign-in = Войти
tray-start-service = Запустить службу
tray-hotkey-search = Открыть поиск по Google Drive
tray-update = Обновить до версии { $version }
tray-update-see = Посмотреть версию { $version }
tray-update-downloading = Загрузка версии { $version }…
tray-update-password = Ожидание пароля для установки…
tray-update-installing = Установка версии { $version }…

# Заголовки окон (gdl-ui)
window-home = Google Drive
window-onboarding = Вход
window-preferences = Настройки
window-search = Поиск
window-errors = Список ошибок
window-offline = Файлы офлайн
window-about = О программе
window-feedback = Отправить отзыв
window-notification-settings = Настройки уведомлений
window-uninstall = Удалить Google Drive
window-share = Поделиться
window-versions = Управление версиями
window-shared-drives = Общие диски
window-shortcut = Добавить ярлык на Диск

## Контекстное меню «Google Drive» в файловых менеджерах.
menu-open-web = Открыть в браузере
menu-copy-link = Копировать ссылку
menu-add-shortcut = Добавить ярлык на Диск
menu-open-docs = Открыть в Google Docs
menu-open-sheets = Открыть в Google Sheets
menu-open-slides = Открыть в Google Slides
menu-share = Поделиться
menu-versions = Управление версиями
menu-offline-mixed = Доступно офлайн (частично)
menu-offline = Доступно офлайн
menu-online-only = Только онлайн
menu-new-document = Новый документ Google Docs
menu-new-spreadsheet = Новая таблица Google Sheets
menu-new-presentation = Новая презентация Google Slides
menu-refresh = Обновить папку
menu-trash = Просмотреть элементы в корзине
menu-new-shared-drive = Новый общий диск
menu-manage-shared-drives = Управление общими дисками
menu-sync-folder = Добавить в синхронизируемые папки
menu-exclude-folder = Добавить папку в исключения
new-document-name = Документ без названия
new-spreadsheet-name = Таблица без названия
new-presentation-name = Презентация без названия
cloud-shared-root = Доступно мне
cloud-new-folder-name = Новая папка

# Ошибки движка и Диска
err-drive-offline = нет подключения к Google Drive
err-drive-not-found = элемент больше не существует в Drive
err-drive-permission = нет прав на это действие в Drive
err-drive-account-disabled = ваша организация заблокировала этот аккаунт для Google Drive
err-drive-quota = хранилище аккаунта заполнено
err-drive-upload-limit = достигнут дневной лимит загрузки Google Drive
err-drive-too-large = файл больше, чем допускает Google Drive
err-drive-download-limit = достигнут лимит скачивания этого файла; попробуйте позже
err-drive-folder-deep = папка превысит ограничение Google Drive по уровню вложенности
err-drive-drive-full = папка или общий диск достигли лимита элементов Google Drive
err-drive-rate-limit = Google попросил замедлиться
err-drive-already-exists = элемент с таким ID уже существует в Drive
err-drive-unauthorized = Google не принял доступ к аккаунту
err-drive-http = Google Drive ответил: { $detail }
err-drive-protocol = Неожиданный ответ от Google Drive: { $detail }
err-drive-refused-link = Ссылка на изображение отклонена: { $detail }
err-drive-local-io = Ошибка чтения локального файла: { $detail }
err-auth-revoked = доступ к аккаунту был отозван; войдите снова
err-auth-network = Сетевая ошибка при обращении к Google: { $detail }
err-auth-server = Сервер входа ответил: { $detail }
err-auth-timeout = вход не был завершён вовремя
err-auth-denied = в доступе к аккаунту отказано
err-auth-org-blocked = ваша организация не разрешает этому аккаунту использовать приложение
err-auth-disabled = аккаунт отключён
err-auth-callback = Не удалось открыть обработчик входа на этом компьютере: { $detail }
err-cache-offline = нет сети, и эта часть ещё не загружена
err-cache-disk-full = недостаточно свободного места на диске для кэша
err-item-missing = элемент не существует
err-cache-file = Ошибка файла кэша: { $detail }
err-engine-local-io = Ошибка локального файла: { $detail }
err-engine-not-indexed = аккаунт ещё не проиндексирован
err-engine-local-edits = у файла есть локальные изменения, ещё не загруженные
err-engine-not-uploaded = файл ещё не загружен в Google Drive
err-engine-drive-pending = на общем диске есть файлы, ещё не загруженные
err-engine-empty-name = имя общего диска пустое
err-engine-cross-drive = API не перемещает папки между «Моим диском» и общими дисками
err-folder-parent-missing = родительской папки ещё нет в Drive
err-folder-symlink = путь проходит через символическую ссылку
err-folder-held = загрузка задержана: подозрительная активность в файлах
err-keyring = Ошибка системного хранилища ключей: { $detail }
err-keyring-creds = Сохранённые учётные данные не читаются: { $detail }
err-thumb-invalid = Недопустимое изображение: { $detail }
err-thumb-write = Не удалось записать PNG: { $detail }
err-store-db = Ошибка базы данных: { $detail }
err-store-value = Недопустимое значение в базе данных: { $detail }
err-locale-download = Не удалось загрузить язык { $locale } из репозитория проекта
