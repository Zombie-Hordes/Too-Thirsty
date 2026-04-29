# 重置水中标志
scoreboard players set @a in_water_flag 0

# 检测玩家眼睛是否在水中（Y偏移1.6）
execute as @a at @s positioned ~ ~1.6 ~ if block ~ ~ ~ water run scoreboard players set @s in_water_flag 1

# 根据状态分流
execute as @a[scores={in_water_flag=1}] run function too-thirsty:underwater_tick
execute as @a[scores={in_water_flag=0}] run function too-thirsty:on_land_tick

# 再次调度
schedule function too-thirsty:thirst_clock 5s