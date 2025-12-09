# SnaptoCode 📸➡️💻

Transform UI screenshots into production-ready code with the power of AI. SnaptoCode uses Google's Gemini AI to analyze your UI designs and generate clean, framework-specific code instantly.

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![Flutter](https://img.shields.io/badge/Flutter-3.10.3+-02569B?logo=flutter)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## ✨ Features

- 🎯 **AI-Powered Generation**: Leverages Google Gemini AI to convert UI screenshots into code
- 🎨 **Multiple Frameworks**: Support for Flutter, React, React Native, Angular, Vue, and HTML/CSS
- 💅 **Styling Libraries**: Choose from Material UI, Bootstrap, Tailwind CSS, Chakra UI, and Ant Design
- 🎭 **Icon Sets**: Support for Material Icons, Font Awesome, Ion Icons, Feather Icons, and Hero Icons
- 🌓 **Dark Mode**: Beautiful light, dark, and system-adaptive themes
- 💾 **Auto-Save**: Automatically saves generated code with organized folder structure
- 📱 **Offline Access**: View previously generated code without internet connection
- 🔍 **Syntax Highlighting**: Code preview with beautiful syntax highlighting
- 📋 **Easy Export**: One-tap copy to clipboard functionality
- 🎨 **Smart Organization**: Files organized by generated title for easy navigation

## 📸 Screenshots

<div align="center">
  <img src="assets/images/onboarding.png" alt="Onboarding" width="175"/>
  <img src="assets/images/theme.png" alt="Theme Selection" width="175"/>
  <img src="assets/images/api_key.png" alt="API Key Setup" width="175"/>
</div>

<div align="center">
  <img src="assets/images/home.png" alt="Home Screen" width="175"/>
  <img src="assets/images/generate.png" alt="Generate Code" width="175"/>
  <img src="assets/images/generating.png" alt="Generating Code" width="175"/>
  <img src="assets/images/result.png" alt="Result Page" width="175"/>
  <img src="assets/images/settings.png" alt="Settings Page" width="175"/>
</div>

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.10.3 or higher
- Dart SDK
- Android Studio / VS Code
- A Google Gemini API key ([Get one here](https://aistudio.google.com/apikey))

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/iamthetwodigiter/SnaptoCode.git
   cd SnaptoCode
   ```

2. **Install dependencies**
   ```bash
   flutter pub get --no-example
   ```

3. **Generate required files**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🔑 API Key Setup

On first launch, the app will guide you through an onboarding process where you'll:

1. Choose your preferred theme (Light/Dark/System)
2. Enter your Google Gemini API key
3. Start generating code!

### Getting Your API Key

1. Visit [Google AI Studio](https://aistudio.google.com/apikey)
2. Sign in with your Google account
3. Click "Create API Key"
4. Copy the generated key
5. Paste it in the SnaptoCode onboarding screen

**Note**: Your API key is stored locally on your device and is never shared.

## 📖 How to Use

1. **Launch the app** and complete onboarding
2. **Tap the + button** on the home screen
3. **Select an image** from your gallery or camera
4. **Choose your preferences**:
   - Framework (Flutter, React, etc.)
   - Styling library
   - Icon set
   - Model type (Pro/Flash)
5. **Tap Generate** and wait for the AI to work its magic
6. **View your code** with syntax highlighting
7. **Copy or save** the generated code

## 🗂️ Project Structure

```
snaptocode/
├── android/
├── lib/
│   ├── core/
│   │   ├── constants/      # App constants and enums
│   │   ├── theme/          # Theme configuration
│   │   └── utils/          # Utility functions
│   ├── model/              # Data models (Hive)
│   ├── providers/          # Riverpod providers
│   ├── services/           # API services
│   └── view/
│       ├── widgets/        # Reusable widgets
│       ├── home_page.dart
│       ├── config_page.dart
│       ├── result_page.dart
│       ├── settings_page.dart
│       └── onboarding_page.dart
└── pubspec.yaml
```

## 📦 Generated Files Structure

All generated code is saved in your device storage:

```
/storage/emulated/0/SnaptoCode/
├── Login Screen/
│   ├── screenshot.jpg
│   └── code.md
├── User Profile Card/
│   ├── screenshot.jpg
│   └── code.md
└── Shopping Cart/
    ├── screenshot.jpg
    └── code.md
```

Each project folder contains:
- **screenshot.jpg**: Original UI screenshot
- **code.md**: Generated code with metadata (framework, styling, icons, creation date)

## 🛠️ Built With

- **[Flutter](https://flutter.dev/)** - UI framework
- **[Riverpod](https://riverpod.dev/)** - State management
- **[Hive](https://docs.hivedb.dev/)** - Local database
- **[Google Generative AI](https://ai.google.dev/)** - AI code generation
- **[Flutter Highlight](https://pub.dev/packages/flutter_highlight)** - Syntax highlighting
- **[Image Picker](https://pub.dev/packages/image_picker)** - Image selection
- **[Connectivity Plus](https://pub.dev/packages/connectivity_plus)** - Network status

## 📱 Supported Platforms

- ✅ Android
- ⬜ iOS (in future, maybe)
- ⬜ Web (in future, maybe)
- ⬜ Desktop (in future, maybe)

## 🔒 Privacy & Security

- **Local Storage**: All API keys and generated code are stored locally on your device
- **No Data Collection**: We don't collect or share any user data
- **Secure API Calls**: Direct communication with Google's Gemini API
- **Offline Mode**: View previously generated code without internet

## ⚙️ Configuration

### Supported Frameworks

| Framework | Language | File Extension |
|-----------|----------|----------------|
| Flutter | Dart | .dart |
| React | JSX | .jsx |
| React Native | JSX | .jsx |
| Angular | TypeScript | .ts |
| Vue | Vue | .vue |
| HTML/CSS | HTML | .html |

### Styling Libraries

- Material UI
- Bootstrap
- Tailwind CSS
- Chakra UI
- Ant Design

### Icon Sets

- Material Icons
- Font Awesome
- Ion Icons
- Feather Icons
- Hero Icons

## 🐛 Known Issues

- Syntax highlighting may not work for all languages
- Large images may take longer to process
- Limited to Gemini's free tier quota (15 requests/minute, 1500/day)

## 🚧 Roadmap

- [ ] Web and Desktop support
- [ ] Code editing capabilities
- [ ] Multiple language support
- [ ] Export to project templates
- [ ] Code quality analysis
- [ ] Team collaboration features
- [ ] Custom prompt templates

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Developer

**thetwodigiter**
- GitHub: [@iamthetwodigiter](https://github.com/iamthetwodigiter)

## 🙏 Acknowledgments

- Google Gemini AI for the powerful code generation API
- Flutter team for the amazing framework
- All open-source contributors whose packages made this possible

## ⭐ Show Your Support

Give a ⭐️ if this project helped you!

---

**Made with ❤️ using Flutter**