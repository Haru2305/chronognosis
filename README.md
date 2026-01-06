# Chronological Diagnostic Algorithm for Parkinsonism

![Alt Text](data/graphical_abstract.jpg)

A machine learning-based diagnostic tool for predicting neuropathology in patients with parkinsonism using chronological clinical presentations.

## Overview

Chronognosis is a neuropathology-confirmed diagnostic algorithm that provides cost-effective and interpretable screening for parkinsonian disorders. The tool uses machine learning to predict underlying pathology from clinical symptoms and their onset timing, bridging the gap between primary care and specialized biomarker testing.

## Key Features

- **High Accuracy**: Achieves 0.83 AUROC for predicting 9 diagnostic categories at 3 years post-onset
- **Chronological Data**: Incorporates symptom onset timing for enhanced diagnostic accuracy
- **Interpretable Results**: Uses SHAP (Shapley Additive Explanations) to show feature contributions
- **Robust to Missing Data**: Requires only 56 parameters for reliable prediction (AUROC > 0.80)
- **Neuropathology-Confirmed**: Trained on 949 patients from Mayo Clinic Brain Bank with confirmed pathology

## Diagnostic Categories

The algorithm predicts 9 neuropathological diagnoses:

- **LBD** (Lewy Body Disease) - n=128
- **LBD-AD** (LBD with Alzheimer's co-pathology) - n=136  
- **PSP** (Progressive Supranuclear Palsy) - n=303
- **PSP-AD** (PSP with Alzheimer's co-pathology) - n=56
- **PSP-LBD** (PSP with LBD co-pathology) - n=27
- **MSA** (Multiple System Atrophy) - n=120
- **CBD** (Corticobasal Degeneration) - n=99
- **AD** (Alzheimer's Disease) - n=43
- **FTLD** (Frontotemporal Lobar Degeneration) - n=37

## Performance

### Individual Diagnostic Performance (3-year AUROC):
- MSA: 0.91
- LBD-AD: 0.86
- AD: 0.86
- PSP: 0.83
- CBD: 0.81
- LBD: 0.82
- FTLD: 0.77
- PSP-AD: 0.68
- PSP-LBD: 0.67

**Weighted Average AUROC**: 0.83 at 3 years, 0.86 at 10 years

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

### Basic Usage
```python
import chronognosis

# Specify paths
root = '.'  # Path to chronognosis directory
input_path = './data/PSP.xlsx'  # Path to patient data
yr_th = 3  # Years threshold for prediction

# Run prediction
chronognosis.main(root, input_path, yr_th)
```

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

## Key Predictors (3-year model)

Top predictive features:
1. **Age at onset**
2. **Restricted eye movement/gaze palsy**
3. **Tremor**
4. **Urinary dysfunction**
5. **Falls**
6. **Disorientation**
7. **Bradykinesia**

## Clinical Significance

### Advantages over Clinical Criteria:
- **PSP**: AUROC 0.83 vs 0.57-0.70 for PSP-MDS criteria
- **CBD**: AUROC 0.81 vs 0.53 for Armstrong criteria  
- **MSA**: AUROC 0.91 vs 0.58-0.81 for MDS-MSA criteria
- **Co-pathology Detection**: Distinguishes LBD-AD from pure LBD (0.86 vs 0.82 AUROC)

### Clinical Applications:
- **Primary Care Screening**: Cost-effective initial assessment
- **Biomarker Guidance**: Identifies candidates for expensive testing
- **Treatment Planning**: Supports molecular-targeted therapy decisions
- **Research**: Enrichment for clinical trials

## Dependencies

- Python 3.9+
- pandas
- catboost
- shap
- scikit-learn
- imbalanced-learn

## Model Architecture

- **Algorithm**: CatBoost (Gradient Boosting)
- **Training**: 10-fold cross-validation with SMOTE oversampling
- **Input Features**: 200 parameters (age, sex, family history, 197 clinical features)
- **Time Points**: Predictions available for 1-10 years post-onset
- **Validation**: Neuropathology-confirmed diagnoses from Mayo Clinic Brain Bank

## Data Source

Training data from Mayo Clinic Brain Bank (1997-2023):
- **Total Cases**: 7,825 patients
- **Parkinsonism Cohort**: 949 patients with symptoms ≤3 years from onset
- **Neuropathology**: Confirmed post-mortem diagnoses
- **Clinical Data**: Automated extraction using GPT-4 pipeline

## Research Publication

Based on research published in JAMA Neurology:
**"Chronological Diagnostic Algorithm Predicting Neuropathology in Parkinsonism"**

*Authors*: Daisuke Ono, Hiroaki Sekiya, Alexia R. Maier, Neill R. Graff-Radford, Zbigniew K. Wszolek, Dennis W. Dickson

## Limitations

- **Retrospective Study**: Registry-based brain bank data
- **Population Bias**: Mayo Clinic Brain Bank demographics
- **Rare Conditions**: Excludes diagnoses with <20 cases
- **Missing Data**: Performance may vary with incomplete clinical information

## Disclaimer

**For Research Use Only**: This diagnostic algorithm is intended for research purposes and is not approved for clinical or diagnostic use. Results should not be used as the sole basis for medical decisions. Always consult qualified healthcare professionals for clinical interpretation.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Contributing

Contributions are welcome! Please read our contributing guidelines and submit pull requests for any improvements.

## Contact

- **Daisuke Ono**: onnonuro@tmd.ac.jp
- **Dennis W. Dickson**: Dickson.Dennis@mayo.edu
- **GitHub Issues**: https://github.com/onnonuro/chronognosis/issues

## Acknowledgments

- Mayo Clinic Brain Bank patients and families
- Japan Society for the Promotion of Science Overseas Research Fellowships
- State of Florida Ed and Ethel Moore Alzheimer's Disease Research Program (24A08)
- All clinical and research staff who contributed to this project