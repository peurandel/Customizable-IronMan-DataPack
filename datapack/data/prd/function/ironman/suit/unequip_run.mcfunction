# Internal Unified Unequip Contract. Returns 1 on success, 0 on rejection.
# Callers (on_death / parts timeout) may pre-set ctx.{force_unequip:1b, death_drop:1b, defer_return:1b}.
# Public voluntary callers MUST invoke prd:ironman/suit/unequip (which clears stale ctx first).
execute unless entity @s[tag=prd.ironman.wearing] run tellraw @s {text:"[IronMan] Not wearing a suit.",color:"gray"}
execute unless entity @s[tag=prd.ironman.wearing] run data remove storage prd:ironman ctx
execute unless entity @s[tag=prd.ironman.wearing] run return 0

# Enforce ARMORY_GANTRY (1) proximity unless force_unequip=1b (death/timeout rollback)
execute unless data storage prd:ironman ctx.force_unequip if score @s prd.ironman.deploy_mode matches 1 unless entity @e[type=minecraft:marker,tag=prd.ironman.gantry,distance=..6] run tellraw @s {text:"[IronMan] ARMORY_GANTRY suits can only be unequipped at a Suit Station/Gantry.",color:"red"}
execute unless data storage prd:ironman ctx.force_unequip if score @s prd.ironman.deploy_mode matches 1 unless entity @e[type=minecraft:marker,tag=prd.ironman.gantry,distance=..6] run data remove storage prd:ironman ctx
execute unless data storage prd:ironman ctx.force_unequip if score @s prd.ironman.deploy_mode matches 1 unless entity @e[type=minecraft:marker,tag=prd.ironman.gantry,distance=..6] run return 0

# Refund remaining durability ONLY for verified prd_ironman_armor:1b pieces when deploy_mode == 4, then remove suit armor
data remove storage prd:ironman ctx.eq
execute if score @s prd.ironman.deploy_mode matches 4 if score @s prd.ironman.uses_nano matches 1 run data modify storage prd:ironman ctx.eq set from entity @s equipment
function prd:ironman/suit/refund_nano_slot {slot:"head"}
function prd:ironman/suit/refund_nano_slot {slot:"chest"}
function prd:ironman/suit/refund_nano_slot {slot:"legs"}
function prd:ironman/suit/refund_nano_slot {slot:"feet"}
data remove storage prd:ironman ctx.eq
# Strip any smuggled suit armor pieces from inventory (prevents armor duplication)
clear @s *[minecraft:custom_data~{prd_ironman_armor:1b}]

# Clamp refunded nano to max_nano (prevents nano overflow exploit)
execute if score @s prd.ironman.uses_nano matches 1 if score @s prd.ironman.nano > @s prd.ironman.max_nano run scoreboard players operation @s prd.ironman.nano = @s prd.ironman.max_nano

# Load player cold DB into ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
function prd:ironman/suit/unequip_load_db with storage prd:ironman ctx

# Sync updated 4-axis resource values back into the core_item before returning it
execute store result storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman.resources.energy.current int 1 run scoreboard players get @s prd.ironman.energy
execute store result storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman.resources.heat.current int 1 run scoreboard players get @s prd.ironman.heat
execute store result storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman.resources.nano.current int 1 run scoreboard players get @s prd.ironman.nano
execute store result storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman.resources.ammo.current int 1 run scoreboard players get @s prd.ironman.ammo

# Stop active flight cleanly before clearing DB/tags
execute if entity @s[tag=prd.ironman.flying] run function prd:ironman/fly/stop

# Exit combat mode safely before wiping DB (defer_return keeps saved_offhand for post-respawn)
execute if score @s prd.ironman.combat matches 1 unless data storage prd:ironman ctx.defer_return run data modify storage prd:ironman ctx.suppress_msg set value 1b
execute if score @s prd.ironman.combat matches 1 unless data storage prd:ironman ctx.defer_return run function prd:ironman/suit/combat_off
execute if score @s prd.ironman.combat matches 1 if data storage prd:ironman ctx.defer_return run clear @s *[minecraft:custom_data~{prd_ironman_ctrl:1b}]
execute if score @s prd.ironman.combat matches 1 if data storage prd:ironman ctx.defer_return if items entity @s weapon.offhand *[minecraft:custom_data~{prd_ironman_ctrl:1b}] run item replace entity @s weapon.offhand with minecraft:air

# Clean up any in-flight MK42 parts and clear wearing/mode state immediately
scoreboard players operation #unequip_mode prd.ironman.state = @s prd.ironman.deploy_mode
function prd:ironman/parts/cleanup_owner
tag @s remove prd.ironman.wearing
tag @s remove prd.ironman.nano_deploying
tag @s remove prd.ironman.cfg_head
tag @s remove prd.ironman.cfg_chest
tag @s remove prd.ironman.cfg_legs
tag @s remove prd.ironman.cfg_feet
scoreboard players set @s prd.ironman.deploy_mode 0
scoreboard players set @s prd.ironman.arrived_mask 0
scoreboard players set @s prd.ironman.parts_timer 0
scoreboard players set @s prd.ironman.combat 0
scoreboard players set @s prd.ironman.overheated 0
scoreboard players set @s prd.ironman.wear_cd 0
scoreboard players set @s prd.ironman.cd 0
scoreboard players set @s prd.ironman.ctrl_cd 0

# If defer_return=1b (keep_inventory=true death), save synced core_item back to DB for post-respawn restore
execute if data storage prd:ironman ctx.defer_return run return run function prd:ironman/suit/unequip_defer

# Otherwise restore original armor & return/drop/re-dock core now, then clean DB
tag @s add prd.ironman.this
function prd:ironman/suit/restore_saved_armor
tag @s remove prd.ironman.this

scoreboard players set #redocked prd.ironman.state 0
execute if score #unequip_mode prd.ironman.state matches 2 unless data storage prd:ironman ctx.force_unequip if data storage prd:ironman ctx.core_item.id store result score #redocked prd.ironman.state run function prd:ironman/dock/spawn_dock
tag @s add prd.ironman.this
execute if score #redocked prd.ironman.state matches 0 if data storage prd:ironman ctx.core_item.id run function prd:ironman/suit/return_core_item
tag @s remove prd.ironman.this

function prd:ironman/suit/unequip_clear_db with storage prd:ironman ctx
data remove storage prd:ironman ctx

playsound minecraft:block.beacon.deactivate player @s ~ ~ ~ 0.6 1.2
title @s actionbar {text:"Suit Offline",color:"red"}
return 1
