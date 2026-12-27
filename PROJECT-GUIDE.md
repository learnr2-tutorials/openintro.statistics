# Project guide: openintro.statistics

`openintro.statistics` is a learnr2 tutorial package with one tutorial
per chapter of *OpenIntro Statistics* (4th edition), covering a
classical introductory statistics course (data collection, exploratory
summaries, probability, distributions, inference for proportions and
means, and linear and logistic regression) worked through in R.

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

This file is the package’s `PROJECT-GUIDE.md`, which the guide requires
of every collection (§1, *The project guide*). It says only what is
specific to this package: its source, what the guide leaves to the
project, and the departures. `CLAUDE.md` only imports it. Both are
build-ignored.

## The source

**[*OpenIntro Statistics*](https://www.openintro.org/book/os/)** (4th
edition, 2019) by David Diez, Mine Çetinkaya-Rundel, and Christopher D
Barr. Its LaTeX source is
[OpenIntroStat/openintro-statistics](https://github.com/OpenIntroStat/openintro-statistics),
one directory per chapter (`ch_intro_to_data/` through
`ch_regr_mult_and_log/`). The book is distributed as a single PDF with
no separate HTML chapter pages, so each tutorial links its chapter to
the chapter’s folder on GitHub
(`https://github.com/OpenIntroStat/openintro-statistics/tree/master/<ch_dir>`)
and links the book to <https://www.openintro.org/book/os/>.

**License: [CC BY-SA
3.0](https://github.com/OpenIntroStat/openintro-statistics/blob/master/LICENSE.md).**
The guide’s *copy and adapt* rules apply (§7, *The source’s license*):
we copy and adapt the book’s sentences (without quotation marks) and
acknowledge in the last paragraph of each tutorial’s Summary with the
BY-SA 3.0 sentence, linking
<https://creativecommons.org/licenses/by-sa/3.0/>. Unlike *Introduction
to Modern Statistics*, *OpenIntro Statistics* has no chapter-ending
review summary paragraph, so the tutorials’ Summary sections omit that
paragraph. OpenIntro’s branding, logo, and book covers, and third-party
photos credited elsewhere, are not covered by the book’s license and are
not included.

## What this package sets

- **Reference tutorial:** `inst/tutorials/introduction-to-data/`. Copy
  its patterns.
- **Students arrive** having done `vscode.tutorials` through its Quarto
  tutorial.
- **Data** comes from the book’s R packages: **openintro**, **usdata**,
  and **cherryblossom**. Where a chapter presents data only as counts or
  summary tables (such as the 19-dolphin Taiji mercury sample in Chapter
  7), the tutorial ships a small CSV in `data/` with a
  `data/README.txt`.
- **Mathematical models checked by simulation in R.** Unlike
  *Introduction to Modern Statistics*, *OpenIntro Statistics* introduces
  probability and normal/t/chi-square mathematical models directly
  (Chapters 3–7), with randomization appearing in Chapter 2’s malaria
  case study. Our tutorials compute the book’s exact normal, binomial,
  Poisson, t, chi-square, and F calculations in R and check key sampling
  distributions by simulation (`set.seed(1)`).
- **Help-page exercises:** each of the first three tutorials (Chapters 1
  to 3) has exactly one help-page exercise (`?<dataset>`) on a dataset
  whose documentation adds substantive context; Chapters 4 to 9 have
  none.

## Chapters and tutorials

1.  `introduction-to-data` — Chapter 1: Introduction to Data (`stent30`
    / `stent365`, `loan50`, `county`)
2.  `summarizing-data` — Chapter 2: Summarizing Data (`loan50` /
    `county`, `malaria` randomization test)
3.  `probability` — Chapter 3: Probability (`smallpox` /
    `family_college`, `stocks_18` / `fcid`)
4.  `distributions` — Chapter 4: Distributions of Random Variables
    (`possum`, `ami_occurrences` & binomial/geometric models)
5.  `foundations-for-inference` — Chapter 5: Foundations for Inference
    (`pew_energy_2018`, `ebola_survey` / `nuclear_survey`)
6.  `inference-categorical` — Chapter 6: Inference for Categorical Data
    (`cpr` / `mammogram`, `ask` / `diabetes2`)
7.  `inference-numerical` — Chapter 7: Inference for Numerical Data
    (`run17` / `ucla_textbooks_f18`, `stem_cells` / `mlb_players_18`)
8.  `linear-regression` — Chapter 8: Introduction to Linear Regression
    (`possum`, `elmhurst` / `midterms_house`)
9.  `multiple-logistic-regression` — Chapter 9: Multiple and Logistic
    Regression (`mariokart` / `loans_full_schema`, `resume`)

- **Voice questions:** every tutorial has three
  (`allow_audio = TRUE, allow_text = FALSE, max_seconds = 45`), usually
  one after each topic’s finished plot and one on a recent knowledge
  drop. The Introduction tells students to open the tutorial in Chrome
  or Edge.

## Departures from the guide

None.
