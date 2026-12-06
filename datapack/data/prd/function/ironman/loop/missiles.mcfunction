# Self-halting 1t schedule loop for active homing missiles
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
execute store success score #loop_missiles prd.ironman.state if entity @e[type=minecraft:marker,tag=prd.ironman.proj.missile]
execute if score #loop_missiles prd.ironman.state matches 1 run schedule function prd:ironman/loop/missiles 1t replace
