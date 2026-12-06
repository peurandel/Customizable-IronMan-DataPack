# 0-macro timeout countdown for initial MK42 autonomous assembly; safely rolls back on expiry
execute unless score @s prd.ironman.parts_timer matches 1.. run return 0
scoreboard players remove @s prd.ironman.parts_timer 1
execute if score @s prd.ironman.parts_timer matches 1.. run return 0

# Timed out before all parts arrived -> clean up flying parts and roll back suit safely
tellraw @s {translate:"prd.ironman.msg.parts_timeout",fallback:"[IronMan] Autonomous assembly timed out — rolling back and returning core.",color:"red"}
function prd:ironman/parts/cleanup_owner
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.force_unequip set value 1b
function prd:ironman/suit/unequip_run
