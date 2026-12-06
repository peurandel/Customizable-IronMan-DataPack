# Dock any valid suit core held in mainhand or offhand onto a Hall-of-Armor mannequin (/trigger prd.ironman.cmd set 33)
data remove storage prd:ironman ctx
scoreboard players set #hand prd.ironman.state 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{prd_ironman:{schema:2}}] run scoreboard players set #hand prd.ironman.state 1
execute if score #hand prd.ironman.state matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{prd_ironman:{schema:2}}] run scoreboard players set #hand prd.ironman.state 2
execute if score #hand prd.ironman.state matches 0 run tellraw @s {translate:"prd.ironman.msg.need_core_hand",fallback:"[IronMan] Hold a valid Suit Core in your hand to dock it.",color:"red"}
execute if score #hand prd.ironman.state matches 0 run return 0

execute if score #hand prd.ironman.state matches 1 run data modify storage prd:ironman ctx.core_item set from entity @s SelectedItem
execute if score #hand prd.ironman.state matches 2 run data modify storage prd:ironman ctx.core_item set from entity @s equipment.offhand

execute store result score #ok prd.ironman.state run function prd:ironman/dock/spawn_dock
execute if score #ok prd.ironman.state matches 1 if score #hand prd.ironman.state matches 1 run item replace entity @s weapon.mainhand with minecraft:air
execute if score #ok prd.ironman.state matches 1 if score #hand prd.ironman.state matches 2 run item replace entity @s weapon.offhand with minecraft:air
data remove storage prd:ironman ctx
return run scoreboard players get #ok prd.ironman.state
