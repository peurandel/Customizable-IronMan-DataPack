execute if data storage prd:ironman ctx.death_drop run return run function prd:ironman/suit/drop_item
execute if items entity @s weapon.offhand * run return run function prd:ironman/suit/drop_item
execute summon minecraft:item_display run function prd:ironman/suit/restore_offhand_apply
