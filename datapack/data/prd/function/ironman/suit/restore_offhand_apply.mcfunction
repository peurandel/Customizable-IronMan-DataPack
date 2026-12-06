$item replace entity @s weapon.offhand with $(id) 1
$item modify entity @s weapon.offhand {type:"minecraft:set_components",components:$(components)}
$item modify entity @s weapon.offhand {type:"minecraft:set_count",count:$(count)}
