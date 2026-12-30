# 窗口界面（gdl-ui）的文本，由 i18n.js 格式化。

service-unavailable = 服务未响应。正在重试…
screen-not-ready = 此界面仍在构建中。
action-close = 关闭

about-name = gdrive-desktop-linux
about-version = 版本 { $version }
about-license = 自由软件，根据 GPL-3.0 许可证发布。
about-unofficial = 非官方 Google Drive 客户端：本项目与 Google 无关联，也不受 Google 认可。
about-third-party = 第三方软件（{ $count }）
about-license-file = 软件包中的许可证文件
about-project = 项目页面：{ $url }
about-update-available = 版本 { $version } 已可用
about-update-now = 立即更新
about-update-release = 看看新内容
about-update-downloading = 正在下载版本 { $version }…
about-update-password = 输入管理员密码以安装版本 { $version }。
about-update-installing = 正在安装版本 { $version }… 应用会自动重启。

action-pause = 暂停
action-resume = 恢复

header-signed-out = 你尚未登录
header-starting = 正在连接你的账户…
header-indexing = 首次读取你的云端硬盘…（已读取 { $indexed } 个项目）
header-synced = 同步完成
header-error = 同步未完成
header-syncing = { $count ->
    [one] 正在同步 1 个项目
   *[other] 正在同步 { $count } 个项目
}
header-offline = 无网络连接
header-quota-full = 存储空间已满
header-needs-sign-in = 请重新登录账户
header-paused = 同步已暂停
header-last-sync-now = 上次同步不到一分钟前
header-last-sync = 上次同步于 { $ago }
header-never-synced = 尚未同步
header-remaining = 还剩约 { $time }
header-error-detail = { $count ->
    [one] 1 个项目无法同步
   *[other] { $count } 个项目无法同步
}
header-offline-detail = 网络恢复后将上传更改
header-quota-detail = 释放云端硬盘存储空间以继续同步

showing = 显示第 { $from }–{ $to } 项，共 { $total } 项

action-cancel = 取消
action-retry = 重试
sign-in = 登录
search-placeholder = 在 Google Drive 中搜索
account-menu = 账户
more-options = 更多选项

view-start = 首页
view-activity = 同步活动
view-history = 历史记录
view-folders = 已连接的文件夹
view-offline = 离线文件
view-shared = 与我共享
view-notifications = 通知
view-links = 快捷链接
view-cloud = 云端浏览器
cloud-title = 云端浏览器
cloud-new = 新建
cloud-recent = 最近
cloud-root = 位置
cloud-refresh = 刷新
cloud-filter = 筛选此文件夹
cloud-empty = 此文件夹为空。
cloud-no-match = 没有与“{ $query }”匹配的文件。
cloud-folder = 文件夹
cloud-shared-by = 由 { $owner } 共享
cloud-new-folder = 新建文件夹
cloud-new-document = Google 文档
cloud-new-spreadsheet = Google 表格
cloud-new-presentation = Google 幻灯片
cloud-created = 已在 Google Drive 中创建
cloud-open-folder = 打开文件夹
cloud-delete = 移到回收站
cloud-delete-title = 移到 Google Drive 回收站？
cloud-delete-body = “{ $name }”将移到 Google Drive 回收站。你可以从 Google Drive 网页版恢复它。
cloud-deleted = 已移到 Google Drive 回收站

sidebar-collapse = 折叠边栏
sidebar-expand = 展开边栏
activity-filter-all = 全部
activity-filter-synced = 已同步
activity-filter-deleted = 已删除

nav-label = 分区
pref-nav-errors = 错误列表
row-folder-unavailable = 包含此文件的文件夹已不可用。

home-signed-out = 登录后即可查看文件并跟踪同步。
home-starting = 正在连接你的账户。只需几秒钟。
home-indexing = 首次读取你的云端硬盘…（已读取 { $indexed } 个项目）。这可能需要几分钟。

card-attention = 需要处理
card-attention-none = 目前没有需要处理的事项。
card-attention-errors = { $count ->
    [one] 1 个项目无法同步。
   *[other] { $count } 个项目无法同步。
}
card-attention-open = 查看错误列表
suspicious-title = 你的文件中有可疑活动
suspicious-text = 大量文件的更改方式类似病毒加密文件。此账户的上传已暂停；之前的版本仍在云端硬盘中。
suspicious-review = 检查
suspicious-recognize = 我认识此活动
suspicious-allow = 允许同步
card-offline = 可离线使用的文件
card-offline-text = { $count ->
    [0] 没有离线项目
    [one] 1 个离线项目（{ $size }）
   *[other] { $count } 个离线项目（{ $size }）
}
card-offline-open = 查看离线文件
card-folders = 已连接的文件夹
card-folders-none = 此计算机上没有正在同步的文件夹。
card-folders-text = { $count ->
    [one] 1 个文件夹正在同步。
   *[other] { $count } 个文件夹正在同步。
}
card-folders-attention = { $count ->
    [one] 1 个文件夹需要处理。
   *[other] { $count } 个文件夹需要处理。
}
card-folders-open = 查看文件夹
card-drives = 共享云端硬盘
card-drives-none = 你不是任何共享云端硬盘的成员。
card-drives-text = { $count ->
    [one] 1 个共享云端硬盘
   *[other] { $count } 个共享云端硬盘
}
card-drives-off = { $off ->
    [one] { $count } 个共享云端硬盘（1 个已关闭）
   *[other] { $count } 个共享云端硬盘（{ $off } 个已关闭）
}
card-drives-open = 查看云端硬盘
view-drives = 共享云端硬盘
drives-empty = 你不是任何共享云端硬盘的成员。请创建一个，或请求他人将你添加进去。
drives-off = 已关闭
drives-open-folder = 在文件夹中打开
card-shared = 与我共享
card-shared-text = { $count ->
    [0] 没有人与你共享文件
    [one] 1 个项目与你共享
   *[other] { $count } 个项目与你共享
}
card-shared-open = 查看共享项目
card-sync = 同步状态
card-sync-open = 查看活动
card-gemini = Gemini
card-gemini-text = 在网页上与 Gemini 聊聊你的云端硬盘文件。
card-gemini-open = 打开 Gemini

