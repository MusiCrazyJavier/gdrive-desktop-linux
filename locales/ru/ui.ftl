# Тексты экранов окна (gdl-ui), форматируемые i18n.js.

service-unavailable = Служба не отвечает. Повторная попытка…
screen-not-ready = Этот экран ещё готовится.
action-close = Закрыть

about-name = gdrive-desktop-linux
about-version = Версия { $version }
about-license = Свободное ПО, распространяемое по лицензии GPL-3.0.
about-unofficial = Неофициальный клиент Google Drive: этот проект не связан с Google и не одобрен ею.
about-third-party = Стороннее ПО ({ $count })
about-license-file = файл лицензии в пакете
about-project = Страница проекта: { $url }
about-update-available = Доступна версия { $version }
about-update-now = Обновить сейчас
about-update-release = Что нового
about-update-downloading = Загрузка версии { $version }…
about-update-password = Введите пароль администратора для установки версии { $version }.
about-update-installing = Установка версии { $version }… Приложение перезапустится само.

action-pause = Приостановить
action-resume = Возобновить

header-signed-out = Вы не вошли в аккаунт
header-starting = Подключение к вашему аккаунту…
header-indexing = Первое чтение вашего Диска… (прочитано { $indexed } элементов)
header-synced = Синхронизация завершена
header-error = Синхронизация не завершена
header-syncing = { $count ->
    [one] Синхронизация 1 элемента
   *[other] Синхронизация элементов: { $count }
}
header-offline = Нет подключения к интернету
header-quota-full = Хранилище заполнено
header-needs-sign-in = Войдите в аккаунт снова
header-paused = Синхронизация приостановлена
header-last-sync-now = Последняя синхронизация — меньше минуты назад
header-last-sync = Последняя синхронизация: { $ago }
header-never-synced = Ещё не синхронизировано
header-remaining = Осталось около { $time }
header-error-detail = { $count ->
    [one] 1 элемент не удалось синхронизировать
   *[other] Не удалось синхронизировать элементов: { $count }
}
header-offline-detail = Изменения будут загружены, когда появится подключение
header-quota-detail = Освободите место в Google Drive, чтобы продолжить синхронизацию

showing = Показано { $from }–{ $to } из { $total }

action-cancel = Отмена
action-retry = Попробовать снова
sign-in = Войти
search-placeholder = Поиск в Google Drive
account-menu = Аккаунт
more-options = Дополнительно

view-start = Главная
view-activity = Активность синхронизации
view-history = История
view-folders = Подключённые папки
view-offline = Файлы офлайн
view-shared = Доступно мне
view-notifications = Уведомления
view-links = Быстрые ссылки
view-cloud = Облачный браузер
cloud-title = Облачный браузер
cloud-new = Создать
cloud-recent = Недавние
cloud-root = Расположение
cloud-refresh = Обновить
cloud-filter = Фильтр по этой папке
cloud-empty = Эта папка пуста.
cloud-no-match = Нет файлов, соответствующих «{ $query }».
cloud-folder = Папка
cloud-shared-by = Поделился(ась) { $owner }
cloud-new-folder = Новая папка
cloud-new-document = Документ Google
cloud-new-spreadsheet = Таблица Google
cloud-new-presentation = Презентация Google
cloud-created = Создано в Google Drive
cloud-open-folder = Открыть папку
cloud-delete = Переместить в корзину
cloud-delete-title = Переместить в корзину Google Drive?
cloud-delete-body = «{ $name }» будет перемещён в корзину Google Drive. Его можно восстановить на сайте Google Drive.
cloud-deleted = Перемещено в корзину Google Drive

sidebar-collapse = Свернуть боковую панель
sidebar-expand = Развернуть боковую панель
activity-filter-all = Все
activity-filter-synced = Синхронизированные
activity-filter-deleted = Удалённые

nav-label = Разделы
pref-nav-errors = Список ошибок
row-folder-unavailable = Папка, в которой находился этот файл, больше недоступна.

home-signed-out = Войдите, чтобы увидеть свои файлы и следить за синхронизацией.
home-starting = Подключение к вашим аккаунтам. Это займёт несколько секунд.
home-indexing = Первое чтение вашего Диска… (прочитано { $indexed } элементов). Это может занять несколько минут.

card-attention = Требует внимания
card-attention-none = Сейчас ничего не требует вашего внимания.
card-attention-errors = { $count ->
    [one] 1 элемент не удалось синхронизировать.
   *[other] Не удалось синхронизировать элементов: { $count }.
}
card-attention-open = Открыть список ошибок
suspicious-title = Подозрительная активность в ваших файлах
suspicious-text = Много файлов изменилось так, будто их шифрует вирус. Загрузки для этого аккаунта приостановлены; предыдущие версии по-прежнему находятся в Drive.
suspicious-review = Проверить
suspicious-recognize = Я узнаю эту активность
suspicious-allow = Разрешить синхронизацию
card-offline = Файлы, доступные офлайн
card-offline-text = { $count ->
    [0] Нет офлайн-элементов
    [one] 1 элемент офлайн ({ $size })
   *[other] Элементов офлайн: { $count } ({ $size })
}
card-offline-open = Показать файлы офлайн
card-folders = Подключённые папки
card-folders-none = Ни одна папка с этого компьютера не синхронизируется.
card-folders-text = { $count ->
    [one] Синхронизируется 1 папка.
   *[other] Синхронизируется папок: { $count }.
}
card-folders-attention = { $count ->
    [one] 1 папка требует внимания.
   *[other] Папок требуют внимания: { $count }.
}
card-folders-open = Показать папки
card-drives = Общие диски
card-drives-none = Вы не являетесь участником ни одного общего диска.
card-drives-text = { $count ->
    [one] 1 общий диск
   *[other] Общих дисков: { $count }
}
card-drives-off = { $off ->
    [one] Общих дисков: { $count } (1 отключён)
   *[other] Общих дисков: { $count } (отключено: { $off })
}
card-drives-open = Показать диски
view-drives = Общие диски
drives-empty = Вы не являетесь участником ни одного общего диска. Создайте его или попросите добавить вас.
drives-off = Отключён
drives-open-folder = Открыть в папке
card-shared = Доступно мне
card-shared-text = { $count ->
    [0] С вами никто не делился файлами
    [one] 1 элемент доступен вам
   *[other] Вам доступно элементов: { $count }
}
card-shared-open = Показать общие элементы
card-sync = Состояние синхронизации
card-sync-open = Показать активность
card-gemini = Gemini
card-gemini-text = Общайтесь о своих файлах на Диске с Gemini в браузере.
card-gemini-open = Открыть Gemini

