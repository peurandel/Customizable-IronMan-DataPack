scoreboard players set #dispatch_ok prd.ironman.state 0
data modify storage prd:ironman _test set value {handler:"prd:ironman/_test/ping"}
function prd:ironman/dispatch_skill with storage prd:ironman _test
data remove storage prd:ironman _test

execute if score #loaded prd.ironman.state matches 1 if score #core_registered prd.ironman.state matches 1 if score #dispatch_ok prd.ironman.state matches 1 run say [PRD_SMOKE_PASS]
