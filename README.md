# NDOT DELTA — Flutter Android

Versi awal: 1.0.0

Aplikasi mandiri untuk dashboard, mengelola catatan script, dan menulis kode Lua sebagai teks. Aplikasi ini **tidak** menginjeksi atau mengeksekusi kode ke Roblox, tidak memodifikasi client/game, dan tidak melewati sistem keamanan Roblox.

## Persyaratan
- Flutter SDK (stable)
- Android Studio atau Android SDK
- USB debugging jika menguji di perangkat Android

## Menjalankan
Dari folder proyek:

```bash
flutter doctor
flutter pub get
flutter run
```

## Membuat APK debug
```bash
flutter build apk --debug
```
Hasil biasanya berada di:
`build/app/outputs/flutter-apk/app-debug.apk`

## Membuat APK release
```bash
flutter build apk --release
```

## Catatan versi 1.0
- Dashboard NDOT DELTA
- Script Library (contoh data masih sementara dan belum tersimpan permanen)
- Lua scratchpad (editor teks; tombol simpan belum menyimpan ke penyimpanan perangkat)
- Settings / informasi aplikasi

## Langkah berikutnya
Tambahkan penyimpanan lokal permanen, impor/ekspor file `.lua` dan pencarian library.
