# 🎓 CendekiaGo — Flutter Prototype

Platform pendidikan digital untuk siswa Indonesia wilayah 3T.

## 📱 Fitur yang Dibuat

| Screen | Status |
|--------|--------|
| Splash Screen | ✅ Animasi bintang + logo glow |
| Home Dashboard | ✅ Profil, progress, mata pelajaran |
| AI Tutor Chat | ✅ Chat UI dengan animasi typing |
| Offline Learning | ✅ Download modul + storage tracker |
| Video Learning | ✅ Player + mode hemat kuota |
| Interactive Quiz | ✅ Multiple choice + timer + skor |
| Forum Pelajar | ✅ Thread diskusi + badge guru |
| Kurikulum Nasional | ✅ Grid mata pelajaran + progress |

## 🚀 Cara Menjalankan

### Prasyarat
- Flutter SDK ≥ 3.0.0 ([install](https://flutter.dev/docs/get-started/install))
- Android Studio / VS Code
- Emulator Android atau HP fisik (USB debugging aktif)

### Langkah

```bash
# 1. Masuk ke folder project
cd cendekiago

# 2. Install dependencies
flutter pub get

# 3. Jalankan di emulator/HP
flutter run

# 4. Build APK untuk demo
flutter build apk --release
# APK ada di: build/app/outputs/flutter-apk/app-release.apk
```

### Deploy sebagai Web (QR Demo)
```bash
flutter build web
# Upload folder build/web ke Firebase Hosting / Netlify
```

## 🎨 Design System

| Token | Nilai |
|-------|-------|
| Background | `#020B18` (dark navy) |
| Primary | `#00E5FF` (neon cyan) |
| Secondary | `#1565FF` (neon blue) |
| Success | `#00FF88` (neon green) |
| Font | Google Fonts: Poppins |

## 📁 Struktur File

```
lib/
├── main.dart              # Entry point + AppColors
├── screens/
│   ├── splash_screen.dart       # Splash animasi
│   ├── home_screen.dart         # Dashboard utama
│   ├── ai_tutor_screen.dart     # Chat AI Tutor
│   ├── offline_screen.dart      # Belajar Offline
│   ├── video_screen.dart        # Video Learning
│   ├── quiz_screen.dart         # Interactive Quiz
│   ├── forum_screen.dart        # Forum Pelajar
│   └── kurikulum_screen.dart    # Kurikulum Nasional
└── widgets/
    └── bottom_nav.dart          # Bottom navigation bar
```

## 💡 Tips Presentasi Lomba

1. **Build APK** → install di HP → demo langsung ke juri
2. **Deploy web** → buat QR code → scan langsung
3. Semua data bersifat **statis/dummy** — fokus ke UI/UX flow
4. Gunakan **hot reload** (`r`) saat demo untuk perubahan cepat

---
Made with ❤️ for Indonesia Emas 2045
