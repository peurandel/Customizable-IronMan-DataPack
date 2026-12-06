# Test-only loop helper: tick autonomous parts, eject visuals & orbital pods #n times
execute unless score #n prd.ironman.state matches 1.. run return 0
scoreboard players remove #n prd.ironman.state 1
execute as @e[type=minecraft:item_display,tag=prd.ironman.part] at @s run function prd:ironman/parts/part_tick
execute as @e[type=minecraft:item_display,tag=prd.ironman.part_eject] at @s run function prd:ironman/parts/eject_tick
execute as @e[type=minecraft:marker,tag=prd.ironman.pod] at @s run function prd:ironman/orbit/pod_tick
execute if score #n prd.ironman.state matches 1.. run function prd:ironman/_test/tick_parts_n
