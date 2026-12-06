# Initialize newly summoned mannequin suit dock and dress it in configured suit armor
scoreboard players set #dock_spawned prd.ironman.state 1
data merge entity @s {Invulnerable:1b,Silent:1b,immovable:1b,hide_description:1b,CustomNameVisible:1b}
data modify entity @s CustomName set from storage prd:ironman ctx.core.name
tag @s add prd.ironman.dock
tag @s add prd.ironman.this
scoreboard players operation @s prd.ironman.p_owner = #pid prd.ironman.state
scoreboard players operation @s prd.ironman.dock_id = #did prd.ironman.state
function prd:ironman/suit/wear_all
tag @s remove prd.ironman.this
