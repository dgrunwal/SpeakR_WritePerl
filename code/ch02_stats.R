# ch02_stats.R - Chapter 2: the same analysis as ch02_stats.pl, in R.
# Run from the code folder: Rscript ch02_stats.R
# Checked with R 4.3.3; output matches Stats::LikeR 0.3507.
data <- c(10, 20, 30, 40, 50)
cat("Data:", data, "\n")
cat("Mean:", mean(data), "\n")
cat("Median:", median(data), "\n")
cat("Standard Deviation:",
    format(sd(data), digits = 15), "\n")
