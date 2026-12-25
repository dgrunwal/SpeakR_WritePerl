# ch15_iv_zerotrunc.R - Chapter 15, in R.
# Run from the code folder: Rscript ch15_iv_zerotrunc.R
# Companion to ch15_iv_zerotrunc.pl.
# Needs two extra packages:
# install.packages(c("AER", "pscl"))
# Checked with R 4.3.3.
suppressPackageStartupMessages({
  library(AER)
  library(pscl)
})
cig <- subset(read.csv("data/CigarettesSW.csv"),
              year == "y1995")
fit <- ivreg(log(packs) ~ log(rprice) + log(rincome) |
               log(rincome) + tdiff + rtax, data = cig)
s <- summary(fit, diagnostics = TRUE)
p <- coef(s)["log(rprice)", ]
cat(sprintf("price elasticity: %.3f (SE %.3f)\n",
            p[1], p[2]))
cat(sprintf("first-stage F: %.1f\n",
            s$diagnostics["Weak instruments", 3]))

# The second part of a hurdle model is a zero-truncated
# model of the counts above 0.
bio <- read.csv("data/bioChemists.csv")
h <- hurdle(art ~ fem + kid5 + ment, data = bio,
            dist = "negbin")
cat(sprintf("zero-truncated: mentor %.4f, theta %.3f\n",
            h$coefficients$count["ment"], h$theta))
