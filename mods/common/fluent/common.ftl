## Buttons
button-cancel = 取消
button-retry = 重试
button-back = 返回
button-continue = 继续
button-quit = 退出

## Server Orders
notification-custom-rules = 此地图包含自定义规则。游戏体验可能会发生变化。
notification-map-bots-disabled = 此地图已禁用机器人。
notification-two-humans-required = 此服务器需要至少两名真人玩家才能开始比赛。
notification-unknown-server-command = 未知服务器命令：{ $command }。
notification-admin-start-game = 只有主机能开始游戏。
notification-no-start-until-required-slots-full = 所需栏位未满，无法开始游戏。
notification-no-start-without-players = 没有玩家，游戏无法开始。
notification-insufficient-enabled-spawn-points = 在启用更多出生点之前，无法开始游戏。
notification-malformed-command = 格式错误的 { $command } 命令。
notification-state-unchanged-ready = 标记为准备就绪后无法更改状态。
notification-invalid-faction-selected = 选择的阵营无效：{ $faction }。
notification-state-unchanged-game-started = 游戏开始后无法更改状态（{ $command }）。
notification-requires-host = 只有主机能这么做。
notification-invalid-bot-slot = 无法向已有其他客户端的栏位添加机器人。
notification-invalid-bot-type = 无效的机器人类型。
notification-admin-change-map = 只有主机能更改地图。
notification-player-disconnected = { $player } 已断开连接。
notification-team-player-disconnected = { $player }（队伍 { $team }）已断开连接。
notification-observer-disconnected = { $player }（旁观者）已断开连接。
notification-unknown-map = 服务器上未找到地图。
notification-searching-map = 正在资源中心搜索地图……
notification-admin-change-configuration = 只有主机能更改配置。
notification-changed-map = { $player } 将地图更改为 { $map }。
notification-option-changed = { $player } 将 { $name } 更改为 { $value }。
notification-you-were-kicked = 你已被服务器踢出。
notification-admin-kicked = { $admin } 将 { $player } 踢出了服务器。
notification-kicked = { $player } 已被踢出服务器。
notification-temp-ban = { $admin } 临时封禁 { $player }，禁止其进入服务器。
notification-admin-transfer-admin = 只有管理员可以将管理员权限转交给其他玩家。
notification-admin-move-spectators = 只有主机可以将玩家移至观战者。
notification-empty-slot = 该栏位无人。
notification-move-spectators = { $admin } 将 { $player } 移至旁观者。
notification-nick-changed = { $player } 现在名为 { $name }。
notification-player-dropped = 一名玩家因超时已被断开。
notification-connection-problems = { $player } 出现连接问题。
notification-timeout-dropped = { $player } 因超时被移出。
notification-timeout-dropped-in = { $timeout -> [one] { $player } 将在 { $timeout } 秒后被移出游戏。 *[other] { $player } 将在 { $timeout } 秒后被移出游戏。 }
notification-error-game-started = 游戏已经开始。
notification-requires-password = 服务器需要密码。
notification-incorrect-password = 密码错误。
notification-incompatible-mod = 服务器正在运行不兼容的模组。
notification-incompatible-version = 服务器正在运行不兼容的版本。
notification-incompatible-protocol = 服务器正在运行不兼容的协议。
notification-you-were-banned = 你已被服务器封禁。
notification-you-were-temp-banned = 你已被服务器临时封禁。
notification-game-full = 游戏已满。
notification-new-admin = { $player } 现在是管理员。
notification-option-locked = { $option } 无法更改。
notification-invalid-configuration-command = 无效的配置命令。
notification-admin-option = 只有主机可以设置该选项。
notification-error-number-teams = 无法解析队伍数量：{ $raw }。
notification-admin-kick = 只有主机可以踢出玩家。
notification-kick-self = 主机不能踢出自己。
notification-kick-none = 该栏位无人。
notification-no-kick-game-started = 游戏开始后，只能踢出观战者和已战败玩家。
notification-admin-clear-spawn = 只有管理员可以清除出生点。
notification-spawn-occupied = 你不能与其他玩家占用同一个出生点。
notification-spawn-locked = 该出生点已锁定给其他玩家栏位。
notification-admin-lobby-info = 只有主机可以设置房间信息。
notification-invalid-lobby-info = 发送的房间信息无效。
notification-player-color-terrain = 颜色已调整，以降低与地形的相似度。
notification-player-color-player = 颜色已调整，以降低与其他玩家的相似度。
notification-invalid-player-color = 无法确定有效的玩家颜色。已随机选择颜色。
notification-invalid-error-code = 无法解析错误消息。
notification-master-server-connected = 主服务器通信已建立。
notification-master-server-error = 主服务器通信失败。
notification-game-offline = 游戏尚未在线公布。
notification-no-port-forward = 服务器端口无法从互联网访问。
notification-blacklisted-server-name = 服务器名称包含黑名单词汇。
notification-requires-authentication = 服务器要求玩家拥有 OpenRA 论坛账号。
notification-no-permission-to-join = 你没有加入此服务器的权限。
notification-slot-closed = 主机关闭了你的栏位。

