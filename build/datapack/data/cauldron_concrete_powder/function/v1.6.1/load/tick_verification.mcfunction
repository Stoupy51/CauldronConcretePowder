
#> cauldron_concrete_powder:v1.6.1/load/tick_verification
#
# @within	#minecraft:tick
#

execute if score #cauldron_concrete_powder.major load.status matches 1 if score #cauldron_concrete_powder.minor load.status matches 6 if score #cauldron_concrete_powder.patch load.status matches 1 run function cauldron_concrete_powder:v1.6.1/tick

