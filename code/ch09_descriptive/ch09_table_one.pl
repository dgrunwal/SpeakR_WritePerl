#!/usr/bin/env perl
# ch09_table_one.pl - Chapter 9: Descriptive Statistics
# "Table 1" of a clinical paper: baseline characteristics by treatment arm,
# each with a suitable test, ready to write to CSV or Excel.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table select_cols table_one view summary);

my $patients = read_table("$Bin/../data/patients.csv");
my $cohort = select_cols($patients, qw(arm age sex bmi chol smoker));

my $t1 = table_one($cohort, by => 'arm');
view($t1, n => 20);

# summary() of a single numeric vector.
summary([ map { $_->{bmi} } @$patients ]);
