# Places a Suit Station barrel + linked gantry/station marker at the current block
execute align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["prd.ironman.station_init"]}
execute as @e[type=minecraft:marker,tag=prd.ironman.station_init] at @s run function prd:ironman/station/init_marker
