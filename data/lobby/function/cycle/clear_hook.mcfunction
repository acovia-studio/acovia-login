schedule clear lobby:cycle/clear_hook
schedule function lobby:cycle/clear_hook 1200

advancement revoke @a[advancements={lobby:tick_listener/under_border=true}] only lobby:tick_listener/under_border
advancement revoke @a[advancements={lobby:use_selector=true}] only lobby:use_selector
advancement revoke @a[advancements={lobby:inventory_change=true}] only lobby:inventory_change
advancement revoke @a[advancements={lobby:tick_listener/selected_server=true}] only lobby:tick_listener/selected_server