## LobbySettingsNotification
notification-lobby-option = { $name }：{ $value }。

## ServerOrders, UnitOrders
notification-joined = { $player } 已加入游戏。
notification-lobby-disconnected = { $player } 已离开。

## UnitOrders
notification-game-has-started = 游戏已开始。
notification-game-saved = 游戏已保存。
notification-game-paused = 游戏已被 { $player } 暂停。
notification-game-unpaused = 游戏已被 { $player } 取消暂停。

## Server
notification-game-started = 游戏开始。

## PlayerMessageTracker
notification-chat-temp-disabled = { $remaining -> [one] 聊天已禁用。请在 { $remaining } 秒后重试。 *[other] 聊天已禁用。请在 { $remaining } 秒后重试。 }

## VoteKickTracker
notification-unable-to-start-a-vote = 无法发起投票。
notification-insufficient-votes-to-kick = 踢出玩家 { $kickee } 的票数不足。
notification-kick-already-voted = 你已经投过票。
notification-vote-kick-started = 玩家 { $kicker } 发起了踢出玩家 { $kickee } 的投票。
notification-vote-kick-in-progress = { $percentage }% 的玩家投票踢出玩家 { $kickee }。
notification-vote-kick-ended = 投票踢出玩家 { $kickee } 失败。

## ActorEditLogic
label-duplicate-actor-id = Actor ID 重复
label-actor-id = 输入 Actor ID
label-actor-owner = 所有者

## ActorSelectorLogic
label-actor-type = 类型：{ $actorType }

## CommonSelectorLogic
options-common-selector =
        .search-results = 搜索结果
        .all = 全部
        .multiple = 多个
        .none = 无

## SaveMapLogic
label-unpacked-map = 已解包

dialog-save-map-failed =
        .title = 保存地图失败
        .prompt = 详见 debug.log。
        .confirm = 确定

dialog-overwrite-map-failed =
        .title = 警告
        .prompt = 保存将覆盖已存在的地图。
        .confirm = 保存

dialog-overwrite-map-outside-edit =
        .title = 警告
        .prompt = 地图已在编辑器外被修改。保存可能会覆盖进度。
        .confirm = 保存

notification-save-current-map = 已保存当前地图。

## GameInfoLogic
menu-game-info =
        .objectives = 目标
        .briefing = 简报
        .options = 选项
        .debug = 调试
        .chat = 聊天

## GameInfoObjectivesLogic, GameInfoStatsLogic
label-mission-in-progress = 进行中
label-mission-accomplished = 已完成
label-mission-failed = 失败

## GameInfoStatsLogic
label-client-state-disconnected = 已消失
label-mute-player = 屏蔽此玩家
label-unmute-player = 取消屏蔽此玩家
button-kick-player = 踢出此玩家
button-vote-kick-player = 投票踢出此玩家

dialog-kick =
        .title = 踢出 { $player }？
        .prompt = 此玩家将无法重新加入游戏。
        .confirm = 踢出

dialog-vote-kick =
        .title = 投票踢出 { $player }？
        .prompt = 此玩家将无法重新加入游戏。
        .prompt-break-bots = { $bots -> [one] 踢出游戏管理员也会踢出 1 个机器人。 *[other] 踢出游戏管理员也会踢出 { $bots } 个机器人。 }
        .vote-start = 发起投票
        .vote-for = 赞成
        .vote-against = 反对
        .vote-cancel = 弃权

notification-vote-kick-disabled = 此服务器已禁用投票踢人。

## GameTimerLogic
label-paused = 已暂停
label-max-speed = 最大速度
label-replay-speed = { $percentage }% 速度
label-replay-complete = { $percentage }% 完成

## LobbyLogic, InGameChatLogic
label-chat-disabled = 聊天已禁用
label-chat-availability = { $seconds -> [one] 聊天将在 { $seconds } 秒后可用…… *[other] 聊天将在 { $seconds } 秒后可用…… }

## LobbyLogic, ServerListLogic
label-bot-player = AI 玩家

## IngameMenuLogic
menu-ingame =
        .leave = 离开
        .abort = 中止任务
        .restart = 重启
        .surrender = 投降
        .load-game = 载入游戏
        .save-game = 保存游戏
        .music = 音乐
        .settings = 设置
        .return-to-map = 返回地图
        .resume = 继续
        .save-map = 保存地图
        .exit-map = 退出地图编辑器

