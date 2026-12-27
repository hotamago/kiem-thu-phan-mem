#!/usr/bin/env bash
# Kiểm tra mọi thuộc tính của elevator.pml bằng SPIN, ghi log vào ../results/.
# Cần spin và gcc. Đổi đường dẫn SPIN: SPIN=/duong/dan/spin bash run.sh
set -euo pipefail
cd "$(dirname "$0")"
SPIN=${SPIN:-spin}
out=$(realpath -m ../results); mkdir -p "$out/log"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
props=$(grep -oE '^ltl +[a-z0-9_]+' elevator.pml | awk '{print $2}')
csv="$out/ket-qua.csv"
echo "cau_hinh,thuoc_tinh,errors,trang_thai,do_sau" > "$csv"

row() { # cấu hình, thuộc tính, file log
  local e s d
  grep -q 'max search depth too small' "$3" && { echo "Tăng -m: $1/$2" >&2; exit 1; }
  e=$(sed -nE 's/.*errors: ([0-9]+).*/\1/p' "$3")
  d=$(sed -nE 's/.*depth reached ([0-9]+).*/\1/p' "$3")
  s=$(sed -nE 's/^ *([0-9]+) states, stored.*/\1/p' "$3")
  [ -n "$e" ] || { echo "Không đọc được kết quả: $3" >&2; exit 1; }
  echo "$1,$2,$e,$s,$d" | tee -a "$csv"
}
check() { # tên cấu hình, file mô hình, cờ của spin, cờ của pan
  mkdir -p "$tmp/$1"
  ( cd "$tmp/$1"; "$SPIN" -a ${3:+"$3"} "$2" > gen.log 2>&1; gcc -O2 -w -o pan pan.c )
  for p in $props; do
    ( cd "$tmp/$1"; ./pan -a ${4:+"$4"} -m100000 -N "$p" > "$out/log/$1-$p.txt" 2>&1 )
    row "$1" "$p" "$out/log/$1-$p.txt"
  done
}
model=$(realpath elevator.pml)
check chuan "$model" "" -f            # mô hình đúng, có công bằng yếu
check khong-cong-bang "$model" "" ""  # bỏ công bằng yếu
check naive "$model" -DNAIVE -f       # bỏ quy tắc 8

# Deadlock: bỏ các công thức LTL, bật kiểm tra invalid end states
mkdir -p "$tmp/dl"; grep -v '^ltl' elevator.pml > "$tmp/dl/m.pml"
( cd "$tmp/dl"; "$SPIN" -a m.pml > gen.log; gcc -O2 -w -DSAFETY -o pan pan.c; ./pan -m100000 > "$out/log/chuan-deadlock.txt" 2>&1 )
row chuan deadlock "$out/log/chuan-deadlock.txt"
"$SPIN" -V | tee "$out/phien-ban.txt"; gcc --version | head -1 | tee -a "$out/phien-ban.txt"
