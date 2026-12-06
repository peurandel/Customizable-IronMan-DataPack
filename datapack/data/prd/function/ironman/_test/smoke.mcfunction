# Automated Milestone 2 + Milestone 3 Headless Server Test Suite (excluded from release zip)
scoreboard players set #pass prd.ironman.state 0

# === Test 1: load, #prd:ironman/register hook, dynamic skill dispatch ===
scoreboard players set #dispatch_ok prd.ironman.state 0
data modify storage prd:ironman _test set value {handler:"prd:ironman/_test/ping"}
function prd:ironman/dispatch_skill with storage prd:ironman _test
data remove storage prd:ironman _test
execute if score #loaded prd.ironman.state matches 1 if score #core_registered prd.ironman.state matches 1 if score #dispatch_ok prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #pass prd.ironman.state matches 1 run say [TEST_1_PASS]
execute unless score #pass prd.ironman.state matches 1 run say [TEST_1_FAIL]

# Prepare isolated test dummy wearing original diamond chestplate
kill @e[tag=prd.ironman._test_dummy]
kill @e[tag=prd.ironman._test_target]
kill @e[tag=prd.ironman.gantry]
kill @e[tag=prd.ironman.proj]
kill @e[type=minecraft:item]
summon minecraft:armor_stand 0 10 0 {NoGravity:1b,Rotation:[0.0f,0.0f],Tags:["prd.ironman._test_dummy"]}
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.chest with minecraft:diamond_chestplate 1

# === Test 2: direct_chest equip, armor backup, vanishing_curse, 4-axis hydration ===
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:heart_of_the_sea",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_direct",name:"TEST-DIRECT",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:1000,regen:3},heat:{current:102,max:100,cooling:2},nano:{current:0,max:0,regen:0},ammo:{current:10,max:10}},techs:[{id:"prd:ironman/tech/flight"}],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":11546150}}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #res prd.ironman.state run function prd:ironman/suit/equip_core
scoreboard players set #t2 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #res prd.ironman.state matches 1 if entity @s[tag=prd.ironman.wearing] if score @s prd.ironman.pid matches 1.. if score @s prd.ironman.energy matches 500 if items entity @s armor.chest minecraft:leather_chestplate[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #t2 prd.ironman.state 1
execute if score #t2 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t2 prd.ironman.state matches 1 run say [TEST_2_PASS]
execute unless score #t2 prd.ironman.state matches 1 run say [TEST_2_FAIL]

# === Test 3: 0-macro hot-path tick (energy regen + heat cooling + overheat latch/clear) ===
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
scoreboard players set #t3_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score @s prd.ironman.energy matches 503 if score @s prd.ironman.heat matches 100 if score @s prd.ironman.overheated matches 1 run scoreboard players set #t3_mid prd.ironman.state 1
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.heat 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
scoreboard players set #t3 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t3_mid prd.ironman.state matches 1 if score @s prd.ironman.energy matches 506 if score @s prd.ironman.heat matches 0 if score @s prd.ironman.overheated matches 0 run scoreboard players set #t3 prd.ironman.state 1
execute if score #t3 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t3 prd.ironman.state matches 1 run say [TEST_3_PASS]
execute unless score #t3 prd.ironman.state matches 1 run say [TEST_3_FAIL]

# === Test 4: direct_chest unequip, saved diamond_chestplate restored, updated core synced ===
data remove storage prd:ironman ctx
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #res prd.ironman.state run function prd:ironman/suit/unequip
scoreboard players set #t4 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #res prd.ironman.state matches 1 if entity @s[tag=!prd.ironman.wearing] if items entity @s armor.chest minecraft:diamond_chestplate if entity @e[type=minecraft:item,nbt={Item:{id:"minecraft:heart_of_the_sea",components:{"minecraft:custom_data":{prd_ironman:{resources:{energy:{current:506}}}}}}}] run scoreboard players set #t4 prd.ironman.state 1
execute if score #t4 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t4 prd.ironman.state matches 1 run say [TEST_4_PASS]
execute unless score #t4 prd.ironman.state matches 1 run say [TEST_4_FAIL]
kill @e[type=minecraft:item]

# === Test 5: armory_gantry proximity gate (reject outside, allow inside) ===
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:iron_ingot",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_gantry",name:"TEST-GANTRY",deployment_mode:"armory_gantry",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:800,max:800,regen:1},heat:{current:0,max:100,cooling:1},nano:{current:0,max:0,regen:0},ammo:{current:4,max:4}},techs:[],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #r1 prd.ironman.state run function prd:ironman/suit/equip_core
summon minecraft:marker 0 10 0 {Tags:["prd.ironman.gantry"]}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #r2 prd.ironman.state run function prd:ironman/suit/equip_core
kill @e[tag=prd.ironman.gantry]
data remove storage prd:ironman ctx
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #r3 prd.ironman.state run function prd:ironman/suit/unequip
summon minecraft:marker 0 10 0 {Tags:["prd.ironman.gantry"]}
data remove storage prd:ironman ctx
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #r4 prd.ironman.state run function prd:ironman/suit/unequip
kill @e[tag=prd.ironman.gantry]
kill @e[type=minecraft:item]
scoreboard players set #t5 prd.ironman.state 0
execute if score #r1 prd.ironman.state matches 0 if score #r2 prd.ironman.state matches 1 if score #r3 prd.ironman.state matches 0 if score #r4 prd.ironman.state matches 1 run scoreboard players set #t5 prd.ironman.state 1
execute if score #t5 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t5 prd.ironman.state matches 1 run say [TEST_5_PASS]
execute unless score #t5 prd.ironman.state matches 1 run say [TEST_5_FAIL]

