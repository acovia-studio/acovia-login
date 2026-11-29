advancement revoke @s only lobby:inventory_change
execute at @s run kill @e[type=minecraft:item, distance=..16, predicate=lobby:is_menu_nether_star]
function lobby:hook/open_menu