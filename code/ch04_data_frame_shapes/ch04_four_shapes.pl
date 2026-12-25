#!/usr/bin/env perl
# ch04_four_shapes.pl - Chapter 4: The Four Data Frame Shapes
# The same three-row table as AoA, AoH, HoA and HoH, how to tell them apart
# with dftype(), and how to measure them with nrow/ncol/colnames/rownames.
use strict;
use warnings;
use Stats::LikeR qw(dftype nrow ncol colnames rownames);

# Array of Arrays: positional columns (first row here is data, not a header).
my $aoa = [ [ 'Ann', 34, 61.2 ], [ 'Bob', 51, 80.5 ], [ 'Cy', 47, 72.0 ] ];

# Array of Hashes: one hashref per row. read_table() returns this by default.
my $aoh = [ { name => 'Ann', age => 34, wt => 61.2 },
            { name => 'Bob', age => 51, wt => 80.5 },
            { name => 'Cy',  age => 47, wt => 72.0 } ];

# Hash of Arrays: column-major, like an R data.frame or a pandas DataFrame.
my $hoa = { name => [qw(Ann Bob Cy)], age => [34, 51, 47], wt => [61.2, 80.5, 72.0] };

# Hash of Hashes: named rows, like an R data.frame with row.names.
my $hoh = { Ann => { age => 34, wt => 61.2 },
            Bob => { age => 51, wt => 80.5 },
            Cy  => { age => 47, wt => 72.0 } };

for my $pair ([AoA => $aoa], [AoH => $aoh], [HoA => $hoa], [HoH => $hoh]) {
    my ($label, $df) = @$pair;
    printf "%-4s dftype=%-4s nrow=%d ncol=%d colnames=(%s) rownames=(%s)\n",
        $label, dftype($df), nrow($df), ncol($df),
        join(',', colnames($df)), join(',', rownames($df));
}
