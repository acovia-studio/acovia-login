schedule clear lobby:cycle/ensure_nether_star
schedule function lobby:cycle/ensure_nether_star 15

execute as @a[predicate=!lobby:has_menu_nether_star] run give @s nether_star[item_name={text:"Server List", color:"aqua"}, minecraft:consumable={animation:"none", sound:"minecraft:item.book.page_turn", has_consume_particles:false, consume_seconds:0}, custom_data={select_server:true}]