activity-empty = 尚无同步活动。
activity-upload-paused = 已暂停
activity-upload-queued = 等待上传
activity-uploading = 正在上传
activity-uploading-percent = 正在上传（{ $percent }%）
activity-uploaded = 已上传
activity-upload-canceling = 正在取消上传
activity-upload-canceled = 上传已取消
activity-upload-failed = 上传失败
activity-downloading = 正在下载
activity-downloaded = 已下载
activity-trashing = 正在移至回收站
activity-trashed = 在回收站中
activity-restoring = 正在恢复
activity-restored = 已恢复
history-text = 此账户最近 50 个已同步文件和最近 50 个已删除文件。
history-tab-synced = 已同步
history-tab-deleted = 已删除
history-empty-synced = 尚无已同步文件。
history-empty-deleted = 尚无已删除文件。
history-action-uploaded = 已上传到云端硬盘
history-action-downloaded = 已从云端硬盘下载
history-action-drive-trash = 已移至云端硬盘回收站
history-action-computer-trash = 已移至计算机回收站
column-name = 名称
column-size = 大小
column-date = 日期
column-status = 状态
page-size = 每页项目数
page-previous = 上一页
page-next = 下一页
row-menu = 项目操作
row-open-folder = 在文件管理器中打开
row-open-web = 在网页上打开
row-share = 共享
row-copy-link = 复制链接
row-cancel-upload = 取消上传
link-copied = 已复制链接
upload-canceled = 上传已取消。本地版本位于“已取消的上传”中。
upload-finished-first = 上传在取消前已完成。
upload-in-use = 文件仍在其他程序中打开。请关闭它后重试。

offline-empty = 没有可离线使用的文件。
offline-manage = 管理离线文件

shared-empty = 尚未与你共享任何内容。
shared-by = { $owner } · { $date }
shared-add-shortcut = 添加云端硬盘快捷方式
shortcut-title = 添加云端硬盘快捷方式
shortcut-text = 选择快捷方式放置的文件夹。项目保留在原位置；快捷方式仅指向它。
shortcut-places = 位置
shortcut-no-subfolders = 此文件夹没有子文件夹。
shortcut-no-places = 此账户没有可用于创建快捷方式的文件夹。
shortcut-add = 添加快捷方式
shortcut-missing = 没有可用于创建快捷方式的项目。

notifications-empty = 没有通知。
notification-mute = 不再显示
notification-muted = 此类通知将不再显示。你可以在“通知首选项”中重新开启。
notification-dismiss = 忽略

link-drive-web = Google Drive 网页版
link-faq = 常见问题
link-help = 帮助
link-privacy = 隐私权政策
link-terms = 使用条款

account-usage = 已使用 { $used }，共 { $total }
account-usage-unlimited = 已使用 { $used }
account-disconnect = 断开账户
account-add = 添加其他账户
account-sign-in-again = 重新登录
account-needs-sign-in = 需要重新登录
account-disconnect-all = 断开所有账户
disconnect-all-title = 要断开所有账户吗？
disconnect-all-body = 所有账户（{ $count } 个）将与此计算机断开连接。
disconnect-all-done = 账户已断开连接
onboarding-resume-title = 重新登录账户
onboarding-resume-text = { $account } 的登录已过期。请使用同一账户重新登录：此计算机上的文件会保留，重新登录后，排队中的内容会继续处理。
onboarding-step-add = 添加账户
onboarding-step-resume = 重新登录
onboarding-add-title = 添加另一个 Google 账户
onboarding-add-text = 浏览器将打开 Google 登录页面。请使用另一个账户登录：它会拥有单独的文件夹，两个账户同时同步。第一个账户的 Client ID 会被复用。
onboarding-login-failed-already-connected = 此账户已连接。
onboarding-login-failed-other-account = 你登录了其他账户。请使用需要重新登录的账户进行登录。
onboarding-login-failed-too-many-accounts = 已达到 4 个账户的上限。请先断开一个账户，再添加其他账户。
onboarding-login-failed-add-account-disabled = 你的管理员不允许添加其他账户。
onboarding-login-failed-blocked-by-organization = 该账户所属组织不允许将此账户用于此应用。请联系管理员或改用其他账户登录。
onboarding-login-failed-account-disabled = 该账户已被停用。请向 Google 检查该账户，或改用其他账户登录。
onboarding-login-failed-timeout = 登录未及时完成。请重试。
onboarding-login-failed-access-denied = 不允许访问该账户。要使用此应用，请在浏览器中允许访问。
onboarding-login-failed-offline = 无网络连接。请检查连接后重试。
onboarding-login-failed-missing-refresh-token = Google 未授予该账户的持续访问权限。请在 Google 账户设置中移除本应用的访问权限，然后重新登录。
onboarding-login-failed-failed = 登录失败。请重试。
onboarding-slow-title = 登录耗时过长？
onboarding-slow-text = 如果 Google 页面已关闭或显示错误，请生成新链接后重试。
onboarding-regenerate-link = 重新生成链接
storage-manage = 管理存储空间
storage-title = 存储空间
storage-quota-title = 存储空间使用情况
storage-quota-summary = 已使用 { $used }，共 { $total }
storage-quota-unlimited = 已使用 { $used } · 存储空间无限制
storage-quota-bar = 存储空间使用明细
storage-drive = 云端硬盘文件
storage-trash = 回收站
storage-other = 其他 Google 服务
storage-free = 可用空间
storage-loading = 正在加载…
storage-loading-slow = 这比平时耗时更长…
storage-load-failed = 无法加载存储空间数据。
storage-trash-count = { $count ->
    [one] 1 个项目
   *[other] { $count } 个项目
}
storage-trash-empty = 回收站为空。
storage-trash-hint = 我的云端硬盘回收站中的项目。共享云端硬盘的回收站需在 Google Drive 网页版中单独管理。
storage-empty-trash = 清空回收站
storage-emptying = 正在清空回收站…
storage-trash-restore = 恢复
storage-trash-delete = 永久删除
storage-trash-restored = 已恢复到云端硬盘
storage-trash-deleted = 已永久删除
storage-trash-emptied = 回收站已清空
storage-delete-title = 永久删除？
storage-delete-body = “{ $name }”（{ $size }）将被永久删除。此操作无法撤销。
storage-empty-title = 清空回收站？
storage-empty-body = 回收站中的所有内容将被永久删除。此操作无法撤销。
storage-confirm-label = 确认码
storage-confirm-hint = 输入代码 { $code } 以确认。
storage-heavy-title = 最大的文件
storage-heavy-text = 你的云端硬盘中最大的文件。预览使用 Google 生成的缩略图，不会下载整个文件。
storage-heavy-load = 显示最大的文件
storage-heavy-empty = 没有可显示的文件。
storage-heavy-open = 在云端硬盘中打开
storage-preview = 预览
storage-preview-loading = 正在加载预览…
storage-preview-unavailable = 此文件没有可用的预览。

