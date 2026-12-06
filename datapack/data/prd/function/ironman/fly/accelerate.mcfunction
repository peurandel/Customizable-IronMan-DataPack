# Forward thrust: boots unlock full suit max_fly_speed; missing boots cap at 20 (hand stabilizers only)
scoreboard players remove @s prd.ironman.energy 1
execute if score @s prd.ironman.fly_speed matches 100.. run scoreboard players remove @s prd.ironman.energy 1
execute if score @s prd.ironman.energy matches ..0 run scoreboard players set @s prd.ironman.energy 0

execute if items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players add @s prd.ironman.fly_speed 4
execute unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players add @s prd.ironman.fly_speed 2

execute unless items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] if score @s prd.ironman.fly_speed matches 21.. run scoreboard players set @s prd.ironman.fly_speed 20
execute if score @s prd.ironman.fly_speed > @s prd.ironman.max_fly_speed run scoreboard players operation @s prd.ironman.fly_speed = @s prd.ironman.max_fly_speed
