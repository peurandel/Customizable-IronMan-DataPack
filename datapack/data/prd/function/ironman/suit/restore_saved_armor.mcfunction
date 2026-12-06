# Restores saved original armor from storage prd:ironman ctx.saved_armor
# On death_drop=1b, always drops saved armor at death spot instead of re-equipping
data remove storage prd:ironman ctx.item
execute if data storage prd:ironman ctx.saved_armor.head.id run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.saved_armor.head
execute if data storage prd:ironman ctx.item.id run function prd:ironman/suit/restore_slot {slot:"head"}

data remove storage prd:ironman ctx.item
execute if data storage prd:ironman ctx.saved_armor.chest.id run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.saved_armor.chest
execute if data storage prd:ironman ctx.item.id run function prd:ironman/suit/restore_slot {slot:"chest"}

data remove storage prd:ironman ctx.item
execute if data storage prd:ironman ctx.saved_armor.legs.id run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.saved_armor.legs
execute if data storage prd:ironman ctx.item.id run function prd:ironman/suit/restore_slot {slot:"legs"}

data remove storage prd:ironman ctx.item
execute if data storage prd:ironman ctx.saved_armor.feet.id run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.saved_armor.feet
execute if data storage prd:ironman ctx.item.id run function prd:ironman/suit/restore_slot {slot:"feet"}
