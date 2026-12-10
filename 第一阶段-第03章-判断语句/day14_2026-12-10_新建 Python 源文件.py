# 练习案例 猜猜心里数字
number_in_heart = 10
if int(input("请输入第一次猜想的数字：")) == number_in_heart:
    print('猜对啦')
elif int(input('不对，再猜一次：')) == number_in_heart:
    print("猜对啦")
elif int(input('不对，再猜最后一次')) == number_in_heart:
    print('猜对啦')
else:
    print(f"Sorry,全部猜错啦，我想的是：{number_in_heart}")
