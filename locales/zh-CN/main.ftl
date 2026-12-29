# 挂载的虚拟文件夹
folder-my-drive = 我的云端硬盘
folder-shared-drives = 共享云端硬盘
folder-trash = .云端硬盘回收站
folder-lost-found = .失物招领
folder-canceled-uploads = .已取消的上传
folder-shortcut-targets = .shortcut-targets-by-id

# 挂载
conflict-word = 冲突
computers-folder = 计算机
mount-moved = 云端硬盘文件夹已在 { $path } 打开

# 浏览器中登录完成后显示的页面
login-page-title = Linux 版 Google Drive
login-success = 一切就绪！你可以关闭此窗口并返回应用。
login-failure = 登录失败。请关闭此窗口并在应用中重试。

# 通知
notify-title = Google Drive
notify-account = 账户：{ $email }
notify-lost-found-title = 编辑内容已保存到失物招领
notify-lost-found-body = 你对 { $name } 的更改未能上传，原因：{ $reason }。已保存到失物招领。
notify-lost-found-move = 全部移动到…
notify-lost-found-action = 查看文件
notify-folder-action = 查看文件夹
notify-folder-missing-title = 同步文件夹缺失
notify-folder-missing-body = 找不到文件夹“{ $name }”，同步已停止。如果它被移动了，请在“首选项”中选择新位置。
notify-folder-no-permission-title = 没有读取文件夹的权限
notify-folder-no-permission-body = 应用无法读取文件夹“{ $name }”，因此同步已停止。
notify-folder-moved-title = 同步文件夹被移动
notify-folder-moved-body = 文件夹“{ $name }”已被移动，同步已停止。请在“首选项”中选择新位置。
notify-folder-mass-delete-title = 同时删除了大量文件
notify-folder-mass-delete-body = { $name } 中的 { $count } 个项目将被移入回收站。未删除任何内容：如果这是有意操作，请在“首选项”中确认。
notify-device-ask-title = 要备份此设备吗？
notify-device-ask-body = 已连接“{ $name }”。要把其中的文件备份到 Google Drive 吗？
notify-device-always = 始终备份
notify-device-ignore = 忽略此设备
notify-device-ask-action = 备份
notify-device-done-title = 备份完成
notify-device-done-body = “{ $name }”的备份已完成。你可以安全地移除该设备了。
notify-crash-title = 应用意外关闭
notify-crash-body = 发送报告有助于解决问题。报告不包含你的文件或登录信息，发送前你可以检查内容。
notify-crash-action = 发送报告
notify-device-error-title = 备份失败
notify-device-error-body = “{ $name }”的备份未完成：{ $error }
notify-device-unreadable = 无法读取该设备
reason-remote-changed = 文件已在云端被更改
reason-remote-deleted = 文件已在云端被删除
reason-no-permission = 你已没有编辑它的权限
notify-offline-title = 无网络连接
notify-offline-body = 恢复网络连接后，Google Drive 会重新同步。可离线使用的文件仍可打开。
notify-signed-out-title = 重新登录账户
notify-signed-out-body = Google 不再允许此账户的访问权限。已保存在此计算机上的文件仍可打开，你重新登录后，新保存的内容将上传。
notify-signed-out-action = 登录
notify-disk-low-title = 磁盘空间即将耗尽
notify-disk-low-body = 剩余 { $free } MB。Google Drive 已尽可能清理缓存。
notify-quota-title = Google 存储空间已满
notify-quota-body = 在你释放账户空间之前，新文件和编辑内容将不会上传。
notify-upload-failed-title = 上传失败
notify-upload-failed-body = { $name }：{ $error }
notify-shortcut-title = 已创建快捷方式
notify-shortcut-body = Google 文档无法复制，因此改为创建了快捷方式 { $name }。
notify-paused-title = 同步已暂停
notify-paused-body = { $name } 已保存在此计算机上，恢复同步后会将其上传。
notify-mute = 不再显示
notify-paused-action = 恢复
notify-canceled-title = 上传已取消
notify-canceled-body = 你对 { $name } 的版本保存在“已取消的上传”中。
notify-canceled-action = 查看文件
notify-moved-shared-title = 文件已移至共享云端硬盘
notify-moved-shared-body = { $name } 现在属于该共享云端硬盘：能查看该文件的人变为能访问该共享云端硬盘的人。
notify-moved-out-title = 文件已移出共享云端硬盘
notify-moved-out-body = { $name } 已离开该共享云端硬盘：仅通过该云端硬盘获得访问权限的人将无法再查看它。
notify-folder-move-title = 无法移动文件夹
notify-folder-move-body = Google 不允许在此处将文件夹 { $name } 在“我的云端硬盘”和共享云端硬盘之间移动。请在网页版 Google Drive 中操作。
notify-move-failed-title = 移动请求未被接受
notify-move-failed-body = Google Drive 未接受移动或重命名“{ $name }”。该文件已恢复原位置。
notify-moved-folder-title = 文件已移至他人的文件夹
notify-moved-folder-body = { $name } 现在位于“{ $folder }”中，该文件夹属于他人：任何能访问该文件夹的人现在都能查看此文件。
notify-busy-drive-title = 共享云端硬盘活动频繁
notify-busy-drive-body = 共享云端硬盘“{ $name }”同时发生了大量更改。同步可能需要一段时间。
notify-kind-moved-out-of-shared-drive = 移出共享云端硬盘的文件
notify-kind-moved-to-shared-folder = 移至他人文件夹的文件
notify-kind-busy-shared-drive = 共享云端硬盘活动频繁
notify-kind-moved-to-shared-drive = 移至共享云端硬盘的文件
notify-kind-copied-as-shortcut = 以快捷方式复制的 Google 文档
notify-kind-mount-moved = 云端硬盘文件夹在其他位置打开
notify-kind-resume-syncing = 暂停同步期间保存的文件
notify-kind-offline = 无网络连接
notify-no-permission-title = 云端硬盘操作被拒绝
notify-no-permission-body = 你无权{ $action }“{ $name }”。
no-permission-create = 创建
no-permission-move = 移动
no-permission-rename = 重命名
no-permission-delete = 删除
notify-quota-almost-title = 存储空间即将用尽
notify-quota-almost-body = 该账户已使用 { $percent }% 的存储空间。空间满后，新文件和编辑内容将停止上传。
notify-uploads-stuck-title = 上传卡住了
notify-uploads-stuck-body = { $count ->
    [1] 一个文件等待上传已超过 3 天。详情请查看“活动”。
   *[other] { $count } 个文件等待上传已超过 3 天。详情请查看“活动”。
}
notify-local-disk-full-title = 计算机磁盘已满
notify-local-disk-full-body = 磁盘上没有足够空间保存云端硬盘文件。请释放空间以继续保存。
notify-account-disabled-title = 账户已被禁止使用云端硬盘
notify-account-disabled-body = 管理此账户的人员已禁止其访问云端硬盘。恢复访问前不会同步任何内容；请联系管理员。
notify-items-trashed-title = 项目已移至回收站
notify-items-trashed-body = { $count ->
    [1] 一个项目已离开云端硬盘并移至计算机的回收站。
   *[other] { $count } 个项目已离开云端硬盘并移至计算机的回收站。
}
notify-kind-quota-almost-full = 存储空间即将用尽
notify-kind-uploads-stuck = 上传卡住多日
notify-kind-items-trashed = 计算机文件夹项目已移至回收站
notify-kind-no-permission = 因缺少权限导致操作被拒绝
notify-new-version-title = 有新版本可用
notify-new-version-body = 应用的 { $version } 版本已发布。
notify-new-version-action = 看看新功能
notify-update-now = 立即更新
notify-update-later = 稍后
notify-update-progress-title = 正在更新到版本 { $version }
notify-update-downloading = 正在下载并检查新版本…
notify-update-password = 输入计算机密码以安装。
notify-update-installing = 正在安装…
notify-update-failed-title = 无法更新
notify-update-failed-network = 无法下载新版本。请检查网络；应用稍后会再次提供更新。
notify-update-failed-verify = 下载的版本未通过安全检查，因此未安装。
notify-update-failed-install = 安装未完成。未做任何更改；你可以重试，或从发布页面安装。
notify-updated-title = 已更新到版本 { $version }
notify-updated-body = 查看此版本的变化。
notify-items-recovered-title = 项目已恢复
notify-items-recovered-body = { $count ->
    [1] 此账户的应用数据已损坏。一个尚未上传的编辑内容已保存到失物招领；如需保留，请将其移回。
   *[other] 此账户的应用数据已损坏。{ $count } 个尚未上传的编辑内容已保存到失物招领；如需保留，请将其移回。
}
notify-suspicious-title = 你的文件中有可疑活动
notify-suspicious-body = 大量文件的更改方式类似病毒加密文件。此账户的上传已暂停；之前的版本仍在云端硬盘中。
notify-suspicious-action = 检查
notify-suspicious-recognize = 我认识此活动
notify-suspicious-allow = 允许同步

