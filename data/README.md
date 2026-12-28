# Data Folder Notes

Large raw and merged datasets are kept locally rather than committed to the repository.

## Expected Local Files

- `TWO_CENTURIES_OF_UM_RACES.csv` (~827 MB): Ultramarathon race entries used in the data cleaning, visualisation, and hypothesis-testing vignettes. Download from Kaggle (`https://www.kaggle.com/datasets/aiaiaidavid/the-big-dataset-of-ultra-marathon-running`, second file).
- `NHANES_merged_data.csv`: Merged NHANES demographic and lipid panel export used for Friedewald LDL calculations and PCA. Can be reproduced via `nhanesA` (`DEMO_H`, `TCHOL_H`, `HDL_H`, `TRIGLY_H`) as shown in Chapter 4. Related NHANES studies referenced during project work: `https://bmcmedicine.biomedcentral.com/articles/10.1186/s12916-024-03536-3` and `https://link.springer.com/article/10.1186/s13098-023-01117-7`.

## Working with `here()`

Place local copies inside `data/` so `here("data", ...)` resolves cleanly from the project root without hard-coded paths.
