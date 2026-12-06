# Triggered via /trigger prd.ironman.st_skill set <1..8> (1-based hotbar slot)
scoreboard players operation #st_slot prd.ironman.state = @s prd.ironman.st_skill
scoreboard players set @s prd.ironman.st_skill 0
scoreboard players remove #st_slot prd.ironman.state 1

execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run return run tellraw @s {text:"[IronMan] Stand within 6 blocks of a Suit Station.",color:"red"}
tag @s add prd.ironman.this
execute at @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6,sort=nearest,limit=1] run function prd:ironman/station/install_skill_at
tag @s remove prd.ironman.this
