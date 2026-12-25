#!/usr/bin/env perl
# ch01_synopsis.pl - Chapter 1: Why Perl Needs R
# A complete small clinical analysis in a dozen lines: read a CSV file,
# summarise it, compare two treatment arms and fit a regression model.
# Based on the Synopsis in the Stats::LikeR README (GitHub: hhg7/stats).
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table summary avals mean sd t_test lm);

my $DATA = "$Bin/../data";

# read_table returns an Array of Hashes (AoH): one hashref per CSV row.
my $patients = read_table("$DATA/patients.csv");

# summary() prints R's summary(): Min, quartiles, mean and Max per column.
summary($patients);

# avals() pulls one column out as a plain Perl list.
my @sbp = avals($patients, 'sbp');
printf "mean SBP %.1f (sd %.1f)\n", mean(\@sbp), sd(\@sbp);

# Split systolic blood pressure by treatment arm.
my %by_arm = (drug => [], placebo => []);
push @{ $by_arm{ $_->{arm} } }, $_->{sbp} for @$patients;

# t_test() is Welch's two-sample t-test, the default of R's t.test().
my $t = t_test($by_arm{drug}, $by_arm{placebo});
printf "drug - placebo: t = %.2f, df = %.1f, p = %.3g\n",
    $t->{statistic}, $t->{df}, $t->{p_value};

# lm() takes an R formula. 'arm' is text, so it is treated as a factor.
my $fit = lm(formula => 'sbp ~ age + arm', data => $patients);
printf "%-12s %8.3f  p = %.3g\n", $_, $fit->{summary}{$_}{Estimate},
    $fit->{summary}{$_}{'Pr(>|t|)'} for sort keys %{ $fit->{summary} };