more-errors = { $count ->
    [0] 错误列表
   *[other] 错误列表（{ $count }）
}
more-notification-settings = 通知首选项
more-shared-drives = 管理共享云端硬盘
more-reset = 重置首选项
more-preferences = 首选项
more-about = 关于
more-quit = 退出

reset-title = 要重置首选项吗？
reset-body = 你在首选项中所做的所有更改都将恢复为默认值。管理员定义的设置仍然有效。
reset-confirm = 重置
reset-done = 首选项已重置
more-feedback = 发送反馈
more-diagnostics = 生成诊断信息
more-verbose-on = 开启详细日志记录
more-verbose-off = 关闭详细日志记录
more-reset-local = 重置本地数据
diagnostics-done = 诊断包已保存。已打开其所在文件夹。
verbose-on-done = 详细日志记录已开启 24 小时
verbose-off-done = 详细日志记录已关闭
reset-local-title = 要重置本地数据吗？
reset-local-body = 应用会删除它在此计算机上保存的关于账户 { $account } 的内容，并重新读取云端硬盘。离线文件将重新下载。你在云端硬盘和计算机文件夹中的文件不会改变。
reset-local-done = 本地数据已重置。正在重新读取云端硬盘。

quit-title = 要退出 Google Drive 吗？
quit-body = { $count ->
    [one] 仍有 1 个项目等待同步。下次打开应用时会进行同步。
   *[other] 仍有 { $count } 个项目等待同步。下次打开应用时会进行同步。
}

disconnect-title = 要断开账户吗？
disconnect-body = 账户 { $account } 将与此计算机断开连接。
disconnect-offline-warning = 此账户的离线文件和缓存将从此计算机中移除。
disconnect-pending = { $count ->
    [one] 1 个文件尚未同步。应如何处理它？
   *[other] { $count } 个文件尚未同步。应如何处理它们？
}
disconnect-finish = 完成同步后断开连接
disconnect-move = { $count ->
    [one] 将未同步的文件移至文件夹
   *[other] 将 { $count } 个未同步的文件移至文件夹
}
disconnect-discard = { $count ->
    [one] 删除未同步的文件
   *[other] 删除 { $count } 个未同步的文件
}
disconnect-discard-sure = 我了解这些文件将丢失
lost-found-pick-folder = 选择要将失物招领移动到的文件夹
lost-found-moved = { $count ->
    [one] 已移动 1 个项目。
   *[other] 已移动 { $count } 个项目。
}
disconnect-pick-folder = 选择放置未同步文件的文件夹
disconnect-progress = 正在断开连接…
disconnect-finishing = 正在完成同步。上次上传完成后将断开账户连接。
disconnect-done = 账户已断开连接

