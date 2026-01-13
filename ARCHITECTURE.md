# Architecture Documentation

## System Architecture Overview

The Siddha Diagnostic App follows a clean architecture pattern with clear separation of concerns:

```
┌─────────────────────────────────────────────────────────────┐
│                      UI Layer (Screens)                      │
│  WelcomeScreen | DiagnosticFlowScreen | ResultsScreen       │
└─────────────────────────────────────────────────────────────┘
                            ↕
┌─────────────────────────────────────────────────────────────┐
│                    State Management (Provider)                │
│  DiagnosticProvider | AppLanguageProvider                    │
└─────────────────────────────────────────────────────────────┘
                            ↕
┌─────────────────────────────────────────────────────────────┐
│                    Business Logic (Services)                  │
│  DiagnosticService | NaadiService | ExportService            │
└─────────────────────────────────────────────────────────────┘
                            ↕
┌─────────────────────────────────────────────────────────────┐
│                    Data Layer                                 │
│  DatabaseService | DatabaseHelper | Models                   │
└─────────────────────────────────────────────────────────────┘
```

## Core Components

### 1. Models Layer

#### DoshaType (enum)
- Represents the three doshas: Vatham, Pitham, Kapham
- Includes balanced state
- Provides English and Tamil names

#### DoshaScores (class)
- Stores numerical scores for each dosha
- Calculates normalized scores (0-100%)
- Determines dominant and secondary dosha
- Classifies imbalance level (normal, mild, moderate, severe)

#### DiagnosticQuestion (class)
- Question structure with English and Tamil text
- Multiple choice options with weighted scores
- Categories: body constitution, pulse, skin, etc.

#### DiagnosticResult (class)
- Complete diagnostic outcome
- Includes scores, dominant dosha, imbalance level
- Optional Naadi pulse data
- Timestamp and notes

#### NaadiPulseData (class)
- Pulse characteristics (speed, rhythm, tension, temperature)
- Optional wave patterns and finger positions
- AI-suggested scores (future enhancement)
- Practitioner confirmation

### 2. Services Layer

#### DiagnosticService
**Responsibilities:**
- Provides diagnostic questions
- Calculates Dosha scores from answers
- Generates diagnostic results
- Implements rule-based scoring algorithm

**Key Methods:**
- `getDiagnosticQuestions()`: Returns question set
- `calculateDoshaScores()`: Weighted scoring algorithm
- `generateResult()`: Creates DiagnosticResult object

**Algorithm:**
1. Each question option has DoshaWeights (vatham, pitham, kapham)
2. Sum weights for all selected answers
3. Normalize to 0-100% scale
4. Determine dominant dosha (highest score)
5. Classify imbalance level based on max score

#### NaadiService
**Responsibilities:**
- Pulse interpretation using rule-based matrix
- AI augmentation architecture (future-ready)
- Explainable AI reasoning

**Key Methods:**
- `interpretPulse()`: Rule-based pulse analysis
- `getInterpretationExplanation()`: Explainable AI layer
- `aiAugmentedInterpretation()`: Future ML hook (disabled)

**Rule Matrix:**
- Speed: Fast → Vatham, Medium → Pitham, Slow → Kapham
- Rhythm: Irregular → Vatham, Bounding → Pitham, Regular → Kapham
- Temperature: Cool → Vatham, Hot → Pitham
- Tension: Variable → Vatham, Strong → Pitham, Soft → Kapham

#### DatabaseService
**Responsibilities:**
- SQLite database management
- CRUD operations for diagnostic results
- Offline-first architecture
- Privacy-focused (local storage only)

**Database Schema:**
- `diagnostic_results`: Main results table
- `naadi_records`: Pulse data history
- Indexes for performance

**Key Methods:**
- `saveDiagnosticResult()`: Persist results
- `getAllResults()`: Retrieve history
- `deleteResult()`: Remove records

#### ExportService
**Responsibilities:**
- PDF report generation
- CSV data export
- Professional formatting

### 3. State Management

