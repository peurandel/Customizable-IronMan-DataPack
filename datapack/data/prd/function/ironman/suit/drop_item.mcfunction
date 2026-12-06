# Spawns storage prd:ironman ctx.item at @s without shulker/loot hacks.
# Must supply a non-air placeholder Item at summon time; bare `execute summon item` is auto-discarded by MC.
execute unless data storage prd:ironman ctx.item.id run return 0
execute at @s run summon minecraft:item ~ ~0.2 ~ {PickupDelay:0s,Item:{id:"minecraft:stone",count:1},Tags:["prd.ironman.new_item"]}
execute as @e[type=minecraft:item,tag=prd.ironman.new_item,limit=1] run function prd:ironman/suit/drop_item_apply
