# Zero-macro flycore movement, A/D banking trim, inertia steering, and wall-crash detection
scoreboard players operation #f_owner prd.ironman.state = @s prd.ironman.pid
scoreboard players operation #f_spd prd.ironman.state = @s prd.ironman.fly_speed

# Compute 0.2-block steps = fly_speed / 20 (max 20 steps = 4.0 blocks/tick)
scoreboard players operation #f_steps prd.ironman.state = #f_spd prd.ironman.state
scoreboard players operation #f_steps prd.ironman.state /= #20 prd.ironman.state
execute if score #f_spd prd.ironman.state matches 1..19 run scoreboard players set #f_steps prd.ironman.state 1

# Cache A/D banking trim once on pilot
scoreboard players set #f_trim prd.ironman.state 0
execute if predicate prd:ironman/input_right run scoreboard players add #f_trim prd.ironman.state 1
execute if predicate prd:ironman/input_left run scoreboard players remove #f_trim prd.ironman.state 1

scoreboard players set #f_crashed prd.ironman.state 0
scoreboard players set #f_found prd.ironman.state 0

# Select owned flycore ONCE and dispatch into core_step
tag @s add prd.ironman.pilot
execute as @e[type=minecraft:marker,tag=prd.ironman.flycore,distance=..16] if score @s prd.ironman.p_owner = #f_owner prd.ironman.state if score #f_found prd.ironman.state matches 0 at @s run function prd:ironman/fly/core_step
tag @s remove prd.ironman.pilot

# If flycore vanished or pilot changed dimension / teleported away, disengage cleanly
execute if score #f_found prd.ironman.state matches 0 run return run function prd:ironman/fly/stop

# High-speed wall crash -> safe disengage
execute if score #f_crashed prd.ironman.state matches 1 at @s run particle minecraft:crit ~ ~1 ~ 0.3 0.3 0.3 0.1 8 force @a[distance=..64]
execute if score #f_crashed prd.ironman.state matches 1 if score @s prd.ironman.fly_speed matches 40.. at @s run function prd:ironman/fly/stop
