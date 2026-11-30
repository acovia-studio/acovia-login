gamerule keep_inventory true
gamerule immediate_respawn true
gamerule spawn_mobs false

scoreboard objectives add selected_server trigger
scoreboard objectives add star_number dummy
scoreboard objectives add stand_number dummy

function lobby:cycle/clear_hook
function lobby:cycle/ensure_nether_star

execute unless data storage lobby:state ready run fill -1 64 -1 1 64 1 minecraft:smooth_stone replace minecraft:air
execute unless data storage lobby:state ready run setworldspawn 0 65 0
execute unless data storage lobby:state ready run data modify storage lobby:state ready set value 1b