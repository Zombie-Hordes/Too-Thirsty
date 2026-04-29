# 如果上一 tick 不在水中，现在刚进入，则补满口渴值
execute unless score @s last_water = @s in_water_flag if score @s last_water matches 0 run scoreboard players set @s thirst_value 20

# 保存当前水中状态，用于下次判断
scoreboard players operation @s last_water = @s in_water_flag

# 关键：不对 Air 做任何修改，完全交给原版 →
# 氧气条显示真实的氧气值（气泡），口渴值不减少

# 可选：在 actionbar 上显示当前口渴值（供参考）
# title @s actionbar [{"text":"🌊 水下 | 口渴值: "},{"score":{"name":"@s","objective":"thirst_value"},"color":"green"}]