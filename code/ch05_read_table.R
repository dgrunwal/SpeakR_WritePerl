# ch05_read_table.R - Chapter 5: reading files, in R.
# Run from the code folder: Rscript ch05_read_table.R
# Companion to ch05_read_table.pl. Checked with R 4.3.3.

# 1) CSV to a data frame. R reads the text NA as missing by default.
titanic <- read.csv("data/titanic.csv")
cat("titanic:", class(titanic), "with", nrow(titanic), "rows\n")
cat("missing fares:", sum(is.na(titanic$fare)), "\n")

# 2) The header is one name short, so read.delim uses the first
#    column as row names (auto_row_names in Perl).
mtcars <- read.delim("data/mtcars.tsv")
cat("Mazda RX4 mpg =", mtcars["Mazda RX4", "mpg"], "\n")

# 3) A data frame already stores its columns together.
cat("first five mpg values:", mtcars$mpg[1:5], "\n")

# 4) Base R has no filter while reading: read all, then subset.
hep <- read.csv("data/HepatitisCdata.csv", row.names = 1)
women <- subset(hep, Sex == "f")
cat("HepatitisC:", nrow(women), "female rows kept of",
    nrow(hep), "\n")

# 5) The first rows, in the order of the file.
print(head(mtcars[, c("mpg", "cyl", "hp", "wt")], 5))
