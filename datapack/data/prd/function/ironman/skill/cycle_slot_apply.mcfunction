$execute unless data storage prd:ironman players.'$(pid)'.core.slots[$(slot)][1] run return 0
$data modify storage prd:ironman players.'$(pid)'.core.slots[$(slot)] append from storage prd:ironman players.'$(pid)'.core.slots[$(slot)][0]
$data remove storage prd:ironman players.'$(pid)'.core.slots[$(slot)][0]
$execute if data storage prd:ironman players.'$(pid)'.core.slots[$(slot)][0].name run data modify storage prd:ironman players.'$(pid)'.active_skill set from storage prd:ironman players.'$(pid)'.core.slots[$(slot)][0].name
$data modify storage prd:ironman players.'$(pid)'.core_item.components."minecraft:custom_data".prd_ironman.slots set from storage prd:ironman players.'$(pid)'.core.slots
$tellraw @s [{text:"[IronMan] Active Skill: ",color:"aqua"},{storage:"prd:ironman",nbt:"players.'$(pid)'.core.slots[$(slot)][0].name",color:"gold"}]
playsound minecraft:ui.button.click player @s ~ ~ ~ 0.5 1.8
