$data remove storage prd:ironman ctx.st_core.techs[{id:"$(tech_id)"}]
data modify storage prd:ironman ctx.st_core.techs append from storage prd:ironman ctx.st_tech
