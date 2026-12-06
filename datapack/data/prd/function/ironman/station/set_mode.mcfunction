# Triggered via /trigger prd.ironman.st_mode set <1..5>
scoreboard players operation #st_mode prd.ironman.state = @s prd.ironman.st_mode
scoreboard players set @s prd.ironman.st_mode 0
scoreboard players enable @s prd.ironman.st_mode
execute unless score #st_mode prd.ironman.state matches 1..5 run return 0

execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run tellraw @s {text:"[IronMan] Stand within 6 blocks of a Suit Station.",color:"red"}
execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run return 0
execute at @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6,sort=nearest,limit=1] run function prd:ironman/station/set_mode_at
