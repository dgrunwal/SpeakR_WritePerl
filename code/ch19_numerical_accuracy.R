# ch19_numerical_accuracy.R - Chapter 19, in R.
# Run from the code folder:
#   Rscript ch19_numerical_accuracy.R
# Companion to ch19_numerical_accuracy.pl.
# Checked with R 4.3.3.

# 1) A sum in long double, and a plain loop
x <- c(1e16, 1, -1e16, 1)
naive <- 0
for (v in x) naive <- naive + v
cat(sprintf("naive mean  %g\n", naive / length(x)))
cat(sprintf("mean        %g\n", mean(x)))

# 2) Tails: subtracted, and asked for directly
cat(sprintf("1 - pf(900, 1, 100)  %g\n",
            1 - pf(900, 1, 100)))
cat(sprintf("the upper tail of F  %g\n",
            pf(900, 1, 100, lower.tail = FALSE)))
cat(sprintf("2 * (1 - pnorm(9))   %g\n",
            2 * (1 - pnorm(9))))
cat(sprintf("2 * pnorm(-9)        %g\n", 2 * pnorm(-9)))

# 3) A regression with almost no noise
x <- 1:30
y <- 2 * x + 1 + 1e-6 * sin(x)
f <- summary(lm(y ~ x))$fstatistic
cat(sprintf("p of the regression  %g\n",
            pf(f[1], f[2], f[3], lower.tail = FALSE)))
