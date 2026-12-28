# ==========================================================
# Safe Shapiro-Wilk Normality Test Helper (shapiro_safe)
# ==========================================================
#
# What the Shapiro-Wilk test is:
#   A statistical test for normality that checks whether a numeric
#   vector (for example, ultramarathon speeds or biomarker levels) is
#   consistent with coming from a normal distribution, returning a W
#   statistic and a p-value. In biology coursework, it helps students
#   decide whether parametric methods (such as a standard t-test) are
#   reasonable or whether non-parametric tests and visual checks
#   (histograms, Q-Q plots) are safer.
#
# Why we run a "safe" version:
#   Calling shapiro.test() directly on raw student datasets often
#   breaks or produces confusing errors:
#     - Missing values (NA) can trip up length checks or pipelines.
#     - Sample sizes under 3 are too small for the test and error out.
#     - Very large cohorts (such as multi-year ultramarathon tables
#       with > 5,000 rows) hit sample-size limits in base R, and at
#       huge n even trivial deviations become significant.
#
# This helper replaces the earlier roxygen2 wrapper with the direct
# dissertation style from Updated_Code_Wk19.qmd, keeping basic
# guardrails without extra package-tooling overhead.
#
# Safely run a Shapiro-Wilk test on a numeric vector
shapiro_safe <- function(vec) {
  vec <- vec[!is.na(vec)]
  n <- length(vec)
  if (n < 3) {
    warning("Not enough data.")
    return(NA)
  } else if (n > 5000) {
    vec <- sample(vec, 5000)
    message("Sampled 5000 values.")
  }
  shapiro.test(vec)
}
