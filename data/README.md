# Data Folder Notes

Large raw and merged datasets are kept locally rather than committed to the
repository.

## Expected Local Files

- `TWO_CENTURIES_OF_UM_RACES.csv`: Ultramarathon race entries used in the
  data cleaning, visualisation, and hypothesis-testing vignettes.
- `NHANES_merged_data.csv`: Merged NHANES demographic and lipid panel export
  used for Friedewald LDL calculations and PCA.

## Working with `here()`

Place local copies inside `data/` so `here("data", ...)` resolves cleanly
from the project root without hard-coded paths.
