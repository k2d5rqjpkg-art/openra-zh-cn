## player.yaml
options-tech-level =
        .low = 低
        .medium = 中
        .no-powers = 无超级武器
        .unrestricted = 无限制

checkbox-automatic-concrete =
        .label = 自动混凝土
        .description = 建筑物自动铺设混凝土地基

notification-insufficient-funds = 资金不足。
notification-new-construction-options = 新的建造选项。
notification-cannot-deploy-here = 无法在此部署。
notification-low-power = 电力不足。
notification-base-under-attack = 基地遭受攻击。
notification-ally-under-attack = 我们的盟友正遭受攻击。
notification-harvester-under-attack = 采矿车遭到攻击。
notification-silos-needed = 需要矿石储存罐。
notification-no-room-for-new-unit = 没有空间容纳新单位。
notification-cannot-build-here = 无法在此建造。
notification-one-of-our-buildings-has-been-captured = 我方一座建筑被占领。

## world.yaml
dropdown-map-worms =
        .label = 沙虫
        .description = 沙虫在地图上游荡，吞噬毫无防备的部队

options-starting-units =
        .mcv-only = 仅限基地车
        .light-support = 轻型支援
        .heavy-support = 重型支援

resource-spice = 香料

faction-random =
        .name = 任意
        .description = 随机家族 游戏开始时随机选择一个家族

faction-atreides =
        .name = 阿特雷迪斯
        .description =
        阿特雷迪斯家族 高贵的阿特雷迪斯家族来自水世界卡
        拉丹，依靠扑翼机确保空中优势。他们与弗雷曼人结盟
        ，这些沙丘原住民的可怕战士可在战斗中隐蔽移动。阵
        营差异：- 战斗坦克在速度与耐久方面较为均衡 特
        殊单位：- 手榴弹兵 - 弗雷曼人 - 声波坦克
         超级武器：- 空袭

faction-harkonnen =
        .name = 哈克南
        .description =
        哈克南家族 邪恶的哈克南家族为控制香料不择手段。
        他们依靠蛮力和原子武器来实现目标：财富，以及摧毁
        阿特雷迪斯家族。阵营差异：- 战斗坦克更耐久，但
        移动速度更慢 特殊单位：- 萨多卡 - 毁灭者 
        超级武器：- 死亡之手导弹

faction-ordos =
        .name = 奥多斯
        .description =
        奥多斯家族来自冰冻星球 Sigma Dracon
        is IV，以财富、贪婪和背叛闻名。他们常借助雇
        佣兵、破坏行动和被禁的伊克斯科技来取得优势。阵营
        变体：- 三轮摩托被突袭三轮摩托取代 - 战斗坦
        克速度更快但耐久更低 特殊单位：- 突袭三轮摩托
         - 隐形突袭三轮摩托 - 破坏者 - 离间者

faction-corrino =
        .name = 科里诺

faction-mercenaries =
        .name = 雇佣兵

faction-smugglers =
        .name = 走私者

faction-fremen =
        .name = 弗雷曼人

## defaults.yaml
notification-unit-lost = 单位已损失。
notification-unit-promoted = 单位晋升。
notification-enemy-building-captured = 已占领敌方建筑。
notification-primary-building-selected = 已选择主建筑。

## aircraft.yaml
actor-carryall-reinforce =
        .name = 运载机
        .description =
        大型带翼行星飞船 自动将采矿车吊运往返香料田。接
        到命令时可将车辆吊运至维修平台。

actor-carryall-encyclopedia =
    在香料田与精炼厂之间自动运输采矿车。接到命令时，也能拾取单位并将其运送到
    维修坪。运载机是一种轻装甲运输机，易受导弹攻击，且只能被防空武器命中。

actor-frigate-name = 护卫舰

actor-ornithopter =
        .name = 扑翼机
        .encyclopedia = 沙丘上最快的飞行器，装甲轻薄，可投掷500 lb炸弹。对步兵和轻装甲目标非常有效，并能损伤其他装甲类型。

actor-ornithopter-husk-name = 扑翼机
actor-carryall-husk-name = 运载机
actor-carryall-huskvtol-name = 运载机

## arrakis.yaml
notification-worm-attack = 沙虫袭击。
notification-worm-sign = 沙虫迹象。

