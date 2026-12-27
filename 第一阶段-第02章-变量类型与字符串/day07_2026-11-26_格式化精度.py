#day 8 字符串格式化的精度
price = 19.99
guy = "%f" %(price)
print(guy)

num1 = 11
num2 = 1.266646
print("if the number has a 5 wide: %5d" % num1)
print("if the number has a 1 wide: %1d" % num1)
print("if the number has a 7 wide and specific as 2:%7.2f" % num2)
print("if the number has no wide limited and specific as 2:%.2f" % num2)
