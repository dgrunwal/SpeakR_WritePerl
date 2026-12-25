# ch03_formulas.R - Chapter 3: the same formulas as ch03_formulas.pl, in R.
# Run from the code folder: Rscript ch03_formulas.R
# Checked with R 4.3.3; output matches Stats::LikeR 0.3507.
mtcars <- read.delim("data/mtcars.tsv")

formulas <- c(
  "mpg ~ wt",            # simple regression
  "mpg ~ wt + hp",       # two predictors
  "mpg ~ wt * hp",       # wt + hp + wt:hp (interaction)
  "mpg ~ wt + I(wt^2)",  # quadratic term with I()
  "mpg ~ log(hp) + wt",  # transformation inside the formula
  "mpg ~ wt - 1"         # no intercept
)
for (f in formulas) {
  fit <- lm(as.formula(f), data = mtcars)
  cat(sprintf("%-22s R-squared = %.4f   terms: %s\n",
              f, summary(fit)$r.squared,
              paste(names(coef(fit)), collapse = ", ")))
}
