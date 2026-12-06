# 0-macro hot-path tick for active suit wearers
# 1. Energy regeneration (clamped to max_energy)
execute if score @s prd.ironman.regen_e matches 1.. if score @s prd.ironman.energy < @s prd.ironman.max_energy run scoreboard players operation @s prd.ironman.energy += @s prd.ironman.regen_e
execute if score @s prd.ironman.energy > @s prd.ironman.max_energy run scoreboard players operation @s prd.ironman.energy = @s prd.ironman.max_energy

# 2. Heat passive cooling & overheat state machine
execute if score @s prd.ironman.heat matches 1.. if score @s prd.ironman.cooling matches 1.. run scoreboard players operation @s prd.ironman.heat -= @s prd.ironman.cooling
execute if score @s prd.ironman.heat matches ..0 run scoreboard players set @s prd.ironman.heat 0
execute if score @s prd.ironman.heat >= @s prd.ironman.max_heat run scoreboard players set @s prd.ironman.overheated 1
execute if score @s prd.ironman.overheated matches 1 if score @s prd.ironman.heat matches ..0 run scoreboard players set @s prd.ironman.overheated 0

# 3. Nanoparticle regeneration (only for nano-capable cores, clamped to max_nano)
execute if score @s prd.ironman.uses_nano matches 1 if score @s prd.ironman.regen_n matches 1.. if score @s prd.ironman.nano < @s prd.ironman.max_nano run scoreboard players operation @s prd.ironman.nano += @s prd.ironman.regen_n
execute if score @s prd.ironman.uses_nano matches 1 if score @s prd.ironman.nano > @s prd.ironman.max_nano run scoreboard players operation @s prd.ironman.nano = @s prd.ironman.max_nano

# 4. Skill cooldowns & F-key swap panic-exit from combat mode (0 macros)
execute if score @s prd.ironman.cd matches 1.. run scoreboard players remove @s prd.ironman.cd 1
execute if score @s prd.ironman.ctrl_cd matches 1.. run scoreboard players remove @s prd.ironman.ctrl_cd 1
execute if score @s prd.ironman.combat matches 1 unless items entity @s weapon.offhand *[minecraft:custom_data~{prd_ironman_ctrl:1b}] run function prd:ironman/suit/combat_off

# 5. Realistic WASD Flight (0 macros): airborne + sneak engages; active pilots run fly/tick
execute if entity @s[tag=!prd.ironman.flying] if score @s prd.ironman.max_fly_speed matches 1.. unless predicate prd:ironman/on_ground if predicate prd:ironman/sneaking run function prd:ironman/fly/start
execute if entity @s[tag=prd.ironman.flying] run function prd:ironman/fly/tick

# 6. Sequential nanoparticle armor formation (deploy_mode == 4) & MK42 assembly timeout (deploy_mode == 3)
execute if score @s prd.ironman.deploy_mode matches 4 run function prd:ironman/suit/nano_check
execute if score @s prd.ironman.deploy_mode matches 3 if score @s prd.ironman.arrived_mask matches ..14 run function prd:ironman/parts/check_timeout

# 7. Actionbar HUD (0 macros)
execute if entity @s[tag=prd.ironman.wearing] run function prd:ironman/suit/hud
