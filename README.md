# 📸 My Camera App

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

แอพพลิเคชันกล้องถ่ายรูปที่พัฒนาด้วย **Flutter** สามารถถ่ายรูป สลับกล้อง และใส่ฟิลเตอร์สีต่างๆ ได้แบบ Real-time พร้อมบันทึกรูปลงอัลบั้มมือถือได้ทันที

---

## ✨ ฟีเจอร์หลัก (Features)

* 📷 **Camera Preview:** แสดงภาพจากกล้องได้อย่างลื่นไหล
* 🔄 **Switch Camera:** รองรับการสลับระหว่าง **กล้องหน้า (Front)** และ **กล้องหลัง (Back)**
* 🎨 **Real-time Filters:** สามารถเปลี่ยนสีฟิลเตอร์ได้ทันที โดยมีให้เลือกดังนี้:
    * **Original:** สีปกติ
    * **Sepia:** โทนสีน้ำตาลวินเทจ
    * **Blue:** โทนสีฟ้าเย็นๆ
    * **Red:** โทนสีแดง
    * **B&W:** ขาวดำ (Black & White)
* 💾 **Save to Gallery:** บันทึกรูปภาพที่ถ่าย (พร้อมติดฟิลเตอร์) ลงในอัลบั้มของเครื่องโดยอัตโนมัติ

---

## 🛠️ เครื่องมือที่ใช้ (Tech Stack)

* **Framework:** Flutter (Dart Language)
* **Packages:**
    * [`camera`](https://pub.dev/packages/camera) - สำหรับควบคุมกล้อง
    * [`gallery_saver_plus`](https://pub.dev/packages/gallery_saver_plus) - สำหรับบันทึกรูปลงเครื่อง
    * `flutter/rendering` - เทคนิค RepaintBoundary สำหรับจับภาพหน้าจอพร้อมฟิลเตอร์

---

## 🚀 วิธีการติดตั้งและรันโปรเจกต์ (Installation)

1.  **Clone โปรเจกต์นี้ลงเครื่อง:**
    ```bash
    git clone [https://github.com/phop01/my_camera_app.git](https://github.com/phop01/my_camera_app.git)
    ```

2.  **ติดตั้ง dependencies:**
    ```bash
    cd my_camera_app
    flutter pub get
    ```

3.  **รันแอพพลิเคชัน:**
    (ตรวจสอบให้แน่ใจว่าเปิด Emulator หรือเสียบสายมือถือแล้ว)
    ```bash
    flutter run
    ```

---

## 👨‍💻 ผู้พัฒนา (Author)

* **GitHub:** [phop01](https://github.com/phop01)

---
<p align="center">
  Made with ❤️ by Flutter Developer
</p>