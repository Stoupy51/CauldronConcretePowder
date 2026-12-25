
#> cauldron_concrete_powder:v1.6.1/check_dropped
#
# @within	cauldron_concrete_powder:v1.6.1/second
#

# Seek for items in cauldrons
execute as @e[type=item,predicate=cauldron_concrete_powder:v1.6.1/concrete_in_cauldron] if data entity @s Thrower at @s run function #cauldron_concrete_powder:signals/dry_concrete

# If configured, check again next second while an item thrown by a player is still falling or floating
execute if score #check_until_landed cauldron_concrete_powder.config matches 1.. as @e[type=item,predicate=cauldron_concrete_powder:v1.6.1/not_landed] if data entity @s Thrower run return 1

# Remove loop check
scoreboard players reset #check cauldron_concrete_powder.dropped

