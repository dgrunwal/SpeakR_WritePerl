# ch04_four_shapes.R - Chapter 4: the four shapes, as R sees them.
# Run from the code folder: Rscript ch04_four_shapes.R
# Companion to ch04_four_shapes.pl. Checked with R 4.3.3.

# HoA: an R data frame is a list of equal-length columns.
df <- data.frame(name = c("Ann", "Bob", "Cy"),
                 age  = c(34, 51, 47),
                 wt   = c(61.2, 80.5, 72.0))
cat("data frame: ", nrow(df), "rows,", ncol(df), "cols, stored as a",
    typeof(df), "\n")
cat("  colnames:", colnames(df), "\n")
cat("  rownames:", rownames(df), "\n")

# HoH: the same data frame with the names moved into the row names.
named <- data.frame(df[, c("age", "wt")], row.names = df$name)
cat("named rows: ", nrow(named), "rows,", ncol(named), "cols\n")
cat("  rownames:", rownames(named), "\n")
cat("  Bob's age:", named["Bob", "age"], "\n")

# AoH: a list with one small list per row.
rows <- lapply(seq_len(nrow(df)), function(i) as.list(df[i, ]))
cat("list of rows:", length(rows), "rows; row 2 is",
    rows[[2]]$name, rows[[2]]$age, rows[[2]]$wt, "\n")

# AoA: a matrix. It can hold only one type, so numbers become text.
m <- as.matrix(df)
cat("matrix:      ", nrow(m), "x", ncol(m), "of type", typeof(m), "\n")
