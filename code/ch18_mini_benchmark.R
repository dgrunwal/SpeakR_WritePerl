# ch18_mini_benchmark.R - Chapter 18, in R.
# Run from the code folder: Rscript ch18_mini_benchmark.R
# Companion to ch18_mini_benchmark.pl.
# Checked with R 4.3.3.
set.seed(18)
x <- runif(1e6)

loop_mean <- function(v) {
  s <- 0
  for (a in v) s <- s + a
  s / length(v)
}
loop_sd <- function(v) {
  m <- loop_mean(v)
  ss <- 0
  for (a in v) ss <- ss + (a - m)^2
  sqrt(ss / (length(v) - 1))
}
timeit <- function(label, code) {
  t0 <- Sys.time()
  for (i in 1:10) r <- code()
  dt <- as.numeric(Sys.time() - t0, units = "secs") / 10
  cat(sprintf("%-18s %9.5f s   result %.6f\n",
              label, dt, r))
  dt
}
a  <- timeit("mean",      function() mean(x))
b  <- timeit("loop mean", function() loop_mean(x))
a2 <- timeit("sd",        function() sd(x))
b2 <- timeit("loop sd",   function() loop_sd(x))
cat(sprintf("mean: %.1fx faster than a loop; sd: %.1fx\n",
            b / a, b2 / a2))
