# Safely exit combat mode: remove controller and restore backed-up offhand item
# Preserves ctx.death_drop if called from unequip/on_death.
clear @s *[minecraft:custom_data~{prd_ironman_ctrl:1b}]
execute if items entity @s weapon.offhand *[minecraft:custom_data~{prd_ironman_ctrl:1b}] run item replace entity @s weapon.offhand with minecraft:air
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{prd_ironman_ctrl:1b}] run item replace entity @s weapon.mainhand with minecraft:air

scoreboard players set @s prd.ironman.combat 0

data remove storage prd:ironman ctx.item
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
function prd:ironman/suit/combat_load_offhand with storage prd:ironman ctx

tag @s add prd.ironman.this
execute if data storage prd:ironman ctx.item.id run function prd:ironman/suit/restore_offhand
tag @s remove prd.ironman.this

function prd:ironman/suit/combat_clear_offhand with storage prd:ironman ctx
data remove storage prd:ironman ctx.item

execute unless data storage prd:ironman ctx.suppress_msg run tellraw @s {text:"[IronMan] Combat Mode: OFF",color:"green"}