# 登录与退出登录
login-rejected = 此计算机不允许账户 { $email } 登录。
shared-drives-pending = 你关闭的某个共享云端硬盘中还有尚未上传的文件。请等待上传完成（或保持该云端硬盘开启），然后再次保存。
logout-pending = 有 { $count } 个项目尚未存入云端硬盘（待上传的内容或失物招领中的副本）。请选择完成上传、将文件移至其他文件夹或丢弃它们；失物招领中的内容永远不会被删除。
reset-local-offline = 无法连接到 Google Drive。仅在计算机在线时才能重置本地数据。
lost-found-moved-partly = { $count ->
    [1] 已移动 1 个项目；其余内容仍在失物招领中。
   *[other] 已移动 { $count } 个项目；其余内容仍在失物招领中。
}
not-logged-in = 未连接任何账户。
uninstall-signed-in = 删除此计算机上的数据前，请先断开账户：退出登录会决定待上传内容的去向。
path-not-in-drive = { $path } 不在“我的云端硬盘”或任何共享云端硬盘中。

# 临时 CLI
cli-client-id = Client ID:
cli-client-secret = Client secret:
cli-client-guide = 要创建你自己的 Client ID，请按照 docs/guia-client-id.md 操作。
cli-open-url = 请在浏览器中打开以下地址以登录：
cli-login-ok = 已连接账户：{ $email }
cli-login-failed = 无法登录：{ $error }
cli-service-gone = 服务关闭了连接。
cli-uninstall-confirm = 要从此计算机卸载 Google Drive 吗？[y/N]
cli-uninstall-unknown = 无法确定应用的安装方式（既不是通过软件包也不是通过 install.sh）：请从已安装的程序运行卸载。
cli-uninstall-cancelled = 卸载已取消：未确认管理员密码。
cli-uninstall-failed = 移除软件包失败（{ $error }）。
cli-uninstall-no-service = 警告：服务未响应，因此文件夹、自启动项和数据可能仍有残留。{ $error }
cli-uninstall-done = Google Drive 已卸载。
cli-no-service = Google Drive 服务未运行（{ $error }）。
cli-status-account = 账户：{ $account }
cli-status-mount = 文件夹：{ $path }
cli-status-pending = 待上传：{ $count }
cli-status-paused = 同步已暂停
cli-status-offline = 无连接
cli-status-last-sync = 上次同步：{ $when }
cli-status-errors = 失败：{ $count }
cli-status-indexing = 首次读取你的云端硬盘…（已读取 { $count } 个项目）
cli-not-pointer = { $path } 不是 Google 文档指针。
cli-menu-link = 项目链接（请从此处复制：没有可用的剪贴板程序）
cli-menu-failed = 无法执行该操作
notify-cache-moving-title = 正在移动缓存
notify-cache-moving-body = 已下载的文件正在移动到 { $path }（{ $percent }%）。完成后将打开云端硬盘。
notify-cache-moved-title = 缓存已移动
notify-cache-moved-body = 已下载的文件现在位于 { $path }。
notify-link-copied-title = 已复制链接
notify-link-restricted = 只有获得访问权限的人才能打开此链接。
notify-link-anyone = 任何获得链接的人都可以{ $role }。
notify-link-domain = 任何位于 { $domain } 的用户只要获得链接就可以{ $role }。
link-role-reader = 查看
link-role-commenter = 评论
link-role-writer = 编辑
tray-synced = 所有内容均为最新
tray-syncing = { $count ->
    [1] 正在同步 1 个文件
   *[other] 正在同步 { $count } 个文件
}
tray-offline = { $count ->
    [0] 无网络连接
   *[other] 无网络连接（{ $count } 个待同步）
}
tray-paused = { $count ->
    [0] 已暂停
   *[other] 已暂停（{ $count } 个待同步）
}
tray-quota-full = 存储空间已满
tray-needs-sign-in = 请重新登录账户
tray-error = { $count ->
    [1] 1 个文件无法同步
   *[other] { $count } 个文件无法同步
}
tray-signed-out = 你尚未登录
tray-starting = 正在连接你的账户…
tray-indexing = { $count ->
    [0] 首次读取你的云端硬盘…
    [one] 首次读取你的云端硬盘（已读取 1 个项目）…
   *[other] 首次读取你的云端硬盘（已读取 { $count } 个项目）…
}
tray-accounts = 已连接 { $count } 个账户
tray-no-service = Google Drive 服务未运行
tray-open-folder = 打开 Google Drive 文件夹
tray-open-web = 在浏览器中打开 Google Drive
tray-search = 搜索
tray-pause = 暂停同步
tray-resume = 恢复同步
tray-offline-files = 离线文件
tray-errors = { $count ->
    [0] 错误列表
   *[other] 错误列表（{ $count }）
}
tray-preferences = 首选项
tray-about = 关于
tray-feedback = 发送反馈
tray-diagnostics = 生成诊断信息
tray-shared-drives = 管理共享云端硬盘
tray-verbose-on = 开启详细日志记录
tray-verbose-off = 关闭详细日志记录
tray-reset = 重置首选项
tray-disconnect-all = 断开所有账户
tray-quit = 退出
tray-sign-in = 登录
tray-start-service = 启动服务
tray-hotkey-search = 打开 Google Drive 搜索
tray-update = 更新到版本 { $version }
tray-update-see = 查看版本 { $version }
tray-update-downloading = 正在下载版本 { $version }…
tray-update-password = 等待输入密码以安装…
tray-update-installing = 正在安装版本 { $version }…