dialog-leave-mission =
        .title = 离开任务
        .prompt = 离开此游戏并返回菜单？
        .confirm = 离开
        .cancel = 留下

dialog-restart-mission =
        .title = 重启
        .prompt = 确定要重新开始吗？
        .confirm = 重启
        .cancel = 留下

dialog-surrender =
        .title = 投降
        .prompt = 确定要投降吗？
        .confirm = 投降
        .cancel = 留下

dialog-error-max-player =
        .title = 错误：超过最大玩家数
        .prompt = 定义的玩家过多（{ $players }/{ $max }）。
        .confirm = 返回

dialog-exit-map-editor =
        .title = 退出地图编辑器
        .prompt-unsaved = 退出并丢失所有未保存的更改？
        .prompt-deleted = 地图可能已在编辑器外被删除
        .confirm-anyway = 仍然退出
        .confirm = 退出

dialog-play-map-warning =
        .title = 警告
        .prompt = 地图可能已被删除，或包含阻止加载的错误。
        .cancel = 确定

dialog-exit-to-map-editor =
        .title = 离开任务
        .prompt = 离开此游戏并返回编辑器？
        .confirm = 返回编辑器
        .cancel = 留下

## IngamePowerBarLogic
## IngamePowerCounterLogic
label-power-usage = 电力使用：{ $usage }/{ $capacity }
label-infinite-power = 无限

## IngameSiloBarLogic
## IngameCashCounterLogic
label-silo-usage = 矿石储存罐使用：{ $usage }/{ $capacity }

## ObserverShroudSelectorLogic
options-shroud-selector =
        .all-players = 所有玩家
        .disable-shroud = 禁用黑幕
        .other = 其他

## ObserverStatsLogic
options-observer-stats =
        .none = 信息：无
        .basic = 基础
        .economy = 经济
        .production = 生产
        .support-powers = 支援技能
        .combat = 战斗
        .army = 军队
        .earnings-graph = 收入（图表）
        .army-graph = 军队（图表）

## WorldTooltipLogic
label-unrevealed-terrain = 未揭示地形

## DownloadPackageLogic
label-downloading = 正在下载 { $title }
label-fetching-mirror-list = 正在获取镜像列表……
label-downloading-from = 正在从 { $host } 下载 { $received } { $suffix }
label-downloading-from-progress = 正在从 { $host } 下载 { $received } / { $total } { $suffix } ({ $progress }%)
label-unknown-host = 未知主机
label-download-failed = 下载失败
label-verifying-archive = 正在校验压缩包……
label-archive-validation-failed = 压缩包校验失败
label-extracting-archive = 正在解压……
label-extracting-archive-entry = 正在解压 { $entry }
label-archive-extraction-failed = 压缩包解压失败
label-mirror-selection-failed = 在线镜像不可用。请使用原始光盘安装。

## InstallFromSourceLogic
label-detecting-sources = 正在检测驱动器
label-checking-sources = 正在检查来源
label-searching-source-for = 正在搜索 { $title }
label-content-package-installation = 选择要安装的内容包：
label-game-sources = 游戏来源
label-digital-installs = 数字安装
label-game-content-not-found = 未找到游戏内容
label-alternative-content-sources = 请插入或安装以下内容来源之一：
label-installing-content = 正在安装内容
label-copying-filename = 正在复制 { $filename }
label-copying-filename-progress = 正在复制 { $filename }（{ $progress }%）
label-installation-failed = 安装失败
label-check-install-log = 详情请参阅日志目录中的 install.log。
label-extracting-filename = 正在解压 { $filename }
label-extracting-filename-progress = 正在解压 { $filename }（{ $progress }%）

## ModContentLogic
button-manual-install = 手动安装

## KickClientLogic
dialog-kick-client =
        .prompt = 踢出 { $player }？

## KickSpectatorsLogic
dialog-kick-spectators =
        .prompt = { $count -> [one] 你确定要踢出一名观战者吗？ *[other] 你确定要踢出 { $count } 名观战者吗？ }

## LobbyLogic
options-slot-admin =
        .add-bots = 添加
        .remove-bots = 移除
        .configure-bots = 配置机器人
        .teams-count = { $count } 支队伍
        .humans-vs-bots = 人类对机器人
        .free-for-all = 自由混战
        .configure-teams = 配置队伍

## LobbyLogic, InGameChatLogic
button-general-chat = 全部
button-team-chat = 队伍

## LobbyOptionsLogic, MissionBrowserLogic
label-not-available = 不可用

