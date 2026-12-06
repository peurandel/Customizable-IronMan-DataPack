# Non-OP /trigger prd.ironman.orbit_cmd router
# 1=Drop Stored Suit, 2=Resupply Pod, 3=Orbital Ion Strike, 4=Satellite Scan, 5=Upload Held Core
scoreboard players operation #ocmd prd.ironman.state = @s prd.ironman.orbit_cmd
scoreboard players set @s prd.ironman.orbit_cmd 0
scoreboard players enable @s prd.ironman.orbit_cmd

execute if score #ocmd prd.ironman.state matches 1 run function prd:ironman/orbit/drop_suit
execute if score #ocmd prd.ironman.state matches 2 run function prd:ironman/orbit/resupply
execute if score #ocmd prd.ironman.state matches 3 run function prd:ironman/orbit/strike
execute if score #ocmd prd.ironman.state matches 4 run function prd:ironman/orbit/scan
execute if score #ocmd prd.ironman.state matches 5 run function prd:ironman/orbit/upload_core
