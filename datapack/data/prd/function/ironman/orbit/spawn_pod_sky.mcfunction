# 0-macro sky finder: climbs up to #sky_steps passable blocks above pilot so indoor drops never trap cores in ceilings
scoreboard players remove #sky_steps prd.ironman.state 1
execute if score #sky_steps prd.ironman.state matches 1.. if block ~ ~1 ~ #prd:ironman/passable positioned ~ ~1 ~ run return run function prd:ironman/orbit/spawn_pod_sky
execute if score #pod_type prd.ironman.state matches 1 summon minecraft:marker run function prd:ironman/orbit/init_suit_pod
execute if score #pod_type prd.ironman.state matches 2 summon minecraft:marker run function prd:ironman/orbit/init_resupply_pod
