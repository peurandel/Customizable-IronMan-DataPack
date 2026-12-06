$execute as @e[type=!#prd:ironman/non_targetable,tag=!prd.ironman.spectator,tag=!prd.ironman.caster,distance=..$(rad)] run damage @s $(dmg) prd:energy by @e[tag=prd.ironman.caster,limit=1]
