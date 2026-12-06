# Zero-macro wall-safe greedy binary raycast (greedy 0.8 -> 0.4 -> 0.2, never > 1 block so 1-thick walls cannot be tunneled)
# Test feet (~0), torso (~0.9), and head (~1.5) clearance so neither ceilings nor 1-block mid-height barriers can be clipped.
scoreboard players set #ok prd.ironman.state 0
execute store success score #ok prd.ironman.state if score #f_steps prd.ironman.state matches 4.. at @s positioned ^ ^ ^0.8 if block ~ ~ ~ #prd:ironman/passable if block ~ ~0.9 ~ #prd:ironman/passable if block ~ ~1.5 ~ #prd:ironman/passable run tp @s ~ ~ ~
execute if score #ok prd.ironman.state matches 1 run scoreboard players remove #f_steps prd.ironman.state 4
execute if score #ok prd.ironman.state matches 1 if score #f_steps prd.ironman.state matches 4.. run return run function prd:ironman/fly/step_binary
execute if score #ok prd.ironman.state matches 1 if score #f_steps prd.ironman.state matches ..0 run return 0

scoreboard players set #ok prd.ironman.state 0
execute store success score #ok prd.ironman.state if score #f_steps prd.ironman.state matches 2.. at @s positioned ^ ^ ^0.4 if block ~ ~ ~ #prd:ironman/passable if block ~ ~0.9 ~ #prd:ironman/passable if block ~ ~1.5 ~ #prd:ironman/passable run tp @s ~ ~ ~
execute if score #ok prd.ironman.state matches 1 run scoreboard players remove #f_steps prd.ironman.state 2
execute if score #ok prd.ironman.state matches 1 if score #f_steps prd.ironman.state matches ..0 run return 0

execute if score #f_steps prd.ironman.state matches 1.. at @s positioned ^ ^ ^0.2 unless block ~ ~ ~ #prd:ironman/passable run return run scoreboard players set #f_crashed prd.ironman.state 1
execute if score #f_steps prd.ironman.state matches 1.. at @s positioned ^ ^ ^0.2 unless block ~ ~0.9 ~ #prd:ironman/passable run return run scoreboard players set #f_crashed prd.ironman.state 1
execute if score #f_steps prd.ironman.state matches 1.. at @s positioned ^ ^ ^0.2 unless block ~ ~1.5 ~ #prd:ironman/passable run return run scoreboard players set #f_crashed prd.ironman.state 1

scoreboard players set #ok prd.ironman.state 0
execute store success score #ok prd.ironman.state if score #f_steps prd.ironman.state matches 1.. at @s run tp @s ^ ^ ^0.2
execute if score #ok prd.ironman.state matches 1 run scoreboard players remove #f_steps prd.ironman.state 1

execute if score #f_steps prd.ironman.state matches 1.. run function prd:ironman/fly/step_binary
