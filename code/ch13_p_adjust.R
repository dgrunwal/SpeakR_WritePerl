# ch13_p_adjust.R - Chapter 13, in R.
# Run from the code folder: Rscript ch13_p_adjust.R
# Companion to ch13_p_adjust.pl.
# Checked with R 4.3.3.
p <- c(0.010, 0.040, 0.030, 0.200, 0.001)
for (m in c("bonferroni", "holm", "BH")) {
  cat(sprintf("%-10s", m),
      sprintf("%.4f", p.adjust(p, m)), "\n")
}

genes <- data.frame(
  gene    = c("BRCA1", "TP53", "EGFR", "KRAS"),
  p_value = c(0.010, 0.040, 0.030, 0.200))
genes$q_value <- p.adjust(genes$p_value, "BH")
print(genes)

# 1,000 t-tests where nothing is going on.
set.seed(7)
raw <- replicate(1000, t.test(rnorm(10),
                              rnorm(10))$p.value)
bh <- p.adjust(raw, "BH")
cat(sprintf("raw p < 0.05: %d of 1000\n", sum(raw < 0.05)))
cat(sprintf("BH-adjusted < 0.05: %d\n", sum(bh < 0.05)))
