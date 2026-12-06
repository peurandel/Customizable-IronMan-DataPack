# Call Orbital Ion Strike along pilot gaze (pod type 3 — 25-tick telegraph, 30 prd:energy dmg, 0 block grief)
execute unless entity @s[tag=prd.ironman.wearing] run tellraw @s {text:"[IronMan] Not wearing a suit.",color:"red"}
execute unless entity @s[tag=prd.ironman.wearing] run return 0
execute if score @s prd.ironman.orbit_cd matches 1.. run tellraw @s {translate:"prd.ironman.msg.orbit_cd",fallback:"[Veronica] Satellite systems recharging.",color:"yellow"}
execute if score @s prd.ironman.orbit_cd matches 1.. run return 0
execute if score @s prd.ironman.overheated matches 1 run tellraw @s {text:"[IronMan] Suit overheated!",color:"red"}
execute if score @s prd.ironman.overheated matches 1 run return 0
execute unless score @s prd.ironman.energy matches 300.. run tellraw @s {text:"[IronMan] Insufficient energy (need 300).",color:"red"}
execute unless score @s prd.ironman.energy matches 300.. run return 0

scoreboard players remove @s prd.ironman.energy 300
scoreboard players add @s prd.ironman.heat 50
execute if score @s prd.ironman.heat >= @s prd.ironman.max_heat run scoreboard players operation @s prd.ironman.heat = @s prd.ironman.max_heat
execute if score @s prd.ironman.heat >= @s prd.ironman.max_heat run scoreboard players set @s prd.ironman.overheated 1
scoreboard players set @s prd.ironman.orbit_cd 200

scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid
scoreboard players set #aim_steps prd.ironman.state 24
execute anchored eyes positioned ^ ^ ^1 run function prd:ironman/orbit/aim_step
playsound minecraft:block.beacon.deactivate player @s ~ ~ ~ 0.7 1.8
tellraw @s {translate:"prd.ironman.msg.orbit_strike_locked",fallback:"[Veronica] Orbital Ion Strike target locked!",color:"gold"}
return 1
