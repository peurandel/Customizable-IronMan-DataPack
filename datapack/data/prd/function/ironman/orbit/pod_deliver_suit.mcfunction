# Deliver stored Veronica suit core from orbital pod (auto-equip if owner near & not wearing, else drop safely)
data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get #pid prd.ironman.state
function prd:ironman/orbit/load_core with storage prd:ironman ctx
function prd:ironman/orbit/clear_core with storage prd:ironman ctx
execute unless data storage prd:ironman ctx.core_item.id run data remove storage prd:ironman ctx
execute unless data storage prd:ironman ctx.core_item.id run return 0

# Tag owner if present within 8 blocks
execute as @e[distance=..8,scores={prd.ironman.pid=1..}] if score @s prd.ironman.pid = #pid prd.ironman.state run tag @s add prd.ironman.pod_owner

scoreboard players set #eq_ok prd.ironman.state 0
execute as @e[tag=prd.ironman.pod_owner,tag=!prd.ironman.wearing,limit=1] at @s store result score #eq_ok prd.ironman.state run function prd:ironman/suit/equip_core

# Fallback: drop intact core at pod location if not auto-equipped (never lose core!)
execute if score #eq_ok prd.ironman.state matches 0 run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core_item
execute if score #eq_ok prd.ironman.state matches 0 if entity @e[tag=prd.ironman.pod_owner] as @e[tag=prd.ironman.pod_owner,limit=1] run tag @s add prd.ironman.this
execute if score #eq_ok prd.ironman.state matches 0 unless entity @e[tag=prd.ironman.pod_owner] run data modify storage prd:ironman ctx.death_drop set value 1b
execute if score #eq_ok prd.ironman.state matches 0 run function prd:ironman/suit/drop_item

tag @e[tag=prd.ironman.this] remove prd.ironman.this
tag @e[tag=prd.ironman.pod_owner] remove prd.ironman.pod_owner
data remove storage prd:ironman ctx
