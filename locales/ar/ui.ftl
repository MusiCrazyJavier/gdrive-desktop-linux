# Texts of the window screens (gdl-ui), formatted by i18n.js.

service-unavailable = الخدمة لا تستجيب. جارٍ المحاولة مرة أخرى…
screen-not-ready = لا تزال هذه الشاشة قيد الإنشاء.
action-close = إغلاق

about-name = gdrive-desktop-linux
about-version = الإصدار { $version }
about-license = برنامج حر، صادر بموجب ترخيص GPL-3.0.
about-unofficial = عميل غير رسمي لـ Google Drive: هذا المشروع غير تابع لـ Google ولا معتمد منها.
about-third-party = برامج الطرف الثالث ({ $count })
about-license-file = ملف الترخيص في الحزمة
about-project = صفحة المشروع: { $url }
about-update-available = الإصدار { $version } متاح
about-update-now = تحديث الآن
about-update-release = اطّلع على الجديد
about-update-downloading = جارٍ تنزيل الإصدار { $version }…
about-update-password = أدخل كلمة مرور المسؤول لتثبيت الإصدار { $version }.
about-update-installing = جارٍ تثبيت الإصدار { $version }… سيُعاد تشغيل التطبيق تلقائيًا.

action-pause = إيقاف مؤقت
action-resume = استئناف

header-signed-out = لم تسجّل الدخول
header-starting = جارٍ الاتصال بحسابك…
header-indexing = جارٍ قراءة Drive لأول مرة… (تمت قراءة { $indexed } عنصرًا)
header-synced = اكتملت المزامنة
header-error = المزامنة غير مكتملة
header-syncing = { $count ->
    [one] جارٍ مزامنة عنصر واحد
   *[other] جارٍ مزامنة { $count } عنصرًا
}
header-offline = لا يوجد اتصال بالإنترنت
header-quota-full = مساحة التخزين ممتلئة
header-needs-sign-in = سجّل الدخول إلى الحساب مرة أخرى
header-paused = المزامنة متوقفة مؤقتًا
header-last-sync-now = آخر مزامنة قبل أقل من دقيقة
header-last-sync = آخر مزامنة { $ago }
header-never-synced = لم تتم المزامنة بعد
header-remaining = متبقٍ نحو { $time }
header-error-detail = { $count ->
    [one] تعذّرت مزامنة عنصر واحد
   *[other] تعذّرت مزامنة { $count } عنصرًا
}
header-offline-detail = ستُرفع التغييرات عند عودة الاتصال
header-quota-detail = حرّر مساحة في تخزين Drive لمواصلة المزامنة

showing = عرض { $from }–{ $to } من { $total }

action-cancel = إلغاء
action-retry = المحاولة مرة أخرى
sign-in = تسجيل الدخول
search-placeholder = البحث في Google Drive
account-menu = الحساب
more-options = المزيد من الخيارات

view-start = الرئيسية
view-activity = نشاط المزامنة
view-history = السجل
view-folders = المجلدات المتصلة
view-offline = الملفات المتاحة دون اتصال
view-shared = مشاركة معي
view-notifications = الإشعارات
view-links = روابط سريعة
view-cloud = مستعرض السحابة
cloud-title = مستعرض السحابة
cloud-new = جديد
cloud-recent = الأخيرة
cloud-root = الموقع
cloud-refresh = تحديث
cloud-filter = تصفية هذا المجلد
cloud-empty = هذا المجلد فارغ.
cloud-no-match = لا توجد ملفات تطابق "{ $query }".
cloud-folder = مجلد
cloud-shared-by = شاركه { $owner }
cloud-new-folder = مجلد جديد
cloud-new-document = مستند Google
cloud-new-spreadsheet = جدول بيانات Google
cloud-new-presentation = عرض تقديمي Google
cloud-created = تم الإنشاء في Google Drive
cloud-open-folder = فتح المجلد
cloud-delete = نقل إلى سلة المحذوفات
cloud-delete-title = النقل إلى سلة محذوفات Google Drive؟
cloud-delete-body = سيُنقل "{ $name }" إلى سلة محذوفات Google Drive. يمكنك استعادته من Google Drive على الويب.
cloud-deleted = نُقل إلى سلة محذوفات Google Drive

sidebar-collapse = طيّ الشريط الجانبي
sidebar-expand = توسيع الشريط الجانبي
activity-filter-all = الكل
activity-filter-synced = تمت مزامنتها
activity-filter-deleted = محذوفة

nav-label = الأقسام
pref-nav-errors = قائمة الأخطاء
row-folder-unavailable = المجلد الذي كان يحتوي على هذا الملف لم يعد متاحًا.

home-signed-out = سجّل الدخول لرؤية ملفاتك ومتابعة المزامنة.
home-starting = جارٍ الاتصال بحساباتك. لا يستغرق ذلك سوى بضع ثوانٍ.
home-indexing = جارٍ قراءة Drive لأول مرة… (تمت قراءة { $indexed } عنصرًا). قد يستغرق ذلك بضع دقائق.

card-attention = يحتاج إلى انتباه
card-attention-none = لا شيء يحتاج إلى انتباهك الآن.
card-attention-errors = { $count ->
    [one] تعذّرت مزامنة عنصر واحد.
   *[other] تعذّرت مزامنة { $count } عنصرًا.
}
card-attention-open = عرض قائمة الأخطاء
suspicious-title = نشاط مشبوه في ملفاتك
suspicious-text = تغيّرت ملفات كثيرة بطريقة تشبه تشفير فيروس لها. تم إيقاف الرفع لهذا الحساب مؤقتًا؛ الإصدارات السابقة لا تزال في Drive.
suspicious-review = مراجعة
suspicious-recognize = أتعرف على هذا النشاط
suspicious-allow = السماح بالمزامنة
card-offline = الملفات المتاحة دون اتصال
card-offline-text = { $count ->
    [0] لا توجد عناصر متاحة دون اتصال
    [one] عنصر واحد متاح دون اتصال ({ $size })
   *[other] { $count } عنصرًا متاحًا دون اتصال ({ $size })
}
card-offline-open = عرض الملفات المتاحة دون اتصال
card-folders = المجلدات المتصلة
card-folders-none = لا تتم مزامنة أي مجلد من هذا الكمبيوتر.
card-folders-text = { $count ->
    [one] تتم مزامنة مجلد واحد.
   *[other] تتم مزامنة { $count } مجلدات.
}
card-folders-attention = { $count ->
    [one] مجلد واحد يحتاج إلى انتباه.
   *[other] { $count } مجلدات تحتاج إلى انتباه.
}
card-folders-open = عرض المجلدات
card-drives = المجلدات المشتركة
card-drives-none = لست عضوًا في أي مجلد مشترك.
card-drives-text = { $count ->
    [one] مجلد مشترك واحد
   *[other] { $count } مجلدات مشتركة
}
card-drives-off = { $off ->
    [one] { $count } مجلدات مشتركة (1 متوقف)
   *[other] { $count } مجلدات مشتركة ({ $off } متوقف)
}
card-drives-open = عرض المجلدات المشتركة
view-drives = المجلدات المشتركة
drives-empty = لست عضوًا في أي مجلد مشترك. أنشئ واحدًا أو اطلب إضافتك إليه.
drives-off = متوقف
drives-open-folder = فتح في المجلد
card-shared = مشاركة معي
card-shared-text = { $count ->
    [0] لم يشارك معك أحد أي ملفات
    [one] عنصر واحد تمت مشاركته معك
   *[other] { $count } عنصرًا تمت مشاركتها معك
}
card-shared-open = عرض العناصر المشتركة
card-sync = حالة المزامنة
card-sync-open = عرض النشاط
card-gemini = Gemini
card-gemini-text = تحدث عن ملفات Drive مع Gemini على الويب.
card-gemini-open = فتح Gemini

