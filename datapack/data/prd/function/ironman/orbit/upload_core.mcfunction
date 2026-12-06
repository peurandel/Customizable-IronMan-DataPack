# Upload held suit core into Veronica orbital reserve (1 slot per pilot, zero overwrite/dupe)
execute unless score @s prd.ironman.pid matches 1.. run function prd:ironman/player/ensure_pid

data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
function prd:ironman/orbit/load_core with storage prd:ironman ctx
scoreboard players set #full prd.ironman.state 0
execute if data storage prd:ironman ctx.core_item.id run scoreboard players set #full prd.ironman.state 1
execute if score #full prd.ironman.state matches 1 run tellraw @s {translate:"prd.ironman.msg.orbit_full",fallback:"[Veronica] Orbital reserve already holds a suit core. Drop it first.",color:"red"}
execute if score #full prd.ironman.state matches 1 run data remove storage prd:ironman ctx
execute if score #full prd.ironman.state matches 1 run return 0

scoreboard players set #hand prd.ironman.state 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{prd_ironman:{schema:2}}] run scoreboard players set #hand prd.ironman.state 1
execute if score #hand prd.ironman.state matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{prd_ironman:{schema:2}}] run scoreboard players set #hand prd.ironman.state 2
execute if score #hand prd.ironman.state matches 0 run tellraw @s {translate:"prd.ironman.msg.need_core_hand",fallback:"[IronMan] Hold a valid Suit Core in your hand.",color:"red"}
execute if score #hand prd.ironman.state matches 0 run data remove storage prd:ironman ctx
execute if score #hand prd.ironman.state matches 0 run return 0

execute if score #hand prd.ironman.state matches 1 run data modify storage prd:ironman ctx.core_item set from entity @s SelectedItem
execute if score #hand prd.ironman.state matches 2 run data modify storage prd:ironman ctx.core_item set from entity @s equipment.offhand
data remove storage prd:ironman ctx.core_item.Slot
data modify storage prd:ironman ctx.core_item.count set value 1

scoreboard players add #next_orbit prd.ironman.state 1
execute store result storage prd:ironman ctx.seq int 1 run scoreboard players get #next_orbit prd.ironman.state
function prd:ironman/orbit/save_core with storage prd:ironman ctx
execute if score #hand prd.ironman.state matches 1 run item replace entity @s weapon.mainhand with minecraft:air
execute if score #hand prd.ironman.state matches 2 run item replace entity @s weapon.offhand with minecraft:air
data remove storage prd:ironman ctx

playsound minecraft:block.beacon.power_select player @s ~ ~ ~ 0.7 1.5
tellraw @s {translate:"prd.ironman.msg.orbit_uploaded",fallback:"[Veronica] Suit core uploaded to orbital reserve.",color:"aqua"}
return 1
