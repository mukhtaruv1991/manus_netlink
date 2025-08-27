#!/data/data/com.termux/files/usr/bin/bash

clear
echo "==============================="
echo "📶 NetLink Commander Ultra Remote"
echo "==============================="
read -p "📱 موديل الجهاز: " model
read -p "📛 الشريحة (you / ymobile / sabafon): " sim

# تحليل ذكي حسب الموديل
if [[ "$model" == *"Samsung"* ]]; then
  mode="lte_3g"
  volte="enable"
elif [[ "$model" == *"Huawei"* ]]; then
  mode="lte_only"
  volte="disable"
else
  mode="auto"
  volte="enable"
fi

# توليد الرابط الذكي
link="https://mukhtaruv1991.github.io/manus_netlink/?mode=$mode&volte=$volte&sim=$sim"
echo "🔗 رابط الشبكة:"
echo "$link"
echo "$link" > last-link.txt

# توليد QR
cat > genqr.py <<PY
import qrcode
link = open("last-link.txt").read().strip()
img = qrcode.make(link)
img.save("qr.png")
print("✅ تم توليد QR وحفظه في qr.png")
PY
python genqr.py
