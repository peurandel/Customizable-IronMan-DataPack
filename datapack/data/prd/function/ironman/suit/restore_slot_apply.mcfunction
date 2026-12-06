$item replace entity @s armor.$(slot) with $(id) 1
$item modify entity @s armor.$(slot) {type:"minecraft:set_components",components:$(components)}
$item modify entity @s armor.$(slot) {type:"minecraft:set_count",count:$(count)}
