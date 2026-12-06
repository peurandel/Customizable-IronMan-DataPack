# Per-part autonomous detach/recall for MK42 (remote_parts_summon, deploy_mode == 3)
# /trigger prd.ironman.part_cmd: 1=Head, 2=Chest, 3=Legs, 4=Feet, 5=Recall All
scoreboard players operation #pcmd prd.ironman.state = @s prd.ironman.part_cmd
scoreboard players set @s prd.ironman.part_cmd 0
scoreboard players enable @s prd.ironman.part_cmd
execute unless score #pcmd prd.ironman.state matches 1..5 run return 0

execute unless entity @s[tag=prd.ironman.wearing] run tellraw @s {translate:"prd.ironman.msg.parts_mode_req",fallback:"[IronMan] Requires an active MK42 (remote_parts_summon) suit.",color:"red"}
execute unless entity @s[tag=prd.ironman.wearing] run return 0
execute unless score @s prd.ironman.deploy_mode matches 3 run tellraw @s {translate:"prd.ironman.msg.parts_mode_req",fallback:"[IronMan] Requires an active MK42 (remote_parts_summon) suit.",color:"red"}
execute unless score @s prd.ironman.deploy_mode matches 3 run return 0

data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
function prd:ironman/suit/unequip_load_db with storage prd:ironman ctx
data modify storage prd:ironman ctx.core set from storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman
scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid

# 1 = Toggle Head
scoreboard players set #worn prd.ironman.state 0
execute if score #pcmd prd.ironman.state matches 1 if items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #worn prd.ironman.state 1
execute if score #pcmd prd.ironman.state matches 1 if score #worn prd.ironman.state matches 1 run data modify storage prd:ironman ctx.item set from entity @s equipment.head
execute if score #pcmd prd.ironman.state matches 1 if score #worn prd.ironman.state matches 1 positioned ~ ~1.5 ~ run function prd:ironman/parts/spawn_eject
execute if score #pcmd prd.ironman.state matches 1 if score #worn prd.ironman.state matches 1 run item replace entity @s armor.head with minecraft:air
execute if score #pcmd prd.ironman.state matches 1 if score #worn prd.ironman.state matches 1 run playsound minecraft:block.piston.extend player @s ~ ~ ~ 0.5 1.5
execute if score #pcmd prd.ironman.state matches 1 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_head] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.helmet.item
execute if score #pcmd prd.ironman.state matches 1 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_head] run scoreboard players set #spawn_slot prd.ironman.state 1
execute if score #pcmd prd.ironman.state matches 1 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_head] run scoreboard players set #spawn_delay prd.ironman.state 0
execute if score #pcmd prd.ironman.state matches 1 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_head] positioned ~6 ~6 ~6 run function prd:ironman/parts/spawn_part

# 2 = Toggle Chest
scoreboard players set #worn prd.ironman.state 0
execute if score #pcmd prd.ironman.state matches 2 if items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #worn prd.ironman.state 1
execute if score #pcmd prd.ironman.state matches 2 if score #worn prd.ironman.state matches 1 run data modify storage prd:ironman ctx.item set from entity @s equipment.chest
execute if score #pcmd prd.ironman.state matches 2 if score #worn prd.ironman.state matches 1 positioned ~ ~1.1 ~ run function prd:ironman/parts/spawn_eject
execute if score #pcmd prd.ironman.state matches 2 if score #worn prd.ironman.state matches 1 run item replace entity @s armor.chest with minecraft:air
execute if score #pcmd prd.ironman.state matches 2 if score #worn prd.ironman.state matches 1 run playsound minecraft:block.piston.extend player @s ~ ~ ~ 0.5 1.3
execute if score #pcmd prd.ironman.state matches 2 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_chest] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.chestplate.item
execute if score #pcmd prd.ironman.state matches 2 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_chest] run scoreboard players set #spawn_slot prd.ironman.state 2
execute if score #pcmd prd.ironman.state matches 2 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_chest] run scoreboard players set #spawn_delay prd.ironman.state 0
execute if score #pcmd prd.ironman.state matches 2 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_chest] positioned ~-6 ~5 ~6 run function prd:ironman/parts/spawn_part

