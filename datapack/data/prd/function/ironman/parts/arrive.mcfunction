# Handle part arrival at owner and despawn flying item_display
scoreboard players operation #part_slot prd.ironman.state = @s prd.ironman.p_spd
execute if score #p_own prd.ironman.state matches 1 as @a[tag=prd.ironman.part_owner,distance=..4,limit=1] at @s run function prd:ironman/parts/equip_arrived_part
execute if score #p_own prd.ironman.state matches 1 run tag @a[tag=prd.ironman.part_owner] remove prd.ironman.part_owner
execute unless score #p_own prd.ironman.state matches 1 as @e[type=minecraft:armor_stand,tag=prd.ironman.part_owner,distance=..4,limit=1] at @s run function prd:ironman/parts/equip_arrived_part
execute unless score #p_own prd.ironman.state matches 1 run tag @e[type=minecraft:armor_stand,tag=prd.ironman.part_owner,distance=..4] remove prd.ironman.part_owner
kill @s
