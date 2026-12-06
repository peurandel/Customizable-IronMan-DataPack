# 5-second (100t) maintenance loop: station lifecycle, station_init fallback, trigger heartbeat, and chunk-reload loop recovery
execute as @e[type=minecraft:marker,tag=prd.ironman.station] at @s run function prd:ironman/station/tick
execute as @e[type=minecraft:marker,tag=prd.ironman.station_init] at @s run function prd:ironman/station/init_marker

# Reset any stray negative trigger values and re-enable non-OP /trigger commands for all online players
scoreboard players set @a[scores={prd.ironman.cmd=..-1}] prd.ironman.cmd 0
scoreboard players set @a[scores={prd.ironman.st_mode=..-1}] prd.ironman.st_mode 0
scoreboard players set @a[scores={prd.ironman.st_off=..-1}] prd.ironman.st_off 0
scoreboard players set @a[scores={prd.ironman.st_skill=..-1}] prd.ironman.st_skill 0
scoreboard players set @a[scores={prd.ironman.part_cmd=..-1}] prd.ironman.part_cmd 0
scoreboard players set @a[scores={prd.ironman.orbit_cmd=..-1}] prd.ironman.orbit_cmd 0
scoreboard players enable @a prd.ironman.cmd
scoreboard players enable @a prd.ironman.st_mode
scoreboard players enable @a prd.ironman.st_off
scoreboard players enable @a prd.ironman.st_skill
scoreboard players enable @a prd.ironman.part_cmd
scoreboard players enable @a prd.ironman.orbit_cmd

# Wake self-halting active entity loops if matching entities loaded back into ticking chunks
execute unless score #loop_missiles prd.ironman.state matches 1 if entity @e[type=minecraft:marker,tag=prd.ironman.proj.missile] run schedule function prd:ironman/loop/missiles 1t replace
execute unless score #loop_parts prd.ironman.state matches 1 if entity @e[type=minecraft:item_display,tag=prd.ironman.part] run schedule function prd:ironman/loop/parts 1t replace
execute unless score #loop_parts prd.ironman.state matches 1 if entity @e[type=minecraft:item_display,tag=prd.ironman.part_eject] run schedule function prd:ironman/loop/parts 1t replace
execute unless score #loop_pods prd.ironman.state matches 1 if entity @e[type=minecraft:marker,tag=prd.ironman.pod] run schedule function prd:ironman/loop/pods 1t replace

schedule function prd:ironman/loop/slow 100t replace
