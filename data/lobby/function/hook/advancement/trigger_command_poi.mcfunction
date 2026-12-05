advancement revoke @s only lobby:tick_listener/trigger_command_poi
scoreboard players add @s command_poi 0
scoreboard players enable @s command_poi

execute if score @s command_poi matches 0 run return run function lobby:poi_command/initialize_player
execute if score @s command_poi matches 32 run return run function lobby:poi_command/restore_menu_star
execute if score @s command_poi matches 64 run return run function lobby:poi_command/switch_to_acovia
execute if score @s command_poi matches 65 run return run function lobby:poi_command/switch_to_kasomi

execute if score @s command_poi matches 2..127 run return run function lobby:poi_command/reserved_state

function lobby:poi_command/reserved_state
