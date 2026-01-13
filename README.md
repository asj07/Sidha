# Siddha Diagnostic App

A comprehensive digital diagnostic application for Vatham-Pitham-Kapham (Tri-Humoral Theory) analysis based on Siddha Medicine principles, with AI-assisted Naadi Pariksha (pulse interpretation) capabilities.

## 🎯 Features

### Core Diagnostic System
- **Rule-based Scoring**: Accurate Vatham-Pitham-Kapham analysis using weighted scoring matrix derived from classical Siddha texts
- **Comprehensive Questionnaire**: 10 diagnostic questions covering:
  - Body constitution
  - Pulse characteristics
  - Skin texture & eye features
  - Appetite & digestion
  - Sleep patterns
  - Emotional traits
  - Climate sensitivity
  - Lifestyle habits

### Naadi Pariksha (Pulse Interpretation)
- **Manual Practitioner Input**: Structured pulse analysis interface
- **Rule-based Interpretation**: Classical Siddha Naadi principles
- **AI-Augmentation Architecture**: Future-ready for ML model integration (currently disabled)
- **Explainable AI**: Clear reasoning for all interpretations
- **Practitioner Confirmation**: Human-in-the-loop validation

### Data Storage & Privacy
- **Offline-First Architecture**: All data stored locally using SQLite
- **No Internet Required**: Fully functional without network connection
- **Privacy-Focused**: No cloud sync, no third-party analytics
- **Local Encryption**: Database encryption support (placeholder for future enhancement)

### User Interface
- **Bilingual Support**: English and Tamil (தமிழ்) language toggle
- **Clinical UI**: Clean, medical-grade interface
- **Visual Charts**: Dosha balance visualization (bar charts)
- **Results Dashboard**: Comprehensive diagnostic summary

### Export Capabilities
- **PDF Export**: Professional diagnostic reports
- **CSV Export**: Data export for practitioners
- **History Tracking**: View and manage past diagnostic results

## 🏗️ Architecture

### Tech Stack
- **Framework**: Flutter (Cross-platform: iOS, Android, Web, Desktop)
- **State Management**: Provider
- **Local Database**: SQLite (sqflite)
- **Charts**: fl_chart
- **PDF Generation**: pdf + printing
- **CSV Export**: csv package

### Project Structure
```
lib/
├── models/              # Data models
│   ├── dosha_type.dart
│   ├── dosha_scores.dart
│   ├── diagnostic_question.dart
│   └── diagnostic_result.dart
├── services/            # Business logic
│   ├── diagnostic_service.dart      # Core diagnostic algorithm
│   ├── naadi_service.dart           # Pulse interpretation
│   ├── database_service.dart        # SQLite operations
│   ├── database_helper.dart         # JSON serialization helpers
│   └── export_service.dart          # PDF/CSV export
├── providers/           # State management
│   ├── app_language_provider.dart
│   └── diagnostic_provider.dart
├── screens/             # UI screens
│   ├── welcome_screen.dart
│   ├── diagnostic_flow_screen.dart
│   ├── results_screen.dart
│   └── history_screen.dart
└── utils/
    └── app_localizations.dart       # i18n support
```

## 📋 Setup Instructions

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / Xcode (for mobile development)
- VS Code / Android Studio (IDE)

### Installation

1. **Clone the repository**
   ```bash
   cd siddha_diagnostic_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate JSON serialization code** (optional but recommended)
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```
   Note: The app works without this step using manual JSON helpers, but code generation provides better performance.

4. **Run the app**
   ```bash
   flutter run
   ```

### Platform-Specific Setup

#### Android
- Minimum SDK: 21 (Android 5.0)
- Target SDK: 33+

#### iOS
- Minimum iOS: 12.0
- Swift version: 5.0+

## 🧠 Diagnostic Algorithm

### Scoring System
The diagnostic system uses a weighted scoring matrix where each answer option contributes points to Vatham, Pitham, and Kapham scores:

- **Total Score Calculation**: Sum of all weighted points per dosha
- **Normalization**: Scores normalized to 0-100% scale
- **Classification**:
  - Normal: Max score < 45%
  - Mild Imbalance: Max score 45-54%
  - Moderate Imbalance: Max score 55-69%
  - Severe Imbalance: Max score ≥ 70%

### Dominant Dosha Determination
- Primary dosha: Highest normalized score
- Secondary dosha: Second-highest normalized score
- Balanced: All scores within 5% of each other

## 🔬 Naadi Pariksha (Pulse Interpretation)

