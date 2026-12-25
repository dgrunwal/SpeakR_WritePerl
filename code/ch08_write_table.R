# ch08_write_table.R - Chapter 8: writing results, in R.
# Run from the code folder: Rscript ch08_write_table.R
# Companion to ch08_write_table.pl. Checked with R 4.3.3.
out <- tempdir()
mtcars2 <- read.delim("data/mtcars.tsv")

# 1) Mean and sd of mpg, and mean hp, by cylinders.
by <- function(x, f) as.vector(tapply(x, mtcars2$cyl, f))
by_cyl <- data.frame(cyl      = c(4, 6, 8),
                     hp       = by(mtcars2$hp, mean),
                     mpg_mean = by(mtcars2$mpg, mean),
                     mpg_sd   = by(mtcars2$mpg, sd))
csv <- file.path(out, "mpg_by_cyl.csv")
write.csv(by_cyl, csv, row.names = FALSE)
write.table(by_cyl, file.path(out, "mpg_by_cyl.tsv"),
            sep = "\t", row.names = FALSE, quote = FALSE)
print(read.csv(csv))

# 2) Row names become a column when we make them one.
taxa <- data.frame(taxid = c("10090", "9606"),
                   species = c("Mus musculus",
                               "Homo sapiens"))
tsv <- file.path(out, "taxa.tsv")
write.table(taxa, tsv, sep = "\t", row.names = FALSE,
            quote = FALSE)
print(read.delim(tsv))

# 3) R writes NA for a missing value, unless told not to.
x <- data.frame(x = c(1, NA, 3))
write.csv(x, file.path(out, "na.csv"), row.names = FALSE)
cat(readLines(file.path(out, "na.csv")), sep = " / ")
cat("\n")
write.csv(x, file.path(out, "blank.csv"),
          row.names = FALSE, na = "")
cat(readLines(file.path(out, "blank.csv")), sep = " / ")
cat("\nrows read back:",
    nrow(read.csv(file.path(out, "blank.csv"))), "\n")

# 4) Leading zeros are lost when R guesses the type.
ids <- data.frame(id = c("007", "012"))
f <- file.path(out, "ids.csv")
write.csv(ids, f, row.names = FALSE)
print(read.csv(f)$id)
print(read.csv(f, colClasses = "character")$id)
