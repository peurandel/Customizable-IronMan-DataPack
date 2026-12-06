# Re-arm nano armor formation check after any inventory/equipment change
advancement revoke @s only prd:ironman/nano_rearm
execute if entity @s[tag=prd.ironman.wearing] if score @s prd.ironman.deploy_mode matches 4 run tag @s add prd.ironman.nano_deploying
