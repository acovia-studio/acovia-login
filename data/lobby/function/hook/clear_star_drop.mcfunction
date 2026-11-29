advancement revoke @s only lobby:inventory_change
execute at @s run kill @e[type=minecraft:item, distance=..16, predicate=lobby:is_menu_nether_star]
execute as @a[predicate=!lobby:has_menu_nether_star] run function lobby:item/menu_star