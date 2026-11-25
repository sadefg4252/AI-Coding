# day 7 字符串格式化
# 通过占位的形式，完成拼接
name = '我是嘎鱼'
message = "jijiba%s" % name
print(message)

# 通过占位的形式，完成数字和字符串的拼接
class_name = 67
avg_lingyu = 5556
message = "进入了%s领域，每个人必须观看%s秒，不然飞猪会一直看着" %(class_name, avg_lingyu)
print(message)

s_name = "我是噶野噶野"
d_number = 2007
f_number = 6.7
message = '今天，%s,was born in %d %f'%(s_name,d_number,f_number)
print(message)
