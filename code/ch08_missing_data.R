# ch08_missing_data.R - Chapter 8: missing data, in R.
# Run from the code folder: Rscript ch08_missing_data.R
# Companion to ch08_missing_data.pl. Checked with R 4.3.3.
df <- data.frame(A = c(1, 2, NA, 4),
                 B = c(1, NA, 3, 4),
                 C = c(NA, 2, 4, 8))

# 1) Drop the rows in which A or B is missing.
print(df[complete.cases(df[, c("A", "B")]), ])
cat("na.omit keeps", nrow(na.omit(df)), "row\n")

# 2) Fill every gap with 0, then only those in A.
zero <- df
zero[is.na(zero)] <- 0
print(zero)
only_a <- df
only_a$A[is.na(only_a$A)] <- -1
print(only_a)

# 3) Carry the last value forward, or the next one back.
# cummax() gives the position of the last known value.
carry <- function(x) {
  last <- cummax(ifelse(is.na(x), 0, seq_along(x)))
  c(NA, x)[last + 1]
}
v <- c(1, NA, NA, 4, NA)
cat("ffill:", carry(v), "\n")
cat("bfill:", rev(carry(rev(v))), "\n")

# 4) A straight line, with unequal steps.
x <- c(0, 1, 3, 4)
y <- c(0, NA, NA, 10)
cat("interpolate:", approx(x, y, xout = x)$y, "\n")