activity-empty = لا يوجد نشاط مزامنة بعد.
activity-upload-paused = متوقف مؤقتًا
activity-upload-queued = في انتظار الرفع
activity-uploading = جارٍ الرفع
activity-uploading-percent = جارٍ الرفع ({ $percent }%)
activity-uploaded = تم الرفع
activity-upload-canceling = جارٍ إلغاء الرفع
activity-upload-canceled = تم إلغاء الرفع
activity-upload-failed = فشل الرفع
activity-downloading = جارٍ التنزيل
activity-downloaded = تم التنزيل
activity-trashing = جارٍ النقل إلى سلة المحذوفات
activity-trashed = في سلة المحذوفات
activity-restoring = جارٍ الاستعادة
activity-restored = تمت الاستعادة
history-text = آخر 50 ملفًا تمت مزامنتها وآخر 50 ملفًا محذوفًا لهذا الحساب.
history-tab-synced = تمت مزامنتها
history-tab-deleted = محذوفة
history-empty-synced = لا توجد ملفات تمت مزامنتها بعد.
history-empty-deleted = لا توجد ملفات محذوفة بعد.
history-action-uploaded = تم الرفع إلى Drive
history-action-downloaded = تم التنزيل من Drive
history-action-drive-trash = نُقل إلى سلة محذوفات Drive
history-action-computer-trash = نُقل إلى سلة محذوفات الكمبيوتر
column-name = الاسم
column-size = الحجم
column-date = التاريخ
column-status = الحالة
page-size = العناصر في الصفحة
page-previous = الصفحة السابقة
page-next = الصفحة التالية
row-menu = إجراءات العنصر
row-open-folder = فتح في مدير الملفات
row-open-web = فتح على الويب
row-share = مشاركة
row-copy-link = نسخ الرابط
row-cancel-upload = إلغاء الرفع
link-copied = تم نسخ الرابط
upload-canceled = تم إلغاء الرفع. النسخة المحلية موجودة في "عمليات الرفع الملغاة".
upload-finished-first = اكتمل الرفع قبل إلغائه.
upload-in-use = لا يزال الملف مفتوحًا في برنامج آخر. أغلقه وحاول مرة أخرى.

offline-empty = لا توجد ملفات متاحة دون اتصال.
offline-manage = إدارة الملفات المتاحة دون اتصال

shared-empty = لم تتم مشاركة أي شيء معك.
shared-by = { $owner } · { $date }
shared-add-shortcut = إضافة اختصار إلى Drive
shortcut-title = إضافة اختصار إلى Drive
shortcut-text = اختر المجلد الذي سيُوضع فيه الاختصار. يبقى العنصر في مكانه؛ يشير الاختصار إليه فقط.
shortcut-places = الأماكن
shortcut-no-subfolders = لا يحتوي هذا المجلد على مجلدات فرعية.
shortcut-no-places = لا يوجد مجلد يمكن لهذا الحساب إنشاء الاختصار فيه.
shortcut-add = إضافة اختصار
shortcut-missing = لا يوجد عنصر لإنشاء اختصار له.

notifications-empty = لا توجد إشعارات.
notification-mute = عدم الإظهار مرة أخرى
notification-muted = لن يظهر هذا النوع من الإشعارات مرة أخرى. يمكنك إعادة تشغيله في "تفضيلات الإشعارات".
notification-dismiss = تجاهل

link-drive-web = Google Drive على الويب
link-faq = الأسئلة الشائعة
link-help = المساعدة
link-privacy = سياسة الخصوصية
link-terms = شروط الاستخدام

account-usage = تستخدم { $used } من { $total }
account-usage-unlimited = تستخدم { $used }
account-disconnect = فصل الحساب
account-add = إضافة حساب آخر
account-sign-in-again = تسجيل الدخول مرة أخرى
account-needs-sign-in = يحتاج إلى تسجيل الدخول مرة أخرى
account-disconnect-all = فصل جميع الحسابات
disconnect-all-title = فصل جميع الحسابات؟
disconnect-all-body = ستُفصل جميع الحسابات ({ $count }) من هذا الكمبيوتر.
disconnect-all-done = تم فصل الحسابات
onboarding-resume-title = سجّل الدخول إلى الحساب مرة أخرى
onboarding-resume-text = انتهت صلاحية تسجيل الدخول للحساب { $account }. سجّل الدخول مرة أخرى بالحساب نفسه: تبقى الملفات على هذا الكمبيوتر في مكانها، ويستأنف كل ما كان في قائمة الانتظار فور عودتك.
onboarding-step-add = إضافة حساب
onboarding-step-resume = تسجيل الدخول مرة أخرى
onboarding-add-title = إضافة حساب Google آخر
onboarding-add-text = سيفتح متصفحك على صفحة تسجيل الدخول إلى Google. سجّل الدخول بالحساب الآخر: سيحصل على مجلده الخاص، وستتم مزامنة الحسابين في الوقت نفسه. ستتم إعادة استخدام Client ID الخاص بالحساب الأول.
onboarding-login-failed-already-connected = هذا الحساب متصل بالفعل.
onboarding-login-failed-other-account = سجّلت الدخول بحساب مختلف. سجّل الدخول بالحساب الذي يحتاج إلى تسجيل الدخول مرة أخرى.
onboarding-login-failed-too-many-accounts = تم بلوغ الحد الأقصى وهو 4 حسابات. افصل حسابًا واحدًا قبل إضافة آخر.
onboarding-login-failed-add-account-disabled = لا يسمح لك المسؤول بإضافة حساب آخر.
onboarding-login-failed-blocked-by-organization = لا تسمح مؤسسة الحساب باستخدامه مع هذا التطبيق. تواصل مع المسؤول أو سجّل الدخول بحساب آخر.
onboarding-login-failed-account-disabled = الحساب معطّل. تحقق من الحساب لدى Google أو سجّل الدخول بحساب آخر.
onboarding-login-failed-timeout = لم يكتمل تسجيل الدخول في الوقت المحدد. حاول مرة أخرى.
onboarding-login-failed-access-denied = لم يُسمح بالوصول إلى الحساب. لاستخدام التطبيق، اسمح بالوصول في المتصفح.
onboarding-login-failed-offline = لا يوجد اتصال بالإنترنت. تحقق من الاتصال وحاول مرة أخرى.
onboarding-login-failed-missing-refresh-token = لم تمنح Google وصولًا مستمرًا إلى الحساب. أزل صلاحية وصول التطبيق من إعدادات حساب Google ثم سجّل الدخول مرة أخرى.
onboarding-login-failed-failed = لم ينجح تسجيل الدخول. حاول مرة أخرى.
onboarding-slow-title = هل يستغرق تسجيل الدخول وقتًا أطول من اللازم؟
onboarding-slow-text = إذا أُغلقت صفحة Google أو ظهر خطأ، فأنشئ رابطًا جديدًا وحاول مرة أخرى.
onboarding-regenerate-link = إنشاء الرابط مرة أخرى
storage-manage = إدارة مساحة التخزين
storage-title = مساحة التخزين
storage-quota-title = استخدام مساحة التخزين
storage-quota-summary = تم استخدام { $used } من { $total }
storage-quota-unlimited = تم استخدام { $used } · مساحة تخزين غير محدودة
storage-quota-bar = تفصيل استخدام مساحة التخزين
storage-drive = ملفات Drive
storage-trash = سلة المحذوفات
storage-other = خدمات Google الأخرى
storage-free = مساحة متاحة
storage-loading = جارٍ التحميل…
storage-loading-slow = هذا يستغرق وقتًا أطول من المعتاد…
storage-load-failed = تعذّر تحميل بيانات مساحة التخزين.
storage-trash-count = { $count ->
    [one] عنصر واحد
   *[other] { $count } عنصرًا
}
storage-trash-empty = سلة المحذوفات فارغة.
storage-trash-hint = العناصر الموجودة في سلة محذوفات "My Drive". تتم إدارة سلة محذوفات Drives المشتركة بشكل منفصل في Google Drive على الويب.
storage-empty-trash = إفراغ سلة المحذوفات
storage-emptying = جارٍ إفراغ سلة المحذوفات…
storage-trash-restore = استعادة
storage-trash-delete = حذف نهائي
storage-trash-restored = تمت الاستعادة إلى Drive
storage-trash-deleted = تم الحذف نهائيًا
storage-trash-emptied = تم إفراغ سلة المحذوفات
storage-delete-title = حذف نهائي؟
storage-delete-body = سيتم حذف "{ $name }" ({ $size }) نهائيًا. لا يمكن التراجع عن هذا الإجراء.
storage-empty-title = إفراغ سلة المحذوفات؟
storage-empty-body = سيتم حذف كل ما في سلة المحذوفات نهائيًا. لا يمكن التراجع عن هذا الإجراء.
storage-confirm-label = رمز التأكيد
storage-confirm-hint = اكتب الرمز { $code } للتأكيد.
storage-heavy-title = الملفات الأكبر
storage-heavy-text = الملفات الأكبر في Drive. تستخدم المعاينة الصورة المصغرة من Google ولا تنزّل الملف كاملًا.
storage-heavy-load = عرض الملفات الأكبر
storage-heavy-empty = لا توجد ملفات لعرضها.
storage-heavy-open = الفتح في Drive
storage-preview = معاينة
storage-preview-loading = جارٍ تحميل المعاينة…
storage-preview-unavailable = لا تتوفر معاينة لهذا الملف.

