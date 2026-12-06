data modify entity @s item set from storage prd:ironman ctx.item
$item replace entity @e[tag=prd.ironman.this,limit=1] armor.$(slot) from entity @s container.0
kill @s