# === Test 6: nano_deploy sequential formation + anti-exploit nano refund clamping ===
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:beacon",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_nano",name:"TEST-NANO",deployment_mode:"nano_deploy",uses_nanoparticles:1b,offslot:8,resources:{energy:{current:1000,max:1000,regen:0},heat:{current:0,max:100,cooling:1},nano:{current:1000,max:1000,regen:0},ammo:{current:0,max:0}},techs:[],armor:{chestplate:{nano_cost:300,item:{id:"minecraft:leather_chestplate",count:1}},helmet:{nano_cost:200,item:{id:"minecraft:leather_helmet",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #res prd.ironman.state run function prd:ironman/suit/equip_core
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
scoreboard players set #t6_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #res prd.ironman.state matches 1 if score @s prd.ironman.nano matches 700 if items entity @s armor.chest minecraft:leather_chestplate[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #t6_mid prd.ironman.state 1
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.head with minecraft:diamond_helmet[minecraft:max_damage=999] 1
data remove storage prd:ironman ctx
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
scoreboard players set #t6 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t6_mid prd.ironman.state matches 1 if items entity @s armor.head minecraft:diamond_helmet if score @s prd.ironman.nano matches 1000 run scoreboard players set #t6 prd.ironman.state 1
execute if score #t6 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t6 prd.ironman.state matches 1 run say [TEST_6_PASS]
execute unless score #t6 prd.ironman.state matches 1 run say [TEST_6_FAIL]
kill @e[type=minecraft:item]

# === Test 7: death recovery with keep_inventory=false bypasses gantry and drops core + saved armor ===
gamerule keep_inventory false
summon minecraft:marker 0 10 0 {Tags:["prd.ironman.gantry"]}
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:iron_ingot",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_death",name:"TEST-DEATH",deployment_mode:"armory_gantry",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:400,max:800,regen:0},heat:{current:0,max:100,cooling:1},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
kill @e[tag=prd.ironman.gantry]
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.deaths 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/player/on_death
scoreboard players set #t7 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=!prd.ironman.wearing] if score @s prd.ironman.deaths matches 0 unless items entity @s armor.chest * if entity @e[type=minecraft:item,nbt={Item:{id:"minecraft:iron_ingot"}}] if entity @e[type=minecraft:item,nbt={Item:{id:"minecraft:diamond_chestplate"}}] run scoreboard players set #t7 prd.ironman.state 1
execute if score #t7 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t7 prd.ironman.state matches 1 run say [TEST_7_PASS]
execute unless score #t7 prd.ironman.state matches 1 run say [TEST_7_FAIL]
kill @e[type=minecraft:item]

# === Test 8: Combat mode toggle backs up & restores offhand totem safely ===
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:totem_of_undying 1
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:heart_of_the_sea",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_combat",name:"TEST-COMBAT",deployment_mode:"direct_chest",uses_nanoparticles:1b,offslot:8,resources:{energy:{current:200,max:1000,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:100,max:100,regen:0},ammo:{current:3,max:10}},techs:[],slots:[[{id:"prd:light",name:"Light",behavior:"prd:ironman/behavior/raycast_beam",cooldown:5,cost:{energy:15,heat:10,nano:0,ammo:0},stats:{damage:6,range:20,pierce:0,style:0}},{id:"prd:heavy",name:"Heavy",behavior:"prd:ironman/behavior/raycast_beam",cooldown:20,cost:{energy:120,heat:95,nano:20,ammo:0},stats:{damage:20,range:30,pierce:1,style:1}}],[{id:"prd:missile",name:"Missile",behavior:"prd:ironman/behavior/homing_missile",cooldown:5,cost:{energy:10,heat:5,nano:0,ammo:1},stats:{damage:10,radius:3,speed:5,homing_range:12,life:20}}],[{id:"prd:addon_skill",name:"Addon",behavior:"prd:ironman/_test/custom_addon_skill",cooldown:0,cost:{energy:5,heat:0,nano:0,ammo:0},stats:{custom_power:77}}]],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/toggle_combat
scoreboard players set #t8_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score @s prd.ironman.combat matches 1 if items entity @s weapon.offhand minecraft:stick[minecraft:custom_data~{prd_ironman_ctrl:1b}] run scoreboard players set #t8_mid prd.ironman.state 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/toggle_combat
scoreboard players set #t8 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t8_mid prd.ironman.state matches 1 if score @s prd.ironman.combat matches 0 if items entity @s weapon.offhand minecraft:totem_of_undying run scoreboard players set #t8 prd.ironman.state 1
execute if score #t8 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t8 prd.ironman.state matches 1 run say [TEST_8_PASS]
execute unless score #t8 prd.ironman.state matches 1 run say [TEST_8_FAIL]

# === Test 9: Parameterized 4-axis skill evaluation (Light vs Heavy same behavior, cooldown & overheat rejection) ===
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.slot 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #c1 prd.ironman.state run function prd:ironman/skill/trigger_slot
# Immediately retry while cd=5 -> must reject (0) with no extra drain (energy stays 185, heat 10)
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #c2 prd.ironman.state run function prd:ironman/skill/trigger_slot
# Cycle slot 0 from Light -> Heavy, reset cd, cast Heavy (energy 185-120=65, nano 100-20=80, heat 10+95 -> 100 & overheated=1)
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/skill/cycle_slot
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #c3 prd.ironman.state run function prd:ironman/skill/trigger_slot
# Retry while overheated=1 (even with cd=0) -> must reject (0) with energy still 65
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #c4 prd.ironman.state run function prd:ironman/skill/trigger_slot
scoreboard players set #t9 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #c1 prd.ironman.state matches 1 if score #c2 prd.ironman.state matches 0 if score #c3 prd.ironman.state matches 1 if score #c4 prd.ironman.state matches 0 if score @s prd.ironman.energy matches 65 if score @s prd.ironman.nano matches 80 if score @s prd.ironman.overheated matches 1 run scoreboard players set #t9 prd.ironman.state 1
execute if score #t9 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t9 prd.ironman.state matches 1 run say [TEST_9_PASS]
execute unless score #t9 prd.ironman.state matches 1 run say [TEST_9_FAIL]

# === Test 10: Live raycast_beam hits real mob 6 blocks ahead and deals parameterized prd:energy damage ===
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.heat 0
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.overheated 0
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.cd 0
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.energy 500
# Cycle slot 0 back to Light (damage 6)
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/skill/cycle_slot
summon minecraft:husk 0 10 6 {NoAI:1b,NoGravity:1b,Tags:["prd.ironman._test_target"]}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/skill/trigger_slot
scoreboard players set #hp prd.ironman.state 20
execute store result score #hp prd.ironman.state run data get entity @e[tag=prd.ironman._test_target,limit=1] Health
scoreboard players set #t10 prd.ironman.state 0
execute if entity @e[tag=prd.ironman._test_target] if score #hp prd.ironman.state matches 1..15 run scoreboard players set #t10 prd.ironman.state 1
execute if score #t10 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t10 prd.ironman.state matches 1 run say [TEST_10_PASS]
execute unless score #t10 prd.ironman.state matches 1 run say [TEST_10_FAIL]
kill @e[tag=prd.ironman._test_target]

# === Test 11: Live homing_missile deducts ammo, flies, detonates on target, and cleans itself up ===
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.cd 0
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.slot 1
summon minecraft:husk 0 10 5 {NoAI:1b,NoGravity:1b,Tags:["prd.ironman._test_target"]}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/skill/trigger_slot
# Tick missile 4 times (4 * 2.0 blocks = 8 blocks >= 5 blocks)
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
scoreboard players set #hp prd.ironman.state 20
execute store result score #hp prd.ironman.state run data get entity @e[tag=prd.ironman._test_target,limit=1] Health
scoreboard players set #t11 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @e[tag=prd.ironman._test_target] if score @s prd.ironman.ammo matches 2 if score #hp prd.ironman.state matches 1..12 unless entity @e[type=minecraft:marker,tag=prd.ironman.proj.missile] run scoreboard players set #t11 prd.ironman.state 1
execute if score #t11 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t11 prd.ironman.state matches 1 run say [TEST_11_PASS]
execute unless score #t11 prd.ironman.state matches 1 run say [TEST_11_FAIL]
kill @e[tag=prd.ironman._test_target]

# === Test 12: External addon custom behavior via dynamic dispatch ===
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.cd 0
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.slot 2
scoreboard players set #addon_ran prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/skill/trigger_slot
scoreboard players set #t12 prd.ironman.state 0
execute if score #addon_ran prd.ironman.state matches 77 run scoreboard players set #t12 prd.ironman.state 1
execute if score #t12 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t12 prd.ironman.state matches 1 run say [TEST_12_PASS]
execute unless score #t12 prd.ironman.state matches 1 run say [TEST_12_FAIL]

# === Test 13: Flight start + boots vs no-boots speed cap + forward movement + energy drain ===
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:heart_of_the_sea",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_fly",name:"TEST-FLY",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[{id:"prd:ironman/tech/flight",max_speed:200}],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}},boots:{nano_cost:0,item:{id:"minecraft:iron_boots",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/start
# Accelerate 7 times with boots -> fly_speed = 28 (>20), move_tick advances +Z (0.2 blocks)
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/accelerate
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/accelerate
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/accelerate
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/accelerate
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/accelerate
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/accelerate
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/accelerate
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/move_tick
scoreboard players set #t13_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=prd.ironman.flying] if entity @e[type=minecraft:marker,tag=prd.ironman.flycore] if score @s prd.ironman.fly_speed matches 28 if score @s prd.ironman.energy matches 493 run scoreboard players set #t13_mid prd.ironman.state 1
# Remove boots -> accelerate must clamp fly_speed to 20
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.feet with minecraft:air
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/accelerate
scoreboard players set #t13 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t13_mid prd.ironman.state matches 1 if score @s prd.ironman.fly_speed matches 20 run scoreboard players set #t13 prd.ironman.state 1
execute if score #t13 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t13 prd.ironman.state matches 1 run say [TEST_13_PASS]
execute unless score #t13 prd.ironman.state matches 1 run say [TEST_13_FAIL]

# === Test 14: High-speed wall collision cleanly disengages flight and kills flycore ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
tp @e[type=minecraft:marker,tag=prd.ironman.flycore,limit=1] 0 10 0 0 0
setblock 0 10 2 minecraft:stone
setblock 0 11 2 minecraft:stone
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.fly_speed 200
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/move_tick
setblock 0 10 2 minecraft:air
setblock 0 11 2 minecraft:air
scoreboard players set #t14 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=!prd.ironman.flying] if score @s prd.ironman.fly_speed matches 0 unless entity @e[type=minecraft:marker,tag=prd.ironman.flycore] run scoreboard players set #t14 prd.ironman.state 1
execute if score #t14 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t14 prd.ironman.state matches 1 run say [TEST_14_PASS]
execute unless score #t14 prd.ironman.state matches 1 run say [TEST_14_FAIL]

# === Test 15: Overheat automatically disengages flight and cleans up flycore ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/start
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.heat 100
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.overheated 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
scoreboard players set #t15 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=!prd.ironman.flying] unless entity @e[type=minecraft:marker,tag=prd.ironman.flycore] run scoreboard players set #t15 prd.ironman.state 1
execute if score #t15 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t15 prd.ironman.state matches 1 run say [TEST_15_PASS]
execute unless score #t15 prd.ironman.state matches 1 run say [TEST_15_FAIL]

# === Test 16: Suit Station placement, armory_gantry auto-link, and broken barrel marker cleanup ===
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]
setblock 2 10 0 minecraft:air
execute positioned 2 10 0 run function prd:ironman/station/place
scoreboard players set #t16_mid prd.ironman.state 0
execute if block 2 10 0 minecraft:barrel if entity @e[type=minecraft:marker,tag=prd.ironman.station,tag=prd.ironman.gantry] run scoreboard players set #t16_mid prd.ironman.state 1
# Break barrel -> station/tick must clean up marker
setblock 2 10 0 minecraft:air
execute as @e[type=minecraft:marker,tag=prd.ironman.station] at @s run function prd:ironman/station/tick
scoreboard players set #t16 prd.ironman.state 0
execute if score #t16_mid prd.ironman.state matches 1 unless entity @e[type=minecraft:marker,tag=prd.ironman.station] run scoreboard players set #t16 prd.ironman.state 1
execute if score #t16 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t16 prd.ironman.state matches 1 run say [TEST_16_PASS]
execute unless score #t16 prd.ironman.state matches 1 run say [TEST_16_FAIL]

# === Test 17: Hybrid Suit Station physical armor install + item conservation swap ===
execute positioned 2 10 0 run function prd:ironman/station/place
data modify block 2 10 0 Items set value [{Slot:0b,id:"minecraft:iron_ingot",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:st_test",name:"ST-TEST",deployment_mode:"armory_gantry",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:100,max:800,regen:2},heat:{current:50,max:100,cooling:1},nano:{current:0,max:0,regen:0},ammo:{current:2,max:12}},techs:[{id:"prd:ironman/tech/flight",max_speed:200}],slots:[[{id:"prd:r1",name:"Repulsor",behavior:"prd:ironman/behavior/raycast_beam",cooldown:10,cost:{energy:20,heat:10,nano:0,ammo:0},stats:{damage:10,range:30,pierce:0,style:0}}],[],[],[],[],[],[],[]],armor:{helmet:{nano_cost:0,item:{id:"minecraft:leather_helmet",count:1}}}}}}},{Slot:1b,id:"minecraft:netherite_helmet",count:1}]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/apply_armor
scoreboard players set #t17 prd.ironman.state 0
execute if data block 2 10 0 Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.armor.helmet.item{id:"minecraft:netherite_helmet"} unless data block 2 10 0 Items[{Slot:1b}] if entity @e[type=minecraft:item,nbt={Item:{id:"minecraft:leather_helmet"}}] run scoreboard players set #t17 prd.ironman.state 1
execute if score #t17 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t17 prd.ironman.state matches 1 run say [TEST_17_PASS]
execute unless score #t17 prd.ironman.state matches 1 run say [TEST_17_FAIL]
kill @e[type=minecraft:item]

# === Test 18: Physical Skill/Tech module install + Dialog mode/offslot/overclock tuning ===
data modify block 2 10 0 Items append value {Slot:5b,id:"minecraft:paper",count:1,components:{"minecraft:custom_data":{prd_ironman_skill:{id:"prd:mod_blast",name:"Blast",behavior:"prd:ironman/behavior/aoe_blast",cooldown:40,cost:{energy:50,heat:30,nano:0,ammo:0},stats:{damage:16,radius:5}}}}}
data modify block 2 10 0 Items append value {Slot:6b,id:"minecraft:amethyst_shard",count:1,components:{"minecraft:custom_data":{prd_ironman_tech:{id:"prd:ironman/tech/flight",max_speed:360}}}}
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.st_skill 3
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/install_skill
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/install_tech
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.st_mode 5
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/set_mode
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.st_off 8
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/set_offslot
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_overclock
scoreboard players set #t18 prd.ironman.state 0
execute unless data block 2 10 0 Items[{Slot:5b}] unless data block 2 10 0 Items[{Slot:6b}] if data block 2 10 0 Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[2][{id:"prd:mod_blast"}] if data block 2 10 0 Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.techs[{id:"prd:ironman/tech/flight",max_speed:360}] if data block 2 10 0 Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman{deployment_mode:"nano_deploy",uses_nanoparticles:1b,offslot:7} if data block 2 10 0 Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][{stats:{damage:15},cost:{energy:30,heat:15}}] run scoreboard players set #t18 prd.ironman.state 1
execute if score #t18 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t18 prd.ironman.state matches 1 run say [TEST_18_PASS]
execute unless score #t18 prd.ironman.state matches 1 run say [TEST_18_FAIL]

# === Test 19: Suit Station recharge restores energy/nano/ammo to max and clears heat ===
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/recharge
scoreboard players set #t19 prd.ironman.state 0
execute if data block 2 10 0 Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.resources{energy:{current:800},heat:{current:0},ammo:{current:12}} run scoreboard players set #t19 prd.ironman.state 1
execute if score #t19 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t19 prd.ironman.state matches 1 run say [TEST_19_PASS]
execute unless score #t19 prd.ironman.state matches 1 run say [TEST_19_FAIL]

# === Test 20: MK42 (remote_parts_summon) 4-part autonomous launch, homing arrival, arrived_mask=15 ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.head with minecraft:air
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.chest with minecraft:diamond_chestplate 1
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.legs with minecraft:air
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.feet with minecraft:air
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:gold_ingot",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_mk42",name:"TEST-MK42",deployment_mode:"remote_parts_summon",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:1000,max:1000,regen:2},heat:{current:0,max:100,cooling:1},nano:{current:0,max:0,regen:0},ammo:{current:10,max:10}},techs:[],armor:{helmet:{nano_cost:0,item:{id:"minecraft:leather_helmet",count:1}},chestplate:{nano_cost:0,item:{id:"minecraft:leather_chestplate",count:1}},leggings:{nano_cost:0,item:{id:"minecraft:leather_leggings",count:1}},boots:{nano_cost:0,item:{id:"minecraft:leather_boots",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #res prd.ironman.state run function prd:ironman/suit/equip_core
scoreboard players set #parts_cnt prd.ironman.state 0
execute as @e[type=minecraft:item_display,tag=prd.ironman.part] run scoreboard players add #parts_cnt prd.ironman.state 1
scoreboard players set #t20_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #res prd.ironman.state matches 1 if score @s prd.ironman.deploy_mode matches 3 if score @s prd.ironman.arrived_mask matches 0 if score @s prd.ironman.parts_timer matches 160 if score #parts_cnt prd.ironman.state matches 4 run scoreboard players set #t20_mid prd.ironman.state 1
# Step 35 ticks for staggered homing parts to arrive
scoreboard players set #n prd.ironman.state 35
function prd:ironman/_test/tick_parts_n
scoreboard players set #t20 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t20_mid prd.ironman.state matches 1 if score @s prd.ironman.arrived_mask matches 15 if score @s prd.ironman.parts_timer matches 0 unless entity @e[type=minecraft:item_display,tag=prd.ironman.part] if items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] if items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] if items entity @s armor.legs *[minecraft:custom_data~{prd_ironman_armor:1b}] if items entity @s armor.feet *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #t20 prd.ironman.state 1
execute if score #t20 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t20 prd.ironman.state matches 1 run say [TEST_20_PASS]
execute unless score #t20 prd.ironman.state matches 1 run say [TEST_20_FAIL]

# === Test 21: MK42 per-part detach (helmet off without rollback timer) + single-part homing recall ===
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.part_cmd 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/parts/toggle_part
scoreboard players set #t21_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] unless items entity @s armor.head * if score @s prd.ironman.arrived_mask matches 14 if score @s prd.ironman.parts_timer matches 0 if entity @e[type=minecraft:item_display,tag=prd.ironman.part_eject] run scoreboard players set #t21_mid prd.ironman.state 1
scoreboard players set #n prd.ironman.state 16
function prd:ironman/_test/tick_parts_n
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.part_cmd 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/parts/toggle_part
scoreboard players set #n prd.ironman.state 20
function prd:ironman/_test/tick_parts_n
scoreboard players set #t21 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t21_mid prd.ironman.state matches 1 unless entity @e[type=minecraft:item_display,tag=prd.ironman.part_eject] unless entity @e[type=minecraft:item_display,tag=prd.ironman.part] if items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] if score @s prd.ironman.arrived_mask matches 15 run scoreboard players set #t21 prd.ironman.state 1
execute if score #t21 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t21 prd.ironman.state matches 1 run say [TEST_21_PASS]
execute unless score #t21 prd.ironman.state matches 1 run say [TEST_21_FAIL]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]

# === Test 22: MK42 assembly timeout safely cleans up flying parts, restores original armor, returns intact core once ===
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:gold_ingot",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_mk42_to",name:"TEST-MK42-TO",deployment_mode:"remote_parts_summon",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:900,max:1000,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{helmet:{nano_cost:0,item:{id:"minecraft:leather_helmet",count:1}},chestplate:{nano_cost:0,item:{id:"minecraft:leather_chestplate",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.parts_timer 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
scoreboard players set #item_cnt prd.ironman.state 0
execute as @e[type=minecraft:item,nbt={Item:{id:"minecraft:gold_ingot"}}] run scoreboard players add #item_cnt prd.ironman.state 1
scoreboard players set #t22 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=!prd.ironman.wearing] unless entity @e[type=minecraft:item_display,tag=prd.ironman.part] if items entity @s armor.chest minecraft:diamond_chestplate if score #item_cnt prd.ironman.state matches 1 run scoreboard players set #t22 prd.ironman.state 1
execute if score #t22 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t22 prd.ironman.state matches 1 run say [TEST_22_PASS]
execute unless score #t22 prd.ironman.state matches 1 run say [TEST_22_FAIL]
kill @e[type=minecraft:item]

# === Test 23: armor_stand_dock (Mode 2) mannequin dock, owner protection, board, voluntary re-dock, reclaim ===
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:diamond",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_dock",name:"TEST-DOCK",deployment_mode:"armor_stand_dock",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:700,max:1000,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:5,max:10}},techs:[],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #d1 prd.ironman.state run function prd:ironman/suit/equip_core
# Verify mannequin docked with armor & owner protection against another pilot
summon minecraft:armor_stand 0 10 0 {NoGravity:1b,Tags:["prd.ironman._test_other"]}
execute as @e[tag=prd.ironman._test_other,limit=1] at @s store result score #d_steal_b prd.ironman.state run function prd:ironman/dock/board
execute as @e[tag=prd.ironman._test_other,limit=1] at @s store result score #d_steal_r prd.ironman.state run function prd:ironman/dock/reclaim
kill @e[tag=prd.ironman._test_other]
scoreboard players set #t23_mid1 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #d1 prd.ironman.state matches 1 if score #d_steal_b prd.ironman.state matches 0 if score #d_steal_r prd.ironman.state matches 0 if entity @s[tag=!prd.ironman.wearing] if entity @e[type=minecraft:mannequin,tag=prd.ironman.dock] if items entity @e[type=minecraft:mannequin,tag=prd.ironman.dock,limit=1] armor.chest minecraft:iron_chestplate[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #t23_mid1 prd.ironman.state 1
# Owner boards dock -> wears suit, mannequin removed
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #d2 prd.ironman.state run function prd:ironman/dock/board
scoreboard players set #t23_mid2 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #d2 prd.ironman.state matches 1 if entity @s[tag=prd.ironman.wearing] if score @s prd.ironman.deploy_mode matches 2 unless entity @e[type=minecraft:mannequin,tag=prd.ironman.dock] if items entity @s armor.chest minecraft:iron_chestplate[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #t23_mid2 prd.ironman.state 1
# Voluntary unequip re-docks mannequin (0 core drops), then reclaim returns 1 intact core
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
scoreboard players set #t23_mid3 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=!prd.ironman.wearing] if items entity @s armor.chest minecraft:diamond_chestplate if entity @e[type=minecraft:mannequin,tag=prd.ironman.dock] unless entity @e[type=minecraft:item,nbt={Item:{id:"minecraft:diamond"}}] run scoreboard players set #t23_mid3 prd.ironman.state 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #d3 prd.ironman.state run function prd:ironman/dock/reclaim
scoreboard players set #t23 prd.ironman.state 0
execute if score #t23_mid1 prd.ironman.state matches 1 if score #t23_mid2 prd.ironman.state matches 1 if score #t23_mid3 prd.ironman.state matches 1 if score #d3 prd.ironman.state matches 1 unless entity @e[type=minecraft:mannequin,tag=prd.ironman.dock] if entity @e[type=minecraft:item,nbt={Item:{id:"minecraft:diamond"}}] run scoreboard players set #t23 prd.ironman.state 1
execute if score #t23 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t23 prd.ironman.state matches 1 run say [TEST_23_PASS]
execute unless score #t23 prd.ironman.state matches 1 run say [TEST_23_FAIL]

# === Test 24: Docked mannequin -> remote parts summon (parts launch directly from mannequin at 12m) ===
kill @e[type=minecraft:item]
tp @e[tag=prd.ironman._test_dummy,limit=1] 12 10 0 0 0
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:gold_ingot",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_dock_parts",name:"TEST-DOCK-PARTS",deployment_mode:"armor_stand_dock",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:1000,max:1000,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:10,max:10}},techs:[],armor:{helmet:{nano_cost:0,item:{id:"minecraft:leather_helmet",count:1}},chestplate:{nano_cost:0,item:{id:"minecraft:leather_chestplate",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/dock/spawn_dock
# Move pilot 12 blocks away and remotely summon parts off the docked mannequin
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #sp_ok prd.ironman.state run function prd:ironman/dock/summon_parts
scoreboard players set #near_dock_parts prd.ironman.state 0
execute positioned 12 10 0 as @e[type=minecraft:item_display,tag=prd.ironman.part,distance=..4] run scoreboard players add #near_dock_parts prd.ironman.state 1
scoreboard players set #t24_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #sp_ok prd.ironman.state matches 1 unless entity @e[type=minecraft:mannequin,tag=prd.ironman.dock] if score #near_dock_parts prd.ironman.state matches 2 if score @s prd.ironman.parts_timer matches 160 run scoreboard players set #t24_mid prd.ironman.state 1
# Step 35 ticks for both parts to fly 12 blocks from the dock and snap onto pilot
scoreboard players set #n prd.ironman.state 35
function prd:ironman/_test/tick_parts_n
scoreboard players set #t24 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t24_mid prd.ironman.state matches 1 if score @s prd.ironman.arrived_mask matches 15 if score @s prd.ironman.parts_timer matches 0 unless entity @e[type=minecraft:item_display,tag=prd.ironman.part] if items entity @s armor.head *[minecraft:custom_data~{prd_ironman_armor:1b}] if items entity @s armor.chest *[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #t24 prd.ironman.state 1
execute if score #t24 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t24 prd.ironman.state matches 1 run say [TEST_24_PASS]
execute unless score #t24 prd.ironman.state matches 1 run say [TEST_24_FAIL]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[tag=prd.ironman.dock]
kill @e[type=minecraft:item]

# === Test 25: Veronica Orbit upload core (anti-overwrite) + emergency orbital suit drop auto-equip ===
setblock 0 9 0 minecraft:stone
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:heart_of_the_sea[minecraft:custom_data={prd_ironman:{schema:2,suit_id:"prd:test_orbit",name:"TEST-ORBIT",deployment_mode:"direct_chest",uses_nanoparticles:1b,offslot:8,resources:{energy:{current:100,max:1000,regen:0},heat:{current:80,max:100,cooling:0},nano:{current:0,max:200,regen:0},ammo:{current:0,max:10}},techs:[],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}}}}}] 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #up1 prd.ironman.state run function prd:ironman/orbit/upload_core
# Second upload while slot occupied must fail (0)
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:heart_of_the_sea[minecraft:custom_data={prd_ironman:{schema:2,suit_id:"prd:dup",name:"DUP",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:100,max:100,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{}}}] 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #up2 prd.ironman.state run function prd:ironman/orbit/upload_core
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:air
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.orbit_cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #dr1 prd.ironman.state run function prd:ironman/orbit/drop_suit
scoreboard players set #n prd.ironman.state 35
function prd:ironman/_test/tick_parts_n
scoreboard players set #t25 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #up1 prd.ironman.state matches 1 if score #up2 prd.ironman.state matches 0 if score #dr1 prd.ironman.state matches 1 unless entity @e[type=minecraft:marker,tag=prd.ironman.pod] if entity @s[tag=prd.ironman.wearing] if items entity @s armor.chest minecraft:iron_chestplate[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #t25 prd.ironman.state 1
execute if score #t25 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t25 prd.ironman.state matches 1 run say [TEST_25_PASS]
execute unless score #t25 prd.ironman.state matches 1 run say [TEST_25_FAIL]

# === Test 26: Orbital Resupply Pod (ammo full, +50% energy/nano, heat=0) & Satellite Target Scan ===
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.overheated 1
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.orbit_cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #rs1 prd.ironman.state run function prd:ironman/orbit/resupply
scoreboard players set #n prd.ironman.state 35
function prd:ironman/_test/tick_parts_n
scoreboard players set #t26_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #rs1 prd.ironman.state matches 1 if score @s prd.ironman.ammo matches 10 if score @s prd.ironman.energy matches 600 if score @s prd.ironman.nano matches 100 if score @s prd.ironman.heat matches 0 if score @s prd.ironman.overheated matches 0 run scoreboard players set #t26_mid prd.ironman.state 1
# Satellite scan detects & glows target 8 blocks ahead
summon minecraft:husk 0 10 8 {NoAI:1b,NoGravity:1b,Tags:["prd.ironman._test_target"]}
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.orbit_cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #sc1 prd.ironman.state run function prd:ironman/orbit/scan
scoreboard players set #t26 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t26_mid prd.ironman.state matches 1 if score #sc1 prd.ironman.state matches 1 if score @s prd.ironman.energy matches 560 if score #scan_cnt prd.ironman.state matches 1.. if data entity @e[tag=prd.ironman._test_target,limit=1] active_effects[{id:"minecraft:glowing"}] run scoreboard players set #t26 prd.ironman.state 1
execute if score #t26 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t26 prd.ironman.state matches 1 run say [TEST_26_PASS]
execute unless score #t26 prd.ironman.state matches 1 run say [TEST_26_FAIL]
kill @e[tag=prd.ironman._test_target]

# === Test 27: Orbital Ion Strike locks along gaze, deals 30 prd:energy dmg with 0 block grief ===
setblock 0 11 6 minecraft:stone
summon minecraft:iron_golem 0 10 5 {NoAI:1b,NoGravity:1b,Tags:["prd.ironman._test_target"]}
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.orbit_cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #st1 prd.ironman.state run function prd:ironman/orbit/strike
scoreboard players set #n prd.ironman.state 28
function prd:ironman/_test/tick_parts_n
scoreboard players set #hp prd.ironman.state 100
execute store result score #hp prd.ironman.state run data get entity @e[tag=prd.ironman._test_target,limit=1] Health
scoreboard players set #t27 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #st1 prd.ironman.state matches 1 if score @s prd.ironman.energy matches 260 if score @s prd.ironman.heat matches 50 unless entity @e[type=minecraft:marker,tag=prd.ironman.pod] if block 0 11 6 minecraft:stone if score #hp prd.ironman.state matches 1..75 run scoreboard players set #t27 prd.ironman.state 1
execute if score #t27 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t27 prd.ironman.state matches 1 run say [TEST_27_PASS]
execute unless score #t27 prd.ironman.state matches 1 run say [TEST_27_FAIL]
setblock 0 11 6 minecraft:air
setblock 0 9 0 minecraft:air
kill @e[tag=prd.ironman._test_target]

# === Test 28: binding_curse on suit armor + equip_from_hand rejection returns 0 and preserves held core ===
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:emerald[minecraft:custom_data={prd_ironman:{schema:2,suit_id:"prd:test_hold",name:"HOLD",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:100,max:100,regen:0},heat:{current:0,max:100,cooling:1},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{}}}] 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #eh_rej prd.ironman.state run function prd:ironman/suit/equip_from_hand
scoreboard players set #t28 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #eh_rej prd.ironman.state matches 0 if items entity @s weapon.offhand minecraft:emerald if data entity @s equipment.chest.components."minecraft:enchantments"."minecraft:binding_curse" run scoreboard players set #t28 prd.ironman.state 1
execute if score #t28 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t28 prd.ironman.state matches 1 run say [TEST_28_PASS]
execute unless score #t28 prd.ironman.state matches 1 run say [TEST_28_FAIL]
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:air
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]

