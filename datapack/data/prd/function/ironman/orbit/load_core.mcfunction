$data modify storage prd:ironman ctx.core_item set from storage prd:ironman orbit.'$(pid)'
$execute if data storage prd:ironman orbit_seq.'$(pid)' run data modify storage prd:ironman ctx.seq set from storage prd:ironman orbit_seq.'$(pid)'
