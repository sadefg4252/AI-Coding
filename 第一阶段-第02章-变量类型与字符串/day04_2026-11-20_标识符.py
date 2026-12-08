#day 4 标识符
# 规则1，内容只能是中文，数字，下划线，英文，不能以数字开头
# 1_name = "zs"
# namnamee_! = "zss" 错误代码示范
name_ = "zas"
_name = "saz"
name_1 = "zds"

#规则2，大小写敏感
Iamgay = "gay"
iamgay = "0"
print(Iamgay,iamgay)

#规则3：不能使用关键字
# class = 1 错误示范
# def = 1
Class = 1
Def = 1
print(Class,Def)
money = 1
name = "张三"
#规范：易懂，短小，下划线分割，英文字母全小写。不遵守不太高级
# apersonname
# a_person_name
# name
