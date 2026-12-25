# ch19_fast_mean.R - Chapter 19, in R.
# Run from the code folder: Rscript ch19_fast_mean.R
# Companion to xs_example/. Needs a C compiler and make.
# Checked with R 4.3.3.
code <- '
#include <R.h>
#include <Rinternals.h>
#include <math.h>

SEXP fast_mean(SEXP x) {
  if (!isReal(x))
    error("fast_mean: needs a vector of decimals");
  R_xlen_t n = XLENGTH(x);
  if (n == 0)
    error("fast_mean: needs at least 1 element");
  const double *v = REAL(x);
  double sum = 0, c = 0;
  for (R_xlen_t i = 0; i < n; i++) {
    double t = sum + v[i];
    if (fabs(sum) >= fabs(v[i])) c += (sum - t) + v[i];
    else                         c += (v[i] - t) + sum;
    sum = t;
  }
  return ScalarReal((sum + c) / (double) n);
}
'
old <- setwd(tempdir())
writeLines(code, "fast_mean.c")
log <- system2(file.path(R.home("bin"), "R"),
               c("CMD", "SHLIB", "fast_mean.c"),
               stdout = TRUE, stderr = TRUE)
library_file <- paste0("fast_mean", .Platform$dynlib.ext)
if (!file.exists(library_file))
  stop(paste(log, collapse = "\n"))
dyn.load(library_file)
fast_mean <- function(x) .Call("fast_mean", x)

x <- c(1e16, 1, -1e16, 1)
cat(sprintf("fast_mean = %g, mean = %g\n",
            fast_mean(x), mean(x)))
cat(sprintf("fast_mean(1:100) = %g\n",
            fast_mean(as.numeric(1:100))))
message <- tryCatch(fast_mean("text"),
                    error = conditionMessage)
cat(message, "\n")
setwd(old)
