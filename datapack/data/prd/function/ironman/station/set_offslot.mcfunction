# Triggered via /trigger prd.ironman.st_off set <1..9> (1-based hotbar slot)
scoreboard players operation #st_off prd.ironman.state = @s prd.ironman.st_off
scoreboard players set @s prd.ironman.st_off 0
scoreboard players remove #st_off prd.ironman.state 1

execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run return run tellraw @s {text:"[IronMan] Stand within 6 blocks of a Suit Station.",color:"red"}
tag @s add prd.ironman.this
execute at @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6,sort=nearest,limit=1] run function prd:ironman/station/set_offslot_at
tag @s remove prd.ironman.this
