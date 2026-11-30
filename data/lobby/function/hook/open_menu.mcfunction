advancement revoke @s only lobby:open_menu
scoreboard players enable @s selected_server
dialog show @s lobby:server_select
execute as @a[predicate=!lobby:has_menu_nether_star] run function lobby:item/menu_star
