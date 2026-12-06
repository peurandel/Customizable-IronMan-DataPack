# Unified Deployment Contract (expects storage prd:ironman ctx.core_item)
# Returns 1 on success, 0 on rejection.
execute unless score @s prd.ironman.pid matches 1.. run function prd:ironman/player/ensure_pid
execute if entity @s[tag=prd.ironman.wearing] run tellraw @s {text:"[IronMan] Already wearing a suit.",color:"red"}
execute if entity @s[tag=prd.ironman.wearing] run return 0
execute unless data storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman{schema:2} run return 0

data modify storage prd:ironman ctx.core set from storage prd:ironman ctx.core_item.components."minecraft:custom_data".prd_ironman

# Resolve deployment_mode string -> numeric code (0..4)
scoreboard players set #mode prd.ironman.state -1
execute if data storage prd:ironman ctx.core{deployment_mode:"direct_chest"} run scoreboard players set #mode prd.ironman.state 0
execute if data storage prd:ironman ctx.core{deployment_mode:"armory_gantry"} run scoreboard players set #mode prd.ironman.state 1
execute if data storage prd:ironman ctx.core{deployment_mode:"armor_stand_dock"} run scoreboard players set #mode prd.ironman.state 2
execute if data storage prd:ironman ctx.core{deployment_mode:"remote_parts_summon"} run scoreboard players set #mode prd.ironman.state 3
execute if data storage prd:ironman ctx.core{deployment_mode:"nano_deploy"} run scoreboard players set #mode prd.ironman.state 4

execute if score #mode prd.ironman.state matches -1 run tellraw @s {text:"[IronMan] Unknown deployment_mode in suit core.",color:"red"}
execute if score #mode prd.ironman.state matches -1 run return 0

# Mode gate checks (non-destructive rejection; always returns 0 for players)
execute if score #mode prd.ironman.state matches 1 unless entity @e[type=minecraft:marker,tag=prd.ironman.gantry,distance=..6] run tellraw @s {text:"[IronMan] ARMORY_GANTRY suits can only be equipped at a Suit Station/Gantry.",color:"red"}
execute if score #mode prd.ironman.state matches 1 unless entity @e[type=minecraft:marker,tag=prd.ironman.gantry,distance=..6] run return 0
execute if score #mode prd.ironman.state matches 2 unless data storage prd:ironman ctx.from_dock run return run function prd:ironman/dock/spawn_dock
execute if score #mode prd.ironman.state matches 4 unless data storage prd:ironman ctx.core{uses_nanoparticles:1b} run tellraw @s {text:"[IronMan] NANO_DEPLOY requires uses_nanoparticles:1b on the core.",color:"red"}
execute if score #mode prd.ironman.state matches 4 unless data storage prd:ironman ctx.core{uses_nanoparticles:1b} run return 0

# Backup existing player armor via single equipment NBT copy (8 -> 1 entity serialization)
data modify storage prd:ironman ctx.saved_armor set value {}
data remove storage prd:ironman ctx.eq
data modify storage prd:ironman ctx.eq set from entity @s equipment
execute if data storage prd:ironman ctx.eq.head.id run data modify storage prd:ironman ctx.saved_armor.head set from storage prd:ironman ctx.eq.head
execute if data storage prd:ironman ctx.eq.chest.id run data modify storage prd:ironman ctx.saved_armor.chest set from storage prd:ironman ctx.eq.chest
execute if data storage prd:ironman ctx.eq.legs.id run data modify storage prd:ironman ctx.saved_armor.legs set from storage prd:ironman ctx.eq.legs
execute if data storage prd:ironman ctx.eq.feet.id run data modify storage prd:ironman ctx.saved_armor.feet set from storage prd:ironman ctx.eq.feet
data remove storage prd:ironman ctx.eq

item replace entity @s armor.head with minecraft:air
item replace entity @s armor.chest with minecraft:air
item replace entity @s armor.legs with minecraft:air
item replace entity @s armor.feet with minecraft:air

# Strip Slot byte and normalize count to 1 if copied from SelectedItem
data remove storage prd:ironman ctx.core_item.Slot
data modify storage prd:ironman ctx.core_item.count set value 1

# Persist into Cold Storage keyed by pid (event-only macro)
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
function prd:ironman/suit/equip_save_db with storage prd:ironman ctx

# Hydrate hot-path scoreboards (0 macros/tick after this; guarded by if data so defaults stay intact)
scoreboard players operation @s prd.ironman.deploy_mode = #mode prd.ironman.state
tag @s remove prd.ironman.nano_deploying
execute if score @s prd.ironman.deploy_mode matches 4 run tag @s add prd.ironman.nano_deploying
scoreboard players set @s prd.ironman.uses_nano 0
execute if data storage prd:ironman ctx.core{uses_nanoparticles:1b} run scoreboard players set @s prd.ironman.uses_nano 1
scoreboard players set @s prd.ironman.combat 0
scoreboard players set @s prd.ironman.overheated 0
scoreboard players set @s prd.ironman.wear_cd 0
scoreboard players set @s prd.ironman.offslot 8
execute if data storage prd:ironman ctx.core.offslot store result score @s prd.ironman.offslot run data get storage prd:ironman ctx.core.offslot

scoreboard players set @s prd.ironman.energy 0
scoreboard players set @s prd.ironman.max_energy 1000
scoreboard players set @s prd.ironman.regen_e 0
execute if data storage prd:ironman ctx.core.resources.energy.current store result score @s prd.ironman.energy run data get storage prd:ironman ctx.core.resources.energy.current
execute if data storage prd:ironman ctx.core.resources.energy.max store result score @s prd.ironman.max_energy run data get storage prd:ironman ctx.core.resources.energy.max
execute if data storage prd:ironman ctx.core.resources.energy.regen store result score @s prd.ironman.regen_e run data get storage prd:ironman ctx.core.resources.energy.regen