actor-spicebloom-spawnpoint-name = 香料花生成点
actor-spicebloom-name = 香料花
actor-sandworm-name = 沙虫
actor-sietch-name = 弗雷曼穴地

## defaults.yaml
meta-vehicle-generic-name = 单位
meta-husk-generic-name = 被摧毁单位
meta-aircrafthusk-generic-name = 单位
meta-infantry-generic-name = 单位
meta-plane-generic-name = 单位
meta-building-generic-name = 建筑

## husks.yaml
actor-mcv-husk-name = 基地车（已摧毁）
actor-harvester-husk-name = 香料采矿车（已摧毁）
actor-siege-tank-husk-name = 攻城坦克（已摧毁）
actor-missile-tank-husk-name = 导弹坦克（已摧毁）
actor-sonic-tank-husk-name = 音波坦克（已摧毁）
actor-devastator-husk-name = 毁灭者（已摧毁）
actor-deviator-husk-name = 变节者（已摧毁）
meta-combat-tank-husk-name = 战斗坦克（已摧毁）

## infantry.yaml
actor-light-inf =
        .name = 轻型步兵
        .description = 通用步兵。克制步兵，惧怕车辆与火炮
        .encyclopedia =
        轻装甲步兵，装备9毫米RP突击步枪。对步兵和轻装甲车辆有效。轻型
        步兵对导弹和大口径火炮有抗性，但非常惧怕高爆武器、火焰和轻武器。

actor-engineer =
        .name = 工程师
        .description = 潜入并占领敌方建筑。克制建筑，惧怕一切。可修复受损悬崖
        .encyclopedia =
        可用于占领敌方建筑。工程师对反坦克武器有抗性，但
        非常惧怕高爆武器、火焰和轻武器。

actor-trooper =
        .name = 突击兵
        .description = 反坦克步兵。克制坦克，惧怕步兵与火炮
        .encyclopedia =
        装备线导穿甲导弹弹头，导弹兵对车辆和建筑非常有效，但对付步兵吃力
        。导弹兵对反坦克武器有抗性，但非常惧怕高爆武器、火焰和枪弹武器。

actor-thumper =
        .name = 震地步兵
        .description = 部署后吸引附近的沙虫。无武器
        .encyclopedia = 部署发出巨响的锤击装置，吸引沙虫至该区域。

actor-fremen =
        .name = 弗雷曼人
        .description =
        精锐步兵单位，装备突击步枪和火箭。克制步兵与车辆
        ，惧怕火炮。特殊能力：隐形
        .encyclopedia =
        沙丘的土著沙漠战士，装备10毫米突击步枪和火箭筒。其火力对
        步兵和车辆同样有效。弗雷曼单位非常惧怕高爆武器和枪弹武器。

actor-grenadier =
        .name = 手榴弹兵
        .description = 装备手榴弹的步兵。克制建筑与步兵，惧怕车辆
        .encyclopedia = 对建筑强力的步兵火炮单位。被击杀时有几率爆炸，因此不应聚集在一起。

actor-sardaukar =
        .name = 萨多卡
        .description = 柯瑞诺精锐突击步兵。克制步兵与车辆，惧怕火炮
        .encyclopedia = 强大的重装突击兵，装备对步兵有效的机枪和用于攻击车辆的火箭发射器。

actor-mpsardaukar-description = 哈克南精锐突击步兵。克制步兵与车辆，惧怕火炮

actor-saboteur =
        .name = 破坏者
        .description =
        携带爆炸物的潜行步兵。可短时间隐形。对建筑强，对
        一切弱。特殊能力：摧毁建筑
        .encyclopedia =
        奥多斯家族的专用军事单位，进入敌方建筑时可将其摧毁，但会在爆炸中死亡。可启动
        隐形模式变为隐形。破坏者对反坦克武器有抗性，但对高爆、火焰和子弹武器非常脆弱
        。

actor-nsfremen-description = 装备突击步枪和火箭的精英步兵。对步兵和车辆强，对火炮弱。

## misc.yaml
actor-crate-name = 箱子
actor-mpspawn-name = （多人游戏起始点）
actor-waypoint-name = （脚本行为路径点）
actor-camera-name = （为拥有者揭示区域）
actor-wormspawner-name = (沙虫生成位置)

