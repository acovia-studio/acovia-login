gamerule keep_inventory true
gamerule immediate_respawn true
gamerule spawn_mobs false

function lobby:cycle/clear_hook
function lobby:cycle/ensure_nether_star

execute unless data storage lobby:state ready run fill -1 64 -1 1 64 1 minecraft:smooth_stone replace minecraft:air
execute unless data storage lobby:state ready run setworldspawn 1 65 1
execute unless data storage lobby:state ready run data modify storage lobby:state ready set value 1b
