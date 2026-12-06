# Stop flight cleanly, remove owned flycore, and grant 3s slow_falling landing cushion
tag @s remove prd.ironman.flying
scoreboard players set @s prd.ironman.fly_speed 0
scoreboard players set @s prd.ironman.fly_tick 0

scoreboard players operation #f_owner prd.ironman.state = @s prd.ironman.pid
execute as @e[type=minecraft:marker,tag=prd.ironman.flycore] if score @s prd.ironman.p_owner = #f_owner prd.ironman.state run kill @s

effect clear @s minecraft:levitation
effect give @s minecraft:slow_falling 3 0 true
playsound minecraft:block.fire.extinguish player @a[distance=..16] ~ ~ ~ 0.4 1.0
