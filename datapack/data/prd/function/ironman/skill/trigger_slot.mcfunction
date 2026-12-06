data remove storage prd:ironman ctx
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
execute store result storage prd:ironman ctx.slot int 1 run scoreboard players get @s prd.ironman.slot
function prd:ironman/skill/load_slot_skill with storage prd:ironman ctx
execute unless data storage prd:ironman ctx.skill.behavior run data remove storage prd:ironman ctx
execute unless data storage prd:ironman ctx.skill.behavior run return 0
execute store result score #cast_ok prd.ironman.state run function prd:ironman/skill/evaluate_and_cast
data remove storage prd:ironman ctx
return run scoreboard players get #cast_ok prd.ironman.state
