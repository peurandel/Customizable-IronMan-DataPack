# Safely back up existing offhand item (totem/shield/etc.) before equipping combat controller
data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
execute unless items entity @s weapon.offhand *[minecraft:custom_data~{prd_ironman_ctrl:1b}] if data entity @s equipment.offhand.id run data modify storage prd:ironman ctx.saved_offhand set from entity @s equipment.offhand
function prd:ironman/suit/combat_save_offhand with storage prd:ironman ctx
data remove storage prd:ironman ctx

item replace entity @s weapon.offhand with minecraft:stick[minecraft:max_stack_size=1,minecraft:item_model="minecraft:air",minecraft:custom_name={text:"Suit Combat Interface",color:"aqua",italic:false},minecraft:consumable={consume_seconds:1000000,animation:"none",has_consume_particles:false},minecraft:enchantments={"minecraft:vanishing_curse":1},minecraft:custom_data={prd_ironman_ctrl:1b}] 1
scoreboard players set @s prd.ironman.combat 1
playsound minecraft:ui.button.click player @s ~ ~ ~ 0.6 1.5
tellraw @s {text:"[IronMan] Combat Mode: ON (Right-click: Cast | Sneak+Right-click: Cycle / Unequip | F: Exit)",color:"red"}