more-errors = { $count ->
    [0] قائمة الأخطاء
   *[other] قائمة الأخطاء ({ $count })
}
more-notification-settings = تفضيلات الإشعارات
more-shared-drives = إدارة المجلدات المشتركة
more-reset = إعادة تعيين التفضيلات
more-preferences = التفضيلات
more-about = حول
more-quit = إنهاء

reset-title = إعادة تعيين التفضيلات؟
reset-body = تعود كل التغييرات التي أجريتها في التفضيلات إلى الوضع الافتراضي. تظل الإعدادات التي حددها المسؤول سارية.
reset-confirm = إعادة تعيين
reset-done = تمت إعادة تعيين التفضيلات
more-feedback = إرسال ملاحظات
more-diagnostics = إنشاء معلومات التشخيص
more-verbose-on = تشغيل التسجيل المفصّل
more-verbose-off = إيقاف التسجيل المفصّل
more-reset-local = إعادة تعيين البيانات المحلية
diagnostics-done = تم حفظ حزمة التشخيص. تم فتح مجلدها.
verbose-on-done = تم تشغيل التسجيل المفصّل لمدة 24 ساعة
verbose-off-done = تم إيقاف التسجيل المفصّل
reset-local-title = إعادة تعيين البيانات المحلية؟
reset-local-body = يحذف التطبيق ما خزّنه على هذا الكمبيوتر حول الحساب { $account } ويقرأ Drive مرة أخرى. ستُعاد تنزيل الملفات المتاحة دون اتصال. لا تتغير ملفاتك في Drive ولا في مجلدات كمبيوترك.
reset-local-done = تمت إعادة تعيين البيانات المحلية. جارٍ قراءة Drive مرة أخرى.

quit-title = إنهاء Google Drive؟
quit-body = { $count ->
    [one] لا يزال عنصر واحد في انتظار المزامنة. ستتم مزامنته في المرة التالية التي يُفتح فيها التطبيق.
   *[other] لا يزال { $count } عنصرًا في انتظار المزامنة. ستتم مزامنتها في المرة التالية التي يُفتح فيها التطبيق.
}

disconnect-title = فصل الحساب؟
disconnect-body = سيُفصل الحساب { $account } من هذا الكمبيوتر.
disconnect-offline-warning = ستُزال الملفات المتاحة دون اتصال وذاكرة التخزين المؤقت لهذا الحساب من هذا الكمبيوتر.
disconnect-pending = { $count ->
    [one] لم تتم مزامنة ملف واحد بعد. ماذا يجب أن يحدث له؟
   *[other] لم تتم مزامنة { $count } ملفات بعد. ماذا يجب أن يحدث لها؟
}
disconnect-finish = إنهاء المزامنة ثم الفصل
disconnect-move = { $count ->
    [one] نقل الملف غير المتزامن إلى مجلد
   *[other] نقل الملفات غير المتزامنة وعددها { $count } إلى مجلد
}
disconnect-discard = { $count ->
    [one] حذف الملف غير المتزامن
   *[other] حذف الملفات غير المتزامنة وعددها { $count }
}
disconnect-discard-sure = أتفهّم أن هذه الملفات ستُفقد
lost-found-pick-folder = اختر المجلد لنقل المفقودات والمعثور عليها إليه
lost-found-moved = { $count ->
    [one] تم نقل عنصر واحد.
   *[other] تم نقل { $count } عنصرًا.
}
disconnect-pick-folder = اختر المجلد للملفات غير المتزامنة
disconnect-progress = جارٍ الفصل…
disconnect-finishing = جارٍ إنهاء المزامنة. سيُفصل الحساب بعد آخر عملية رفع.
disconnect-done = تم فصل الحساب

