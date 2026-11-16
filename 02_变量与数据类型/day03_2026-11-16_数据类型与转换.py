print(666)
print(134.222)
print("woshimanub")
# 我是注释
"""
w 
s
zs
"""
# day 2 变量
money = 50
print("还有",money,"块钱")
# 买了冰淇淋 -10
money = money - 10
print("买完还剩下：",money,"元")

# day 3 数据类型

print(type("来财"))
print(type(123))
print(type(1.3))

a = type("我是gay")
b = type(13)
c = type(1.2)
print(a,b,c)

name = type("卓煜恒爸爸")
print(name)

# day 3 数据类型转换

num_str = str(11)
print(type(num_str))
print(num_str)
float_str = str(11.2)
print(type(float_str),float_str)

num = int("11")
print(type(num),num)

num2 = float("11.34")
print(type(num2),num2)

"""
错误示范，万物可转字符串，但不是每个字符串都能转数字，必须有数字才能转数字
num3 = int("黑马")
print(type(num3),num3)
"""

float_num = float(11)
print(type(float_num),float_num)
int_num = int(11.9768412)
print(type(int_num),int_num)
# 整数转浮点数多0，浮点数转整数抹除小数，不四舍五入
