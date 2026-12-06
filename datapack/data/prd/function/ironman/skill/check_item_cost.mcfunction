scoreboard players set #need prd.ironman.state 1
execute if data storage prd:ironman ctx.skill.cost.item_count store result score #need prd.ironman.state run data get storage prd:ironman ctx.skill.cost.item_count
$execute store result score #have prd.ironman.state run clear @s $(item_id) 0
execute if score #have prd.ironman.state >= #need prd.ironman.state run return 1
return 0
