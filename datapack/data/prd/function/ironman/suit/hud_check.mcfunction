# Adaptive HUD gate: always refresh at 1 Hz (#tick_cnt == 0), or at 5 Hz when suit state is active
execute if score #tick_cnt prd.ironman.state matches 0 run return run function prd:ironman/suit/hud
execute if entity @s[tag=prd.ironman.flying] run return run function prd:ironman/suit/hud
execute if score @s prd.ironman.combat matches 1 run return run function prd:ironman/suit/hud
execute if score @s prd.ironman.heat matches 1.. run return run function prd:ironman/suit/hud
execute if score @s prd.ironman.cd matches 1.. run return run function prd:ironman/suit/hud
execute if score @s prd.ironman.parts_timer matches 1.. run return run function prd:ironman/suit/hud
execute if entity @s[tag=prd.ironman.nano_deploying] run return run function prd:ironman/suit/hud
execute if score @s prd.ironman.energy < @s prd.ironman.max_energy run return run function prd:ironman/suit/hud
execute if score @s prd.ironman.nano < @s prd.ironman.max_nano run return run function prd:ironman/suit/hud
