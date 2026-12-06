tp @s ^ ^ ^0.4
execute at @s run particle minecraft:smoke ~ ~ ~ 0.05 0.05 0.05 0.01 2 force @a[distance=..64]
execute at @s run particle minecraft:flame ~ ~ ~ 0.04 0.04 0.04 0 1 force @a[distance=..64]

# Block collision
execute at @s unless block ~ ~ ~ #prd:ironman/passable run return run scoreboard players set #m_hit prd.ironman.state 1

# Exact 3D hitbox collision (excluding missile owner & spectators)
execute at @s positioned ~-0.5 ~-0.5 ~-0.5 as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,dx=0,dy=0,dz=0] unless score @s prd.ironman.pid = #m_owner prd.ironman.state run scoreboard players set #m_hit prd.ironman.state 1
execute if score #m_hit prd.ironman.state matches 1 run return 1

scoreboard players remove #m_steps prd.ironman.state 1
execute if score #m_steps prd.ironman.state matches 1.. at @s run function prd:ironman/behavior/missile_step
