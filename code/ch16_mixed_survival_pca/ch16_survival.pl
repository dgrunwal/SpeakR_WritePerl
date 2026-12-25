#!/usr/bin/env perl
# ch16_survival.pl - Chapter 16: Mixed Models, Survival and Dimension Reduction
# Kaplan-Meier curves, the log-rank test and Cox proportional hazards.
# The data are a small made-up trial: time in months, status 1 = event,
# 0 = censored (still event-free when last seen).
use strict;
use warnings;
use Stats::LikeR qw(survfit logrank_test coxph);

my @time   = (6, 6, 6, 7, 10, 13, 16, 22, 23, 6, 9, 10, 11, 17, 19, 20, 25, 32,
              1, 1, 2, 2, 3, 4, 4, 5, 5, 8, 8, 8, 8, 11, 11, 12, 12, 15);
my @status = (1, 1, 1, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0,
              1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);
my @arm    = (('treatment') x 18, ('placebo') x 18);
my @age    = (45, 52, 61, 38, 57, 49, 66, 41, 55, 50, 63, 47, 59, 44, 53, 60, 39, 58,
              62, 48, 55, 51, 67, 43, 59, 46, 54, 61, 49, 57, 42, 64, 50, 56, 53, 47);

# Kaplan-Meier estimate for each arm.
my $km = survfit(\@time, \@status, group => \@arm);
for my $g (sort keys %{ $km->{strata} }) {
    my $median = $km->{strata}{$g}{median};
    printf "%-9s median survival: %s months\n", $g, defined $median ? $median : 'not reached';
}

# Log-rank test: are the two survival curves different?
my $lr = logrank_test(\@time, \@status, \@arm);
printf "log-rank: chi2 = %.2f, p = %.3g\n", $lr->{statistic}, $lr->{p_value};

# Cox model: hazard ratio for treatment, adjusted for age.
my @treat = map { $_ eq 'treatment' ? 1 : 0 } @arm;
my $cox = coxph(\@time, \@status, [ \@treat, \@age ], names => [ 'treat', 'age' ]);
printf "Cox: HR(treatment) = %.3f, p = %.3g;  HR(age, per year) = %.3f\n",
    $cox->{exp_coef}[0], $cox->{p_value}[0], $cox->{exp_coef}[1];
