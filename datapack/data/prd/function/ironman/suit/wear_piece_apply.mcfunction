data modify entity @s item set from storage prd:ironman ctx.item
data modify entity @s item.count set value 1
data modify entity @s item.components."minecraft:custom_data".prd_ironman_armor set value 1b
data modify entity @s item.components."minecraft:enchantments"."minecraft:vanishing_curse" set value 1
data modify entity @s item.components."minecraft:enchantments"."minecraft:binding_curse" set value 1
execute if data storage prd:ironman ctx.nano_cost run data modify entity @s item.components."minecraft:max_stack_size" set value 1
execute if data storage prd:ironman ctx.nano_cost run data modify entity @s item.components."minecraft:max_damage" set from storage prd:ironman ctx.nano_cost
execute if data storage prd:ironman ctx.nano_cost run data modify entity @s item.components."minecraft:damage" set value 0
$item replace entity @e[tag=prd.ironman.this,limit=1] armor.$(slot) from entity @s container.0
kill @s
