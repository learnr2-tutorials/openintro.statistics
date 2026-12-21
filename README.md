
<!-- README.md is generated from README.Rmd. Edit ONLY this file if you need to make a change in README.md. But, after you edit it, you run `rmarkdown::render("README.Rmd")` in order to create the new README.md, which is the thing which is actually used. -->

# OpenIntro Statistics Tutorials

<!-- badges: start -->

[![R build
status](https://github.com/learnr2-tutorials/openintro.statistics/workflows/R-CMD-check/badge.svg)](https://github.com/learnr2-tutorials/openintro.statistics/actions)
<!-- badges: end -->

Package website:
<https://learnr2-tutorials.github.io/openintro.statistics/>

## About this package

**openintro.statistics** is a collection of tutorials, one per chapter,
accompanying [*OpenIntro
Statistics*](https://www.openintro.org/book/os/) (4th edition, 2019) by
David Diez, Mine Çetinkaya-Rundel, and Christopher D Barr. Students work
through each chapter’s ideas in R, using AI to build an analysis in
their own Quarto document. Built with
**[learnr2](https://github.com/PPBDS/learnr2)**: each tutorial is a
Quarto document rendered to a static web page.

## Installation

Install the development version from [GitHub](https://github.com/) with:

``` r
remotes::install_github("learnr2-tutorials/openintro.statistics", dependencies = TRUE)
```

This also installs **learnr2** from CRAN and every package the tutorials
use, including the book’s data packages, **openintro**, **usdata**, and
**cherryblossom**. Rendering a tutorial requires the [Quarto
CLI](https://quarto.org/docs/get-started/).

## Suggested paths

The [preface of *OpenIntro
Statistics*](https://github.com/OpenIntroStat/openintro-statistics/blob/master/extraTeX/preamble/preface.tex)
notes two natural paths through the book:

- **Full introductory statistics sequence:** Chapters 1 through 9 in
  order, covering data collection, exploratory summaries, probability,
  distributions, inference for proportions and means, and linear and
  logistic regression.
- **Fast track to multiple regression:** Chapters 1, 2, 4 (normal
  distribution), 5, 7 (*t*-distribution), 8, and 9, skipping Chapter 3
  (*Probability*) and Chapter 6 when the primary goal is reaching
  regression modeling quickly (with Chapter 6 added before logistic
  regression).

No tutorial relies on setup done in another, so a course can start
anywhere on its path.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials
extension for VS
Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which
lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with
`learnr2::run_tutorial()`, providing the short name of the tutorial and
the package name.

    learnr2::run_tutorial(name = "introduction-to-data",
                         package = "openintro.statistics")

- *Introduction to Data* (“introduction-to-data”). Chapter 1: randomized
  experiments and blinding in the `stent30` and `stent365` stroke trial,
  cases and variable types in `loan50`, and observational associations,
  confounding, and random sampling across US counties in `county`.
- *Summarizing Data* (“summarizing-data”). Chapter 2: robust summaries,
  contingency tables, and log transformations with `loans_full_schema`
  and `county`, and a randomization test on the `malaria` vaccine trial.
- *Probability* (“probability”). Chapter 3: joint, marginal, and
  conditional probabilities in `smallpox`, independence in
  `family_college`, Bayes’ theorem for mammogram screening, continuous
  height densities in `fcid`, and portfolio volatility in `stocks_18`.
- *Distributions of Random Variables* (“distributions”). Chapter 4:
  normal models, Z-scores, and empirical quantile checks on `possum`,
  and geometric, binomial, negative binomial, and Poisson count models
  tested on `ami_occurrences`.
- *Foundations for Inference* (“foundations-for-inference”). Chapter 5:
  point estimates, sampling variability, the Central Limit Theorem, and
  confidence intervals with `pew_energy_2018` and `ebola_survey`, and
  hypothesis tests, p-values, and Type 1 and Type 2 decision errors with
  `nuclear_survey`.
- *Inference for Categorical Data* (“inference-categorical”). Chapter 6:
  sample size planning, unpooled confidence intervals and pooled Z-tests
  for two proportions with `cpr` and `mammogram`, and chi-square
  goodness-of-fit and independence tests with `jury`, `ask`, and
  `diabetes2`.
- *Inference for Numerical Data* (“inference-numerical”). Chapter 7:
  one-sample, paired, and two-sample t-tests and intervals, sample-size
  power curves, and ANOVA with Bonferroni pairwise comparisons, using
  `run17`, `stem_cell`, `ucla_textbooks_f18`, and `mlb_players_18`.
- *Introduction to Linear Regression* (“linear-regression”). Chapter 8:
  least squares lines, residuals, correlation, and R-squared with
  `possum` and `elmhurst`, and two-level categorical predictors,
  high-leverage outliers, and t-inference for slopes with `mariokart`
  and `midterms_house`.
- *Multiple and Logistic Regression* (“multiple-logistic-regression”).
  Chapter 9: indicator predictors, adjusted R-squared, backward
  elimination, and diagnostic plots with Mario Kart auctions in
  `mariokart`, and logistic regression, AIC selection, and predicted
  callback probabilities in the `resume` hiring experiment.
