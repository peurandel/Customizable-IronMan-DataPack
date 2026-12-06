# Launch all configured armor parts for MK42 (remote_parts_summon) from staggered offsets
scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid

# Feet (bit 8, delay 0)
execute if entity @s[tag=prd.ironman.cfg_feet] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.boots.item
execute if entity @s[tag=prd.ironman.cfg_feet] run scoreboard players set #spawn_slot prd.ironman.state 8
execute if entity @s[tag=prd.ironman.cfg_feet] run scoreboard players set #spawn_delay prd.ironman.state 0
execute if entity @s[tag=prd.ironman.cfg_feet] positioned ~-6 ~3 ~-6 run function prd:ironman/parts/spawn_part

# Legs (bit 4, delay 4)
execute if entity @s[tag=prd.ironman.cfg_legs] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.leggings.item
execute if entity @s[tag=prd.ironman.cfg_legs] run scoreboard players set #spawn_slot prd.ironman.state 4
execute if entity @s[tag=prd.ironman.cfg_legs] run scoreboard players set #spawn_delay prd.ironman.state 4
execute if entity @s[tag=prd.ironman.cfg_legs] positioned ~6 ~4 ~-6 run function prd:ironman/parts/spawn_part

# Chest (bit 2, delay 8)
execute if entity @s[tag=prd.ironman.cfg_chest] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.chestplate.item
execute if entity @s[tag=prd.ironman.cfg_chest] run scoreboard players set #spawn_slot prd.ironman.state 2
execute if entity @s[tag=prd.ironman.cfg_chest] run scoreboard players set #spawn_delay prd.ironman.state 8
execute if entity @s[tag=prd.ironman.cfg_chest] positioned ~-7 ~6 ~7 run function prd:ironman/parts/spawn_part

# Head (bit 1, delay 12)
execute if entity @s[tag=prd.ironman.cfg_head] run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.core.armor.helmet.item
execute if entity @s[tag=prd.ironman.cfg_head] run scoreboard players set #spawn_slot prd.ironman.state 1
execute if entity @s[tag=prd.ironman.cfg_head] run scoreboard players set #spawn_delay prd.ironman.state 12
execute if entity @s[tag=prd.ironman.cfg_head] positioned ~7 ~8 ~7 run function prd:ironman/parts/spawn_part
