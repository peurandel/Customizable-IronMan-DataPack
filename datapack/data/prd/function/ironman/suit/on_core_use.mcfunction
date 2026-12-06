advancement revoke @s only prd:ironman/core_use
execute if score @s prd.ironman.use_cd matches 1.. run return 0
scoreboard players set @s prd.ironman.use_cd 10
function prd:ironman/suit/equip_from_hand
