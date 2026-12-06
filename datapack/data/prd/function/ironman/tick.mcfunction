# 0-macro hot-path tick for all online players, active projectiles, and Suit Stations
execute as @a at @s run function prd:ironman/player/tick
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
execute as @e[type=minecraft:marker,tag=prd.ironman.station_init] at @s run function prd:ironman/station/init_marker
execute as @e[type=minecraft:marker,tag=prd.ironman.station] at @s run function prd:ironman/station/tick
