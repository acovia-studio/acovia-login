schedule clear lobby:cycle/clear_hook
schedule function lobby:cycle/clear_hook 60

advancement revoke @a[advancements={lobby:open_menu=true}] only lobby:open_menu
advancement revoke @a[advancements={lobby:inventory_change=true}] only lobby:inventory_change