# 0-macro per-tick homing flight update for autonomous MK42 armor parts
scoreboard players remove @s prd.ironman.p_life 1
execute if score @s prd.ironman.p_life matches ..0 run return run kill @s

# Locate active owner (works for players and test dummies)
scoreboard players operation #pid prd.ironman.state = @s prd.ironman.p_owner
execute as @e[tag=prd.ironman.wearing] if score @s prd.ironman.pid = #pid prd.ironman.state run tag @s add prd.ironman.part_owner
execute unless entity @e[tag=prd.ironman.part_owner] run return run kill @s

# Staggered launch hover delay
execute if score @s prd.ironman.p_home matches 1.. run scoreboard players remove @s prd.ironman.p_home 1
execute if score @s prd.ironman.p_home matches 1.. run particle minecraft:electric_spark ~ ~ ~ 0.1 0.1 0.1 0.01 1
execute if score @s prd.ironman.p_home matches 1.. run tag @e[tag=prd.ironman.part_owner] remove prd.ironman.part_owner
execute if score @s prd.ironman.p_home matches 1.. run return 0

# Home toward owner eyes when in same dimension and within 128 blocks
execute if entity @e[tag=prd.ironman.part_owner,distance=..128] facing entity @e[tag=prd.ironman.part_owner,limit=1] eyes run tp @s ^ ^ ^0.95 ~ ~
execute at @s if entity @e[tag=prd.ironman.part_owner,distance=..128] run particle minecraft:flame ^ ^ ^-0.25 0.04 0.04 0.04 0.01 2
execute at @s if entity @e[tag=prd.ironman.part_owner,distance=..128] run particle minecraft:electric_spark ~ ~ ~ 0.08 0.08 0.08 0.01 1

# Arrival check at post-teleport position (offset -1.0 Y to account for eyes-vs-feet position)
execute at @s positioned ~ ~-1.0 ~ if entity @e[tag=prd.ironman.part_owner,distance=..1.8] run return run function prd:ironman/parts/arrive

tag @e[tag=prd.ironman.part_owner] remove prd.ironman.part_owner
