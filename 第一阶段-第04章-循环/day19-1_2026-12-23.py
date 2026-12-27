# 2026-12-23 19:37 循环综合案例

money = 10000
l = True
i = 0
for i in range(1,21):
    import random
    num = random.randint(1,10)
    if l:
        if num < 5:
            print(f"员工{i},绩效分{num}，低于5，不发工资，下一位")
        else:
            money -= 1000
            print(f"向员工{i}发放工资1000元，账户余额还剩余{money}元")
        while money == 0:
            l = False
            print("工资发完了，下个月领取吧")
            break
    else:
        break
# 官方写法
i = 0
money = 10000
for i in range(1,21):
    import random
    score = random.randint(1,10)
    if score < 5:
         print(f"员工{i}绩效分{score}，不满足，不发工资，下一位")
         continue
    if money >= 1000:
        money -= 1000
        print(f"员工{i}，满足条件发放工资1000，公司账户余额：{money}")
    else:
        print(f"余额不足，当前余额：{money}元，不足以发工资，不发了，下个月再来")
        break