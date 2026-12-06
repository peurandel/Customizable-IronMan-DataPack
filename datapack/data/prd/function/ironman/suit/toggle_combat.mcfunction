execute unless entity @s[tag=prd.ironman.wearing] run tellraw @s {text:"[IronMan] Equip a suit first.",color:"gray"}
execute unless entity @s[tag=prd.ironman.wearing] run return 0
execute if score @s prd.ironman.combat matches 1 run return run function prd:ironman/suit/combat_off
function prd:ironman/suit/combat_on
