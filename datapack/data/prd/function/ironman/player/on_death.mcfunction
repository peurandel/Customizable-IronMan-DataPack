scoreboard players set @s prd.ironman.deaths 0
execute unless entity @s[tag=prd.ironman.wearing] run return 0

execute store result score #keep_inv prd.ironman.state run gamerule keep_inventory

# Force-unequip on death (bypasses armory_gantry check)
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.force_unequip set value 1b
execute if score #keep_inv prd.ironman.state matches 0 run data modify storage prd:ironman ctx.death_drop set value 1b
execute if score #keep_inv prd.ironman.state matches 1 run data modify storage prd:ironman ctx.defer_return set value 1b

function prd:ironman/suit/unequip_run
execute if score #keep_inv prd.ironman.state matches 1 run tag @s add prd.ironman.pending_restore
