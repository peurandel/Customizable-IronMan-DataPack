# Event-driven anti-smuggling sweep for suit armor items while not wearing a suit
advancement revoke @s only prd:ironman/anti_smuggle_armor
execute unless entity @s[tag=prd.ironman.wearing] run clear @s *[minecraft:custom_data~{prd_ironman_armor:1b}]
