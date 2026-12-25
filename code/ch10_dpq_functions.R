# ch10_dpq_functions.R - Chapter 10, in R.
# Run from the code folder: Rscript ch10_dpq_functions.R
# Companion to ch10_dpq_functions.pl.
# Checked with R 4.3.3.
show <- function(label, x) {
  cat(sprintf("%-27s %.7f\n", label, x))
}
show("dnorm(0)",             dnorm(0))
show("pnorm(1.96)",          pnorm(1.96))
show("the upper tail",       pnorm(1.96,
                                   lower.tail = FALSE))
show("qnorm(0.975)",         qnorm(0.975))
show("pnorm, mean 1, sd .5", pnorm(2, 1, 0.5))

show("pt(2.5, 10)",          pt(2.5, 10))
show("qt(0.975, df = 10)",   qt(0.975, df = 10))
show("pchisq(3.84, 1)",      pchisq(3.84, 1))
show("qchisq(0.95, 4)",      qchisq(0.95, 4))
show("pf(3, 2, 10)",         pf(3, 2, 10))
show("qf(0.95, 2, 10)",      qf(0.95, 2, 10))
show("pbinom(3, 10, 0.25)",  pbinom(3, 10, 0.25))

# R also has dbinom and qbinom.
show("dbinom(3, 10, 0.25)",  dbinom(3, 10, 0.25))
cat("qbinom(0.95, 10, 0.25) =",
    qbinom(0.95, 10, 0.25), "\n")

cat("1 - pf(400, 1, 50) =", 1 - pf(400, 1, 50), "\n")
cat("the upper tail     =",
    pf(400, 1, 50, lower.tail = FALSE), "\n")
