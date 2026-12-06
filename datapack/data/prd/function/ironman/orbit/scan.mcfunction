# Satellite Target Scanner: highlights nearby targets within 48 blocks with Glowing (8s)
execute unless entity @s[tag=prd.ironman.wearing] run tellraw @s {text:"[IronMan] Not wearing a suit.",color:"red"}
execute unless entity @s[tag=prd.ironman.wearing] run return 0
execute if score @s prd.ironman.orbit_cd matches 1.. run tellraw @s {translate:"prd.ironman.msg.orbit_cd",fallback:"[Veronica] Satellite systems recharging.",color:"yellow"}
execute if score @s prd.ironman.orbit_cd matches 1.. run return 0
execute unless score @s prd.ironman.energy matches 40.. run tellraw @s {text:"[IronMan] Insufficient energy (need 40).",color:"red"}
execute unless score @s prd.ironman.energy matches 40.. run return 0

scoreboard players remove @s prd.ironman.energy 40
scoreboard players set @s prd.ironman.orbit_cd 100
scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid
scoreboard players set #scan_cnt prd.ironman.state 0

execute as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,distance=..48] unless score @s prd.ironman.pid = #pid prd.ironman.state run effect give @s minecraft:glowing 8 0 true
execute as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,distance=..48] unless score @s prd.ironman.pid = #pid prd.ironman.state run scoreboard players add #scan_cnt prd.ironman.state 1

playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 0.9 1.6
tellraw @s [{translate:"prd.ironman.msg.orbit_scan",fallback:"[Veronica] Satellite scan contacts: ",color:"aqua"},{score:{name:"#scan_cnt",objective:"prd.ironman.state"},color:"gold"}]
return 1
