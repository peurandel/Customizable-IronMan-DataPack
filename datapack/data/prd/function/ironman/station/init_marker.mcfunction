# Snaps spawn-egg or placed marker to block center, places named barrel if passable, and tags as both station & gantry
execute align xyz run tp @s ~0.5 ~ ~0.5
execute at @s if entity @e[type=minecraft:marker,tag=prd.ironman.station,distance=..0.5] run return run kill @s
execute at @s unless block ~ ~ ~ #prd:ironman/passable run return run kill @s
execute at @s run setblock ~ ~ ~ minecraft:barrel[facing=up]{CustomName:{text:"Suit Station",color:"aqua"}} replace
tag @s remove prd.ironman.station_init
tag @s add prd.ironman.station
tag @s add prd.ironman.gantry
execute at @s run playsound minecraft:block.anvil.place block @a[distance=..16] ~ ~ ~ 0.6 1.3
