#!/usr/bin/env perl
# ch11_t_tests.pl - Chapter 11: Comparing Means and Distributions
# One-sample, Welch two-sample and paired t-tests, an F test of variances,
# and a power calculation. Based on the GitHub examples t.test.pl,
# var.test.pl and power.t.test.pl.
use strict;
use warnings;
use Stats::LikeR qw(t_test var_test power_t_test);

my @x = (5.1, 4.9, 5.6, 5.8, 6.0, 5.3, 5.7, 6.1);
my @y = (4.4, 4.9, 4.7, 5.0, 4.6, 5.2, 4.8, 4.5);

# Welch two-sample t-test (unequal variances), R's t.test(x, y) default.
my $t = t_test(\@x, \@y);
printf "Welch:  t = %.3f, df = %.2f, p = %.4g, 95%% CI [%.3f, %.3f]\n",
    $t->{statistic}, $t->{df}, $t->{p_value}, @{ $t->{conf_int} };

# Student's t-test (pooled variance) and a paired test.
my $s = t_test(\@x, \@y, var_equal => 1);
my $p = t_test(\@x, \@y, paired => 1);
printf "Pooled: t = %.3f, df = %d,    p = %.4g\n", $s->{statistic}, $s->{df}, $s->{p_value};
printf "Paired: t = %.3f, df = %d,    p = %.4g\n", $p->{statistic}, $p->{df}, $p->{p_value};

# One-sample test against mu = 5, one-sided.
my $o = t_test(\@x, mu => 5, alternative => 'greater');
printf "One-sample (mu > 5): t = %.3f, p = %.4g\n", $o->{statistic}, $o->{p_value};

# Are the variances equal? (R's var.test)
my $v = var_test(\@x, \@y);
printf "F test of variances: F = %.3f, p = %.4g\n", $v->{statistic}, $v->{p_value};

# How many subjects per group for 80% power to detect a difference of 0.5
# when the sd is 1? (R's power.t.test)
my $pw = power_t_test(delta => 0.5, sd => 1, power => 0.8, sig_level => 0.05);
printf "power_t_test: n = %.1f per group\n", $pw->{n};