# 3 = Toggle Legs
scoreboard players set #worn prd.ironman.state 0
execute if score #pcmd prd.ironman.state matches 3 if items entity @s armor.legs *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #worn prd.ironman.state 1
execute if score #pcmd prd.ironman.state matches 3 if score #worn prd.ironman.state matches 1 run data modify storage prd:ironman ctx.item set from entity @s equipment.legs
execute if score #pcmd prd.ironman.state matches 3 if score #worn prd.ironman.state matches 1 positioned ~ ~0.6 ~ run function prd:ironman/parts/spawn_eject
execute if score #pcmd prd.ironman.state matches 3 if score #worn prd.ironman.state matches 1 run item replace entity @s armor.legs with minecraft:air
execute if score #pcmd prd.ironman.state matches 3 if score #worn prd.ironman.state matches 1 run playsound minecraft:block.piston.extend player @s ~ ~ ~ 0.5 1.2
execute if score #pcmd prd.ironman.state matches 3 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_legs] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.leggings.item
execute if score #pcmd prd.ironman.state matches 3 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_legs] run scoreboard players set #spawn_slot prd.ironman.state 4
execute if score #pcmd prd.ironman.state matches 3 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_legs] run scoreboard players set #spawn_delay prd.ironman.state 0
execute if score #pcmd prd.ironman.state matches 3 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_legs] positioned ~6 ~4 ~-6 run function prd:ironman/parts/spawn_part

# 4 = Toggle Feet
scoreboard players set #worn prd.ironman.state 0
execute if score #pcmd prd.ironman.state matches 4 if items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #worn prd.ironman.state 1
execute if score #pcmd prd.ironman.state matches 4 if score #worn prd.ironman.state matches 1 run data modify storage prd:ironman ctx.item set from entity @s equipment.feet
execute if score #pcmd prd.ironman.state matches 4 if score #worn prd.ironman.state matches 1 positioned ~ ~0.2 ~ run function prd:ironman/parts/spawn_eject
execute if score #pcmd prd.ironman.state matches 4 if score #worn prd.ironman.state matches 1 run item replace entity @s armor.feet with minecraft:air
execute if score #pcmd prd.ironman.state matches 4 if score #worn prd.ironman.state matches 1 run playsound minecraft:block.piston.extend player @s ~ ~ ~ 0.5 1.1
execute if score #pcmd prd.ironman.state matches 4 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_feet] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.boots.item
execute if score #pcmd prd.ironman.state matches 4 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_feet] run scoreboard players set #spawn_slot prd.ironman.state 8
execute if score #pcmd prd.ironman.state matches 4 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_feet] run scoreboard players set #spawn_delay prd.ironman.state 0
execute if score #pcmd prd.ironman.state matches 4 if score #worn prd.ironman.state matches 0 if entity @s[tag=prd.ironman.cfg_feet] positioned ~-6 ~3 ~-6 run function prd:ironman/parts/spawn_part

# 5 = Recall All missing configured parts
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_feet] unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.boots.item
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_feet] unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #spawn_slot prd.ironman.state 8
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_feet] unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #spawn_delay prd.ironman.state 0
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_feet] unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] positioned ~-6 ~3 ~-6 run function prd:ironman/parts/spawn_part

execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_legs] unless items entity @s armor.legs *[minecraft:custom_data~{prd_ironman_armor:1b}] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.leggings.item
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_legs] unless items entity @s armor.legs *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #spawn_slot prd.ironman.state 4
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_legs] unless items entity @s armor.legs *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #spawn_delay prd.ironman.state 2
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_legs] unless items entity @s armor.legs *[minecraft:custom_data~{prd_ironman_armor:1b}] positioned ~6 ~4 ~-6 run function prd:ironman/parts/spawn_part

execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_chest] unless items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.chestplate.item
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_chest] unless items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #spawn_slot prd.ironman.state 2
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_chest] unless items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #spawn_delay prd.ironman.state 4
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_chest] unless items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] positioned ~-6 ~5 ~6 run function prd:ironman/parts/spawn_part

execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_head] unless items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.helmet.item
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_head] unless items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #spawn_slot prd.ironman.state 1
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_head] unless items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #spawn_delay prd.ironman.state 6
execute if score #pcmd prd.ironman.state matches 5 if entity @s[tag=prd.ironman.cfg_head] unless items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] positioned ~6 ~6 ~6 run function prd:ironman/parts/spawn_part

function prd:ironman/parts/sync_mask
data remove storage prd:ironman ctx
return 1
