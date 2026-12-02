advancement revoke @s only lobby:tick_listener/selected_server

execute if score @s selected_server matches 1 run function lobby:transfer/acovia
execute if score @s selected_server matches 2 run function lobby:transfer/kasomi
scoreboard players reset @s selected_server