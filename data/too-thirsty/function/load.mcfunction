# 创建记分板
scoreboard objectives add thirst_value dummy "口渴值"
scoreboard objectives add in_water_flag dummy
scoreboard objectives add last_water dummy
scoreboard objectives add thirst_air dummy
scoreboard objectives setdisplay list thirst_value
scoreboard players set @a thirst_value 20

# 创建一个虚拟分数，作为乘数常量（15）
scoreboard objectives add thirst_const dummy
scoreboard players set #MULTIPLIER thirst_const 15

# 启动循环计时器
schedule function too-thirsty:thirst_clock 30s