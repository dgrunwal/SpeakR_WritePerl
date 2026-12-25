#!/usr/bin/env perl
# ch11_anova.pl - Chapter 11: Comparing Means and Distributions
# One-way and two-way ANOVA, Welch's one-way test and an effect size.
# Based on the GitHub examples aov.pl and oneway_test.pl.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table aov anova oneway_test group_by eta_squared);

my $mtcars = read_table("$Bin/../data/mtcars.tsv", output_type => 'hoa',
                        auto_row_names => 'model');

# One-way ANOVA: does mpg differ by number of cylinders? cyl is numeric in
# the file, so make a text copy so it is treated as a factor (as factor(cyl) in R).
$mtcars->{cyl_f} = [ map { "c$_" } @{ $mtcars->{cyl} } ];
my $a1 = aov($mtcars, 'mpg ~ cyl_f');
printf "aov  cyl_f: F = %.3f, p = %.3g\n", $a1->{cyl_f}{'F value'}, $a1->{cyl_f}{'Pr(>F)'};

# Two-way model with an interaction; anova() gives the sequential table.
$mtcars->{am_f} = [ map { $_ ? 'manual' : 'auto' } @{ $mtcars->{am} } ];
my $a2 = anova($mtcars, 'mpg ~ cyl_f * am_f');
for my $term ('cyl_f', 'am_f', 'cyl_f:am_f', 'Residuals') {
    my $r = $a2->{$term};
    printf "%-11s Df %2d  Sum Sq %8.2f  %s\n", $term, $r->{Df}, $r->{'Sum Sq'},
        defined $r->{'F value'} ? sprintf('F %7.3f  p %.3g', $r->{'F value'}, $r->{'Pr(>F)'}) : '';
}

# Welch's one-way test (unequal variances) on groups from group_by().
my $groups = group_by($mtcars, 'mpg', 'cyl');
my $ow = oneway_test($groups);
printf "Welch one-way: F = %.3f on %d and %.2f df, p = %.3g\n", $ow->{Group}{'F value'},
    $ow->{Group}{Df}, $ow->{Residuals}{Df}, $ow->{Group}{'Pr(>F)'};

# Effect size for the one-way ANOVA.
my $e = eta_squared($mtcars->{mpg}, $mtcars->{cyl_f});
printf "eta^2 = %.3f, omega^2 = %.3f\n", $e->{eta_sq}, $e->{omega_sq};
