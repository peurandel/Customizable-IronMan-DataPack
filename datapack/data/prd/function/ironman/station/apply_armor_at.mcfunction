execute unless block ~ ~ ~ minecraft:barrel run return 0
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run tellraw @s {text:"[IronMan] Place a Suit Core in Barrel Slot 0 first.",color:"red"}
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run return 0

data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.st_core set from block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman
scoreboard players set #installed prd.ironman.state 0

function prd:ironman/station/apply_armor_slot {slot:1,piece:"helmet"}
function prd:ironman/station/apply_armor_slot {slot:2,piece:"chestplate"}
function prd:ironman/station/apply_armor_slot {slot:3,piece:"leggings"}
function prd:ironman/station/apply_armor_slot {slot:4,piece:"boots"}

execute if score #installed prd.ironman.state matches 1.. run data modify block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman set from storage prd:ironman ctx.st_core
execute if score #installed prd.ironman.state matches 1.. run playsound minecraft:block.anvil.use block @a[distance=..16] ~ ~ ~ 0.6 1.2
execute if score #installed prd.ironman.state matches 1.. run tellraw @s {text:"[IronMan] Installed physical armor pieces into Suit Core.",color:"green"}
execute if score #installed prd.ironman.state matches 0 run tellraw @s {text:"[IronMan] Place armor items in Barrel Slots 1-4 (Helmet/Chest/Legs/Boots).",color:"yellow"}
data remove storage prd:ironman ctx
