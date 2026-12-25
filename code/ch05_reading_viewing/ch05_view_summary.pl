#!/usr/bin/env perl
# ch05_view_summary.pl - Chapter 5: Reading and Viewing Data
# Inspecting a data set with view() and summary(), like R's head() and summary().
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table view summary);

my $hep = read_table("$Bin/../data/HepatitisCdata.csv");

view($hep);                                   # first 6 rows
view($hep, n => 3, cols => [qw(Age Sex ALB ALT)], na => 'NA');

# summary() gives Min, 1st Qu., Median, Mean, 3rd Qu., Max for each column.
summary($hep);

# return_only => 1 captures the text instead of printing it.
my $txt = view($hep, n => 2, return_only => 1);
print "Captured ", length($txt), " characters of view() output\n";
