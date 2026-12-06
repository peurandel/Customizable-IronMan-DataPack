# Reusable Behavior: raycast_beam (Repulsor / Power Repulsor / Unibeam / Nano Beam)
# Reads stats from storage prd:ironman ctx.skill.stats: {damage, range, pierce, style}
# 0 macros during ray traversal; at most 1 macro per hit.
scoreboard players set #dmg prd.ironman.state 6
scoreboard players set #steps prd.ironman.state 60
scoreboard players set #pierce prd.ironman.state 0
scoreboard players set #style prd.ironman.state 0

execute if data storage prd:ironman ctx.skill.stats.damage store result score #dmg prd.ironman.state run data get storage prd:ironman ctx.skill.stats.damage
execute if data storage prd:ironman ctx.skill.stats.range store result score #steps prd.ironman.state run data get storage prd:ironman ctx.skill.stats.range 2
execute if data storage prd:ironman ctx.skill.stats.pierce store result score #pierce prd.ironman.state run data get storage prd:ironman ctx.skill.stats.pierce
execute if data storage prd:ironman ctx.skill.stats.style store result score #style prd.ironman.state run data get storage prd:ironman ctx.skill.stats.style

execute if score #steps prd.ironman.state matches 200.. run scoreboard players set #steps prd.ironman.state 200
execute store result storage prd:ironman ctx.dmg int 1 run scoreboard players get #dmg prd.ironman.state

playsound minecraft:entity.blaze.shoot player @a[distance=..24] ~ ~ ~ 0.6 1.6
execute anchored eyes positioned ^ ^ ^0.6 run function prd:ironman/behavior/raycast_step
execute if score #pierce prd.ironman.state matches 1.. run tag @e[tag=prd.ironman.beam_hit,distance=..112] remove prd.ironman.beam_hit
