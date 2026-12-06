$execute unless data block ~ ~ ~ Items[{Slot:$(slot)b}].id run return 0
# Block nested suit cores and container/bundle items (prevents recursive NBT bloat & container duplication)
$execute if data block ~ ~ ~ Items[{Slot:$(slot)b}].components."minecraft:custom_data".prd_ironman run return 0
$execute if data block ~ ~ ~ Items[{Slot:$(slot)b}].components."minecraft:container" run return 0
$execute if data block ~ ~ ~ Items[{Slot:$(slot)b}].components."minecraft:bundle_contents" run return 0

# Conserve any previously installed armor piece by returning it safely to the player
data remove storage prd:ironman ctx.item
$execute if data storage prd:ironman ctx.st_core.armor.$(piece).item.id run data modify storage prd:ironman ctx.item set from storage prd:ironman ctx.st_core.armor.$(piece).item
execute if data storage prd:ironman ctx.item.id as @e[tag=prd.ironman.this,limit=1] at @s run function prd:ironman/suit/drop_item

# Copy new armor item into core (stripping Slot byte, normalizing count to 1)
$data modify storage prd:ironman ctx.st_core.armor.$(piece).item set from block ~ ~ ~ Items[{Slot:$(slot)b}]
$data remove storage prd:ironman ctx.st_core.armor.$(piece).item.Slot
$data modify storage prd:ironman ctx.st_core.armor.$(piece).item.count set value 1
$execute unless data storage prd:ironman ctx.st_core.armor.$(piece).nano_cost run data modify storage prd:ironman ctx.st_core.armor.$(piece).nano_cost set value 200

# Count-safe consumption from barrel slot (entity-less & 0 block-NBT ops)
$item modify block ~ ~ ~ container.$(slot) prd:ironman/dec_1

scoreboard players add #installed prd.ironman.state 1
