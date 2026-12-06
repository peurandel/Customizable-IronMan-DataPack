# On death drop or occupied armor slot, spawn safely at feet so items are never overwritten
execute if data storage prd:ironman ctx.death_drop run return run function prd:ironman/suit/drop_item
$execute if items entity @s armor.$(slot) * run return run function prd:ironman/suit/drop_item
$execute summon minecraft:item_display run function prd:ironman/suit/restore_slot_apply {slot:"$(slot)"}
