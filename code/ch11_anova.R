# ch11_anova.R - Chapter 11, in R.
# Run from the code folder: Rscript ch11_anova.R
# Companion to ch11_anova.pl.
# Checked with R 4.3.3.
cars <- read.delim("data/mtcars.tsv")
cars$cyl_f <- factor(cars$cyl)
cars$am_f  <- ifelse(cars$am == 1, "manual", "auto")

one <- anova(lm(mpg ~ cyl_f, data = cars))
cat(sprintf("aov  cyl_f: F = %.3f, p = %.3g\n",
            one[1, "F value"], one[1, "Pr(>F)"]))

two <- anova(lm(mpg ~ cyl_f * am_f, data = cars))
cat(sprintf("%-11s Df %2d  Sum Sq %8.2f  F %.3f\n",
            rownames(two), two$Df, two$`Sum Sq`,
            two$`F value`), sep = "")

w <- oneway.test(mpg ~ cyl_f, data = cars)
cat(sprintf("Welch one-way: F = %.3f, df %.2f, p = %.3g\n",
            w$statistic, w$parameter[2], w$p.value))

# Effect sizes, from the sums of squares.
ss <- one$`Sum Sq`
ms <- one["Residuals", "Mean Sq"]
cat(sprintf("eta^2 = %.3f, omega^2 = %.3f\n",
            ss[1] / sum(ss),
            (ss[1] - 2 * ms) / (sum(ss) + ms)))
