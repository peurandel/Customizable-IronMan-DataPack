# Equips storage prd:ironman ctx.item into armor.$(slot) on @e[tag=prd.ironman.this]
# Stamps prd_ironman_armor:1b and vanishing_curse:1; sets max_damage if ctx.nano_cost > 0
execute unless data storage prd:ironman ctx.item.id run return 0
execute summon minecraft:item_display run function prd:ironman/suit/wear_piece_apply with storage prd:ironman ctx
