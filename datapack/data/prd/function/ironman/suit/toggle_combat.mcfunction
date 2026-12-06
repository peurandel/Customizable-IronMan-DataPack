# Milestone 2 toggle flag; Milestone 3 wires offhand backup/restore + hotbar skill wheel
execute unless entity @s[tag=prd.ironman.wearing] run return run tellraw @s {text:"[IronMan] Equip a suit first.",color:"gray"}
execute if score @s prd.ironman.combat matches 1 run return run function prd:ironman/suit/combat_off
scoreboard players set @s prd.ironman.combat 1
tellraw @s {text:"[IronMan] Combat Mode: ON",color:"red"}
