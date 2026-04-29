# 扣减 1 点口渴值（不低于 0）
scoreboard players remove @s thirst_value 1
execute if score @s thirst_value matches ..0 run scoreboard players set @s thirst_value 0

# 口渴值为 0 时施加负面效果
execute if score @s thirst_value matches 0 run effect give @s minecraft:weakness 15 1 true
execute if score @s thirst_value matches 0 run effect give @s minecraft:mining_fatigue 15 1 true
execute if score @s thirst_value matches 0 run effect give @s minecraft:slowness 15 1 true

# 将口渴值（0~20）映射到氧气值（0~300）以显示在氧气条位置
# 步骤：先把口渴值复制到临时分数，再乘以 15

# 克隆口渴值到临时分数
scoreboard players operation @s thirst_air = @s thirst_value
# 乘以常数 15 (使用预定义的乘数常量)
scoreboard players operation @s thirst_air *= #MULTIPLIER thirst_const
# 写入玩家 Air 属性（整数）
execute store result entity @s Air int 1 run scoreboard players get @s thirst_air

# 显示当前口渴值（actionbar）
# title @s actionbar [{"text":"💧 口渴值: "},{"score":{"name":"@s","objective":"thirst_value"},"color":"green"}]