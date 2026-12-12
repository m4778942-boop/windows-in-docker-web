# Windows 10 in Codespaces

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/m4778942-boop/windows-in-docker-web?quickstart=1)

لینک مستقیم: https://codespaces.new/m4778942-boop/windows-in-docker-web?quickstart=1

## قبل از شروع

Codespace قدیمی را حذف کن. اگر همان را دوباره باز کنی، کانفیگ خراب قبلی باقی می‌ماند.

1. برو به https://github.com/codespaces
2. Codespace های این ریپو را Delete کن
3. لینک بالا را باز کن

## ورود به ویندوز

خود Workspace ممکن است ارور بدهد. این باگ شناخته‌شده Codespaces است، چون کانتینر ویندوز یک محیط برنامه‌نویسی عادی نیست.

ویندوز اینجاست:

- تب **Ports**
- پورت **8006** را باز کن (عنوانش Windows است)

اولین بار دانلود و نصب حدود ۱۰ تا ۲۰ دقیقه طول می‌کشد. صفحه را نبند.

یوزرنیم: `Docker`  
پاسورد: `admin`

## اگر پورت 8006 نیامد

Codespace رایگان گاهی KVM ندارد یا دیسکش کم است. در این حالت ویندوز بالا نمی‌آید. ماشین بزرگ‌تر (4-core / دیسک بیشتر) را موقع ساخت Codespace انتخاب کن.

پروژه بر اساس [dockur/windows](https://github.com/dockur/windows) است.