# 首次运行
onboarding-steps = 步骤
onboarding-step-setup = 创建 Client ID
onboarding-setup-title = 在 Google Cloud 中创建 Client ID
onboarding-setup-text = 此版本的应用没有自带的 Google 登录：你需要自行创建，且无需费用。大约需要 10 分钟，只需执行一次。请按顺序完成以下步骤；每个按钮都会在浏览器中打开对应页面。已经有 Client ID？请点击“继续”。
onboarding-setup-open = 在 Google Cloud 中打开
onboarding-setup-copy = 复制
onboarding-setup-copied = 已复制
onboarding-setup-project-title = 创建项目
onboarding-setup-project-text = 使用你将在应用中使用的 Google 账户登录。为项目命名（例如 Linux 上的 Drive），然后点击“创建”。在接下来的步骤中，请检查页面顶部是否已选中该项目。
onboarding-setup-drive-api-title = 启用 Google Drive API
onboarding-setup-drive-api-text = 在 Google Drive API 页面上，点击“启用”。没有它，应用将无法查看你的文件。
onboarding-setup-branding-title = 设置同意屏幕
onboarding-setup-branding-text = 点击“开始使用”，填写应用名称（例如 Linux 上的 Drive）和支持邮箱。在“受众”下，选择“外部”；输入联系邮箱，接受政策并点击“创建”。然后，在“品牌推广”页面：不要上传徽标（上传徽标后，Google 会要求进行漫长的验证；如果你已上传，请点击“移除”）。在“应用域名”下，粘贴下面的主页、隐私权政策和使用条款；在“已获授权的域名”下，点击“添加域名”并粘贴域名。点击页面底部的“保存”。如果不填写这些字段，Google 将不允许你发布应用（第 5 步）。
onboarding-setup-field-homepage = 主页
onboarding-setup-field-privacy = 隐私权政策
onboarding-setup-field-terms = 服务条款
onboarding-setup-field-domain = 已获授权的域名
onboarding-setup-scopes-title = 选择权限
onboarding-setup-scopes-text = 在“数据访问”中，点击“添加或移除范围”。在面板底部“手动添加范围”框中，粘贴下面的三个范围（以逗号分隔），点击“添加到表格”，并确认这三个范围均已选中。点击“更新”，然后返回页面底部点击“保存”；如果不保存，将不会保存任何内容。最后，“电子邮件”和“openid”会显示在“非敏感范围”下，“drive”会显示在“受限范围”下。
onboarding-setup-audience-title = 发布应用
onboarding-setup-audience-text = 在“受众”中，点击“发布应用”，然后点击“确认”。如果你看到“要发布应用，请完成品牌推广页面上的设置”，请返回第 3 步填写“应用域名”字段。发布后，Google 会显示“你的应用需要接受验证”：你可以忽略它，应用无需验证即可使用（最多 100 个账户）。不要让它保持“测试”状态：在该状态下，Google 每 7 天会让你退出登录一次，且只有添加在“测试用户”中的账户才能登录。
onboarding-setup-client-title = 创建凭据
onboarding-setup-client-text = 在“应用类型”下选择“桌面应用”，为其命名并点击“创建”。复制 Client ID 和 Client secret，并在下一步中粘贴。请只将它们保存在应用中：不要发送给任何人。
onboarding-trouble-title = 常见问题
onboarding-trouble-publish-blocked = “要发布应用，请完成品牌推广页面上的设置”
onboarding-trouble-publish-blocked-fix = 缺少主页、隐私权政策或已获授权的域名，或者上传了徽标。请在第 3 步中填写这些内容并移除徽标，点击“保存”后再次尝试发布。
onboarding-trouble-access-denied = “access_denied”
onboarding-trouble-access-denied-fix = 你点击了“取消”，或者应用仍处于“测试”状态且你的账户不在“测试用户”中。请发布应用（第 5 步），或在“受众”→“测试用户”中添加你的账户后重试。
onboarding-trouble-redirect-mismatch = “redirect_uri_mismatch”
onboarding-trouble-redirect-mismatch-fix = 该凭据不是桌面应用类型。请新建一个（第 6 步）。
onboarding-trouble-weekly-logout = 一周后登录失效
onboarding-trouble-weekly-logout-fix = 应用仍处于“测试”状态。请发布应用（第 5 步）并重新登录。
onboarding-trouble-api-disabled = “Google Drive API has not been used in project…”
onboarding-trouble-api-disabled-fix = 项目中未启用 Drive API（第 2 步）。
onboarding-waiting-unverified = 如果你看到“Google 尚未验证此应用”，请点击“高级”，然后点击“前往该应用”：出现警告是因为此应用由你创建且未经 Google 审核。你的数据只会在此计算机与 Google 之间传输。
onboarding-step-sign-in = 登录
onboarding-step-waiting = 浏览器登录
onboarding-step-intro = 了解此应用
onboarding-step-files = 你的文件
onboarding-step-offline = 离线使用
onboarding-step-folders = 计算机文件夹
onboarding-folders-title = 同步此计算机上的文件夹
onboarding-folders-text = 你勾选的文件夹会进入 Google Drive 中的“计算机”，并且更改会双向同步。
onboarding-folders-none = 未找到任何常用文件夹（桌面、文档、图片、视频）。
onboarding-folders-later = 你可以稍后在“首选项”>“我的计算机”中选择其他文件夹。
onboarding-excluded-title = 不同步的子文件夹
onboarding-excluded-text = 如果你不希望某个子文件夹进入 Google Drive，请在继续前选择它。它会完整保留在此计算机上，不会被上传。
onboarding-excluded-empty = 没有被排除的子文件夹。
onboarding-excluded-add = 添加排除的文件夹
onboarding-skip = 跳过
onboarding-back = 返回
onboarding-continue = 继续
onboarding-finish = 完成
onboarding-sign-in-title = 使用你的 Google 账户登录
onboarding-sign-in-text = 粘贴你在上一步创建的 Client ID 和 Client secret。还没有？请点击“返回”并按指南操作。
onboarding-client-guide = 在项目网站上打开完整指南
onboarding-client-id = Client ID
onboarding-client-secret = Client secret
onboarding-client-note = 两者都会与你的登录信息一起保存在系统密钥环中。
onboarding-create-account = 创建 Google 账户
onboarding-missing-client = 填写 Client ID 和 Client secret 以继续。
onboarding-login-failed = 登录失败：{ $error }
onboarding-waiting-title = 在浏览器中完成登录
onboarding-waiting-text = 浏览器已打开 Google 登录页面。请登录并允许访问；此窗口会自动继续。该请求有效期为 5 分钟。
onboarding-indexing-title = 首次读取你的云端硬盘
onboarding-indexing-text = 登录成功。应用正在读取你云端硬盘中的文件；如果文件很多，可能需要几分钟。（目前已读取 { $count } 个项目）
onboarding-waiting-other = 浏览器没有打开，或者想使用其他浏览器？生成链接并粘贴到任意位置。
onboarding-generate-link = 生成链接
onboarding-link-copied = 已复制链接
onboarding-intro-title = 你的云端硬盘，就在你的计算机上
onboarding-intro-stream-title = 文件随用随取
onboarding-intro-stream-text = 所有内容都会显示在文件夹中，但只有你打开的内容才会占用空间。
onboarding-intro-sync-title = 始终保持最新
onboarding-intro-sync-text = 你在这里所做的更改会传到云端硬盘，云端硬盘中的更改也会显示在这里。
onboarding-intro-offline-title = 也可以离线使用
onboarding-intro-offline-text = 把你经常需要使用的文件保存在此计算机上。
onboarding-files-title = 在 Dolphin 中查看你的文件
onboarding-files-text = Google Drive 是位于 { $path } 的文件夹。在 Dolphin 中打开它，像使用其他文件夹一样使用它。
onboarding-open-folder = 打开文件夹
onboarding-offline-title = 可离线使用的文件
onboarding-offline-text = 要在没有网络时使用文件或文件夹，请在终端中运行：
onboarding-offline-command = gdrive-desktop-linux pin <path>
onboarding-offline-list = 离线项目列在主窗口的“离线文件”下。