# === Test 29: Omitted item_count in skill cost defaults to 1 (rejects missing item with 0 macro errors) ===
scoreboard players set #dispatch_ok prd.ironman.state 0
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.overheated 0
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.cd 0
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.skill set value {id:"prd:test_ic",name:"ItemCost",behavior:"prd:ironman/_test/ping",cooldown:0,cost:{item_id:"minecraft:arrow"}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #ic_ok prd.ironman.state run function prd:ironman/skill/evaluate_and_cast
data remove storage prd:ironman ctx
scoreboard players set #t29 prd.ironman.state 0
execute if score #ic_ok prd.ironman.state matches 0 if score #dispatch_ok prd.ironman.state matches 0 run scoreboard players set #t29 prd.ironman.state 1
execute if score #t29 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t29 prd.ironman.state matches 1 run say [TEST_29_PASS]
execute unless score #t29 prd.ironman.state matches 1 run say [TEST_29_FAIL]

# === Test 30: aoe_blast damages mob and non_targetable excludes docked minecraft:mannequin ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:heart_of_the_sea",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_aoe",name:"AOE",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
summon minecraft:husk 0 10 3 {NoAI:1b,NoGravity:1b,Tags:["prd.ironman._test_target"]}
summon minecraft:mannequin 0 10 2 {Invulnerable:1b,immovable:1b,Tags:["prd.ironman.dock"]}
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.skill set value {id:"prd:test_blast",name:"Blast",behavior:"prd:ironman/behavior/aoe_blast",cooldown:0,cost:{energy:10},stats:{damage:10,radius:5}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/skill/evaluate_and_cast
data remove storage prd:ironman ctx
scoreboard players set #hp prd.ironman.state 20
execute store result score #hp prd.ironman.state run data get entity @e[tag=prd.ironman._test_target,limit=1] Health
kill @e[tag=prd.ironman._test_target]
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.orbit_cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/orbit/scan
scoreboard players set #t30 prd.ironman.state 0
execute if score #hp prd.ironman.state matches 1..12 if score #scan_cnt prd.ironman.state matches 0 run scoreboard players set #t30 prd.ironman.state 1
execute if score #t30 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t30 prd.ironman.state matches 1 run say [TEST_30_PASS]
execute unless score #t30 prd.ironman.state matches 1 run say [TEST_30_FAIL]
kill @e[tag=prd.ironman.dock]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]

# === Test 31: Suit Station tuning bounded to -2..+2 tiers and lossless/reversible from tune_base ===
data modify block 2 10 0 Items set value [{Slot:0b,id:"minecraft:iron_ingot",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:st_tune",name:"TUNE",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:1},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],slots:[[{id:"prd:r1",name:"Repulsor",behavior:"prd:ironman/behavior/raycast_beam",cooldown:8,cost:{energy:10,heat:6,nano:0,ammo:0},stats:{damage:10,range:30,pierce:0,style:0}}],[],[],[],[],[],[],[]],armor:{}}}}}]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_eco
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_eco
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_eco
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_eco
scoreboard players set #t31_min prd.ironman.state 0
execute if data block 2 10 0 Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][{tune_tier:-2,stats:{damage:5},cost:{energy:5,heat:3}}] run scoreboard players set #t31_min prd.ironman.state 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_overclock
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_overclock
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_overclock
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_overclock
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_overclock
scoreboard players set #t31_max prd.ironman.state 0
execute if data block 2 10 0 Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][{tune_tier:2,stats:{damage:22},cost:{energy:22,heat:13}}] run scoreboard players set #t31_max prd.ironman.state 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_eco
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/tune_eco
scoreboard players set #t31 prd.ironman.state 0
execute if score #t31_min prd.ironman.state matches 1 if score #t31_max prd.ironman.state matches 1 if data block 2 10 0 Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.slots[0][{tune_tier:0,stats:{damage:10},cost:{energy:10,heat:6}}] run scoreboard players set #t31 prd.ironman.state 1
execute if score #t31 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t31 prd.ironman.state matches 1 run say [TEST_31_PASS]
execute unless score #t31 prd.ironman.state matches 1 run say [TEST_31_FAIL]

# === Test 32: Flight pitched ceiling check, ground auto-land, and distant flycore disengage ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 -90
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:heart_of_the_sea",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_fly2",name:"FLY2",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[{id:"prd:ironman/tech/flight",max_speed:200}],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}},boots:{nano_cost:0,item:{id:"minecraft:iron_boots",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
setblock 0 12 0 minecraft:stone
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/start
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.fly_speed 100
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/move_tick
setblock 0 12 0 minecraft:air
scoreboard players set #t32_ceil prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=!prd.ironman.flying] unless entity @e[type=minecraft:marker,tag=prd.ironman.flycore] run scoreboard players set #t32_ceil prd.ironman.state 1
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
setblock 0 9 0 minecraft:stone
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/start
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/tick
setblock 0 9 0 minecraft:air
scoreboard players set #t32_land prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=!prd.ironman.flying] unless entity @e[type=minecraft:marker,tag=prd.ironman.flycore] run scoreboard players set #t32_land prd.ironman.state 1
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/start
tp @e[type=minecraft:marker,tag=prd.ironman.flycore,limit=1] 0 10 30
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/move_tick
scoreboard players set #t32 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t32_ceil prd.ironman.state matches 1 if score #t32_land prd.ironman.state matches 1 if entity @s[tag=!prd.ironman.flying] positioned 0 10 0 if entity @s[distance=..2] run scoreboard players set #t32 prd.ironman.state 1
execute if score #t32 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t32 prd.ironman.state matches 1 run say [TEST_32_PASS]
execute unless score #t32 prd.ironman.state matches 1 run say [TEST_32_FAIL]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]

# === Test 33: Arrived part never overwrites manual non-suit armor + station rejects nested Suit Core ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:gold_ingot",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_guard",name:"GUARD",deployment_mode:"remote_parts_summon",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{helmet:{nano_cost:0,item:{id:"minecraft:leather_helmet",count:1}},chestplate:{nano_cost:0,item:{id:"minecraft:leather_chestplate",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
scoreboard players set #n prd.ironman.state 35
function prd:ironman/_test/tick_parts_n
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.part_cmd 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/parts/toggle_part
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.head with minecraft:diamond_helmet 1
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.part_cmd 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/parts/toggle_part
scoreboard players set #n prd.ironman.state 25
function prd:ironman/_test/tick_parts_n
data modify block 2 10 0 Items append value {Slot:1b,id:"minecraft:iron_ingot",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:nested"}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/apply_armor
scoreboard players set #t33 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if items entity @s armor.head minecraft:diamond_helmet if data block 2 10 0 Items[{Slot:1b}].components."minecraft:custom_data".prd_ironman{suit_id:"prd:nested"} run scoreboard players set #t33 prd.ironman.state 1
execute if score #t33 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t33 prd.ironman.state matches 1 run say [TEST_33_PASS]
execute unless score #t33 prd.ironman.state matches 1 run say [TEST_33_FAIL]
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.head with minecraft:air
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]

# === Test 34: keep_inventory=true death defers restore until respawn (saved armor + offhand + synced core) ===
gamerule keep_inventory true
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.chest with minecraft:diamond_chestplate 1
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:totem_of_undying 1
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:nether_star",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_ki",name:"KI",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:420,max:1000,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/combat_on
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.deaths 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/player/on_death
scoreboard players set #t34_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=prd.ironman.pending_restore,tag=!prd.ironman.wearing] unless entity @e[type=minecraft:item,nbt={Item:{id:"minecraft:nether_star"}}] run scoreboard players set #t34_mid prd.ironman.state 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/player/complete_restore
scoreboard players set #t34 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t34_mid prd.ironman.state matches 1 if entity @s[tag=!prd.ironman.pending_restore] if items entity @s armor.chest minecraft:diamond_chestplate if items entity @s weapon.offhand minecraft:totem_of_undying if entity @e[type=minecraft:item,nbt={Item:{id:"minecraft:nether_star",components:{"minecraft:custom_data":{prd_ironman:{resources:{energy:{current:420}}}}}}}] run scoreboard players set #t34 prd.ironman.state 1
execute if score #t34 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t34 prd.ironman.state matches 1 run say [TEST_34_PASS]
execute unless score #t34 prd.ironman.state matches 1 run say [TEST_34_FAIL]
gamerule keep_inventory false
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:air
kill @e[type=minecraft:item]

# === Test 35: Indoor Veronica orbital suit drop spawns below stone ceiling and auto-equips ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
setblock 0 9 0 minecraft:stone
setblock 0 14 0 minecraft:stone
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:heart_of_the_sea[minecraft:custom_data={prd_ironman:{schema:2,suit_id:"prd:test_indoor",name:"INDOOR",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:300,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}}}}}] 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/orbit/upload_core
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.orbit_cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/orbit/drop_suit
scoreboard players set #n prd.ironman.state 15
function prd:ironman/_test/tick_parts_n
scoreboard players set #t35 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] unless entity @e[type=minecraft:marker,tag=prd.ironman.pod] if entity @s[tag=prd.ironman.wearing] if items entity @s armor.chest minecraft:iron_chestplate[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #t35 prd.ironman.state 1
execute if score #t35 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t35 prd.ironman.state matches 1 run say [TEST_35_PASS]
execute unless score #t35 prd.ironman.state matches 1 run say [TEST_35_FAIL]
setblock 0 14 0 minecraft:air
setblock 0 9 0 minecraft:air

