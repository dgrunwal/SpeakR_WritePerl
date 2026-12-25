# ch14_mtcars_lm.R - Chapter 14, in R.
# Run from the code folder: Rscript ch14_mtcars_lm.R
# Companion to ch14_mtcars_lm.pl.
# Checked with R 4.3.3.
mtcars <- read.delim("data/mtcars.tsv")
fit <- lm(mpg ~ wt + hp, data = mtcars)
print(signif(coef(summary(fit)), 4))
s <- summary(fit)
f <- s$fstatistic
cat(sprintf("R-squared %.4f, adjusted %.4f, p %.3g\n",
            s$r.squared, s$adj.r.squared,
            pf(f[1], f[2], f[3], lower.tail = FALSE)))

new <- data.frame(wt = c(2.5, 4.0), hp = c(100, 220))
cat("predicted mpg:", round(predict(fit, new), 1), "\n")

r <- residuals(fit)
i <- which.max(abs(r))
cat(sprintf("largest residual: %s (%.2f mpg)\n",
            names(r)[i], r[i]))

bigger <- lm(mpg ~ wt + hp + disp, data = mtcars)
a <- anova(fit, bigger)
cat(sprintf("adding disp: F = %.3f, p = %.3f\n",
            a$F[2], a$`Pr(>F)`[2]))

# Plain R has no vif(). From the definition:
x <- mtcars[c("wt", "hp", "disp")]
for (v in names(x)) {
  r2 <- summary(lm(reformulate(setdiff(names(x), v), v),
                   data = x))$r.squared
  cat(sprintf("VIF %-5s %.2f\n", v, 1 / (1 - r2)))
}
