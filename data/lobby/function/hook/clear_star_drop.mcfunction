advancement revoke @s only lobby:inventory_change
scoreboard players set @s stand_number 1
execute at @s run kill @e[type=minecraft:item, distance=..16, predicate=lobby:is_menu_nether_star]
execute store result score @s star_number run clear @s nether_star[custom_data={select_server:true}] 0
execute unless score @s star_number = @s stand_number run clear @s nether_star[custom_data={select_server:true}]
execute as @a[predicate=!lobby:has_menu_nether_star] run function lobby:item/menu_star