actor-upgrade-conyard =
        .name = 建造场升级
        .description = 解锁额外建造选项：- 大型混凝土板 - 火箭炮塔

actor-upgrade-barracks =
        .name = 兵营升级
        .description =
        解锁额外步兵：- 士兵 - 工程师 - 震地步兵
         解锁阵营专属步兵所需：- 厄崔迪：手榴弹兵 -
         哈克南：萨督卡

actor-upgrade-light =
        .name = 轻型工厂升级
        .description =
        解锁额外轻型单位：- 导弹四轮车 解锁阵营专属轻
        型单位所需：- 奥多斯：隐形突袭三轮车

actor-upgrade-heavy =
        .name = 重型工厂升级
        .description =
        解锁额外建造选项：- 维修坪 - IX研究中心 
        解锁额外重型单位：- 攻城坦克 - 导弹坦克 -
         基地车

actor-upgrade-hightech =
        .name = 高科技工厂升级
        .description = 解锁阿特雷迪斯空袭超级武器。

actor-deathhand =
        .name = 死亡之手
        .encyclopedia = 配备原子集束弹药，在目标上方引爆，对大范围造成巨大伤害。

## structures.yaml
notification-construction-complete = 建造完成。
notification-unit-ready = 单位就绪。
notification-repairing = 正在修理。
notification-unit-repaired = 单位已修复。
notification-select-target = 选择目标。
notification-missile-launch-detected = 侦测到导弹发射。
notification-airstrike-ready = 空袭就绪。
notification-building-lost = 建筑损失。
notification-reinforcements-have-arrived = 增援已抵达。
notification-death-hand-missile-prepping = 死亡之手导弹准备中。
notification-death-hand-missile-ready = 死亡之手导弹就绪。
notification-fremen-ready = 弗雷曼人就绪。
notification-saboteur-ready = 破坏者就绪。

meta-concrete =
        .generic-name = 建筑
        .description = 提供坚固地基，可防止地形伤害。

actor-concrete-a =
        .name = 混凝土板
        .encyclopedia =
        未建造在混凝土板上的建筑会因沙丘严酷的沙漠环境持续受损。虽然可以维修，但将结
        构放在混凝土上可防止持续风化。混凝土易受大多数武器攻击，且受损后无法维修。

actor-concrete-b-name = 大型混凝土板

actor-construction-yard =
        .name = 建造场
        .description = 生产建筑。
        .encyclopedia =
        作为在厄拉科斯上建造任何基地的基础，建造场会产生少量电力，并允许建造新结构。保护
        此结构！它对基地的成功至关重要。建造场相当坚固，但会不同程度地受到所有武器攻击。

actor-wind-trap =
        .name = 风力陷阱
        .description = 为其他建筑提供电力。
        .encyclopedia =
        为基地生产电力和水。大型地面管道将风引入地下的大型涡轮机
        ，驱动发电机和湿度提取器。风力陷阱易受大多数武器攻击。

actor-barracks =
        .name = 兵营
        .description = 训练步兵。
        .encyclopedia =
        生产并训练轻型步兵单位所需，可在后续任务中升级以
        训练高级步兵。兵营易受大多数武器攻击。

actor-refinery =
        .name = 香料精炼厂
        .description = 采矿车在此卸下香料进行加工。
        .encyclopedia =
        沙丘上所有香料生产的基础。采矿车将开采的香料运往精炼厂，转化为资金。精炼后的香料会自动分配到储存罐和精
        炼厂储存。每座精炼厂都可储存香料。建成精炼厂后，运输机会送来一辆香料采矿车。精炼厂易受大多数武器攻击。

actor-silo =
        .name = 矿石储存罐
        .description = 储存多余的开采香料。
        .encyclopedia =
        储存开采的香料。精炼厂的过剩香料会平均分配到所有可用储存罐。若超出储存容量，多余香料将丢
        失。被摧毁或占领的储存罐会在空间足够时重新分配其储存的香料。香料储存罐易受大多数武器攻击
        。

actor-light-factory =
        .name = 轻型工厂
        .description = 生产轻型车辆。
        .encyclopedia =
        生产小型轻装甲战斗车辆所必需。后续任务中可升级以
        制造更先进的轻型车辆。轻型工厂易受大多数武器攻击
        。

