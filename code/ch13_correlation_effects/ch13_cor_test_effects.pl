#!/usr/bin/env perl
# ch13_cor_test_effects.pl - Chapter 13: Correlation, Effect Sizes and Multiple Testing
# Testing a correlation three ways, then measuring effect sizes.
# Based on the GitHub examples cor.test.pl and cor.test.R.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table avals cor_test cohen_d smd);

# output_type => 'hoh' gives one hashref per car, keyed by the car's name.
my $mtcars = read_table("$Bin/../data/mtcars.tsv", output_type => 'hoh',
                        auto_row_names => 'model');
my @wt  = avals($mtcars, 'wt');
my @mpg = avals($mtcars, 'mpg');

for my $method (qw(pearson spearman kendall)) {
    my $r = cor_test(x => \@wt, y => \@mpg, method => $method, exact => 0);
    printf "%-8s estimate = %7.4f  p = %.3g\n", $method, $r->{estimate}, $r->{p_value};
}

# Cohen's d: standardised difference in mpg between manual and automatic cars.
my (@manual, @auto);
for my $car (values %$mtcars) {
    push @{ $car->{am} ? \@manual : \@auto }, $car->{mpg};
}
my $d = cohen_d(\@manual, \@auto);
printf "Cohen's d (manual vs auto mpg) = %.2f, 95%% CI %.2f to %.2f, Hedges g = %.2f\n",
    $d->{estimate}, @{ $d->{conf_int} }, $d->{hedges_g};

# Standardised mean difference: a balance check used in observational studies.
my @wt_manual = map { $_->{wt} } grep {  $_->{am} } values %$mtcars;
my @wt_auto   = map { $_->{wt} } grep { !$_->{am} } values %$mtcars;
printf "SMD of weight between groups = %.2f (|SMD| < 0.1 is balanced)\n",
    smd(\@wt_manual, \@wt_auto);