# First run
onboarding-steps = الخطوات
onboarding-step-setup = إنشاء Client ID
onboarding-setup-title = أنشئ Client ID الخاص بك في Google Cloud
onboarding-setup-text = في هذا الإصدار لا يملك التطبيق تسجيل دخول خاصًا به إلى Google: أنت تنشئ تسجيل الدخول الخاص بك مجانًا. يستغرق الأمر نحو 10 دقائق ولا يلزم إجراؤه إلا مرة واحدة. اتبع الأجزاء بالترتيب؛ يفتح كل زر الصفحة المناسبة في متصفحك. هل لديك Client ID بالفعل؟ انقر على متابعة.
onboarding-setup-open = فتح في Google Cloud
onboarding-setup-copy = نسخ
onboarding-setup-copied = تم النسخ
onboarding-setup-project-title = إنشاء مشروع
onboarding-setup-project-text = سجّل الدخول بحساب Google الذي ستستخدمه في التطبيق. سمِّ المشروع (مثلًا Drive on Linux) وانقر على إنشاء. في الأجزاء التالية، تحقق من أعلى الصفحة من أن هذا المشروع محدد.
onboarding-setup-drive-api-title = تفعيل Google Drive API
onboarding-setup-drive-api-text = في صفحة Google Drive API، انقر على تفعيل. من دون ذلك لا يستطيع التطبيق رؤية ملفاتك.
onboarding-setup-branding-title = إعداد شاشة الموافقة
onboarding-setup-branding-text = انقر على «البدء» (Get started) واملأ اسم التطبيق (مثلًا Drive on Linux) وبريد الدعم. ضمن «الجمهور» (Audience)، اختر «خارجي» (External)؛ أدخل بريد جهة الاتصال، واقبل السياسة وانقر على «إنشاء» (Create). ثم في صفحة «العلامة التجارية» (Branding): لا ترفع شعارًا (مع وجود شعار، تطلب Google تحققًا طويلًا؛ إذا كنت قد رفعت شعارًا بالفعل، فانقر على «إزالة» (Remove)). ضمن «نطاق التطبيق» (App domain)، الصق الصفحة الرئيسية وسياسة الخصوصية والشروط أدناه؛ وضمن «النطاقات المصرح بها» (Authorized domains)، انقر على «إضافة نطاق» (Add domain) والصق النطاق. انقر على «حفظ» (Save) أسفل الصفحة. من دون هذه الحقول، لن تسمح لك Google بنشر التطبيق (الجزء 5).
onboarding-setup-field-homepage = الصفحة الرئيسية
onboarding-setup-field-privacy = سياسة الخصوصية
onboarding-setup-field-terms = شروط الخدمة
onboarding-setup-field-domain = النطاق المصرح به
onboarding-setup-scopes-title = اختيار الأذونات
onboarding-setup-scopes-text = في «الوصول إلى البيانات» (Data access)، انقر على «إضافة النطاقات أو إزالتها» (Add or remove scopes). في أسفل اللوحة، في مربع «إضافة النطاقات يدويًا» (Manually add scopes)، الصق النطاقات الثلاثة أدناه (مفصولة بفواصل)، وانقر على «الإضافة إلى الجدول» (Add to table)، وتحقق من تحديد الثلاثة جميعًا. انقر على «تحديث» (Update)، ثم في الصفحة انقر على «حفظ» (Save) في الأسفل؛ من دون حفظ لا يُخزَّن شيء. في النهاية، يظهر email و openid ضمن «النطاقات غير الحساسة» (Non-sensitive scopes) ويظهر drive ضمن «نطاقاتك المقيّدة» (Your restricted scopes).
onboarding-setup-audience-title = نشر التطبيق
onboarding-setup-audience-text = في «الجمهور» (Audience)، انقر على «نشر التطبيق» (Publish app) ثم «تأكيد» (Confirm). إذا ظهرت لك الرسالة "لنشر التطبيق، أكمل الإعداد في صفحة العلامة التجارية"، فعد إلى الجزء 3 واملأ حقول «نطاق التطبيق» (App domain). بعد النشر، تعرض Google رسالة "يحتاج تطبيقك إلى التحقق": يمكنك تجاهلها، فالتطبيق يعمل من دون تحقق (حتى 100 حساب). لا تتركه "قيد الاختبار": في هذا الوضع تسجّل Google خروجك كل 7 أيام، ولا يمكن تسجيل الدخول إلا للحسابات المضافة ضمن «مستخدمي الاختبار» (Test users).
onboarding-setup-client-title = إنشاء بيانات الاعتماد
onboarding-setup-client-text = ضمن «نوع التطبيق» (Application type)، اختر «تطبيق سطح المكتب» (Desktop app)، وأعطه اسمًا وانقر على «إنشاء» (Create). انسخ Client ID وسر العميل والصقهما في الخطوة التالية. احتفظ بهما في التطبيق فقط: لا ترسلهما إلى أي شخص.
onboarding-trouble-title = المشكلات الشائعة
onboarding-trouble-publish-blocked = "لنشر التطبيق، أكمل الإعداد في صفحة العلامة التجارية"
onboarding-trouble-publish-blocked-fix = الصفحة الرئيسية أو سياسة الخصوصية أو النطاق المصرح به مفقود، أو تم رفع شعار. املأها وأزل الشعار في الجزء 3، وانقر على حفظ وحاول النشر مرة أخرى.
onboarding-trouble-access-denied = "access_denied"
onboarding-trouble-access-denied-fix = لقد نقرت على إلغاء، أو أن التطبيق لا يزال "قيد الاختبار" وحسابك ليس ضمن مستخدمي الاختبار. انشر التطبيق (الجزء 5) أو أضف حسابك في Audience → Test users وحاول مرة أخرى.
onboarding-trouble-redirect-mismatch = "redirect_uri_mismatch"
onboarding-trouble-redirect-mismatch-fix = بيانات الاعتماد ليست لتطبيق سطح مكتب (Desktop app). أنشئ بيانات اعتماد جديدة (الجزء 6).
onboarding-trouble-weekly-logout = يتوقف تسجيل الدخول عن العمل بعد أسبوع
onboarding-trouble-weekly-logout-fix = بقي التطبيق "قيد الاختبار". انشر التطبيق (الجزء 5) وسجّل الدخول مرة أخرى.
onboarding-trouble-api-disabled = "لم يتم استخدام Google Drive API في المشروع…"
onboarding-trouble-api-disabled-fix = لم يتم تفعيل Drive API في المشروع (الجزء 2).
onboarding-waiting-unverified = إذا رأيت "لم تتحقق Google من هذا التطبيق"، فانقر على متقدم ثم الانتقال إلى التطبيق: يظهر التحذير لأن التطبيق لك ولم تراجعه Google. لا تنتقل بياناتك إلا بين هذا الكمبيوتر وGoogle.
onboarding-step-sign-in = تسجيل الدخول
onboarding-step-waiting = تسجيل الدخول عبر المتصفح
onboarding-step-intro = تعرّف على التطبيق
onboarding-step-files = ملفاتك
onboarding-step-offline = العمل دون اتصال
onboarding-step-folders = مجلدات الكمبيوتر
onboarding-folders-title = مزامنة مجلدات من هذا الكمبيوتر
onboarding-folders-text = تنتقل المجلدات التي تحددها إلى "أجهزة الكمبيوتر" في Google Drive، وتتم مزامنة التغييرات في الاتجاهين.
onboarding-folders-none = لم يُعثر على أي من المجلدات المعتادة (سطح المكتب، المستندات، الصور، الفيديوهات).
onboarding-folders-later = يمكنك اختيار مجلدات أخرى لاحقًا في التفضيلات > جهاز الكمبيوتر.
onboarding-excluded-title = مجلدات فرعية مستبعدة من المزامنة
onboarding-excluded-text = إذا كنت لا تريد انتقال مجلد فرعي إلى Google Drive، فاختره قبل المتابعة. يبقى سليمًا على هذا الكمبيوتر ولا يُرفع.
onboarding-excluded-empty = لا توجد مجلدات فرعية مستبعدة.
onboarding-excluded-add = إضافة مجلد مستبعد
onboarding-skip = تخطي
onboarding-back = رجوع
onboarding-continue = متابعة
onboarding-finish = تم
onboarding-sign-in-title = سجّل الدخول بحساب Google الخاص بك
onboarding-sign-in-text = الصق Client ID وسر العميل اللذين أنشأتهما في الخطوة السابقة. أليس لديك بعد؟ انقر على رجوع واتبع الدليل.
onboarding-client-guide = فتح الدليل الكامل على موقع المشروع
onboarding-client-id = Client ID
onboarding-client-secret = سر العميل
onboarding-client-note = يُحفظ كلاهما في حلقة مفاتيح النظام، إلى جانب تسجيل دخولك.
onboarding-create-account = إنشاء حساب Google
onboarding-missing-client = املأ Client ID وسر العميل للمتابعة.
onboarding-login-failed = لم ينجح تسجيل الدخول: { $error }
onboarding-waiting-title = أكمل تسجيل الدخول في متصفحك
onboarding-waiting-text = فتح متصفحك صفحة تسجيل الدخول إلى Google. سجّل الدخول واسمح بالوصول؛ ستنتقل هذه النافذة من تلقاء نفسها. الطلب صالح لمدة 5 دقائق.
onboarding-indexing-title = جارٍ قراءة Drive لأول مرة
onboarding-indexing-text = نجح تسجيل الدخول. يقرأ التطبيق الملفات الموجودة في Drive؛ إذا كانت كثيرة فقد يستغرق ذلك بضع دقائق. (تمت قراءة { $count } عنصرًا حتى الآن)
onboarding-waiting-other = لم يُفتح المتصفح، أو تريد استخدام متصفح آخر؟ أنشئ الرابط والصقه حيثما شئت.
onboarding-generate-link = إنشاء الرابط
onboarding-link-copied = تم نسخ الرابط
onboarding-intro-title = Drive الخاص بك، مباشرة على كمبيوترك
onboarding-intro-stream-title = الملفات عندما تحتاج إليها
onboarding-intro-stream-text = يظهر كل شيء في مجلد، لكن ما تفتحه فقط هو ما يشغل مساحة.
onboarding-intro-sync-title = محدَّث دائمًا
onboarding-intro-sync-text = ما تغيّره هنا يصل إلى Drive، وما يتغير في Drive يظهر هنا.
onboarding-intro-offline-title = دون اتصال أيضًا
onboarding-intro-offline-text = احتفظ بالملفات التي تريدها دائمًا في متناول يدك مخزنة على كمبيوترك.
onboarding-files-title = شاهد ملفاتك في Dolphin
onboarding-files-text = Google Drive هو مجلد في { $path }. افتحه في Dolphin واستخدمه مثل أي مجلد آخر.
onboarding-open-folder = فتح المجلد
onboarding-offline-title = الملفات المتاحة دون اتصال
onboarding-offline-text = لاستخدام ملف أو مجلد دون إنترنت، شغّل في الطرفية:
onboarding-offline-command = gdrive-desktop-linux pin <path>
onboarding-offline-list = تُعرض العناصر المتاحة دون اتصال ضمن "الملفات المتاحة دون اتصال" في النافذة الرئيسية.

