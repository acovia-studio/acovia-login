# inventory_changed 钩子：背包里的未装填副本（select_server_temp）
# 在这里补回 armed 状态。armed 物品带 select_server，不会命中。
advancement revoke @s only lobby:rearm_selector
item modify entity @s container.* lobby:rearm_selector
item modify entity @s weapon.* lobby:rearm_selector
