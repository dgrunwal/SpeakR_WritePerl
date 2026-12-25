#!/usr/bin/env perl
# ch18_mini_benchmark.pl - Chapter 18: Speed: Benchmarks Against R and Python
# A small benchmark you can run yourself: Stats::LikeR (C/XS) against pure
# Perl and List::Util for the mean and standard deviation of a million numbers.
# Results depend on your machine; run it a few times.
use strict;
use warnings;
use Time::HiRes qw(time);
use List::Util ();
use Stats::LikeR qw(mean sd runif);

my $x = runif(n => 1_000_000);

sub pure_mean { my $s = 0; $s += $_ for @{ $_[0] }; $s / @{ $_[0] } }
sub pure_sd {
    my $m = pure_mean($_[0]);
    my $ss = 0; $ss += ($_ - $m) ** 2 for @{ $_[0] };
    sqrt($ss / (@{ $_[0] } - 1));
}

sub timeit {
    my ($label, $code) = @_;
    my $t0 = time; my $r; $r = $code->() for 1 .. 10; my $dt = (time - $t0) / 10;
    printf "%-28s %9.5f s   result %.6f\n", $label, $dt, $r;
    return $dt;
}

my $xs  = timeit('Stats::LikeR::mean',     sub { mean($x) });
my $pl  = timeit('pure Perl mean',         sub { pure_mean($x) });
my $lu  = timeit('List::Util::sum0 / n',   sub { List::Util::sum0(@$x) / @$x });
my $xs2 = timeit('Stats::LikeR::sd',       sub { sd($x) });
my $pl2 = timeit('pure Perl sd',           sub { pure_sd($x) });
printf "mean: XS is %.1fx faster than pure Perl; sd: %.1fx\n", $pl / $xs, $pl2 / $xs2;
