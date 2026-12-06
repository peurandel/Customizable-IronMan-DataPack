# Guard missing components cleanly before invoking MC 26.3 inline loot macro
data modify storage prd:ironman ctx.give set value {id:""}
data modify storage prd:ironman ctx.give.id set from storage prd:ironman ctx.core_item.id
execute if data storage prd:ironman ctx.core_item.components run data modify storage prd:ironman ctx.give.components set from storage prd:ironman ctx.core_item.components
execute if data storage prd:ironman ctx.give.components run function prd:ironman/suit/give_core_item_apply with storage prd:ironman ctx.give
execute unless data storage prd:ironman ctx.give.components run function prd:ironman/suit/give_core_item_plain with storage prd:ironman ctx.give
data remove storage prd:ironman ctx.give
