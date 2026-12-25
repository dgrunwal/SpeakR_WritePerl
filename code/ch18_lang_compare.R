# ch18_lang_compare.R - Chapter 18, in R.
# Run from the code folder: Rscript ch18_lang_compare.R
# Companion to ch18_lang_compare.pl.
# Checked with R 4.3.3.
langs <- c("perl", "r", "python")
d <- do.call(rbind, lapply(langs, function(lang) {
  t <- read.delim(sprintf("data/%s_benchmarks.tsv", lang),
                  check.names = FALSE)
  data.frame(func = t[["Stats::LikeR function"]],
             lang = lang, time = t$time)
}))
cat(sprintf("%-15s %9s %9s %10s %8s\n", "function",
            "Perl (s)", "R (s)", "Python (s)", "p"))
for (f in unique(d$func)) {
  one <- d[d$func == f, ]
  m <- tapply(one$time, one$lang, mean)
  p <- oneway.test(time ~ lang, data = one)$p.value
  cat(sprintf("%-15s %9.3g %9.3g %10.3g %8.2g\n", f,
              m["perl"], m["r"], m["python"], p))
}
