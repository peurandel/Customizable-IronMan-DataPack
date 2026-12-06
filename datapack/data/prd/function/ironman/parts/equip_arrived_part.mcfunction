# Equip the arrived MK42 armor piece onto the pilot and update arrived_mask
# Never overwrite manual non-suit player armor (e.g. Elytra / Turtle Shell / custom helmet)
scoreboard players set #slot_blocked prd.ironman.state 0
execute if score #part_slot prd.ironman.state matches 1 if items entity @s armor.head * unless items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #slot_blocked prd.ironman.state 1
execute if score #part_slot prd.ironman.state matches 2 if items entity @s armor.chest * unless items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #slot_blocked prd.ironman.state 1
execute if score #part_slot prd.ironman.state matches 4 if items entity @s armor.legs * unless items entity @s armor.legs *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #slot_blocked prd.ironman.state 1
execute if score #part_slot prd.ironman.state matches 8 if items entity @s armor.feet * unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #slot_blocked prd.ironman.state 1
execute if score #slot_blocked prd.ironman.state matches 1 run return 0

data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
function prd:ironman/suit/unequip_load_db with storage prd:ironman ctx

execute if score #part_slot prd.ironman.state matches 1 run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman.armor.helmet.item
execute if score #part_slot prd.ironman.state matches 1 run data modify storage prd:ironman ctx.slot set value "head"

execute if score #part_slot prd.ironman.state matches 2 run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman.armor.chestplate.item
execute if score #part_slot prd.ironman.state matches 2 run data modify storage prd:ironman ctx.slot set value "chest"

execute if score #part_slot prd.ironman.state matches 4 run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman.armor.leggings.item
execute if score #part_slot prd.ironman.state matches 4 run data modify storage prd:ironman ctx.slot set value "legs"

execute if score #part_slot prd.ironman.state matches 8 run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman.armor.boots.item
execute if score #part_slot prd.ironman.state matches 8 run data modify storage prd:ironman ctx.slot set value "feet"

tag @s add prd.ironman.this
function prd:ironman/suit/wear_piece
tag @s remove prd.ironman.this
data remove storage prd:ironman ctx

# Deterministically recompute arrived_mask (0..15)
scoreboard players operation #prev_mask prd.ironman.state = @s prd.ironman.arrived_mask
function prd:ironman/parts/sync_mask

playsound minecraft:item.armor.equip_iron player @s ~ ~ ~ 0.8 1.2
playsound minecraft:block.piston.contract player @s ~ ~ ~ 0.4 1.6
particle minecraft:electric_spark ~ ~1 ~ 0.3 0.5 0.3 0.05 10

# Assembly complete notification when mask transitions to 15 (0b1111)
execute if score #prev_mask prd.ironman.state matches ..14 if score @s prd.ironman.arrived_mask matches 15 run scoreboard players set @s prd.ironman.parts_timer 0
execute if score #prev_mask prd.ironman.state matches ..14 if score @s prd.ironman.arrived_mask matches 15 run playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.7 1.5
execute if score #prev_mask prd.ironman.state matches ..14 if score @s prd.ironman.arrived_mask matches 15 run tellraw @s {translate:"prd.ironman.msg.parts_complete",fallback:"[IronMan] All autonomous parts assembled!",color:"aqua"}
