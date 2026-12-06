tag @s add prd.ironman.pod
scoreboard players operation @s prd.ironman.p_owner = #pid prd.ironman.state
scoreboard players set @s prd.ironman.p_spd 3
scoreboard players set @s prd.ironman.p_life 25
schedule function prd:ironman/loop/pods 1t replace
