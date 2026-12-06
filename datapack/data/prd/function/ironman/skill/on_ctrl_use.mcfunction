advancement revoke @s only prd:ironman/ctrl_use
execute unless entity @s[tag=prd.ironman.wearing] run return 0
execute unless score @s prd.ironman.combat matches 1 run return 0
execute if score @s prd.ironman.ctrl_cd matches 1.. run return 0
scoreboard players set @s prd.ironman.ctrl_cd 4

execute store result score @s prd.ironman.slot run data get entity @s SelectedItemSlot

# Sneak + Right-Click: offslot -> unequip suit; other slot -> cycle skills in slot
execute if predicate prd:ironman/sneaking if score @s prd.ironman.slot = @s prd.ironman.offslot run return run function prd:ironman/suit/unequip
execute if predicate prd:ironman/sneaking run return run function prd:ironman/skill/cycle_slot

# Normal Right-Click: ignore offslot (prevents accidental unequip), otherwise cast active skill
execute if score @s prd.ironman.slot = @s prd.ironman.offslot run return 0
function prd:ironman/skill/trigger_slot
