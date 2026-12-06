data remove storage prd:ironman ctx
scoreboard players set #hand prd.ironman.state 0

execute if items entity @s weapon.mainhand *[minecraft:custom_data~{prd_ironman:{schema:2}}] run scoreboard players set #hand prd.ironman.state 1
execute if score #hand prd.ironman.state matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{prd_ironman:{schema:2}}] run scoreboard players set #hand prd.ironman.state 2
execute if score #hand prd.ironman.state matches 0 run return 0

execute if score #hand prd.ironman.state matches 1 run data modify storage prd:ironman ctx.core_item set from entity @s SelectedItem
execute if score #hand prd.ironman.state matches 2 run data modify storage prd:ironman ctx.core_item set from entity @s equipment.offhand

execute store result score #ok prd.ironman.state run function prd:ironman/suit/equip_core
# Remove core from hand ONLY when equip succeeded (prevents item loss on gantry/mode rejection)
execute if score #ok prd.ironman.state matches 1 if score #hand prd.ironman.state matches 1 run item replace entity @s weapon.mainhand with minecraft:air
execute if score #ok prd.ironman.state matches 1 if score #hand prd.ironman.state matches 2 run item replace entity @s weapon.offhand with minecraft:air
data remove storage prd:ironman ctx
return run scoreboard players get #ok prd.ironman.state
