#!/usr/bin/env perl
# t/03_validate_against_r.t - Test suite, part 3: numbers checked against R.
# Runs the Chapter 20 test file, whose expected values come from R.
use strict;
use warnings;
use FindBin qw($Bin);
do "$Bin/../ch20_testing_community/ch20_validate_against_r.t" or die $@ || $!;
