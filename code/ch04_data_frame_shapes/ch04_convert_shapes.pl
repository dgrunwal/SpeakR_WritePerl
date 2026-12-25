#!/usr/bin/env perl
# ch04_convert_shapes.pl - Chapter 4: The Four Data Frame Shapes
# Converting between shapes, pulling out columns, and transposing.
use strict;
use warnings;
use Stats::LikeR qw(aoh2hoa aoh2hoh hoa2aoh hoa2hoh hoh2hoa h2aoh df2h
                    avals vals transpose matrix col2col value_counts);

my $aoh = [ { id => 'p1', kd => 12.4, chain => 'A' },
            { id => 'p2', kd => 8.1,  chain => 'B' },
            { id => 'p3', kd => 15.0, chain => 'A' } ];

my $hoa = aoh2hoa($aoh);               # rows -> columns
print "aoh2hoa kd column : @{ $hoa->{kd} }\n";

my $hoh = aoh2hoh($aoh, 'id');         # rows keyed by the id column
print "aoh2hoh p2 kd     : $hoh->{p2}{kd}\n";

my $back = hoa2aoh($hoa);              # columns -> rows again
print "hoa2aoh row 0 id  : $back->[0]{id}\n";

my $hoh2 = hoa2hoh($hoa, 'id');        # columns -> named rows
my $hoa2 = hoh2hoa($hoh2);             # named rows -> columns
print "hoa2hoh/hoh2hoa   : ", join(',', sort keys %$hoa2), "\n";

# avals returns a list; vals returns an array reference.
my @kd = avals($aoh, 'kd');
my $kd = vals($aoh, 'kd');
print "avals: @kd   vals: [@$kd]\n";

# A plain hash (e.g. counts) to a two-column table, and back.
my $counts = value_counts($aoh, 'chain');           # { A => 2, B => 1 }
my $tbl    = h2aoh($counts, var_name => 'chain', value_name => 'n');
my $h      = df2h($tbl, var_name => 'chain', value_name => 'n');
print "h2aoh/df2h round trip: A=$h->{A} B=$h->{B}\n";

# matrix() fills column by column, as in R; transpose() swaps rows and columns.
my $m = matrix(data => [1 .. 6], nrow => 2);
my $t = transpose($m);
print "matrix rows: ", join(' | ', map { "@$_" } @$m), "\n";
print "transposed : ", join(' | ', map { "@$_" } @$t), "\n";

# col2col applies a two-column function to every pair of columns.
my %d = (height => [150, 160, 170, 180], weight => [50, 58, 69, 80],
         age    => [20, 35, 30, 50]);
my $r = col2col(\%d, 'cor');
printf "cor(height, weight) = %.4f\n", $r->{height}{weight};
