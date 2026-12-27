# 2026-12-22 21:31 for循环临时变量作用域
# 规范中，不要在外部去访问 for 循环的临时变量，只在内部访问

for i in range(5):
    print(i)
print(i)
# 不规范写法示范

# 规范写法：在调用变量之前先进行定义
i = 0
for i in range(5):
    print(i)
print(i)