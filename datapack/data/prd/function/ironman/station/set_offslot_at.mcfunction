execute unless block ~ ~ ~ minecraft:barrel run return 0
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run tellraw @s {text:"[IronMan] Place a Suit Core in Barrel Slot 0 first.",color:"red"}
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run return 0

execute store result block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.offslot int 1 run scoreboard players get #st_off prd.ironman.state
playsound minecraft:ui.button.click block @a[distance=..16] ~ ~ ~ 0.6 1.4
tellraw @s {text:"[IronMan] Updated Suit Core unequip hotbar slot.",color:"green"}
