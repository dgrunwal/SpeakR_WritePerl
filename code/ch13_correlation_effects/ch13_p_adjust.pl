#!/usr/bin/env perl
# ch13_p_adjust.pl - Chapter 13: Correlation, Effect Sizes and Multiple Testing
# Controlling false positives when many tests run at once, as in genomics:
# Bonferroni, Holm and Benjamini-Hochberg (false discovery rate).
use strict;
use warnings;
use Stats::LikeR qw(p_adjust t_test rnorm view);

# A plain list of p-values in, a list of adjusted p-values out.
my @p = (0.010, 0.040, 0.030, 0.200, 0.001);
for my $method (qw(bonferroni holm BH)) {
    my @q = p_adjust(\@p, $method);
    printf "%-10s %s\n", $method, join('  ', map { sprintf '%.4f', $_ } @q);
}

# A data frame in, a data frame out: adjust a column in place.
my $genes = [ { gene => 'BRCA1', p_value => 0.010 },
              { gene => 'TP53',  p_value => 0.040 },
              { gene => 'EGFR',  p_value => 0.030 },
              { gene => 'KRAS',  p_value => 0.200 } ];
view(p_adjust($genes, 'BH', columns => 'p_value'));

# Simulation: 1000 t-tests where nothing is going on. About 50 are "significant"
# at 0.05 by chance; after BH adjustment almost none survive.
srand(7);
my @raw = map { t_test(rnorm(n => 10), rnorm(n => 10))->{p_value} } 1 .. 1000;
my @bh  = p_adjust(\@raw, 'BH');
printf "raw p < 0.05: %d of 1000;  BH-adjusted < 0.05: %d\n",
    scalar(grep { $_ < 0.05 } @raw), scalar(grep { $_ < 0.05 } @bh);
