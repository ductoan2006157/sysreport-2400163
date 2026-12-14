#!/bin/bash
# Tac gia: Nguyen Duc Toan
# MSSV: 2400163
# Mo ta: Thu thap thong tin he thong Linux va xuat ra bao cao.

if [ "$#" -lt 1 ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

collect_basic_info() {
    echo "=== THOI DIEM TAO BAO CAO ==="
    date
    echo ""
    echo "=== TEN MAY VA PHIEN BAN KERNEL ==="
    echo "Hostname: $(hostname)"
    echo "Kernel: $(uname -r)"
    echo ""
    echo "=== DUNG LUONG RAM (free -h) ==="
    free -h
    echo ""
    echo "=== DUNG LUONG O DIA PHAN VUNG / (df -h /) ==="
    df -h /
    echo ""
    echo "=== SO TIEN TRINH DANG CHAY ==="
    ps -e --no-headers | wc -l
    echo ""
    echo "=== TOP 5 TIEN TRINH CHIEM NHIEU BO NHO NHAT ==="
    ps aux --sort=-%mem | head -n 6
    echo ""
    echo "=== NGUOI DUNG CO UID >= 1000 (/etc/passwd) ==="
    awk -F: '$3 >= 1000 {print $1 " (UID=" $3 ")"}' /etc/passwd
    echo ""
}

{
    collect_basic_info
    echo "=== KIEM TRA CHI TIET THEO MUC ==="
    for section in "RAM" "DISK"; do
        if [ "$section" = "RAM" ]; then
            echo "Da ghi muc RAM."
        else
            echo "Da ghi muc DISK (/)."
        fi
    done
} > "$OUTPUT_FILE"

DISK_USAGE=$(df -h / | awk 'NR==2 {gsub("%",""); print $5}')

if [ "$DISK_USAGE" -gt 80 ]; then
    echo "CẢNH BÁO: Ổ đĩa sắp đầy (${DISK_USAGE}%)"
else
    echo "Ổ đĩa ổn định (${DISK_USAGE}%)"
fi

echo "=== BAO CAO MANG ===" >> "$OUTPUT_FILE"
echo "--- Dia chi IP cac card mang (ip -br addr) ---" >> "$OUTPUT_FILE"
ip -br addr >> "$OUTPUT_FILE" 2>&1
echo "" >> "$OUTPUT_FILE"
echo "--- Cac cong dang lang nghe (ss -tuln) ---" >> "$OUTPUT_FILE"
ss -tuln >> "$OUTPUT_FILE" 2>&1
echo "Uptime: $(uptime -p)" >> "$OUTPUT_FILE"
