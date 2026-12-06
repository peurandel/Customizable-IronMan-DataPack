# 0-macro per-tick homing flight update for autonomous MK42 armor parts
scoreboard players remove @s prd.ironman.p_life 1
execute if score @s prd.ironman.p_life matches ..0 run return run kill @s

# Staggered launch hover delay (checked BEFORE owner lookup to skip entity scans while hovering)
execute if score @s prd.ironman.p_home matches 1.. run scoreboard players remove @s prd.ironman.p_home 1
execute if score @s prd.ironman.p_home matches 1.. run particle minecraft:electric_spark ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..64]
execute if score @s prd.ironman.p_home matches 1.. run return 0

# Locate active owner within 128 blocks (@a first, armor_stand fallback ONLY if no player matched)
scoreboard players operation #pid prd.ironman.state = @s prd.ironman.p_owner
scoreboard players set #p_own prd.ironman.state 0
execute as @a[tag=prd.ironman.wearing,distance=..128] if score @s prd.ironman.pid = #pid prd.ironman.state run function prd:ironman/parts/tag_owner
execute if score #p_own prd.ironman.state matches 0 as @e[type=minecraft:armor_stand,tag=prd.ironman.wearing,distance=..128] if score @s prd.ironman.pid = #pid prd.ironman.state run function prd:ironman/parts/tag_owner
execute if score #p_own prd.ironman.state matches 0 run return run kill @s

# Home toward owner eyes (0 @e chunk scans for real players)
execute if score #p_own prd.ironman.state matches 1 facing entity @a[tag=prd.ironman.part_owner,distance=..128,limit=1] eyes run tp @s ^ ^ ^0.95 ~ ~
execute if score #p_own prd.ironman.state matches 2 facing entity @e[type=minecraft:armor_stand,tag=prd.ironman.part_owner,distance=..128,limit=1] eyes run tp @s ^ ^ ^0.95 ~ ~
execute at @s run particle minecraft:flame ^ ^ ^-0.25 0.04 0.04 0.04 0.01 2 force @a[distance=..64]
execute at @s run particle minecraft:electric_spark ~ ~ ~ 0.08 0.08 0.08 0.01 1 force @a[distance=..64]

# Arrival check at post-teleport position (offset -1.0 Y to account for eyes-vs-feet position)
execute if score #p_own prd.ironman.state matches 1 at @s positioned ~ ~-1.0 ~ if entity @a[tag=prd.ironman.part_owner,distance=..1.8] run return run function prd:ironman/parts/arrive
execute if score #p_own prd.ironman.state matches 2 at @s positioned ~ ~-1.0 ~ if entity @e[type=minecraft:armor_stand,tag=prd.ironman.part_owner,distance=..1.8] run return run function prd:ironman/parts/arrive

execute if score #p_own prd.ironman.state matches 1 run tag @a[tag=prd.ironman.part_owner] remove prd.ironman.part_owner
execute if score #p_own prd.ironman.state matches 2 run tag @e[type=minecraft:armor_stand,tag=prd.ironman.part_owner,distance=..130] remove prd.ironman.part_owner
