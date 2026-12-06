execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run tellraw @s {text:"[IronMan] Stand within 6 blocks of a Suit Station.",color:"red"}
execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run return 0
execute at @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6,sort=nearest,limit=1] run function prd:ironman/station/install_tech_at
