#!/usr/bin/env perl
# ch05_read_table.pl - Chapter 5: Reading and Viewing Data
# read_table() reads CSV/TSV (and .xlsx and VCF) into any of the four shapes,
# with row names, and can filter rows while reading to save memory.
# Based on GitHub examples read.table.pl, lm.pl and group_by.pl.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table view nrow dftype);

my $DATA = "$Bin/../data";

# 1) CSV to the default Array of Hashes.
my $titanic = read_table("$DATA/titanic.csv");
printf "titanic: %s with %d rows\n", dftype($titanic), nrow($titanic);

# 2) TSV with the first (unnamed) column used as row names -> Hash of Hashes.
my $mtcars = read_table("$DATA/mtcars.tsv", output_type => 'hoh',
                        auto_row_names => 'model');
print "Mazda RX4 mpg = $mtcars->{'Mazda RX4'}{mpg}\n";

# 3) Column-major Hash of Arrays, handy for models.
my $hoa = read_table("$DATA/mtcars.tsv", output_type => 'hoa',
                     auto_row_names => 'model');
print "first five mpg values: @{ $hoa->{mpg} }[0..4]\n";

# 4) Filter while reading: rows that fail are never stored in memory.
#    Here: only female patients from the Hepatitis C data.
my $women = read_table("$DATA/HepatitisCdata.csv",
    filter => { Sex => sub { $_ eq 'f' } },   # $_ is that column's value
);
printf "HepatitisC: %d female rows kept\n", nrow($women);

# 5) view() prints the first rows, the shape and the memory used.
view($mtcars, n => 5, cols => [qw(mpg cyl hp wt)]);
