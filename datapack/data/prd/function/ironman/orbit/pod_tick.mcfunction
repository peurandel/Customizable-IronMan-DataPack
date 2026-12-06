# 0-macro per-tick update for orbital drop pods (1=Suit, 2=Resupply) and Ion Strike beacons (3)
scoreboard players remove @s prd.ironman.p_life 1

# Ion Strike beacon telegraph (p_spd == 3)
execute if score @s prd.ironman.p_spd matches 3 run particle minecraft:soul_fire_flame ~ ~3 ~ 0.15 4.0 0.15 0.0 8
execute if score @s prd.ironman.p_spd matches 3 run particle minecraft:end_rod ~ ~10 ~ 0.12 8.0 0.12 0.0 10
execute if score @s prd.ironman.p_spd matches 3 if score @s prd.ironman.p_life matches ..0 run return run function prd:ironman/orbit/strike_detonate
execute if score @s prd.ironman.p_spd matches 3 run return 0

# Descending orbital pod (p_spd == 1 or 2)
tp @s ~ ~-1.2 ~
particle minecraft:flame ~ ~0.4 ~ 0.18 0.2 0.18 0.02 6
particle minecraft:campfire_cosy_smoke ~ ~0.8 ~ 0.15 0.3 0.15 0.01 3

execute unless block ~ ~-0.6 ~ #prd:ironman/passable run return run function prd:ironman/orbit/pod_land
execute if score @s prd.ironman.p_life matches ..0 run return run function prd:ironman/orbit/pod_land
