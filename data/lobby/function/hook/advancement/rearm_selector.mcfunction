# inventory_changed 钩子：背包里出现未装填副本（select_server_temp）时，
# 延迟 1 tick 再补回 armed，避免客户端在延迟下对补回的 consumable 再 use 一次。
advancement revoke @s only lobby:rearm_selector
schedule function lobby:item/rearm_selectors 1t
