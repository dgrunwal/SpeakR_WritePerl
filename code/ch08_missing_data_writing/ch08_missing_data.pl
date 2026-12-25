#!/usr/bin/env perl
# ch08_missing_data.pl - Chapter 8: Missing Data and Writing Results
# Dropping, filling and interpolating undef (missing) cells.
use strict;
use warnings;
use Stats::LikeR qw(dropna fillna ffill bfill interpolate view);

my $df = { A => [1, 2, undef, 4], B => [1, undef, 3, 4], C => [undef, 2, 4, 8] };

view(dropna($df, cols => ['A', 'B']));             # drop rows with A or B missing
view(fillna($df, value => 0));                     # every undef -> 0
view(fillna($df, value => { A => -1 }));           # only column A

my $series = [ { v => 1 }, { v => undef }, { v => undef }, { v => 4 }, { v => undef } ];
my $f = ffill($series, cols => ['v']);             # carry last value forward
my $b = bfill($series, cols => ['v']);             # pull next value back
print "ffill: ", join(' ', map { $_->{v} // 'NA' } @$f), "\n";
print "bfill: ", join(' ', map { $_->{v} // 'NA' } @$b), "\n";

# Linear interpolation, also on unequal spacing via x =>.
my $i = interpolate({ v => [0, undef, undef, 10] }, method => 'index', x => [0, 1, 3, 4]);
print "interpolate: @{ $i->{v} }\n";
