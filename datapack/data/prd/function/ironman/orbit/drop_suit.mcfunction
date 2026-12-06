# Request Emergency Orbital Suit Drop from Veronica reserve (pod type 1)
execute unless score @s prd.ironman.pid matches 1.. run function prd:ironman/player/ensure_pid
execute if score @s prd.ironman.orbit_cd matches 1.. run tellraw @s {translate:"prd.ironman.msg.orbit_cd",fallback:"[Veronica] Satellite systems recharging.",color:"yellow"}
execute if score @s prd.ironman.orbit_cd matches 1.. run return 0

data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
function prd:ironman/orbit/load_core with storage prd:ironman ctx
execute unless data storage prd:ironman ctx.core_item.id run tellraw @s {translate:"prd.ironman.msg.orbit_empty",fallback:"[Veronica] No suit core in orbital reserve. Upload one first.",color:"red"}
execute unless data storage prd:ironman ctx.core_item.id run data remove storage prd:ironman ctx
execute unless data storage prd:ironman ctx.core_item.id run return 0
scoreboard players set #pod_seq prd.ironman.state 0
execute if data storage prd:ironman ctx.seq store result score #pod_seq prd.ironman.state run data get storage prd:ironman ctx.seq
data remove storage prd:ironman ctx

# Prevent launching two simultaneous suit drop pods for the same pilot
scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid
scoreboard players set #busy prd.ironman.state 0
execute as @e[type=minecraft:marker,tag=prd.ironman.pod] if score @s prd.ironman.p_owner = #pid prd.ironman.state if score @s prd.ironman.p_spd matches 1 run scoreboard players set #busy prd.ironman.state 1
execute if score #busy prd.ironman.state matches 1 run return 0

scoreboard players set @s prd.ironman.orbit_cd 100
scoreboard players set #sky_steps prd.ironman.state 24
scoreboard players set #pod_type prd.ironman.state 1
execute positioned ~ ~1 ~ run function prd:ironman/orbit/spawn_pod_sky
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.6 1.6
tellraw @s {translate:"prd.ironman.msg.orbit_suit_inbound",fallback:"[Veronica] Emergency suit drop pod inbound!",color:"aqua"}
return 1
