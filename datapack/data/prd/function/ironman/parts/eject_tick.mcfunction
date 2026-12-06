# 0-macro brief fly-away animation for detached MK42 armor parts
scoreboard players remove @s prd.ironman.p_life 1
execute if score @s prd.ironman.p_life matches ..0 run return run kill @s
tp @s ^ ^0.2 ^-0.45 ~ ~
particle minecraft:electric_spark ~ ~ ~ 0.06 0.06 0.06 0.01 1
particle minecraft:cloud ~ ~ ~ 0.04 0.04 0.04 0.01 1
