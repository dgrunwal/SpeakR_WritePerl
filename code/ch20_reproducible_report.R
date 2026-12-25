# ch20_reproducible_report.R - Chapter 20, in R.
# Run from the code folder:
#   Rscript ch20_reproducible_report.R
# Companion to ch20_reproducible_report.pl. Plain R cannot
# write a workbook, so this writes three CSV files.
# Checked with R 4.3.3.

# 1) Read, and check before anything else
d <- read.csv("data/titanic.csv")
stopifnot(nrow(d) == 2207)
d$survived <- as.integer(d$survived == "yes")

# 2) Summarise and test
rates <- data.frame(
  class         = sort(unique(d$class)),
  survived_mean = as.vector(
    tapply(d$survived, d$class, mean)),
  survived_n    = as.vector(
    tapply(d$survived, d$class, length))
)
chi <- chisq.test(table(d$class, d$survived))

# 3) Model
fit  <- glm(survived ~ class + gender, data = d,
            family = binomial)
s    <- summary(fit)$coefficients[-1, ]
coef <- data.frame(term       = rownames(s),
                   odds_ratio = exp(s[, "Estimate"]),
                   p_value    = s[, "Pr(>|z|)"],
                   row.names  = NULL)

# 4) Say how the numbers were made
versions <- data.frame(
  item  = c("R", "chi-square p"),
  value = c(as.character(getRversion()),
            format(chi$p.value, digits = 6))
)

# 5) Three files
write.csv(rates, "report_rates.csv", row.names = FALSE)
write.csv(coef, "report_model.csv", row.names = FALSE)
write.csv(versions, "report_versions.csv",
          row.names = FALSE)
print(rates, digits = 6)
print(coef, digits = 6)
print(versions)
