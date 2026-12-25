# ch12_proportions_epi.R - Chapter 12, in R.
# Run from the code folder:
#   Rscript ch12_proportions_epi.R
# Companion to ch12_proportions_epi.pl.
# Checked with R 4.3.3.
cat(sprintf("binom.test 9/10: p = %.4f\n",
            binom.test(9, 10, p = 0.5)$p.value))
one <- prop.test(83, 100)
cat(sprintf("prop.test 83/100: %.2f, CI %.3f-%.3f\n",
            one$estimate, one$conf.int[1],
            one$conf.int[2]))
two <- prop.test(c(83, 90), c(100, 100))
cat(sprintf("83%% vs 90%%: p = %.4f\n", two$p.value))

mc <- mcnemar.test(matrix(c(794, 150, 86, 570), 2))
cat(sprintf("McNemar: chi2 = %.2f, p = %.3g\n",
            mc$statistic, mc$p.value))

# Two strata, as a table of 2 x 2 x 2.
strata <- array(c(10, 5, 3, 12, 8, 6, 4, 10), c(2, 2, 2))
cmh <- mantelhaen.test(strata)
cat(sprintf("CMH: common odds ratio = %.2f, p = %.4f\n",
            cmh$estimate, cmh$p.value))

# Plain R has no function for these. The formulas:
or <- (30 / 70) / (20 / 80)
se <- sqrt(1/30 + 1/70 + 1/20 + 1/80)
ci <- or * exp(c(-1, 1) * qnorm(0.975) * se)
cat(sprintf("OR = %.3f (%.3f-%.3f)\n", or, ci[1], ci[2]))

count <- c(5, 20, 55, 60)
pop   <- c(1000, 3000, 4000, 2000)
std   <- c(2000, 3000, 3000, 2000)
w    <- std / sum(std) / pop
rate <- sum(w * count)
v    <- sum(w^2 * count)
wm   <- max(w)
low  <- qgamma(0.025, rate^2 / v, scale = v / rate)
high <- qgamma(0.975, (rate + wm)^2 / (v + wm^2),
               scale = (v + wm^2) / (rate + wm))
cat(sprintf("age-adjusted %.1f (%.1f-%.1f), crude %.1f\n",
            1e5 * rate, 1e5 * low, 1e5 * high,
            1e5 * sum(count) / sum(pop)))
