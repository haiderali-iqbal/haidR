#' Safely Run a Shapiro-Wilk Normality Test
#'
#' Wraps [stats::shapiro.test()] with defensive checks for non-numeric input,
#' missing values, small sample sizes (`n < 3`), and large sample sizes
#' (`n > max_n`), which otherwise error or produce noisy warnings in
#' introductory coursework.
#'
#' @param x A numeric vector of observations (for example, finishing times or
#'   biomarker concentrations).
#' @param max_n Maximum sample size passed to [stats::shapiro.test()]. When the
#'   number of non-missing observations exceeds `max_n`, a reproducible random
#'   subsample is drawn.
#' @param seed Optional integer seed used when subsampling large vectors.
#'
#' @return A list containing:
#'   - `method`: Test label or skip message.
#'   - `statistic`: Shapiro-Wilk `W` statistic, or `NA_real_` when skipped.
#'   - `p_value`: Test p-value, or `NA_real_` when skipped.
#'   - `n_raw`: Total length of `x` before removing `NA` values.
#'   - `n_na`: Number of missing (`NA`) values removed from `x`.
#'   - `n_used`: Number of observations passed to [stats::shapiro.test()], or
#'     the non-missing count when skipped.
#'   - `note`: Short summary explaining whether the full vector was tested,
#'     subsampled, or skipped.
#' @export
shapiro_safe <- function(x, max_n = 5000L, seed = 123L) {
  if (!is.numeric(x)) {
    stop("`x` must be a numeric vector.", call. = FALSE)
  }

  n_raw <- length(x)
  n_na <- sum(is.na(x))
  x_clean <- x[!is.na(x)]
  n_clean <- length(x_clean)

  if (n_clean < 3L) {
    return(list(
      method = "Shapiro-Wilk normality test (skipped)",
      statistic = NA_real_,
      p_value = NA_real_,
      n_raw = n_raw,
      n_na = n_na,
      n_used = n_clean,
      note = "Fewer than 3 non-missing observations."
    ))
  }

  note <- paste0("Ran on all ", n_clean, " non-missing observations.")
  x_test <- x_clean

  if (n_clean > max_n) {
    set.seed(seed)
    x_test <- sample(x_clean, size = max_n)
    note <- paste0(
      "Subsampled from ", n_clean, " non-missing observations to n = ", max_n, "."
    )
  }

  res <- stats::shapiro.test(x_test)

  list(
    method = res$method,
    statistic = unname(res$statistic),
    p_value = res$p_value,
    n_raw = n_raw,
    n_na = n_na,
    n_used = length(x_test),
    note = note
  )
}
