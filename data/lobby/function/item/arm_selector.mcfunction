# 手动/重载恢复：先补回未装填副本，再把所有 select_server 物品重写成当前
# armed 模板，顺带升级旧版本（包括旧版未装填副本）。
item modify entity @a container.* lobby:rearm_selector
item modify entity @a weapon.* lobby:rearm_selector
item modify entity @a container.* lobby:force_armed_selector
item modify entity @a weapon.* lobby:force_armed_selector
