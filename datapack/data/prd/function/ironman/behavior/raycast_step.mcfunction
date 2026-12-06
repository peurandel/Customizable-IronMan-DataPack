# Zero-macro 0.5-block recursive raycast step
execute if score #style prd.ironman.state matches 0 run particle minecraft:flame ~ ~ ~ 0.04 0.04 0.04 0 2 force @a[distance=..64]
execute if score #style prd.ironman.state matches 1 run particle minecraft:soul_fire_flame ~ ~ ~ 0.06 0.06 0.06 0 3 force @a[distance=..64]
execute if score #style prd.ironman.state matches 2 run particle minecraft:electric_spark ~ ~ ~ 0.06 0.06 0.06 0 3 force @a[distance=..64]

# Stop on solid block
execute unless block ~ ~ ~ #prd:ironman/passable run return run particle minecraft:smoke ~ ~ ~ 0.1 0.1 0.1 0.02 4 force @a[distance=..64]

# Exact 3D hitbox intersection (1x1x1 cube centered on ray point; hits head/chest/feet accurately)
execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,tag=!prd.ironman.caster,tag=!prd.ironman.beam_hit,dx=0,dy=0,dz=0] run function prd:ironman/behavior/raycast_hit

scoreboard players remove #steps prd.ironman.state 1
execute if score #steps prd.ironman.state matches 1.. positioned ^ ^ ^0.5 run function prd:ironman/behavior/raycast_step
