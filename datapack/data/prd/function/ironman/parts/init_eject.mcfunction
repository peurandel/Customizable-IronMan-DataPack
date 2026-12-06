rotate @s ~ ~
data modify storage prd:ironman ctx.item.count set value 1
data modify entity @s item set from storage prd:ironman ctx.item
data merge entity @s {teleport_duration:2,transformation:{translation:[0.0f,0.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.9f,0.9f,0.9f]}}
tag @s add prd.ironman.part_eject
scoreboard players set @s prd.ironman.p_life 14
