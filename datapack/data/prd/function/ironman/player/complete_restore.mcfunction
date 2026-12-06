tag @s remove prd.ironman.pending_restore
data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
function prd:ironman/suit/unequip_load_db with storage prd:ironman ctx

# Restore saved original armor, offhand, and return core at respawned location
tag @s add prd.ironman.this
function prd:ironman/suit/restore_saved_armor
data remove storage prd:ironman ctx.item
function prd:ironman/suit/combat_load_offhand with storage prd:ironman ctx
execute if data storage prd:ironman ctx.item.id run function prd:ironman/suit/restore_offhand
execute if data storage prd:ironman ctx.core_item.id run function prd:ironman/suit/return_core_item
tag @s remove prd.ironman.this

function prd:ironman/suit/unequip_clear_db with storage prd:ironman ctx
data remove storage prd:ironman ctx
