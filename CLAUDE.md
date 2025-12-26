# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Chronognosis is a machine learning-based diagnostic tool for predicting neuropathology in patients with parkinsonism using chronological clinical presentations. It achieves 0.83 AUROC for predicting 9 diagnostic categories and is based on neuropathology-confirmed data from 949 patients at Mayo Clinic Brain Bank.

The project consists of:
1. **Core Python Algorithm**: CatBoost-based prediction engine with SHAP interpretability
2. **iOS App Prototype**: SwiftUI-based mobile interface for clinical screening
3. **Pre-trained Models**: 10 CatBoost models for 1-10 year predictions
4. **Sample Data**: Excel files with clinical symptom timing data

## Core Architecture

### Main Algorithm (`chronognosis/chronognosis.py`)
- **Entry Point**: `main(root, input_path, yr_th)` function
- **Input Format**: Excel files with `index` column (symptom names) and `onset` column (years from disease onset)
- **Encoding**: Present=onset_years, Absent=100, Unevaluated=50
- **Output**: HTML reports with SHAP force plots and probability scores for 9 diagnoses
- **Diagnoses**: LBD, LBD-AD, PSP, PSP-AD, PSP-LBD, MSA, CBD, AD, FTLD

### Key Data Structures
- `dx_list`: Fixed order of 9 diagnostic categories 
- `rename_dict`: Maps internal symptom names to display names (197+ symptoms)
- Uses CatBoost models from `weights/catboost_model_{1-10}_yr.cbm`

### iOS App (`ChronognosisApp/`)
- **Architecture**: SwiftUI with MVVM pattern
- **Models**: `Symptom.swift` (data model), `DiagnosticEngine.swift` (prediction logic)
- **Views**: Tab-based interface (Patient Info, Symptoms, Results)
- **Engine**: Simplified pattern recognition algorithm (not the full CatBoost model)

## Common Commands

### Python Environment Setup
```bash
# Install dependencies
pip install -e .

# Or install directly from requirements
pip install pandas==1.5.3 catboost==1.1.1 shap==0.46.0
```

### Running Predictions
```python
import chronognosis

# Basic usage
root = '.'
input_path = './data/PSP.xlsx'  # Patient data file
yr_th = 3  # Years threshold for model selection
chronognosis.main(root, input_path, yr_th)
```

### iOS App Development
```bash
# Build and run (requires Xcode)
cd ChronognosisApp
xcodebuild -project ChronognosisApp.xcodeproj -scheme ChronognosisApp -destination 'platform=iOS Simulator,name=iPhone 15' build

# Or open in Xcode
open ChronognosisApp.xcodeproj
```

## Key Implementation Details

### Data Processing Pipeline
1. Load Excel file with `pd.read_excel(input_path, index_col='index')`
2. Map symptom names using `rename_dict` for display
3. Create `X_case` DataFrame with onset timing values
4. Apply `fillna(50)` for missing values before prediction
5. Generate SHAP values for interpretability

### Model Loading Pattern
```python
weight_path = f'{root}/weights/catboost_model_{yr_th}_yr.cbm'
model_loaded = CatBoostClassifier(iterations=1000, learning_rate=0.1, depth=6, verbose=False)
model_loaded.load_model(weight_path)
```

### Output Generation
- Results saved to `{root}/results/{filename}/` directory
- HTML files named as `Prob_{probability}__{diagnosis}.html`
- Uses SHAP force plots for feature importance visualization

### iOS Diagnostic Engine
- Simplified rule-based scoring (not CatBoost)
- Calculates individual probabilities for each diagnosis
- Normalizes and ranks results
- Includes proper medical disclaimers

## File Structure Context

- `weights/`: Contains 10 pre-trained CatBoost models (1-10 years)
- `data/`: Sample patient Excel files (PSP.xlsx, LBD_AD.xlsx)  
- `results/`: Generated HTML reports with SHAP visualizations
- `past/`: Historical versions and development files
- `ChronognosisApp/`: Complete iOS application prototype

## Data Format Requirements

Input Excel files must have:
- `index` column with exact symptom names from `rename_dict` keys
- `onset` column with numeric values (years from disease onset)
- Special encoding: 100=absent, 50=unevaluated, 0-10=onset_years

## Important Notes

- **Research Use Only**: All implementations include appropriate disclaimers
- **Fixed Symptom Set**: The 197 clinical features are hardcoded in `rename_dict`
- **Model Versioning**: Different models for 1-10 year prediction windows
- **Memory Management**: SHAP operations can be memory-intensive for large datasets
- **iOS Limitation**: Mobile app uses simplified scoring, not the full CatBoost model

## Debugging Tips

When prediction fails, check:
1. Excel file format matches expected structure
2. Symptom names in `index` column match `rename_dict` keys
3. Model files exist in `weights/` directory
4. Input values are properly encoded (100/50/numeric)
5. SHAP library compatibility with current CatBoost version