#!/usr/bin/env perl
# ch06_dedupe_bin_seq.pl - Chapter 6: Selecting, Filtering and Transforming
# Removing duplicates, unique values, binning into quantiles, sequences and
# splitting work into chunks.
use strict;
use warnings;
use Stats::LikeR qw(drop_duplicates uniq qcut seq chunk);

my $aoh = [ { id => 1, v => 'a' }, { id => 1, v => 'b' }, { id => 2, v => 'c' } ];
my $first = drop_duplicates($aoh, subset => 'id');                 # keep first
my $last  = drop_duplicates($aoh, subset => 'id', keep => 'last'); # keep last
print "keep first: ", join(',', map { "$_->{id}$_->{v}" } @$first), "\n";
print "keep last : ", join(',', map { "$_->{id}$_->{v}" } @$last),  "\n";

# uniq keeps the first occurrence of each value, in order.
print "uniq: ", join(' ', uniq(qw(b a b c a))), "\n";

# qcut: cut values into 4 equal-count bins (quartiles), like pandas.qcut.
my @ages = (22, 25, 31, 38, 41, 47, 52, 58, 63, 70);
my @edges = qcut(\@ages, 4);                   # list context: the 5 cut points
my ($codes) = qcut(\@ages, 4, codes => 1);     # the bin of each value
print "quartile edges: @edges\n";
print "bin of each age: @$codes\n";

# seq() is R's seq(): from, to, by.
print "seq(1, 2, 0.25): ", join(', ', seq(1, 2, 0.25)), "\n";

# chunk() splits a list into parts, e.g. to spread work across processes.
my @groups = chunk([1 .. 10], parts => 3);
print "chunk into 3 parts: ", join(' | ', map { "@$_" } @groups), "\n";
