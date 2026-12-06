# Detonate missile at its current position and deal AoE prd:energy damage excluding owner
data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.dmg int 1 run scoreboard players get @s prd.ironman.p_dmg
execute store result storage prd:ironman ctx.rad int 1 run scoreboard players get @s prd.ironman.p_rad
scoreboard players operation #m_owner prd.ironman.state = @s prd.ironman.p_owner

execute at @s run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..64]
execute at @s run playsound minecraft:entity.generic.explode player @a[distance=..32] ~ ~ ~ 0.9 1.1

# Attribute damage to owner if online/nearby (@a first, armor_stand fallback for tests), else unattributed prd:energy
scoreboard players set #m_has_owner prd.ironman.state 0
execute as @a[scores={prd.ironman.pid=1..}] if score @s prd.ironman.pid = #m_owner prd.ironman.state run tag @s add prd.ironman.m_owner_ent
execute if entity @a[tag=prd.ironman.m_owner_ent] run scoreboard players set #m_has_owner prd.ironman.state 1
execute if score #m_has_owner prd.ironman.state matches 0 at @s as @e[type=minecraft:armor_stand,scores={prd.ironman.pid=1..},distance=..160] if score @s prd.ironman.pid = #m_owner prd.ironman.state run tag @s add prd.ironman.m_owner_ent
execute if score #m_has_owner prd.ironman.state matches 0 at @s if entity @e[type=minecraft:armor_stand,tag=prd.ironman.m_owner_ent,distance=..160] run scoreboard players set #m_has_owner prd.ironman.state 2

execute at @s run function prd:ironman/behavior/missile_detonate_apply with storage prd:ironman ctx
execute if score #m_has_owner prd.ironman.state matches 1 run tag @a[tag=prd.ironman.m_owner_ent] remove prd.ironman.m_owner_ent
execute if score #m_has_owner prd.ironman.state matches 2 at @s run tag @e[type=minecraft:armor_stand,tag=prd.ironman.m_owner_ent,distance=..160] remove prd.ironman.m_owner_ent

data remove storage prd:ironman ctx
kill @s
