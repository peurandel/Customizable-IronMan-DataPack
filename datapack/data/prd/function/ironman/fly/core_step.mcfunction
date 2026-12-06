# Single-dispatch flycore update (called as & at owned flycore marker)
scoreboard players set #f_found prd.ironman.state 1

# A/D yaw trim on flycore
execute if score #f_trim prd.ironman.state matches 1 rotated as @s run rotate @s ~3 ~
execute if score #f_trim prd.ironman.state matches -1 rotated as @s run rotate @s ~-3 ~

# Binary-step raycast advance on flycore
execute if score #f_steps prd.ironman.state matches 1.. run function prd:ironman/fly/step_binary

# Move pilot to flycore position (@a first, fallback to @e for armor_stand smoke tests)
execute at @s store success score #f_tp prd.ironman.state run tp @a[tag=prd.ironman.pilot,distance=..24,limit=1] ~ ~ ~
execute if score #f_tp prd.ironman.state matches 0 at @s run tp @e[tag=prd.ironman.pilot,distance=..24,limit=1] ~ ~ ~

# Speed-tiered inertia steering toward pilot look direction (0 macros)
execute at @s run function prd:ironman/fly/turn_inertia
