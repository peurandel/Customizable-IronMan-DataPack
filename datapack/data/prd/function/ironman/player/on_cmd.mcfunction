# Non-OP /trigger prd.ironman.cmd router
# 1 = toggle combat mode, 2 = unequip suit, 3 = equip from hand, 4 = diagnostics, 10 = open quick menu
scoreboard players operation #cmd prd.ironman.state = @s prd.ironman.cmd
scoreboard players set @s prd.ironman.cmd 0

execute if score #cmd prd.ironman.state matches 1 run function prd:ironman/suit/toggle_combat
execute if score #cmd prd.ironman.state matches 2 run function prd:ironman/suit/unequip
execute if score #cmd prd.ironman.state matches 3 run function prd:ironman/suit/equip_from_hand
execute if score #cmd prd.ironman.state matches 4 run function prd:ironman/suit/status
execute if score #cmd prd.ironman.state matches 10 run dialog show @s prd:ironman/quick_menu
