#!/usr/bin/env perl
# ch09_center_spread_shape.pl - Chapter 9: Descriptive Statistics
# Center, spread, shape, ranks and scaling on the mtcars data.
# Based on the GitHub examples mean.pl, sd.pl, quantile.pl, mode.pl, rank.pl
# and skew.kurtosis.R.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table avals mean median mode sum min max sd var
                    quantile skew kurtosis rank scale);

my $mtcars = read_table("$Bin/../data/mtcars.tsv", auto_row_names => 'model');
my @mpg = avals($mtcars, 'mpg');

printf "n = %d, sum = %.1f, min = %.1f, max = %.1f\n",
    scalar @mpg, sum(\@mpg), min(\@mpg), max(\@mpg);
printf "mean = %.4f, median = %.2f, mode(cyl) = %s\n",
    mean(\@mpg), median(\@mpg), join(',', mode([ avals($mtcars, 'cyl') ]));
printf "sd = %.4f, var = %.4f\n", sd(\@mpg), var(\@mpg);

# quantile() returns a hash keyed like R's names: '25%', '50%', ...
my $q = quantile(\@mpg, probs => [0.25, 0.5, 0.75]);
printf "quartiles: %s\n", join('  ', map { "$_=$q->{$_}" } sort keys %$q);

# Shape: skewness and excess kurtosis, as in R's e1071 / moments packages.
printf "skew = %.4f, kurtosis = %.4f\n", skew(\@mpg), kurtosis(\@mpg);

# Ranks (ties averaged, like R's rank) and z-scores (R's scale).
my @r = rank(3, 1, 4, 1, 5);
my @z = scale(1 .. 5);
print "rank(3,1,4,1,5) = @r\n";
printf "scale(1..5)     = %s\n", join(' ', map { sprintf '%.3f', $_ } @z);
