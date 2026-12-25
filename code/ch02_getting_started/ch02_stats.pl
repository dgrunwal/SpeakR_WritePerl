#!/usr/bin/perl
# ch02_stats.pl - Chapter 2: Getting Started (the author's first script)
# Descriptive statistics on a short list. Expected output:
#   Mean 30, Median 30, Standard Deviation 15.8113883008419
use strict;
use warnings;
use Stats::LikeR qw(mean median sd);   # import only what you use

binmode(STDOUT, ':encoding(UTF-8)');   # so the copyright sign prints correctly

my @data = (10, 20, 30, 40, 50);

print "Data: @data\n";
print "Mean: ", mean(@data), "\n";
print "Median: ", median(@data), "\n";
print "Standard Deviation: ", sd(@data), "\n";   # sample sd, as R's sd()

print "\x{A9} 2026 David Grunwald. MIT License.\n";
