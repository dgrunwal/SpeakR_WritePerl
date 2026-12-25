# ch11_nonparametric.R - Chapter 11, in R.
# Run from the code folder:
#   Rscript ch11_nonparametric.R
# Companion to ch11_nonparametric.pl.
# Checked with R 4.3.3.
x <- c(1.83, 0.50, 1.62, 2.48, 1.68,
       1.88, 1.55, 3.06, 1.30)
y <- c(0.878, 0.647, 0.598, 2.05, 1.06,
       1.29, 1.06, 3.14, 1.29)
show <- function(name, r) {
  cat(sprintf("%-15s %.4f, p = %.4g\n",
              name, r$statistic, r$p.value))
}
show("Signed rank",    wilcox.test(x, y, paired = TRUE))
show("KS",             ks.test(x, y))
show("Shapiro-Wilk",   shapiro.test(x))

airway <- list(
  normal     = c(2.9, 3.0, 2.5, 2.6, 3.2),
  obstructed = c(3.8, 2.7, 4.0, 2.4),
  asbestosis = c(2.8, 3.4, 3.7, 2.2, 2.0))
show("Kruskal-Wallis", kruskal.test(airway))

m <- matrix(c(7.0, 5.3, 4.9,
              9.9, 5.7, 7.6,
              8.5, 4.7, 5.5,
              5.1, 3.5, 2.8), ncol = 3, byrow = TRUE)
show("Friedman",       friedman.test(m))

# Plain R has no Dunn test. This is its formula,
# for groups of equal size.
values <- c(2.1, 3.4, 1.9, 5.6, 4.2,
            6.1, 7.3, 5.9, 8.2, 6.6,
            3.3, 4.4, 2.2, 3.3, 5.5)
group <- rep(c("A", "B", "C"), each = 5)
r    <- rank(values)
n    <- length(r)
ties <- table(values)
s2   <- n * (n + 1) / 12 -
        sum(ties^3 - ties) / (12 * (n - 1))
m    <- tapply(r, group, mean)
z <- c(m["A"] - m["B"], m["A"] - m["C"],
       m["B"] - m["C"]) / sqrt(s2 * 2 / 5)
p <- p.adjust(2 * pnorm(-abs(z)), method = "BH")
cat(sprintf("Dunn %s  z = %6.3f  adj p = %.4f\n",
            c("A - B", "A - C", "B - C"), z, p), sep = "")
