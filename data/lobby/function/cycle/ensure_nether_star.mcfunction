schedule clear lobby:cycle/ensure_nether_star
schedule function lobby:cycle/ensure_nether_star 15

execute as @a[predicate=!lobby:has_menu_nether_star] run function lobby:item/menu_star