# 2026-12-23 11:26 循环中断：continue和break

for i in range(1,6):
    print("1")
    continue
    print("2")

for i in range(1,6):
    print("1")

    for j in range(1,6):
        print("2")
        continue
        print("3")
    print("4")

for i in range(1,101):
    print("1")
    break
    print("2")
print("3")

for i in range(1,100):
    print("1")
    for j in range(1,i+1):
        print('2')
        break
        print("3")
    print("4")