execute unless score @s prd.ironman.pid matches 1.. run function prd:ironman/player/ensure_pid
tag @s[gamemode=spectator] add prd.ironman.spectator
tag @s[gamemode=!spectator] remove prd.ironman.spectator

# Death recovery (runs before suit tick)
execute if score @s prd.ironman.deaths matches 1.. run function prd:ironman/player/on_death

# Deferred keep_inventory=true restore once the player has respawned alive
execute if entity @s[tag=prd.ironman.pending_restore] unless data entity @s {Health:0.0f} run function prd:ironman/player/complete_restore

# Anti-spam & satellite cooldowns
execute if score @s prd.ironman.use_cd matches 1.. run scoreboard players remove @s prd.ironman.use_cd 1
execute if score @s prd.ironman.orbit_cd matches 1.. run scoreboard players remove @s prd.ironman.orbit_cd 1

# Anti-smuggling sweep (1 Hz for idle players; combat_off/unequip clear immediately on state exit)
execute if score #tick_cnt prd.ironman.state matches 0 unless score @s prd.ironman.combat matches 1 run clear @s *[minecraft:custom_data~{prd_ironman_ctrl:1b}]
execute if score #tick_cnt prd.ironman.state matches 0 unless entity @s[tag=prd.ironman.wearing] run clear @s *[minecraft:custom_data~{prd_ironman_armor:1b}]

# 1 Hz trigger enable heartbeat (handlers also re-enable immediately on use) + non-OP /trigger routing
execute if score #tick_cnt prd.ironman.state matches 0 run scoreboard players enable @s prd.ironman.cmd
execute unless score @s prd.ironman.cmd matches 0 run function prd:ironman/player/on_cmd
execute if score #tick_cnt prd.ironman.state matches 0 run scoreboard players enable @s prd.ironman.st_mode
execute unless score @s prd.ironman.st_mode matches 0 run function prd:ironman/station/set_mode
execute if score #tick_cnt prd.ironman.state matches 0 run scoreboard players enable @s prd.ironman.st_off
execute unless score @s prd.ironman.st_off matches 0 run function prd:ironman/station/set_offslot
execute if score #tick_cnt prd.ironman.state matches 0 run scoreboard players enable @s prd.ironman.st_skill
execute unless score @s prd.ironman.st_skill matches 0 run function prd:ironman/station/install_skill
execute if score #tick_cnt prd.ironman.state matches 0 run scoreboard players enable @s prd.ironman.part_cmd
execute unless score @s prd.ironman.part_cmd matches 0 run function prd:ironman/parts/toggle_part
execute if score #tick_cnt prd.ironman.state matches 0 run scoreboard players enable @s prd.ironman.orbit_cmd
execute unless score @s prd.ironman.orbit_cmd matches 0 run function prd:ironman/orbit/on_cmd

# Hot-path suit tick (0 macros/tick)
execute if entity @s[tag=prd.ironman.wearing] run function prd:ironman/suit/tick
