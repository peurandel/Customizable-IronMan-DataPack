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

execute if score @s prd.ironman.deploy_mode matches 3 if score @s prd.ironman.parts_timer matches 1.. run data modify storage prd:ironman ctx.hud append value {text:"  [ASSEMBLING]",color:"aqua",bold:true}
execute if score @s prd.ironman.combat matches 1 run data modify storage prd:ironman ctx.hud append value {text:"  [COMBAT]",color:"red",bold:true}
execute if score @s prd.ironman.cd matches 1.. run data modify storage prd:ironman ctx.hud append value {text:"  CD:",color:"gray"}
execute if score @s prd.ironman.cd matches 1.. run data modify storage prd:ironman ctx.hud append value {score:{name:"@s",objective:"prd.ironman.cd"},color:"white"}

execute if entity @s[tag=prd.ironman.flying] run scoreboard players operation #fly_kmh prd.ironman.state = @s prd.ironman.fly_speed
execute if entity @s[tag=prd.ironman.flying] run scoreboard players operation #fly_kmh prd.ironman.state *= #72 prd.ironman.state
execute if entity @s[tag=prd.ironman.flying] run scoreboard players operation #fly_kmh prd.ironman.state /= #100 prd.ironman.state
execute if entity @s[tag=prd.ironman.flying] run data modify storage prd:ironman ctx.hud append value {text:"  ",color:"white"}
execute if entity @s[tag=prd.ironman.flying] run data modify storage prd:ironman ctx.hud append value {score:{name:"#fly_kmh",objective:"prd.ironman.state"},color:"white"}
execute if entity @s[tag=prd.ironman.flying] run data modify storage prd:ironman ctx.hud append value {text:"km/h",color:"gray"}

title @s actionbar {storage:"prd:ironman",nbt:"ctx.hud",interpret:true}
data remove storage prd:ironman ctx.hud
