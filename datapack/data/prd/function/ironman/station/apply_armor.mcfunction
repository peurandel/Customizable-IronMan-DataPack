# Install physical armor from Suit Station barrel Slots 1-4 into Core in Slot 0 (with old-armor return)
execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run tellraw @s {text:"[IronMan] Stand within 6 blocks of a Suit Station.",color:"red"}
execute unless entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6] run return 0
tag @s add prd.ironman.this
execute at @e[type=minecraft:marker,tag=prd.ironman.station,distance=..6,sort=nearest,limit=1] run function prd:ironman/station/apply_armor_at
tag @s remove prd.ironman.this
