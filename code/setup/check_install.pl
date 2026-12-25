#!/usr/bin/env perl
# check_install.pl - Setup check: run this first.
# Confirms that Stats::LikeR loads, reports its version and the Perl version,
# and makes one call into the C/XS code to prove the compiled part works.
use strict;
use warnings;

# Load the module at run time so a missing install gives a friendly message.
eval { require Stats::LikeR; Stats::LikeR->import(qw(mean sd)); 1 }
    or die "Stats::LikeR is not installed. Run setup/install_ubuntu.sh first.\n$@";

printf "Perl version        : %vd\n", $^V;
printf "Stats::LikeR version: %s\n", $Stats::LikeR::VERSION;

# mean() and sd() are implemented in C; if this prints, the XS build is fine.
my @x = (2, 4, 4, 4, 5, 5, 7, 9);
printf "mean(2,4,4,4,5,5,7,9) = %g   sd = %.6f\n", mean(@x), sd(@x);
print "Setup OK. Run the chapter scripts with: perl chNN_xxx/script.pl\n";
