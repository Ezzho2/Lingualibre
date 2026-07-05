# 🌍 LinguaLibre - Özgürce Dil Öğren

**Sınırları aş, dili keşfet, dünyayı özgürce gez.**

## 📱 Proje Hakkında

LinguaLibre, dil öğrenmeyi gerçek hayat senaryolarına bağlayan ve özgürlük konseptine dayanan bir mobil uygulamadır. Üç farklı ruh (Gezgin, Köprü, Özgür Zihin) ile kişiselleştirilmiş öğrenme yolculuğu sunar.

### ✨ Üç Ruh

1. **🎒 Gezgin** - Sokakta hayatta kal, sırt çantanı al, lokal kafelerde otur
2. **🤝 Köprü** - İnsanlara bağlan, arkadaş edin, duyguları paylaş
3. **🧠 Özgür Zihin** - Bilimi keşfet, gramerini anla, uzmanlaş

## 🏗️ Teknoloji Stack'i

- **Framework**: Flutter 3.0+
- **Dil**: Dart
- **State Management**: Flutter Riverpod
- **UI**: Material Design 3
- **Ses**: flutter_tts, speech_to_text
- **Depolama**: SharedPreferences
- **Font**: Google Fonts (Poppins, Roboto Mono)

## 📂 Proje Yapısı

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_routes.dart
│   │   └── app_text_styles.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
├── models/
├── services/
├── providers/
├── screens/
│   ├── splash/
│   ├── auth/
│   ├── onboarding/
│   ├── home/
│   └── lesson/
├── widgets/
│   ├── buttons/
│   └── cards/
└── main.dart

assets/
├── images/
│   └── flags/
└── audio/
    └── sounds/
```

## 🚀 Başlangıç

### Gereksinimler
- Flutter SDK 3.0+
- Dart 3.0+
- iOS 11.0+ veya Android 5.0+

### Kurulum

**1. Depoyu klonla**
```bash
git clone https://github.com/Ezzho2/Lingualibre.git
cd Lingualibre
```

**2. Bağımlılıkları yükle**
```bash
flutter pub get
```

**3. .env dosyasını ayarla**
```bash
cp .env.example .env
# Sonra .env'ye OpenAI API Key'ini ekle
```

**4. Uygulamayı çalıştır**
```bash
# iOS
flutter run -d iphone

# Android
flutter run -d android

# Web (test amaçlı)
flutter run -d web
```

## 📝 Ekranlar

- **Splash Screen**: Hoş geldin animasyonu
- **Welcome Screen**: Google/Misafir giriş
- **Language Selection**: Dil seçimi
- **Concept Selection**: Ruh seçimi (Gezgin/Köprü/Özgür Zihin)
- **Goal Setting**: Kişisel hedef belirleme
- **Home Screen**: Senaryo haritası
- **Scenario Detail**: Senaryo açıklaması
- **Lesson Intro**: Ders başlangıcı
- **Panic Mode**: Acil durum cümlecikleri

## 🎨 Tasarım

- **Primary Color**: #6366F1 (Indigo)
- **Secondary Color**: #8B5CF6 (Purple)
- **Accent Color**: #EC4899 (Pink)
- **Font**: Poppins (başlıklar), Roboto Mono (fonetik)

## 🔐 Güvenlik

- API anahtarları `.env` dosyasında saklanır
- `.env` dosyası `.gitignore`'a eklenir
- Kullanıcı verileri cihazda depolanır

## 📦 Bağımlılıklar

- `google_fonts`: Modern fontlar
- `flutter_riverpod`: State management
- `http`: API istekleri
- `speech_to_text`: Ses tanıma
- `flutter_tts`: Metin okuma
- `shared_preferences`: Lokal depolama
- `intl`: Uluslararasılaştırma
- `uuid`: Benzersiz ID'ler
- `flutter_dotenv`: Environment değişkenleri

## 🐛 Hata Bildirimi

Bug buldunuz mu? Lütfen [Issues](https://github.com/Ezzho2/Lingualibre/issues) sekmesinde bir issue oluşturun.

## 📄 Lisans

MIT License - Detaylar için [LICENSE](LICENSE) dosyasına bakın.

## 👨‍💻 Geliştirici

**Ezzho2** - [GitHub Profili](https://github.com/Ezzho2)

---

**Dili öğren, dünyayı keşfet, özgürce yolculu k yap!** 🌍✈️
