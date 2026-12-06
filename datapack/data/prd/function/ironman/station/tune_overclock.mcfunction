# Overclock (+50% dmg/energy/heat = *3 /2) on primary skill in Slot 0
scoreboard players set #t_num prd.ironman.state 3
scoreboard players set #t_den prd.ironman.state 2
execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run return run tellraw @s {text:"[IronMan] Stand within 6 blocks of a Suit Station.",color:"red"}
tag @s add prd.ironman.this
execute at @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6,sort=nearest,limit=1] run function prd:ironman/station/tune_at
tag @s remove prd.ironman.this