# 首选项
pref-tab-computer = 我的计算机
pref-tab-drive = Google Drive
pref-tab-settings = 设置
pref-computer-empty = 此计算机上没有文件夹备份到 Google Drive。
pref-suggested-folders = 建议：你尚未同步的文件夹
pref-suggested-add = 添加
pref-add-folder = 添加文件夹
pref-computer-text = 你在此处选择的文件夹会进入 Google Drive 中的“计算机”，并且更改会双向同步。
pref-excluded-folders = 排除的文件夹
pref-excluded-folders-text = 选择已同步文件夹中不应上传到 Google Drive 的子文件夹。如果某个被排除的文件夹已在云端硬盘中，它将被移至云端硬盘回收站。
pref-add-excluded-folder = 添加排除的文件夹
pref-excluded-empty = 没有排除的文件夹。
pref-excluded-remove = 移除
pref-excluded-added = 已将“{ $name }”添加到排除的文件夹
pref-excluded-removed = 已从排除的文件夹中移除“{ $name }”
pref-ignore-rules = 忽略规则
pref-ignore-rules-text = 类似 .gitignore 的模式，每行一个，使文件和文件夹不参与同步，且不会删除任何一侧的内容。被忽略的项目永远不会被上传、下载或删除。
pref-ignore-rules-hint = `*` 和 `?` 匹配名称中的字符；`**` 跨越文件夹；末尾的 `/` 表示文件夹；`!` 重新包含；`#` 开始注释。
pref-ignore-preset = 添加常见生成文件夹
pref-devices = USB 设备和存储卡
pref-ask-devices = 连接设备时询问是否备份
pref-devices-empty = 未连接设备。
pref-device-always = 每次连接时都备份
pref-device-ignored = 已忽略
pref-device-busy = 正在备份…
pref-device-backup = 备份
pref-device-ignore = 忽略此设备
pref-device-forget = 移除
device-backup-title = 要备份“{ $name }”吗？
device-backup-text = 设备中的文件会进入 Google Drive 中的“计算机”。设备上的任何内容都不会被删除。
device-backup-remember = 每次连接此设备时都备份
device-backup-started = 正在备份“{ $name }”
folder-open = 打开文件夹
folder-relocate = 选择新位置
folder-stop = 停止同步
folder-stop-title = 要停止同步“{ $name }”吗？
folder-stop-body = 文件会保留在此计算机和 Google Drive 中；仅停止同步更改。
folder-stopped = 文件夹“{ $name }”已不再同步。
folder-state-stopped-missing = 已停止：找不到该文件夹。
folder-state-stopped-no-permission = 已停止：没有读取该文件夹的权限。
folder-state-stopped-moved = 已停止：该文件夹已被移动。
folder-state-paused = 已暂停：恢复前不会同步。
folder-state-confirm-deletes = { $count ->
    [one] 等待你确认将 1 个项目移至回收站。
   *[other] 等待你确认将 { $count } 个项目移至回收站。
}
folder-confirm-deletes = 移至回收站
folder-confirm-keep = 保留在云端硬盘
folder-confirm-pause = 暂停
folder-config-title = 添加文件夹
folder-config-account = 账户
folder-config-summary = { $files ->
    [one] 1 个文件，{ $size }
   *[other] { $files } 个文件，{ $size }
}
folder-config-sync = 与 Google Drive 同步
folder-config-merge = 与“计算机”中已有的同名文件夹合并
folder-config-destination = Drive 文件夹
folder-config-computers = 计算机（备份）
folder-config-pick-destination = 在 Drive 中选择其他文件夹
folder-config-destination-none = 未选择文件夹
folder-config-network = 网络文件夹（NAS）：每 6 小时比较一次，不实时监视更改。
folder-config-selected = 已选文件夹：{ $path }
folder-config-use-destination = 使用此文件夹
folder-config-direction = 同步方向
direction-two-way = 双向
direction-upload-only = 仅上传（备份）
direction-download-only = 仅下载
folder-direction-changed = “{ $name }”：方向已更改为 { $direction }
folder-delete-policy = 在计算机上删除时
delete-policy-trash = 移至云端硬盘回收站
delete-policy-keep = 保留在云端硬盘
folder-delete-policy-changed = “{ $name }”：{ $policy }
folder-pause = 暂停同步
folder-resume = 恢复同步
folder-paused = 文件夹“{ $name }”已暂停。
folder-resumed = 文件夹“{ $name }”已恢复同步。
folder-config-done = 完成
folder-added = 文件夹“{ $name }”正在同步。
folder-refused-missing = 该文件夹不存在。
folder-refused-unreadable = 无法读取该文件夹。
folder-refused-nested = 此文件夹已在某个同步文件夹或 Google Drive 文件夹内。
folder-refused-contains = 此文件夹包含某个同步文件夹或 Google Drive 文件夹。
folder-refused-network = 网络文件夹无法同步。
folder-refused-folders-disabled = 你的管理员已关闭从此计算机同步文件夹的功能。
folder-refused-devices-disabled = 你的管理员已关闭设备备份功能。
folder-refused-mirror-disabled = 你的管理员已关闭“我的云端硬盘”镜像功能。
folder-refused-mirror-pending = 镜像中的文件仍在上传。请等待上传完成后再试。
folder-refused-moving = 此文件夹仍在移动中。请稍后再试。
folder-refused-remote-missing = 找不到该 Drive 文件夹。
folder-refused-remote-not-folder = 在 Drive 中选择的项目不是文件夹。
folder-refused-remote-root = 请选择“我的云端硬盘”内的文件夹，而不是“我的云端硬盘”本身。
folder-refused-remote-read-only = 该 Drive 文件夹为只读；请选择“仅下载”。
folder-refused-remote-paired = 该 Drive 文件夹已与此计算机上的另一个文件夹同步。
pref-mirror-name = 我的云端硬盘
mirror-config-title = 镜像文件
mirror-config-text = “我的云端硬盘”的副本会保留在此计算机上的此文件夹中，即使没有网络也可用。共享云端硬盘仍保留在 Google Drive 文件夹中。
mirror-config-folder = “我的云端硬盘”文件夹
mirror-config-pick = 选择文件夹
mirror-config-summary = 将下载 { $size }；磁盘剩余 { $free }。
mirror-no-space = 空间不足。
mirror-config-pending = { $count ->
    [one] 1 个项目尚未上传，并会继续上传。
   *[other] { $count } 个项目尚未上传，并会继续上传。
}
mirror-config-done = 镜像
mirror-on = “我的云端硬盘”正在此计算机上镜像。
stream-config-title = 流式文件
stream-config-text = 文件会回到云端，文件夹 { $path } 将停止同步。
stream-config-remove = 将旧文件夹移至回收站
stream-config-done = 流式传输
stream-on = “我的云端硬盘”文件已回到云端。
pref-drive-mode = “我的云端硬盘”在此计算机上的存在方式
pref-stream = 流式文件
pref-stream-text = 文件保留在云端，打开时再下载。占用磁盘空间很少。
pref-mirror = 镜像文件
pref-mirror-text = 一份完整副本保留在此计算机上，另一份保留在云端。
pref-drive-folder = Google Drive 文件夹
pref-open-folder = 打开文件夹
pref-shared-drives = 管理共享云端硬盘
pref-section-location = 文件位置
pref-mount = 流式传输位置
pref-sidebar = 在文件管理器的“位置”中显示
pref-section-cache = 缓存
pref-cache-path = 缓存文件夹
pref-change = 更改
pref-reset = 重置
pref-pick-folder = 选择文件夹
pref-default = 默认
pref-cache-limit = 缓存上限 (GB)
pref-cache-limit-hint = 留空：由应用决定。范围为 1 到 { $max } GB。
pref-cache-storage = 查看缓存存储
pref-section-docs = Google 文档
pref-docs-conversion = Google 文档转换
pref-docs-off = 已禁用（在浏览器中打开 Google 文档）
pref-docs-office = Microsoft Office（.docx、.xlsx、.pptx）
pref-docs-opendocument = OpenDocument（.odt、.ods、.odp）
pref-docs-hint = 在同步文件夹中，Google 文档、表格和幻灯片会保存为可编辑文件；本地修改会转换回 Google 格式。更改格式时，未修改的副本会移到本地回收站，已修改的副本会保留为单独文件。
pref-section-system = 系统
pref-autostart = 登录时启动应用
pref-metered = 在按流量计费的连接上暂停同步
pref-theme = 主题
pref-theme-system = 跟随系统
pref-theme-light = 浅色
pref-language = 语言
pref-language-auto = 自动（系统语言）
pref-section-network = 网络
pref-proxy = 代理
pref-proxy-auto = 自动检测（从系统）
pref-proxy-direct = 直接连接
pref-proxy-manual = 手动
pref-proxy-server = 代理地址
pref-bandwidth-rx = 限制下载 (KB/s)
pref-bandwidth-tx = 限制上传 (KB/s)
pref-section-lan = 局域网
pref-lan-download = 从此局域网中的其他计算机下载文件
pref-lan-sharing = 将我缓存的文件共享给此局域网中的其他计算机
pref-lan-text = 只有此网络中登录同一账号的计算机才能连接；传输经过身份验证并加密。
lan-peers = { $count ->
    [one] 1 台已连接的计算机
   *[other] { $count } 台已连接的计算机
}
lan-peers-none = 还没有已连接的计算机。
lan-downloaded = 从其他计算机下载：{ $size }
lan-served = 与其他计算机共享：{ $size }
lan-refresh = 刷新
lan-regenerate = 重新生成密钥
lan-regenerate-title = 重新生成局域网密钥？
lan-regenerate-text = 将为已连接的账户创建新密钥。其他计算机会在一分钟内自动获取；在此期间，它们无法相互下载文件。
lan-regenerated = 局域网密钥已重新生成
pref-section-other = 其他
pref-hotkey = 搜索快捷键
pref-hotkey-hint = 点击输入框并按下组合键。
pref-error-reports = 自动发送错误报告
pref-error-reports-hint = 崩溃后，应用会提供在浏览器中打开已填好的报告，其中不含令牌或电子邮箱；报告由你自行发送。
pref-account = 账户
pref-managed = 由你的管理员管理
pref-pending = 待应用的更改
pref-save = 保存
pref-restart-needed = 部分更改仅在应用重启后生效。
pref-restart-now = 立即重启
pref-saved = 首选项已保存
pref-invalid-cache = 请使用 1 到 { $max } 之间的整数。
pref-invalid-bandwidth = 请使用大于零的整数。
pref-invalid-proxy = 请使用类似 http://server:port 的地址（http、https、socks5 或 socks5h）。