## LobbyUtils
options-lobby-slot =
        .slot = 槽位
        .open = 开放
        .closed = 关闭
        .bots = 机器人
        .bots-disabled = 机器人已禁用

## MapPreviewLogic
label-connecting = 正在连接...
label-downloading-map = 正在下载 { $size } kB
label-downloading-map-progress = 正在下载 { $size } kB（{ $progress }%）
button-retry-install = 重试安装
button-retry-search = 重试搜索
## also MapChooserLogic
label-created-by = 由 { $author } 创建

## SpawnSelectorTooltipLogic
label-disabled-spawn = 禁用出生点
label-available-spawn = 可用出生点

## DisplaySettingsLogic
options-camera =
        .close = 关闭
        .medium = 中
        .far = 远
        .furthest = 最远

options-display-mode =
        .windowed = 窗口化
        .legacy-fullscreen = 全屏（旧版）
        .fullscreen = 全屏

label-video-display-index = 显示器 { $number }

options-status-bars =
        .standard = 标准
        .show-on-damage = 受伤时显示
        .always-show = 始终显示

options-target-lines =
        .automatic = 自动
        .manual = 手动
        .disabled = 已禁用

checkbox-frame-limiter = 启用帧率限制（{ $fps } FPS）

## HotkeysSettingsLogic
label-original-notice = 默认值为“{ $key }”
label-duplicate-notice = 此项已在 { $context } 上下文中用于“{ $key }”
hotkey-context-any = 任意

## InputSettingsLogic
options-mouse-scroll-type =
        .disabled = 已禁用
        .standard = 标准
        .inverted = 反转
        .joystick = 摇杆

## InputSettingsLogic, IntroductionPromptLogic
options-control-scheme =
        .classic = 经典
        .modern = 现代

## SettingsLogic
dialog-settings-save =
        .title = 需要重启
        .prompt = 部分更改将在游戏重启后生效。
        .cancel = 继续

dialog-settings-restart =
        .title = 立即重启？
        .prompt = 部分更改将在游戏重启后生效。现在重启吗？
        .confirm = 立即重启
        .cancel = 稍后重启

dialog-settings-reset =
        .title = 重置 { $panel }
        .prompt = 确定要重置此面板中的所有设置吗？
        .confirm = 重置
        .cancel = 取消

## AssetBrowserLogic
label-all-packages = 全部内容包
label-length-in-seconds = { $length } sec

## ConnectionLogic
label-connecting-to-endpoint = 正在连接到 { $endpoint }...
label-could-not-connect-to-target = 无法连接到 { $target }
label-unknown-error = 未知错误
label-password-required = 需要密码
label-connection-failed = 连接失败
notification-mod-switch-failed = 切换模组失败。

## GameSaveBrowserLogic
dialog-rename-save =
        .title = 重命名存档
        .prompt = 输入新的文件名：
        .confirm = 重命名

dialog-delete-save =
        .title = 删除选中的游戏存档？
        .prompt = 删除“{ $save }”。
        .confirm = 删除

dialog-delete-all-saves =
        .title = 删除所有游戏存档？
        .prompt = { $count -> [one] 删除 { $count } 个存档。 *[other] 删除 { $count } 个存档。 }
        .confirm = 全部删除

notification-save-deletion-failed = 删除存档文件“{ $savePath }”失败。详情请参阅日志。

dialog-overwrite-save =
        .title = 覆盖已保存的游戏？
        .prompt = 覆盖 { $file }？
        .confirm = 覆盖

## MainMenuLogic
label-loading-news = 正在加载新闻
label-news-retrieval-failed = 获取新闻失败：{ $message }
label-news-parsing-failed = 解析新闻失败：{ $message }
label-author-datetime = 由 { $author } 发布于 { $datetime }

## MapChooserLogic
label-all-maps = 所有地图
label-no-matches = 无匹配
label-player-count = { $players -> [one] { $players } 名玩家 *[other] { $players } 名玩家 }
label-map-size-huge = (巨型)
label-map-size-large = (大型)
label-map-size-medium = (中型)
label-map-size-small = (小型)
label-map-searching-count = { $count -> [one] 正在 OpenRA 资源中心搜索 { $count } 张地图... *[other] 正在 OpenRA 资源中心搜索 { $count } 张地图... }
label-map-unavailable-count = { $count -> [one] 在 OpenRA 资源中心未找到 { $count } 张地图 *[other] 在 OpenRA 资源中心未找到 { $count } 张地图 }

notification-map-deletion-failed = 删除地图“{ $map }”失败。详情请查看 debug.log 文件。

dialog-delete-map =
        .title = 删除地图
        .prompt = 删除地图“{ $title }”？
        .confirm = 删除

