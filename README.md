# 🏦 Credit Risk Intelligence — Predicción de Impago con ML Explicable

![Python](https://img.shields.io/badge/Python-3.11-blue?logo=python)
![R](https://img.shields.io/badge/R-4.3-276DC3?logo=r)
![XGBoost](https://img.shields.io/badge/XGBoost-ensemble-orange)
![SHAP](https://img.shields.io/badge/SHAP-explicabilidad-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

> **¿Puede un modelo de ML predecir si un cliente dejará de pagar un crédito?**
> Este proyecto construye, compara y explica cinco algoritmos de clasificación sobre un dataset real de riesgo crediticio — combinando Python y R para un análisis completo.

---

## 📋 Tabla de Contenidos

- [Objetivo](#-objetivo)
- [Dataset](#-dataset)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [Metodología](#-metodología)
- [Resultados](#-resultados)
- [Tecnologías](#-tecnologías)
- [Cómo Ejecutar](#-cómo-ejecutar)
- [Autor](#-autor)

---

## 🎯 Objetivo

Desarrollar un sistema de **scoring crediticio** que:

1. Compara 5 algoritmos de ML (desde Logistic Regression hasta CatBoost)
2. Optimiza hiperparámetros con búsqueda bayesiana (Optuna)
3. Explica las predicciones con SHAP (SHapley Additive exPlanations)
4. Combina análisis estadístico en R con modelado en Python
5. Aborda el desbalanceo de clases con SMOTE

---

## 📊 Dataset

**Give Me Some Credit** — Kaggle Competition Dataset

| Característica | Valor |
|---|---|
| Registros | 150,000 |
| Variables | 11 features + 1 target |
| Target | `SeriousDlqin2yrs` (impago en 2 años) |
| Desbalanceo | ~6.7% clase positiva |
| Fuente | [Kaggle](https://www.kaggle.com/c/GiveMeSomeCredit) |

**Variables principales:**
- `RevolvingUtilizationOfUnsecuredLines` — Uso de líneas de crédito rotativas
- `age` — Edad del deudor
- `NumberOfTime30-59DaysPastDueNotWorse` — Atrasos leves
- `DebtRatio` — Ratio deuda / ingresos
- `MonthlyIncome` — Ingreso mensual
- `NumberOfOpenCreditLinesAndLoans` — Líneas de crédito abiertas

---

## 📁 Estructura del Proyecto

```
credit-risk-intelligence/
│
├── data/
│   ├── raw/                          # Dataset original de Kaggle
│   └── processed/                    # Features procesadas
│
├── notebooks/
│   ├── 01_eda.ipynb                  # Análisis exploratorio (Python)
│   ├── 02_feature_engineering.ipynb  # Ingeniería de features
│   ├── 03_model_comparison.ipynb     # Comparación de algoritmos
│   ├── 04_hyperparameter_tuning.ipynb# Tuning con Optuna
│   └── 05_shap_explainability.ipynb  # Explicabilidad con SHAP
│
├── src/
│   ├── features.py                   # Pipeline de transformación
│   ├── models.py                     # Definición de modelos
│   ├── evaluate.py                   # Métricas y visualizaciones
│   └── explain.py                    # Utilidades SHAP
│
├── r_analysis/
│   ├── 01_eda_statistical.R          # EDA estadístico profundo
│   ├── 02_survival_analysis.R        # Análisis de supervivencia
│   └── 03_publication_plots.R        # Gráficos con ggplot2
│
├── reports/
│   └── figures/                      # Gráficos exportados
│
├── README.md
├── requirements.txt
└── environment.yml
```

---

## 🔬 Metodología

### Pipeline General

```
Datos Raw → EDA (Python + R) → Feature Engineering → 
Modelado → Tuning → Evaluación → Explicabilidad SHAP
```

### Algoritmos Comparados

| Modelo | Tipo | Librería |
|---|---|---|
| Logistic Regression | Baseline lineal | scikit-learn |
| Random Forest | Ensemble (bagging) | scikit-learn |
| XGBoost | Ensemble (boosting) | xgboost |
| LightGBM | Boosting eficiente | lightgbm |
| CatBoost | Boosting con categóricas | catboost |

### Técnicas Aplicadas

- **Desbalanceo:** SMOTE (Synthetic Minority Oversampling Technique)
- **Pipeline:** `sklearn.Pipeline` + `ColumnTransformer`
- **Tuning:** Optuna (optimización bayesiana)
- **Métricas:** AUC-ROC, Precision-Recall AUC, KS Statistic, Gini
- **Explicabilidad:** SHAP beeswarm, waterfall, force plots
- **R:** Análisis de supervivencia Kaplan-Meier + ggplot2

---

## 📈 Resultados

| Modelo | AUC-ROC | Gini | KS Stat |
|---|---|---|---|
| Logistic Regression | — | — | — |
| Random Forest | — | — | — |
| XGBoost | — | — | — |
| LightGBM | — | — | — |
| CatBoost | — | — | — |

> *Tabla se actualizará al completar el entrenamiento*

---

## 🛠️ Tecnologías

**Python**
- `pandas`, `numpy` — Manipulación de datos
- `scikit-learn` — Pipelines y modelos
- `xgboost`, `lightgbm`, `catboost` — Gradient boosting
- `optuna` — Hyperparameter tuning bayesiano
- `shap` — Explicabilidad de modelos
- `imbalanced-learn` — SMOTE
- `matplotlib`, `seaborn` — Visualización

**R**
- `ggplot2` — Visualización de publicación
- `survival`, `survminer` — Análisis de supervivencia
- `corrplot`, `GGally` — Correlaciones y EDA
- `dplyr`, `tidyr` — Manipulación de datos

---

## 🚀 Cómo Ejecutar

### 1. Clonar el repositorio

```bash
git clone https://github.com/TU_USUARIO/credit-risk-intelligence.git
cd credit-risk-intelligence
```

### 2. Crear entorno virtual (Python)

```bash
python -m venv venv
source venv/bin/activate        # Mac/Linux
# venv\Scripts\activate         # Windows

pip install -r requirements.txt
```

### 3. Descargar dataset

Descarga `cs-training.csv` desde [Kaggle](https://www.kaggle.com/c/GiveMeSomeCredit/data) y colócalo en `data/raw/`.

### 4. Ejecutar notebooks en orden

```bash
jupyter notebook notebooks/01_eda.ipynb
```

### 5. Análisis en R

Abre los scripts en `r_analysis/` con RStudio y ejecuta en orden (01 → 02 → 03).

---

## 👤 Autor

**Andres**
- Kaggle: [@andresllasessorice](https://www.kaggle.com/andresllasessorice)
- LinkedIn: [tu-perfil]
- GitHub: [tu-usuario]

---

*Proyecto de portfolio — Data Science & Machine Learning*
