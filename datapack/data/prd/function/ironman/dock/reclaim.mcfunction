# Reclaim nearest owned mannequin suit dock back into an intact core item (/trigger prd.ironman.cmd set 31)
execute unless score @s prd.ironman.pid matches 1.. run function prd:ironman/player/ensure_pid
execute unless entity @e[type=minecraft:mannequin,tag=prd.ironman.dock,distance=..5] run tellraw @s {translate:"prd.ironman.msg.dock_none",fallback:"[IronMan] No docked suit within 5 blocks.",color:"red"}
execute unless entity @e[type=minecraft:mannequin,tag=prd.ironman.dock,distance=..5] run return 0

execute as @e[type=minecraft:mannequin,tag=prd.ironman.dock,distance=..5,sort=nearest,limit=1] run tag @s add prd.ironman.dock_target
scoreboard players operation #dock_owner prd.ironman.state = @e[tag=prd.ironman.dock_target,limit=1] prd.ironman.p_owner
execute unless score #dock_owner prd.ironman.state = @s prd.ironman.pid run tag @e[tag=prd.ironman.dock_target] remove prd.ironman.dock_target
execute unless score #dock_owner prd.ironman.state = @s prd.ironman.pid run tellraw @s {translate:"prd.ironman.msg.dock_not_owner",fallback:"[IronMan] This docked suit belongs to another pilot.",color:"red"}
execute unless score #dock_owner prd.ironman.state = @s prd.ironman.pid run return 0

data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.did int 1 run scoreboard players get @e[tag=prd.ironman.dock_target,limit=1] prd.ironman.dock_id
function prd:ironman/dock/load_db with storage prd:ironman ctx
function prd:ironman/dock/clear_db with storage prd:ironman ctx
kill @e[tag=prd.ironman.dock_target]

tag @s add prd.ironman.this
execute if data storage prd:ironman ctx.core_item.id run function prd:ironman/suit/return_core_item
tag @s remove prd.ironman.this
data remove storage prd:ironman ctx

playsound minecraft:entity.item.pickup player @s ~ ~ ~ 0.8 1.2
tellraw @s {translate:"prd.ironman.msg.dock_reclaimed",fallback:"[IronMan] Docked suit reclaimed into core.",color:"green"}
return 1
