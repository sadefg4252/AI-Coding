# 2026-12-22 21:51 for循环的嵌套
# 坚持表白100天， 每天都送一朵鲜花
i = 0
for i in range(1,101):
    print(f"今天是向小美表白的第{i}天，加油坚持。")
    
    for j in range(1,11):
        print(f"给小美送的第{j}朵玫瑰花")
    
    print("小美我喜欢你")
print(f"第{i}天，表白成功")

# 依旧99乘法表嵌套练习，不过用for
for i in range(1,10):
    for j in range(1,10):
        if j <= i:
            print(f"{j}*{i}={j*i}\t",end='')
    print()
# 官方参考答案
for i in range(1,10):
    for j in range(1,i + 1):
            print(f"{j}*{i}={j*i}\t",end='')
    print()