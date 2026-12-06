# Snaps spawn-egg or placed marker to block center, places named barrel, and tags as both station & gantry
execute align xyz run tp @s ~0.5 ~ ~0.5
setblock ~ ~ ~ minecraft:barrel[facing=up]{CustomName:{text:"Suit Station",color:"aqua"}} replace
tag @s remove prd.ironman.station_init
tag @s add prd.ironman.station
tag @s add prd.ironman.gantry
playsound minecraft:block.anvil.place block @a[distance=..16] ~ ~ ~ 0.6 1.3
