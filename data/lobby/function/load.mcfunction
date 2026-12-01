gamerule keep_inventory true
gamerule immediate_respawn true
gamerule spawn_mobs false
gamerule send_command_feedback false
gamerule command_block_output false

defaultgamemode adventure

difficulty peaceful

scoreboard objectives add selected_server trigger
scoreboard objectives add star_number dummy

function lobby:cycle/clear_hook
function lobby:cycle/tip

execute unless data storage lobby:state ready run fill -1 64 -1 1 64 1 minecraft:smooth_stone replace minecraft:air
execute unless data storage lobby:state ready run setworldspawn 0 65 0
execute unless data storage lobby:state ready run data modify storage lobby:state ready set value 1b