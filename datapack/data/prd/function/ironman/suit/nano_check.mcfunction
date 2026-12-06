# Runs ONLY when tag=prd.ironman.nano_deploying (deploy_mode == 4, idle parts).
# Checks 4-tick cooldown first so 3 of 4 deploying ticks skip armor slot scans; removes tag once full.
scoreboard players add @s prd.ironman.wear_cd 1
execute unless score @s prd.ironman.wear_cd matches 4.. run return 0
scoreboard players set @s prd.ironman.wear_cd 0

scoreboard players set #missing prd.ironman.state 0
execute if entity @s[tag=prd.ironman.cfg_chest] unless items entity @s armor.chest * run scoreboard players set #missing prd.ironman.state 1
execute if score #missing prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_legs] unless items entity @s armor.legs * run scoreboard players set #missing prd.ironman.state 2
execute if score #missing prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_head] unless items entity @s armor.head * run scoreboard players set #missing prd.ironman.state 3
execute if score #missing prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_feet] unless items entity @s armor.feet * run scoreboard players set #missing prd.ironman.state 4

execute if score #missing prd.ironman.state matches 0 run tag @s remove prd.ironman.nano_deploying
execute if score #missing prd.ironman.state matches 0 run return 0

data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
execute if score #missing prd.ironman.state matches 1 run data modify storage prd:ironman ctx merge value {slot:"chest",piece:"chestplate"}
execute if score #missing prd.ironman.state matches 2 run data modify storage prd:ironman ctx merge value {slot:"legs",piece:"leggings"}
execute if score #missing prd.ironman.state matches 3 run data modify storage prd:ironman ctx merge value {slot:"head",piece:"helmet"}
execute if score #missing prd.ironman.state matches 4 run data modify storage prd:ironman ctx merge value {slot:"feet",piece:"boots"}

function prd:ironman/suit/nano_deploy_slot with storage prd:ironman ctx
data remove storage prd:ironman ctx
