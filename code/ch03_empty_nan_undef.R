# ch03_empty_nan_undef.R - Chapter 3: empty input and missing values, in R.
# Run from the code folder: Rscript ch03_empty_nan_undef.R
# Companion to ch03_empty_nan_undef.pl. Checked with R 4.3.3.
empty <- numeric(0)

# Empty input: R answers, and warns, where Stats::LikeR stops.
cat("min(empty)    =", suppressWarnings(min(empty)), "\n")
cat("sum(empty)    =", sum(empty), "\n")
cat("mean(empty)   =", mean(empty), "\n")
cat("median(empty) =", median(empty), "\n")

# NaN propagates, as it does in Stats::LikeR.
cat("mean(1, NaN, 3) =", mean(c(1, NaN, 3)), "\n")

# NA propagates too, until na.rm = TRUE drops it.
cat("mean(1, NA, 3)  =", mean(c(1, NA, 3)), "\n")
cat("  with na.rm    =", mean(c(1, NA, 3), na.rm = TRUE), "\n")

# Two patients in the Chapter 1 trial have no cholesterol reading.
patients <- read.csv("data/patients.csv")
cat("missing chol    =", sum(is.na(patients$chol)), "\n")
cat("mean chol       =", mean(patients$chol, na.rm = TRUE), "\n")
print(tapply(patients$chol, patients$arm, mean))
print(tapply(patients$chol, patients$arm, mean, na.rm = TRUE))

# lm() drops the incomplete rows without being asked.
fit <- lm(chol ~ age, data = patients)
cat("rows used by lm =", nobs(fit), "of", nrow(patients), "\n")
