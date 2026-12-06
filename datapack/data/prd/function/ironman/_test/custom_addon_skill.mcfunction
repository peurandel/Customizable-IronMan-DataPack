# Simulates an external addon custom skill handler invoked via evaluate_and_cast -> dispatch_skill
scoreboard players set #addon_ran prd.ironman.state 0
execute store result score #addon_ran prd.ironman.state run data get storage prd:ironman ctx.skill.stats.custom_power
