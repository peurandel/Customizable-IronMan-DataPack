# Deliver orbital resupply to suit-wearing owner within 16 blocks (@a first, armor_stand fallback)
scoreboard players set #resup_ok prd.ironman.state 0
execute as @a[tag=prd.ironman.wearing,distance=..16] if score @s prd.ironman.pid = #pid prd.ironman.state run function prd:ironman/orbit/pod_deliver_resupply_apply
execute if score #resup_ok prd.ironman.state matches 0 as @e[type=minecraft:armor_stand,tag=prd.ironman.wearing,distance=..16] if score @s prd.ironman.pid = #pid prd.ironman.state run function prd:ironman/orbit/pod_deliver_resupply_apply
