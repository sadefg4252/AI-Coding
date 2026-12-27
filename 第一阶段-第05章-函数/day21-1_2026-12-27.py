# 2026-12-27 12:36 函数的传入参数
def add(x, y):
    result = x + y
    print(f"{x} + {y}的计算结果是： {result}")
add(5, 7)

# 升级版自动查核酸
def check(t):
    print('查核酸，出示健康码和72小时核酸证明')
    if t <= 37.5:
        print(f'体温测量中，您的体温是：{t}，体温正常，请进')
    else:
        print(f"体温测量中，您的体温是：{t}，需要隔离！")
check(30)