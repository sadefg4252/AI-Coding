# day 12-2 if else 语句
age = int(input("请输入你的年龄: "))

if age >= 18:
    print("您已成年，需要买票10元: ")
else:
    print("您未成年，可以免费游玩。")

# 小案例：我要买票吗
print("欢迎来到黑马游乐园。")
height = int(input("请输入你的身高（cm）："))
if height > 120:
    print("您的身高超出120cm，游玩需要购票 10 元。")
else:
    print("您的身高未超出120cm，可以免费游玩。")
print("祝您游玩愉快。")
