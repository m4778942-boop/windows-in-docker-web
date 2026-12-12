# Windows in Docker + Web Controls

[باز کردن مستقیم در Codespaces](https://codespaces.new/m4778942-boop/windows-in-docker-web?quickstart=1)

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/m4778942-boop/windows-in-docker-web?quickstart=1)

**یک کلیک به لینک بالا یا بدج بزن تا مستقیم بری تو کامپیوتر مجازی Windows!**

بعد از باز شدن Codespace، پورت **8006** به صورت خودکار فوروارد می‌شه و می‌تونی مستقیم بری تو دسکتاپ Windows.

---

اجرای Windows 10 داخل Docker (با dockurr/windows) و سایت وب برای شورتکات و کنترل‌های مجازی.

## ویژگی‌ها

- اجرای خودکار Windows با KVM
- دسترسی مستقیم از مرورگر روی پورت **8006**
- RDP روی پورت **3389**
- سایت وب با Gamepad و Keyboard مجازی

## راه آسان (توصیه شده)

1. روی بدج بالا یا لینک کلیک کن.
2. منتظر بمان تا Codespace ساخته شود (چند دقیقه طول می‌کشه).
3. پورت 8006 را باز کن (یا خودش باز می‌کنه).
4. وارد دسکتاپ Windows شو!

اگر فضا کم بود، مراحل تغییر data-root را دستی در ترمینال انجام بده و Codespace رو ریستارت کن.

## سایت وب کنترل‌ها

در Codespace اجرا کن:
```bash
python3 -m http.server 8080
```
سپس پورت 8080 را باز کن برای دیدن Gamepad و Keyboard مجازی.

## نکات

- اولین بار چند دقیقه طول می‌کشه تا Windows دانلود و نصب شود.
- یوزرنیم پیش‌فرض: Docker / پاسورد: admin
- برای گیمپد واقعی در Windows ابزار نصب کن.

Based on [dockurr/windows](https://github.com/dockur/windows).
