# Request Orbital Resupply Pod (ammo/energy/nano refill + heat purge, pod type 2)
execute unless entity @s[tag=prd.ironman.wearing] run return run tellraw @s {text:"[IronMan] Not wearing a suit.",color:"red"}
execute if score @s prd.ironman.orbit_cd matches 1.. run return run tellraw @s {translate:"prd.ironman.msg.orbit_cd",fallback:"[Veronica] Satellite systems recharging.",color:"yellow"}

scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid
scoreboard players set @s prd.ironman.orbit_cd 400
execute positioned ~ ~24 ~ summon minecraft:marker run function prd:ironman/orbit/init_resupply_pod
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.6 1.4
tellraw @s {translate:"prd.ironman.msg.orbit_resupply_inbound",fallback:"[Veronica] Orbital resupply pod inbound!",color:"aqua"}
return 1
