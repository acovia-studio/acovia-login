# 登录大厅 · Minecraft Java 26.3 数据包

登录服用的空世界数据包：主世界生成虚空，玩家进服后自动获得一个下界之星（Server Selector），
右键它打开一个**纯英文**的服务器选择对话框。

## 效果

- 主世界用 `minecraft:flat` 生成器 + 空 `layers`，生成没有地形的虚空世界。
- 每个玩家进服后最多 1 秒内获得 1 个下界之星；如果星丢了、被清背包或重新进服，会自动补发。
- 右键下界之星（不消耗），打开 `Server Selector` 对话框。
- 玩家物品栏变化时，会在 1 tick 后清掉掉在地上的登录星；丢星会被补回，捡不起来，也就不会复制。
- 对话框里有两个示例服务器：**Survival** 和 **Creative**。
  分别执行 `server survival` 和 `server creative`，请按自己的代理端修改。
- 物品名、说明、对话框标题和按钮全部为英文。
- 出生点有一个 3×3 平滑石平台，防止玩家直接掉进虚空；同时开启了 `keep_inventory`、
  `immediate_respawn`，关闭了 `spawn_mobs`。

## 安装（重要：空世界只对新世界生效）

主世界的生成器会在**创建世界时**写进存档，所以数据包必须在建图之前装好。

### 服务器

1. 停服并备份。
2. 如果是全新服务器（还没有 `world/` 文件夹）：
   - 手动创建 `world/datapacks/` 目录；
   - 把 `login.zip` 或 `login/` 文件夹放进去；
   - 启动服务器，让服务器以空世界创建主世界。
3. 如果服务器已经有 `world/`：
   - 本包**不会**把旧世界的地形变成虚空（只会加平台、发星、开对话框）；
   - 想要空世界，请备份后删除/重建 `world/`，再按上面第 2 步操作；
   - 或者用单人创建一个带本包的新世界，再把整个存档上传到服务器。
4. 以后改文件执行 `/reload` 即可；进服发星和右键对话框会自动加载。

### 单人

1. 新建世界，在“更多 → 数据包”界面把 zip 拖进去（或点“打开数据包文件夹”后放入）。
2. 确认数据包已启用，再创建世界。
3. 已经在玩的旧存档不会变成虚空；需要新建存档。

## 改服务器

编辑 `data/lobby/dialog/server_select.json`：

- `label`：按钮上显示的文字；
- `command`：点击后执行的命令，**不要加 `/`**；
- 加服务器：复制一个 `actions` 里的对象，改 `label` / `command` 即可；
- 想改按钮颜色：`label.color` 用原版 16 种颜色名（如 `green`、`aqua`、`gold`）。

示例：

```json
{
  "label": { "text": "SkyBlock", "color": "gold" },
  "tooltip": { "text": "Join SkyBlock.", "color": "gray" },
  "width": 200,
  "action": { "type": "run_command", "command": "server skyblock" }
}
```

按钮命令以**玩家自己的权限**执行。请确认普通玩家能用 `/server`（Velocity / BungeeCord
默认可以）；如果你的代理端用的是别的命令，改成对应命令即可。

## 改物品 / 平台

- 物品：`data/lobby/function/ensure_star.mcfunction`
  - 改 `item_name` / `lore` 的英文文本；
  - 保留 `minecraft:custom_data={lobby_menu:1b}`（右键检测和补发都靠它）；
  - 保留 `minecraft:consumable` 组件（5 秒使用时间），否则物品没有“正在使用”状态，`using_item` 触发器不会工作；
- 平台 / 出生点：`data/lobby/function/setup.mcfunction`
  - 不需要平台：删掉 `fill` 和 `setworldspawn` 两行；
  - 换成自己的大厅：把 `fill` 改成你的建筑，或删掉后手动 `/setworldspawn`；
  - `setup` 只会在第一次加载时执行一次（用 `storage lobby:state.ready` 标记），
    以后 `/reload` 不会覆盖你改过的出生点。
- 大厅规则：`data/lobby/function/load.mcfunction`
  - 26.x 的 gamerule 名称是 snake_case：`keep_inventory` / `immediate_respawn` / `spawn_mobs`；
  - 不需要的规则直接删行。

## 文件结构

```text
login/
├── pack.mcmeta                              # min_format / max_format = [121, 0] (26.3)
├── README.md
└── data/
    ├── minecraft/
    │   ├── dimension/overworld.json         # 覆盖主世界：flat + 空 layers = 虚空
    │   └── tags/function/
    │       ├── load.json                    # 加载时执行 lobby:load
    │       └── tick.json                    # 每 tick 执行 lobby:tick
    └── lobby/
        ├── advancement/
        │   ├── open_menu.json               # using_item 触发器（右键下界之星）
        │   └── inventory_change.json        # inventory_changed 触发器（丢星清理）
        ├── dialog/server_select.json        # 英文服务器选择对话框
        └── function/
            ├── load.mcfunction              # 规则、启动 cycle、安排 setup
            ├── setup.mcfunction             # 出生点 + 3×3 平台（只执行一次）
            ├── tick.mcfunction              # 每秒检查一次玩家是否有菜单星
            ├── ensure_star.mcfunction       # 没有就补发
            ├── on_inventory_change.mcfunction # 背包变化时安排清理
            ├── clear_star_drop.mcfunction   # 清掉地上的登录星
            ├── open_menu.mcfunction         # 撤销 advancement + dialog show
            └── cycle/clear_hook.mcfunction  # 计分板 + 每 60t 自循环（load 启动一次）
```

## 实现说明

- **虚空世界**：`data/minecraft/dimension/overworld.json` 用
  `minecraft:flat` + `"layers": []`。数据包单独覆盖主世界，其它维度不变。
- **右键检测**：下界之星带 `minecraft:consumable`（5 秒使用时间），这样它才有“正在使用”状态；
  `minecraft:using_item` 触发器匹配带 `lobby_menu` 自定义数据的下界之星，第一次右键就打开对话框，
  物品本身不会被吃掉（菜单在第一 tick 就打开了）。打开对话框后撤销该 advancement，
  所以每次右键都能再次触发。
- **每次进服都有星**：`tick` 每 20 tick 用 `/clear ... 0` 统计菜单星数量，数量为 0 就补发。
  这样重新进服、掉星、被登录插件清背包都能恢复。
- **丢星清理**：`inventory_changed` 触发器在玩家背包变化时执行 `on_inventory_change`，
  它用 `schedule` 在 1 tick 后调用 `clear_star_drop`，只清掉地上的登录星。
  只在背包变化时触发，不每 tick 扫描；丢星后 `tick` 仍会补发一颗，所以不会复制。
- **计分板 / 循环**：`load` 调用一次 `cycle/clear_hook`，由它创建 `lobby.timer` / `lobby.star_count`，
  并每 60 tick 自我调度、重置 `open_menu` / `inventory_change` 进度。
- **纯英文页面**：`dialog/server_select.json` 和物品文本全部是英文；没有使用中文翻译键。

## 注意

- 只适用于 **Minecraft Java 26.3**（数据包格式 `121.0`）。
- 空世界没有地形；平台只是出生点的 3×3 方块，不是完整大厅。
- 如果玩家在虚空里死亡，`keep_inventory` 会保留菜单星，`immediate_respawn` 会让他立刻在平台上复活。
- 丢星后地上的星会在 1 tick 内被清掉；`tick` 会在 1 秒内补回一颗，不会出现两颗。