activity-empty = Активности синхронизации пока нет.
activity-upload-paused = Приостановлено
activity-upload-queued = Ожидает загрузки
activity-uploading = Загрузка
activity-uploading-percent = Загрузка ({ $percent }%)
activity-uploaded = Загружено
activity-upload-canceling = Отмена загрузки
activity-upload-canceled = Загрузка отменена
activity-upload-failed = Ошибка загрузки
activity-downloading = Скачивание
activity-downloaded = Скачано
activity-trashing = Перемещение в корзину
activity-trashed = В корзине
activity-restoring = Восстановление
activity-restored = Восстановлено
history-text = Последние 50 синхронизированных и последние 50 удалённых файлов для этого аккаунта.
history-tab-synced = Синхронизированные
history-tab-deleted = Удалённые
history-empty-synced = Синхронизированных файлов пока нет.
history-empty-deleted = Удалённых файлов пока нет.
history-action-uploaded = Загружено в Drive
history-action-downloaded = Скачано из Drive
history-action-drive-trash = Перемещено в корзину Drive
history-action-computer-trash = Перемещено в корзину компьютера
column-name = Имя
column-size = Размер
column-date = Дата
column-status = Состояние
page-size = Элементов на странице
page-previous = Предыдущая страница
page-next = Следующая страница
row-menu = Действия с элементом
row-open-folder = Открыть в файловом менеджере
row-open-web = Открыть в браузере
row-share = Поделиться
row-copy-link = Копировать ссылку
row-cancel-upload = Отменить загрузку
link-copied = Ссылка скопирована
upload-canceled = Загрузка отменена. Локальная версия находится в «Отменённых загрузках».
upload-finished-first = Загрузка завершилась раньше, чем её удалось отменить.
upload-in-use = Файл всё ещё открыт в другой программе. Закройте его и попробуйте снова.

offline-empty = Нет файлов, доступных офлайн.
offline-manage = Управление файлами офлайн

shared-empty = С вами ничем не поделились.
shared-by = { $owner } · { $date }
shared-add-shortcut = Добавить ярлык на Диск
shortcut-title = Добавить ярлык на Диск
shortcut-text = Выберите папку для ярлыка. Элемент остаётся на месте; ярлык только указывает на него.
shortcut-places = Места
shortcut-no-subfolders = В этой папке нет подпапок.
shortcut-no-places = Нет папки, в которой этот аккаунт может создать ярлык.
shortcut-add = Добавить ярлык
shortcut-missing = Нет элемента, для которого нужно создать ярлык.

notifications-empty = Уведомлений нет.
notification-mute = Больше не показывать
notification-muted = Уведомления этого типа больше не будут показываться. Их можно снова включить в «Настройках уведомлений».
notification-dismiss = Скрыть

link-drive-web = Google Drive в браузере
link-faq = Часто задаваемые вопросы
link-help = Справка
link-privacy = Политика конфиденциальности
link-terms = Условия использования

account-usage = Использовано { $used } из { $total }
account-usage-unlimited = Использовано { $used }
account-disconnect = Отключить аккаунт
account-add = Добавить ещё один аккаунт
account-sign-in-again = Войти снова
account-needs-sign-in = Требуется войти снова
account-disconnect-all = Отключить все аккаунты
disconnect-all-title = Отключить все аккаунты?
disconnect-all-body = Все аккаунты ({ $count }) будут отключены от этого компьютера.
disconnect-all-done = Аккаунты отключены
onboarding-resume-title = Войдите в аккаунт снова
onboarding-resume-text = Сеанс входа для { $account } истёк. Войдите снова в тот же аккаунт: файлы на этом компьютере останутся на месте, а всё, что стояло в очереди, продолжится после входа.
onboarding-step-add = Добавить аккаунт
onboarding-step-resume = Войти снова
onboarding-add-title = Добавить ещё один аккаунт Google
onboarding-add-text = В браузере откроется страница входа в Google. Войдите в другой аккаунт: у него будет своя папка, и оба будут синхронизироваться одновременно. Используется Client ID первого аккаунта.
onboarding-login-failed-already-connected = Этот аккаунт уже подключён.
onboarding-login-failed-other-account = Вы вошли в другой аккаунт. Войдите в аккаунт, которому нужно войти снова.
onboarding-login-failed-too-many-accounts = Достигнут лимит в 4 аккаунта. Отключите один, прежде чем добавлять другой.
onboarding-login-failed-add-account-disabled = Ваш администратор не разрешает добавлять ещё один аккаунт.
onboarding-login-failed-blocked-by-organization = Организация этого аккаунта не разрешает использовать его в этом приложении. Обратитесь к администратору или войдите в другой аккаунт.
onboarding-login-failed-account-disabled = Аккаунт отключён. Проверьте аккаунт в Google или войдите в другой.
onboarding-login-failed-timeout = Вход не был завершён вовремя. Попробуйте снова.
onboarding-login-failed-access-denied = Доступ к аккаунту не был разрешён. Чтобы пользоваться приложением, разрешите доступ в браузере.
onboarding-login-failed-offline = Нет подключения к интернету. Проверьте подключение и попробуйте снова.
onboarding-login-failed-missing-refresh-token = Google не предоставил постоянный доступ к аккаунту. Удалите доступ приложения в настройках аккаунта Google и войдите снова.
onboarding-login-failed-failed = Войти не удалось. Попробуйте снова.
onboarding-slow-title = Вход занимает слишком много времени?
onboarding-slow-text = Если страница Google закрылась или показала ошибку, создайте новую ссылку и попробуйте снова.
onboarding-regenerate-link = Создать ссылку снова
storage-manage = Управление хранилищем
storage-title = Хранилище
storage-quota-title = Использование хранилища
storage-quota-summary = используется { $used } из { $total }
storage-quota-unlimited = используется { $used } · Хранилище без ограничений
storage-quota-bar = Структура использования хранилища
storage-drive = Файлы Диска
storage-trash = Корзина
storage-other = Другие сервисы Google
storage-free = Свободно
storage-loading = Загрузка…
storage-loading-slow = Это занимает больше времени, чем обычно…
storage-load-failed = Не удалось загрузить данные о хранилище.
storage-trash-count = { $count ->
    [one] 1 элемент
   *[other] { $count } элементов
}
storage-trash-empty = Корзина пуста.
storage-trash-hint = Элементы из корзины «Моего диска». Корзиной общих дисков управляют отдельно в Google Диске в Интернете.
storage-empty-trash = Очистить корзину
storage-emptying = Очистка корзины…
storage-trash-restore = Восстановить
storage-trash-delete = Удалить навсегда
storage-trash-restored = Восстановлено на Диске
storage-trash-deleted = Удалено навсегда
storage-trash-emptied = Корзина очищена
storage-delete-title = Удалить навсегда?
storage-delete-body = «{ $name }» ({ $size }) будет удалён навсегда. Это действие нельзя отменить.
storage-empty-title = Очистить корзину?
storage-empty-body = Всё содержимое корзины будет удалено навсегда. Это действие нельзя отменить.
storage-confirm-label = Код подтверждения
storage-confirm-hint = Введите код { $code } для подтверждения.
storage-heavy-title = Самые большие файлы
storage-heavy-text = Самые большие файлы на вашем Диске. Для предпросмотра используется миниатюра Google, файл целиком не скачивается.
storage-heavy-load = Показать самые большие файлы
storage-heavy-empty = Нет файлов для показа.
storage-heavy-open = Открыть в Диске
storage-preview = Предпросмотр
storage-preview-loading = Загрузка предпросмотра…
storage-preview-unavailable = Предпросмотр для этого файла недоступен.

