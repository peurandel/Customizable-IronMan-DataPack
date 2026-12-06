tag @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,tag=!prd.ironman.caster,tag=!prd.ironman.beam_hit,dx=0,dy=0,dz=0,sort=nearest,limit=1] add prd.ironman.hit_now
execute if score #pierce prd.ironman.state matches 1.. run tag @e[tag=prd.ironman.hit_now,dx=0,dy=0,dz=0] add prd.ironman.beam_hit
function prd:ironman/behavior/apply_damage with storage prd:ironman ctx
tag @e[tag=prd.ironman.hit_now,dx=0,dy=0,dz=0] remove prd.ironman.hit_now
particle minecraft:crit ~0.5 ~0.5 ~0.5 0.2 0.2 0.2 0.1 6 force @a[distance=..64]
playsound minecraft:entity.arrow.hit_player player @s ~ ~ ~ 0.5 1.2
execute if score #pierce prd.ironman.state matches 0 run scoreboard players set #steps prd.ironman.state 0
