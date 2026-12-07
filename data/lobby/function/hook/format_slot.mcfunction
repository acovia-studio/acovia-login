# 每次格式化先清空背包里的选择器，确保最后只保留 0 槽
execute if items entity @s container.* minecraft:nether_star[minecraft:custom_data={select_server:true}] run clear @s minecraft:nether_star[minecraft:custom_data={select_server:true}]
execute if items entity @s container.* minecraft:nether_star[minecraft:custom_data={select_server_temp:true}] run clear @s minecraft:nether_star[minecraft:custom_data={select_server_temp:true}]

item replace entity @s container.0 with nether_star
item modify entity @s container.0 lobby:armed_selector
