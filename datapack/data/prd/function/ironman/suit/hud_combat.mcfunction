# Event-cached combat skill name (0 player-NBT reads per tick)
data remove storage prd:ironman ctx.active_skill
execute store result storage prd:ironman ctx.pid int 1 run scoreboard players get @s prd.ironman.pid
function prd:ironman/suit/hud_load_skill with storage prd:ironman ctx
execute if data storage prd:ironman ctx.active_skill run data modify storage prd:ironman ctx.hud append value {text:"  [COMBAT: ",color:"red",bold:true,extra:[{text:"",color:"gold",bold:false},{text:"]",color:"red",bold:true}]}
execute if data storage prd:ironman ctx.active_skill run data modify storage prd:ironman ctx.hud[-1].extra[0].text set from storage prd:ironman ctx.active_skill
execute unless data storage prd:ironman ctx.active_skill run data modify storage prd:ironman ctx.hud append value {text:"  [COMBAT]",color:"red",bold:true}
data remove storage prd:ironman ctx.active_skill
data remove storage prd:ironman ctx.pid
