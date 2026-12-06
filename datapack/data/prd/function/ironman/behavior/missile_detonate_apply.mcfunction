$execute as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.m_owner_ent,distance=..$(rad)] if entity @e[tag=prd.ironman.m_owner_ent] run damage @s $(dmg) prd:energy by @e[tag=prd.ironman.m_owner_ent,limit=1]
$execute as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.m_owner_ent,distance=..$(rad)] unless entity @e[tag=prd.ironman.m_owner_ent] run damage @s $(dmg) prd:energy
