# Request Orbital Resupply Pod (ammo/energy/nano refill + heat purge, pod type 2)
execute unless entity @s[tag=prd.ironman.wearing] run tellraw @s {text:"[IronMan] Not wearing a suit.",color:"red"}
execute unless entity @s[tag=prd.ironman.wearing] run return 0
execute if score @s prd.ironman.orbit_cd matches 1.. run tellraw @s {translate:"prd.ironman.msg.orbit_cd",fallback:"[Veronica] Satellite systems recharging.",color:"yellow"}
execute if score @s prd.ironman.orbit_cd matches 1.. run return 0

scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid
scoreboard players set @s prd.ironman.orbit_cd 400
scoreboard players set #sky_steps prd.ironman.state 24
scoreboard players set #pod_type prd.ironman.state 2
execute positioned ~ ~1 ~ run function prd:ironman/orbit/spawn_pod_sky
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.6 1.4
tellraw @s {translate:"prd.ironman.msg.orbit_resupply_inbound",fallback:"[Veronica] Orbital resupply pod inbound!",color:"aqua"}
return 1
