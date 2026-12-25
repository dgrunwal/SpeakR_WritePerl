# ch16_survival.R - Chapter 16, in R.
# Run from the code folder: Rscript ch16_survival.R
# Companion to ch16_survival.pl.
# The package survival comes with R.
# Checked with R 4.3.3.
library(survival)
time <- c(6, 6, 6, 7, 10, 13, 16, 22, 23, 6, 9, 10, 11,
          17, 19, 20, 25, 32,
          1, 1, 2, 2, 3, 4, 4, 5, 5, 8, 8, 8, 8, 11, 11,
          12, 12, 15)
status <- c(1, 1, 1, 0, 1, 1, 1, 1, 1, rep(0, 9),
            rep(1, 18))
arm <- rep(c("treatment", "placebo"), each = 18)
age <- c(45, 52, 61, 38, 57, 49, 66, 41, 55, 50, 63,
         47, 59, 44, 53, 60, 39, 58,
         62, 48, 55, 51, 67, 43, 59, 46, 54, 61, 49,
         57, 42, 64, 50, 56, 53, 47)

km <- survfit(Surv(time, status) ~ arm)
print(summary(km)$table[, "median"])

lr <- survdiff(Surv(time, status) ~ arm)
cat(sprintf("log-rank: chi2 = %.2f\n", lr$chisq))

treat <- as.integer(arm == "treatment")
cox <- coxph(Surv(time, status) ~ treat + age)
s <- coef(summary(cox))
cat(sprintf("%-5s  HR %.3f  p = %.3g\n", rownames(s),
            s[, "exp(coef)"], s[, "Pr(>|z|)"]), sep = "")
