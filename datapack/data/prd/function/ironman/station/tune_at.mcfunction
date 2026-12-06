execute unless block ~ ~ ~ minecraft:barrel run return 0
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.tune set from block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][0]
execute unless data storage prd:ironman ctx.tune.behavior run tellraw @s {text:"[IronMan] Suit Core in Slot 0 has no skill in Hotbar Slot 1 to tune.",color:"yellow"}
execute unless data storage prd:ironman ctx.tune.behavior run data remove storage prd:ironman ctx
execute unless data storage prd:ironman ctx.tune.behavior run return 0

# Bounded, reversible tuning tiers (-2..+2) computed from tune_base (prevents infinite overclock & 1-cost exploit)
scoreboard players set #tier prd.ironman.state 0
execute if data storage prd:ironman ctx.tune.tune_tier store result score #tier prd.ironman.state run data get storage prd:ironman ctx.tune.tune_tier
scoreboard players operation #tier prd.ironman.state += #t_delta prd.ironman.state

execute if score #tier prd.ironman.state matches 3.. run tellraw @s {text:"[IronMan] Primary skill is already at maximum Overclock (+2).",color:"yellow"}
execute if score #tier prd.ironman.state matches 3.. run data remove storage prd:ironman ctx
execute if score #tier prd.ironman.state matches 3.. run return 0
execute if score #tier prd.ironman.state matches ..-3 run tellraw @s {text:"[IronMan] Primary skill is already at minimum Eco (-2).",color:"yellow"}
execute if score #tier prd.ironman.state matches ..-3 run data remove storage prd:ironman ctx
execute if score #tier prd.ironman.state matches ..-3 run return 0

# Snapshot immutable original stats on first tune so tier transitions never drift
execute unless data storage prd:ironman ctx.tune.tune_base run data modify storage prd:ironman ctx.tune.tune_base set value {}
execute unless data storage prd:ironman ctx.tune.tune_base.damage if data storage prd:ironman ctx.tune.stats.damage run data modify storage prd:ironman ctx.tune.tune_base.damage set from storage prd:ironman ctx.tune.stats.damage
execute unless data storage prd:ironman ctx.tune.tune_base.energy if data storage prd:ironman ctx.tune.cost.energy run data modify storage prd:ironman ctx.tune.tune_base.energy set from storage prd:ironman ctx.tune.cost.energy
execute unless data storage prd:ironman ctx.tune.tune_base.heat if data storage prd:ironman ctx.tune.cost.heat run data modify storage prd:ironman ctx.tune.tune_base.heat set from storage prd:ironman ctx.tune.cost.heat

execute if score #tier prd.ironman.state matches -2 run scoreboard players set #t_num prd.ironman.state 9
execute if score #tier prd.ironman.state matches -2 run scoreboard players set #t_den prd.ironman.state 16
execute if score #tier prd.ironman.state matches -1 run scoreboard players set #t_num prd.ironman.state 3
execute if score #tier prd.ironman.state matches -1 run scoreboard players set #t_den prd.ironman.state 4
execute if score #tier prd.ironman.state matches 0 run scoreboard players set #t_num prd.ironman.state 1
execute if score #tier prd.ironman.state matches 0 run scoreboard players set #t_den prd.ironman.state 1
execute if score #tier prd.ironman.state matches 1 run scoreboard players set #t_num prd.ironman.state 3
execute if score #tier prd.ironman.state matches 1 run scoreboard players set #t_den prd.ironman.state 2
execute if score #tier prd.ironman.state matches 2 run scoreboard players set #t_num prd.ironman.state 9
execute if score #tier prd.ironman.state matches 2 run scoreboard players set #t_den prd.ironman.state 4

# Scale damage, energy, heat from tune_base (clamped >= 1 if originally > 0)
scoreboard players set #v prd.ironman.state 0
execute if data storage prd:ironman ctx.tune.tune_base.damage store result score #v prd.ironman.state run data get storage prd:ironman ctx.tune.tune_base.damage
scoreboard players operation #orig prd.ironman.state = #v prd.ironman.state
execute if score #orig prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state *= #t_num prd.ironman.state
execute if score #orig prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state /= #t_den prd.ironman.state
execute if score #orig prd.ironman.state matches 1.. if score #v prd.ironman.state matches ..0 run scoreboard players set #v prd.ironman.state 1
execute if score #orig prd.ironman.state matches 1.. store result storage prd:ironman ctx.tune.stats.damage int 1 run scoreboard players get #v prd.ironman.state

scoreboard players set #v prd.ironman.state 0
execute if data storage prd:ironman ctx.tune.tune_base.energy store result score #v prd.ironman.state run data get storage prd:ironman ctx.tune.tune_base.energy
scoreboard players operation #orig prd.ironman.state = #v prd.ironman.state
execute if score #orig prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state *= #t_num prd.ironman.state
execute if score #orig prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state /= #t_den prd.ironman.state
execute if score #orig prd.ironman.state matches 1.. if score #v prd.ironman.state matches ..0 run scoreboard players set #v prd.ironman.state 1
execute if score #orig prd.ironman.state matches 1.. store result storage prd:ironman ctx.tune.cost.energy int 1 run scoreboard players get #v prd.ironman.state

scoreboard players set #v prd.ironman.state 0
execute if data storage prd:ironman ctx.tune.tune_base.heat store result score #v prd.ironman.state run data get storage prd:ironman ctx.tune.tune_base.heat
scoreboard players operation #orig prd.ironman.state = #v prd.ironman.state
execute if score #orig prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state *= #t_num prd.ironman.state
execute if score #orig prd.ironman.state matches 1.. run scoreboard players operation #v prd.ironman.state /= #t_den prd.ironman.state
execute if score #orig prd.ironman.state matches 1.. if score #v prd.ironman.state matches ..0 run scoreboard players set #v prd.ironman.state 1
execute if score #orig prd.ironman.state matches 1.. store result storage prd:ironman ctx.tune.cost.heat int 1 run scoreboard players get #v prd.ironman.state

execute store result storage prd:ironman ctx.tune.tune_tier int 1 run scoreboard players get #tier prd.ironman.state
data modify block ~ ~ ~ Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][0] set from storage prd:ironman ctx.tune
data remove storage prd:ironman ctx
playsound minecraft:block.enchantment_table.use block @a[distance=..16] ~ ~ ~ 0.6 1.4
tellraw @s {text:"[IronMan] Tuned primary skill output and resource cost.",color:"aqua"}
return 1
