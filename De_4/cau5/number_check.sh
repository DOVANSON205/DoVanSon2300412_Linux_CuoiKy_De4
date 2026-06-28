#!/usr/bin/env bash
# Kiem tra so chan/le va duong/am

read -p "Nhap mot so: " n

# Kiem tra chan/le
if (( n % 2 == 0 )); then
    echo "$n la so chan"
else
    echo "$n la so le"
fi

# Kiem tra duong/am
if (( n > 0 )); then
    echo "$n la so duong"
elif (( n < 0 )); then
    echo "$n la so am"
else
    echo "$n bang khong"
fi