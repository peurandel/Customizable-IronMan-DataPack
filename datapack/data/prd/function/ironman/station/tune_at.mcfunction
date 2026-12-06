execute unless block ~ ~ ~ minecraft:barrel run return 0
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][0].behavior run return run tellraw @s {text:"[IronMan] Suit Core in Slot 0 has no skill in Hotbar Slot 1 to tune.",color:"yellow"}

# Scale stats.damage, cost.energy, cost.heat by #t_num / #t_den (clamped >= 1 if originally > 0)
scoreboard players set #v prd.ironman.state 0
execute store result score #v prd.ironman.state run data get block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][0].stats.damage
execute if score #v prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state *= #t_num prd.ironman.state
execute if score #v prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state /= #t_den prd.ironman.state
execute if score #v prd.ironman.state matches 1.. store result block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][0].stats.damage int 1 run scoreboard players get #v prd.ironman.state

scoreboard players set #v prd.ironman.state 0
execute store result score #v prd.ironman.state run data get block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][0].cost.energy
execute if score #v prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state *= #t_num prd.ironman.state
execute if score #v prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state /= #t_den prd.ironman.state
execute if score #v prd.ironman.state matches 1.. store result block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][0].cost.energy int 1 run scoreboard players get #v prd.ironman.state

scoreboard players set #v prd.ironman.state 0
execute store result score #v prd.ironman.state run data get block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][0].cost.heat
execute if score #v prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state *= #t_num prd.ironman.state
execute if score #v prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state /= #t_den prd.ironman.state
execute if score #v prd.ironman.state matches 1.. store result block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][0].cost.heat int 1 run scoreboard players get #v prd.ironman.state

playsound minecraft:block.enchantment_table.use block @a[distance=..16] ~ ~ ~ 0.6 1.4
tellraw @s {text:"[IronMan] Tuned primary skill output and resource cost.",color:"aqua"}
