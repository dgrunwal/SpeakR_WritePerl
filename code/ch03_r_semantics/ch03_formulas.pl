#!/usr/bin/env perl
# ch03_formulas.pl - Chapter 3: Thinking in R Semantics
# The R formula language that lm(), glm(), anova(), aov() and vif() share.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table lm);

my $mtcars = read_table("$Bin/../data/mtcars.tsv", auto_row_names => 'model');

# Each formula below is a different model of miles per gallon.
my @formulas = (
    'mpg ~ wt',              # simple regression
    'mpg ~ wt + hp',         # two predictors
    'mpg ~ wt * hp',         # wt + hp + wt:hp (interaction)
    'mpg ~ wt + I(wt^2)',    # quadratic term with I()
    'mpg ~ log(hp) + wt',    # transformation inside the formula
    'mpg ~ wt - 1',          # no intercept
);
for my $f (@formulas) {
    my $fit = lm(formula => $f, data => $mtcars);
    printf "%-22s R-squared = %.4f   terms: %s\n", $f, $fit->{r_squared},
        join(', ', sort keys %{ $fit->{coefficients} });
}
