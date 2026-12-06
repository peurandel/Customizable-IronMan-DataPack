# Reusable Behavior: homing_missile (Micro Missile / Heavy Warhead)
# Reads stats from storage prd:ironman ctx.skill.stats: {damage, radius, speed, homing_range, life}
scoreboard players set #m_dmg prd.ironman.state 12
scoreboard players set #m_rad prd.ironman.state 3
scoreboard players set #m_spd prd.ironman.state 5
scoreboard players set #m_home prd.ironman.state 12
scoreboard players set #m_life prd.ironman.state 60

execute if data storage prd:ironman ctx.skill.stats.damage store result score #m_dmg prd.ironman.state run data get storage prd:ironman ctx.skill.stats.damage
execute if data storage prd:ironman ctx.skill.stats.radius store result score #m_rad prd.ironman.state run data get storage prd:ironman ctx.skill.stats.radius
execute if data storage prd:ironman ctx.skill.stats.speed store result score #m_spd prd.ironman.state run data get storage prd:ironman ctx.skill.stats.speed
execute if data storage prd:ironman ctx.skill.stats.homing_range store result score #m_home prd.ironman.state run data get storage prd:ironman ctx.skill.stats.homing_range
execute if data storage prd:ironman ctx.skill.stats.life store result score #m_life prd.ironman.state run data get storage prd:ironman ctx.skill.stats.life

scoreboard players operation #m_owner prd.ironman.state = @s prd.ironman.pid
execute at @s anchored eyes positioned ^ ^ ^0.8 rotated as @s summon minecraft:marker run function prd:ironman/behavior/init_missile
schedule function prd:ironman/loop/missiles 1t replace

playsound minecraft:entity.firework_rocket.launch player @a[distance=..24] ~ ~ ~ 0.8 1.2
