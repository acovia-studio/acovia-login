schedule clear lobby:cycle/ensure_nether_star
schedule function lobby:cycle/ensure_nether_star 15

title @a actionbar [{text:"Right-click the "},{text:"Server Selector", color:"aqua"}, {text:" to choose a server"}]
execute as @a[predicate=!lobby:has_menu_nether_star] run function lobby:item/menu_star
execute as @a store result score @s star_number run clear @s nether_star[custom_data={select_server:true}] 0
execute as @a if score @s star_number matches 2.. run clear @s nether_star[custom_data={select_server:true}] 0