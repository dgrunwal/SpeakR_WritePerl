# ch11_t_tests.R - Chapter 11, in R.
# Run from the code folder: Rscript ch11_t_tests.R
# Companion to ch11_t_tests.pl.
# Checked with R 4.3.3.
x <- c(5.1, 4.9, 5.6, 5.8, 6.0, 5.3, 5.7, 6.1)
y <- c(4.4, 4.9, 4.7, 5.0, 4.6, 5.2, 4.8, 4.5)

show <- function(name, r) {
  cat(sprintf("%-7s t = %.3f, df = %.4g, p = %.4g\n",
              name, r$statistic, r$parameter, r$p.value))
}
w <- t.test(x, y)
show("Welch:", w)
cat(sprintf("        95%% CI [%.3f, %.3f]\n",
            w$conf.int[1], w$conf.int[2]))
show("Pooled:", t.test(x, y, var.equal = TRUE))
show("Paired:", t.test(x, y, paired = TRUE))
show("mu > 5:", t.test(x, mu = 5,
                       alternative = "greater"))

v <- var.test(x, y)
cat(sprintf("F test of variances: F = %.3f, p = %.4g\n",
            v$statistic, v$p.value))
n <- power.t.test(delta = 0.5, sd = 1, power = 0.8)$n
cat(sprintf("power.t.test: n = %.1f per group\n", n))