# 通知首选项
notification-settings-title = 通知首选项
notification-settings-text = 选择应用显示哪些通知。严重错误和账户通知始终会显示。
notification-settings-empty = 没有可关闭的通知。

# 快速搜索
search-recent = 最近
search-none = 没有与“{ $query }”匹配的项目。
search-failed = 搜索失败：{ $error }

# 错误列表
errors-title = 同步错误
errors-empty = 没有同步错误。
errors-other-account = { $count ->
    [one] { $email } 中有 1 个错误
   *[other] { $email } 中有 { $count } 个错误
}
errors-switch-account = 切换账户
errors-done = 完成
errors-count = { $count ->
    [one] 1 个项目
   *[other] { $count } 个项目
}
error-category-held = 因可疑活动而暂缓的文件
error-category-held-text = 当你恢复同步或确认该活动后，它们将上传。
error-category-quota = 存储空间已满
error-category-quota-text = 释放 Google Drive 空间或获取更多存储空间：之后上传将恢复。
error-category-upload-limit = 已达到每日上传上限
error-category-upload-limit-text = Google Drive 每天最多接受 750 GB 的上传。上传将于明天恢复。
error-category-download-limit = 已达到下载次数上限
error-category-download-limit-text = 该文件在短时间内被下载次数过多。Google Drive 会在 24 小时内再次允许下载；如果你需要更早获取，请向所有者索取副本。
error-category-folder-too-deep = 文件夹嵌套过深
error-category-folder-too-deep-text = Google Drive 最多允许 100 层文件夹。请将项目移至嵌套较少的文件夹。
error-category-shared-drive-full = 文件夹或共享云端硬盘已满
error-category-shared-drive-full-text = 一个 Google Drive 文件夹最多可容纳 500,000 个项目。请从中移出或删除项目，或改用其他文件夹。
error-category-no-permission = 没有编辑权限
error-category-no-permission-text = 你的版本已保留在失物招领中。
error-category-local-no-permission = 在这台计算机上没有读取权限
error-category-local-no-permission-text = 应用无法读取这些文件；它们会保留在文件夹中。请授予读取权限后重试。
error-category-too-large = 文件过大
error-category-too-large-text = 文件大小超出 Google Drive 接受的范围。
error-category-cloud-missing = 该项目在 Google Drive 中已不存在
error-category-cloud-missing-text = 它已被删除，或不再与你共享。
error-category-local-missing = 该文件在此计算机上已不存在
error-category-local-missing-text = 它在上传前已被删除或移动。
error-category-lost-and-found = 已保留在失物招领中
error-category-lost-and-found-text = 无法上传的本地版本，保留供你查看。
error-category-unknown = 其他错误
error-category-unknown-text = 请重试；如果问题持续出现，请查看每个项目的技术错误。

