# ch10_simulation.R - Chapter 10, in R.
# Run from the code folder: Rscript ch10_simulation.R
# Companion to ch10_simulation.pl.
# Checked with R 4.3.3.
set.seed(2026)

x <- rnorm(10000, mean = 10, sd = 2)
cat(sprintf("rnorm : mean %.3f (10), sd %.3f (2)\n",
            mean(x), sd(x)))
cat(sprintf("runif : mean %.3f (0.5)\n",
            mean(runif(10000))))
cat(sprintf("rbinom: mean %.3f (4.5)\n",
            mean(rbinom(10000, 9, 0.5))))

# R's sample() can draw with replacement.
data <- c(12.1, 9.8, 11.4, 10.2, 13.5,
          8.9, 10.7, 12.8, 11.1, 9.5)
boot <- replicate(2000, mean(sample(data,
                                    replace = TRUE)))
ci <- quantile(boot, c(0.025, 0.975))
cat(sprintf("bootstrap 95%% CI: %.2f to %.2f\n",
            ci[1], ci[2]))
cat("audit sample:", sample(paste0("P", 1:10), 3), "\n")