actor-heavy-factory =
        .name = 重型工厂
        .description = 生产重型车辆。
        .encyclopedia =
        可建造采矿车和战斗坦克等重型车辆。升级后可解锁高级车辆，
        但部分车辆可能需要额外建筑。重型工厂易受大多数武器攻击。

actor-outpost =
        .name = 前哨站
        .description = 提供战场雷达地图。运行需要电力。
        .encyclopedia =
        电力充足后，雷达前哨将激活，提供雷达地图。雷达前
        哨易受大多数武器攻击。

actor-starport =
        .name = 星港
        .description = 快速增援空投点，需付费。
        .encyclopedia =
        解锁与CHOAM商人公会的星际贸易，可按不同价格购买车辆和空中单位。该设
        施是从公会获取单位的关键。即使拥有重型装甲，星际港也易受大多数武器攻击。

actor-wall =
        .name = 混凝土墙
        .generic-name = 建筑
        .description = 阻挡单位并拦截敌方火力。
        .encyclopedia =
        沙丘上最有效的防御屏障，可阻挡坦克火力并阻碍单位移动。防御墙只能
        被爆炸性武器、导弹和炮弹损伤。与混凝土板类似，受损后无法修复。

actor-medium-gun-turret =
        .name = 火炮塔
        .description = 防御建筑。对坦克强，对步兵和空中单位弱
        .encyclopedia =
        中程武器，对所有类型的车辆有效，尤其对重装甲车辆。它会自动向射程内任何敌方单位开
        火，需要电力运作。火炮塔对轻武器和爆炸武器有抗性，但易受导弹和大口径火炮伤害。

actor-large-gun-turret =
        .name = 火箭炮塔
        .description = 防御建筑。需要电力运作。对步兵和空中单位强，对坦克弱
        .encyclopedia =
        强化防御建筑，射程比火炮塔更远，射速更快。其先进瞄准系统需要电力
        运作。火箭塔对枪械和爆炸武器有抗性，但易受导弹和大口径火炮伤害。

actor-repair-pad =
        .name = 维修平台
        .description = 维修载具。允许建造基地车。
        .encyclopedia =
        以单位生产成本的一小部分进行维修。维修平台易受大
        多数武器伤害。

actor-high-tech-factory =
        .name = 高科技工厂
        .description = 解锁高级科技。
        .airstrikepower-name = 空袭
        .airstrikepower-description = 扑翼机轰炸目标。
        .encyclopedia =
        生产空中单位，并且是建造运载机的必需建筑。亚崔迪家族可在后续任务中
        升级此设施，以建造用于空袭的扑翼机。高科技工厂易受大多数武器伤害。

actor-research-centre =
        .name = IX研究中心
        .description = 解锁高级坦克。
        .encyclopedia =
        为建筑和车辆提供技术升级。此设施是研发高级特殊武器和
        原型机的必需建筑。IX研究中心易受大多数武器伤害。

actor-palace =
        .name = 宫殿
        .description = 解锁精英步兵和武器。
        .encyclopedia =
        建成后作为指挥中心，提供额外选项和特殊武器。即使
        拥有重型装甲，宫殿仍易受大多数武器伤害。
        .nukepower-name = 死亡之手
        .nukepower-description = 向目标地点发射原子导弹。
        .produceactorpower-fremen-name = 招募弗雷曼人
        .produceactorpower-fremen-description =
        精锐步兵单位，装备突击步枪和火箭。克制步兵与车辆
        ，惧怕火炮。特殊能力：隐形
        .produceactorpower-saboteur-name = 招募破坏者
        .produceactorpower-saboteur-description =
        携带炸药的隐秘步兵。可展开以在有限时间内隐形。对
        建筑强，对一切弱。特殊能力：摧毁建筑

## vehicles.yaml
actor-mcv =
        .name = 基地车
        .description = 部署为建造场。无武器
        .encyclopedia =
        必须驶至可部署区域。找到合适岩面后，基地车可转化为建造场。基
        地车对子弹和轻型爆炸物有抗性，但易受导弹和大口径火炮伤害。

actor-harvester =
        .name = 香料采集车
        .description = 采集香料以供加工。无武装
        .encyclopedia =
        对子弹有抗性，并在一定程度上抗高爆物。它们易受导
        弹和大口径火炮伤害。精炼厂附带一辆采矿车。

