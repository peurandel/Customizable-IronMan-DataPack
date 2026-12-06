# Spawn a brief visual fly-away item_display when detaching an individual MK42 part
execute unless data storage prd:ironman ctx.item.id run return 0
execute summon minecraft:item_display run function prd:ironman/parts/init_eject
schedule function prd:ironman/loop/parts 1t replace
