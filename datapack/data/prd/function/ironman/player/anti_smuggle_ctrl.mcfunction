# Event-driven anti-smuggling sweep for combat controller items outside combat mode
advancement revoke @s only prd:ironman/anti_smuggle_ctrl
execute unless score @s prd.ironman.combat matches 1 run clear @s *[minecraft:custom_data~{prd_ironman_ctrl:1b}]
