# Mark matched owner and record kind (1=player, 2=armor_stand) without fork-unsafe store success
tag @s add prd.ironman.part_owner
scoreboard players set #p_own prd.ironman.state 1
execute if entity @s[type=minecraft:armor_stand] run scoreboard players set #p_own prd.ironman.state 2
