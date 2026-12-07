advancement revoke @s only lobby:inventory_change

# 每次背包变化都重新格式化：清掉所有选择器，只保留 0 槽一个
function lobby:hook/format_slot
execute at @s run kill @e[type=minecraft:item, distance=..16, predicate=lobby:is_menu_nether_star]
