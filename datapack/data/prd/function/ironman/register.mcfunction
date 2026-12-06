data modify storage prd:ironman meta set value {version:"2.0.0-dev",mc:"26.3"}
data modify storage prd:ironman registry.modes set value {direct_chest:0,armory_gantry:1,armor_stand_dock:2,remote_parts_summon:3,nano_deploy:4}
data modify storage prd:ironman registry.behaviors set value {raycast_beam:"prd:ironman/behavior/raycast_beam",homing_missile:"prd:ironman/behavior/homing_missile",aoe_blast:"prd:ironman/behavior/aoe_blast"}
scoreboard players set #core_registered prd.ironman.state 1
