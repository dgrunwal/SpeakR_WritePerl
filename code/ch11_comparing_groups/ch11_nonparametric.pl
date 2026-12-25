#!/usr/bin/env perl
# ch11_nonparametric.pl - Chapter 11: Comparing Means and Distributions
# Rank-based and distribution tests that do not assume normality.
# Based on the GitHub examples wilcox.text.pl, ks.test.pl and kruskal.pl.
use strict;
use warnings;
use Stats::LikeR qw(wilcox_test ks_test shapiro_test kruskal_test friedman_test dunn_test);

my @x = (1.83, 0.50, 1.62, 2.48, 1.68, 1.88, 1.55, 3.06, 1.30);
my @y = (0.878, 0.647, 0.598, 2.05, 1.06, 1.29, 1.06, 3.14, 1.29);

my $w = wilcox_test(\@x, \@y, paired => 1);              # Wilcoxon signed-rank
printf "Wilcoxon signed-rank: V = %g, p = %.4g\n", $w->{statistic}, $w->{p_value};

my $ks = ks_test(\@x, \@y);                                # Kolmogorov-Smirnov
printf "KS two-sample:        D = %.4f, p = %.4g\n", $ks->{statistic}, $ks->{p_value};

my $sh = shapiro_test(\@x);                                # normality
printf "Shapiro-Wilk on x:    W = %.4f, p = %.4g\n", $sh->{statistic}, $sh->{p_value};

# Kruskal-Wallis: R's own example data (airway function by diagnosis).
my %x = ('normal subjects'     => [2.9, 3.0, 2.5, 2.6, 3.2],
         'obs. airway disease' => [3.8, 2.7, 4.0, 2.4],
         'asbestosis'          => [2.8, 3.4, 3.7, 2.2, 2.0]);
my $kt = kruskal_test(\%x);
printf "Kruskal-Wallis:       chi2 = %.4f, df = %d, p = %.4g\n",
    $kt->{statistic}, $kt->{parameter}, $kt->{p_value};

# Friedman: 4 subjects (rows) each measured under 3 conditions (columns).
my $fr = friedman_test([ [7.0, 5.3, 4.9], [9.9, 5.7, 7.6], [8.5, 4.7, 5.5], [5.1, 3.5, 2.8] ]);
printf "Friedman:             chi2 = %.3f, df = %d, p = %.4g\n",
    $fr->{statistic}, $fr->{parameter}, $fr->{p_value};

# Dunn's post hoc test after Kruskal-Wallis, Benjamini-Hochberg adjusted.
my @values = (2.1,3.4,1.9,5.6,4.2, 6.1,7.3,5.9,8.2,6.6, 3.3,4.4,2.2,3.3,5.5);
my @group  = (('A') x 5, ('B') x 5, ('C') x 5);
for my $c (@{ dunn_test(\@values, \@group, method => 'bh') }) {
    printf "Dunn %-6s z = %6.3f  adj p = %.4f\n", $c->{comparison}, $c->{Z}, $c->{p_adjust};
}
