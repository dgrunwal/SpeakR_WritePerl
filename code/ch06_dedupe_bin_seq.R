# ch06_dedupe_bin_seq.R - Chapter 6: duplicates, bins
# and sequences, in R.
# Run from the code folder: Rscript ch06_dedupe_bin_seq.R
# Companion to ch06_dedupe_bin_seq.pl. Checked with R 4.3.3.

# duplicated() marks every repeat after the first.
df <- data.frame(id = c(1, 1, 2), v = c("a", "b", "c"))
first <- df[!duplicated(df$id), ]
last <- df[!duplicated(df$id, fromLast = TRUE), ]
cat("keep first:", paste0(first$id, first$v), "\n")
cat("keep last :", paste0(last$id, last$v), "\n")

# unique() keeps the first of each value, in order.
cat("unique:", unique(c("b", "a", "b", "c", "a")), "\n")

# Equal-count bins: quantile() for edges, cut() for codes.
ages <- c(22, 25, 31, 38, 41, 47, 52, 58, 63, 70)
edges <- quantile(ages, seq(0, 1, 0.25))
bins <- cut(ages, edges, include.lowest = TRUE,
            labels = FALSE)
cat("quartile edges:", edges, "\n")
cat("bin of each age:", bins, "\n")

# A sequence.
cat("seq(1, 2, 0.25):", seq(1, 2, 0.25), "\n")

# Base R has no chunk(); split() by a group number.
parts <- split(1:10, rep(1:3, c(3, 3, 4)))
groups <- sapply(parts, paste, collapse = " ")
cat("chunk into 3 parts:",
    paste(groups, collapse = " | "), "\n")
