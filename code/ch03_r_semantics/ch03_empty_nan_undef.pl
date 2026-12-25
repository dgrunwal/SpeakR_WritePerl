#!/usr/bin/env perl
# ch03_empty_nan_undef.pl - Chapter 3: Thinking in R Semantics
# How Stats::LikeR treats empty input, NaN and undef, compared with List::Util.
use strict;
use warnings;
use List::Util ();
use Stats::LikeR qw(min max mean sum);

my @empty;

# List::Util quietly returns undef for an empty list ...
my $lu = List::Util::min(@empty);
print 'List::Util::min(@empty)    = ', (defined $lu ? $lu : 'undef'), "\n";

# ... but Stats::LikeR croaks, because an empty sample is almost always a bug.
# Catch it with eval and show the first part of the message:
eval { min(@empty) };
my ($msg) = $@ =~ /(?:^|\n)(\w+: error: [^\n]*|\S.*? needs [^\n]*?)(?: at |\n)/;
print 'Stats::LikeR::min(@empty)  died: ', $msg, "\n";

# The README says a reference to an empty array returns undef instead.
# In version 0.3507 it croaks as well, so guard the call yourself:
eval { min(\@empty) };
($msg) = $@ =~ /^(.*?) at /;
print 'Stats::LikeR::min(\@empty) died: ', $msg, "\n";
my $safe = @empty ? min(\@empty) : undef;
print 'Guarded call returns ', (defined $safe ? $safe : 'undef'), "\n";

# NaN propagates, exactly as in R: mean(c(1, NaN, 3)) is NaN.
my $nan = 'NaN' + 0;
print 'mean(1, NaN, 3)   = ', mean(1, $nan, 3), "\n";

# Lists and array references can be mixed freely.
print 'sum([1,2], 3, [4]) = ', sum([1, 2], 3, [4]), "\n";
print 'max(1..8, 4, 5)    = ', max(1 .. 8, 4, 5), "\n";
