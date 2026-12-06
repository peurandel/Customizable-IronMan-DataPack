# 0-macro hot-path tick for all online players, active projectiles, autonomous parts, and Suit Stations
scoreboard players add #tick_cnt prd.ironman.state 1
execute if score #tick_cnt prd.ironman.state matches 20.. run scoreboard players set #tick_cnt prd.ironman.state 0
scoreboard players add #tick4 prd.ironman.state 1
execute if score #tick4 prd.ironman.state matches 4.. run scoreboard players set #tick4 prd.ironman.state 0

execute as @a at @s run function prd:ironman/player/tick
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
execute as @e[type=minecraft:item_display,tag=prd.ironman.part] at @s run function prd:ironman/parts/part_tick
execute as @e[type=minecraft:item_display,tag=prd.ironman.part_eject] at @s run function prd:ironman/parts/eject_tick
execute as @e[type=minecraft:marker,tag=prd.ironman.pod] at @s run function prd:ironman/orbit/pod_tick
execute as @e[type=minecraft:marker,tag=prd.ironman.station_init] at @s run function prd:ironman/station/init_marker
execute if score #tick_cnt prd.ironman.state matches 0 as @e[type=minecraft:marker,tag=prd.ironman.station] at @s run function prd:ironman/station/tick
