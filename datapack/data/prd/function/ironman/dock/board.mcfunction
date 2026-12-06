# Board nearest owner-protected docked suit within 5 blocks (/trigger prd.ironman.cmd set 30)
execute unless score @s prd.ironman.pid matches 1.. run function prd:ironman/player/ensure_pid
execute if entity @s[tag=prd.ironman.wearing] run tellraw @s {text:"[IronMan] Already wearing a suit.",color:"red"}
execute if entity @s[tag=prd.ironman.wearing] run return 0
execute unless entity @e[type=minecraft:mannequin,tag=prd.ironman.dock,distance=..5] run tellraw @s {translate:"prd.ironman.msg.dock_none",fallback:"[IronMan] No docked suit within 5 blocks.",color:"red"}
execute unless entity @e[type=minecraft:mannequin,tag=prd.ironman.dock,distance=..5] run return 0

scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid
execute as @e[type=minecraft:mannequin,tag=prd.ironman.dock,distance=..5] if score @s prd.ironman.p_owner = #pid prd.ironman.state run tag @s add prd.ironman.dock_cand
execute unless entity @e[type=minecraft:mannequin,tag=prd.ironman.dock_cand,distance=..5] run tellraw @s {translate:"prd.ironman.msg.dock_not_owner",fallback:"[IronMan] This docked suit belongs to another pilot.",color:"red"}
execute unless entity @e[type=minecraft:mannequin,tag=prd.ironman.dock_cand,distance=..5] run return 0

execute as @e[type=minecraft:mannequin,tag=prd.ironman.dock_cand,distance=..5,sort=nearest,limit=1] run tag @s add prd.ironman.dock_target
tag @e[type=minecraft:mannequin,tag=prd.ironman.dock_cand,distance=..5] remove prd.ironman.dock_cand

data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.did int 1 run scoreboard players get @e[type=minecraft:mannequin,tag=prd.ironman.dock_target,distance=..5,limit=1] prd.ironman.dock_id
function prd:ironman/dock/load_db with storage prd:ironman ctx
data modify storage prd:ironman ctx.from_dock set value 1b

execute store result score #ok prd.ironman.state run function prd:ironman/suit/equip_core
execute if score #ok prd.ironman.state matches 1 store result storage prd:ironman ctx.did int 1 run scoreboard players get @e[type=minecraft:mannequin,tag=prd.ironman.dock_target,distance=..5,limit=1] prd.ironman.dock_id
execute if score #ok prd.ironman.state matches 1 run function prd:ironman/dock/clear_db with storage prd:ironman ctx
execute if score #ok prd.ironman.state matches 1 run kill @e[type=minecraft:mannequin,tag=prd.ironman.dock_target,distance=..5]

tag @e[type=minecraft:mannequin,tag=prd.ironman.dock_target,distance=..5] remove prd.ironman.dock_target
data remove storage prd:ironman ctx
return run scoreboard players get #ok prd.ironman.state