# 离线文件
offline-title = 离线文件
offline-usage = 磁盘使用情况
offline-usage-offline = 离线
offline-usage-cache = 缓存
offline-usage-free = 可用
offline-state-on = 可离线使用
offline-state-mixed = 部分内容可离线使用
offline-remove = 移除离线访问权限
offline-removed = 已移除离线访问权限
offline-folder-empty = 此文件夹中没有可离线使用的内容。
offline-clear-cache = 清除缓存
offline-cache-cleared = 已释放 { $size }
offline-clear-offline = 清除离线文件
offline-clear-title = 要清除离线文件吗？
offline-clear-body = 它们将不再可离线使用，并会从此计算机中移除。Google Drive 中的任何内容都不会被删除。
offline-clear-confirm = 清除
offline-cleared = 已从此计算机移除离线文件
offline-cache-settings = 缓存设置
offline-refresh = 刷新

uninstall-open = 卸载…
uninstall-title = 要卸载 Google Drive 吗？
uninstall-body = 程序将从此计算机中移除，云端硬盘文件夹也不再出现。你在 Google Drive 云端中的文件不会受到影响。
uninstall-purge = 同时删除此计算机上的数据
uninstall-purge-hint = 已连接的账户、缓存、离线文件、缩略图和首选项。保留在失物招领中的副本会留下。
uninstall-confirm = 卸载
uninstall-progress = 正在卸载… 如果应用来自软件包，系统会要求输入管理员密码。
uninstall-waiting = 正在断开连接前完成待上传内容…
uninstall-done = Google Drive 已卸载
uninstall-done-body = 程序已从此计算机中移除。

