# ch06_titanic_cleaning.R - Chapter 6: cleaning, in R.
# Run from the code folder: Rscript ch06_titanic_cleaning.R
# Companion to ch06_titanic_cleaning.pl.
# Checked with R 4.3.3.
titanic <- read.csv("data/titanic.csv")

# Drop columns we will not use.
titanic <- subset(titanic, select = -c(ticketno, embarked))

# Recode the outcome from yes/no to 1/0.
titanic$survived <- ifelse(titanic$survived == "yes", 1, 0)

# Adult women travelling first class.
women1 <- subset(titanic, gender == "female" &
                          class == "1st" & age >= 18)
cat("Adult women in 1st class:", nrow(women1), "\n")

# Keep a few columns, rename one, sort by fare.
small <- women1[, c("name", "age", "fare", "survived")]
names(small)[names(small) == "fare"] <- "fare_gbp"
sorted <- small[order(-small$fare_gbp), ]
print(head(sorted[, c("age", "fare_gbp", "survived")], 5))

# Drop a column by name.
no_names <- small[, setdiff(names(small), "name")]
cat("Columns left:", names(no_names), "\n")

# The five most common countries.
counts <- sort(table(titanic$country), decreasing = TRUE)
top <- head(counts, 5)
cat(sprintf("%-15s %d\n", names(top), top), sep = "")
