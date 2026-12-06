tag @s remove prd.ironman.new_item
data modify entity @s Item set from storage prd:ironman ctx.item
execute unless data storage prd:ironman ctx.death_drop run data modify entity @s Owner set from entity @e[tag=prd.ironman.this,limit=1] UUID
