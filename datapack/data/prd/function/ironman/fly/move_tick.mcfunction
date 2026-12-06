# Zero-macro flycore movement, A/D banking trim, inertia steering, and wall-crash detection
tag @s add prd.ironman.pilot
scoreboard players operation #f_owner prd.ironman.state = @s prd.ironman.pid
execute as @e[type=minecraft:marker,tag=prd.ironman.flycore] if score @s prd.ironman.p_owner = #f_owner prd.ironman.state run tag @s add prd.ironman.flycore_this

# If flycore somehow vanished (dimension change / chunk unload), disengage cleanly
execute unless entity @e[tag=prd.ironman.flycore_this] run tag @s remove prd.ironman.pilot
execute unless entity @e[tag=prd.ironman.flycore_this] run return run function prd:ironman/fly/stop

# A/D yaw trim on flycore
execute if predicate prd:ironman/input_right as @e[tag=prd.ironman.flycore_this,limit=1] rotated as @s run rotate @s ~3 ~
execute if predicate prd:ironman/input_left as @e[tag=prd.ironman.flycore_this,limit=1] rotated as @s run rotate @s ~-3 ~

# Compute 0.2-block steps = fly_speed / 20 (max 20 steps = 4.0 blocks/tick)
scoreboard players operation #f_steps prd.ironman.state = @s prd.ironman.fly_speed
scoreboard players operation #f_steps prd.ironman.state /= #20 prd.ironman.state
execute if score @s prd.ironman.fly_speed matches 1..19 run scoreboard players set #f_steps prd.ironman.state 1
scoreboard players set #f_crashed prd.ironman.state 0

# Binary-step raycast advance on flycore
execute as @e[tag=prd.ironman.flycore_this,limit=1] at @s if score #f_steps prd.ironman.state matches 1.. run function prd:ironman/fly/step_binary

# Move pilot to flycore position
execute at @e[tag=prd.ironman.flycore_this,limit=1] run tp @s ~ ~ ~

# Speed-tiered inertia steering toward pilot look direction (0 macros)
scoreboard players operation #f_spd prd.ironman.state = @s prd.ironman.fly_speed
execute as @e[tag=prd.ironman.flycore_this,limit=1] at @s run function prd:ironman/fly/turn_inertia

# Cleanup transient tags
tag @e[tag=prd.ironman.flycore_this] remove prd.ironman.flycore_this
tag @s remove prd.ironman.pilot

# High-speed wall crash -> safe disengage (fixes legacy @e[tag=prd..this] typo)
execute if score #f_crashed prd.ironman.state matches 1 run particle minecraft:crit ~ ~1 ~ 0.3 0.3 0.3 0.1 8 force @a
execute if score #f_crashed prd.ironman.state matches 1 if score @s prd.ironman.fly_speed matches 40.. run function prd:ironman/fly/stop
