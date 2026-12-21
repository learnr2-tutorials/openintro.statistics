# Tutorials for OpenIntro Statistics

The openintro.statistics package provides interactive tutorials covering
a classical introductory statistics course, worked through in R.

## Details

A collection of interactive tutorials, one per chapter, accompanying
*OpenIntro Statistics* (4th edition) by David Diez, Mine
Çetinkaya-Rundel, and Christopher D Barr. Tutorials are built with the
learnr2 package: Quarto documents rendered to static web pages. Students
do the work in their own `analysis.qmd`, using AI, and submit evidence
of each step.

## Tutorials

- **Introduction to Data** (introduction-to-data): Chapter 1 —
  randomized experiments in the stent stroke trial, cases and variable
  types, random sampling methods, and observational studies versus
  causation

- **Summarizing Data** (summarizing-data): Chapter 2 — robust summaries,
  contingency tables, log transformations, and the malaria vaccine
  randomization test

- **Probability** (probability): Chapter 3 — conditional probability,
  independence, Bayes' theorem, random variables, portfolio variance,
  and continuous distributions

- **Distributions of Random Variables** (distributions): Chapter 4 —
  normal models, Z-scores, empirical checks, and geometric, binomial,
  negative binomial, and Poisson distributions

- **Foundations for Inference** (foundations-for-inference): Chapter 5 —
  point estimates, standard errors, the Central Limit Theorem,
  confidence intervals, hypothesis tests, p-values, and decision errors

- **Inference for Categorical Data** (inference-categorical): Chapter 6
  — sample size planning, unpooled intervals and pooled Z-tests for two
  proportions, and chi-square tests for one-way and two-way tables

- **Inference for Numerical Data** (inference-numerical): Chapter 7 —
  one-sample, paired, and two-sample t-inference, power curves, and
  ANOVA with Bonferroni multiple comparisons

- **Introduction to Linear Regression** (linear-regression): Chapter 8 —
  least squares lines, residuals, correlation, R-squared, high-leverage
  and influential outliers, and t-inference for regression slopes

- **Multiple and Logistic Regression** (multiple-logistic-regression):
  Chapter 9 — multiple regression, adjusted R-squared, backward
  elimination, model diagnostics, and logistic regression for callback
  probabilities

## Running Tutorials

To run a tutorial, use:
`learnr2::run_tutorial(name = "tutorial_name", package = "openintro.statistics")`

## See also

Useful links:

- <https://learnr2-tutorials.github.io/openintro.statistics/>

- <https://github.com/learnr2-tutorials/openintro.statistics>

- Report bugs at
  <https://github.com/learnr2-tutorials/openintro.statistics/issues>

## Author

**Maintainer**: David Kane <dave.kane@gmail.com>
([ORCID](https://orcid.org/0000-0002-6660-3934)) \[copyright holder\]

Authors:

- David Kane <dave.kane@gmail.com>
  ([ORCID](https://orcid.org/0000-0002-6660-3934)) \[copyright holder\]