dialog-delete-all-maps =
        .title = 删除地图
        .prompt = 删除本页所有地图？
        .confirm = 删除

options-order-maps =
        .player-count = 玩家
        .title = 标题
        .date = 日期
        .size = 大小

## MissionBrowserLogic
dialog-no-video =
        .title = 未安装视频
        .prompt = 游戏视频可从模组选择器的“管理内容”菜单安装。
        .cancel = 返回

dialog-cant-play-video =
        .title = 无法播放视频
        .prompt = 视频播放过程中出现问题。
        .cancel = 返回

## MusicPlayerLogic
label-sound-muted = 音频已在设置中静音。
label-no-song-playing = 当前没有播放歌曲

## MuteHotkeyLogic
label-audio-muted = 音频已静音。
label-audio-unmuted = 音频已取消静音。

## PlayerProfileLogic
label-loading-player-profile = 正在加载玩家档案……
label-loading-player-profile-failed = 加载玩家档案失败。

## ProductionTooltipLogic, EncyclopediaLogic
label-requires = 需要 { $prerequisites }。

## ReplayBrowserLogic
label-duration = 时长：{ $time }

options-replay-type =
        .singleplayer = 单人游戏
        .multiplayer = 多人游戏

options-winstate =
        .victory = 胜利
        .defeat = 失败

options-replay-date =
        .today = 今天
        .last-week = 过去 7 天
        .last-fortnight = 过去 14 天
        .last-month = 过去 30 天

options-replay-duration =
        .very-short = 5 分钟以内
        .short = 短（10 分钟）
        .medium = 中（30 分钟）
        .long = 长（60+ 分钟）

dialog-rename-replay =
        .title = 重命名录像
        .prompt = 输入新的文件名：
        .confirm = 重命名

dialog-delete-replay =
        .title = 删除所选录像？
        .prompt = 删除录像 { $replay }？
        .confirm = 删除

dialog-delete-all-replays =
        .title = 删除所有所选录像？
        .prompt = { $count -> [one] 删除 { $count } 个录像。 *[other] 删除 { $count } 个录像。 }
        .confirm = 全部删除

notification-replay-deletion-failed = 删除录像文件“{ $file }”失败。详情请查看 debug.log 文件。

## ReplayUtils
-incompatible-replay-recorded = 录制版本

dialog-incompatible-replay =
        .title = 不兼容的录像
        .prompt = 无法读取录像元数据。
        .confirm = 确定
        .prompt-unknown-version = { -incompatible-replay-recorded } 未知版本。
        .prompt-unknown-mod = { -incompatible-replay-recorded } 未知模组。
        .prompt-unavailable-mod = { -incompatible-replay-recorded } 不可用的模组：{ $mod }。
        .prompt-incompatible-version = { -incompatible-replay-recorded } 不兼容的版本：{ $version }。
        .prompt-unavailable-map = { -incompatible-replay-recorded } 不可用的地图：{ $map }。

# SelectUnitsByTypeHotkeyLogic
nothing-selected = 未选择任何内容。

## SelectUnitsByTypeHotkeyLogic, SelectAllUnitsHotkeyLogic
selected-units-across-screen = { $units -> [one] 已选中屏幕上的 1 个单位。 *[other] 已选中屏幕上的 { $units } 个单位。 }

selected-units-across-map = { $units -> [one] 已在地图上选中一个单位。 *[other] 已在地图上选中 { $units } 个单位。 }

## ServerCreationLogic
label-internet-server-nat-A = 互联网服务器（UPnP/NAT-PMP
label-internet-server-nat-B-enabled = 已启用
label-internet-server-nat-B-not-supported = 不支持
label-internet-server-nat-B-disabled = 已禁用
label-internet-server-nat-C = ）：

label-local-server = 本地服务器：

dialog-server-creation-failed =
        .prompt = 无法监听端口 { $port }。
        .prompt-port-used = 请检查该端口是否已被占用。
        .prompt-error = 错误为：“{ $message }”（{ $code }）。
        .title = 创建服务器失败
        .cancel = 返回

## ServerListLogic
label-players-online-count = { $players -> [one] { $players } 名玩家在线 *[other] { $players } 名玩家在线 }

label-search-status-failed = 查询服务器列表失败。
label-search-status-no-games = 未找到游戏。请尝试更改筛选条件。
label-no-server-selected = 未选择服务器

label-map-status-searching = 正在搜索……
label-map-classification-unknown = 未知地图

label-players-count = { $players -> [0] 没有玩家 [one] 一名玩家 *[other] { $players } 名玩家 }

label-bots-count = { $bots -> [0] 无机器人 [one] 一个机器人 *[other] { $bots } 个机器人 }

