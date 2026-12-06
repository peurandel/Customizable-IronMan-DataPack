# Detonate Orbital Ion Strike (30 prd:energy damage in 5-block radius, owner-safe, 0 block grief)
particle minecraft:explosion_emitter ~ ~0.5 ~ 0 0 0 0 2
particle minecraft:soul_fire_flame ~ ~8 ~ 0.6 8.0 0.6 0.05 80
particle minecraft:electric_spark ~ ~1 ~ 2.0 1.0 2.0 0.15 40
playsound minecraft:entity.lightning_bolt.thunder player @a[distance=..64] ~ ~ ~ 1.0 1.2
playsound minecraft:entity.generic.explode player @a[distance=..64] ~ ~ ~ 1.0 0.8

scoreboard players operation #pid prd.ironman.state = @s prd.ironman.p_owner
execute as @e[type=!#prd:ironman/non_targetable,distance=..5] unless score @s prd.ironman.pid = #pid prd.ironman.state run damage @s 30 prd:energy

kill @s