actor-trike =
        .name = 三轮车
        .description = 快速侦察。强对步兵，弱对坦克
        .encyclopedia =
        轻型装甲三轮车，装备重机枪，对步兵和轻装甲车辆有效。
        三轮车易受大多数武器攻击，大口径火炮对其效果略低。

actor-quad =
        .name = 导弹四轮车
        .description = 导弹侦察。强对车辆，弱对步兵
        .encyclopedia =
        四轮车在装甲和火力上均优于三轮车，可发射穿甲火箭，对大多数车辆有效
        。四轮车对子弹有抗性，对爆炸物抗性较弱；易受导弹和大口径火炮攻击。

actor-siege-tank =
        .name = 攻城坦克
        .description = 攻城火炮。强对步兵和建筑，弱对坦克
        .encyclopedia =
        对步兵和轻装甲车辆极为有效，但难以对付重装甲目标。射程较长。攻城
        坦克对子弹有抗性，对爆炸物有一定抗性；易受导弹和大口径火炮攻击。

actor-missile-tank =
        .name = 导弹坦克
        .description = 火箭炮。强对车辆、建筑和飞机，弱对步兵
        .encyclopedia =
        可击落飞机，对大多数目标有效，但步兵除外。导弹坦
        克易受大多数武器攻击，大口径火炮对其效果略低。

actor-sonic-tank =
        .name = 音波坦克
        .description = 发射音波冲击。强对步兵和车辆，弱对火炮
        .encyclopedia =
        对步兵和轻装甲车辆最为有效，但对装甲目标较弱。其
        声波会伤害路径上的所有单位。对子弹和小型爆炸物有
        抗性，但易受导弹和大口径火炮攻击。

actor-devastator =
        .name = 毁灭者
        .description = 超重型坦克。强对坦克，弱对火炮
        .encyclopedia =
        作为沙丘上最强大的坦克，毁灭者速度缓慢，但对大多数单位极为有效。它可发射双联等离子弹，并
        能按指令自毁，伤害附近单位和建筑。对子弹和高爆炸药有抗性，但易受导弹和大口径火炮攻击。

actor-raider =
        .name = 突袭三轮车
        .description = 改进侦察。强对步兵和轻型车辆，弱对坦克
        .encyclopedia =
        奥多斯家族升级的突袭三轮车拥有更强的火力、速度和装甲。装备双联20mm火炮，对
        步兵和轻装甲车辆强势。突袭三轮车易受大多数武器攻击，但大口径火炮对其效果略低。

actor-stealth-raider =
        .name = 隐形突袭三轮车
        .description = 隐形突袭三轮车。强对步兵和轻型车辆，弱对坦克
        .encyclopedia = 突袭三轮车的隐形版，适合隐蔽突袭。开火时机会解除隐形。

actor-deviator =
        .name = 变节者
        .description = 发射弹头，使敌方车辆倒戈。
        .encyclopedia =
        发射导弹释放硅雾，临时改变目标载具的阵营。步兵仅受硅雾轻微影
        响。Deviator 易受大多数武器伤害，大口径枪炮效果略差
        。

meta-combat-tank-description = 主战坦克。对坦克强，对步兵弱。

actor-combat-tank-a =
        .name = 阿特雷迪斯战斗坦克
        .encyclopedia =
        对大多数载具有效，但不适合对付轻装甲目标。能抵抗
        子弹和重型爆炸物，但易受导弹和大口径枪炮伤害。

actor-combat-tank-h =
        .name = 哈克南战斗坦克
        .encyclopedia =
        对大多数载具有效，但不适合对付轻装甲目标。比同类
        更强，但速度更慢。

actor-combat-tank-o =
        .name = 奥多斯战斗坦克
        .encyclopedia =
        对大多数载具有效，但不适合对付轻装甲目标。是战斗
        坦克中速度最快的型号，但也是最弱的。

meta-destroyabletile =
        .generic-name = 通道（可摧毁）
        .name = 通道（可摧毁）

meta-destroyedtile =
        .generic-name = 通道（可修复）
        .name = 通道（可修复）

## ai.yaml
bot-omnius =
        .name = 奥姆尼斯

bot-vidius =
        .name = 维迪乌斯

bot-gladius =
        .name = 格拉迪乌斯
