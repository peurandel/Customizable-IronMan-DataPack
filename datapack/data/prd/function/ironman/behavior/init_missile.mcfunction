# Initialize newly summoned homing missile marker (0 unbounded @e scans)
rotate @s ~ ~
tag @s add prd.ironman.proj
tag @s add prd.ironman.proj.missile
scoreboard players operation @s prd.ironman.p_owner = #m_owner prd.ironman.state
scoreboard players operation @s prd.ironman.p_dmg = #m_dmg prd.ironman.state
scoreboard players operation @s prd.ironman.p_rad = #m_rad prd.ironman.state
scoreboard players operation @s prd.ironman.p_spd = #m_spd prd.ironman.state
scoreboard players operation @s prd.ironman.p_home = #m_home prd.ironman.state
scoreboard players operation @s prd.ironman.p_life = #m_life prd.ironman.state
