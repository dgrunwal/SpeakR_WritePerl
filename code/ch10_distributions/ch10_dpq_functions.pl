#!/usr/bin/env perl
# ch10_dpq_functions.pl - Chapter 10: Probability Distributions and Simulation
# Density (d), cumulative (p) and quantile (q) functions with R's names.
# Based on the GitHub examples dnorm.pl and distribution.plots.pl.
use strict;
use warnings;
use Stats::LikeR qw(dnorm pnorm qnorm pt qt pchisq qchisq pf qf pbinom);

printf "dnorm(0)                 = %.7f\n", dnorm(0);
printf "pnorm(1.96)              = %.7f\n", pnorm(1.96);
printf "pnorm(1.96, lower => 0)  = %.7f   (upper tail)\n", pnorm(1.96, lower => 0);
printf "qnorm(0.975)             = %.7f\n", qnorm(0.975);
printf "pnorm(2, mean=>1, sd=>.5)= %.7f\n", pnorm(2, mean => 1, sd => 0.5);

# Student t, chi-square and F; parameters by position or by name.
printf "pt(2.5, 10)              = %.7f\n", pt(2.5, 10);
printf "qt(0.975, df => 10)      = %.7f   (95%% CI multiplier)\n", qt(0.975, df => 10);
printf "pchisq(3.84, 1)          = %.7f\n", pchisq(3.84, 1);
printf "qchisq(0.95, 4)          = %.7f\n", qchisq(0.95, 4);
printf "pf(3, 2, 10)             = %.7f\n", pf(3, 2, 10);
printf "qf(0.95, df1=>2, df2=>10)= %.7f\n", qf(0.95, df1 => 2, df2 => 10);
printf "pbinom(3, 10, 0.25)      = %.7f\n", pbinom(3, size => 10, prob => 0.25);

# Vectorised: an array reference in gives an array reference out.
my $p = pnorm([-1.96, 0, 1.96]);
printf "pnorm([-1.96,0,1.96])    = [%s]\n", join(', ', map { sprintf '%.4f', $_ } @$p);

# Why the tail matters: 1 - pf() loses everything below about 2e-16.
printf "1 - pf(400, 1, 50)       = %g\n", 1 - pf(400, 1, 50);
printf "pf(400, 1, 50, lower=>0) = %g\n", pf(400, 1, 50, lower => 0);
