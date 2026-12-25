# ch09_cor_hist_density.R - Chapter 9, in R.
# Run from the code folder:
#   Rscript ch09_cor_hist_density.R
# Companion to ch09_cor_hist_density.pl.
# Checked with R 4.3.3.
mtcars2 <- read.delim("data/mtcars.tsv")
wt  <- mtcars2$wt
mpg <- mtcars2$mpg

for (how in c("pearson", "spearman", "kendall")) {
  cat(how, round(cor(wt, mpg, method = how), 4), "\n")
}
cat("cov", round(cov(wt, mpg), 4), "\n")

# plot = FALSE returns the numbers and draws nothing.
h <- hist(mpg, breaks = 5, plot = FALSE)
print(h$breaks)
print(h$counts)

d <- density(mpg)
cat("bandwidth", round(d$bw, 3),
    " highest at", round(d$x[which.max(d$y)], 2), "\n")