## ServerListLogic, ReplayBrowserLogic, ObserverShroudSelectorLogic
label-players = 玩家

## ServerListLogic, GameInfoStatsLogic
label-spectators = 观战者
label-spectators-count = { $spectators -> [0] 无观众 [one] 一名观众 *[other] { $spectators } 名观众 }

## ServerlistLogic, GameInfoStatsLogic, ObserverShroudSelectorLogic, SpawnSelectorTooltipLogic, ReplayBrowserLogic
label-team-name = 队伍 { $team }
label-no-team = 无队伍

label-playing = 游戏中
label-waiting = 等待中

label-other-players-count = { $players -> [one] 另一位玩家 *[other] { $players } 位其他玩家 }

label-in-progress-for = { $minutes -> [0] 已进行不到一分钟。 [one] 已进行 { $minutes } 分钟。 *[other] 已进行 { $minutes } 分钟。 }

label-password-protected = 受密码保护
label-waiting-for-players = 等待玩家
label-server-shutting-down = 服务器正在关闭
label-unknown-server-state = 未知服务器状态

## Game
notification-saved-screenshot = 已保存截图 { $filename }

## ChatCommands
notification-invalid-command = { $name } 不是有效命令。

## DebugVisualizationCommands
description-combat-geometry = 切换战斗几何体叠加层。
description-render-geometry = 切换渲染几何体叠加层。
description-screen-map-overlay = 切换屏幕地图叠加层。
description-depth-buffer = 切换深度缓冲区叠加层。
description-actor-tags-overlay = 切换单位标签叠加层。

## DevCommands
notification-cheats-disabled = 作弊已禁用。
notification-invalid-cash-amount = 无效的资金数额。
description-toggle-visibility = 切换可见性检查和小地图。
description-give-cash = 给予默认或指定金额的资金。
description-give-cash-all = 给所有玩家和 AI 发放默认或指定数量的资金。
description-instant-building = 切换即时建造。
description-build-anywhere = 切换随处建造能力。
description-unlimited-power = 切换无限电力。
description-enable-tech = 切换可建造所有内容。
description-fast-charge = 切换支援能力近乎瞬间充能。
description-dev-cheat-all = 切换全部作弊，并给你一些资金作为补偿。
description-dev-crash = 使游戏崩溃。
description-levelup-actor = 为选中单位增加指定等级数。
description-player-experience = 为选中单位的拥有者增加指定玩家经验值。
description-power-outage = 使选中单位的拥有者电力中断 5 秒。
description-kill-selected-actors = 杀死选中单位。
description-dispose-selected-actors = 清除选中单位。

## HelpCommands
notification-available-commands = 可用命令如下：
description-no-description = 暂无说明。
description-help-description = 提供各种命令的实用信息。

## PlayerCommands
description-pause-description = 暂停或取消暂停游戏。
description-surrender-description = 自毁所有内容并输掉游戏。

## DeveloperMode
notification-cheat-used = 作弊已使用：{ $cheat }，使用者 { $player }{ $suffix }。

## CustomTerrainDebugOverlay
description-custom-terrain-debug-overlay = 切换自定义地形调试叠加层。

## CellTriggerOverlay
description-cell-triggers-overlay = 切换脚本触发器叠加层。

## ExitsDebugOverlay
description-exits-overlay = 显示工厂出口。

## HierarchicalPathFinderOverlay
description-hpf-debug-overlay = 切换分层寻路叠加层。

## PathFinderOverlay
description-path-debug-overlay = 切换路径搜索可视化。

## TerrainGeometryOverlay
description-terrain-geometry-overlay = 切换地形几何叠加层。

## MapOptions, MissionBrowserLogic
options-game-speed =
        .slowest = 最慢
        .slower = 较慢
        .normal = 普通
        .fast = 快
        .faster = 较快
        .fastest = 最快

## TimeLimitManager
options-time-limit =
        .no-limit = 无限制
        .options = { $minutes -> [one] { $minutes } 分钟 *[other] { $minutes } 分钟 }

notification-time-limit-expired = 时间限制已到期。

## EditorActorBrush
notification-added-actor = 已添加 { $name } ({ $id })

## EditorCopyPasteBrush
notification-copied-tiles = { $amount -> [one] 已复制一个地块 *[other] 已复制 { $amount } 个地块 }

## EditorDefaultBrush
notification-selected-area = 已选择区域 { $x },{ $y } ({ $width },{ $height })
notification-removed-area = 已移除区域 { $x },{ $y } ({ $width },{ $height })
notification-selected-actor = 已选择单位 { $id }
notification-cleared-selection = 已清除选择
notification-removed-actor = 已移除 { $name } ({ $id })
notification-removed-resource = 已移除 { $type }
notification-moved-actor = 已将 { $id } 从 { $x1 },{ $y1 } 移动到 { $x2 },{ $y2 }