### Pulse Characteristics Analyzed
1. **Speed**: Slow / Medium / Fast
2. **Rhythm**: Regular / Irregular / Bounding
3. **Tension**: Soft / Moderate / Hard
4. **Temperature**: Cool / Warm / Hot
5. **Wave Pattern** (optional): Snake-like / Frog-like / Swan-like
6. **Dominant Finger** (optional): Index / Middle / Ring

### Rule Matrix
Based on classical Siddha texts:
- **Fast + Irregular → Vatham**
- **Medium + Bounding → Pitham**
- **Slow + Regular → Kapham**
- **Hot temperature → Pitham**
- **Cool temperature → Vatham/Kapham**

### AI Augmentation (Future)
- Feature flag: `aiEnabled = false` (default)
- Architecture ready for ML model integration
- Explainable AI layer ensures transparency
- Practitioner confirmation required

## 💾 Database Schema

### diagnostic_results
- `id` (TEXT PRIMARY KEY)
- `timestamp` (INTEGER)
- `scores_json` (TEXT)
- `dominant_dosha` (TEXT)
- `secondary_dosha` (TEXT)
- `imbalance_level` (TEXT)
- `selected_answers_json` (TEXT)
- `notes` (TEXT)
- `naadi_data_json` (TEXT)
- `encrypted` (INTEGER)

### naadi_records
- `id` (TEXT PRIMARY KEY)
- `result_id` (TEXT FOREIGN KEY)
- `pulse_data_json` (TEXT)
- `ai_suggested_scores_json` (TEXT)
- `practitioner_confirmed` (INTEGER)
- `practitioner_notes` (TEXT)
- `timestamp` (INTEGER)

## 📱 Usage

### Starting a Diagnosis
1. Launch the app
2. Read and acknowledge the disclaimer
3. Tap "Start Diagnosis"
4. Answer all 10 diagnostic questions
5. Review results

### Viewing History
- Access past diagnostic results from the History screen
- View detailed scores and timestamps
- Export results as PDF or CSV
- Delete old results if needed

### Pulse Analysis (Naadi)
- Available in practitioner mode (future feature)
- Manual input of pulse characteristics
- AI-suggested interpretation (rule-based)
- Practitioner confirmation required

## 🔐 Privacy & Compliance

### Privacy Features
- **No Data Transmission**: All data stays on device
- **No Analytics**: No third-party tracking
- **Local Storage Only**: SQLite database on device
- **Optional Encryption**: Database encryption support (placeholder)

### Medical Disclaimer
> "This tool supports Siddha assessment and does not replace a licensed physician."

The app is designed for:
- Educational purposes
- Clinical decision support (not autonomous diagnosis)
- Research and academic use
- AYUSH practitioners as an assistive tool

## 🚀 Future Enhancements

### Planned Features
- [ ] Practitioner mode with authentication
- [ ] Patient history comparison
- [ ] Dosha trend analysis over time
- [ ] Printable Siddha diagnostic sheet
- [ ] ML model integration for pulse analysis
- [ ] Sensor integration for automated pulse reading
- [ ] Multi-visit tracking
- [ ] Anonymized research data export

### Research Integration
- Academic dataset export (anonymized)
- Research annotation mode
- Statistical analysis tools
- AYUSH compliance features

## 📄 License

This project is intended for research and educational purposes. Please ensure compliance with local medical device regulations before clinical deployment.

## 🤝 Contributing

This is a research-grade application. Contributions should:
- Maintain accuracy to classical Siddha texts
- Preserve privacy-first architecture
- Include proper documentation
- Follow Flutter best practices

## 📚 References

- Classical Siddha Medicine texts
- AYUSH guidelines
- Tri-Humoral Theory (Vatham-Pitham-Kapham)
- Naadi Pariksha principles

## 🐛 Troubleshooting

### JSON Serialization Errors
If you encounter JSON serialization errors, run:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Database Errors
- Clear app data and reinstall
- Check SQLite version compatibility
- Verify database path permissions

### Build Issues
- Ensure Flutter SDK is up to date: `flutter upgrade`
- Clean build: `flutter clean && flutter pub get`
- Check platform-specific requirements

## 📞 Support

For issues, questions, or contributions related to:
- **Medical Accuracy**: Consult Siddha medicine experts
- **Technical Issues**: Check Flutter documentation
- **Research Use**: Review AYUSH guidelines

---

**Version**: 1.0.0  
**Last Updated**: 2024  
**Platform**: Flutter (iOS, Android, Web, Desktop)
"# Sidha" 
"# Sidha" 
"# Sidha" 
"# Sidha" 
