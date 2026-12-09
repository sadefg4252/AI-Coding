# day 12-3 if elif else语句
if int(input("请输入你的身高(cm): ")) < 120:
    print("身高小于120cm，可以免费。")
elif int(input("请输入你的vip等级(1-5):")) > 3:
    print("vip级别大于3，可以免费。")
elif int(input("请告诉我今天是几号：")) == 1:
    print("今天是1号免费日，可以免费。")
else:
    print("不好意思，条件都不满足，需要买票 10 元。")
print("祝您游玩愉快。")