## EditorResourceBrush
notification-added-resource = { $amount -> [one] 添加了 1 个 { $type } 单元格 *[other] 添加了 { $amount } 个 { $type } 单元格 }

## EditorTileBrush
notification-added-tile = 已添加地块 { $id }
notification-filled-tile = 已用地块 { $id } 填充

## EditorMarkerLayerBrush
notification-added-marker-tiles = { $amount -> [one] 已添加一个类型为 { $type } 的标记地块 *[other] 已添加 { $amount } 个类型为 { $type } 的标记地块 }
notification-removed-marker-tiles = { $amount -> [one] 已移除一个标记地块 *[other] 已移除 { $amount } 个标记地块 }
notification-cleared-selected-marker-tiles = 已清除 { $amount } 个类型为 { $type } 的标记地块
notification-cleared-all-marker-tiles = 已清除 { $amount } 个标记地块

## EditorActionManager
notification-opened = 已打开

## MapOverlaysLogic
mirror-mode =
        .none = 无
        .flip = 翻转
        .rotate = 旋转

## ActorEditLogic
notification-edited-actor = 已编辑 { $name } ({ $id })
notification-edited-actor-id = 已编辑 { $name }（{ $old-id }-> { $new-id }）

## ConquestVictoryConditions, StrategicVictoryConditions
notification-player-is-victorious = { $player } 获胜。
notification-player-is-defeated = { $player } 已被击败。

## OrderManager
notification-desync-compare-logs = 在第 { $frame } 帧失去同步。请将 syncreport.log 与其他玩家对比。

## SupportPowerTimerWidget
support-power-timer = { $player } 的 { $support-power }：{ $time }

## WidgetUtils
label-win-state-won = 获胜
label-win-state-lost = 损失

## Player
enumerated-bot-name = { $name } { $number -> *[zero] {""} [other] { $number } }

## ModifiersExts
keycode-modifier =
        .alt = Alt
        .ctrl = Ctrl
        .meta = Meta
        .cmd = Cmd
        .shift = Shift
        .none = 无

