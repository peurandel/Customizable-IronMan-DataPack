# Verify slot actually holds a suit piece (blocks non-suit armor nano-duplication exploit)
$execute unless items entity @s armor.$(slot) *[minecraft:custom_data~{prd_ironman_armor:1b}] run return 0

scoreboard players set #max prd.ironman.state 0
scoreboard players set #dmg prd.ironman.state 0
$execute if score @s prd.ironman.deploy_mode matches 4 if score @s prd.ironman.uses_nano matches 1 if data storage prd:ironman ctx.eq.$(slot).components."minecraft:max_damage" store result score #max prd.ironman.state run data get storage prd:ironman ctx.eq.$(slot).components."minecraft:max_damage"
$execute if score @s prd.ironman.deploy_mode matches 4 if score @s prd.ironman.uses_nano matches 1 if data storage prd:ironman ctx.eq.$(slot).components."minecraft:damage" store result score #dmg prd.ironman.state run data get storage prd:ironman ctx.eq.$(slot).components."minecraft:damage"

execute if score @s prd.ironman.deploy_mode matches 4 if score @s prd.ironman.uses_nano matches 1 if score #max prd.ironman.state matches 1.. run scoreboard players operation #max prd.ironman.state -= #dmg prd.ironman.state
execute if score @s prd.ironman.deploy_mode matches 4 if score @s prd.ironman.uses_nano matches 1 if score #max prd.ironman.state matches 1.. run scoreboard players operation @s prd.ironman.nano += #max prd.ironman.state

$item replace entity @s armor.$(slot) with minecraft:air
