# Dock storage prd:ironman ctx.core_item into a world minecraft:mannequin stand owned by @s
# Returns 1 on success, 0 on failure.
execute unless score @s prd.ironman.pid matches 1.. run function prd:ironman/player/ensure_pid
execute unless data storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman{schema:2} run return 0

data remove storage prd:ironman ctx.core_item.Slot
data modify storage prd:ironman ctx.core_item.count set value 1
data modify storage prd:ironman ctx.core set from storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman

scoreboard players add #next_dock prd.ironman.state 1
scoreboard players operation #did prd.ironman.state = #next_dock prd.ironman.state
scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid
execute store result storage prd:ironman ctx.did int 1 run scoreboard players get #did prd.ironman.state
function prd:ironman/dock/save_db with storage prd:ironman ctx

# Spawn in front if passable, else at pilot's feet
scoreboard players set #dock_spawned prd.ironman.state 0
execute rotated ~ 0 positioned ^ ^ ^1.2 if block ~ ~ ~ #prd:ironman/passable if block ~ ~1 ~ #prd:ironman/passable summon minecraft:mannequin run function prd:ironman/dock/init_dock
execute if score #dock_spawned prd.ironman.state matches 0 rotated ~ 0 summon minecraft:mannequin run function prd:ironman/dock/init_dock

playsound minecraft:block.anvil.place player @s ~ ~ ~ 0.35 1.6
tellraw @s [{translate:"prd.ironman.msg.dock_placed",fallback:"[IronMan] Suit docked: ",color:"aqua"},{nbt:"ctx.core.name",storage:"prd:ironman",color:"gold"}]
return 1
