import qrcode
link = open("last-link.txt").read().strip()
img = qrcode.make(link)
img.save("qr.png")
print("✅ تم توليد QR وحفظه في qr.png")
