tag @s add prd.ironman.pod
scoreboard players operation @s prd.ironman.p_owner = #pid prd.ironman.state
scoreboard players operation @s prd.ironman.p_home = #pod_seq prd.ironman.state
scoreboard players set @s prd.ironman.p_spd 1
scoreboard players set @s prd.ironman.p_life 40
schedule function prd:ironman/loop/pods 1t replace
