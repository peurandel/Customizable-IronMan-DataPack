# Safe player delivery: direct to inventory via MC 26.3 inline loot (auto-drops only if full).
# Falls back to ground drop_item for death_drop=1b or non-player entities (e.g. armor_stand smoke tests).
execute unless data storage prd:ironman ctx.core_item.id run return 0
execute if entity @s[type=minecraft:player] unless data storage prd:ironman ctx.death_drop run return run function prd:ironman/suit/give_core_item
data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core_item
function prd:ironman/suit/drop_item
