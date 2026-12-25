#!/usr/bin/env perl
# ch19_numerical_accuracy.pl - Chapter 19: Inside the XS: C, Perl and Numerical Accuracy
# Three places where the C code is more careful than a naive Perl version.
use strict;
use warnings;
use Stats::LikeR qw(mean pf pnorm lm);

# 1) Compensated summation. Adding 1e16 + 1 loses the 1 in a double; the
#    module carries the rounding error along, as R does with long doubles.
my @x = (1e16, 1, -1e16, 1);
my $naive = 0; $naive += $_ for @x;
printf "naive mean of (1e16, 1, -1e16, 1) = %g\n", $naive / @x;
printf "Stats::LikeR mean                  = %g   (R gives 0.5)\n", mean(\@x);

# 2) Tail probabilities. 1 - pf() cannot go below about 2.2e-16, so tiny
#    p-values become 0. The module computes the upper tail directly.
printf "1 - pf(900, 1, 100)           = %g\n", 1 - pf(900, 1, 100);
printf "pf(900, 1, 100, lower => 0)   = %g\n", pf(900, 1, 100, lower => 0);
printf "2 * (1 - pnorm(9))            = %g\n", 2 * (1 - pnorm(9));
printf "2 * pnorm(-9)                 = %g\n", 2 * pnorm(-9);

# 3) A near-perfect regression: the model F-test p-value is reported to full
#    precision instead of collapsing to 0.
my %d = (x => [1 .. 30]);
$d{y} = [ map { 2 * $_ + 1 + 1e-6 * sin($_) } @{ $d{x} } ];
my $fit = lm(formula => 'y ~ x', data => \%d);
printf "lm f_pvalue on near-noiseless data = %g\n", $fit->{f_pvalue};
