# ch15_titanic_logistic.R - Chapter 15, in R.
# Run from the code folder: Rscript ch15_titanic_logistic.R
# Companion to ch15_titanic_logistic.pl.
# Checked with R 4.3.3.
ship <- read.csv("data/titanic.csv")
ship$survived <- as.integer(ship$survived == "yes")
people <- subset(ship, class %in% c("1st", "2nd", "3rd") &
                       !is.na(age) & !is.na(fare))
fit <- glm(survived ~ age + class + gender,
           data = people, family = binomial)
s <- coef(summary(fit))
table <- cbind(OR = exp(coef(fit)),
               exp(confint.default(fit)),
               p = s[, "Pr(>|z|)"])
print(signif(table[-1, ], 3))
cat(sprintf("AIC %.1f, residual deviance %.1f on %d df\n",
            AIC(fit), deviance(fit), df.residual(fit)))

# Plain R has no Hosmer-Lemeshow test. From the definition:
p <- fitted(fit)
y <- people$survived
g <- cut(p, unique(quantile(p, 0:10 / 10)),
         include.lowest = TRUE)
n <- tapply(y, g, length)
o <- tapply(y, g, sum)
e <- tapply(p, g, sum)
x2 <- sum((o - e)^2 / e + (o - e)^2 / (n - e))
cat(sprintf("Hosmer-Lemeshow: chi2 = %.2f, p = %.2g\n", x2,
    pchisq(x2, length(n) - 2, lower.tail = FALSE)))

new <- expand.grid(age = c(10, 30, 50),
                   who = c("3rd male", "1st female"))
new$class  <- substr(new$who, 1, 3)
new$gender <- substring(new$who, 5)
new$P <- round(predict(fit, new, type = "response"), 2)
print(new[c("age", "class", "gender", "P")])
