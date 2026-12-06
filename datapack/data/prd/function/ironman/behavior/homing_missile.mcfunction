# Reusable Behavior: homing_missile (Micro Missile / Heavy Warhead)
# Reads stats from storage prd:ironman ctx.skill.stats: {damage, radius, speed, homing_range, life}
scoreboard players set #m_dmg prd.ironman.state 12
scoreboard players set #m_rad prd.ironman.state 3
scoreboard players set #m_spd prd.ironman.state 5
scoreboard players set #m_home prd.ironman.state 12
scoreboard players set #m_life prd.ironman.state 60

execute store result score #m_dmg prd.ironman.state run data get storage prd:ironman ctx.skill.stats.damage
execute store result score #m_rad prd.ironman.state run data get storage prd:ironman ctx.skill.stats.radius
execute store result score #m_spd prd.ironman.state run data get storage prd:ironman ctx.skill.stats.speed
execute store result score #m_home prd.ironman.state run data get storage prd:ironman ctx.skill.stats.homing_range
execute store result score #m_life prd.ironman.state run data get storage prd:ironman ctx.skill.stats.life

execute at @s anchored eyes positioned ^ ^ ^0.8 run summon minecraft:marker ~ ~ ~ {Tags:["prd.ironman.proj","prd.ironman.proj.missile","prd.ironman.new_proj"]}
execute at @s anchored eyes rotated as @s run tp @e[type=minecraft:marker,tag=prd.ironman.new_proj,limit=1] ^ ^ ^0.8 ~ ~
scoreboard players operation @e[type=minecraft:marker,tag=prd.ironman.new_proj,limit=1] prd.ironman.p_owner = @s prd.ironman.pid
scoreboard players operation @e[type=minecraft:marker,tag=prd.ironman.new_proj,limit=1] prd.ironman.p_dmg = #m_dmg prd.ironman.state
scoreboard players operation @e[type=minecraft:marker,tag=prd.ironman.new_proj,limit=1] prd.ironman.p_rad = #m_rad prd.ironman.state
scoreboard players operation @e[type=minecraft:marker,tag=prd.ironman.new_proj,limit=1] prd.ironman.p_spd = #m_spd prd.ironman.state
scoreboard players operation @e[type=minecraft:marker,tag=prd.ironman.new_proj,limit=1] prd.ironman.p_home = #m_home prd.ironman.state
scoreboard players operation @e[type=minecraft:marker,tag=prd.ironman.new_proj,limit=1] prd.ironman.p_life = #m_life prd.ironman.state
tag @e[type=minecraft:marker,tag=prd.ironman.new_proj] remove prd.ironman.new_proj

playsound minecraft:entity.firework_rocket.launch player @a[distance=..24] ~ ~ ~ 0.8 1.2
