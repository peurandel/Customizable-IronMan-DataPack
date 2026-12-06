# Kill all in-flight autonomous parts owned by @s (0 macros)
scoreboard players operation #pid prd.ironman.state = @s prd.ironman.pid
execute as @e[type=minecraft:item_display,tag=prd.ironman.part] if score @s prd.ironman.p_owner = #pid prd.ironman.state run kill @s
