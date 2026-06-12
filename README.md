# Cybersecurity Intrusion Detection System
### NSL-KDD Dataset | Python · MySQL · Power BI

A full-stack intrusion detection system that combines supervised and unsupervised machine learning to detect network attacks. Built as a portfolio project demonstrating the complete data analyst pipeline — from raw data ingestion to a live BI dashboard.

---

## Results

| Model | Precision | Recall | F1 Score |
|-------|-----------|--------|----------|
| Random Forest | 0.97 | 0.64 | 0.77 |
| Isolation Forest | 0.79 | 0.92 | 0.85 |
| **Autoencoder** | **0.89** | **0.95** | **0.92** |

**Key finding:** The Autoencoder achieves the best F1 (0.92) with a 9.53x reconstruction error separation between normal and attack traffic - trained with zero label information. Isolation Forest detects U2R (privilege escalation) attacks at 99.5% accuracy vs Random Forest's 5%, demonstrating that unsupervised anomaly detection outperforms supervised learning on rare, novel attack types.

---

## Architecture

```
NSL-KDD Dataset
      │
      ▼
Python (Pandas + Scikit-Learn)
  • Data cleaning & EDA
  • Feature engineering (frequency encoding, StandardScaler)
      │
      ▼
MySQL Database (ids_project)
  • raw_traffic   -   148,517 network connections
  • model_predictions — predictions from all 3 models
  • attack_summary  — aggregated stats for dashboard
      │
      ├──────────────────────────────────────┐
      ▼                                      ▼
ML Models                              Power BI Dashboard
  • Random Forest (supervised)           • 3-page interactive report
  • Isolation Forest (unsupervised)      • Live model performance metrics
  • Autoencoder (deep learning)          • Attack pattern analysis
```

---

## Dataset

[NSL-KDD](https://www.kaggle.com/datasets/hassan06/nslkdd) — improved version of the KDD Cup 1999 dataset.

- 125,973 training samples / 22,544 test samples
- 40 network traffic features
- 5 classes: Normal, DoS, Probe, R2L, U2R
- Zero missing values, zero duplicates

---

## Per-Category Detection

| Category | Count | RF Accuracy | IF Accuracy |
|----------|-------|-------------|-------------|
| Normal | 9,711 | 0.9722 | 0.6779 |
| DoS | 7,458 | 0.8341 | 0.9885 |
| Probe | 2,421 | 0.7654 | 1.0000 |
| R2L | 2,754 | 0.0527 | 0.6380 |
| U2R | 200 | 0.0500 | **0.9950** |

R2L and U2R have poor RF accuracy due to insufficient training samples and novel test subtypes — a known NSL-KDD characteristic that mirrors real-world zero-day detection challenges.

---

## Project Structure

```
ids-project/
├── notebooks/
│   ├── Day_1.ipynb       # EDA & data profiling
│   ├── Day_2.ipynb       # Feature engineering & scaling
│   ├── Day_3.ipynb       # MySQL database setup & loading
│   ├── Day_4.ipynb       # Random Forest & Isolation Forest
│   └── Day_5.ipynb       # Autoencoder anomaly detection
├── sql/
│   ├── schema.sql        # Database schema
│   └── queries.sql       # Analytical queries
├── models/
│   ├── random_forest.pkl
│   ├── isolation_forest.pkl
│   ├── autoencoder.keras
│   └── scaler.pkl
├── plots/                # All generated visualisations
├── data/
│   └── cleaned&scaled/        # Cleaned & scaled CSVs
└── requirements.txt
```


Create MySQL database:
```bash
mysql -u root -p < sql/schema.sql
```

---

## Tech Stack

`Python` `Pandas` `NumPy` `Scikit-Learn` `TensorFlow` `MySQL` `SQLAlchemy` `Power BI` `Jupyter`

---