more-errors = { $count ->
    [0] Список ошибок
   *[other] Список ошибок ({ $count })
}
more-notification-settings = Настройки уведомлений
more-shared-drives = Управление общими дисками
more-reset = Сбросить настройки
more-preferences = Настройки
more-about = О программе
more-quit = Выход

reset-title = Сбросить настройки?
reset-body = Всё, что вы изменили в настройках, вернётся к значениям по умолчанию. Настройки, заданные администратором, останутся в силе.
reset-confirm = Сбросить
reset-done = Настройки сброшены
more-feedback = Отправить отзыв
more-diagnostics = Создать диагностические данные
more-verbose-on = Включить подробное журналирование
more-verbose-off = Отключить подробное журналирование
more-reset-local = Сбросить локальные данные
diagnostics-done = Диагностический пакет сохранён. Его папка открыта.
verbose-on-done = Подробное журналирование включено на 24 часа
verbose-off-done = Подробное журналирование отключено
reset-local-title = Сбросить локальные данные?
reset-local-body = Приложение удалит сохранённые на этом компьютере данные об аккаунте { $account } и заново прочитает Drive. Файлы офлайн будут скачаны снова. Ваши файлы в Drive и в папках компьютера не изменятся.
reset-local-done = Локальные данные сброшены. Drive читается заново.

quit-title = Выйти из Google Drive?
quit-body = { $count ->
    [one] 1 элемент всё ещё ждёт синхронизации. Он синхронизируется при следующем открытии приложения.
   *[other] Элементов, всё ещё ожидающих синхронизации: { $count }. Они синхронизируются при следующем открытии приложения.
}

disconnect-title = Отключить аккаунт?
disconnect-body = Аккаунт { $account } будет отключён от этого компьютера.
disconnect-offline-warning = Файлы офлайн и кэш этого аккаунта будут удалены с этого компьютера.
disconnect-pending = { $count ->
    [one] 1 файл ещё не синхронизирован. Что с ним делать?
   *[other] Файлов ещё не синхронизировано: { $count }. Что с ними делать?
}
disconnect-finish = Завершить синхронизацию, затем отключить
disconnect-move = { $count ->
    [one] Переместить несинхронизированный файл в папку
   *[other] Переместить несинхронизированные файлы ({ $count }) в папку
}
disconnect-discard = { $count ->
    [one] Удалить несинхронизированный файл
   *[other] Удалить несинхронизированные файлы ({ $count })
}
disconnect-discard-sure = Я понимаю, что эти файлы будут потеряны
lost-found-pick-folder = Выберите папку для перемещения «Потерянных и найденных»
lost-found-moved = { $count ->
    [one] 1 элемент перемещён.
   *[other] Перемещено элементов: { $count }.
}
disconnect-pick-folder = Выберите папку для несинхронизированных файлов
disconnect-progress = Отключение…
disconnect-finishing = Завершение синхронизации. Аккаунт будет отключён после последней загрузки.
disconnect-done = Аккаунт отключён

