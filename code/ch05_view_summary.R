# ch05_view_summary.R - Chapter 5: looking at data, in R.
# Run from the code folder: Rscript ch05_view_summary.R
# Companion to ch05_view_summary.pl. Checked with R 4.3.3.
hep <- read.csv("data/HepatitisCdata.csv", row.names = 1)

# head() and dim() together do the work of view().
cat(nrow(hep), "rows x", ncol(hep), "cols\n")
print(head(hep[, c("Age", "Sex", "ALB", "ALT")], 3))

# str() lists every column with its type.
str(hep[, c("Category", "Age", "Sex", "ALB")])

# summary() of the numeric columns, one block per column.
print(summary(hep[, c("Age", "ALB", "ALT", "CHOL")]))

# A text column needs table() to be summarised usefully.
print(table(hep$Category))

# capture.output() keeps the text instead of printing it.
txt <- capture.output(print(head(hep, 2)))
cat("Captured", sum(nchar(txt)), "characters\n")
