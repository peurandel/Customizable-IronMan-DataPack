# Forward thrust helper using cached #has_boots prd.ironman.state (caller enforces speed caps)
scoreboard players remove @s prd.ironman.energy 1
execute if score @s prd.ironman.fly_speed matches 100.. run scoreboard players remove @s prd.ironman.energy 2
execute if score @s prd.ironman.energy matches ..0 run scoreboard players set @s prd.ironman.energy 0

execute if score #has_boots prd.ironman.state matches 1 run scoreboard players add @s prd.ironman.fly_speed 4
execute if score #has_boots prd.ironman.state matches 0 run scoreboard players add @s prd.ironman.fly_speed 2
