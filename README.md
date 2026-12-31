<div align="center">

# 💧 Water Quality Analysis and Prediction Using R

### A mini project in statistical analysis, visualization, illustrative WQI calculation, regression, and Shiny dashboards

![R](https://img.shields.io/badge/Language-R-276DC3?logo=r&logoColor=white)
![RStudio](https://img.shields.io/badge/IDE-RStudio-75AADB?logo=RStudio&logoColor=white)
![Shiny](https://img.shields.io/badge/Dashboard-Shiny-0C7BDC)
![Dataset](https://img.shields.io/badge/Demo%20records-200-2E8B57)
![Project](https://img.shields.io/badge/Project-Academic%20Mini%20Project-blue)

</div>

---

## 🌊 Project Overview

Water quality is described by a combination of physical and chemical characteristics. This project demonstrates how **R programming** can be used to organize, analyze, visualize, and model a sample water-quality dataset.

The workflow uses six parameters:

- Temperature
- pH
- Dissolved oxygen
- Turbidity
- Electrical conductivity
- Nitrate concentration

The project generates **200 simulated sample records**, performs data checks and descriptive statistics, creates visualizations, calculates a custom illustrative Water Quality Index (WQI), demonstrates Multiple Linear Regression, and provides an interactive dashboard concept using **Shiny**.

> [!IMPORTANT]
> **This is an academic demonstration, not a real-world water-safety assessment.** The dataset is simulated and is not based on field or laboratory measurements. The WQI scoring transformations and weights are custom teaching choices, not an official WHO or BIS formula. The regression estimates an index calculated from the same input parameters; it does not establish genuine future-water-quality forecasting. This project cannot certify that any water source is safe or unsafe to drink.

## 📸 Real-World Water Quality Monitoring

The following photographs show **actual USGS field water-quality monitoring activities**. They provide real-world context for why water samples and environmental measurements are collected. They are not photographs of the data used in this project.

### 1. Field water-quality sampling

![USGS field water sampling at a stream](https://d9-wret.s3.us-west-2.amazonaws.com/assets/palladium/production/s3fs-public/thumbnails/image/Aluminum_web_0.jpg)

*USGS field personnel collecting water-quality measurements in a stream. Photograph credited by USGS to D. Armstrong. [View the USGS image record](https://www.usgs.gov/media/images/collecting-a-water-quality-sample).*

### 2. River monitoring and sampling equipment

![USGS hydrologic technician collecting a water-quality sample at Rose Lake](https://d9-wret.s3.us-west-2.amazonaws.com/assets/palladium/production/s3fs-public/thumbnails/image/Michelotti_RoseLake.jpg)

*A USGS hydrologic technician collecting a water-quality sample from the Coeur d'Alene River at Rose Lake, Idaho. Photographer: Keith Hein, USGS. [View the USGS image record](https://www.usgs.gov/media/images/usgs-hydrologic-technician-collecting-a-water-quality-sample).*

**Photo note:** USGS identifies these images as public domain on their source pages. The README embeds the official image URLs, so an internet connection is required for GitHub to display them. Please retain the USGS source and photographer credits. These images illustrate field practice only; they are not evidence or inputs for the simulated dataset.

## 👨‍🎓 Project Team

| Student | University Seat Number |
|---|---|
| **Podili Nanda Kishore** | NB25CSE266 |
| **Peddakudala Pavan Praneeth** | NB25CSE264 |

| Academic detail | Information |
|---|---|
| Institution | Nitte Meenakshi Institute of Technology, Bengaluru |
| Department | Computer Science and Engineering |
| Course | Data Analysis Using R Programming Lab |
| Course code | 25CSE221 |
| Semester / Section | III Semester / D |
| Faculty | Archana M |

## 🎯 Objectives

1. Prepare and inspect a structured water-quality dataset.
2. Check missing values and duplicate records.
3. Calculate mean, median, standard deviation, minimum, and maximum.
4. Visualize selected parameter distributions and sample-wise variation.
5. Examine linear associations through correlation analysis.
6. Calculate an illustrative weighted WQI score.
7. Demonstrate Multiple Linear Regression and evaluation metrics.
8. Present summaries and visualizations through a Shiny dashboard.
9. Explain the limitations of synthetic data and formula-derived predictions.

## 🧰 Technologies Used

| Tool / Package | Purpose |
|---|---|
| **R** | Data generation, statistical analysis, and modelling |
| **RStudio Desktop** | Writing and running R scripts |
| **Shiny** | Interactive dashboard |
| **ggplot2** | Statistical graphics |
| **dplyr** | Data manipulation |
| **corrplot** | Correlation visualization |
| **caret** | Training/test data partitioning |
| **DT / plotly** | Interactive tables and charts |

## 🗂️ Repository Structure

```text
Water-Quality-Analysis-Using-R/
│
├── R/
│   ├── dataset_generation.R
│   ├── analysis.R
│   └── app.R
│
├── assets/
│   ├── code/
│   │   ├── dataset_generation.png
│   │   ├── analysis.png
│   │   └── app.png
│   │
│   ├── outputs/
│   │   ├── wqi_distribution.png
│   │   ├── ph_distribution.png
│   │   ├── dissolved_oxygen_by_sample.png
│   │   ├── turbidity_by_sample.png
│   │   ├── correlation_matrix.png
│   │   └── actual_vs_predicted_wqi.png
│   │
│   └── real_world/
│       └── SOURCES.md
│
├── docs/
│   ├── Project_Report.pdf
│   └── Project_Report.docx
│
├── water_quality_dataset.csv
├── .gitignore
└── README.md
```

## ⚙️ Installation and Execution

### Prerequisites

- Install [R](https://cran.r-project.org/).
- Install [RStudio Desktop](https://posit.co/download/rstudio-desktop/).
- Internet access may be needed the first time packages are installed.

### Step 1 — Get the project

Clone the repository or download it as a ZIP and extract it. Open the extracted project folder in RStudio.

### Step 2 — Generate the dataset

Run this command in the RStudio Console from the repository root:

```r
source("R/dataset_generation.R")
```

This script creates a reproducible dataset with 200 simulated records and calculates the illustrative WQI.

### Step 3 — Run the analysis

```r
source("R/analysis.R")
```

The analysis script performs data inspection, descriptive statistics, visualizations, correlation analysis, regression modelling, and evaluation metrics.

### Step 4 — Launch the Shiny dashboard

```r
shiny::runApp("R/app.R")
```

Run commands from the repository root so the scripts can locate `water_quality_dataset.csv`.

## 🧪 Methodology

1. **Dataset preparation:** Set a random seed and generate 200 simulated records.
2. **Data inspection:** Review data structure, missing values, and duplicate records.
3. **Data cleaning:** Apply basic missing-value and duplicate checks.
4. **Descriptive statistics:** Summarize the six selected parameters.
5. **Visualization:** Create histograms, sample-wise plots, and correlation visualization.
6. **WQI calculation:** Convert parameters into illustrative component scores and combine them with selected weights.
7. **Regression:** Fit a Multiple Linear Regression model and calculate error metrics.
8. **Dashboard:** Use Shiny to display parameter summaries and plots.

### Illustrative WQI weights

| Parameter | Weight |
|---|---:|
| Temperature | 0.10 |
| pH | 0.20 |
| Dissolved Oxygen | 0.20 |
| Turbidity | 0.15 |
| Conductivity | 0.15 |
| Nitrate | 0.20 |
| **Total** | **1.00** |

The transformations and weights are documented in `R/dataset_generation.R`. They are for demonstration only and must not be treated as regulatory limits or an established water-quality classification.

## 💻 Project Code Screenshots

The following screenshots are included in the repository under `assets/code/`.

### Dataset generation and WQI calculation

![Dataset generation R code](assets/code/dataset_generation.png)

### Statistical analysis, visualization, and regression

![Analysis R code](assets/code/analysis.png)

### Interactive Shiny dashboard code

![Shiny application R code](assets/code/app.png)

## 📊 Project Output Screenshots

These charts are included in `assets/outputs/` and are generated from the project's simulated demonstration data. They are software outputs, not measured results from a real water source.

### 1. Illustrative WQI distribution

![WQI distribution](assets/outputs/wqi_distribution.png)

### 2. pH distribution

![pH distribution](assets/outputs/ph_distribution.png)

### 3. Dissolved oxygen across sample records

![Dissolved oxygen by sample](assets/outputs/dissolved_oxygen_by_sample.png)

### 4. Turbidity across sample records

![Turbidity by sample](assets/outputs/turbidity_by_sample.png)

### 5. Correlation matrix

![Correlation matrix](assets/outputs/correlation_matrix.png)

### 6. Actual versus predicted illustrative WQI

![Actual versus predicted WQI](assets/outputs/actual_vs_predicted_wqi.png)

## 📈 Regression and Evaluation

The project uses Multiple Linear Regression with the calculated WQI as the response and the six water-quality parameters as predictors.

The implementation reports:

- **MAE:** Mean Absolute Error
- **MSE:** Mean Squared Error
- **RMSE:** Root Mean Squared Error
- **Test R-squared:** Coefficient of determination on the test partition

Because WQI is calculated from the same parameters supplied to the regression model, this is primarily a demonstration of modelling and evaluation workflow. It should not be described as proof of predictive performance on future or independently collected water samples.

## ⚠️ Limitations

- The dataset is simulated and does not represent a real water source.
- The WQI formula and weights are custom educational choices, not an official WHO/BIS standard.
- Only six physical and chemical parameters are considered.
- Microbiological testing and laboratory validation are not included.
- The regression target is derived from its predictor variables.
- The project must not be used to determine drinking-water safety.

## 🚀 Future Enhancements

- Use verified field or laboratory measurements with sampling dates and locations.
- Adopt and cite a recognized WQI methodology suitable for the study.
- Add further chemical and microbiological parameters where reliable data are available.
- Evaluate models using independent test data and cross-validation.
- Compare suitable algorithms such as Random Forest with careful validation.
- Extend the Shiny dashboard with location/date filters and downloadable reports.

## 📚 References

1. Fernandes, A. C. P., Fonseca, A. R., Pacheco, F. A. L., & Sanches Fernandes, L. F. (2023). *Water Quality Predictions Through Linear Regression – A Brute Force Algorithm Approach*. MethodsX, 10, 102153. [https://doi.org/10.1016/j.mex.2023.102153](https://doi.org/10.1016/j.mex.2023.102153)
2. World Health Organization. (2022). *Guidelines for Drinking-water Quality: Fourth edition incorporating the first and second addenda*. [WHO publication](https://www.who.int/publications/i/item/9789240045064)
3. UCI Machine Learning Repository. *Water Quality Prediction dataset*. [Dataset page](https://archive.ics.uci.edu/dataset/733/water+quality+prediction-1)
4. R Core Team. *R: A Language and Environment for Statistical Computing*. [R Project](https://www.r-project.org/)
5. Posit. *Shiny documentation*. [Shiny](https://shiny.posit.co/)
6. Wickham, H. *ggplot2: Elegant Graphics for Data Analysis*. [ggplot2 documentation](https://ggplot2.tidyverse.org/)

## 📄 Project Report

The complete academic report is available in the [`docs/`](docs/) folder:

- [Project Report (PDF)](docs/Project_Report.pdf)
- [Project Report (DOCX)](docs/Project_Report.docx)

---

<div align="center">

**Water Quality Analysis and Prediction Using R Programming**

*Academic mini project — Nitte Meenakshi Institute of Technology*

</div>
