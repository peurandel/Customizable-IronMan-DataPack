# Zero-macro Actionbar HUD using scoreboard values directly
# Build segments in storage prd:ironman ctx.hud and render via single title command
data modify storage prd:ironman ctx.hud set value [{text:"E:",color:"green"},{score:{name:"@s",objective:"prd.ironman.energy"},color:"green"},{text:"/",color:"dark_green"},{score:{name:"@s",objective:"prd.ironman.max_energy"},color:"dark_green"}]

data modify storage prd:ironman ctx.hud append value {text:"  H:",color:"gold"}
data modify storage prd:ironman ctx.hud append value {score:{name:"@s",objective:"prd.ironman.heat"},color:"gold"}
execute if score @s prd.ironman.overheated matches 1 run data modify storage prd:ironman ctx.hud append value {text:" [OVERHEAT]",color:"red",bold:true}

execute if score @s prd.ironman.uses_nano matches 1 run data modify storage prd:ironman ctx.hud append value {text:"  N:",color:"aqua"}
execute if score @s prd.ironman.uses_nano matches 1 run data modify storage prd:ironman ctx.hud append value {score:{name:"@s",objective:"prd.ironman.nano"},color:"aqua"}

execute if score @s prd.ironman.max_ammo matches 1.. run data modify storage prd:ironman ctx.hud append value {text:"  A:",color:"yellow"}
execute if score @s prd.ironman.max_ammo matches 1.. run data modify storage prd:ironman ctx.hud append value {score:{name:"@s",objective:"prd.ironman.ammo"},color:"yellow"}

execute if score @s prd.ironman.combat matches 1 run data modify storage prd:ironman ctx.hud append value {text:"  [COMBAT]",color:"red",bold:true}
execute if score @s prd.ironman.cd matches 1.. run data modify storage prd:ironman ctx.hud append value {text:"  CD:",color:"gray"}
execute if score @s prd.ironman.cd matches 1.. run data modify storage prd:ironman ctx.hud append value {score:{name:"@s",objective:"prd.ironman.cd"},color:"white"}

title @s actionbar {storage:"prd:ironman",nbt:"ctx.hud",interpret:true}
data remove storage prd:ironman ctx.hud
