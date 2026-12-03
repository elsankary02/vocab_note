
<div align="center">

# 📚 VocabNote

**A Personal Vocabulary Organizer Built with Flutter**

Save, organize, and manage your vocabulary in one place. Add new words, keep their translations, and write example sentences — all stored locally on your device.

![Flutter](https://img.shields.io/badge/Flutter-Dart%20SDK%20%5E3.12.2-02569B?logo=flutter&logoColor=white)
![State Management](https://img.shields.io/badge/State%20Management-Cubit-blue)
![Local Storage](https://img.shields.io/badge/Local%20Storage-Hive-orange)
![Localization](https://img.shields.io/badge/Localization-Arabic%20%7C%20English-green)

</div>

---

## 📱 App Showcase

<div align="center">

![VocabNote App Showcase](assets/images/vocabnote-showcase.png)

</div>

## ✨ Features

- **Vocabulary Management:** Add and delete vocabulary entries.
- **Translations:** Add and remove multiple related words (translations) for each vocabulary entry.
- **Usage Examples:** Save multiple example sentences for every word.
- **Flexible Sorting:** Organize words by insertion order or word length.
- **Ascending & Descending Order:** Choose the sorting direction.
- **Offline Storage:** Store vocabulary data locally using Hive.
- **Light & Dark Themes:** Automatically follow the device's system theme.
- **Multi-Language Support:** Switch between Arabic and English.
- **RTL Support:** Support right-to-left layouts for Arabic.
- **Empty States:** Helpful interface when the vocabulary list is empty.

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Flutter & Dart | App development |
| Flutter Bloc / Cubit | State management |
| Hive | Local NoSQL storage |
| Hive Flutter | Hive integration with Flutter |
| GoRouter | Navigation and routing |
| Easy Localization | Arabic and English localization |
| Flutter SVG | SVG asset rendering |
| Lottie | Animations |
| Flutter Native Splash | Native splash screen |
| Flutter Launcher Icons | App launcher icons |

## 🏗️ Project Structure

The project uses a feature-oriented structure, separating UI, state management, local data handling, and shared components.

```text
lib/
├── app/
│   └── app.dart
│
├── core/
│   ├── components/
│   ├── enums/
│   ├── functions/
│   ├── router/
│   ├── theme/
│   └── utils/
│
├── features/
│   ├── home/
│   │   ├── data/
│   │   │   └── model/
│   │   ├── logic/
│   │   │   ├── read_cubit/
│   │   │   └── write_cubit/
│   │   └── ui/
│   │       ├── home/
│   │       └── word_details/
│   │
│   └── splash/
│
└── main.dart
```

## 💾 Local Data Management

VocabNote uses **Hive** to persist vocabulary data locally.

Each word entry contains:

- Word text
- A list of translations
- A list of usage examples
- Its position index in the stored list

The application uses separate Cubits to manage reading and writing operations:

- `ReadDataCubit`: Retrieves vocabulary entries and applies sorting.
- `WriteDataCubit`: Adds and deletes words, translations, and examples.

## 🌍 Localization & Themes

- Supported languages: English and Arabic.
- Localization powered by `easy_localization`.
- Arabic right-to-left layout support.
- Light and dark themes.
- Theme mode follows the device system settings.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK `^3.12.2`
- Android Studio or VS Code

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/elsankary02/vocab_note.git
   ```

2. Navigate to the project directory:

   ```bash
   cd vocab_note
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## 👨‍💻 Developer

**Mohamed Ibrahim**

Flutter Developer

- GitHub: [@elsankary02](https://github.com/elsankary02)

---

<div align="center">

**Built with Flutter 💙**

</div>
