# haidR

A work-in-progress R package and tutorial companion for undergraduate biological science students.

## About the Author

My name is Haider Ali Iqbal. I completed a BSc (Hons) in Biomedical Science at the University of Huddersfield, where I'm now studying for an MSc in Biomedical and Analytical Science.

Inspired by the workflow-first approach of BrykLab's `huddR`, I started building `haidR` around the exact R pipelines I developed during my final-year honours dissertation, *Biological Sex Differences and the Limits of Human Endurance: A Bioinformatics Approach to Ultramarathon Data*. My goal is twofold: to give undergraduate biological science students an approachable, practical introduction to reproducible data analysis in R, and to create a clear, well-annotated reference that I can return to whenever I need to refresh a function or workflow.

## What `haidR` Covers

Rather than treating coding as an abstract computer science exercise, every chapter and helper function is built around genuine biological and clinical datasets drawn directly from my undergraduate research project (*Biological Sex Differences and the Limits of Human Endurance: A Bioinformatics Approach to Ultramarathon Data*), including ultramarathon endurance records and NHANES clinical lipid panels.

The curriculum and package structure cover:

- **Workspace and Data Hygiene:** Setting up reproducible RStudio projects with `here`, importing CSV files, and standardising column names with `janitor`.
- **Data Wrangling:** Cleaning messy strings (`parse_number`, `str_extract`), standardising units with `case_when`, filtering records (`filter`), and handling missing data (`drop_na`).
- **Data Visualisation:** Building clear, colourblind-friendly figures with `ggplot2` and `viridisLite`, binning continuous variables (`cut`), creating grouped summaries (`group_by`, `summarise`), and plotting error bars (SD vs SEM).
- **Statistical Testing and Defensive Programming:** Checking normality with `shapiro_safe()` (a dissertation-style helper around `shapiro.test()` that drops `NA` values, warns on small samples, and samples large vectors) and running Welch's two-sample t-tests.
- **Clinical and Multivariate Analysis:** Merging multi-panel NHANES tables (`left_join`), calculating LDL cholesterol via the Friedewald equation, and running Principal Component Analysis (`prcomp`).

## Core Packages Used

- `tidyverse` (`dplyr`, `tidyr`, `ggplot2`, `readr`, `stringr`)
- `rstatix`
- `janitor`
- `here`
- `viridisLite`
- `nhanesA`

## Repository Roadmap

- [x] Initialise repository and `README.md`
- [x] Add `DESCRIPTION` file and package metadata
- [x] Add MIT `LICENSE` file
- [x] Add `R/shapiro_safe.R` dissertation-style helper with explanatory comments
- [x] Add `R/calc_se.R` helper for SEM error bars with explanatory notes
- [x] Add `vignettes/chapter_1_data_hygiene.Rmd`
- [x] Add `vignettes/chapter_2_visualization.Rmd`
- [x] Add `vignettes/chapter_3_statistics.Rmd`
- [x] Add `vignettes/chapter_4_nhanes_and_pca.Rmd`
- [x] Add `data/README.md` documenting local datasets
- [ ] Audit `DESCRIPTION` dependencies and run a local RStudio smoke test

## Acknowledgements

The repository structure and workflow-first teaching style of `haidR` were inspired by BrykLab's `huddR` (Jarek Bryk, MIT License). All biomedical examples, scripts, and tutorial chapters in this repository are maintained separately for `haidR`, and are owned by Haider Ali Iqbal.

## How to Use This Repository

While `haidR` is under active development, you can browse the `.Rmd` tutorial chapters directly in the `vignettes/` folder or inspect the helper functions in `R/` and adapt them in RStudio.
