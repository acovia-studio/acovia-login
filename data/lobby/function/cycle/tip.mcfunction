schedule clear lobby:cycle/tip
schedule function lobby:cycle/tip 20

execute unless data storage lobby:state maintenance run title @a actionbar [{text:"Right-click the "},{text:"Server Selector", color:"aqua"}, {text:" to choose a server"}]
execute if data storage lobby:state maintenance run title @a actionbar {text:"The server is under maintenance", color:"#ff8f00"}