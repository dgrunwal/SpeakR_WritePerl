#!/usr/bin/env perl
# ch09_cor_hist_density.pl - Chapter 9: Descriptive Statistics
# Correlation and covariance, a histogram, and a kernel density estimate.
# Based on the GitHub examples cor.pl, hist.pl and density.plots.pl.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table avals cor cov hist density);

my $mtcars = read_table("$Bin/../data/mtcars.tsv", auto_row_names => 'model');
my @wt  = avals($mtcars, 'wt');
my @mpg = avals($mtcars, 'mpg');

printf "Pearson  r(wt, mpg) = %.4f\n", cor(\@wt, \@mpg);
printf "Spearman r(wt, mpg) = %.4f\n", cor(\@wt, \@mpg, 'spearman');
printf "Kendall  r(wt, mpg) = %.4f\n", cor(\@wt, \@mpg, 'kendall');
printf "cov(wt, mpg)        = %.4f\n", cov(\@wt, \@mpg);

# hist() returns R's hist() object: breaks and counts.
my $h = hist(\@mpg, breaks => 5);
for my $i (0 .. $#{ $h->{counts} }) {
    printf "(%4.1f, %4.1f]  %-12s %d\n", $h->{breaks}[$i], $h->{breaks}[$i + 1],
        '#' x $h->{counts}[$i], $h->{counts}[$i];
}

# density(): Gaussian kernel, R's default bandwidth rule (nrd0).
my $d = density(\@mpg);
my ($peak) = sort { $d->{y}[$b] <=> $d->{y}[$a] } 0 .. $#{ $d->{y} };
printf "density: bandwidth %.3f, highest at mpg = %.2f\n", $d->{bw}, $d->{x}[$peak];
