
#> cauldron_concrete_powder:v1.7.0/load/enumerate
#
# @within	#cauldron_concrete_powder:enumerate
#

# If current major is too low, take this whole version, so an older version's minor and patch do not stay
execute unless score #cauldron_concrete_powder.major load.status matches 1.. run scoreboard players set #cauldron_concrete_powder.patch load.status 0
execute unless score #cauldron_concrete_powder.major load.status matches 1.. run scoreboard players set #cauldron_concrete_powder.minor load.status 7
execute unless score #cauldron_concrete_powder.major load.status matches 1.. run scoreboard players set #cauldron_concrete_powder.major load.status 1

# If current minor is too low, take this minor and its patch (only if major is correct)
execute if score #cauldron_concrete_powder.major load.status matches 1 unless score #cauldron_concrete_powder.minor load.status matches 7.. run scoreboard players set #cauldron_concrete_powder.patch load.status 0
execute if score #cauldron_concrete_powder.major load.status matches 1 unless score #cauldron_concrete_powder.minor load.status matches 7.. run scoreboard players set #cauldron_concrete_powder.minor load.status 7

# If current patch is too low, set it to the current patch (only if major and minor are correct)
execute if score #cauldron_concrete_powder.major load.status matches 1 if score #cauldron_concrete_powder.minor load.status matches 7 unless score #cauldron_concrete_powder.patch load.status matches 0.. run scoreboard players set #cauldron_concrete_powder.patch load.status 0

