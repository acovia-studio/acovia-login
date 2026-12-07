# 每次格式化先清空背包里的选择器，确保最后只保留 0 槽。
# 用 filtered + set_count 0 而不是 /clear，避免 clear 立刻 broadcast 导致 inventory_changed 递归。
item modify entity @s container.* lobby:clear_armed_selector
item modify entity @s container.* lobby:clear_temp_selector

item replace entity @s container.0 with nether_star
item modify entity @s container.0 lobby:armed_selector
