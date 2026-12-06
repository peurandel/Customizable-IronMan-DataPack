# Deterministically recompute arrived_mask (0..15) from actual verified suit armor + unconfigured slots
scoreboard players set @s prd.ironman.arrived_mask 0
execute if entity @s[tag=!prd.ironman.cfg_head] run scoreboard players add @s prd.ironman.arrived_mask 1
execute if entity @s[tag=prd.ironman.cfg_head] if items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players add @s prd.ironman.arrived_mask 1
execute if entity @s[tag=!prd.ironman.cfg_chest] run scoreboard players add @s prd.ironman.arrived_mask 2
execute if entity @s[tag=prd.ironman.cfg_chest] if items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players add @s prd.ironman.arrived_mask 2
execute if entity @s[tag=!prd.ironman.cfg_legs] run scoreboard players add @s prd.ironman.arrived_mask 4
execute if entity @s[tag=prd.ironman.cfg_legs] if items entity @s armor.legs *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players add @s prd.ironman.arrived_mask 4
execute if entity @s[tag=!prd.ironman.cfg_feet] run scoreboard players add @s prd.ironman.arrived_mask 8
execute if entity @s[tag=prd.ironman.cfg_feet] if items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players add @s prd.ironman.arrived_mask 8