# Preferences
pref-tab-computer = جهاز الكمبيوتر
pref-tab-drive = Google Drive
pref-tab-settings = الإعدادات
pref-computer-empty = لا يوجد مجلد من هذا الكمبيوتر منسوخ احتياطيًا إلى Google Drive.
pref-suggested-folders = اقتراحات: مجلداتك التي لم تتم مزامنتها بعد
pref-suggested-add = إضافة
pref-add-folder = إضافة مجلد
pref-computer-text = تنتقل المجلدات التي تختارها هنا إلى "أجهزة الكمبيوتر" في Google Drive، وتتم مزامنة التغييرات في الاتجاهين.
pref-excluded-folders = المجلدات المستبعدة
pref-excluded-folders-text = اختر مجلدات فرعية داخل مجلداتك المتزامنة لا تريد رفعها إلى Google Drive. إذا كان مجلد مستبعد موجودًا بالفعل في Drive، فسيُنقل إلى سلة محذوفات Drive.
pref-add-excluded-folder = إضافة مجلد مستبعد
pref-excluded-empty = لا توجد مجلدات مستبعدة.
pref-excluded-remove = إزالة
pref-excluded-added = تمت إضافة "{ $name }" إلى المجلدات المستبعدة
pref-excluded-removed = تمت إزالة "{ $name }" من المجلدات المستبعدة
pref-ignore-rules = قواعد التجاهل
pref-ignore-rules-text = أنماط مشابهة لأنماط .gitignore، سطر واحد لكل نمط، لإبقاء الملفات والمجلدات خارج المزامنة دون حذف أي شيء من أي طرف. لا تُرفع العناصر المتجاهلة ولا تُنزَّل ولا تُحذف أبدًا.
pref-ignore-rules-hint = يطابق `*` و`?` داخل الاسم؛ و`**` يتجاوز المجلدات؛ و`/` في النهاية للمجلدات؛ و`!` يعيد التضمين؛ و`#` يبدأ تعليقًا.
pref-ignore-preset = إضافة المجلدات المُنشأة الشائعة
pref-devices = أجهزة USB وبطاقات الذاكرة
pref-ask-devices = اسأل عما إذا كان يجب نسخ الأجهزة احتياطيًا عند توصيلها
pref-devices-empty = لا توجد أجهزة موصولة.
pref-device-always = يُنسخ احتياطيًا في كل مرة يُوصَل فيها
pref-device-ignored = متجاهل
pref-device-busy = جارٍ النسخ الاحتياطي…
pref-device-backup = نسخ احتياطي
pref-device-ignore = تجاهل هذا الجهاز
pref-device-forget = إزالة
device-backup-title = هل تريد نسخ "{ $name }" احتياطيًا؟
device-backup-text = تنتقل ملفات الجهاز إلى "أجهزة الكمبيوتر" في Google Drive. لا يُحذف شيء من الجهاز.
device-backup-remember = النسخ الاحتياطي في كل مرة يُوصَل فيها هذا الجهاز
device-backup-started = جارٍ النسخ الاحتياطي لـ "{ $name }"
folder-open = فتح المجلد
folder-relocate = اختيار موقع جديد
folder-stop = إيقاف المزامنة
folder-stop-title = هل تريد إيقاف مزامنة "{ $name }"؟
folder-stop-body = تبقى الملفات على هذا الكمبيوتر وفي Google Drive؛ تتوقف مزامنة التغييرات فقط.
folder-stopped = لم يعد المجلد "{ $name }" متزامنًا.
folder-state-stopped-missing = متوقف: لم يُعثر على المجلد.
folder-state-stopped-no-permission = متوقف: لا توجد صلاحية لقراءة المجلد.
folder-state-stopped-moved = متوقف: تم نقل المجلد.
folder-state-paused = متوقفة مؤقتًا: لن تتم المزامنة حتى تستأنفها.
folder-state-confirm-deletes = { $count ->
    [one] في انتظار تأكيدك لنقل عنصر واحد إلى سلة المحذوفات.
   *[other] في انتظار تأكيدك لنقل { $count } عنصرًا إلى سلة المحذوفات.
}
folder-confirm-deletes = نقل إلى سلة المحذوفات
folder-confirm-keep = الاحتفاظ في Drive
folder-confirm-pause = إيقاف مؤقت
folder-config-title = إضافة مجلد
folder-config-account = الحساب
folder-config-summary = { $files ->
    [one] ملف واحد، { $size }
   *[other] { $files } ملفات، { $size }
}
folder-config-sync = المزامنة مع Google Drive
folder-config-merge = الدمج مع المجلد الذي يحمل الاسم نفسه والموجود بالفعل في "أجهزة الكمبيوتر"
folder-config-destination = مجلد Drive
folder-config-computers = أجهزة الكمبيوتر (نسخ احتياطي)
folder-config-pick-destination = اختيار مجلد آخر في Drive
folder-config-destination-none = لم يتم اختيار مجلد
folder-config-network = مجلد الشبكة (NAS): تتم المقارنة كل 6 ساعات، دون مراقبة التغييرات في الوقت الفعلي.
folder-config-selected = المجلد المختار: { $path }
folder-config-use-destination = استخدام هذا المجلد
folder-config-direction = اتجاه المزامنة
direction-two-way = في الاتجاهين
direction-upload-only = الرفع فقط (نسخ احتياطي)
direction-download-only = التنزيل فقط
folder-direction-changed = "{ $name }": تم تغيير الاتجاه إلى { $direction }
folder-delete-policy = عند الحذف من الكمبيوتر
delete-policy-trash = النقل إلى سلة محذوفات Drive
delete-policy-keep = الاحتفاظ في Drive
folder-delete-policy-changed = «{ $name }»: { $policy }
folder-pause = إيقاف المزامنة مؤقتًا
folder-resume = استئناف المزامنة
folder-paused = المجلد «{ $name }» متوقف مؤقتًا.
folder-resumed = استؤنفت مزامنة المجلد «{ $name }».
folder-config-done = تم
folder-added = تتم مزامنة المجلد "{ $name }".
folder-refused-missing = المجلد غير موجود.
folder-refused-unreadable = تعذّرت قراءة المجلد.
folder-refused-nested = هذا المجلد موجود بالفعل داخل مجلد متزامن أو داخل مجلد Google Drive.
folder-refused-contains = يحتوي هذا المجلد على مجلد متزامن أو على مجلد Google Drive.
folder-refused-network = لا يمكن مزامنة مجلدات الشبكة.
folder-refused-folders-disabled = أوقف المسؤول مزامنة المجلدات من هذا الكمبيوتر.
folder-refused-devices-disabled = أوقف المسؤول النسخ الاحتياطي للأجهزة.
folder-refused-mirror-disabled = أوقف المسؤول إنشاء نسخة مطابقة من ملفاتي في Drive.
folder-refused-mirror-pending = لا تزال ملفات النسخة المطابقة قيد الرفع. حاول مرة أخرى عند انتهائها.
folder-refused-moving = لا يزال هذا المجلد قيد النقل. حاول مرة أخرى بعد لحظة.
folder-refused-remote-missing = لم يُعثر على مجلد Drive.
folder-refused-remote-not-folder = العنصر المختار في Drive ليس مجلدًا.
folder-refused-remote-root = اختر مجلدًا داخل ملفاتي في Drive، وليس ملفاتي في Drive نفسها.
folder-refused-remote-read-only = مجلد Drive هذا للقراءة فقط؛ اختر التنزيل فقط.
folder-refused-remote-paired = مجلد Drive هذا متزامن بالفعل مع مجلد آخر على هذا الكمبيوتر.
pref-mirror-name = ملفاتي في Drive
mirror-config-title = نسخة مطابقة من الملفات
mirror-config-text = تبقى نسخة من كل ملفاتي في Drive في هذا المجلد على كمبيوترك، متاحة حتى دون إنترنت. تبقى المجلدات المشتركة في مجلد Google Drive.
mirror-config-folder = مجلد ملفاتي في Drive
mirror-config-pick = اختيار مجلد
mirror-config-summary = سيُنزَّل { $size }؛ وهناك { $free } مساحة حرة على القرص.
mirror-no-space = لا توجد مساحة كافية.
mirror-config-pending = { $count ->
    [one] لم يُرفع عنصر واحد بعد ويستمر رفعه.
   *[other] لم تُرفع { $count } عناصر بعد ويستمر رفعها.
}
mirror-config-done = نسخ مطابق
mirror-on = يتم إنشاء نسخة مطابقة من ملفاتي في Drive على هذا الكمبيوتر.
stream-config-title = بث الملفات
stream-config-text = تعود الملفات إلى السحابة ويتوقف تزامن المجلد { $path }.
stream-config-remove = نقل المجلد القديم إلى سلة المحذوفات
stream-config-done = بث
stream-on = عادت ملفاتي في Drive إلى السحابة.
pref-drive-mode = كيفية وجود ملفاتي في Drive على هذا الكمبيوتر
pref-stream = بث الملفات
pref-stream-text = تبقى الملفات في السحابة وتُنزَّل عند فتحها. تستهلك مساحة قرص صغيرة.
pref-mirror = نسخة مطابقة من الملفات
pref-mirror-text = تبقى نسخة واحدة من كل شيء على هذا الكمبيوتر وأخرى في السحابة.
pref-drive-folder = مجلد Google Drive
pref-open-folder = فتح المجلد
pref-shared-drives = إدارة المجلدات المشتركة
pref-section-location = مكان ملفاتك
pref-mount = موقع البث
pref-sidebar = الإظهار في الأماكن في مدير الملفات
pref-section-cache = ذاكرة التخزين المؤقت
pref-cache-path = مجلد ذاكرة التخزين المؤقت
pref-change = تغيير
pref-reset = إعادة تعيين
pref-pick-folder = اختيار المجلد
pref-default = افتراضي
pref-cache-limit = حد ذاكرة التخزين المؤقت (غيغابايت)
pref-cache-limit-hint = فارغ: يقرر التطبيق. من 1 إلى { $max } غيغابايت.
pref-cache-storage = عرض مساحة ذاكرة التخزين المؤقت
pref-section-docs = مستندات Google
pref-docs-conversion = تحويل مستندات Google
pref-docs-off = معطّل (فتح مستندات Google في المتصفح)
pref-docs-office = Microsoft Office ‏(.docx، .xlsx، .pptx)
pref-docs-opendocument = OpenDocument ‏(.odt، .ods، .odp)
pref-docs-hint = في المجلدات المتزامنة تُحفظ مستندات Google وجداول البيانات والعروض التقديمية كملفات قابلة للتحرير؛ وتُحوَّل التغييرات المحلية مرة أخرى إلى تنسيقات Google. عند تغيير التنسيق تنتقل النسخ غير المعدّلة إلى سلة المهملات المحلية، وتصبح النسخ المعدّلة ملفات منفصلة.
pref-section-system = النظام
pref-autostart = بدء التطبيق عند تسجيل دخولك
pref-metered = إيقاف المزامنة مؤقتًا على الاتصالات المحدودة
pref-theme = المظهر
pref-theme-system = النظام
pref-theme-light = فاتح
pref-language = اللغة
pref-language-auto = تلقائي (لغة النظام)
pref-section-network = الشبكة
pref-proxy = الوسيط
pref-proxy-auto = الكشف تلقائيًا (من النظام)
pref-proxy-direct = اتصال مباشر
pref-proxy-manual = يدوي
pref-proxy-server = عنوان الوسيط
pref-bandwidth-rx = حد التنزيل (كيلوبايت/ث)
pref-bandwidth-tx = حد الرفع (كيلوبايت/ث)
pref-section-lan = الشبكة المحلية
pref-lan-download = تنزيل الملفات من أجهزة الكمبيوتر الأخرى على هذه الشبكة المحلية
pref-lan-sharing = مشاركة ملفاتي المخزنة مؤقتًا مع أجهزة الكمبيوتر الأخرى على هذه الشبكة المحلية
pref-lan-text = يمكن لأجهزة الكمبيوتر المسجّلة الدخول إلى الحساب نفسه على هذه الشبكة فقط الاتصال؛ تتم مصادقة النقل وتشفيره.
lan-peers = { $count ->
    [one] جهاز كمبيوتر واحد متصل
   *[other] { $count } أجهزة كمبيوتر متصلة
}
lan-peers-none = لا توجد أجهزة كمبيوتر متصلة بعد.
lan-downloaded = تم التنزيل من أجهزة كمبيوتر أخرى: { $size }
lan-served = تمت المشاركة مع أجهزة كمبيوتر أخرى: { $size }
lan-refresh = تحديث
lan-regenerate = إعادة إنشاء المفتاح
lan-regenerate-title = هل تريد إعادة إنشاء مفتاح الشبكة المحلية؟
lan-regenerate-text = سيتم إنشاء مفتاح جديد للحسابات المتصلة. تحصل أجهزة الكمبيوتر الأخرى عليه تلقائيًا خلال دقيقة؛ حتى ذلك الحين لا يمكنها تنزيل الملفات من بعضها البعض.
lan-regenerated = تمت إعادة إنشاء مفتاح الشبكة المحلية
pref-section-other = أخرى
pref-hotkey = اختصار البحث
pref-hotkey-hint = انقر على الحقل واضغط تركيبة المفاتيح.
pref-error-reports = إرسال تقارير الأخطاء تلقائيًا
pref-error-reports-hint = بعد تعطل التطبيق، يعرض فتح التقرير معبأً مسبقًا في متصفحك، من دون رموز أو عناوين بريد إلكتروني؛ أنت ترسله بنفسك.
pref-account = الحساب
pref-managed = تتم إدارتها بواسطة المسؤول
pref-pending = التغييرات المعلّقة
pref-save = حفظ
pref-restart-needed = بعض التغييرات لا تسري إلا بعد إعادة تشغيل التطبيق.
pref-restart-now = إعادة التشغيل الآن
pref-saved = تم حفظ التفضيلات
pref-invalid-cache = استخدم عددًا صحيحًا من 1 إلى { $max }.
pref-invalid-bandwidth = استخدم عددًا صحيحًا أكبر من صفر.
pref-invalid-proxy = استخدم عنوانًا مثل http://server:port (http أو https أو socks5 أو socks5h).

