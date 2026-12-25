#!/usr/bin/env perl
# demo.pl - Chapter 19: call the C function you just compiled and compare it
# with Stats::LikeR::mean. Run with:  perl -Mblib demo.pl
use strict;
use warnings;
use My::FastMean qw(fast_mean);
use Stats::LikeR qw(mean);

my @x = (1e16, 1, -1e16, 1);
printf "fast_mean = %g, Stats::LikeR::mean = %g\n", fast_mean(\@x), mean(\@x);
printf "fast_mean(1..100) = %g\n", fast_mean([1 .. 100]);
