# GeraSync (`--cfg gerasync`) texts that replace the ones in `main.ftl` and `ui.ftl`: the app name
# and the sign-in without a Client ID. Texts about the Google service stay as they are.

# ui.ftl
about-name = GeraSync
about-unofficial = GeraSync هو عميل غير رسمي لـ Google Drive وغير تابع لـ Google ولا معتمد منها.
quit-title = إنهاء GeraSync؟
onboarding-files-text = GeraSync هو مجلد في { $path }. افتحه في Dolphin واستخدمه مثل أي مجلد آخر.
onboarding-offline-command = gerasync pin <path>
onboarding-sign-in-text = انقر على متابعة: سيفتح متصفحك صفحة تسجيل الدخول إلى Google.
onboarding-waiting-unverified = إذا رأيت "لم تتحقق Google من هذا التطبيق"، فانقر على متقدم ثم الانتقال إلى GeraSync: لم يكتمل تحقق Google بعد. لا تنتقل بياناتك إلا بين هذا الكمبيوتر وGoogle.
pref-drive-folder = مجلد GeraSync
onboarding-summary-mount = مجلد GeraSync
folder-refused-nested = هذا المجلد موجود بالفعل داخل مجلد متزامن أو داخل مجلد GeraSync.
folder-refused-contains = يحتوي هذا المجلد على مجلد متزامن أو على مجلد GeraSync.
mirror-config-text = تبقى نسخة من كل ملفاتي في Drive في هذا المجلد على كمبيوترك، متاحة حتى دون إنترنت. تبقى المجلدات المشتركة في مجلد GeraSync.
uninstall-title = إلغاء تثبيت GeraSync؟
uninstall-body = تُزال البرامج من هذا الكمبيوتر ولن يظهر مجلد GeraSync بعد الآن. لا تُمس ملفاتك في Google Drive في السحابة.
uninstall-done = تم إلغاء تثبيت GeraSync
share-missing = افتح هذه النافذة من قائمة GeraSync في مدير الملفات.
versions-missing = افتح هذه النافذة من قائمة GeraSync في مدير الملفات.

# main.ftl
login-page-title = GeraSync
notify-title = GeraSync
notify-offline-body = ستتم مزامنة GeraSync مرة أخرى عند عودة الاتصال. الملفات المتاحة دون اتصال تظل تُفتح.
notify-disk-low-body = لم يتبقَّ سوى { $free } ميغابايت. حررت GeraSync ما استطاعت من ذاكرة التخزين المؤقت.
cli-uninstall-confirm = هل تريد إلغاء تثبيت GeraSync من هذا الكمبيوتر؟ [y/N]
cli-uninstall-done = تم إلغاء تثبيت GeraSync.
cli-no-service = خدمة GeraSync لا تعمل ({ $error }).
tray-no-service = خدمة GeraSync لا تعمل
tray-open-folder = فتح مجلد GeraSync
tray-hotkey-search = فتح بحث GeraSync
window-home = GeraSync
window-uninstall = إلغاء تثبيت GeraSync