# Notification preferences
notification-settings-title = تفضيلات الإشعارات
notification-settings-text = اختر الإشعارات التي يعرضها التطبيق. تظهر الأخطاء الجسيمة وإشعارات الحساب دائمًا.
notification-settings-empty = لا يمكن إيقاف أي إشعار.

# Quick search
search-recent = الأخيرة
search-none = لا توجد عناصر تطابق "{ $query }".
search-failed = لم ينجح البحث: { $error }

# Error list
errors-title = أخطاء المزامنة
errors-empty = لا توجد أخطاء مزامنة.
errors-other-account = { $count ->
    [one] يوجد خطأ واحد في { $email }
   *[other] توجد { $count } أخطاء في { $email }
}
errors-switch-account = تبديل الحساب
errors-done = تم
errors-count = { $count ->
    [one] عنصر واحد
   *[other] { $count } عنصرًا
}
error-category-held = ملفات موقوفة بسبب نشاط مشبوه
error-category-held-text = ستُرفع عند استئناف المزامنة أو التعرف على النشاط.
error-category-quota = مساحة التخزين ممتلئة
error-category-quota-text = حرّر مساحة في Google Drive أو احصل على مساحة تخزين أكبر: تستأنف عمليات الرفع بعد ذلك.
error-category-upload-limit = تم بلوغ حد الرفع اليومي
error-category-upload-limit-text = تقبل Google Drive حتى 750 غيغابايت من عمليات الرفع يوميًا. تستأنف عمليات الرفع غدًا.
error-category-download-limit = تم بلوغ حد التنزيل
error-category-download-limit-text = نُزِّل الملف مرات كثيرة خلال فترة قصيرة. تسمح Google Drive بذلك مرة أخرى خلال 24 ساعة؛ اطلب نسخة من المالك إذا كنت تحتاج إليها عاجلًا.
error-category-folder-too-deep = المجلد متداخل بعمق كبير
error-category-folder-too-deep-text = تسمح Google Drive بما يصل إلى 100 مستوى من المجلدات. انقل العنصر إلى مجلد أقل تداخلًا.
error-category-shared-drive-full = المجلد أو المجلد المشترك ممتلئ
error-category-shared-drive-full-text = يتسع مجلد Google Drive لما يصل إلى 500,000 عنصر. انقل عناصر منه أو احذفها، أو استخدم مجلدًا آخر.
error-category-no-permission = لا توجد صلاحية للتحرير
error-category-no-permission-text = تم حفظ نسختك في المفقودات والمعثور عليها.
error-category-local-no-permission = لا توجد صلاحية للقراءة على هذا الكمبيوتر
error-category-local-no-permission-text = تعذّر على التطبيق قراءة هذه الملفات؛ تبقى في المجلد. اسمح بالقراءة وحاول مرة أخرى.
error-category-too-large = الملف كبير جدًا
error-category-too-large-text = الملف أكبر مما تقبله Google Drive.
error-category-cloud-missing = لم يعد العنصر موجودًا في Google Drive
error-category-cloud-missing-text = تم حذفه أو لم يعد مشاركًا معك.
error-category-local-missing = لم يعد الملف موجودًا على هذا الكمبيوتر
error-category-local-missing-text = تم حذفه أو نقله قبل رفعه.
error-category-lost-and-found = محفوظ في المفقودات والمعثور عليها
error-category-lost-and-found-text = نسخ محلية تعذّر رفعها، محفوظة لك لتراجعها.
error-category-unknown = أخطاء أخرى
error-category-unknown-text = حاول مرة أخرى؛ إذا استمرت المشكلة، فتحقق من الخطأ التقني لكل عنصر.

