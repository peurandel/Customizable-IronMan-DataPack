# 0-macro hot-path tick (filtered @a dispatches; active entity loops run on self-halting schedules)
scoreboard players add #tick_cnt prd.ironman.state 1
execute if score #tick_cnt prd.ironman.state matches 20.. run scoreboard players set #tick_cnt prd.ironman.state 0
scoreboard players add #tick4 prd.ironman.state 1
execute if score #tick4 prd.ironman.state matches 4.. run scoreboard players set #tick4 prd.ironman.state 0

# Track spectator tag for combat targeting exclusions
tag @a[gamemode=spectator,tag=!prd.ironman.spectator] add prd.ironman.spectator
tag @a[gamemode=!spectator,tag=prd.ironman.spectator] remove prd.ironman.spectator

# Death recovery (runs before suit tick) & deferred keep_inventory respawn restore
execute as @a[scores={prd.ironman.deaths=1..}] at @s run function prd:ironman/player/on_death
execute as @a[tag=prd.ironman.pending_restore,scores={prd.ironman.hp=1..}] at @s run function prd:ironman/player/complete_restore

# Anti-spam & satellite cooldowns
scoreboard players remove @a[scores={prd.ironman.use_cd=1..}] prd.ironman.use_cd 1
scoreboard players remove @a[scores={prd.ironman.orbit_cd=1..}] prd.ironman.orbit_cd 1

# Non-OP /trigger command routing
execute as @a[scores={prd.ironman.cmd=1..}] at @s run function prd:ironman/player/on_cmd
execute as @a[scores={prd.ironman.st_mode=1..}] at @s run function prd:ironman/station/set_mode
execute as @a[scores={prd.ironman.st_off=1..}] at @s run function prd:ironman/station/set_offslot
execute as @a[scores={prd.ironman.st_skill=1..}] at @s run function prd:ironman/station/install_skill
execute as @a[scores={prd.ironman.part_cmd=1..}] at @s run function prd:ironman/parts/toggle_part
execute as @a[scores={prd.ironman.orbit_cmd=1..}] at @s run function prd:ironman/orbit/on_cmd

# Hot-path suit tick for active wearers (0 macros/tick)
execute as @a[tag=prd.ironman.wearing] at @s run function prd:ironman/suit/tick
