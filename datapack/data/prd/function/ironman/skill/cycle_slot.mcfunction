data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
execute store result storage prd:ironman ctx.slot int 1 run scoreboard players get @s prd.ironman.slot
function prd:ironman/skill/cycle_slot_apply with storage prd:ironman ctx
data remove storage prd:ironman ctx