# Offline files
offline-title = الملفات المتاحة دون اتصال
offline-usage = استخدام القرص
offline-usage-offline = دون اتصال
offline-usage-cache = ذاكرة التخزين المؤقت
offline-usage-free = حرة
offline-state-on = متاح دون اتصال
offline-state-mixed = بعض المحتوى متاح دون اتصال
offline-remove = إزالة الوصول دون اتصال
offline-removed = تمت إزالة الوصول دون اتصال
offline-folder-empty = لا شيء في هذا المجلد متاح دون اتصال.
offline-clear-cache = مسح ذاكرة التخزين المؤقت
offline-cache-cleared = تم تحرير { $size }
offline-clear-offline = مسح الملفات المتاحة دون اتصال
offline-clear-title = مسح الملفات المتاحة دون اتصال؟
offline-clear-body = لن تبقى متاحة دون إنترنت وستُزال من هذا الكمبيوتر. لا يُحذف شيء من Google Drive.
offline-clear-confirm = مسح
offline-cleared = تمت إزالة الملفات المتاحة دون اتصال من هذا الكمبيوتر
offline-cache-settings = إعدادات ذاكرة التخزين المؤقت
offline-refresh = تحديث

uninstall-open = إلغاء التثبيت…
uninstall-title = إلغاء تثبيت Google Drive؟
uninstall-body = تُزال البرامج من هذا الكمبيوتر ولن يظهر مجلد Drive بعد الآن. لا تُمس ملفاتك في Google Drive في السحابة.
uninstall-purge = حذف البيانات الموجودة على هذا الكمبيوتر أيضًا
uninstall-purge-hint = الحساب المتصل، وذاكرة التخزين المؤقت، والملفات المتاحة دون اتصال، والصور المصغرة، والتفضيلات. تبقى النسخ المحفوظة في المفقودات والمعثور عليها.
uninstall-confirm = إلغاء التثبيت
uninstall-progress = جارٍ إلغاء التثبيت… إذا كان التطبيق مثبتًا من حزمة، فسيطلب النظام كلمة مرور المسؤول.
uninstall-waiting = جارٍ إنهاء عمليات الرفع المعلّقة قبل الفصل…
uninstall-done = تم إلغاء تثبيت Google Drive
uninstall-done-body = تمت إزالة البرامج من هذا الكمبيوتر.

