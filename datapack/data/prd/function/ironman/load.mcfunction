scoreboard objectives add prd.ironman.state dummy

data modify storage prd:ironman registry set value {skills:{},techs:{}}
scoreboard players set #loaded prd.ironman.state 1

# Extensibility hook: built-in pack and external addons register skills/techs here
function #prd:ironman/register
