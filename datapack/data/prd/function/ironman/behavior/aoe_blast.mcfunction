# Reusable Behavior: aoe_blast (Kinetic Blast / Shockwave Pulse)
# Reads stats from storage prd:ironman ctx.skill.stats: {damage, radius}
scoreboard players set #a_dmg prd.ironman.state 14
scoreboard players set #a_rad prd.ironman.state 5
execute if data storage prd:ironman ctx.skill.stats.damage store result score #a_dmg prd.ironman.state run data get storage prd:ironman ctx.skill.stats.damage
execute if data storage prd:ironman ctx.skill.stats.radius store result score #a_rad prd.ironman.state run data get storage prd:ironman ctx.skill.stats.radius

execute store result storage prd:ironman ctx.dmg int 1 run scoreboard players get #a_dmg prd.ironman.state
execute store result storage prd:ironman ctx.rad int 1 run scoreboard players get #a_rad prd.ironman.state

particle minecraft:sonic_boom ~ ~1 ~ 0 0 0 0 1 force @a[distance=..64]
particle minecraft:explosion ~ ~1 ~ 1.5 0.8 1.5 0.1 8 force @a[distance=..64]
playsound minecraft:entity.warden.sonic_boom player @a[distance=..32] ~ ~ ~ 0.8 1.2

function prd:ironman/behavior/aoe_blast_apply with storage prd:ironman ctx
