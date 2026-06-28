n = int(input("Nhap so nguyen n: "))

if n < 0:
    print("Khong tinh giai thua cho so am")
else:
    giai_thua = 1
    for i in range(1, n + 1):
        giai_thua *= i
    print(f"Giai thua cua {n} la: {giai_thua}")