$data remove storage prd:ironman players.'$(pid)'.saved_offhand
$execute if data storage prd:ironman ctx.saved_offhand.id run data modify storage prd:ironman players.'$(pid)'.saved_offhand set from storage prd:ironman ctx.saved_offhand
$data remove storage prd:ironman players.'$(pid)'.active_skill
$execute if data storage prd:ironman players.'$(pid)'.core.slots[0][0].name run data modify storage prd:ironman players.'$(pid)'.active_skill set from storage prd:ironman players.'$(pid)'.core.slots[0][0].name
