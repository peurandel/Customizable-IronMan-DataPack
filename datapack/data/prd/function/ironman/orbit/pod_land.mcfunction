# Handle orbital pod landing (1=Suit Drop, 2=Resupply Pod), zero block grief & zero core dupes
particle minecraft:explosion_emitter ~ ~0.5 ~ 0 0 0 0 1
particle minecraft:flame ~ ~0.3 ~ 1.0 0.2 1.0 0.08 24
playsound minecraft:entity.generic.explode player @a[distance=..40] ~ ~ ~ 0.8 1.1

scoreboard players operation #pid prd.ironman.state = @s prd.ironman.p_owner
execute if score @s prd.ironman.p_spd matches 1 run function prd:ironman/orbit/pod_deliver_suit
execute if score @s prd.ironman.p_spd matches 2 run function prd:ironman/orbit/pod_deliver_resupply

kill @s
