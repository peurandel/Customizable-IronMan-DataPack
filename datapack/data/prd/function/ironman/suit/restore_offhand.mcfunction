execute if data storage prd:ironman ctx.death_drop run return run function prd:ironman/suit/drop_item
execute if items entity @s weapon.offhand * run return run function prd:ironman/suit/drop_item
execute unless data storage prd:ironman ctx.item.id run return 0
data modify storage prd:ironman ctx.ro set value {id:"",count:1}
data modify storage prd:ironman ctx.ro.id set from storage prd:ironman ctx.item.id
execute if data storage prd:ironman ctx.item.count run data modify storage prd:ironman ctx.ro.count set from storage prd:ironman ctx.item.count
execute if data storage prd:ironman ctx.item.components run data modify storage prd:ironman ctx.ro.components set from storage prd:ironman ctx.item.components
execute if data storage prd:ironman ctx.ro.components run function prd:ironman/suit/restore_offhand_apply with storage prd:ironman ctx.ro
execute unless data storage prd:ironman ctx.ro.components run function prd:ironman/suit/restore_offhand_apply_plain with storage prd:ironman ctx.ro
data remove storage prd:ironman ctx.ro
