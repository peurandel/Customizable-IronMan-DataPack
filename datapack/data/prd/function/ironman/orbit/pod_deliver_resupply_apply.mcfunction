scoreboard players set #resup_ok prd.ironman.state 1
scoreboard players operation @s prd.ironman.ammo = @s prd.ironman.max_ammo

scoreboard players operation #add_e prd.ironman.state = @s prd.ironman.max_energy
scoreboard players operation #add_e prd.ironman.state /= #2 prd.ironman.state
scoreboard players operation @s prd.ironman.energy += #add_e prd.ironman.state
execute if score @s prd.ironman.energy > @s prd.ironman.max_energy run scoreboard players operation @s prd.ironman.energy = @s prd.ironman.max_energy

scoreboard players operation #add_n prd.ironman.state = @s prd.ironman.max_nano
scoreboard players operation #add_n prd.ironman.state /= #2 prd.ironman.state
execute if score @s prd.ironman.uses_nano matches 1 run scoreboard players operation @s prd.ironman.nano += #add_n prd.ironman.state
execute if score @s prd.ironman.uses_nano matches 1 if score @s prd.ironman.nano > @s prd.ironman.max_nano run scoreboard players operation @s prd.ironman.nano = @s prd.ironman.max_nano

scoreboard players set @s prd.ironman.heat 0
scoreboard players set @s prd.ironman.overheated 0
playsound minecraft:block.beacon.power_select player @s ~ ~ ~ 0.8 1.5
tellraw @s {translate:"prd.ironman.msg.orbit_resupply_done",fallback:"[Veronica] Orbital resupply delivered (Ammo full, +50%% Energy/Nano, Heat purged)!",color:"green"}
