# Event-driven Suit Station initialization when placing a Suit Station spawn egg
advancement revoke @s only prd:ironman/station_egg_use
execute at @s as @e[type=minecraft:marker,tag=prd.ironman.station_init,distance=..8] at @s run function prd:ironman/station/init_marker
