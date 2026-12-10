# if 实战案例
import random
num = random.randint( 1 , 10 )
guess_num = int(input("请输入猜测的数字："))
if num == guess_num:
    print("恭喜，第一次就猜中了")
else:
