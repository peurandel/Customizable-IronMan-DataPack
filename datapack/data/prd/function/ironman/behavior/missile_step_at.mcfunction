# Sub-step collision & trail at current execution position (~ ~ ~); @s is the missile marker
particle minecraft:flame ~ ~ ~ 0.04 0.04 0.04 0 1 force @a[distance=..64]

# Block collision
execute unless block ~ ~ ~ #prd:ironman/passable run scoreboard players set #m_hit prd.ironman.state 1

# Exact 3D hitbox collision (excluding missile owner & spectators)
execute if score #m_hit prd.ironman.state matches 0 positioned ~-0.5 ~-0.5 ~-0.5 as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,dx=0,dy=0,dz=0] unless score @s prd.ironman.pid = #m_owner prd.ironman.state run scoreboard players set #m_hit prd.ironman.state 1

# Commit marker position once on collision and stop
execute if score #m_hit prd.ironman.state matches 1 run tp @s ~ ~ ~
execute if score #m_hit prd.ironman.state matches 1 run return 1

scoreboard players remove #m_steps prd.ironman.state 1
execute if score #m_steps prd.ironman.state matches 1.. positioned ^ ^ ^0.4 run return run function prd:ironman/behavior/missile_step_at

# Final step reached with no collision -> commit marker position once and emit smoke puff
tp @s ~ ~ ~
particle minecraft:smoke ~ ~ ~ 0.08 0.08 0.08 0.01 3 force @a[distance=..64]
