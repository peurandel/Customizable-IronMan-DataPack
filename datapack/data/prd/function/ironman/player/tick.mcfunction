execute unless score @s prd.ironman.pid matches 1.. run function prd:ironman/player/ensure_pid

# Death recovery (runs before suit tick)
execute if score @s prd.ironman.deaths matches 1.. run function prd:ironman/player/on_death

# Deferred keep_inventory=true restore once the player has respawned alive
execute if entity @s[tag=prd.ironman.pending_restore] unless data entity @s {Health:0.0f} run function prd:ironman/player/complete_restore

# Anti-spam cooldown for core right-click
execute if score @s prd.ironman.use_cd matches 1.. run scoreboard players remove @s prd.ironman.use_cd 1

# Strip stray combat controller items outside combat mode (prevents smuggling/duping)
execute unless score @s prd.ironman.combat matches 1 run clear @s *[minecraft:custom_data~{prd_ironman_ctrl:1b}]

# Enable and route non-OP /trigger prd.ironman.cmd (used by 26.3 Dialog buttons)
scoreboard players enable @s prd.ironman.cmd
execute unless score @s prd.ironman.cmd matches 0 run function prd:ironman/player/on_cmd

# Hot-path suit tick (0 macros/tick)
execute if entity @s[tag=prd.ironman.wearing] run function prd:ironman/suit/tick
