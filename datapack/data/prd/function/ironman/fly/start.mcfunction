# Start Realistic WASD Flight (0 macros)
execute if entity @s[tag=prd.ironman.flying] run return 0
execute unless score @s prd.ironman.max_fly_speed matches 1.. run return 0
execute if score @s prd.ironman.overheated matches 1 run return 0
execute unless score @s prd.ironman.energy matches 5.. run return 0
execute unless items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] run return 0

tag @s add prd.ironman.flying
scoreboard players set @s prd.ironman.fly_speed 0
scoreboard players set @s prd.ironman.fly_tick 0

# Clean any stale flycore owned by this pilot before spawning a fresh one
scoreboard players operation #f_owner prd.ironman.state = @s prd.ironman.pid
execute as @e[type=minecraft:marker,tag=prd.ironman.flycore] if score @s prd.ironman.p_owner = #f_owner prd.ironman.state run kill @s

execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["prd.ironman.flycore","prd.ironman.new_flycore"]}
execute at @s rotated as @s run tp @e[type=minecraft:marker,tag=prd.ironman.new_flycore,limit=1] ~ ~ ~ ~ ~
scoreboard players operation @e[type=minecraft:marker,tag=prd.ironman.new_flycore,limit=1] prd.ironman.p_owner = @s prd.ironman.pid
tag @e[type=minecraft:marker,tag=prd.ironman.new_flycore] remove prd.ironman.new_flycore

playsound minecraft:item.firecharge.use player @a[distance=..16] ~ ~ ~ 0.6 1.2
