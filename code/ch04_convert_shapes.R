# ch04_convert_shapes.R - Chapter 4: reshaping and extracting, in R.
# Run from the code folder: Rscript ch04_convert_shapes.R
# Companion to ch04_convert_shapes.pl. Checked with R 4.3.3.
df <- data.frame(id = c("p1", "p2", "p3"), kd = c(12.4, 8.1, 15.0),
                 chain = c("A", "B", "A"))

# A column (avals and vals in Perl).
cat("kd column     :", df$kd, "\n")

# Columns to rows and back (hoa2aoh and aoh2hoa).
rows <- lapply(seq_len(nrow(df)), function(i) as.list(df[i, ]))
back <- do.call(rbind, lapply(rows, as.data.frame))
cat("row 1 id      :", rows[[1]]$id, "\n")
cat("round trip ok :", identical(back$kd, df$kd), "\n")

# Rows looked up by name (aoh2hoh and hoa2hoh).
by_id <- df
rownames(by_id) <- df$id
cat("p2 kd         :", by_id["p2", "kd"], "\n")

# Repeated row names are an error, as repeated keys are in Perl.
msg <- tryCatch({ rownames(by_id) <- c("p1", "p1", "p3"); "accepted" },
                error = function(e) conditionMessage(e),
                warning = function(w) conditionMessage(w))
cat("duplicate id  :", msg, "\n")

# Counts to a two-column table and back (h2aoh and df2h).
counts <- table(df$chain)
tbl <- data.frame(chain = names(counts), n = as.vector(counts))
h <- setNames(tbl$n, tbl$chain)
cat("round trip    : A =", h[["A"]], " B =", h[["B"]], "\n")

# matrix() fills down the columns; t() swaps rows and columns.
m <- matrix(1:6, nrow = 2)
print(m)
print(t(m))

# Every column against every other (col2col with cor).
d <- data.frame(height = c(150, 160, 170, 180),
                weight = c(50, 58, 69, 80), age = c(20, 35, 30, 50))
print(round(cor(d), 4))
