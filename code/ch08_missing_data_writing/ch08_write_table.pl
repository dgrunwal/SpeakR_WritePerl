#!/usr/bin/env perl
# ch08_write_table.pl - Chapter 8: Missing Data and Writing Results
# Writing results as CSV, TSV and a real Excel workbook, then reading back.
# Based on the GitHub examples write.table.pl and xlsx.pl.
use strict;
use warnings;
use FindBin qw($Bin);
use File::Temp qw(tempdir);
use Stats::LikeR qw(read_table write_table agg view);

my $out = tempdir(CLEANUP => 1);     # use your own folder in real work

my $mtcars = read_table("$Bin/../data/mtcars.tsv", auto_row_names => 'model');
my $by_cyl = agg($mtcars, by => 'cyl', agg => { mpg => ['mean', 'sd'], hp => 'mean' });

write_table($by_cyl, "$out/mpg_by_cyl.csv");                 # comma-separated
write_table($by_cyl, "$out/mpg_by_cyl.tsv", sep => "\t");    # tab-separated
write_table($by_cyl, "$out/mpg_by_cyl.xlsx");                # Excel, built in C

# Hash of Hashes: the row names become a named column.
my %taxa = (9606 => { species => 'Homo sapiens' }, 10090 => { species => 'Mus musculus' });
write_table(\%taxa, "$out/taxa.tsv", sep => "\t", row_names => 'taxid');

# Missing values: choose how undef is written.
write_table({ x => [1, undef, 3] }, "$out/na.csv", undef_val => 'NA');

for my $f (qw(mpg_by_cyl.csv mpg_by_cyl.xlsx taxa.tsv na.csv)) {
    print "--- $f\n";
    view(read_table("$out/$f"));
}
