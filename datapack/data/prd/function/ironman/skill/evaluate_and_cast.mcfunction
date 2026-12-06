# Unified Parameterized Multi-Resource Skill Evaluator (expects storage prd:ironman ctx.skill)
# Works for both players and AI/test entities. Returns 1 on cast, 0 on rejection (atomic: 0 drain on reject).
execute unless data storage prd:ironman ctx.skill.behavior run return 0

# 1. Global overheat & cooldown gates
execute if score @s prd.ironman.overheated matches 1 run tellraw @s {text:"[IronMan] OVERHEATED!",color:"red"}
execute if score @s prd.ironman.overheated matches 1 run return 0
execute if score @s prd.ironman.cd matches 1.. run return 0

# 2. Extract 4-axis resource costs (default 0)
scoreboard players set #c_energy prd.ironman.state 0
scoreboard players set #c_heat prd.ironman.state 0
scoreboard players set #c_nano prd.ironman.state 0
scoreboard players set #c_ammo prd.ironman.state 0
scoreboard players set #c_cd prd.ironman.state 0
execute if data storage prd:ironman ctx.skill.cost.energy store result score #c_energy prd.ironman.state run data get storage prd:ironman ctx.skill.cost.energy
execute if data storage prd:ironman ctx.skill.cost.heat store result score #c_heat prd.ironman.state run data get storage prd:ironman ctx.skill.cost.heat
execute if data storage prd:ironman ctx.skill.cost.nano store result score #c_nano prd.ironman.state run data get storage prd:ironman ctx.skill.cost.nano
execute if data storage prd:ironman ctx.skill.cost.ammo store result score #c_ammo prd.ironman.state run data get storage prd:ironman ctx.skill.cost.ammo
execute if data storage prd:ironman ctx.skill.cooldown store result score #c_cd prd.ironman.state run data get storage prd:ironman ctx.skill.cooldown

# 3. Validate all 4 resource axes BEFORE deducting anything
execute if score #c_energy prd.ironman.state matches 1.. if score @s prd.ironman.energy < #c_energy prd.ironman.state run tellraw @s {text:"[IronMan] Insufficient Energy.",color:"red"}
execute if score #c_energy prd.ironman.state matches 1.. if score @s prd.ironman.energy < #c_energy prd.ironman.state run return 0
execute if score #c_nano prd.ironman.state matches 1.. if score @s prd.ironman.nano < #c_nano prd.ironman.state run tellraw @s {text:"[IronMan] Insufficient Nanoparticles.",color:"aqua"}
execute if score #c_nano prd.ironman.state matches 1.. if score @s prd.ironman.nano < #c_nano prd.ironman.state run return 0
execute if score #c_ammo prd.ironman.state matches 1.. if score @s prd.ironman.ammo < #c_ammo prd.ironman.state run tellraw @s {text:"[IronMan] Out of Ammo.",color:"yellow"}
execute if score #c_ammo prd.ironman.state matches 1.. if score @s prd.ironman.ammo < #c_ammo prd.ironman.state run return 0

# 4. Optional physical item cost check (cost.item_id + cost.item_count)
scoreboard players set #item_ok prd.ironman.state 1
execute if data storage prd:ironman ctx.skill.cost.item_id store result score #item_ok prd.ironman.state run function prd:ironman/skill/check_item_cost with storage prd:ironman ctx.skill.cost
execute unless score #item_ok prd.ironman.state matches 1 run tellraw @s {text:"[IronMan] Missing required munition item.",color:"yellow"}
execute unless score #item_ok prd.ironman.state matches 1 run return 0

# 5. Atomic deduction across all axes
execute if score #c_energy prd.ironman.state matches 1.. run scoreboard players operation @s prd.ironman.energy -= #c_energy prd.ironman.state
execute if score #c_nano prd.ironman.state matches 1.. run scoreboard players operation @s prd.ironman.nano -= #c_nano prd.ironman.state
execute if score #c_ammo prd.ironman.state matches 1.. run scoreboard players operation @s prd.ironman.ammo -= #c_ammo prd.ironman.state
execute if score #c_heat prd.ironman.state matches 1.. run scoreboard players operation @s prd.ironman.heat += #c_heat prd.ironman.state
execute if score @s prd.ironman.heat >= @s prd.ironman.max_heat run scoreboard players operation @s prd.ironman.heat = @s prd.ironman.max_heat
execute if score @s prd.ironman.heat >= @s prd.ironman.max_heat run scoreboard players set @s prd.ironman.overheated 1
execute if data storage prd:ironman ctx.skill.cost.item_id unless data storage prd:ironman ctx.skill.cost.item_count run data modify storage prd:ironman ctx.skill.cost.item_count set value 1
execute if data storage prd:ironman ctx.skill.cost.item_id run function prd:ironman/skill/consume_item_cost with storage prd:ironman ctx.skill.cost
execute if score #c_cd prd.ironman.state matches 1.. run scoreboard players operation @s prd.ironman.cd = #c_cd prd.ironman.state

# 6. Dispatch behavior handler dynamically via prd:ironman/dispatch_skill (supports external addons)
data modify storage prd:ironman ctx.handler set from storage prd:ironman ctx.skill.behavior
tag @s add prd.ironman.caster
function prd:ironman/dispatch_skill with storage prd:ironman ctx
tag @s remove prd.ironman.caster
return 1
