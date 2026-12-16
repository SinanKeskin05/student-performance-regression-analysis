# 📊 Student Performance | Multiple Regression Analysis in R

## 📌 Project Overview

This project investigates the relationship between student academic performance and selected lifestyle and study-related factors using multiple linear regression in R.

The analysis covers the complete statistical modeling process, from exploratory data analysis and regression diagnostics to variable selection and Ridge regression.

## 🎯 Project Objectives

- Identify factors associated with student academic performance.
- Examine the assumptions of multiple linear regression.
- Detect influential observations and outliers.
- Evaluate multicollinearity among explanatory variables.
- Compare different variable selection techniques.
- Investigate Ridge regression as an alternative estimation method.

## 📂 Dataset Description

The academic dataset contains 110 initial observations and five variables, interpreted within a student performance scenario.

| Variable | Description | Type |
|----------|-------------|------|
| Y | Exam Score | Continuous |
| X1 | Daily Sleep Duration (Hours) | Continuous |
| X2 | Daily Individual Study Time (Hours) | Continuous |
| X3 | Weekly Additional Lesson Hours | Continuous |
| X4 | Study Method | Categorical |
> **Data Availability:** The dataset was provided for academic purposes and is not publicly distributed. The R script and statistical findings are available for methodological reference.

## 🛠️ Tools & Technologies

- **R** – Statistical programming and data analysis
- **RStudio** – Development environment
- **MASS** – Ridge regression
- **car** – Multicollinearity diagnostics
- **lmtest** – Regression assumption testing

## 🔍 Methodology

### 1. Exploratory Data Analysis
- Descriptive statistics
- Correlation analysis
- Histograms and scatter plots
- Normal Q-Q plots
- Shapiro-Wilk normality test

### 2. Multiple Linear Regression
- Ordinary Least Squares (OLS)
- Categorical variable encoding
- ANOVA and overall F-test
- Individual coefficient significance tests
- Confidence interval estimation

### 3. Regression Diagnostics
- Standardized and studentized residuals
- Cook's distance
- Leverage analysis
- Breusch-Pagan test
- Durbin-Watson test

### 4. Multicollinearity Assessment
- Correlation matrix
- Variance Inflation Factor (VIF)
- Generalized Variance Inflation Factor (GVIF)
- Tolerance values
- Eigenvalues and condition indices

### 5. Model Selection
- Forward Selection
- Backward Elimination
- Stepwise Selection
- Best Subset Selection
- AIC, BIC, Adjusted R² and Mallows' Cp

### 6. Ridge Regression
- Regularization parameter selection
- Generalized Cross-Validation (GCV)
- Ridge trace visualization
- Comparison with OLS coefficients

## 📈 Key Results

| Metric | Value |
|--------|-------|
| Initial Observations | 110 |
| Final Observations | 93 |
| R² | 0.9744 |
| Adjusted R² | 0.9729 |
| Residual Standard Error | 1.434 |
| F-statistic | 661.46 |
| Maximum VIF (Numerical Predictors) | 3.7873 |
| Maximum Condition Index | 3.7483 |
| Selected Ridge Lambda | 0.1 |

## 🧪 Statistical Diagnostic Results

| Statistical Test | p-value | Interpretation |
|------------------|---------|----------------|
| Shapiro-Wilk | 0.0907 | Normality not rejected |
| Breusch-Pagan | 0.2632 | No significant evidence of heteroscedasticity |
| Durbin-Watson | 0.8018 | No significant evidence of first-order autocorrelation |
## 📊 Data Visualizations

### 1. Predictor Correlation Heatmap

![Correlation Heatmap](predictor-correlations.png)

The strongest correlation among numerical predictors was observed between individual study time and additional lesson hours (r = 0.7830).

### 2. Regression Diagnostics

![Residual Diagnostics](residual-diagnostics.png)

Residual plots and the Normal Q-Q plot were examined to evaluate model assumptions and identify potential deviations from normality.

### 3. Ridge Regression Trace

![Ridge Regression](ridge-trace.png)

The optimal regularization parameter was selected as λ = 0.1 using Generalized Cross-Validation (GCV).


## 💡 Key Findings

- Daily sleep duration and individual study time showed positive associations with exam scores in the final model.
- Study method was a statistically significant predictor of academic performance.
- No severe multicollinearity was detected.
- All three stepwise selection procedures retained the full model.
- Ridge regression produced coefficient estimates close to the OLS estimates.

## ⚠️ Model Limitations

The final model was estimated using 93 observations after excluding 17 observations during the diagnostic analysis.

The reported R² represents in-sample explanatory power. Independent validation is required to assess predictive performance on unseen observations.

The findings are specific to the academic dataset and should not be interpreted as causal relationships.

## 🧠 Skills Demonstrated

- Statistical Modeling
- Exploratory Data Analysis
- Hypothesis Testing
- Regression Diagnostics
- Feature Selection
- Regularization
- Data Visualization
- Statistical Interpretation

---

## 👤 Author

**Sinan Keskin**

Actuarial Sciences | Hacettepe University

[GitHub Profile](https://github.com/SinanKeskin05)
