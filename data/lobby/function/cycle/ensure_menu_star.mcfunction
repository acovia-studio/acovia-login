schedule clear lobby:cycle/ensure_menu_star
schedule function lobby:cycle/ensure_menu_star 30

execute as @a unless predicate lobby:has_menu_star run function lobby:hook/format_slot