# ch07_join_reshape.R - Chapter 7: joining, reshaping
# and sets, in R.
# Run from the code folder: Rscript ch07_join_reshape.R
# Companion to ch07_join_reshape.pl. Checked with R 4.3.3.
emp <- data.frame(id = 1:3,
                  name = c("Alice", "Bob", "Cara"),
                  dept = c(10, 20, 30))
dept <- data.frame(dept = c(10, 20),
                   dname = c("Sales", "Engineering"))

# 1) A left join, then an inner join.
print(merge(emp, dept, by = "dept", all.x = TRUE))
print(merge(emp, dept, by = "dept"))

# 2) rbind stacks tables with the same columns.
more <- data.frame(id = 4, name = "Dev", dept = 10)
cat("rbind:", nrow(rbind(emp, more)), "rows\n")

# 3) Wide to long, and back again, with reshape().
wide <- data.frame(city = c("NY", "LA"),
                   y2020 = c(10, 40), y2021 = c(30, 35))
long <- reshape(wide, direction = "long",
                idvar = "city", timevar = "year",
                varying = c("y2020", "y2021"),
                v.names = "temp",
                times = c("y2020", "y2021"))
print(long, row.names = FALSE)
print(tapply(long$temp, list(long$city, long$year), mean))

# 4) Set operations on two gene lists.
a <- c("TP53", "BRCA1", "EGFR")
b <- c("EGFR", "KRAS", "TP53")
cat("union       :", sort(union(a, b)), "\n")
cat("intersection:", sort(intersect(a, b)), "\n")
cat("only in a   :", setdiff(a, b), "\n")
cat("only in b   :", setdiff(b, a), "\n")
cat("same sets?  :",
    setequal(a, c("EGFR", "BRCA1", "TP53")), "\n")

# 5) Missing keys: R joins NA to NA by default.
x <- data.frame(id = c(1, NA), u = c("a", "b"))
y <- data.frame(id = c(1, NA), v = c("c", "d"))
cat("rows by default:", nrow(merge(x, y, by = "id")), "\n")
cat("incomparables  :",
    nrow(merge(x, y, by = "id", incomparables = NA)), "\n")
