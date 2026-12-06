# Handle part arrival at owner and despawn flying item_display
scoreboard players operation #part_slot prd.ironman.state = @s prd.ironman.p_spd
execute as @e[tag=prd.ironman.part_owner,limit=1] at @s run function prd:ironman/parts/equip_arrived_part
tag @e[tag=prd.ironman.part_owner] remove prd.ironman.part_owner
kill @s
