# ch07_group_agg.R - Chapter 7: grouping, in R.
# Run from the code folder: Rscript ch07_group_agg.R
# Companion to ch07_group_agg.pl. Checked with R 4.3.3.
titanic <- read.csv("data/titanic.csv")
titanic$survived <- ifelse(titanic$survived == "yes", 1, 0)

# 1) Survival by sex: sum, n and mean in one table.
by_sex <- aggregate(survived ~ gender, data = titanic,
    FUN = function(x) c(sum = sum(x), n = length(x),
                        mean = mean(x)))
print(by_sex)

# 2) Two grouping columns.
by_class <- aggregate(survived ~ class + gender,
                      data = titanic, FUN = mean)
by_class <- by_class[order(by_class$class,
                           by_class$gender), ]
print(by_class, row.names = FALSE, digits = 3)

# 3) A function of our own: missing ages in each class.
gaps <- tapply(titanic$age, titanic$class,
               function(x) sum(is.na(x)))
print(cbind(gaps))

# 4) split() only splits; sapply() then summarises.
mtcars2 <- read.delim("data/mtcars.tsv")
groups <- split(mtcars2$mpg, mtcars2$cyl)
print(sapply(groups, length))
print(round(sapply(groups, mean), 2))

# 5) A two-way table of survival rates.
rates <- tapply(titanic$survived,
                list(titanic$class, titanic$gender), mean)
print(round(100 * rates))
