execute unless block ~ ~ ~ minecraft:barrel run return 0
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run tellraw @s {text:"[IronMan] Place a Suit Core in Barrel Slot 0 first.",color:"red"}
execute unless data block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{schema:2} run return 0

data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.st_core set from block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman

execute if score #st_mode prd.ironman.state matches 1 run data modify storage prd:ironman ctx.st_core.deployment_mode set value "direct_chest"
execute if score #st_mode prd.ironman.state matches 2 run data modify storage prd:ironman ctx.st_core.deployment_mode set value "armory_gantry"
execute if score #st_mode prd.ironman.state matches 3 run data modify storage prd:ironman ctx.st_core.deployment_mode set value "armor_stand_dock"
execute if score #st_mode prd.ironman.state matches 4 run data modify storage prd:ironman ctx.st_core.deployment_mode set value "remote_parts_summon"
execute if score #st_mode prd.ironman.state matches 5 run data modify storage prd:ironman ctx.st_core.deployment_mode set value "nano_deploy"

# Enable nanoparticle capacity automatically for nano_deploy; preserve nano skills on hybrid cores if nano.max > 0
scoreboard players set #nmax prd.ironman.state 0
execute if data storage prd:ironman ctx.st_core.resources.nano.max store result score #nmax prd.ironman.state run data get storage prd:ironman ctx.st_core.resources.nano.max
execute if score #st_mode prd.ironman.state matches 5 run data modify storage prd:ironman ctx.st_core.uses_nanoparticles set value 1b
execute if score #st_mode prd.ironman.state matches 5 if score #nmax prd.ironman.state matches ..0 run data modify storage prd:ironman ctx.st_core.resources.nano set value {current:1000,max:1000,regen:1}
execute if score #st_mode prd.ironman.state matches 1..4 if score #nmax prd.ironman.state matches ..0 run data modify storage prd:ironman ctx.st_core.uses_nanoparticles set value 0b

data modify block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman set from storage prd:ironman ctx.st_core
playsound minecraft:ui.button.click block @a[distance=..16] ~ ~ ~ 0.6 1.4
tellraw @s [{text:"[IronMan] Deployment Mode set to: ",color:"green"},{storage:"prd:ironman",nbt:"ctx.st_core.deployment_mode",color:"aqua"}]
data remove storage prd:ironman ctx
