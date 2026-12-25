# ch09_center_spread_shape.R - Chapter 9, in R.
# Run from the code folder:
#   Rscript ch09_center_spread_shape.R
# Companion to ch09_center_spread_shape.pl.
# Checked with R 4.3.3.
mtcars2 <- read.delim("data/mtcars.tsv")
mpg <- mtcars2$mpg

cat("n =", length(mpg), " sum =", sum(mpg),
    " min =", min(mpg), " max =", max(mpg), "\n")
cat("mean =", mean(mpg), " median =", median(mpg), "\n")
cat("sd =", sd(mpg), " var =", var(mpg), "\n")

# R's own mode() gives the storage type, not the mode.
cat("mode(cyl) =", mode(mtcars2$cyl), "\n")
counts <- table(mtcars2$cyl)
cat("most common:", names(counts)[counts == max(counts)],
    "\n")

print(quantile(mpg, c(0.25, 0.5, 0.75)))

# Base R has no skewness or kurtosis. These are type 2.
n  <- length(mpg)
m  <- function(k) mean((mpg - mean(mpg))^k)
g1 <- m(3) / m(2)^1.5
g2 <- m(4) / m(2)^2 - 3
cat("skew =", g1 * sqrt(n * (n - 1)) / (n - 2), "\n")
cat("kurtosis =", ((n + 1) * g2 + 6) * (n - 1) /
      ((n - 2) * (n - 3)), "\n")

print(rank(c(3, 1, 4, 1, 5)))
print(round(as.vector(scale(1:5)), 3))
