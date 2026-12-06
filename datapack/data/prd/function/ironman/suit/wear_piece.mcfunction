# Equips storage prd:ironman ctx.item into armor.$(slot) on @s (entity-less: 0 item_display entities)
# Stamps prd_ironman_armor:1b and vanishing_curse/binding_curse; sets max_damage if ctx.nano_cost is set
execute unless data storage prd:ironman ctx.item.id run return 0
data modify storage prd:ironman ctx.wp set value {slot:"",id:""}
data modify storage prd:ironman ctx.wp.slot set from storage prd:ironman ctx.slot
data modify storage prd:ironman ctx.wp.id set from storage prd:ironman ctx.item.id
execute if data storage prd:ironman ctx.item.components run data modify storage prd:ironman ctx.wp.components set from storage prd:ironman ctx.item.components
execute if data storage prd:ironman ctx.nano_cost unless data storage prd:ironman ctx.wp.components run data modify storage prd:ironman ctx.wp.components set value {}
execute if data storage prd:ironman ctx.nano_cost run data modify storage prd:ironman ctx.wp.components."minecraft:max_stack_size" set value 1
execute if data storage prd:ironman ctx.nano_cost run data modify storage prd:ironman ctx.wp.components."minecraft:max_damage" set from storage prd:ironman ctx.nano_cost
execute if data storage prd:ironman ctx.nano_cost run data modify storage prd:ironman ctx.wp.components."minecraft:damage" set value 0
execute if data storage prd:ironman ctx.nano_cost run data remove storage prd:ironman ctx.wp.components."!minecraft:max_damage"
execute if data storage prd:ironman ctx.nano_cost run data remove storage prd:ironman ctx.wp.components."!minecraft:damage"
execute if data storage prd:ironman ctx.wp.components run function prd:ironman/suit/wear_piece_apply with storage prd:ironman ctx.wp
execute unless data storage prd:ironman ctx.wp.components run function prd:ironman/suit/wear_piece_apply_plain with storage prd:ironman ctx.wp
data remove storage prd:ironman ctx.wp