scoreboard players set @s prd.ironman.heat 0
scoreboard players set @s prd.ironman.max_heat 100
scoreboard players set @s prd.ironman.cooling 1
execute if data storage prd:ironman ctx.core.resources.heat.current store result score @s prd.ironman.heat run data get storage prd:ironman ctx.core.resources.heat.current
execute if data storage prd:ironman ctx.core.resources.heat.max store result score @s prd.ironman.max_heat run data get storage prd:ironman ctx.core.resources.heat.max
execute if data storage prd:ironman ctx.core.resources.heat.cooling store result score @s prd.ironman.cooling run data get storage prd:ironman ctx.core.resources.heat.cooling

scoreboard players set @s prd.ironman.nano 0
scoreboard players set @s prd.ironman.max_nano 0
scoreboard players set @s prd.ironman.regen_n 0
execute if data storage prd:ironman ctx.core.resources.nano.current store result score @s prd.ironman.nano run data get storage prd:ironman ctx.core.resources.nano.current
execute if data storage prd:ironman ctx.core.resources.nano.max store result score @s prd.ironman.max_nano run data get storage prd:ironman ctx.core.resources.nano.max
execute if data storage prd:ironman ctx.core.resources.nano.regen store result score @s prd.ironman.regen_n run data get storage prd:ironman ctx.core.resources.nano.regen

scoreboard players set @s prd.ironman.ammo 0
scoreboard players set @s prd.ironman.max_ammo 0
execute if data storage prd:ironman ctx.core.resources.ammo.current store result score @s prd.ironman.ammo run data get storage prd:ironman ctx.core.resources.ammo.current
execute if data storage prd:ironman ctx.core.resources.ammo.max store result score @s prd.ironman.max_ammo run data get storage prd:ironman ctx.core.resources.ammo.max

# Tag configured armor pieces for 0-macro nano formation checks
tag @s remove prd.ironman.cfg_head
tag @s remove prd.ironman.cfg_chest
tag @s remove prd.ironman.cfg_legs
tag @s remove prd.ironman.cfg_feet
execute if data storage prd:ironman ctx.core.armor.helmet.item.id run tag @s add prd.ironman.cfg_head
execute if data storage prd:ironman ctx.core.armor.chestplate.item.id run tag @s add prd.ironman.cfg_chest
execute if data storage prd:ironman ctx.core.armor.leggings.item.id run tag @s add prd.ironman.cfg_legs
execute if data storage prd:ironman ctx.core.armor.boots.item.id run tag @s add prd.ironman.cfg_feet

# Cache configurable max_fly_speed
scoreboard players set @s prd.ironman.max_fly_speed 0
scoreboard players set @s prd.ironman.fly_speed 0
scoreboard players set @s prd.ironman.fly_tick 0
execute if data storage prd:ironman ctx.core.techs[{id:"prd:ironman/tech/flight"}] run scoreboard players set @s prd.ironman.max_fly_speed 200
execute if data storage prd:ironman ctx.core.techs[{id:"prd:ironman/tech/flight"}].max_speed store result score @s prd.ironman.max_fly_speed run data get storage prd:ironman ctx.core.techs[{id:"prd:ironman/tech/flight"}].max_speed

tag @s add prd.ironman.wearing
tag @s add prd.ironman.this
# Immediate full armor equip for direct_chest (0), armory_gantry (1), and close-boarded armor_stand_dock (2)
execute unless data storage prd:ironman ctx.dock_parts_launch if score @s prd.ironman.deploy_mode matches 0..2 run function prd:ironman/suit/wear_all
tag @s remove prd.ironman.this

# Autonomous homing parts launch: from docked mannequin (ctx.dock_parts_launch) OR remote_parts_summon (mode 3)
scoreboard players set @s prd.ironman.arrived_mask 0
scoreboard players set @s prd.ironman.parts_timer 0
execute if data storage prd:ironman ctx.dock_parts_launch run function prd:ironman/parts/sync_mask
execute if data storage prd:ironman ctx.dock_parts_launch if score @s prd.ironman.arrived_mask matches ..14 run scoreboard players set @s prd.ironman.parts_timer 160
execute if data storage prd:ironman ctx.dock_parts_launch if score @s prd.ironman.arrived_mask matches ..14 run scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid
execute if data storage prd:ironman ctx.dock_parts_launch if score @s prd.ironman.arrived_mask matches ..14 at @e[type=minecraft:mannequin,tag=prd.ironman.dock_target,distance=..96,limit=1] run function prd:ironman/parts/launch_from_dock

execute unless data storage prd:ironman ctx.dock_parts_launch if score @s prd.ironman.deploy_mode matches 3 run function prd:ironman/parts/sync_mask
execute unless data storage prd:ironman ctx.dock_parts_launch if score @s prd.ironman.deploy_mode matches 3 if score @s prd.ironman.arrived_mask matches ..14 run scoreboard players set @s prd.ironman.parts_timer 160
execute unless data storage prd:ironman ctx.dock_parts_launch if score @s prd.ironman.deploy_mode matches 3 if score @s prd.ironman.arrived_mask matches ..14 run function prd:ironman/parts/launch_all
execute if score @s prd.ironman.parts_timer matches 1.. run schedule function prd:ironman/loop/parts 1t replace

playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.6 1.4
tellraw @s [{text:"[IronMan] Suit deployed: ",color:"aqua"},{nbt:"ctx.core.name",storage:"prd:ironman",color:"gold"}]
return 1
