# 0-macro forward raycast (max 24 blocks) to lock Orbital Ion Strike beacon
scoreboard players remove #aim_steps prd.ironman.state 1
execute unless block ~ ~ ~ #prd:ironman/passable run return run execute summon minecraft:marker run function prd:ironman/orbit/init_strike_pod
execute if score #aim_steps prd.ironman.state matches ..0 run return run execute summon minecraft:marker run function prd:ironman/orbit/init_strike_pod
execute positioned ^ ^ ^1 run function prd:ironman/orbit/aim_step
