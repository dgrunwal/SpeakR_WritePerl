# ch15_count_models.R - Chapter 15, in R.
# Run from the code folder: Rscript ch15_count_models.R
# Companion to ch15_count_models.pl.
# MASS comes with R. The other two are extra packages:
# install.packages(c("pscl", "survey"))
# Checked with R 4.3.3.
suppressPackageStartupMessages({
  library(MASS)
  library(pscl)
  library(survey)
})
bio  <- read.csv("data/bioChemists.csv")
f    <- art ~ fem + mar + kid5 + ment
pois <- glm(f, data = bio, family = poisson)
nb   <- glm.nb(f, data = bio)
cat(sprintf("Poisson AIC %.1f, neg. binomial AIC %.1f\n",
            AIC(pois), AIC(nb)))
cat(sprintf("rate ratio, child under 5: %.3f\n",
            exp(coef(nb)["kid5"])))

h <- hurdle(art ~ fem + kid5 + ment, data = bio,
            dist = "negbin")
cat(sprintf("hurdle: mentor, any %.3f, count %.3f\n",
            h$coefficients$zero["ment"],
            h$coefficients$count["ment"]))

api <- read.csv("data/apistrat.csv")
design <- svydesign(ids = ~1, strata = ~stype,
                    weights = ~pw, fpc = ~fpc, data = api)
s <- svyglm(api00 ~ ell + meals + mobility, design)
m <- coef(summary(s))["meals", ]
cat(sprintf("svyglm: meals %.3f (SE %.3f)\n", m[1], m[2]))
