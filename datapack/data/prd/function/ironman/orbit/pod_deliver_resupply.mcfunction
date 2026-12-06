# Deliver orbital resupply to suit-wearing owner (ammo=max, +50% energy, +50% nano, heat=0)
execute as @e[tag=prd.ironman.wearing] if score @s prd.ironman.pid = #pid prd.ironman.state run function prd:ironman/orbit/pod_deliver_resupply_apply
