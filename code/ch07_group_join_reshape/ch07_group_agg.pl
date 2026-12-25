#!/usr/bin/env perl
# ch07_group_agg.pl - Chapter 7: Grouping, Joining and Reshaping
# Split-apply-combine on the Titanic data with agg() and group_by().
# Based on the GitHub examples titanic.pl and group_by.pl.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table assign agg group_by view mean);

my $DATA = "$Bin/../data";
# na_strings maps the text 'NA' (missing age, country) to undef.
my $titanic = read_table("$DATA/titanic.csv", na_strings => 'NA');
$titanic = assign($titanic, survived => sub { $_->{survived} eq 'yes' ? 1 : 0 });

# Survival by sex: how many survived (sum), out of how many (n), and the rate.
my $by_sex = agg($titanic, by => 'gender',
                 agg => { survived => ['sum', 'n', 'mean'] });
view($by_sex);

# Two grouping columns and two summarised columns.
my $by_class = agg($titanic, by => ['class', 'gender'],
                   agg => { survived => 'mean', age => ['mean', 'count'] });
view($by_class, n => 20);

# A coderef aggregator: count missing ages in each class.
my $missing = agg($titanic, by => 'class',
    agg => { age => sub { scalar grep { !defined } @{ $_[0] } } });
view($missing);

# group_by() only splits: here mpg grouped by number of cylinders.
my $mtcars = read_table("$DATA/mtcars.tsv", auto_row_names => 'model');
my $gb = group_by($mtcars, 'mpg', 'cyl');      # { 4 => [...], 6 => [...], 8 => [...] }
printf "cyl %s: n = %2d, mean mpg = %.2f\n", $_, scalar @{ $gb->{$_} },
    mean($gb->{$_}) for sort { $a <=> $b } keys %$gb;
