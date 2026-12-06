# Assign a permanent sequential player ID without touching vanilla attributes
execute store result score @s prd.ironman.pid run scoreboard players add #next_pid prd.ironman.state 1
scoreboard players enable @s prd.ironman.cmd
scoreboard players enable @s prd.ironman.st_mode
scoreboard players enable @s prd.ironman.st_off
scoreboard players enable @s prd.ironman.st_skill
scoreboard players enable @s prd.ironman.part_cmd
scoreboard players enable @s prd.ironman.orbit_cmd