# === Test 36: Nano deploy skips occupied non-suit chest slot and still deploys later helmet ===
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:nether_star",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_nano_skip",name:"NANO-SKIP",deployment_mode:"nano_deploy",uses_nanoparticles:1b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:600,max:600,regen:0},ammo:{current:0,max:0}},techs:[],armor:{chestplate:{nano_cost:300,item:{id:"minecraft:leather_chestplate",count:1}},helmet:{nano_cost:200,item:{id:"minecraft:leather_helmet",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.chest with minecraft:elytra 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
scoreboard players set #t36 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if items entity @s armor.chest minecraft:elytra if items entity @s armor.head minecraft:leather_helmet[minecraft:custom_data~{prd_ironman_armor:1b}] if score @s prd.ironman.nano matches 400 run scoreboard players set #t36 prd.ironman.state 1
execute if score #t36 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t36 prd.ironman.state matches 1 run say [TEST_36_PASS]
execute unless score #t36 prd.ironman.state matches 1 run say [TEST_36_FAIL]
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.chest with minecraft:air
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]

# === Test 37: Flight torso clearance at fractional Y=10.6 catches 1-block barrier at Y=11 ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10.6 0 0 0
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:heart_of_the_sea",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_fly_mid",name:"FLY-MID",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[{id:"prd:ironman/tech/flight",max_speed:200}],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}},boots:{nano_cost:0,item:{id:"minecraft:iron_boots",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
setblock 0 10 1 minecraft:air
setblock 0 11 1 minecraft:stone
setblock 0 12 1 minecraft:air
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/start
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.fly_speed 120
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/fly/move_tick
setblock 0 11 1 minecraft:air
scoreboard players set #t37 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=!prd.ironman.flying] unless entity @e[type=minecraft:marker,tag=prd.ironman.flycore] run scoreboard players set #t37 prd.ironman.state 1
execute if score #t37 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t37 prd.ironman.state matches 1 run say [TEST_37_PASS]
execute unless score #t37 prd.ironman.state matches 1 run say [TEST_37_FAIL]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]

# === Test 38: dock/board & dock/reclaim filter by owner even when another pilot's dock is closer ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 3 0 0
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:diamond[minecraft:custom_data={prd_ironman:{schema:2,suit_id:"prd:test_own_dock",name:"OWN-DOCK",deployment_mode:"armor_stand_dock",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:golden_chestplate",count:1}}}}}] 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/dock/dock_from_hand
summon minecraft:armor_stand 0 10 0 {NoGravity:1b,Rotation:[0.0f,0.0f],Tags:["prd.ironman._test_other"]}
item replace entity @e[tag=prd.ironman._test_other,limit=1] weapon.offhand with minecraft:iron_ingot[minecraft:custom_data={prd_ironman:{schema:2,suit_id:"prd:test_other_dock",name:"OTHER-DOCK",deployment_mode:"armor_stand_dock",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}}}}}] 1
execute as @e[tag=prd.ironman._test_other,limit=1] at @s run function prd:ironman/dock/dock_from_hand
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0.5 0 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #b38 prd.ironman.state run function prd:ironman/dock/board
scoreboard players set #t38_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #b38 prd.ironman.state matches 1 if items entity @s armor.chest minecraft:golden_chestplate[minecraft:custom_data~{prd_ironman_armor:1b}] if entity @e[type=minecraft:mannequin,tag=prd.ironman.dock] run scoreboard players set #t38_mid prd.ironman.state 1
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 3 0 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0.5 0 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #r38 prd.ironman.state run function prd:ironman/dock/reclaim
scoreboard players set #t38 prd.ironman.state 0
execute if score #t38_mid prd.ironman.state matches 1 if score #r38 prd.ironman.state matches 1 if entity @e[type=minecraft:item,nbt={Item:{id:"minecraft:diamond"}}] if entity @e[type=minecraft:mannequin,tag=prd.ironman.dock] run scoreboard players set #t38 prd.ironman.state 1
execute if score #t38 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t38 prd.ironman.state matches 1 run say [TEST_38_PASS]
execute unless score #t38 prd.ironman.state matches 1 run say [TEST_38_FAIL]
kill @e[tag=prd.ironman._test_other]
kill @e[tag=prd.ironman.dock]
kill @e[type=minecraft:item]

# === Test 39: Stale orbital suit pod with old upload sequence cannot steal newly uploaded core ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
setblock 0 9 0 minecraft:stone
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:heart_of_the_sea[minecraft:custom_data={prd_ironman:{schema:2,suit_id:"prd:test_seq_a",name:"SEQ-A",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:100,max:100,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{}}}] 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/orbit/upload_core
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.orbit_cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/orbit/drop_suit
scoreboard players operation #stale_seq prd.ironman.state = @e[type=minecraft:marker,tag=prd.ironman.pod,limit=1] prd.ironman.p_home
scoreboard players set #n prd.ironman.state 35
function prd:ironman/_test/tick_parts_n
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:emerald[minecraft:custom_data={prd_ironman:{schema:2,suit_id:"prd:test_seq_b",name:"SEQ-B",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:200,max:200,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:diamond_chestplate",count:1}}}}}] 1
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/orbit/upload_core
summon minecraft:marker 0 10 0 {Tags:["prd.ironman.pod","prd.ironman._test_stale_pod"]}
scoreboard players operation @e[tag=prd.ironman._test_stale_pod,limit=1] prd.ironman.p_owner = @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.pid
scoreboard players operation @e[tag=prd.ironman._test_stale_pod,limit=1] prd.ironman.p_home = #stale_seq prd.ironman.state
scoreboard players set @e[tag=prd.ironman._test_stale_pod,limit=1] prd.ironman.p_spd 1
scoreboard players set @e[tag=prd.ironman._test_stale_pod,limit=1] prd.ironman.p_life 1
execute as @e[tag=prd.ironman._test_stale_pod,limit=1] at @s run function prd:ironman/orbit/pod_tick
scoreboard players set #t39_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if entity @s[tag=!prd.ironman.wearing] unless entity @e[type=minecraft:item,nbt={Item:{id:"minecraft:emerald"}}] unless entity @e[tag=prd.ironman._test_stale_pod] run scoreboard players set #t39_mid prd.ironman.state 1
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.orbit_cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s store result score #dr39 prd.ironman.state run function prd:ironman/orbit/drop_suit
scoreboard players set #n prd.ironman.state 35
function prd:ironman/_test/tick_parts_n
scoreboard players set #t39 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t39_mid prd.ironman.state matches 1 if score #dr39 prd.ironman.state matches 1 if entity @s[tag=prd.ironman.wearing] if items entity @s armor.chest minecraft:diamond_chestplate[minecraft:custom_data~{prd_ironman_armor:1b}] run scoreboard players set #t39 prd.ironman.state 1
execute if score #t39 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t39 prd.ironman.state matches 1 run say [TEST_39_PASS]
execute unless score #t39 prd.ironman.state matches 1 run say [TEST_39_FAIL]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
setblock 0 9 0 minecraft:air
kill @e[type=minecraft:item]

# === Test 40: Off-axis homing missile adopts new heading on Step 1 instead of crashing along stale vector ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0.0 10.0 0.0 0 0
setblock 0 11 1 minecraft:stone
summon minecraft:husk -4 10 0 {NoAI:1b,NoGravity:1b,Tags:["prd.ironman._test_target"]}
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.skill set value {id:"prd:test_turn",name:"TurnMissile",behavior:"prd:ironman/behavior/homing_missile",cooldown:0,cost:{},stats:{damage:12,radius:2,speed:5,homing_range:12,life:20}}
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.cd 0
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.overheated 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/skill/evaluate_and_cast
data remove storage prd:ironman ctx
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
execute as @e[type=minecraft:marker,tag=prd.ironman.proj.missile] at @s run function prd:ironman/behavior/missile_tick
scoreboard players set #hp prd.ironman.state 20
execute store result score #hp prd.ironman.state run data get entity @e[tag=prd.ironman._test_target,limit=1] Health
scoreboard players set #t40 prd.ironman.state 0
execute if entity @e[tag=prd.ironman._test_target] if score #hp prd.ironman.state matches 1..12 unless entity @e[type=minecraft:marker,tag=prd.ironman.proj.missile] run scoreboard players set #t40 prd.ironman.state 1
execute if score #t40 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t40 prd.ironman.state matches 1 run say [TEST_40_PASS]
execute unless score #t40 prd.ironman.state matches 1 run say [TEST_40_FAIL]
setblock 0 11 1 minecraft:air
kill @e[tag=prd.ironman._test_target]
kill @e[tag=prd.ironman.proj]

# === Test 41: Station container/bundle guard, stack-safe consume, and non_targetable boat/minecart exclusion ===
tp @e[tag=prd.ironman._test_dummy,limit=1] 0 10 0 0 0
data modify block 2 10 0 Items set value [{Slot:0b,id:"minecraft:iron_ingot",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:st_cnt",name:"ST-CNT",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],slots:[[],[],[],[],[],[],[],[]],armor:{}}}}},{Slot:1b,id:"minecraft:shulker_box",count:1,components:{"minecraft:container":[{slot:0,item:{id:"minecraft:diamond",count:1}}]}},{Slot:2b,id:"minecraft:bundle",count:1,components:{"minecraft:bundle_contents":[{id:"minecraft:gold_ingot",count:1}]}},{Slot:3b,id:"minecraft:carved_pumpkin",count:2}]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/station/apply_armor
scoreboard players set #t41_st prd.ironman.state 0
execute if data block 2 10 0 Items[{Slot:1b}].components."minecraft:container" if data block 2 10 0 Items[{Slot:2b}].components."minecraft:bundle_contents" if data block 2 10 0 Items[{Slot:3b,id:"minecraft:carved_pumpkin",count:1}] if data block 2 10 0 Items[{Slot:0b}].components."minecraft:custom_data".prd_ironman.armor.leggings.item{id:"minecraft:carved_pumpkin"} run scoreboard players set #t41_st prd.ironman.state 1
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set from block 2 10 0 Items[{Slot:0b}]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
summon minecraft:oak_boat 0 10 4 {Tags:["prd.ironman._test_target"]}
summon minecraft:minecart 0 10 5 {Tags:["prd.ironman._test_target"]}
scoreboard players set @e[tag=prd.ironman._test_dummy,limit=1] prd.ironman.orbit_cd 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/orbit/scan
scoreboard players set #t41 prd.ironman.state 0
execute if score #t41_st prd.ironman.state matches 1 if score #scan_cnt prd.ironman.state matches 0 run scoreboard players set #t41 prd.ironman.state 1
execute if score #t41 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t41 prd.ironman.state matches 1 run say [TEST_41_PASS]
execute unless score #t41 prd.ironman.state matches 1 run say [TEST_41_FAIL]
kill @e[tag=prd.ironman._test_target]
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]

# === Test 42: F-key combat offhand swap restores mainhand weapon & backed-up offhand totem with 0 ground drops ===
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.mainhand with minecraft:diamond_sword 1
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:totem_of_undying 1
data remove storage prd:ironman ctx
data modify storage prd:ironman ctx.core_item set value {id:"minecraft:heart_of_the_sea",count:1,components:{"minecraft:custom_data":{prd_ironman:{schema:2,suit_id:"prd:test_fswap",name:"FSWAP",deployment_mode:"direct_chest",uses_nanoparticles:0b,offslot:8,resources:{energy:{current:500,max:500,regen:0},heat:{current:0,max:100,cooling:0},nano:{current:0,max:0,regen:0},ammo:{current:0,max:0}},techs:[],slots:[[{id:"prd:fswap_r",name:"Repulsor",behavior:"prd:ironman/behavior/raycast_beam",cooldown:8,cost:{energy:10,heat:5},stats:{damage:6,range:20,pierce:0,style:0}}]],armor:{chestplate:{nano_cost:0,item:{id:"minecraft:iron_chestplate",count:1}}}}}}}
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/equip_core
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/combat_on
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/hud
scoreboard players set #t42_mid prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score @s prd.ironman.combat matches 1 if items entity @s weapon.mainhand minecraft:diamond_sword if items entity @s weapon.offhand minecraft:stick[minecraft:custom_data~{prd_ironman_ctrl:1b}] run scoreboard players set #t42_mid prd.ironman.state 1
# Simulate vanilla F-key mainhand <-> offhand swap
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.head from entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.mainhand
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.mainhand from entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand from entity @e[tag=prd.ironman._test_dummy,limit=1] armor.head
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] armor.head with minecraft:air
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/tick
scoreboard players set #t42 prd.ironman.state 0
execute as @e[tag=prd.ironman._test_dummy,limit=1] if score #t42_mid prd.ironman.state matches 1 if score @s prd.ironman.combat matches 0 if items entity @s weapon.mainhand minecraft:diamond_sword if items entity @s weapon.offhand minecraft:totem_of_undying unless entity @e[type=minecraft:item] run scoreboard players set #t42 prd.ironman.state 1
execute if score #t42 prd.ironman.state matches 1 run scoreboard players add #pass prd.ironman.state 1
execute if score #t42 prd.ironman.state matches 1 run say [TEST_42_PASS]
execute unless score #t42 prd.ironman.state matches 1 run say [TEST_42_FAIL]
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.mainhand with minecraft:air
item replace entity @e[tag=prd.ironman._test_dummy,limit=1] weapon.offhand with minecraft:air
execute as @e[tag=prd.ironman._test_dummy,limit=1] at @s run function prd:ironman/suit/unequip
kill @e[type=minecraft:item]

# Cleanup test artifacts
data remove storage prd:ironman ctx
setblock 2 10 0 minecraft:air
kill @e[tag=prd.ironman._test_dummy]
kill @e[tag=prd.ironman._test_other]
kill @e[tag=prd.ironman._test_target]
kill @e[tag=prd.ironman.gantry]
kill @e[tag=prd.ironman.station]
kill @e[tag=prd.ironman.proj]
kill @e[tag=prd.ironman.flycore]
kill @e[tag=prd.ironman.part]
kill @e[tag=prd.ironman.part_eject]
kill @e[tag=prd.ironman.dock]
kill @e[tag=prd.ironman.pod]
kill @e[type=minecraft:item]

execute if score #pass prd.ironman.state matches 42 run say [PRD_SMOKE_PASS]
