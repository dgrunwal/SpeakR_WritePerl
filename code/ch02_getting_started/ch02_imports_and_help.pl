#!/usr/bin/env perl
# ch02_imports_and_help.pl - Chapter 2: Getting Started
# Shows the three ways to import functions and the built-in help system h(),
# which prints a function's documentation like R's ?function.
use strict;
use warnings;
use Stats::LikeR qw(h mean);           # 1) import named functions only

# 2) Call a function you did not import by its full package name.
print "Fully qualified call: ", Stats::LikeR::median(1, 3, 2), "\n";

# 3) `use Stats::LikeR qw(:all);` would import every function. Avoid it when
#    your code also uses List::Util, because min, max, sum and uniq clash.

print "mean(1..10) = ", mean(1 .. 10), "\n\n";

# Help: by name in quotes, by glob (*name) or by code reference (\&name).
# From the shell:  perl -MStats::LikeR=h -e 'h(*agg)'
h('mean');
