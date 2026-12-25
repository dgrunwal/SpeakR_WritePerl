#!/usr/bin/env perl
# ch12_contingency.pl - Chapter 12: Categorical Data and Proportions
# Chi-square and Fisher tests, built from a real table: Titanic survival by sex.
# Based on the GitHub examples chisq.test.pl and fisher.test.pl.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table chisq_test fisher_test cramers_v);

my $titanic = read_table("$Bin/../data/titanic.csv");

# Build a 2x2 table of counts: rows = sex, columns = survived yes/no.
my %n;
$n{ $_->{gender} }{ $_->{survived} }++ for @$titanic;
my $table = [ [ $n{female}{yes}, $n{female}{no} ],
              [ $n{male}{yes},   $n{male}{no}   ] ];
printf "            survived  died\nfemale      %8d  %4d\nmale        %8d  %4d\n",
    map { @$_ } @$table;

# Chi-square test of independence (Yates' correction on a 2x2, as in R).
my $chi = chisq_test($table);
printf "chi-square: X2 = %.2f, df = %d, p = %.3g\n",
    $chi->{statistic}{'X-squared'}, $chi->{parameter}{df}, $chi->{p_value};

# Fisher's exact test also gives the odds ratio and its confidence interval.
my $f = fisher_test($table);
printf "Fisher: odds ratio = %.2f (95%% CI %.2f-%.2f), p = %.3g\n",
    $f->{estimate}{'odds ratio'}, @{ $f->{conf_int} }, $f->{p_value};

# Effect size for the association.
my $v = cramers_v($table);
printf "Cramer's V = %.3f\n", $v->{estimate};

# Goodness of fit: do observed counts match expected proportions?
# One expected count is below 5, so you will see the same warning R gives.
my $gof = chisq_test([89, 37, 30, 28, 2], p => [0.40, 0.20, 0.20, 0.19, 0.01]);
printf "goodness of fit: X2 = %.4f, p = %.4f\n", $gof->{statistic}{'X-squared'}, $gof->{p_value};
