#!/usr/bin/env bash
# Script kiem thu cho De so 4
set -e
cd "$(dirname "$0")/.."

fail=0
check() {
  if [ "$1" = "$2" ]; then
    echo "[OK] $3"
  else
    echo "[FAIL] $3 | mong doi: '$2' | nhan: '$1'"
    fail=1
  fi
}

echo "=== Cau 1: mark_extract.csv ==="
out="$(awk -F',' 'NR>1{print $4","$5}' De_4/cau1/marks.csv)"
check "$out" "8.5,1
9.0,1
7.5,2
6.0,2
8.0,3
9.5,3" "tach cot diem va hoc ky"

echo "=== Cau 2: all_marks va high_scores ==="
test -s De_4/cau2/all_marks.csv && echo "[OK] all_marks.csv ton tai"
hl="$(awk -F',' 'NR>1 && $4+0>=8{print $4}' De_4/cau2/all_marks.csv | tr '\n' ',' )"
check "$hl" "8.5,9.0,8.0,9.5,8.5,9.0,8.0," "loc diem >= 8"

echo "=== Cau 3: factorial.py ==="
f="$(printf '5\n' | python3 De_4/cau3/factorial.py | grep -o '[0-9]*$')"
check "$f" "120" "5! = 120"

echo "=== Cau 4: network_info.sh ==="
bash De_4/cau4/network_info.sh | grep -q "Dia chi IP:" && echo "[OK] in ra IP"
bash De_4/cau4/network_info.sh | grep -q "Ten host:" && echo "[OK] in ra ten host"

echo "=== Cau 5: number_check.sh ==="
c6="$(echo 6 | bash De_4/cau5/number_check.sh | head -1)"
check "$c6" "6 la so chan" "6 la so chan"
cm="$(echo -3 | bash De_4/cau5/number_check.sh | tail -1)"
check "$cm" "-3 la so am" "-3 la so am"

echo ""
if [ "$fail" = "0" ]; then echo "Tat ca kiem thu PASS"; else echo "Co kiem thu FAIL"; fi
exit $fail