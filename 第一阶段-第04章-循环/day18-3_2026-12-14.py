# 2026-12-14 23:02 while循环的嵌套案例
# print("hello",end = "")
# print("world",end = "")

# print("hello\tworld")
# print("itheima\tbest")

# 通过while循环输出99乘法表
i = 1
while i <= 9:
    l = 1
    while l <= i:
        print(f"{l}*{i}={l*i}\t",end='')
        l += 1
    i += 1
    print()
    