# Detonate missile at its current position and deal AoE prd:energy damage excluding owner
data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.dmg int 1 run scoreboard players get @s prd.ironman.p_dmg
execute store result storage prd:ironman ctx.rad int 1 run scoreboard players get @s prd.ironman.p_rad
scoreboard players operation #m_owner prd.ironman.state = @s prd.ironman.p_owner

execute at @s run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..64]
execute at @s run playsound minecraft:entity.generic.explode player @a[distance=..32] ~ ~ ~ 0.9 1.1

# Attribute damage to owner if still loaded/online, otherwise unattributed prd:energy
execute as @e[scores={prd.ironman.pid=1..}] if score @s prd.ironman.pid = #m_owner prd.ironman.state run tag @s add prd.ironman.m_owner_ent
execute at @s run function prd:ironman/behavior/missile_detonate_apply with storage prd:ironman ctx
tag @e[tag=prd.ironman.m_owner_ent] remove prd.ironman.m_owner_ent

data remove storage prd:ironman ctx
kill @s
