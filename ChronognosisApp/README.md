# Chronognosis iOS App

A SwiftUI-based iOS application for predicting differential diagnoses in parkinsonism using chronological clinical presentations.

## Features

### 📱 Three-Tab Interface
- **Patient Info**: Age at onset, sex, and family history
- **Symptoms**: Comprehensive symptom assessment with onset timing
- **Results**: Diagnostic predictions with probabilities

### 🧠 Diagnostic Capabilities
- Predicts 9 neuropathological diagnoses:
  - LBD (Lewy Body Disease)
  - LBD-AD (LBD with Alzheimer's Co-pathology)
  - PSP (Progressive Supranuclear Palsy)
  - PSP-AD, PSP-LBD (Mixed pathologies)
  - MSA (Multiple System Atrophy)
  - CBD (Corticobasal Degeneration)
  - AD (Alzheimer's Disease)
  - FTLD (Frontotemporal Lobar Degeneration)

### 🔍 Symptom Assessment
- **30+ Key Symptoms** organized by category:
  - Motor Symptoms (tremor, rigidity, bradykinesia)
  - Cognitive Symptoms (memory loss, disorientation)
  - Behavioral/Psychiatric (hallucinations, personality changes)
  - Autonomic Dysfunction (urinary issues, orthostatic hypotension)
  - Eye Movement Disorders (gaze palsy, saccade abnormalities)
  - Speech/Language (dysarthria, aphasia)
  - Other (RBD, hyposmia)

- **Timing Precision**: Specify symptom onset from 0-10 years
- **Search & Filter**: Find symptoms quickly by category or name
- **Visual Feedback**: Color-coded categories and progress indicators

### 📊 Results Display
- **Top Diagnosis Highlight**: Most likely diagnosis with detailed info
- **Probability Rankings**: All diagnoses sorted by likelihood
- **Visual Indicators**: Progress bars and circular probability displays
- **Detailed Information**: Clinical features and descriptions for each diagnosis
- **Research Disclaimer**: Clear indication this is for research use only

## Technical Architecture

### Models
- **Symptom.swift**: Core symptom data model with categories and onset timing
- **DiagnosticEngine.swift**: Prediction logic based on symptom patterns and demographics

### Views
- **ContentView.swift**: Main tab navigation controller
- **PatientInfoView.swift**: Patient demographics input
- **SymptomsView.swift**: Comprehensive symptom assessment interface
- **ResultsView.swift**: Diagnostic results with detailed probability display

### Key Features
- **SwiftUI Interface**: Modern, responsive UI design
- **Real-time Updates**: Immediate feedback as symptoms are selected
- **Accessible Design**: Clear typography, color coding, and intuitive navigation
- **iPad Support**: Optimized for both iPhone and iPad

## Installation & Setup

1. **Requirements**:
   - Xcode 15.0+
   - iOS 15.0+ deployment target
   - Swift 5.0+

2. **Build**:
   ```bash
   cd ChronognosisApp
   xcodebuild -project ChronognosisApp.xcodeproj -scheme ChronognosisApp -destination 'platform=iOS Simulator,name=iPhone 15' build
   ```

3. **Run**:
   - Open `ChronognosisApp.xcodeproj` in Xcode
   - Select target device/simulator
   - Press ⌘+R to build and run

## Usage Workflow

1. **Patient Information**:
   - Set age at symptom onset (30-90 years)
   - Select patient sex
   - Indicate family history of neurodegenerative disease

2. **Symptom Assessment**:
   - Browse symptoms by category or search
   - Tap symptoms to mark as present
   - Set precise onset timing for each symptom
   - Use visual indicators to track progress

3. **Analysis & Results**:
   - Tap "Run Analysis" to generate predictions
   - Review probability rankings
   - Explore detailed diagnosis information
   - Understand key clinical features for each condition

## Algorithm Logic

The diagnostic engine uses simplified pattern recognition based on:

### Key Predictive Factors
- **Age at Onset**: Different conditions have characteristic age patterns
- **Symptom Combinations**: Disease-specific symptom clusters
- **Timing Patterns**: Early vs. late symptom appearance

### Scoring System
- **PSP**: Emphasizes eye movement restrictions, early falls, axial rigidity
- **LBD**: Focuses on classic triad (tremor, rigidity, bradykinesia) + RBD
- **MSA**: Prioritizes autonomic dysfunction, especially urinary symptoms
- **CBD**: Considers asymmetric rigidity and motor symptoms
- **AD/FTLD**: Emphasizes cognitive and behavioral symptoms

### Mixed Pathologies
- **Co-pathology Detection**: Identifies combinations like LBD-AD, PSP-AD
- **Weighted Scoring**: Adjusts probabilities for mixed conditions

## Important Disclaimers

⚠️ **For Research and Educational Use Only**
- Not approved for clinical diagnosis
- Results should not guide medical decisions
- Always consult qualified healthcare professionals
- Simplified algorithm compared to full research model

## Future Enhancements

- [ ] Integration with actual CatBoost model from research
- [ ] SHAP value visualization for interpretability
- [ ] Patient data export capabilities
- [ ] Longitudinal tracking across visits
- [ ] Integration with electronic health records
- [ ] Biomarker integration recommendations

## License

This prototype is part of the Chronognosis research project and follows the same MIT License as the main repository.

## Contact

For questions about the iOS app implementation or suggestions for improvements, please open an issue in the main Chronognosis repository.