# 0-macro per-tick WASD flight driver
# 1. Safety disengage checks: out of energy, overheated, or lost both chest & boots
execute if score @s prd.ironman.energy matches ..0 run return run function prd:ironman/fly/stop
execute if score @s prd.ironman.overheated matches 1 run return run function prd:ironman/fly/stop
execute unless items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run return run function prd:ironman/fly/stop

# 2. Natural aerodynamic drag
execute if score @s prd.ironman.fly_speed matches 1.. run scoreboard players remove @s prd.ironman.fly_speed 1

# 3. WASD throttle & airbrake (player.input predicates)
execute if predicate prd:ironman/input_forward run function prd:ironman/fly/accelerate
execute if predicate prd:ironman/input_backward run scoreboard players remove @s prd.ironman.fly_speed 8
execute if score @s prd.ironman.fly_speed matches ..0 run scoreboard players set @s prd.ironman.fly_speed 0

# Enforce boots-aware speed cap even if boots break mid-flight
execute unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] if score @s prd.ironman.fly_speed matches 21.. run scoreboard players set @s prd.ironman.fly_speed 20
execute if score @s prd.ironman.fly_speed > @s prd.ironman.max_fly_speed run scoreboard players operation @s prd.ironman.fly_speed = @s prd.ironman.max_fly_speed

# 4. High-speed thruster heat buildup (every 10 ticks when fly_speed >= 100)
scoreboard players add @s prd.ironman.fly_tick 1
execute if score @s prd.ironman.fly_tick matches 10.. run scoreboard players set @s prd.ironman.fly_tick 0
execute if score @s prd.ironman.fly_tick matches 0 if score @s prd.ironman.fly_speed matches 100.. run scoreboard players add @s prd.ironman.heat 1

# 5. Bind owned flycore and apply A/D yaw trim + movement + inertia steering
function prd:ironman/fly/move_tick

# 6. Keep fall distance zeroed and render boots vs hand-stabilizer thruster VFX
execute unless entity @s[tag=prd.ironman.flying] run return 0
effect give @s minecraft:slow_falling 1 0 true
execute if items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run particle minecraft:flame ~ ~0.1 ~ 0.1 0.05 0.1 0.02 2 force @a
execute unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run particle minecraft:cloud ~ ~1.0 ~ 0.1 0.05 0.1 0.01 1 force @a
