# Non-OP /trigger prd.ironman.cmd router
# 1=combat toggle, 2=unequip, 3=equip, 4=status, 10=quick menu
# 20=station menu, 21=apply armor, 22=install tech, 23=recharge, 24=tune overclock, 25=tune eco
# 30=dock board, 31=dock reclaim, 32=summon parts from dock, 33=dock held core
scoreboard players operation #cmd prd.ironman.state = @s prd.ironman.cmd
scoreboard players set @s prd.ironman.cmd 0
scoreboard players enable @s prd.ironman.cmd

execute if score #cmd prd.ironman.state matches 1 run function prd:ironman/suit/toggle_combat
execute if score #cmd prd.ironman.state matches 2 run function prd:ironman/suit/unequip
execute if score #cmd prd.ironman.state matches 3 run function prd:ironman/suit/equip_from_hand
execute if score #cmd prd.ironman.state matches 4 run function prd:ironman/suit/status
execute if score #cmd prd.ironman.state matches 10 run dialog show @s prd:ironman/quick_menu
execute if score #cmd prd.ironman.state matches 20 run dialog show @s prd:ironman/station_menu
execute if score #cmd prd.ironman.state matches 21 run function prd:ironman/station/apply_armor
execute if score #cmd prd.ironman.state matches 22 run function prd:ironman/station/install_tech
execute if score #cmd prd.ironman.state matches 23 run function prd:ironman/station/recharge
execute if score #cmd prd.ironman.state matches 24 run function prd:ironman/station/tune_overclock
execute if score #cmd prd.ironman.state matches 25 run function prd:ironman/station/tune_eco
execute if score #cmd prd.ironman.state matches 30 run function prd:ironman/dock/board
execute if score #cmd prd.ironman.state matches 31 run function prd:ironman/dock/reclaim
execute if score #cmd prd.ironman.state matches 32 run function prd:ironman/dock/summon_parts
execute if score #cmd prd.ironman.state matches 33 run function prd:ironman/dock/dock_from_hand
