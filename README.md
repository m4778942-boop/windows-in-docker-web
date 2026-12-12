# Windows in Docker + Web Controls

اجرای Windows 10 داخل Docker (با dockurr/windows) و سایت وب برای شورتکات و کنترل‌های مجازی (Gamepad و Keyboard).

## ویژگی‌ها

- اجرای Windows به صورت خودکار با KVM
- دسترسی از طریق مرورگر روی پورت **8006** (noVNC)
- دسترسی بهتر با RDP روی پورت **3389**
- سایت وب با Gamepad مجازی، Keyboard Gamepad و کیبورد تایپ کردن

## راه‌اندازی سریع در GitHub Codespaces

### 1. بررسی فضای آزاد
```bash
df -h
```
پارتیشن با بیشترین فضای آزاد را انتخاب کنید.

### 2. ساخت پوشه داده Docker (برای حل مشکل فضا در Codespaces)
```bash
sudo mkdir -p /tmp/docker-data
```

### 3. پیکربندی Docker daemon
```bash
sudo nano /etc/docker/daemon.json
```
محتوا را اضافه/ویرایش کنید:
```json
{
  "data-root": "/tmp/docker-data"
}
```

### 4. ریستارت Codespace
Codespace را ریستارت کنید تا تغییرات اعمال شود.

### 5. بررسی
```bash
docker info
```
مطمئن شوید `Docker Root Dir` برابر `/tmp/docker-data` است.

### 6. شروع کنتینر
```bash
cp .env.example .env
# در صورت نیاز یوزرنیم و پاسورد را تغییر دهید
docker-compose up -d
```

### 7. دسترسی به Windows
- وب: پورت **8006** را در Codespaces فوروارد کنید و باز کنید.
- یا از سایت وب پروژه استفاده کنید.

## سایت وب

فایل `index.html` شامل:
- لینک مستقیم به Windows
- **Virtual Gamepad** (کنترل لمسی برای تست)
- **Keyboard Gamepad** و **On-screen Keyboard** برای تایپ کردن

برای دیدن سایت:
```bash
# در Codespaces یک سرور ساده اجرا کنید
python3 -m http.server 8080
```
سپس پورت 8080 را باز کنید.

## نکات مهم

- Windows به لایسنس معتبر نیاز دارد.
- برای گیمپد بهتر، در خود Windows ابزارهایی مثل AntiMicroX یا VGamepad نصب کنید.
- کیبورد و ماوس در noVNC کار می‌کند.
- برای عملکرد بهتر از RDP استفاده کنید.

## خاموش کردن
```bash
docker-compose down
```

---

**English Quick Start**

1. Follow the Codespaces storage steps above.
2. `docker-compose up -d`
3. Open port 8006 for Windows desktop.
4. Serve `index.html` for virtual controls.

Based on [dockurr/windows](https://github.com/dockur/windows).
