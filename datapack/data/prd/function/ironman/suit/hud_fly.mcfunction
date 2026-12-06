scoreboard players operation #fly_kmh prd.ironman.state = @s prd.ironman.fly_speed
scoreboard players operation #fly_kmh prd.ironman.state *= #72 prd.ironman.state
scoreboard players operation #fly_kmh prd.ironman.state /= #100 prd.ironman.state
data modify storage prd:ironman ctx.hud append value {text:"  ",color:"white",extra:[{score:{name:"#fly_kmh",objective:"prd.ironman.state"}},{text:"km/h",color:"gray"}]}
