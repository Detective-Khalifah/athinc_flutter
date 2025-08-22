# AThinC - Academy Thinker Connect

A Flutter mobile application designed to help Nigerian high-school and university students map majors to careers, discover internships/SIWES opportunities, pivot careers, and track learning progress. Built for the WeMakeDevs.org AgentHack 2025 hackathon.

## 🎯 Project Overview

AThinC (Academy Thinker Connect) is an AI-powered career guidance platform that helps students:
- **Discover Career Paths**: Explore various career options based on their major
- **AI-Powered Guidance**: Chat with Portia, our AI mascot for personalized advice
- **Career Pivoting**: Plan transitions between different career paths
- **Opportunity Discovery**: Find internships, SIWES placements, and job opportunities
- **Progress Tracking**: Monitor learning progress and earn badges

## 🚀 Features

### Core Features
- **🤖 AI Chat Interface**: Interactive chat with Portia AI for career guidance
- **📊 Career Mapping**: Visual career paths with required skills and courses
- **🔄 Career Pivot**: Generate personalized transition plans
- **📱 Modern UI**: Clean, intuitive interface with Material 3 design
- **🔥 Real-time Updates**: Live progress tracking and notifications
- **📚 Course Recommendations**: Curated learning resources
- **🏆 Achievement System**: Badges and streaks for motivation

### Technical Features
- **🔐 Firebase Authentication**: Secure email and Google sign-in
- **☁️ Cloud Firestore**: Real-time database for user data
- **📱 Cross-platform**: iOS, Android, and Web support
- **⚡ Offline Support**: Works without internet connection
- **🎨 Customizable Theme**: Light/dark mode support

## 🛠 Tech Stack

### Frontend
- **Flutter 3.x**: Cross-platform UI framework
- **Dart**: Programming language
- **Riverpod**: State management
- **GoRouter**: Navigation and routing
- **Material 3**: Design system

### Backend
- **Firebase Auth**: User authentication
- **Cloud Firestore**: NoSQL database
- **Firebase Cloud Messaging**: Push notifications
- **Python Portia SDK**: AI agent backend

### Development Tools
- **VS Code/Cursor**: IDE
- **Flutter CLI**: Development tools
- **Build Runner**: Code generation
- **Riverpod Generator**: State management code generation

## 📱 Screenshots

*[Screenshots will be added here]*

## 🏗 Project Structure

```
lib/
├── core/
│   ├── constants/          # App constants and configuration
│   ├── models/            # Data models
│   ├── providers/         # Riverpod providers
│   ├── services/          # API and business logic services
│   └── theme/             # App theming
├── features/
│   ├── auth/              # Authentication feature
│   ├── chat/              # Chat with Portia AI
│   ├── explore/           # Career exploration
│   ├── home/              # Dashboard and progress
│   └── profile/           # User profile and settings
└── main.dart              # App entry point
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.9.0 or higher)
- Dart SDK (3.9.0 or higher)
- Android Studio / VS Code
- Firebase project setup
- Python environment (for Portia service)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/athinc_flutter.git
   cd athinc_flutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a Firebase project
   - Add Android and iOS apps
   - Download and add configuration files:
     - `android/app/google-services.json` (Android)
     - `ios/Runner/GoogleService-Info.plist` (iOS)

4. **Set up environment variables**
   ```bash
   # Create .env file
   cp .env.example .env
   # Edit .env with your Firebase configuration
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

### Portia Service Setup

1. **Navigate to Portia service directory**
   ```bash
   cd portia-service
   ```

2. **Install Python dependencies**
   ```bash
   pip install -r requirements.txt
   ```

3. **Set environment variables**
   ```bash
   export PORTIA_API_KEY=your_api_key
   export FIREBASE_PROJECT_ID=your_project_id
   ```

4. **Run the service**
   ```bash
   python main.py
   ```

## 📊 Firestore Schema

### Collections

#### Users
```json
{
  "displayName": "string",
  "email": "string",
  "institution": "string",
  "major": "string",
  "interests": ["string"],
  "graduationYear": "number",
  "createdAt": "timestamp",
  "lastActive": "timestamp"
}
```

#### Chat Messages
```json
{
  "uid": "string",
  "role": "user|assistant",
  "text": "string",
  "createdAt": "timestamp",
  "source": "portia|curated|fallback",
  "metadata": "object"
}
```

#### Career Paths
```json
{
  "title": "string",
  "description": "string",
  "typicalRoles": ["string"],
  "requiredSkills": ["string"],
  "recommendedCourses": ["object"]
}
```

## 🎯 Usage Guide

### For Students

1. **Sign Up/Login**: Create an account or sign in with Google
2. **Complete Profile**: Add your major, interests, and institution
3. **Chat with Portia**: Ask questions about careers and get personalized advice
4. **Explore Careers**: Browse different career paths and requirements
5. **Track Progress**: Monitor your learning journey and earn badges
6. **Find Opportunities**: Discover internships and job opportunities

### For Developers

1. **State Management**: Use Riverpod providers for state management
2. **Navigation**: Use GoRouter for type-safe navigation
3. **API Integration**: Services handle backend communication
4. **UI Components**: Reusable widgets in each feature's presentation layer

## 🔧 Development

### Code Generation
```bash
# Generate Riverpod providers
flutter packages pub run build_runner build

# Watch for changes
flutter packages pub run build_runner watch
```

### Testing
```bash
# Run unit tests
flutter test

# Run widget tests
flutter test test/widget_test.dart
```

### Building
```bash
# Android APK
flutter build apk

# iOS
flutter build ios

# Web
flutter build web
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **WeMakeDevs.org**: For organizing AgentHack 2025
- **Flutter Team**: For the amazing framework
- **Firebase Team**: For the backend services
- **Portia Team**: For the AI agent SDK

## 📞 Support

- **Email**: support@athinc.com
- **Discord**: [AThinC Community](https://discord.gg/athinc)
- **Documentation**: [docs.athinc.com](https://docs.athinc.com)

## 🔄 Version History

See [CHANGES.md](CHANGES.md) for detailed version history and feature updates.

---

**Built with ❤️ for Nigerian students during AgentHack 2025**
