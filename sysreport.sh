#!/bin/bash
# Tac gia: Vu Thi Lan
# MSSV: 2400027
# Mo ta: Cong cu thu thap thong tin he thong Linux va xuat bao cao

if [ $# -eq 0 ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

tao_bao_cao() {
    {
        echo "=========================================="
        echo "BAO CAO HE THONG LINUX (SYSREPORT)"
        echo "Thoi diem tao: $(date)"
        echo "Ten may: $(hostname) | Kernel: $(uname -r)"
        echo "=========================================="
        echo -e "\n[1] DUNG LUONG RAM:"
        free -h
        echo -e "\n[2] DUNG LUONG O DIA (/):"
        df -h /
        echo -e "\n[3] SO TIEN TRINH DANG CHAY: $(ps -e --no-headers | wc -l)"
        echo -e "\n[4] TOP 5 TIEN TRINH CHIEM NHIEU RAM NHAT:"
        ps aux --sort=-%mem | head -n 6
        echo -e "\n[5] DANH SACH NGUOI DUNG (UID >= 1000):"
        for u in $(awk -F: '$3 >= 1000 && $1 != "nobody" {print $1":"$3}' /etc/passwd); do
            echo "- User: $u"
        done
    } > "$OUTPUT_FILE"
}

tao_bao_cao

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$DISK_USAGE" -gt 80 ]; then
    echo "CẢNH BÁO: Ổ đĩa sắp đầy (${DISK_USAGE}%)"
else
    echo "Ổ đĩa ổn định (${DISK_USAGE}%)"
fi

echo -e "\n[6] THONG TIN MANG & CONG LANG NGHE:" >> "$OUTPUT_FILE"
ip -br addr >> "$OUTPUT_FILE"
ss -tuln >> "$OUTPUT_FILE"
# Kiem tra nhiet do CPU (neu co)
