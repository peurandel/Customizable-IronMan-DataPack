# Zero-macro wall-safe binary raycast (0.8 -> 0.4 -> 0.2, never > 1 block so 1-thick walls cannot be tunneled)
# Reset #ok before each store success because failed `if` subcommands do not overwrite #ok.
scoreboard players set #ok prd.ironman.state 0
execute store success score #ok prd.ironman.state if score #f_steps prd.ironman.state matches 4.. at @s if block ^ ^ ^0.8 #prd:ironman/passable if block ^ ^1.5 ^0.8 #prd:ironman/passable run tp @s ^ ^ ^0.8
execute if score #ok prd.ironman.state matches 1 run scoreboard players remove #f_steps prd.ironman.state 4

scoreboard players set #ok prd.ironman.state 0
execute store success score #ok prd.ironman.state if score #f_steps prd.ironman.state matches 2.. at @s if block ^ ^ ^0.4 #prd:ironman/passable if block ^ ^1.5 ^0.4 #prd:ironman/passable run tp @s ^ ^ ^0.4
execute if score #ok prd.ironman.state matches 1 run scoreboard players remove #f_steps prd.ironman.state 2

execute if score #f_steps prd.ironman.state matches 1.. at @s unless block ^ ^ ^0.2 #prd:ironman/passable run return run scoreboard players set #f_crashed prd.ironman.state 1
execute if score #f_steps prd.ironman.state matches 1.. at @s unless block ^ ^1.5 ^0.2 #prd:ironman/passable run return run scoreboard players set #f_crashed prd.ironman.state 1

scoreboard players set #ok prd.ironman.state 0
execute store success score #ok prd.ironman.state if score #f_steps prd.ironman.state matches 1.. at @s run tp @s ^ ^ ^0.2
execute if score #ok prd.ironman.state matches 1 run scoreboard players remove #f_steps prd.ironman.state 1

execute if score #f_steps prd.ironman.state matches 1.. at @s run function prd:ironman/fly/step_binary