## KeycodeExts
keycode =
        .unknown = 未定义
        .return = 回车
        .escape = Esc
        .backspace = 退格
        .tab = Tab
        .space = 空格
        .exclaim = !
        .quotedbl = "
        .hash = #
        .percent = %
        .dollar = $
        .ampersand = &
        .quote = '
        .leftparen = (
        .rightparen = )
        .asterisk = *
        .plus = +
        .comma = ,
        .minus = -
        .period = .
        .slash = /
        .number_0 = 0
        .number_1 = 1
        .number_2 = 2
        .number_3 = 3
        .number_4 = 4
        .number_5 = 5
        .number_6 = 6
        .number_7 = 7
        .number_8 = 8
        .number_9 = 9
        .colon = ：
        .semicolon = ;
        .less = <
        .equals = =
        .greater = >
        .question = ?
        .at = @
        .leftbracket = [
        .backslash = \
        .rightbracket = ]
        .caret = ^
        .underscore = _
        .backquote = `
        .a = A
        .b = B
        .c = C
        .d = D
        .e = E
        .f = F
        .g = G
        .h = H
        .i = I
        .j = J
        .k = K
        .l = L
        .m = M
        .n = N
        .o = O
        .p = P
        .q = Q
        .r = R
        .s = S
        .t = T
        .u = U
        .v = V
        .w = W
        .x = X
        .y = Y
        .z = Z
        .capslock = 大写锁定
        .f1 = F1
        .f2 = F2
        .f3 = F3
        .f4 = F4
        .f5 = F5
        .f6 = F6
        .f7 = F7
        .f8 = F8
        .f9 = F9
        .f10 = F10
        .f11 = F11
        .f12 = F12
        .printscreen = 打印屏幕
        .scrolllock = 滚动锁定
        .pause = 暂停
        .insert = 插入
        .home = 起始
        .pageup = 向上翻页
        .delete = 删除
        .end = 结束
        .pagedown = 向下翻页
        .right = 右
        .left = 左
        .down = 下
        .up = 上
        .numlockclear = 数字锁定
        .kp_divide = 小键盘 /
        .kp_multiply = 小键盘 *
        .kp_minus = 小键盘 -
        .kp_plus = 小键盘 +
        .kp_enter = 小键盘 Enter
        .kp_1 = 小键盘 1
        .kp_2 = 小键盘 2
        .kp_3 = 小键盘 3
        .kp_4 = 小键盘 4
        .kp_5 = 小键盘 5
        .kp_6 = 小键盘 6
        .kp_7 = 小键盘 7
        .kp_8 = 小键盘 8
        .kp_9 = 小键盘 9
        .kp_0 = 小键盘 0
        .kp_period = 小键盘 .
        .application = 应用程序
        .power = 电力
        .kp_equals = 小键盘 =
        .f13 = F13
        .f14 = F14
        .f15 = F15
        .f16 = F16
        .f17 = F17
        .f18 = F18
        .f19 = F19
        .f20 = F20
        .f21 = F21
        .f22 = F22
        .f23 = F23
        .f24 = F24
        .execute = 执行
        .help = 帮助
        .menu = 菜单
        .select = 选择
        .stop = 停止
        .again = 再次
        .undo = 撤销
        .cut = 剪切
        .copy = 复制
        .paste = 粘贴
        .find = 查找
        .mute = 静音
        .volumeup = 音量加
        .volumedown = 音量减
        .kp_comma = 小键盘 ,
        .kp_equalsas400 = 小键盘 (AS400)
        .alterase = Alt 清除
        .sysreq = 系统请求
        .cancel = 取消
        .clear = 清除
        .prior = 上一页
        .return2 = 回车
        .separator = 分隔符
        .out = 输出
        .oper = 运算
        .clearagain = 清除/再次
        .crsel = 光标选择
        .exsel = 扩展选择
        .kp_00 = 小键盘 00
        .kp_000 = 小键盘 000
        .thousandsseparator = 千位分隔符
        .decimalseparator = 小数分隔符
        .currencyunit = 货币单位
        .currencysubunit = 货币子单位
        .kp_leftparen = 小键盘 (
        .kp_rightparen = 小键盘 )
        .kp_leftbrace = 小键盘 {"{"}
        .kp_rightbrace = 小键盘 {"}"}
        .kp_tab = 小键盘 Tab
        .kp_backspace = 小键盘 退格
        .kp_a = 小键盘 A
        .kp_b = 小键盘 B
        .kp_c = 小键盘 C
        .kp_d = 小键盘 D
        .kp_e = 小键盘 E
        .kp_f = 小键盘 F
        .kp_xor = 小键盘 XOR
        .kp_power = 小键盘 ^
        .kp_percent = 小键盘 %
        .kp_less = 小键盘 <
        .kp_greater = 小键盘 >
        .kp_ampersand = 小键盘 &
        .kp_dblampersand = 小键盘 &&
        .kp_verticalbar = 小键盘 |
        .kp_dblverticalbar = 小键盘 ||
        .kp_colon = 小键盘 :
        .kp_hash = 小键盘 #
        .kp_space = 小键盘 空格
        .kp_at = 小键盘 @
        .kp_exclam = 小键盘 !
        .kp_memstore = 小键盘 存储
        .kp_memrecall = 小键盘 读取
        .kp_memclear = 小键盘 清除
        .kp_memadd = 小键盘 加
        .kp_memsubtract = 小键盘 减
        .kp_memmultiply = 小键盘 乘
        .kp_memdivide = 小键盘 除
        .kp_plusminus = 小键盘 +/-
        .kp_clear = 小键盘 清除
        .kp_clearentry = 小键盘 清除输入
        .kp_binary = 小键盘 二进制
        .kp_octal = 小键盘 八进制
        .kp_decimal = 小键盘 十进制
        .kp_hexadecimal = 小键盘 十六进制
        .lctrl = 左 Ctrl
        .lshift = 左 Shift
        .lalt = 左 Alt
        .lgui = 左 GUI
        .rctrl = 右 Ctrl
        .rshift = 右 Shift
        .ralt = 右 Alt
        .rgui = 右 GUI
        .mode = 模式切换
        .audionext = 下一曲
        .audioprev = 上一曲
        .audiostop = 停止
        .audioplay = 播放
        .audiomute = 静音
        .mediaselect = 媒体选择
        .www = WWW
        .mail = 邮件
        .calculator = 计算器
        .computer = 计算机
        .ac_search = AC 搜索
        .ac_home = AC 主页
        .ac_back = AC 后退
        .ac_forward = AC 前进
        .ac_stop = AC 停止
        .ac_refresh = AC 刷新
        .ac_bookmarks = AC 书签
        .brightnessdown = 降低亮度
        .brightnessup = 提高亮度
        .displayswitch = 显示切换
        .kbdillumtoggle = 键盘背光切换
        .kbdillumdown = 键盘背光调暗
        .kbdillumup = 键盘背光调亮
        .eject = 弹出
        .sleep = 睡眠
        .mouse4 = 鼠标 4
        .mouse5 = 鼠标 5