share-missing = 请从文件管理器中的 Google Drive 菜单打开此窗口。
share-title = 共享“{ $name }”
share-cannot = 你只能查看谁有访问权限：更改共享设置需要编辑权限。
share-add = 添加成员
share-add-placeholder = 通过电子邮件添加成员
share-role = 角色
share-role-of = { $name } 的角色
share-role-reader = 查看者
share-role-commenter = 评论者
share-role-writer = 编辑者
share-role-owner = 所有者
share-role-remove = 移除访问权限
share-notify = 通过电子邮件通知成员
share-message = 消息（可选）
share-send = 发送
share-invalid = 请检查这些电子邮件地址：{ $emails }
share-added = { $count ->
    [one] 已授予 1 人访问权限
   *[other] 已授予 { $count } 人访问权限
}
share-removed = 已移除访问权限
share-people = 有权访问的人员
share-general = 常规访问权限
share-general-role = 拥有链接者的角色
share-general-restricted = 受限
share-general-restricted-text = 只有拥有访问权限的人才能通过链接打开。
share-general-domain = { $domain }
share-general-domain-text = 位于 { $domain } 的任何拥有链接的人都可以打开它。
share-general-anyone = 拥有链接的任何人均可访问
share-general-anyone-text = 互联网上的任何拥有链接的人都可以打开它。
share-copy-link = 复制链接
share-done = 完成

versions-missing = 请从文件管理器中的 Google Drive 菜单打开此窗口。
versions-title = “{ $name }”的版本
versions-text = 较早版本可能会在 30 天后或达到 100 个版本后被删除，永久保留的版本除外。
versions-none = 此文件没有更早的版本。
versions-failed = 无法获取版本列表。
versions-retry = 重试
versions-current = 当前版本
versions-kept = 永久保留
versions-actions = 版本操作
versions-download = 下载
versions-downloaded = 已保存到 { $path }
versions-restore = 恢复
versions-restore-title = 要恢复此版本吗？
versions-restore-body = 文件将恢复到 { $date } 时的内容。当前版本仍会保留在列表中。
versions-restored = 版本已恢复；它将作为新版本上传
versions-keep = 永久保留
versions-unkeep = 不再永久保留
versions-kept-done = 此版本将被永久保留
versions-unkept-done = 此版本可能日后被删除

shared-drives-title = 共享云端硬盘
shared-drives-text = 选择哪些共享云端硬盘显示在此计算机的“共享云端硬盘”文件夹中。你关闭的共享云端硬盘会从此文件夹中消失并停止同步。
shared-drives-account = 账户
shared-drives-empty = 此账户没有共享云端硬盘。
shared-drives-new = 新建共享云端硬盘
shared-drives-name = 共享云端硬盘名称
shared-drives-create = 创建
shared-drives-created = 已创建共享云端硬盘“{ $name }”
shared-drives-saved = 更改已保存

feedback-title = 发送反馈
feedback-intro = 告诉我们发生了什么或有哪些可以改进。文本会作为项目的 GitHub 议题在浏览器中打开，因此你可以在发送前检查它。
feedback-kind = 类型
feedback-kind-problem = 问题
feedback-kind-idea = 建议
feedback-text = 描述
feedback-placeholder = 描述问题或建议
feedback-include-diagnostics = 包含诊断信息
feedback-public = GitHub 议题是公开的：请勿在其中写入密码或个人数据。
feedback-send = 发送
feedback-attach = 请将此文件附加到该议题：{ $file }。文件刚刚已保存并打开了其所在文件夹；你可以打开它，在附加前检查其中内容。
feedback-cut = 文本过长，已被截断。请在浏览器中完成描述。
onboarding-step-summary = 摘要
onboarding-summary-title = 一切已准备好同步
onboarding-summary-text = 检查你的选择。要更改文件夹，请使用“返回”；其他设置可在“首选项”中更改。
onboarding-summary-account = 账户
onboarding-summary-mode = 我的云端硬盘
onboarding-summary-stream = 流式传输（文件保留在云端）
onboarding-summary-mirror = 镜像（一份副本保留在此计算机上）
onboarding-summary-mount = Google Drive 文件夹
onboarding-summary-folders = 计算机文件夹
onboarding-summary-no-folders = 无
onboarding-summary-excluded = 排除的子文件夹
onboarding-summary-no-excluded = 无
onboarding-take-tour = 开始引导
tour-status-title = 同步状态
tour-status-text = 查看所有内容是否已同步、还有哪些内容需要上传，以及暂停或恢复同步。
tour-search-title = 搜索
tour-search-text = 按名称或内容查找云端硬盘文件。
tour-nav-title = 活动和文件夹
tour-nav-text = 活动、已连接的文件夹、离线文件、共享项目和通知都在这里。
tour-account-title = 你的账户
tour-account-text = 查看存储空间、切换账户或添加其他账户。
tour-more-title = 更多选项
tour-more-text = 首选项、反馈以及应用提供的其他所有功能。
tour-next = 下一步
tour-done = 完成
pref-take-tour = 开始主窗口引导
