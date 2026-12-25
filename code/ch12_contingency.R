# ch12_contingency.R - Chapter 12, in R.
# Run from the code folder: Rscript ch12_contingency.R
# Companion to ch12_contingency.pl.
# Checked with R 4.3.3.
titanic <- read.csv("data/titanic.csv")
n <- table(titanic$gender,
           factor(titanic$survived, c("yes", "no")))
print(n)

chi <- chisq.test(n)
cat(sprintf("chi-square: X2 = %.2f, df = %d, p = %.3g\n",
            chi$statistic, chi$parameter, chi$p.value))

f <- fisher.test(n)
cat(sprintf("Fisher: odds ratio = %.2f (%.2f-%.2f), ",
            f$estimate, f$conf.int[1], f$conf.int[2]))
cat(sprintf("p = %.3g\n", f$p.value))

# Plain R has no Cramer's V. This is its formula.
x2 <- chisq.test(n, correct = FALSE)$statistic
cat(sprintf("Cramer's V = %.3f\n",
            sqrt(x2 / (sum(n) * (min(dim(n)) - 1)))))

# One expected count is below 5: R warns too.
gof <- chisq.test(c(89, 37, 30, 28, 2),
                  p = c(0.40, 0.20, 0.20, 0.19, 0.01))
cat(sprintf("goodness of fit: X2 = %.4f, p = %.4f\n",
            gof$statistic, gof$p.value))
