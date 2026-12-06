# Spawn a single autonomous flying armor part if no duplicate is already in flight
execute unless data storage prd:ironman ctx.item.id run return 0

scoreboard players set #exists prd.ironman.state 0
execute as @e[type=minecraft:item_display,tag=prd.ironman.part,distance=..128] if score @s prd.ironman.p_owner = #pid prd.ironman.state if score @s prd.ironman.p_spd = #spawn_slot prd.ironman.state run scoreboard players set #exists prd.ironman.state 1
execute if score #exists prd.ironman.state matches 1 run return 0

execute summon minecraft:item_display run function prd:ironman/parts/init_part
schedule function prd:ironman/loop/parts 1t replace
