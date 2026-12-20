# 2026-12-16 08:33 range语句
num = 5
for x in range(num):
    print(x)
for x in range(10):
    print(x)
for x in range(5,10):
    print(x)
for x in range(5,10,2):
    print(x)

# 练习案例：有几个偶数,从1-100中有几个偶数
count = 0
for x in range(1,101):
    if x % 2 == 0:
         count += 1
print(count)