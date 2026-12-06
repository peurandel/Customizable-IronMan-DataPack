execute unless block ~ ~ ~ minecraft:barrel run return 0
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run tellraw @s {text:"[IronMan] Place a Suit Core in Barrel Slot 0 first.",color:"red"}
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run return 0

data modify block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.resources.energy.current set from block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.resources.energy.max
data modify block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.resources.nano.current set from block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.resources.nano.max
data modify block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.resources.ammo.current set from block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.resources.ammo.max
data modify block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.resources.heat.current set value 0

playsound minecraft:block.beacon.power_select block @a[distance=..16] ~ ~ ~ 0.7 1.3
tellraw @s {text:"[IronMan] Suit Core fully recharged and resupplied.",color:"green"}
