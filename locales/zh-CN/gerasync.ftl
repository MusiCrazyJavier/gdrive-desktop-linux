# 替换 `main.ftl` 和 `ui.ftl` 中文本的 GeraSync（`--cfg gerasync`）文本：应用名称
# 以及无需 Client ID 的登录。关于 Google 服务的文本保持不变。

# ui.ftl
about-name = GeraSync
about-unofficial = GeraSync 是非官方 Google Drive 客户端，与 Google 无关联，也不受 Google 认可。
quit-title = 要退出 GeraSync 吗？
onboarding-files-text = GeraSync 是位于 { $path } 的文件夹。在 Dolphin 中打开它，像使用其他文件夹一样使用它。
onboarding-offline-command = gerasync pin <path>
onboarding-sign-in-text = 点击“继续”：浏览器将打开 Google 登录页面。
onboarding-waiting-unverified = 如果你看到“Google 尚未验证此应用”，请点击“高级”，然后点击“前往 GeraSync”：Google 的验证尚未完成。你的数据只会在此计算机与 Google 之间传输。
pref-drive-folder = GeraSync 文件夹
onboarding-summary-mount = GeraSync 文件夹
folder-refused-nested = 此文件夹已在某个同步文件夹或 GeraSync 文件夹内。
folder-refused-contains = 此文件夹包含某个同步文件夹或 GeraSync 文件夹。
mirror-config-text = “我的云端硬盘”的副本会保留在此计算机上的此文件夹中，即使没有网络也可用。共享云端硬盘仍保留在 GeraSync 文件夹中。
uninstall-title = 要卸载 GeraSync 吗？
uninstall-body = 程序将从此计算机中移除，GeraSync 文件夹也不再出现。你在 Google Drive 云端中的文件不会受到影响。
uninstall-done = GeraSync 已卸载
share-missing = 请从文件管理器中的 GeraSync 菜单打开此窗口。
versions-missing = 请从文件管理器中的 GeraSync 菜单打开此窗口。

# main.ftl
login-page-title = GeraSync
notify-title = GeraSync
notify-offline-body = 恢复网络连接后，GeraSync 会重新同步。可离线使用的文件仍可打开。
notify-disk-low-body = 剩余 { $free } MB。GeraSync 已尽可能清理缓存。
cli-uninstall-confirm = 要从此计算机卸载 GeraSync 吗？[y/N]
cli-uninstall-done = GeraSync 已卸载。
cli-no-service = GeraSync 服务未运行（{ $error }）。
tray-no-service = GeraSync 服务未运行
tray-open-folder = 打开 GeraSync 文件夹
tray-hotkey-search = 打开 GeraSync 搜索
window-home = GeraSync
window-uninstall = 卸载 GeraSync
