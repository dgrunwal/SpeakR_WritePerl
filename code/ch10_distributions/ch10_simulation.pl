#!/usr/bin/env perl
# ch10_simulation.pl - Chapter 10: Probability Distributions and Simulation
# Random numbers and resampling: rnorm, runif, rbinom and sample.
# Based on the GitHub examples rnorm.pl, runif.pl and sample.pl.
use strict;
use warnings;
use Stats::LikeR qw(rnorm runif rbinom sample mean sd quantile);

srand(2026);    # make the run repeatable

my $x = rnorm(n => 10_000, mean => 10, sd => 2);
printf "rnorm : mean %.3f (10), sd %.3f (2)\n", mean($x), sd($x);

my $u = runif(n => 10_000, min => 0, max => 1);
printf "runif : mean %.3f (0.5)\n", mean($u);

my $b = rbinom(n => 10_000, size => 9, prob => 0.5);
printf "rbinom: mean %.3f (4.5)\n", mean($b);

# A bootstrap 95% confidence interval for a mean, using sample().
my @data = (12.1, 9.8, 11.4, 10.2, 13.5, 8.9, 10.7, 12.8, 11.1, 9.5);
my @boot;
for (1 .. 2000) {
    my $idx = [ map { int rand @data } @data ];      # resample with replacement
    push @boot, mean([ @data[@$idx] ]);
}
my $ci = quantile(\@boot, probs => [0.025, 0.975]);
printf "bootstrap 95%% CI for the mean: %.2f to %.2f\n", $ci->{'2.5%'}, $ci->{'97.5%'};

# sample() draws without replacement: 3 of 10 participants for an audit.
my $pick = sample([ map { "P$_" } 1 .. 10 ], 3);
print "audit sample: @$pick\n";
