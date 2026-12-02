#day 10 对表达式进行格式化
print("1 * 1 的结果是：%d" % (1 * 1))
print(f"1 * 2的结果是: {1 * 2}")
print("a string type in the python:%s" % type("字符串"))

#练习 股价计算小程序
name = "传智播客"
stock_price = 19.99
stock_code = "003032"
stock_price_daily_growth_factor = 1.2
growth_days = 7
#计算经过growth_days的增长后，股价到达多少钱
#使用字符串格式化进行输出，如果是浮点数，要求小数点精度2位数
print(f"公司：{name}，股票代码：{stock_code}，当前股价：{stock_price}")
print("每日增长系数是：%.2f，经过%d天的增长后，股价达到了：%.2f" % (stock_price_daily_growth_factor,growth_days,stock_price * (stock_price_daily_growth_factor ** growth_days)))
#耗时2个番茄钟完成，7.78元用于碳基小模型补充能量