# Первый запуск
onboarding-steps = Шаги
onboarding-step-setup = Создание Client ID
onboarding-setup-title = Создайте свой Client ID в Google Cloud
onboarding-setup-text = В этой версии у приложения нет собственного входа через Google: вы создаёте свой бесплатно. Это занимает около 10 минут и требуется только один раз. Выполняйте шаги по порядку; каждая кнопка открывает нужную страницу в браузере. Уже есть Client ID? Нажмите «Продолжить».
onboarding-setup-open = Открыть в Google Cloud
onboarding-setup-copy = Копировать
onboarding-setup-copied = Скопировано
onboarding-setup-project-title = Создайте проект
onboarding-setup-project-text = Войдите в аккаунт Google, который будете использовать в приложении. Назовите проект (например, Drive on Linux) и нажмите «Создать». В следующих шагах проверяйте вверху страницы, что выбран именно этот проект.
onboarding-setup-drive-api-title = Включите Google Drive API
onboarding-setup-drive-api-text = На странице Google Drive API нажмите «Включить». Без этого приложение не сможет видеть ваши файлы.
onboarding-setup-branding-title = Настройте экран согласия
onboarding-setup-branding-text = Нажмите «Начать» и укажите название приложения (например, Drive on Linux) и контактный email. В разделе «Аудитория» выберите «Внешние», введите контактный email, примите политику и нажмите «Создать». Затем на странице «Брендинг»: не загружайте логотип (с логотипом Google требует долгую проверку; если уже загрузили, нажмите «Удалить»). В разделе «Домен приложения» вставьте ссылки на главную страницу, политику конфиденциальности и условия ниже; в разделе «Разрешённые домены» нажмите «Добавить домен» и вставьте домен. Нажмите «Сохранить» внизу страницы. Без этих полей Google не позволит опубликовать приложение (шаг 5).
onboarding-setup-field-homepage = Главная страница
onboarding-setup-field-privacy = Политика конфиденциальности
onboarding-setup-field-terms = Условия обслуживания
onboarding-setup-field-domain = Разрешённый домен
onboarding-setup-scopes-title = Выберите разрешения
onboarding-setup-scopes-text = В разделе «Доступ к данным» нажмите «Добавить или удалить области действия». Внизу панели, в поле «Вручную добавить области действия», вставьте три приведённые ниже (через запятую), нажмите «Добавить в таблицу» и убедитесь, что все три выбраны. Нажмите «Обновить» и, вернувшись на страницу, «Сохранить» внизу; без сохранения ничего не запоминается. В итоге email и openid появятся в «Нечувствительных областях действия», а drive — в «Ограниченных областях действия».
onboarding-setup-audience-title = Опубликуйте приложение
onboarding-setup-audience-text = В разделе «Аудитория» нажмите «Опубликовать приложение», затем «Подтвердить». Если видите «Чтобы опубликовать приложение, завершите настройку на странице брендинга», вернитесь к шагу 3 и заполните поля «Домен приложения». После публикации Google показывает «Ваше приложение необходимо проверить»: это можно проигнорировать, приложение работает без проверки (до 100 аккаунтов). Не оставляйте его «в тестировании»: в этом режиме Google выходит из аккаунта каждые 7 дней, а войти могут только аккаунты, добавленные в «Тестовые пользователи».
onboarding-setup-client-title = Создайте учётные данные
onboarding-setup-client-text = В поле «Тип приложения» выберите «Настольное приложение», задайте имя и нажмите «Создать». Скопируйте Client ID и секрет клиента и вставьте их на следующем шаге. Храните их только в приложении: никому не передавайте.
onboarding-trouble-title = Частые проблемы
onboarding-trouble-publish-blocked = «Чтобы опубликовать приложение, завершите настройку на странице брендинга»
onboarding-trouble-publish-blocked-fix = Отсутствует главная страница, политика конфиденциальности или разрешённый домен, либо загружен логотип. Заполните их и удалите логотип в шаге 3, нажмите «Сохранить» и попробуйте опубликовать снова.
onboarding-trouble-access-denied = «access_denied»
onboarding-trouble-access-denied-fix = Вы нажали «Отмена», или приложение всё ещё «в тестировании», а ваш аккаунт не добавлен в «Тестовые пользователи». Опубликуйте приложение (шаг 5) или добавьте свой аккаунт в «Аудитория → Тестовые пользователи» и попробуйте снова.
onboarding-trouble-redirect-mismatch = «redirect_uri_mismatch»
onboarding-trouble-redirect-mismatch-fix = Учётные данные не относятся к типу «Настольное приложение». Создайте новые (шаг 6).
onboarding-trouble-weekly-logout = Вход перестаёт работать через неделю
onboarding-trouble-weekly-logout-fix = Приложение осталось «в тестировании». Опубликуйте приложение (шаг 5) и войдите снова.
onboarding-trouble-api-disabled = «Google Drive API has not been used in project…»
onboarding-trouble-api-disabled-fix = В проекте не включён Drive API (шаг 2).
onboarding-waiting-unverified = Если видите «Google hasn't verified this app», нажмите «Дополнительно», затем «Перейти к приложению»: предупреждение появляется, потому что приложение ваше и не проверено Google. Ваши данные передаются только между этим компьютером и Google.
onboarding-step-sign-in = Вход
onboarding-step-waiting = Вход через браузер
onboarding-step-intro = Знакомство с приложением
onboarding-step-files = Ваши файлы
onboarding-step-offline = Работа офлайн
onboarding-step-folders = Папки компьютера
onboarding-folders-title = Синхронизировать папки с этого компьютера
onboarding-folders-text = Отмеченные папки попадут в «Компьютеры» в Google Drive, а изменения будут синхронизироваться в обе стороны.
onboarding-folders-none = Ни одна из обычных папок (Рабочий стол, Документы, Изображения, Видео) не найдена.
onboarding-folders-later = Другие папки можно выбрать позже в разделе «Настройки → Мой компьютер».
onboarding-excluded-title = Подпапки, исключённые из синхронизации
onboarding-excluded-text = Если вы не хотите отправлять какую-либо подпапку в Google Drive, выберите её перед продолжением. Она останется нетронутой на этом компьютере и не будет загружена.
onboarding-excluded-empty = Исключённых подпапок нет.
onboarding-excluded-add = Добавить исключённую папку
onboarding-skip = Пропустить
onboarding-back = Назад
onboarding-continue = Продолжить
onboarding-finish = Готово
onboarding-sign-in-title = Войдите в свой аккаунт Google
onboarding-sign-in-text = Вставьте Client ID и секрет клиента, созданные на предыдущем шаге. Их ещё нет? Нажмите «Назад» и следуйте руководству.
onboarding-client-guide = Открыть полное руководство на сайте проекта
onboarding-client-id = Client ID
onboarding-client-secret = Секрет клиента
onboarding-client-note = Оба хранятся в системном хранилище ключей вместе с данными вашего входа.
onboarding-create-account = Создать аккаунт Google
onboarding-missing-client = Заполните Client ID и секрет клиента, чтобы продолжить.
onboarding-login-failed = Не удалось войти: { $error }
onboarding-waiting-title = Завершите вход в браузере
onboarding-waiting-text = В браузере открылась страница входа Google. Войдите и разрешите доступ; это окно перейдёт дальше само. Запрос действителен 5 минут.
onboarding-indexing-title = Первое чтение вашего Диска
onboarding-indexing-text = Вход выполнен. Приложение читает файлы на вашем Диске; если их много, это может занять несколько минут. (Уже прочитано элементов: { $count })
onboarding-waiting-other = Браузер не открылся или хотите использовать другой? Создайте ссылку и вставьте её куда угодно.
onboarding-generate-link = Создать ссылку
onboarding-link-copied = Ссылка скопирована
onboarding-intro-title = Ваш Диск прямо на компьютере
onboarding-intro-stream-title = Файлы под рукой
onboarding-intro-stream-text = Всё отображается в папке, но место занимает только то, что вы открываете.
onboarding-intro-sync-title = Всегда актуально
onboarding-intro-sync-text = Что вы меняете здесь, попадает в Drive, а что меняется в Drive, появляется здесь.
onboarding-intro-offline-title = И офлайн тоже
onboarding-intro-offline-text = Храните нужные всегда под рукой файлы на компьютере.
onboarding-files-title = Ваши файлы в Dolphin
onboarding-files-text = Google Drive — это папка по пути { $path }. Откройте её в Dolphin и пользуйтесь как любой другой.
onboarding-open-folder = Открыть папку
onboarding-offline-title = Файлы, доступные офлайн
onboarding-offline-text = Чтобы использовать файл или папку без интернета, выполните в терминале:
onboarding-offline-command = gdrive-desktop-linux pin <path>
onboarding-offline-list = Элементы офлайн перечислены в разделе «Файлы офлайн» главного окна.

