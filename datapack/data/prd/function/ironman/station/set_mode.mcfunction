# Triggered via /trigger prd.ironman.st_mode set <1..5>
scoreboard players operation #st_mode prd.ironman.state = @s prd.ironman.st_mode
scoreboard players set @s prd.ironman.st_mode 0

execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run return run tellraw @s {text:"[IronMan] Stand within 6 blocks of a Suit Station.",color:"red"}
tag @s add prd.ironman.this
execute at @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6,sort=nearest,limit=1] run function prd:ironman/station/set_mode_at
tag @s remove prd.ironman.this
