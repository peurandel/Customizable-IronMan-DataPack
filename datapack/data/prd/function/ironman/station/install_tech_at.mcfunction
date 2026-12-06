execute unless block ~ ~ ~ minecraft:barrel run return 0
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run tellraw @s {text:"[IronMan] Place a Suit Core in Barrel Slot 0 first.",color:"red"}
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run return 0
execute unless data block ~ ~ ~ Items[{Slot:6b}].components."minecraft:custom_data".prd_ironman_tech.id run tellraw @s {text:"[IronMan] Place a Tech Module in Barrel Slot 6 first.",color:"yellow"}
execute unless data block ~ ~ ~ Items[{Slot:6b}].components."minecraft:custom_data".prd_ironman_tech.id run return 0

data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.st_core set from block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman
data modify storage prd:ironman ctx.st_tech set from block ~ ~ ~ Items[{Slot:6b}].components."minecraft:custom_data".prd_ironman_tech
execute unless data storage prd:ironman ctx.st_core.techs run data modify storage prd:ironman ctx.st_core.techs set value []

# Upsert by tech id so installing a faster flight module cleanly replaces the old flight entry
data modify storage prd:ironman ctx.tech_id set from storage prd:ironman ctx.st_tech.id
function prd:ironman/station/install_tech_upsert with storage prd:ironman ctx

data modify block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman set from storage prd:ironman ctx.st_core

# Count-safe consumption from barrel slot 6
scoreboard players set #cnt prd.ironman.state 1
execute if data block ~ ~ ~ Items[{Slot:6b}].count store result score #cnt prd.ironman.state run data get block ~ ~ ~ Items[{Slot:6b}].count
scoreboard players remove #cnt prd.ironman.state 1
execute if score #cnt prd.ironman.state matches ..0 run data remove block ~ ~ ~ Items[{Slot:6b}]
execute if score #cnt prd.ironman.state matches 1.. store result block ~ ~ ~ Items[{Slot:6b}].count int 1 run scoreboard players get #cnt prd.ironman.state

playsound minecraft:block.anvil.use block @a[distance=..16] ~ ~ ~ 0.6 1.6
tellraw @s [{text:"[IronMan] Installed Tech Module: ",color:"green"},{storage:"prd:ironman",nbt:"ctx.st_tech.id",color:"aqua"}]
data remove storage prd:ironman ctx