# Настройки
pref-tab-computer = Мой компьютер
pref-tab-drive = Google Drive
pref-tab-settings = Параметры
pref-computer-empty = Ни одна папка с этого компьютера не создаётся в резервную копию в Google Drive.
pref-suggested-folders = Предложения: ваши папки, ещё не синхронизируемые
pref-suggested-add = Добавить
pref-add-folder = Добавить папку
pref-computer-text = Выбранные здесь папки попадут в «Компьютеры» в Google Drive, а изменения будут синхронизироваться в обе стороны.
pref-excluded-folders = Исключённые папки
pref-excluded-folders-text = Выберите подпапки внутри синхронизируемых папок, которые не нужно загружать в Google Drive. Если исключённая папка уже есть в Drive, она будет перемещена в корзину Drive.
pref-add-excluded-folder = Добавить исключённую папку
pref-excluded-empty = Исключённых папок нет.
pref-excluded-remove = Удалить
pref-excluded-added = Папка «{ $name }» добавлена в исключённые
pref-excluded-removed = Папка «{ $name }» удалена из исключённых
pref-ignore-rules = Правила игнорирования
pref-ignore-rules-text = Шаблоны как в .gitignore, по одному на строку, чтобы файлы и папки не синхронизировались без удаления чего-либо с любой стороны. Игнорируемые элементы никогда не загружаются, не скачиваются и не удаляются.
pref-ignore-rules-hint = `*` и `?` совпадают внутри имени; `**` пересекает папки; `/` в конце указывает на папки; `!` снова включает; `#` начинает комментарий.
pref-ignore-preset = Добавить типичные создаваемые папки
pref-devices = USB-устройства и карты памяти
pref-ask-devices = Спрашивать о резервном копировании при подключении устройств
pref-devices-empty = Подключённых устройств нет.
pref-device-always = Резервная копия при каждом подключении
pref-device-ignored = Игнорируется
pref-device-busy = Резервное копирование…
pref-device-backup = Создать копию
pref-device-ignore = Игнорировать это устройство
pref-device-forget = Убрать
device-backup-title = Создать резервную копию «{ $name }»?
device-backup-text = Файлы устройства попадут в «Компьютеры» в Google Drive. С устройства ничего не удаляется.
device-backup-remember = Создавать резервную копию при каждом подключении этого устройства
device-backup-started = Резервное копирование «{ $name }»
folder-open = Открыть папку
folder-relocate = Выбрать новое расположение
folder-stop = Остановить синхронизацию
folder-stop-title = Остановить синхронизацию «{ $name }»?
folder-stop-body = Файлы останутся на этом компьютере и в Google Drive; синхронизироваться перестанут только изменения.
folder-stopped = Папка «{ $name }» больше не синхронизируется.
folder-state-stopped-missing = Остановлено: папка не найдена.
folder-state-stopped-no-permission = Остановлено: нет прав на чтение папки.
folder-state-stopped-moved = Остановлено: папка была перемещена.
folder-state-paused = Приостановлено: синхронизация не идёт до возобновления.
folder-state-confirm-deletes = { $count ->
    [one] Ожидается ваше подтверждение перемещения 1 элемента в корзину.
   *[other] Ожидается ваше подтверждение перемещения в корзину элементов: { $count }.
}
folder-confirm-deletes = Переместить в корзину
folder-confirm-keep = Сохранить в Диске
folder-confirm-pause = Приостановить
folder-config-title = Добавить папку
folder-config-account = Аккаунт
folder-config-summary = { $files ->
    [one] 1 файл, { $size }
   *[other] Файлов: { $files }, { $size }
}
folder-config-sync = Синхронизировать с Google Drive
folder-config-merge = Объединить с одноимённой папкой, уже имеющейся в «Компьютерах»
folder-config-destination = Папка на Диске
folder-config-computers = Компьютеры (резервная копия)
folder-config-pick-destination = Выбрать другую папку на Диске
folder-config-destination-none = Папка не выбрана
folder-config-network = Сетевая папка (NAS): сравнивается каждые 6 часов, без отслеживания изменений в реальном времени.
folder-config-selected = Выбранная папка: { $path }
folder-config-use-destination = Использовать эту папку
folder-config-direction = Направление синхронизации
direction-two-way = В обе стороны
direction-upload-only = Только загрузка (резервная копия)
direction-download-only = Только скачивание
folder-direction-changed = «{ $name }»: направление изменено на { $direction }
folder-delete-policy = При удалении на компьютере
delete-policy-trash = Переместить в корзину Диска
delete-policy-keep = Сохранить в Диске
folder-delete-policy-changed = «{ $name }»: { $policy }
folder-pause = Приостановить синхронизацию
folder-resume = Возобновить синхронизацию
folder-paused = Папка «{ $name }» приостановлена.
folder-resumed = Синхронизация папки «{ $name }» возобновлена.
folder-config-done = Готово
folder-added = Папка «{ $name }» синхронизируется.
folder-refused-missing = Папка не существует.
folder-refused-unreadable = Не удалось прочитать папку.
folder-refused-nested = Эта папка уже находится внутри синхронизируемой папки или папки Google Drive.
folder-refused-contains = Эта папка содержит синхронизируемую папку или папку Google Drive.
folder-refused-network = Сетевые папки нельзя синхронизировать.
folder-refused-folders-disabled = Ваш администратор отключил синхронизацию папок с этого компьютера.
folder-refused-devices-disabled = Ваш администратор отключил резервное копирование устройств.
folder-refused-mirror-disabled = Ваш администратор отключил зеркалирование «Моего диска».
folder-refused-mirror-pending = Файлы в зеркале ещё загружаются. Попробуйте снова, когда они закончатся.
folder-refused-moving = Эта папка всё ещё перемещается. Попробуйте через мгновение.
folder-refused-remote-missing = Папка на Диске не найдена.
folder-refused-remote-not-folder = Выбранный объект на Диске не является папкой.
folder-refused-remote-root = Выберите папку внутри «Моего диска», а не сам «Мой диск».
folder-refused-remote-read-only = Эта папка на Диске доступна только для чтения; выберите «Только скачивание».
folder-refused-remote-paired = Эта папка на Диске уже синхронизируется с другой папкой на этом компьютере.
pref-mirror-name = Мой диск
mirror-config-title = Зеркалировать файлы
mirror-config-text = Копия всего «Моего диска» остаётся в этой папке на вашем компьютере и доступна даже без интернета. Общие диски остаются в папке Google Drive.
mirror-config-folder = Папка «Мой диск»
mirror-config-pick = Выбрать папку
mirror-config-summary = Будет скачано: { $size }; свободно на диске: { $free }.
mirror-no-space = Недостаточно места.
mirror-config-pending = { $count ->
    [one] 1 элемент ещё не загружен и продолжает загружаться.
   *[other] Элементов ещё не загружено: { $count }, и они продолжают загружаться.
}
mirror-config-done = Зеркалировать
mirror-on = «Мой диск» зеркалируется на этом компьютере.
stream-config-title = Потоковая передача файлов
stream-config-text = Файлы вернутся в облако, и папка { $path } перестанет синхронизироваться.
stream-config-remove = Переместить старую папку в корзину
stream-config-done = Поток
stream-on = Файлы «Моего диска» снова в облаке.
pref-drive-mode = Как «Мой диск» хранится на этом компьютере
pref-stream = Потоковая передача файлов
pref-stream-text = Файлы остаются в облаке и скачиваются при открытии. Занимают мало места на диске.
pref-mirror = Зеркалирование файлов
pref-mirror-text = Одна копия всего остаётся на этом компьютере, другая — в облаке.
pref-drive-folder = Папка Google Drive
pref-open-folder = Открыть папку
pref-shared-drives = Управление общими дисками
pref-section-location = Где находятся ваши файлы
pref-mount = Расположение потоковой передачи
pref-sidebar = Показывать в разделе «Места» файлового менеджера
pref-section-cache = Кэш
pref-cache-path = Папка кэша
pref-change = Изменить
pref-reset = Сбросить
pref-pick-folder = Выбрать папку
pref-default = По умолчанию
pref-cache-limit = Лимит кэша (ГБ)
pref-cache-limit-hint = Пусто: приложение решает само. От 1 до { $max } ГБ.
pref-cache-storage = Посмотреть хранилище кэша
pref-section-docs = Документы Google
pref-docs-conversion = Преобразование Документов Google
pref-docs-off = Отключено (открывать Документы Google в браузере)
pref-docs-office = Microsoft Office (.docx, .xlsx, .pptx)
pref-docs-opendocument = OpenDocument (.odt, .ods, .odp)
pref-docs-hint = В синхронизируемых папках Документы, Таблицы и Презентации Google сохраняются как редактируемые файлы; локальные изменения преобразуются обратно в форматы Google. При смене формата неизменённые копии отправляются в локальную корзину, а изменённые становятся отдельными файлами.
pref-section-system = Система
pref-autostart = Запускать приложение при входе в систему
pref-metered = Приостанавливать синхронизацию на лимитированных подключениях
pref-theme = Тема
pref-theme-system = Системная
pref-theme-light = Светлая
pref-language = Язык
pref-language-auto = Автоматически (язык системы)
pref-section-network = Сеть
pref-proxy = Прокси
pref-proxy-auto = Определять автоматически (из системы)
pref-proxy-direct = Прямое подключение
pref-proxy-manual = Вручную
pref-proxy-server = Адрес прокси
pref-bandwidth-rx = Ограничить скачивание (КБ/с)
pref-bandwidth-tx = Ограничить загрузку (КБ/с)
pref-section-lan = Локальная сеть
pref-lan-download = Скачивать файлы с других компьютеров в этой локальной сети
pref-lan-sharing = Делиться кэшированными файлами с другими компьютерами в этой локальной сети
pref-lan-text = Подключаться могут только компьютеры, вошедшие в ту же учётную запись в этой сети; передачи проходят проверку подлинности и шифруются.
lan-peers = { $count ->
    [one] 1 подключённый компьютер
   *[other] { $count } подключённых компьютеров
}
lan-peers-none = Подключённых компьютеров пока нет.
lan-downloaded = Скачано с других компьютеров: { $size }
lan-served = Отдано другим компьютерам: { $size }
lan-refresh = Обновить
lan-regenerate = Создать новый ключ
lan-regenerate-title = Создать новый ключ локальной сети?
lan-regenerate-text = Для подключённых аккаунтов будет создан новый ключ. Другие компьютеры получат его автоматически в течение минуты; до этого они не смогут скачивать файлы друг у друга.
lan-regenerated = Ключ локальной сети пересоздан
pref-section-other = Прочее
pref-hotkey = Сочетание клавиш для поиска
pref-hotkey-hint = Нажмите на поле и введите сочетание клавиш.
pref-error-reports = Автоматически отправлять отчёты об ошибках
pref-error-reports-hint = После сбоя приложение предлагает открыть в браузере уже заполненный отчёт без токенов и адресов электронной почты; отправляете его вы сами.
pref-account = Аккаунт
pref-managed = Управляется вашим администратором
pref-pending = Ожидающие изменения
pref-save = Сохранить
pref-restart-needed = Некоторые изменения вступают в силу только после перезапуска приложения.
pref-restart-now = Перезапустить сейчас
pref-saved = Настройки сохранены
pref-invalid-cache = Введите целое число от 1 до { $max }.
pref-invalid-bandwidth = Введите целое число больше нуля.
pref-invalid-proxy = Введите адрес вида http://server:port (http, https, socks5 или socks5h).

