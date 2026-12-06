execute unless block ~ ~ ~ minecraft:barrel run return 0
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run tellraw @s {text:"[IronMan] Place a Suit Core in Barrel Slot 0 first.",color:"red"}
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run return 0
execute unless data block ~ ~ ~ Items[{Slot:5b}].components."minecraft:custom_data".prd_ironman_skill.behavior run tellraw @s {text:"[IronMan] Place a Skill Module in Barrel Slot 5 first.",color:"yellow"}
execute unless data block ~ ~ ~ Items[{Slot:5b}].components."minecraft:custom_data".prd_ironman_skill.behavior run return 0

data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.st_core set from block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman
data modify storage prd:ironman ctx.st_skill set from block ~ ~ ~ Items[{Slot:5b}].components."minecraft:custom_data".prd_ironman_skill
execute unless data storage prd:ironman ctx.st_core.slots run data modify storage prd:ironman ctx.st_core.slots set value []
execute unless data storage prd:ironman ctx.st_core.slots[0] run data modify storage prd:ironman ctx.st_core.slots append value []
execute unless data storage prd:ironman ctx.st_core.slots[1] run data modify storage prd:ironman ctx.st_core.slots append value []
execute unless data storage prd:ironman ctx.st_core.slots[2] run data modify storage prd:ironman ctx.st_core.slots append value []
execute unless data storage prd:ironman ctx.st_core.slots[3] run data modify storage prd:ironman ctx.st_core.slots append value []
execute unless data storage prd:ironman ctx.st_core.slots[4] run data modify storage prd:ironman ctx.st_core.slots append value []
execute unless data storage prd:ironman ctx.st_core.slots[5] run data modify storage prd:ironman ctx.st_core.slots append value []
execute unless data storage prd:ironman ctx.st_core.slots[6] run data modify storage prd:ironman ctx.st_core.slots append value []
execute unless data storage prd:ironman ctx.st_core.slots[7] run data modify storage prd:ironman ctx.st_core.slots append value []
execute store result storage prd:ironman ctx.slot int 1 run scoreboard players get #st_slot prd.ironman.state

function prd:ironman/station/install_skill_slot with storage prd:ironman ctx
data modify block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman set from storage prd:ironman ctx.st_core

# Count-safe consumption from barrel slot 5
scoreboard players set #cnt prd.ironman.state 1
execute if data block ~ ~ ~ Items[{Slot:5b}].count store result score #cnt prd.ironman.state run data get block ~ ~ ~ Items[{Slot:5b}].count
scoreboard players remove #cnt prd.ironman.state 1
execute if score #cnt prd.ironman.state matches ..0 run data remove block ~ ~ ~ Items[{Slot:5b}]
execute if score #cnt prd.ironman.state matches 1.. store result block ~ ~ ~ Items[{Slot:5b}].count int 1 run scoreboard players get #cnt prd.ironman.state

playsound minecraft:block.anvil.use block @a[distance=..16] ~ ~ ~ 0.6 1.5
tellraw @s [{text:"[IronMan] Installed Skill Module: ",color:"green"},{storage:"prd:ironman",nbt:"ctx.st_skill.name",color:"gold"}]
data remove storage prd:ironman ctx