# 窗口标题（gdl-ui）
window-home = Google Drive
window-onboarding = 登录
window-preferences = 首选项
window-search = 搜索
window-errors = 错误列表
window-offline = 离线文件
window-about = 关于
window-feedback = 发送反馈
window-notification-settings = 通知首选项
window-uninstall = 卸载 Google Drive
window-share = 共享
window-versions = 管理版本
window-shared-drives = 共享云端硬盘
window-shortcut = 添加云端硬盘快捷方式

## 文件管理器中的“Google Drive”右键菜单。
menu-open-web = 在浏览器中打开
menu-copy-link = 复制链接
menu-add-shortcut = 添加云端硬盘快捷方式
menu-open-docs = 使用 Google 文档打开
menu-open-sheets = 使用 Google 表格打开
menu-open-slides = 使用 Google 幻灯片打开
menu-share = 共享
menu-versions = 管理版本
menu-offline-mixed = 可离线使用（部分）
menu-offline = 可离线使用
menu-online-only = 仅在线
menu-new-document = 新建 Google 文档
menu-new-spreadsheet = 新建 Google 表格
menu-new-presentation = 新建 Google 幻灯片
menu-refresh = 刷新文件夹
menu-trash = 查看回收站中的项目
menu-new-shared-drive = 新建共享云端硬盘
menu-manage-shared-drives = 管理共享云端硬盘
menu-sync-folder = 添加到同步文件夹
menu-exclude-folder = 将文件夹添加到排除项
new-document-name = 无标题文档
new-spreadsheet-name = 无标题表格
new-presentation-name = 无标题演示文稿
cloud-shared-root = 与我共享
cloud-new-folder-name = 新建文件夹