# Настройки уведомлений
notification-settings-title = Настройки уведомлений
notification-settings-text = Выберите, какие уведомления показывает приложение. Серьёзные ошибки и уведомления об аккаунте отображаются всегда.
notification-settings-empty = Нет уведомлений, которые можно отключить.

# Быстрый поиск
search-recent = Недавние
search-none = Нет элементов, соответствующих «{ $query }».
search-failed = Поиск не сработал: { $error }

# Список ошибок
errors-title = Ошибки синхронизации
errors-empty = Ошибок синхронизации нет.
errors-other-account = { $count ->
    [one] В { $email } 1 ошибка
   *[other] В { $email } ошибок: { $count }
}
errors-switch-account = Сменить аккаунт
errors-done = Готово
errors-count = { $count ->
    [one] 1 элемент
   *[other] Элементов: { $count }
}
error-category-held = Файлы задержаны из-за подозрительной активности
error-category-held-text = Они будут загружены, когда вы возобновите синхронизацию или подтвердите эту активность.
error-category-quota = Хранилище заполнено
error-category-quota-text = Освободите место в Google Drive или увеличьте хранилище: после этого загрузки возобновятся.
error-category-upload-limit = Достигнут дневной лимит загрузки
error-category-upload-limit-text = Google Drive принимает до 750 ГБ загрузок в день. Загрузки возобновятся завтра.
error-category-download-limit = Достигнут лимит скачивания
error-category-download-limit-text = Файл скачивали слишком много раз за короткое время. Google Drive снова разрешит это в течение 24 часов; если нужно раньше, попросите у владельца копию.
error-category-folder-too-deep = Слишком глубокий уровень вложенности папки
error-category-folder-too-deep-text = Google Drive допускает до 100 уровней папок. Переместите элемент в папку с меньшей вложенностью.
error-category-shared-drive-full = Папка или общий диск заполнены
error-category-shared-drive-full-text = В папке Google Drive может храниться до 500 000 элементов. Переместите или удалите из неё элементы, либо используйте другую папку.
error-category-no-permission = Нет прав на редактирование
error-category-no-permission-text = Ваша версия сохранена в «Потерянные и найденные».
error-category-local-no-permission = Нет прав на чтение на этом компьютере
error-category-local-no-permission-text = Приложению не удалось прочитать эти файлы; они остались в папке. Разрешите чтение и попробуйте снова.
error-category-too-large = Файл слишком большой
error-category-too-large-text = Файл больше, чем допускает Google Drive.
error-category-cloud-missing = Элемент больше не существует в Google Drive
error-category-cloud-missing-text = Он был удалён или доступ к нему больше не предоставлен вам.
error-category-local-missing = Файл больше не существует на этом компьютере
error-category-local-missing-text = Он был удалён или перемещён до загрузки.
error-category-lost-and-found = Сохранено в «Потерянные и найденные»
error-category-lost-and-found-text = Локальные версии, которые не удалось загрузить, сохранены для вашей проверки.
error-category-unknown = Другие ошибки
error-category-unknown-text = Попробуйте снова; если это повторяется, проверьте техническую ошибку каждого элемента.

