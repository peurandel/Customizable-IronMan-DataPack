# Triggered via /trigger prd.ironman.st_off set <1..9> (1-based hotbar slot)
scoreboard players operation #st_off prd.ironman.state = @s prd.ironman.st_off
scoreboard players set @s prd.ironman.st_off 0
scoreboard players enable @s prd.ironman.st_off
scoreboard players remove #st_off prd.ironman.state 1
execute unless score #st_off prd.ironman.state matches 0..8 run return 0

execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run tellraw @s {text:"[IronMan] Stand within 6 blocks of a Suit Station.",color:"red"}
execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run return 0
execute at @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6,sort=nearest,limit=1] run function prd:ironman/station/set_offslot_at
