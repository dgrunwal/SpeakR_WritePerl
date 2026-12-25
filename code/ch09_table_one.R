# ch09_table_one.R - Chapter 9: a "Table 1" in plain R.
# Run from the code folder: Rscript ch09_table_one.R
# Companion to ch09_table_one.pl. Checked with R 4.3.3.
trial <- read.csv("data/patients.csv")

# Numbers: mean (sd) in each arm, and Welch's t-test.
for (v in c("age", "bmi", "chol")) {
  f <- function(x) sprintf("%.2f (%.2f)",
                           mean(x, na.rm = TRUE),
                           sd(x, na.rm = TRUE))
  cells <- tapply(trial[[v]], trial$arm, f)
  p <- t.test(trial[[v]] ~ trial$arm)$p.value
  cat(sprintf("%-7s %-15s %-15s p = %.4f\n",
              v, cells["drug"], cells["placebo"], p))
}

# Categories: n (percent), and a chi-squared test.
for (v in c("sex", "smoker")) {
  n   <- table(trial[[v]], trial$arm)
  pct <- 100 * prop.table(n, 2)
  p   <- chisq.test(n)$p.value
  cat(sprintf("%-37s p = %.4f\n", v, p))
  for (level in rownames(n)) {
    cat(sprintf("  %-5s %2d (%.1f%%)      %2d (%.1f%%)\n",
                level, n[level, "drug"],
                pct[level, "drug"], n[level, "placebo"],
                pct[level, "placebo"]))
  }
}
print(summary(trial$bmi))
