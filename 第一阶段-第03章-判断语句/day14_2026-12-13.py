# 2026-12-13 22:09 判断语句综合案例
import random
num = random.randint(1,10)
guess_num = int(input("第一次机会，猜测数字是多少："))
if num == guess_num:
    print('猜中了')
else:
    if guess_num > num:
        print('答案比你猜测的要小')
    else:
        print('答案比你猜测的要大')
    guess_num = int(input("第二次机会："))
    if guess_num == num:
        print("第二次猜中了")
    else:
        if guess_num > num:
            print("答案比你猜测的要小:")
        else:
            print("数字比你猜测的要大")
        guess_num = int(input("这是最后一次机会，你的答案是；"))
        if num == guess_num:
            print("终于猜中了")
        else:
            if guess_num > num:
                print("很抱歉，最终数字比你猜测的要小")
            else:
                print("很抱歉，最终数字比你猜测的要大")
        print(f"你要猜测是数字是{num}")
print("游戏结束")
