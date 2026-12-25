# ch13_cor_test_effects.R - Chapter 13, in R.
# Run from the code folder:
#   Rscript ch13_cor_test_effects.R
# Companion to ch13_cor_test_effects.pl.
# Checked with R 4.3.3.
mtcars <- read.delim("data/mtcars.tsv")
for (m in c("pearson", "spearman", "kendall")) {
  r <- cor.test(mtcars$wt, mtcars$mpg, method = m,
                exact = FALSE)
  cat(sprintf("%-8s estimate = %7.4f  p = %.3g\n",
              m, r$estimate, r$p.value))
}

# Plain R has no function for Cohen's d. The formulas:
x <- mtcars$mpg[mtcars$am == 1]
y <- mtcars$mpg[mtcars$am == 0]
n1 <- length(x); n2 <- length(y); df <- n1 + n2 - 2
s <- sqrt(((n1 - 1) * var(x) + (n2 - 1) * var(y)) / df)
d <- (mean(x) - mean(y)) / s
k <- sqrt(1 / n1 + 1 / n2)
f <- function(ncp, p) pt(d / k, df, ncp) - p
low  <- uniroot(f, c(-2, 10), p = 0.975, tol = 1e-9)$root
high <- uniroot(f, c(-2, 10), p = 0.025, tol = 1e-9)$root
cat(sprintf("Cohen's d = %.2f, %.2f to %.2f, g = %.2f\n",
            d, low * k, high * k,
            d * (1 - 3 / (4 * df - 1))))

wm <- mtcars$wt[mtcars$am == 1]
wa <- mtcars$wt[mtcars$am == 0]
cat(sprintf("SMD of weight = %.2f\n",
            (mean(wm) - mean(wa)) /
              sqrt((var(wm) + var(wa)) / 2)))
