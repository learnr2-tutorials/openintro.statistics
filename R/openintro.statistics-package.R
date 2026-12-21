#' Tutorials for OpenIntro Statistics
#'
#' A collection of interactive tutorials, one per chapter, accompanying
#' *OpenIntro Statistics* (4th edition) by David Diez, Mine Çetinkaya-Rundel,
#' and Christopher D Barr. Tutorials are built with the learnr2 package: Quarto
#' documents rendered to static web pages. Students do the work in their own
#' `analysis.qmd`, using AI, and submit evidence of each step.
#'
#' @description
#' The openintro.statistics package provides interactive tutorials covering a
#' classical introductory statistics course, worked through in R.
#'
#' @section Tutorials:
#' \itemize{
#'   \item \strong{Introduction to Data} (introduction-to-data): Chapter 1 --- randomized experiments in the stent stroke trial, cases and variable types, random sampling methods, and observational studies versus causation
#'   \item \strong{Summarizing Data} (summarizing-data): Chapter 2 --- robust summaries, contingency tables, log transformations, and the malaria vaccine randomization test
#'   \item \strong{Probability} (probability): Chapter 3 --- conditional probability, independence, Bayes' theorem, random variables, portfolio variance, and continuous distributions
#'   \item \strong{Distributions of Random Variables} (distributions): Chapter 4 --- normal models, Z-scores, empirical checks, and geometric, binomial, negative binomial, and Poisson distributions
#'   \item \strong{Foundations for Inference} (foundations-for-inference): Chapter 5 --- point estimates, standard errors, the Central Limit Theorem, confidence intervals, hypothesis tests, p-values, and decision errors
#'   \item \strong{Inference for Categorical Data} (inference-categorical): Chapter 6 --- sample size planning, unpooled intervals and pooled Z-tests for two proportions, and chi-square tests for one-way and two-way tables
#'   \item \strong{Inference for Numerical Data} (inference-numerical): Chapter 7 --- one-sample, paired, and two-sample t-inference, power curves, and ANOVA with Bonferroni multiple comparisons
#'   \item \strong{Introduction to Linear Regression} (linear-regression): Chapter 8 --- least squares lines, residuals, correlation, R-squared, high-leverage and influential outliers, and t-inference for regression slopes
#'   \item \strong{Multiple and Logistic Regression} (multiple-logistic-regression): Chapter 9 --- multiple regression, adjusted R-squared, backward elimination, model diagnostics, and logistic regression for callback probabilities
#' }
#'
#' @section Running Tutorials:
#' To run a tutorial, use:
#' \code{learnr2::run_tutorial(name = "tutorial_name", package = "openintro.statistics")}
#'
#' @importFrom learnr2 question
#'
#' @keywords internal
"_PACKAGE"