share-missing = افتح هذه النافذة من قائمة Google Drive في مدير الملفات.
share-title = مشاركة "{ $name }"
share-cannot = يمكنك فقط رؤية من لديهم صلاحية الوصول: تغيير المشاركة يتطلب صلاحية التحرير.
share-add = إضافة أشخاص
share-add-placeholder = إضافة أشخاص عبر البريد الإلكتروني
share-role = الدور
share-role-of = دور { $name }
share-role-reader = عارض
share-role-commenter = معلّق
share-role-writer = محرر
share-role-owner = مالك
share-role-remove = إزالة الوصول
share-notify = إبلاغ الأشخاص عبر البريد الإلكتروني
share-message = رسالة (اختياري)
share-send = إرسال
share-invalid = تحقق من عناوين البريد الإلكتروني هذه: { $emails }
share-added = { $count ->
    [one] مُنح الوصول إلى شخص واحد
   *[other] مُنح الوصول إلى { $count } أشخاص
}
share-removed = تمت إزالة الوصول
share-people = الأشخاص الذين لديهم صلاحية الوصول
share-general = الوصول العام
share-general-role = دور أي شخص لديه الرابط
share-general-restricted = مقيّد
share-general-restricted-text = لا يمكن فتحه بالرابط إلا للأشخاص الذين لديهم صلاحية الوصول.
share-general-domain = { $domain }
share-general-domain-text = يمكن لأي شخص في { $domain } لديه الرابط فتحه.
share-general-anyone = أي شخص لديه الرابط
share-general-anyone-text = يمكن لأي شخص على الإنترنت لديه الرابط فتحه.
share-copy-link = نسخ الرابط
share-done = تم

versions-missing = افتح هذه النافذة من قائمة Google Drive في مدير الملفات.
versions-title = إصدارات "{ $name }"
versions-text = قد تُحذف الإصدارات الأقدم بعد 30 يومًا أو 100 إصدار، باستثناء الإصدارات المحفوظة إلى الأبد.
versions-none = لا يحتوي هذا الملف على إصدارات سابقة.
versions-failed = تعذّر الحصول على الإصدارات.
versions-retry = المحاولة مرة أخرى
versions-current = الحالي
versions-kept = محفوظ إلى الأبد
versions-actions = إجراءات الإصدار
versions-download = تنزيل
versions-downloaded = تم الحفظ في { $path }
versions-restore = استعادة
versions-restore-title = استعادة هذا الإصدار؟
versions-restore-body = يعود الملف إلى محتواه بتاريخ { $date }. يبقى الإصدار الحالي في القائمة.
versions-restored = تمت استعادة الإصدار؛ وسيُرفع كإصدار جديد
versions-keep = حفظ إلى الأبد
versions-unkeep = عدم الحفظ إلى الأبد
versions-kept-done = سيُحفظ هذا الإصدار إلى الأبد
versions-unkept-done = قد يُحذف هذا الإصدار مع مرور الوقت

shared-drives-title = المجلدات المشتركة
shared-drives-text = اختر المجلدات المشتركة التي تظهر في مجلد "المجلدات المشتركة" على هذا الكمبيوتر. تختفي المجلدات التي توقفها من المجلد ويتوقف تزامنها.
shared-drives-account = الحساب
shared-drives-empty = لا توجد مجلدات مشتركة لهذا الحساب.
shared-drives-new = مجلد مشترك جديد
shared-drives-name = اسم المجلد المشترك
shared-drives-create = إنشاء
shared-drives-created = تم إنشاء المجلد المشترك "{ $name }"
shared-drives-saved = تم حفظ التغييرات

feedback-title = إرسال ملاحظات
feedback-intro = أخبرنا بما حدث أو بما يمكن تحسينه. يُفتح النص في المتصفح كمشكلة على GitHub في المشروع، حتى تتمكن من مراجعته قبل الإرسال.
feedback-kind = النوع
feedback-kind-problem = مشكلة
feedback-kind-idea = اقتراح
feedback-text = الوصف
feedback-placeholder = صف المشكلة أو الاقتراح
feedback-include-diagnostics = تضمين معلومات التشخيص
feedback-public = مشكلات GitHub عامة: لا تكتب كلمات المرور أو البيانات الشخصية.
feedback-send = إرسال
feedback-attach = يُرجى إرفاق الملف { $file } بهذه المشكلة. لقد حُفظ للتو وتم فتح مجلده؛ يمكنك فتحه للتحقق مما يحتوي عليه قبل إرفاقه.
feedback-cut = كان النص طويلًا جدًا وتم اقتصاصه. أكمل الوصف في المتصفح.
onboarding-step-summary = الملخص
onboarding-summary-title = كل شيء جاهز للمزامنة
onboarding-summary-text = تحقق مما اخترته. لتغيير المجلدات، استخدم رجوع؛ وكل شيء آخر موجود في التفضيلات.
onboarding-summary-account = الحساب
onboarding-summary-mode = ملفاتي في Drive
onboarding-summary-stream = بث (تبقى الملفات في السحابة)
onboarding-summary-mirror = نسخة مطابقة (تبقى نسخة على هذا الكمبيوتر)
onboarding-summary-mount = مجلد Google Drive
onboarding-summary-folders = مجلدات الكمبيوتر
onboarding-summary-no-folders = لا شيء
onboarding-summary-excluded = المجلدات الفرعية المستبعدة
onboarding-summary-no-excluded = لا شيء
onboarding-take-tour = جولة تعريفية
tour-status-title = حالة المزامنة
tour-status-text = اطّلع على ما إذا كان كل شيء متزامنًا وما تبقى للرفع، وأوقف المزامنة مؤقتًا أو استأنفها.
tour-search-title = البحث
tour-search-text = ابحث عن ملفات Drive بالاسم أو بالمحتوى.
tour-nav-title = النشاط والمجلدات
tour-nav-text = النشاط والمجلدات المتصلة والملفات المتاحة دون اتصال والعناصر المشتركة والإشعارات هنا.
tour-account-title = حسابك
tour-account-text = اطّلع على مساحة تخزينك، أو بدّل الحسابات، أو أضف حسابًا آخر.
tour-more-title = المزيد من الخيارات
tour-more-text = التفضيلات، والملاحظات، وكل ما يقدمه التطبيق.
tour-next = التالي
tour-done = تم
pref-take-tour = جولة تعريفية في النافذة الرئيسية
