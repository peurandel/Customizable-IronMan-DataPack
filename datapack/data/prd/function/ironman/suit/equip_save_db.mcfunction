$data modify storage prd:ironman players.'$(pid)' set value {}
$data modify storage prd:ironman players.'$(pid)'.core_item set from storage prd:ironman ctx.core_item
$data modify storage prd:ironman players.'$(pid)'.core set from storage prd:ironman ctx.core
$data modify storage prd:ironman players.'$(pid)'.saved_armor set from storage prd:ironman ctx.saved_armor
