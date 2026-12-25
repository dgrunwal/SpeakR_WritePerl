# ch16_prcomp.R - Chapter 16, in R.
# Run from the code folder: Rscript ch16_prcomp.R
# Companion to ch16_prcomp.pl.
# Checked with R 4.3.3.
cars <- read.delim("data/mtcars.tsv", row.names = 1)
x <- cars[, c("mpg", "wt", "hp", "disp")]
pca <- prcomp(x, scale. = TRUE)
print(summary(pca))
print(round(pca$rotation, 3))

# The biplot is one call. This writes it to a file.
pdf("biplot.pdf")
biplot(pca)
invisible(dev.off())
