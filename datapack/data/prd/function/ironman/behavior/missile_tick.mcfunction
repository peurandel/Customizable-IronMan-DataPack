# 0-macro per-tick flight and homing update for a missile marker
scoreboard players remove @s prd.ironman.p_life 1
execute if score @s prd.ironman.p_life matches ..0 run return run function prd:ironman/behavior/missile_detonate

scoreboard players operation #m_owner prd.ironman.state = @s prd.ironman.p_owner

# Homing lock onto nearest non-owner targetable entity using 0-macro homing_range tiers
execute if score @s prd.ironman.p_home matches 1..6 as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,distance=..6] unless score @s prd.ironman.pid = #m_owner prd.ironman.state run tag @s add prd.ironman.m_cand
execute if score @s prd.ironman.p_home matches 7..12 as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,distance=..12] unless score @s prd.ironman.pid = #m_owner prd.ironman.state run tag @s add prd.ironman.m_cand
execute if score @s prd.ironman.p_home matches 13..20 as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,distance=..20] unless score @s prd.ironman.pid = #m_owner prd.ironman.state run tag @s add prd.ironman.m_cand
execute if score @s prd.ironman.p_home matches 21.. as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,distance=..32] unless score @s prd.ironman.pid = #m_owner prd.ironman.state run tag @s add prd.ironman.m_cand
execute if score @s prd.ironman.p_home matches 1.. run rotate @s facing entity @e[tag=prd.ironman.m_cand,distance=..32,sort=nearest,limit=1] eyes
execute if score @s prd.ironman.p_home matches 1.. run tag @e[tag=prd.ironman.m_cand,distance=..32] remove prd.ironman.m_cand

# Sub-step forward movement (each step = 0.4 blocks)
scoreboard players operation #m_steps prd.ironman.state = @s prd.ironman.p_spd
execute if score #m_steps prd.ironman.state matches ..0 run scoreboard players set #m_steps prd.ironman.state 4
scoreboard players set #m_hit prd.ironman.state 0
execute at @s run function prd:ironman/behavior/missile_step
execute if score #m_hit prd.ironman.state matches 1 run function prd:ironman/behavior/missile_detonate
