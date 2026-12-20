# 2026-12-14 18:10
# 1-100的和
sum = 0
i = 1
while i<= 100:
    sum += i
    i += 1
print(f"1-100的和是:{sum}")

# while循环的基础案例

# 猜数字，但是1-100，且无限机会
print("这里是67酒馆，你必须猜出1-100中的随机数字才能离开这里")
import random
num = random.randint(1,100)
guess_num = int(input("输入你要猜测的数字:"))
while guess_num != num:
    if guess_num > num:
        guess_num = int(input("你猜大了，继续猜测："))
    else:
        guess_num = int(input("你猜小了，继续猜测："))
print("猜中啦")


count = 0
import random
num = random.randint(1,100)
flag = True
while flag:
    count += 1
    guess_num = int(input("请输入你猜测的数字；"))
    if guess_num == num:
        print("猜中了")
        # 设置False为终止循环的条件
        flag = False
    else:
        if guess_num > num:
            print("猜大了")
        else:
            print("猜小了")
print(f"你总共猜测了{count}次")

        