gamerule keep_inventory true
gamerule immediate_respawn true
gamerule spawn_mobs false
gamerule send_command_feedback false
gamerule command_block_output false

defaultgamemode adventure

difficulty peaceful

scoreboard objectives remove selected_server
scoreboard objectives add command_poi trigger
scoreboard players enable @a command_poi

function lobby:cycle/clear_hook
function lobby:cycle/ensure_menu_star
function lobby:cycle/tip

setworldspawn 0 65 0

# 重启或 reload 后恢复未装填/旧版选择器，并强制 0 槽只保留一个
function lobby:item/arm_selector
execute as @a run function lobby:hook/format_slot
