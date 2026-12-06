# Self-halting 1t schedule loop for autonomous MK42 parts and eject visuals
execute as @e[type=minecraft:item_display,tag=prd.ironman.part] at @s run function prd:ironman/parts/part_tick
execute as @e[type=minecraft:item_display,tag=prd.ironman.part_eject] at @s run function prd:ironman/parts/eject_tick
scoreboard players set #loop_parts prd.ironman.state 0
execute if entity @e[type=minecraft:item_display,tag=prd.ironman.part] run scoreboard players set #loop_parts prd.ironman.state 1
execute if score #loop_parts prd.ironman.state matches 0 if entity @e[type=minecraft:item_display,tag=prd.ironman.part_eject] run scoreboard players set #loop_parts prd.ironman.state 1
execute if score #loop_parts prd.ironman.state matches 1 run schedule function prd:ironman/loop/parts 1t replace
