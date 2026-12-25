#!/usr/bin/env perl
# ch16_prcomp.pl - Chapter 16: Mixed Models, Survival and Dimension Reduction
# Principal component analysis of four car measurements, as R's prcomp().
# Based on the GitHub example biplot.pl.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table prcomp sum);

my $mtcars = read_table("$Bin/../data/mtcars.tsv", output_type => 'hoh',
                        auto_row_names => 'model');
my @vars = qw(mpg wt hp disp);

# prcomp takes rows of numbers (an AoA). scale => 1 standardises each column
# first, which you want when the columns are in different units.
my @rows = map { [ @{ $mtcars->{$_} }{@vars} ] } sort keys %$mtcars;
my $pca = prcomp(\@rows, scale => 1);

my $total = sum([ map { $_ ** 2 } @{ $pca->{sdev} } ]);
for my $i (0 .. $#{ $pca->{sdev} }) {
    printf "PC%d explains %5.1f%% of the variance\n", $i + 1,
        100 * $pca->{sdev}[$i] ** 2 / $total;
}
print "PC1 loadings: ",
    join(', ', map { sprintf '%s %.3f', $vars[$_], $pca->{rotation}[$_][0] } 0 .. $#vars), "\n";
