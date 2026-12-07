advancement revoke @s only lobby:inventory_change

execute unless predicate lobby:has_menu_star run function lobby:hook/format_slot
execute at @s run kill @e[type=minecraft:item, distance=..16, predicate=lobby:is_menu_nether_star]
