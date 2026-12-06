# Deliver stored Veronica suit core from orbital pod (auto-equip if owner near & not wearing, else drop safely)
data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get #pid prd.ironman.state
function prd:ironman/orbit/load_core with storage prd:ironman ctx
execute unless data storage prd:ironman ctx.core_item.id run data remove storage prd:ironman ctx
execute unless data storage prd:ironman ctx.core_item.id run return 0

# Ignore stale pod from an earlier upload (e.g. unloaded chunk) so it cannot steal a newer uploaded core
scoreboard players add @s prd.ironman.p_home 0
scoreboard players set #cur_seq prd.ironman.state 0
execute if data storage prd:ironman ctx.seq store result score #cur_seq prd.ironman.state run data get storage prd:ironman ctx.seq
execute unless score @s prd.ironman.p_home = #cur_seq prd.ironman.state run data remove storage prd:ironman ctx
execute unless score @s prd.ironman.p_home = #cur_seq prd.ironman.state run return 0

function prd:ironman/orbit/clear_core with storage prd:ironman ctx

# Tag owner if present within 8 blocks (@a first, armor_stand fallback ONLY if no player matched)
scoreboard players set #pod_own prd.ironman.state 0
execute as @a[distance=..8,scores={prd.ironman.pid=1..}] if score @s prd.ironman.pid = #pid prd.ironman.state run tag @s add prd.ironman.pod_owner
execute if entity @a[tag=prd.ironman.pod_owner,distance=..8] run scoreboard players set #pod_own prd.ironman.state 1
execute if score #pod_own prd.ironman.state matches 0 as @e[type=minecraft:armor_stand,distance=..8,scores={prd.ironman.pid=1..}] if score @s prd.ironman.pid = #pid prd.ironman.state run tag @s add prd.ironman.pod_owner
execute if score #pod_own prd.ironman.state matches 0 if entity @e[type=minecraft:armor_stand,tag=prd.ironman.pod_owner,distance=..8] run scoreboard players set #pod_own prd.ironman.state 2

scoreboard players set #eq_ok prd.ironman.state 0
execute if score #pod_own prd.ironman.state matches 1 as @a[tag=prd.ironman.pod_owner,tag=!prd.ironman.wearing,distance=..8,limit=1] at @s store result score #eq_ok prd.ironman.state run function prd:ironman/suit/equip_core
execute if score #pod_own prd.ironman.state matches 2 as @e[type=minecraft:armor_stand,tag=prd.ironman.pod_owner,tag=!prd.ironman.wearing,distance=..8,limit=1] at @s store result score #eq_ok prd.ironman.state run function prd:ironman/suit/equip_core

# Fallback: drop intact core at pod location if not auto-equipped (never lose core!)
execute if score #eq_ok prd.ironman.state matches 0 run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core_item
execute if score #eq_ok prd.ironman.state matches 0 if score #pod_own prd.ironman.state matches 1 run tag @a[tag=prd.ironman.pod_owner,distance=..8,limit=1] add prd.ironman.this
execute if score #eq_ok prd.ironman.state matches 0 if score #pod_own prd.ironman.state matches 2 run tag @e[type=minecraft:armor_stand,tag=prd.ironman.pod_owner,distance=..8,limit=1] add prd.ironman.this
execute if score #eq_ok prd.ironman.state matches 0 if score #pod_own prd.ironman.state matches 0 run data modify storage prd:ironman ctx.death_drop set value 1b
execute if score #eq_ok prd.ironman.state matches 0 run function prd:ironman/suit/drop_item

execute if score #pod_own prd.ironman.state matches 1 run tag @a[tag=prd.ironman.this] remove prd.ironman.this
execute if score #pod_own prd.ironman.state matches 1 run tag @a[tag=prd.ironman.pod_owner] remove prd.ironman.pod_owner
execute if score #pod_own prd.ironman.state matches 2 run tag @e[type=minecraft:armor_stand,tag=prd.ironman.this,distance=..8] remove prd.ironman.this
execute if score #pod_own prd.ironman.state matches 2 run tag @e[type=minecraft:armor_stand,tag=prd.ironman.pod_owner,distance=..8] remove prd.ironman.pod_owner
data remove storage prd:ironman ctx
