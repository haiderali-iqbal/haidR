# ==========================================================
# Standard Error of the Mean Helper (calc_se)
# ==========================================================
#
# Calculates the standard error of the mean (SEM) as SD / sqrt(n)
# after stripping missing values, matching the error-bar workflow
# in Updated_Code_Wk19.qmd.
#
# Why this exists for undergraduate students:
# Base R does not ship with a built-in SEM function, so learners
# often either compute it inline inside summarise() or confuse the
# spread of individual observations (SD) with the precision of the
# group mean (SEM). Wrapping the formula here keeps grouped
# summaries readable and guards against edge cases such as empty,
# all-NA, or single-observation vectors.
#
# Arguments:
#   x: Numeric vector (for example, athlete_average_speed).
#
# Returns:
#   A single numeric value giving SEM, or NA_real_ with a warning
#   when fewer than two non-missing values are available.
calc_se <- function(x) {
  x_clean <- x[!is.na(x)]
  n <- length(x_clean)
  if (n < 2) {
    warning("Not enough non-missing values to compute standard error.")
    return(NA_real_)
  }
  sd(x_clean) / sqrt(n)
}
