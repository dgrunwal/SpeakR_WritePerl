# ch17_roc_auc.R - Chapter 17, in R.
# Run from the code folder: Rscript ch17_roc_auc.R
# Companion to ch17_roc_auc.pl.
# Needs one extra package: install.packages("pROC")
# Checked with R 4.3.3.
suppressPackageStartupMessages(library(pROC))
cars <- read.delim("data/mtcars.tsv", row.names = 1)
fit <- glm(am ~ wt, data = cars, family = binomial)
p <- fitted(fit)

r <- roc(cars$am, p, direction = "<", quiet = TRUE)
cat(sprintf("AUC = %.3f (95%% CI %.3f-%.3f)\n",
            auc(r), ci(r)[1], ci(r)[3]))
print(coords(r, "best", best.method = "youden"))

# Plain R and pROC have no BEDROC. From the definition:
bedroc <- function(score, active, alpha = 20) {
  place <- rank(-score)
  n <- length(score)
  k <- sum(active)
  points <- function(x) sum(exp(-alpha * x / n))
  best  <- points(1:k)
  worst <- points((n - k + 1):n)
  (points(place[active == 1]) - worst) / (best - worst)
}
cat(sprintf("BEDROC (alpha 20) = %.3f\n",
            bedroc(p, cars$am)))
