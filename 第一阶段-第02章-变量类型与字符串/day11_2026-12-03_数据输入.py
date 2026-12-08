# day 11 数据输入
print("tell me what's your name")
name = input()
print(f"your name is {name}")

# 可以直接写入input的括号里，不需要加个print

name = input("tell me what's your name: ")
print(f"your name is {name}")

num = int(input("your phone number is: "))
print("the type of your phone number is: ", type(num))

# 无论什么类型，input内部的数据永远是字符串类型，需要转换

# 小练习 欢迎登陆小程序

user_name = input("your name is : ")
user_type = input("your are the type of : ")
print(f"您好：{user_name},您是尊贵的：{user_type} 用户，欢迎您的光临。")
