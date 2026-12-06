# Assign a permanent sequential player ID without touching vanilla attributes
execute store result score @s prd.ironman.pid run scoreboard players add #next_pid prd.ironman.state 1
