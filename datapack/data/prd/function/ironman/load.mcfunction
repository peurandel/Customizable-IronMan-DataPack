# System & identity objectives
scoreboard objectives add prd.ironman.state dummy
scoreboard objectives add prd.ironman.pid dummy
scoreboard objectives add prd.ironman.cmd trigger
scoreboard objectives add prd.ironman.st_mode trigger
scoreboard objectives add prd.ironman.st_off trigger
scoreboard objectives add prd.ironman.st_skill trigger
scoreboard objectives add prd.ironman.part_cmd trigger
scoreboard objectives add prd.ironman.orbit_cmd trigger
scoreboard objectives add prd.ironman.deaths deathCount
scoreboard objectives add prd.ironman.hp health
scoreboard objectives add prd.ironman.use_cd dummy
scoreboard objectives add prd.ironman.orbit_cd dummy

# Deployment & suit mode state
scoreboard objectives add prd.ironman.deploy_mode dummy
scoreboard objectives add prd.ironman.uses_nano dummy
scoreboard objectives add prd.ironman.arrived_mask dummy
scoreboard objectives add prd.ironman.parts_timer dummy
scoreboard objectives add prd.ironman.dock_id dummy
scoreboard objectives add prd.ironman.combat dummy
scoreboard objectives add prd.ironman.slot dummy
scoreboard objectives add prd.ironman.offslot dummy
scoreboard objectives add prd.ironman.wear_cd dummy
scoreboard objectives add prd.ironman.cd dummy
scoreboard objectives add prd.ironman.ctrl_cd dummy
scoreboard objectives add prd.ironman.fly_speed dummy
scoreboard objectives add prd.ironman.max_fly_speed dummy
scoreboard objectives add prd.ironman.fly_tick dummy

# Zero-macro projectile runtime scoreboards
scoreboard objectives add prd.ironman.p_owner dummy
scoreboard objectives add prd.ironman.p_dmg dummy
scoreboard objectives add prd.ironman.p_rad dummy
scoreboard objectives add prd.ironman.p_spd dummy
scoreboard objectives add prd.ironman.p_home dummy
scoreboard objectives add prd.ironman.p_life dummy

# 4-axis hot-path resource scoreboards (0 macros/tick)
scoreboard objectives add prd.ironman.energy dummy
scoreboard objectives add prd.ironman.max_energy dummy
scoreboard objectives add prd.ironman.regen_e dummy
scoreboard objectives add prd.ironman.heat dummy
scoreboard objectives add prd.ironman.max_heat dummy
scoreboard objectives add prd.ironman.cooling dummy
scoreboard objectives add prd.ironman.overheated dummy
scoreboard objectives add prd.ironman.nano dummy
scoreboard objectives add prd.ironman.max_nano dummy
scoreboard objectives add prd.ironman.regen_n dummy
scoreboard objectives add prd.ironman.ammo dummy
scoreboard objectives add prd.ironman.max_ammo dummy

# Initialize persistent storage roots only if absent so /reload preserves player, dock & orbit data
execute unless data storage prd:ironman players run data modify storage prd:ironman players set value {}
execute unless data storage prd:ironman docks run data modify storage prd:ironman docks set value {}
execute unless data storage prd:ironman orbit run data modify storage prd:ironman orbit set value {}
execute unless data storage prd:ironman orbit_seq run data modify storage prd:ironman orbit_seq set value {}
data modify storage prd:ironman registry set value {skills:{},techs:{},modes:{}}
data remove storage prd:ironman ctx

# Ensure monotonic counters, tick ring counters, and math constants exist
scoreboard players add #next_pid prd.ironman.state 0
scoreboard players add #next_dock prd.ironman.state 0
scoreboard players add #next_orbit prd.ironman.state 0
scoreboard players set #tick_cnt prd.ironman.state 0
scoreboard players set #tick4 prd.ironman.state 0
scoreboard players set #2 prd.ironman.state 2
scoreboard players set #20 prd.ironman.state 20
scoreboard players set #72 prd.ironman.state 72
scoreboard players set #100 prd.ironman.state 100
scoreboard players set #loaded prd.ironman.state 1

# Enable non-OP /trigger commands for online players immediately on reload
scoreboard players enable @a prd.ironman.cmd
scoreboard players enable @a prd.ironman.st_mode
scoreboard players enable @a prd.ironman.st_off
scoreboard players enable @a prd.ironman.st_skill
scoreboard players enable @a prd.ironman.part_cmd
scoreboard players enable @a prd.ironman.orbit_cmd

# Ensure all online players have a persistent player ID on reload
execute as @a unless score @s prd.ironman.pid matches 1.. run function prd:ironman/player/ensure_pid

# Start slow maintenance loop and kick self-halting active entity loops
scoreboard players set #loop_missiles prd.ironman.state 0
scoreboard players set #loop_parts prd.ironman.state 0
scoreboard players set #loop_pods prd.ironman.state 0
schedule function prd:ironman/loop/slow 100t replace
schedule function prd:ironman/loop/missiles 1t replace
schedule function prd:ironman/loop/parts 1t replace
schedule function prd:ironman/loop/pods 1t replace

# Extensibility hook: built-in pack and external addons register skills/techs here
function #prd:ironman/register