# Файлы офлайн
offline-title = Файлы офлайн
offline-usage = Использование диска
offline-usage-offline = Офлайн
offline-usage-cache = Кэш
offline-usage-free = Свободно
offline-state-on = Доступно офлайн
offline-state-mixed = Часть содержимого офлайн
offline-remove = Убрать доступ офлайн
offline-removed = Доступ офлайн убран
offline-folder-empty = В этой папке ничто не доступно офлайн.
offline-clear-cache = Очистить кэш
offline-cache-cleared = Освобождено: { $size }
offline-clear-offline = Очистить файлы офлайн
offline-clear-title = Очистить файлы офлайн?
offline-clear-body = Они перестанут быть доступны без интернета и покинут этот компьютер. Из Google Drive ничего не удаляется.
offline-clear-confirm = Очистить
offline-cleared = Файлы офлайн удалены с этого компьютера
offline-cache-settings = Настройки кэша
offline-refresh = Обновить

uninstall-open = Удалить…
uninstall-title = Удалить Google Drive?
uninstall-body = Программы будут удалены с этого компьютера, и папка Диска больше не появится. Ваши файлы в Google Drive, в облаке, не затрагиваются.
uninstall-purge = Также удалить данные на этом компьютере
uninstall-purge-hint = Подключённый аккаунт, кэш, файлы офлайн, миниатюры и настройки. Копии в «Потерянные и найденные» остаются.
uninstall-confirm = Удалить
uninstall-progress = Удаление… Если приложение установлено из пакета, система запросит пароль администратора.
uninstall-waiting = Завершение ожидающих загрузок перед отключением…
uninstall-done = Google Drive удалён
uninstall-done-body = Программы были удалены с этого компьютера.

