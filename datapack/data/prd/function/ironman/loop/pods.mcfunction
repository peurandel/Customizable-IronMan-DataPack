# Self-halting 1t schedule loop for Veronica orbital drop pods
execute as @e[type=minecraft:marker,tag=prd.ironman.pod] at @s run function prd:ironman/orbit/pod_tick
execute store success score #loop_pods prd.ironman.state if entity @e[type=minecraft:marker,tag=prd.ironman.pod]
execute if score #loop_pods prd.ironman.state matches 1 run schedule function prd:ironman/loop/pods 1t replace
