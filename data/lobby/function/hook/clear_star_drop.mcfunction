advancement revoke @s only lobby:inventory_change
clear @s nether_star[custom_data={select_server: true}]
execute at @s run kill @e[type=minecraft:item, distance=..16, predicate=lobby:is_menu_nether_star]