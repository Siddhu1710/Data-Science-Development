# Data Science Development

Lab work and final coursework for the CMM535 Data Science Development module at Robert Gordon University. Everything is written in R and follows the stages of a data science project, from exploring and cleaning data to building models and deploying them with Shiny.

Each folder holds the R Markdown source (`.Rmd`), the knitted report (`.html`) and the data files.

## Final coursework: CPU and GPU price prediction

The coursework predicts the price in pounds of a CPU or GPU from its specifications: cores, clock speed, power draw, video memory and brand. The dataset has 389 components. Ten placeholder GPU rows were removed, leaving 379.

Four models were tuned with 10-fold cross-validation repeated three times on 75% of the data, then tested on the other 25%.

| Model | Test RMSE (£) | Test R² | Test MAE (£) |
|:--|--:|--:|--:|
| **Random forest** | **154.27** | **0.900** | **82.21** |
| Linear regression | 203.68 | 0.820 | 114.61 |
| kNN | 248.08 | 0.741 | 128.78 |
| SVM (radial) | 248.86 | 0.766 | 119.03 |

- Random forest did best on the test set. Its cross-validation confidence interval overlaps with the other models, so the lead is not statistically significant.
- Power draw was the strongest predictor of price, followed by core count.
- The price tier column was removed before modelling because it would have given away the answer.

The random forest was retrained on all the data and saved as `fm.rds`. A Shiny app uses it to predict a price from the specifications you enter, and also plots each variable.

Files: [source](Final%20CourseWork/Data%20Science%20Development%20CourseWork.Rmd) · [report](Final%20CourseWork/Data-Science-Development-CourseWork.html) · [Shiny app](Final%20CourseWork/Data%20Science%20Development%20CourseWork.R) · [data](Final%20CourseWork/pc_cpu_gpu_polished-v2.csv) · [saved model](Final%20CourseWork/fm.rds)

### Running the app

Install the packages below, open R in the root of this repository and run:

```r
shiny::runApp("Final CourseWork/Data Science Development CourseWork.R")
```

## Labs

| Lab | Topic | What it covers | Files |
|:--|:--|:--|:--|
| 1 | Introduction to R | Variables, vectors, factors, plots, data frames | [source](1.%20Introduction%20to%20DSD/lab1.Rmd) · [report](1.%20Introduction%20to%20DSD/lab1.html) |
| 2 | Exploratory data analysis | Summary statistics, `ggplot2` charts, chi-squared tests, ANOVA, correlation | [source](2.%20Exploatory%20Data%20Analysis/lab%202.Rmd) · [report](2.%20Exploatory%20Data%20Analysis/lab-2.html) |
| 3 | Data preparation | Cleaning columns, scaling, one-hot encoding, imputing missing values, `dplyr` | [source](3.%20Data%20Preparation/lab3.Rmd) · [report](3.%20Data%20Preparation/lab3.html) |
| 4 | Data transformation | Cleaning text with `stringr`, converting currency, units, dates and times | [source](4.%20Data%20Transformation/lab4.Rmd) · [report](4.%20Data%20Transformation/lab4.html) |
| 5 | Linear regression | Simple and multiple regression, residuals, subset selection | [source](5.%20Linear%20Regression/lab5.Rmd) · [report](5.%20Linear%20Regression/lab5.html) |
| 6 | Support vector machines | Linear, radial and polynomial kernels for regression and classification | [source](6.%20SVM%27s/lab6.Rmd) · [report](6.%20SVM%27s/lab6.html) |
| 7 | Model deployment | Saving models and building Shiny apps for insurance costs and diabetes prediction | [source](7.%20Model%20Deployment/lab7.Rmd) · [report](7.%20Model%20Deployment/lab7.html) |
| 8 | Other models | Linear regression, polynomial SVM, kNN and random forest compared on power data | [source](8.%20Other%20Models/lab8.Rmd) · [report](8.%20Other%20Models/lab8.html) |
| 9 | Feature selection | Principal component analysis, correlation-based selection, wind turbine revision exercise | [source](9.%20Feature%20Selection/week%209.Rmd) · [report](9.%20Feature%20Selection/week-9.html) |

## Running the code

GitHub shows `.html` files as raw code, so download a report and open it in a browser to read it.

To run a lab, install R and RStudio, then install the packages:

```r
install.packages(c(
  "rmarkdown", "knitr", "ggplot2", "dplyr", "stringr", "Hmisc", "caret",
  "corrplot", "leaps", "e1071", "kernlab", "randomForest", "MASS",
  "factoextra", "mlbench", "RANN", "ipred", "lattice", "shiny"
))
```

Open the `.Rmd` file in RStudio and click **Knit**. The apps in lab 7 are interactive, so open `lab7.Rmd` in RStudio and run its chunks to use them.

## Related repository

[Data Mining](https://github.com/Siddhu1710/Data-Mining)
