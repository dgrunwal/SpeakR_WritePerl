# ch16_mixed_models.R - Chapter 16, in R.
# Run from the code folder: Rscript ch16_mixed_models.R
# Companion to ch16_mixed_models.pl.
# Needs two extra packages:
# install.packages(c("lme4", "lmerTest"))
# Checked with R 4.3.3.
suppressPackageStartupMessages(library(lmerTest))
sleep <- read.csv("data/sleepstudy.csv")
m <- lmer(Reaction ~ Days + (Days | Subject), data = sleep)
d <- coef(summary(m))["Days", ]
cat(sprintf("Days: %.2f ms per day (SE %.2f, df %.1f)\n",
            d["Estimate"], d["Std. Error"], d["df"]))
s <- attr(VarCorr(m)$Subject, "stddev")
cat(sprintf("sd: intercept %.1f, slope %.2f\n", s[1], s[2]))

cbpp <- read.csv("data/glmer.cbpp.csv")
g <- glmer(prop ~ period + (1 | herd), data = cbpp,
           family = binomial, weights = size)
print(signif(coef(summary(g))[-1, c(1, 4)], 3))
cat(sprintf("between-herd sd %.3f\n",
            attr(VarCorr(g)$herd, "stddev")))
