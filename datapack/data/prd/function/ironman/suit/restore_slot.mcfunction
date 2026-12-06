# On death drop or occupied armor slot, spawn safely at feet so items are never overwritten
execute if data storage prd:ironman ctx.death_drop run return run function prd:ironman/suit/drop_item
$execute if items entity @s armor.$(slot) * run return run function prd:ironman/suit/drop_item
execute unless data storage prd:ironman ctx.item.id run return 0
$data modify storage prd:ironman ctx.rs set value {slot:"$(slot)",id:"",count:1}
data modify storage prd:ironman ctx.rs.id set from storage prd:ironman ctx.item.id
execute if data storage prd:ironman ctx.item.count run data modify storage prd:ironman ctx.rs.count set from storage prd:ironman ctx.item.count
execute if data storage prd:ironman ctx.item.components run data modify storage prd:ironman ctx.rs.components set from storage prd:ironman ctx.item.components
execute if data storage prd:ironman ctx.rs.components run function prd:ironman/suit/restore_slot_apply with storage prd:ironman ctx.rs
execute unless data storage prd:ironman ctx.rs.components run function prd:ironman/suit/restore_slot_apply_plain with storage prd:ironman ctx.rs
data remove storage prd:ironman ctx.rs
