# Public voluntary Unequip entrypoint: always clears stale ctx flags before delegating to unequip_run.
data remove storage prd:ironman ctx
return run function prd:ironman/suit/unequip_run
