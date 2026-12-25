# ch01_synopsis.R - Chapter 1: the same analysis as ch01_synopsis.pl, in R.
# Run from the code folder: Rscript ch01_synopsis.R
# Checked with R 4.3.3; output matches Stats::LikeR 0.3507.
patients <- read.csv("data/patients.csv")
summary(patients)
sbp <- patients$sbp
cat(sprintf("mean SBP %.1f (sd %.1f)\n", mean(sbp), sd(sbp)))
t <- t.test(sbp ~ arm, data = patients)
cat(sprintf("drug - placebo: t = %.2f, df = %.1f, p = %.3g\n", t$statistic, t$parameter, t$p.value))
fit <- lm(sbp ~ age + arm, data = patients)
print(summary(fit)$coefficients)
