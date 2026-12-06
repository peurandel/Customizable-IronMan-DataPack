# Runs ONLY when deploy_mode == 4 (nano_deploy).
# 0 macros/tick once all configured pieces are equipped, and 0 macros during 4-tick cooldown ticks.
scoreboard players set #missing prd.ironman.state 0
execute if entity @s[tag=prd.ironman.cfg_chest] unless items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #missing prd.ironman.state 1
execute if score #missing prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_legs] unless items entity @s armor.legs *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #missing prd.ironman.state 2
execute if score #missing prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_head] unless items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #missing prd.ironman.state 3
execute if score #missing prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_feet] unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #missing prd.ironman.state 4

execute if score #missing prd.ironman.state matches 0 run return run scoreboard players set @s prd.ironman.wear_cd 0

scoreboard players add @s prd.ironman.wear_cd 1
execute unless score @s prd.ironman.wear_cd matches 4.. run return 0
scoreboard players set @s prd.ironman.wear_cd 0

data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
execute if score #missing prd.ironman.state matches 1 run data modify storage prd:ironman ctx merge value {slot:"chest",piece:"chestplate"}
execute if score #missing prd.ironman.state matches 2 run data modify storage prd:ironman ctx merge value {slot:"legs",piece:"leggings"}
execute if score #missing prd.ironman.state matches 3 run data modify storage prd:ironman ctx merge value {slot:"head",piece:"helmet"}
execute if score #missing prd.ironman.state matches 4 run data modify storage prd:ironman ctx merge value {slot:"feet",piece:"boots"}

tag @s add prd.ironman.this
function prd:ironman/suit/nano_deploy_slot with storage prd:ironman ctx
tag @s remove prd.ironman.this
data remove storage prd:ironman ctx
