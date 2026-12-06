# Compact adaptive Actionbar HUD (0 macros outside combat, 0 player-NBT reads)
# Build segments in storage prd:ironman ctx.hud and render via single title command
data modify storage prd:ironman ctx.hud set value [{text:"E:",color:"green"},{score:{name:"@s",objective:"prd.ironman.energy"},color:"green"},{text:"/",color:"dark_green"},{score:{name:"@s",objective:"prd.ironman.max_energy"},color:"dark_green"},{text:"  H:",color:"gold"},{score:{name:"@s",objective:"prd.ironman.heat"},color:"gold"}]

execute if score @s prd.ironman.overheated matches 1 run data modify storage prd:ironman ctx.hud append value {text:" [OVERHEAT]",color:"red",bold:true}
execute if score @s prd.ironman.uses_nano matches 1 run data modify storage prd:ironman ctx.hud append value {text:"  N:",color:"aqua",extra:[{score:{name:"@s",objective:"prd.ironman.nano"}}]}
execute if score @s prd.ironman.max_ammo matches 1.. run data modify storage prd:ironman ctx.hud append value {text:"  A:",color:"yellow",extra:[{score:{name:"@s",objective:"prd.ironman.ammo"}}]}
execute if score @s prd.ironman.parts_timer matches 1.. run data modify storage prd:ironman ctx.hud append value {text:"  [ASSEMBLING]",color:"aqua",bold:true}
execute if score @s prd.ironman.combat matches 1 run function prd:ironman/suit/hud_combat
execute if score @s prd.ironman.cd matches 1.. run data modify storage prd:ironman ctx.hud append value {text:"  CD:",color:"gray",extra:[{score:{name:"@s",objective:"prd.ironman.cd"},color:"white"}]}
execute if entity @s[tag=prd.ironman.flying] run function prd:ironman/suit/hud_fly

title @s actionbar {storage:"prd:ironman",nbt:"ctx.hud",interpret:true}
data remove storage prd:ironman ctx.hud
