#!/usr/bin/env perl
# ch12_proportions_epi.pl - Chapter 12: Categorical Data and Proportions
# Exact binomial and proportion tests, paired and stratified tables, and
# epidemiology measures (odds ratio, relative risk, age-standardised rates).
use strict;
use warnings;
use Stats::LikeR qw(binom_test prop_test mcnemar_test cmh_test epi_2x2 age_standardize);

# 9 heads in 10 tosses: is the coin fair?
my $b = binom_test(9, 10, p => 0.5);
printf "binom_test 9/10: p = %.4f\n", $b->{p_value};

# One proportion against 0.5, then two groups compared.
my $one = prop_test(83, 100);
printf "prop_test 83/100: p-hat = %.2f, 95%% CI %.3f-%.3f\n",
    $one->{estimate}[0], @{ $one->{conf_int} };
my $two = prop_test([83, 90], [100, 100]);
printf "prop_test 83%% vs 90%%: p = %.4f\n", $two->{p_value};

# McNemar: the same 1600 people asked before and after a campaign.
my $mc = mcnemar_test([[794, 86], [150, 570]]);
printf "McNemar: chi2 = %.2f, p = %.3g\n", $mc->{statistic}, $mc->{p_value};

# Cochran-Mantel-Haenszel across two strata, each [a, b, c, d].
my $cmh = cmh_test([ [10, 3, 5, 12], [8, 4, 6, 10] ]);
printf "CMH: common odds ratio = %.2f, p = %.4f\n", $cmh->{estimate}, $cmh->{p_value};

# 2x2 epidemiology table: 30/100 exposed vs 20/100 unexposed with disease.
my $e = epi_2x2(30, 70, 20, 80);
printf "epi_2x2: OR = %.3f (%.3f-%.3f)\n", $e->{odds_ratio}, @{ $e->{odds_ratio_ci} };

# Directly age-standardised rate per 100,000.
my $r = age_standardize([5, 20, 55, 60], [1000, 3000, 4000, 2000],
                        [2000, 3000, 3000, 2000], per => 100_000);
printf "age-adjusted rate = %.1f per 100k (95%% CI %.1f-%.1f); crude = %.1f\n",
    $r->{adj_rate}, @{ $r->{conf_int} }, $r->{crude_rate};
