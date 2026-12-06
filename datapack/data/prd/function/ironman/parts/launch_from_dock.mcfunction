# Launch all configured armor parts directly off a docked mannequin's body (staggered 0/4/8/12 ticks)
# Must be called positioned at the docked mannequin, with #pid and ctx.core set.
particle minecraft:cloud ~ ~1 ~ 0.4 0.6 0.4 0.05 16
particle minecraft:electric_spark ~ ~1 ~ 0.4 0.6 0.4 0.08 12
playsound minecraft:entity.firework_rocket.launch player @a[distance=..32] ~ ~ ~ 0.7 1.3

# Feet (bit 8, delay 0)
execute if entity @s[tag=prd.ironman.cfg_feet] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.boots.item
execute if entity @s[tag=prd.ironman.cfg_feet] run scoreboard players set #spawn_slot prd.ironman.state 8
execute if entity @s[tag=prd.ironman.cfg_feet] run scoreboard players set #spawn_delay prd.ironman.state 0
execute if entity @s[tag=prd.ironman.cfg_feet] positioned ~ ~0.2 ~ run function prd:ironman/parts/spawn_part

# Legs (bit 4, delay 4)
execute if entity @s[tag=prd.ironman.cfg_legs] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.leggings.item
execute if entity @s[tag=prd.ironman.cfg_legs] run scoreboard players set #spawn_slot prd.ironman.state 4
execute if entity @s[tag=prd.ironman.cfg_legs] run scoreboard players set #spawn_delay prd.ironman.state 4
execute if entity @s[tag=prd.ironman.cfg_legs] positioned ~ ~0.7 ~ run function prd:ironman/parts/spawn_part

# Chest (bit 2, delay 8)
execute if entity @s[tag=prd.ironman.cfg_chest] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.chestplate.item
execute if entity @s[tag=prd.ironman.cfg_chest] run scoreboard players set #spawn_slot prd.ironman.state 2
execute if entity @s[tag=prd.ironman.cfg_chest] run scoreboard players set #spawn_delay prd.ironman.state 8
execute if entity @s[tag=prd.ironman.cfg_chest] positioned ~ ~1.2 ~ run function prd:ironman/parts/spawn_part

# Head (bit 1, delay 12)
execute if entity @s[tag=prd.ironman.cfg_head] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.helmet.item
execute if entity @s[tag=prd.ironman.cfg_head] run scoreboard players set #spawn_slot prd.ironman.state 1
execute if entity @s[tag=prd.ironman.cfg_head] run scoreboard players set #spawn_delay prd.ironman.state 12
execute if entity @s[tag=prd.ironman.cfg_head] positioned ~ ~1.7 ~ run function prd:ironman/parts/spawn_part
