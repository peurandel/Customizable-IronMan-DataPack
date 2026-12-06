# Event-only macro (runs only when a nano armor piece actually deploys)
scoreboard players set #cost prd.ironman.state 100
$execute if data storage prd:ironman players.'$(pid)'.core.armor.$(piece).nano_cost store result score #cost prd.ironman.state run data get storage prd:ironman players.'$(pid)'.core.armor.$(piece).nano_cost
execute if score #cost prd.ironman.state matches ..0 run scoreboard players set #cost prd.ironman.state 100

execute if score @s prd.ironman.nano < #cost prd.ironman.state run return 0
# Skip if player manually placed a non-suit piece into the slot (never overwrite player armor)
$execute if items entity @s armor.$(slot) * run return 0

scoreboard players operation @s prd.ironman.nano -= #cost prd.ironman.state
$data modify storage prd:ironman ctx.item set from storage prd:ironman players.'$(pid)'.core.armor.$(piece).item
execute store result storage prd:ironman ctx.nano_cost int 1 run scoreboard players get #cost prd.ironman.state
function prd:ironman/suit/wear_piece
playsound minecraft:item.armor.equip_netherite player @s ~ ~ ~ 0.6 1.5
