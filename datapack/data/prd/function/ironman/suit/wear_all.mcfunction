# Equips all configured armor pieces immediately (direct_chest / armory_gantry)
data remove storage prd:ironman ctx.nano_cost

data remove storage prd:ironman ctx.item
execute if data storage prd:ironman ctx.core.armor.helmet.item.id run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.helmet.item
data modify storage prd:ironman ctx.slot set value "head"
function prd:ironman/suit/wear_piece

data remove storage prd:ironman ctx.item
execute if data storage prd:ironman ctx.core.armor.chestplate.item.id run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.chestplate.item
data modify storage prd:ironman ctx.slot set value "chest"
function prd:ironman/suit/wear_piece

data remove storage prd:ironman ctx.item
execute if data storage prd:ironman ctx.core.armor.leggings.item.id run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.leggings.item
data modify storage prd:ironman ctx.slot set value "legs"
function prd:ironman/suit/wear_piece

data remove storage prd:ironman ctx.item
execute if data storage prd:ironman ctx.core.armor.boots.item.id run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.boots.item
data modify storage prd:ironman ctx.slot set value "feet"
function prd:ironman/suit/wear_piece