share-missing = Откройте это окно из меню Google Drive в файловом менеджере.
share-title = Поделиться «{ $name }»
share-cannot = Вы можете только видеть, у кого есть доступ: для изменения доступа нужны права на редактирование.
share-add = Добавить людей
share-add-placeholder = Добавьте людей по email
share-role = Роль
share-role-of = Роль для { $name }
share-role-reader = Читатель
share-role-commenter = Комментатор
share-role-writer = Редактор
share-role-owner = Владелец
share-role-remove = Убрать доступ
share-notify = Уведомить людей по email
share-message = Сообщение (необязательно)
share-send = Отправить
share-invalid = Проверьте эти адреса email: { $emails }
share-added = { $count ->
    [one] Доступ предоставлен 1 человеку
   *[other] Доступ предоставлен людям ({ $count })
}
share-removed = Доступ убран
share-people = Люди с доступом
share-general = Общий доступ
share-general-role = Роль для всех, у кого есть ссылка
share-general-restricted = Ограничено
share-general-restricted-text = Открыть по ссылке могут только пользователи с доступом.
share-general-domain = { $domain }
share-general-domain-text = Любой пользователь { $domain } со ссылкой может открыть его.
share-general-anyone = Все, у кого есть ссылка
share-general-anyone-text = Любой пользователь интернета со ссылкой может открыть его.
share-copy-link = Копировать ссылку
share-done = Готово

versions-missing = Откройте это окно из меню Google Drive в файловом менеджере.
versions-title = Версии «{ $name }»
versions-text = Старые версии могут быть удалены через 30 дней или после 100 версий, кроме сохранённых навсегда.
versions-none = У этого файла нет более ранних версий.
versions-failed = Не удалось получить версии.
versions-retry = Попробовать снова
versions-current = Текущая
versions-kept = Сохранена навсегда
versions-actions = Действия с версией
versions-download = Скачать
versions-downloaded = Сохранено в { $path }
versions-restore = Восстановить
versions-restore-title = Восстановить эту версию?
versions-restore-body = Файл вернётся к содержимому от { $date }. Текущая версия останется в списке.
versions-restored = Версия восстановлена; она загрузится как новая версия
versions-keep = Сохранить навсегда
versions-unkeep = Не сохранять навсегда
versions-kept-done = Эта версия будет сохранена навсегда
versions-unkept-done = Эта версия может быть со временем удалена

shared-drives-title = Общие диски
shared-drives-text = Выберите, какие общие диски отображаются в папке «Общие диски» на этом компьютере. Отключённые исчезнут из папки и перестанут синхронизироваться.
shared-drives-account = Аккаунт
shared-drives-empty = У этого аккаунта нет общих дисков.
shared-drives-new = Новый общий диск
shared-drives-name = Имя общего диска
shared-drives-create = Создать
shared-drives-created = Общий диск «{ $name }» создан
shared-drives-saved = Изменения сохранены

feedback-title = Отправить отзыв
feedback-intro = Расскажите, что произошло или что можно улучшить. Текст откроется в браузере как задача GitHub проекта, поэтому вы сможете проверить его перед отправкой.
feedback-kind = Тип
feedback-kind-problem = Проблема
feedback-kind-idea = Предложение
feedback-text = Описание
feedback-placeholder = Опишите проблему или предложение
feedback-include-diagnostics = Включить диагностические данные
feedback-public = Задачи GitHub публичны: не пишите пароли и личные данные.
feedback-send = Отправить
feedback-attach = Прикрепите файл { $file } к этой задаче. Он только что сохранён, а его папка открыта; откройте его, чтобы проверить содержимое перед прикреплением.
feedback-cut = Текст оказался слишком длинным и был обрезан. Завершите описание в браузере.
onboarding-step-summary = Итог
onboarding-summary-title = Всё готово к синхронизации
onboarding-summary-text = Проверьте, что вы выбрали. Чтобы изменить папки, нажмите «Назад»; всё остальное находится в настройках.
onboarding-summary-account = Аккаунт
onboarding-summary-mode = Мой диск
onboarding-summary-stream = Потоковая передача (файлы остаются в облаке)
onboarding-summary-mirror = Зеркалирование (копия остаётся на этом компьютере)
onboarding-summary-mount = Папка Google Drive
onboarding-summary-folders = Папки компьютера
onboarding-summary-no-folders = Нет
onboarding-summary-excluded = Исключённые подпапки
onboarding-summary-no-excluded = Нет
onboarding-take-tour = Пройти тур
tour-status-title = Состояние синхронизации
tour-status-text = Смотрите, всё ли синхронизировано и что осталось загрузить, приостанавливайте и возобновляйте.
tour-search-title = Поиск
tour-search-text = Находите файлы Диска по названию или содержимому.
tour-nav-title = Активность и папки
tour-nav-text = Активность, подключённые папки, файлы офлайн, общие элементы и уведомления находятся здесь.
tour-account-title = Ваш аккаунт
tour-account-text = Смотрите объём хранилища, переключайте аккаунты или добавляйте новый.
tour-more-title = Дополнительно
tour-more-text = Настройки, отзывы и всё остальное, что предлагает приложение.
tour-next = Далее
tour-done = Готово
pref-take-tour = Пройти тур по главному окну
