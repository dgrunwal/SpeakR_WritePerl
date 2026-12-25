# ch20_r_side_by_side.R - Chapter 20: the same checks in R, for comparison
# with ch20_validate_against_r.t. Run from this folder:
#   Rscript ch20_r_side_by_side.R
d <- read.delim("../data/mtcars.tsv")          # first column becomes row names
print(mean(d$mpg)); print(sd(d$mpg)); print(cor(d$wt, d$mpg))
print(quantile(d$mpg, 0.25))                   # type 7, R's default
print(coef(lm(mpg ~ wt + hp, data = d)))
print(summary(lm(mpg ~ wt + hp, data = d))$r.squared)
print(pnorm(1.96)); print(qt(0.975, 10))
print(t.test(c(1, 2, 3, 4), c(3, 5, -3, 5)))   # Welch, as t_test()
print(kruskal.test(list(c(2.9, 3.0, 2.5, 2.6, 3.2), c(3.8, 2.7, 4.0, 2.4),
                        c(2.8, 3.4, 3.7, 2.2, 2.0))))
