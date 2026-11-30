advancement revoke @s only lobby:inventory_change
execute at @s run kill @e[type=minecraft:item, distance=..16, predicate=lobby:is_menu_nether_star]
execute store result score @s star_number run clear @s nether_star[custom_data={select_server:true}] 0
execute if score @s star_number matches 2.. run clear @s nether_star[custom_data={select_server:true}]