# 引擎和云端硬盘错误
err-drive-offline = 未连接到 Google Drive
err-drive-not-found = 该项目在云端硬盘中已不存在
err-drive-permission = 在云端硬盘中没有执行此操作的权限
err-drive-account-disabled = 你的组织已禁止此账户使用 Google Drive
err-drive-quota = 账户存储空间已满
err-drive-upload-limit = 已达到 Google Drive 每日上传上限
err-drive-too-large = 文件大小超出 Google Drive 接受的范围
err-drive-download-limit = 已达到此文件的下载次数限制；请稍后再试
err-drive-folder-deep = 文件夹将超出 Google Drive 的嵌套层数上限
err-drive-drive-full = 文件夹或共享云端硬盘已达到 Google Drive 的项目数量上限
err-drive-rate-limit = Google 要求降低请求速度
err-drive-already-exists = 云端硬盘中已存在使用此 ID 的项目
err-drive-unauthorized = Google 未接受该账户的访问权限
err-drive-http = Google Drive 返回了 { $detail }
err-drive-protocol = Google Drive 的响应异常：{ $detail }
err-drive-refused-link = 图片链接被拒绝：{ $detail }
err-drive-local-io = 读取本地文件出错：{ $detail }
err-auth-revoked = 账户访问权限已被撤销；请重新登录
err-auth-network = 与 Google 通信时网络出错：{ $detail }
err-auth-server = 登录服务器返回了 { $detail }
err-auth-timeout = 登录未及时完成
err-auth-denied = 账户访问被拒绝
err-auth-org-blocked = 你的组织不允许此账户使用此应用
err-auth-disabled = 该账户已被停用
err-auth-callback = 无法在此计算机上打开登录回调：{ $detail }
err-cache-offline = 当前离线，且此部分尚未下载
err-cache-disk-full = 没有足够的可用磁盘空间用于缓存
err-item-missing = 该项目不存在
err-cache-file = 缓存文件错误：{ $detail }
err-engine-local-io = 本地文件错误：{ $detail }
err-engine-not-indexed = 该账户尚未建立索引
err-engine-local-edits = 该文件有尚未上传的本地更改
err-engine-not-uploaded = 该文件尚未上传到 Google Drive
err-engine-drive-pending = 该共享云端硬盘中有尚未上传的文件
err-engine-empty-name = 共享云端硬盘名称为空
err-engine-cross-drive = API 不支持在“我的云端硬盘”和共享云端硬盘之间移动文件夹
err-folder-parent-missing = 父文件夹在云端硬盘中尚不存在
err-folder-symlink = 路径经过了符号链接
err-folder-held = 上传已暂缓：文件中存在可疑活动
err-keyring = 系统密钥环错误：{ $detail }
err-keyring-creds = 存储的凭据无法读取：{ $detail }
err-thumb-invalid = 图片无效：{ $detail }
err-thumb-write = 无法写入 PNG：{ $detail }
err-store-db = 数据库错误：{ $detail }
err-store-value = 数据库中的值无效：{ $detail }
err-locale-download = 无法从项目仓库下载语言 { $locale }
