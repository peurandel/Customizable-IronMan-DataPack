# Standalone forward thrust entrypoint: boots unlock full suit max_fly_speed; missing boots cap at 20
scoreboard players set #has_boots prd.ironman.state 0
execute if items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #has_boots prd.ironman.state 1

function prd:ironman/fly/accelerate_cached

execute if score #has_boots prd.ironman.state matches 0 if score @s prd.ironman.fly_speed matches 21.. run scoreboard players set @s prd.ironman.fly_speed 20
execute if score @s prd.ironman.fly_speed > @s prd.ironman.max_fly_speed run scoreboard players operation @s prd.ironman.fly_speed = @s prd.ironman.max_fly_speed
