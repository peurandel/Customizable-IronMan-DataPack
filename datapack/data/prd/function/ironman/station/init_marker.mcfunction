# Snaps spawn-egg or placed marker to block center, places named barrel if passable, and tags as both station & gantry
execute align xyz run tp @s ~0.5 ~ ~0.5
scoreboard players set #st_fail prd.ironman.state 0
execute at @s if entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..0.5] run scoreboard players set #st_fail prd.ironman.state 1
execute at @s unless block ~ ~ ~ #prd:ironman/passable run scoreboard players set #st_fail prd.ironman.state 1
execute if score #st_fail prd.ironman.state matches 1 at @s as @p[distance=..8,gamemode=!creative] run function prd:ironman/give/station
execute if score #st_fail prd.ironman.state matches 1 at @s run tellraw @p[distance=..8] {text:"[IronMan] Cannot place Suit Station here (blocked or already occupied).",color:"red"}
execute if score #st_fail prd.ironman.state matches 1 run return run kill @s
execute at @s run setblock ~ ~ ~ minecraft:barrel[facing=up]{CustomName:{text:"Suit Station",color:"aqua"}} replace
tag @s remove prd.ironman.station_init
tag @s add prd.ironman.station
tag @s add prd.ironman.gantry
execute at @s run playsound minecraft:block.anvil.place block @a[distance=..16] ~ ~ ~ 0.6 1.3
