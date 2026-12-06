# 0-macro lifecycle guard: if barrel is broken, clean up marker (vanilla barrel drops real items cleanly)
execute unless block ~ ~ ~ minecraft:barrel run return run kill @s