#### DiagnosticProvider
- Manages diagnostic flow state
- Tracks selected answers
- Stores current result
- Resets state between diagnoses

#### AppLanguageProvider
- Language switching (English/Tamil)
- Locale management
- UI translation

### 4. UI Layer

#### WelcomeScreen
- App introduction
- Disclaimer display
- Navigation to diagnostic flow
- Language toggle

#### DiagnosticFlowScreen
- Step-by-step questionnaire
- Progress indicator
- Answer selection
- Navigation controls

#### ResultsScreen
- Dosha balance charts
- Diagnosis summary
- Detailed scores
- Export options

#### HistoryScreen
- Past results list
- Result details
- Delete functionality
- Date sorting

## Data Flow

### Diagnostic Flow
```
User → WelcomeScreen
  ↓
DiagnosticFlowScreen (Provider tracks answers)
  ↓
DiagnosticService.calculateDoshaScores()
  ↓
DiagnosticService.generateResult()
  ↓
DatabaseService.saveDiagnosticResult()
  ↓
ResultsScreen (display results)
```

### Pulse Analysis Flow (Future)
```
Practitioner → Naadi Input Screen
  ↓
NaadiService.interpretPulse() (rule-based)
  ↓
NaadiService.aiAugmentedInterpretation() (optional, future)
  ↓
Practitioner confirmation
  ↓
Save to DatabaseService
```

## Scoring Algorithm

### Weighted Scoring System
1. **Question Weight Assignment**
   - Each option has DoshaWeights (vatham, pitham, kapham)
   - Weights range from 0.0 to 10.0 (typically 0-9)
   - Higher weight = stronger association with that dosha

2. **Score Calculation**
   ```
   Total_Vatham = Σ(selected_option.vatham_weight)
   Total_Pitham = Σ(selected_option.pitham_weight)
   Total_Kapham = Σ(selected_option.kapham_weight)
   ```

3. **Normalization**
   ```
   Normalized_Vatham = (Total_Vatham / (Total_Vatham + Total_Pitham + Total_Kapham)) × 100
   ```

4. **Classification**
   - Dominant Dosha: Highest normalized score
   - Secondary Dosha: Second highest
   - Imbalance Level:
     - Normal: max < 45%
     - Mild: 45-54%
     - Moderate: 55-69%
     - Severe: ≥70%

## Privacy & Security

### Privacy Features
- **Local Storage Only**: SQLite on device
- **No Network Calls**: Fully offline
- **No Analytics**: Zero tracking
- **Optional Encryption**: Placeholder for future

### Data Encryption (Future)
- Database-level encryption
- AES-256 encryption (planned)
- Key management system

## Future Architecture Enhancements

### AI Integration
- ML model for pulse analysis
- Pattern recognition
- Historical trend analysis
- Feature flag: `aiEnabled`

### Practitioner Mode
- Authentication system
- Patient management
- Multi-visit tracking
- Advanced analytics

### Sensor Integration
- Pulse sensor APIs
- Automated data collection
- Real-time analysis
- Calibration system

## Performance Considerations

### Database Optimization
- Indexed queries
- Batch operations
- Connection pooling
- Efficient JSON serialization

### UI Performance
- Lazy loading for history
- Chart rendering optimization
- Image caching (if added)
- Memory management

## Testing Strategy

### Unit Tests
- Scoring algorithm accuracy
- Database operations
- Service layer logic
- Model serialization

### Integration Tests
- End-to-end diagnostic flow
- Database persistence
- Export functionality
- Language switching

### Medical Validation
- Siddha expert review
- Scoring accuracy verification
- Question validity
- Result interpretation

## Deployment Considerations

### Platform Support
- iOS (12.0+)
- Android (API 21+)
- Web (Progressive Web App)
- Desktop (Windows, macOS, Linux)

### Build Configuration
- Environment-specific settings
- Debug vs Release builds
- Code signing
- App store compliance

### Compliance
- Medical device regulations
- AYUSH guidelines
- Privacy regulations (GDPR, etc.)
- Data protection laws
