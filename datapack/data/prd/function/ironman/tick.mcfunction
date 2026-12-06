# 0-macro hot-path tick for all online players and active suit projectiles
execute as @a at @s run function prd:ironman/player/tick
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
