schedule clear lobby:cycle/clear_hook
schedule function lobby:cycle/clear_hook 1200

advancement revoke @a[advancements={lobby:under_border=true}] only lobby:under_border
advancement revoke @a[advancements={lobby:use_selector=true}] only lobby:use_selector
advancement revoke @a[advancements={lobby:inventory_change=true}] only lobby:inventory_change
advancement revoke @a[advancements={lobby:selected_server=true}] only lobby:selected_server