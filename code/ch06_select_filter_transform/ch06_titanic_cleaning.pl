#!/usr/bin/env perl
# ch06_titanic_cleaning.pl - Chapter 6: Selecting, Filtering and Transforming
# Cleaning the Titanic passenger list. Based on the GitHub example titanic.pl.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table cfilter select_cols drop_cols assign filter col
                    rename_cols csort value_counts view nrow);

# na_strings maps the text 'NA' (missing age, country) to undef.
my $titanic = read_table("$Bin/../data/titanic.csv", na_strings => 'NA');

# Drop columns we will not use (cfilter keeps or removes named columns).
$titanic = cfilter($titanic, remove => ['ticketno', 'embarked']);

# Recode the outcome from 'yes'/'no' to 1/0 with assign(). Inside the sub,
# $_ is the current row (a hashref).
$titanic = assign($titanic, survived => sub { $_->{survived} eq 'yes' ? 1 : 0 });

# filter() with col() expressions: adult women travelling first class.
my $women1 = filter($titanic,
    (col('gender') eq 'female') & (col('class') eq '1st') & (col('age') >= 18));
printf "Adult women in 1st class: %d\n", nrow($women1);

# Keep a few columns, rename one, then sort by fare (highest first).
my $small = select_cols($women1, 'name', 'age', 'fare', 'survived');
$small = rename_cols($small, fare => 'fare_gbp');
my $sorted = csort($small, sub { $b->{fare_gbp} <=> $a->{fare_gbp} });
view($sorted, n => 5);

# drop_cols is the opposite of select_cols.
my $no_names = drop_cols($small, 'name');
print "Columns after drop_cols: ", join(', ', sort keys %{ $no_names->[0] }), "\n";

# How many passengers came from each country? (top 5)
my $vc = value_counts($titanic, 'country');
my @top = (sort { $vc->{$b} <=> $vc->{$a} } keys %$vc)[0 .. 4];
printf "%-15s %d\n", $_, $vc->{$_} for @top;
