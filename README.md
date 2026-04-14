# Chronological Diagnostic Algorithm for Parkinsonism

Chronognosis is a machine learning-based diagnostic tool for predicting neuropathology in patients with parkinsonism using chronological clinical presentations.

## Key Features
![Alt Text](data/graphical_abstract.jpg)
- **Neuropathology-Confirmed**: Trained on 949 patients from Mayo Clinic Brain Bank with confirmed pathology
- **High Accuracy**: Achieves 0.83 AUROC for predicting 9 diagnostic categories at 3 years post-onset
- **Chronological Data**: Incorporates symptom onset timing for enhanced diagnostic accuracy
- **Interpretable Results**: Uses SHAP (Shapley Additive Explanations) to show feature contributions
- **Robust to Missing Data**: Requires only 56 parameters for reliable prediction (AUROC > 0.80)


## Installation

### Option 1: Clone Repository
```bash
git clone https://github.com/onnonuro/chronognosis.git
cd chronognosis
pip install -e .
```
### Option 2: Google Colab (Recommended for Clinicians)
1. Download `tutorial.ipynb` from this repository
2. Upload to your [Google Drive](https://www.google.com/drive/)
3. Open with [Google Colab](https://colab.research.google.com/)
4. Follow the tutorial instructions

## Usage

```python
import chronognosis

# Specify paths
root = '.'  # Path to chronognosis directory
input_path = './data/PSP.xlsx'  # Path to patient data
yr_th = 3  # Years threshold for prediction

# Run prediction
chronognosis.main(root, input_path, yr_th)
```

## Local Bridge Server

This workspace also includes a local HTTP bridge at `bridge_server.py` for TriagePad integration.

### Bridge v2 changes

- Maps incoming human-readable feature names back to Chronognosis raw feature names
- Preserves the original feature order from `rename_dict`
- Returns an explicit version string such as `chronognosis-3yr-local-bridge-v2`
- Returns the full probability distribution in `rawOutput`

This fixes a critical ordering issue where values could be assigned to the wrong feature columns if human-readable names were sorted before model inference.

### Bridge API

Start the server:

```bash
python bridge_server.py
```

Request:

- `POST /predict`
- JSON body:

```json
{
  "rows": [
    {"index": "Age at onset (yr)", "onset": "82"},
    {"index": "Sex (male=1, female=0)", "onset": "0"},
    {"index": "Bradykinesia", "onset": "3"}
  ],
  "yearThreshold": 3
}
```

Response:

```json
{
  "predictedLabel": "PSP",
  "confidence": 0.6375,
  "modelVersion": "chronognosis-3yr-local-bridge-v2",
  "rawOutput": "{\"PSP\": 0.6375, \"PSP-AD\": 0.3481, ... }"
}
```

### Input semantics used by the bridge

- Missing or unevaluated features are filled with `50`
- Absent symptoms should be sent as `100`
- Present symptoms should be sent as years from disease onset
- `yearThreshold` selects `weights/catboost_model_{year}_yr.cbm`

### Verification in this workspace

With `bridge-v2`, the bundled public sample cases reproduce the expected 3-year top label:

- `data/PSP.xlsx -> PSP`
- `data/LBD_AD.xlsx -> LBD-AD`

### Input Data Format
Patient data should be in Excel format with:
- **index** column: Clinical parameter names
- **onset** column: Years from disease onset (or 100 if absent, 50 if unevaluated)

Required parameters include:
- Age at onset
- Sex (M=1, F=0)
- Family history (Yes=1, No=0)
- 197 clinical symptoms with onset timing

### Output
The algorithm provides:
- **Probability scores** for each diagnostic category
- **SHAP force plots** showing feature contributions
- **HTML reports** saved to results directory
- **Interactive visualizations** for model interpretation



## Dependencies
- Python 3.9.15
- pandas 1.5.3
- catboost 1.1.1
- shap 0.46.0

## Disclaimer
**For Research Use Only**: This diagnostic algorithm is intended for research purposes and is not approved for clinical or diagnostic use. Results should not be used as the sole basis for medical decisions. Always consult qualified healthcare professionals for clinical interpretation.

## License

This project is licensed under the Apache License 2.0 - see the LICENSE file for details.
