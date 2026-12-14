# Laporan Praktikum MoneyTrack - Pertemuan 1

## 1. Screenshot 5 Tab Navigasi
- **Home:** ![Home](screenshots/home.png)
- **Transaksi:** ![Transaksi](screenshots/transaksi.png)
- **Anggaran:** ![Anggaran](screenshots/anggaran.png)
- **Laporan:** ![Laporan](screenshots/laporan.png)
- **Profil:** ![Profil](screenshots/profil.png)

## 2. Screenshot DB Smoke Test
![Smoke Test](screenshots/smoke_test.png)

## 3. Mengapa Clean Architecture Memisahkan `domain` dari `presentation`?
Clean Architecture memisahkan layer `domain` dari `presentation` agar aturan bisnis utama aplikasi tidak bergantung pada tampilan antarmuka (UI) maupun framework tertentu seperti Flutter. Layer `domain` hanya berisi kode Dart murni (entity dan business logic), sehingga lebih stabil dan tidak mudah rusak ketika desain layar, widget, atau pustaka navigasi diubah. Selain itu, pemisahan ini membuat kode bisnis jauh lebih mudah diuji menggunakan unit test biasa tanpa perlu menjalankan emulator atau merender UI, yang mempercepat proses pengujian. Pembagian tanggung jawab yang tegas juga memudahkan kolaborasi tim karena pengembang UI dan pengembang logika bisnis dapat bekerja secara paralel tanpa saling mengganggu kode satu sama lain.