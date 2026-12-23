#!/bin/bash
echo "tao tai khoan"

[ $# -ge 1 ] || { echo "thieu thong so!";exit 1; } 
for i in "$@";do
sudo useradd -m -s /bin/bash "$i" || { echo "khong the tao $i!";continue; }
echo "$i:lab1234" |sudo chpasswd || { echo "khong the them mat khau cho $i"; continue; }
echo "da tao xong $i"
id "$i"
done
echo "ket thuc chuong trinh"
