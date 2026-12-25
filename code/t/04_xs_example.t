#!/usr/bin/env perl
# t/04_xs_example.t - Test suite, part 4: build and run the Chapter 19 C/XS
# example in a temporary copy, so the chapter folder stays clean.
# Skipped when no C compiler or make is available.
use strict;
use warnings;
use FindBin qw($Bin);
use Test::More;
use File::Temp qw(tempdir);
use Config;

my $make = $Config{make} || 'make';
plan skip_all => "no '$make' or C compiler found"
    unless system("$make --version >/dev/null 2>&1") == 0
        && system("$Config{cc} --version >/dev/null 2>&1") == 0;

my $src = "$Bin/../ch19_xs_internals/xs_example";
my $tmp = tempdir(CLEANUP => 1);

# Copy only the four source files. Copying the whole folder would also copy
# any earlier build output and, on WSL, hidden "name:Zone.Identifier" files
# that Windows attaches to downloads; a colon in a file name breaks make.
mkdir "$tmp/lib"; mkdir "$tmp/lib/My";
for my $f ('FastMean.xs', 'Makefile.PL', 'demo.pl', 'lib/My/FastMean.pm') {
    system('cp', "$src/$f", "$tmp/$f") == 0 or BAIL_OUT("cannot copy $f");
}

my $log = `cd "$tmp" && "$^X" Makefile.PL 2>&1 && $make 2>&1`;
is($? >> 8, 0, 'perl Makefile.PL && make succeeds') or diag($log);
if ($log =~ /multiple target patterns/) {
    diag("A file name with a colon reached the Makefile. On WSL, remove Windows'\n"
       . "Zone.Identifier files with:  find . -name '*:Zone.Identifier' -delete");
}

my $out = `cd "$tmp" && "$^X" -Mblib demo.pl 2>&1`;
like($out, qr/fast_mean = 0\.5, Stats::LikeR::mean = 0\.5/, 'C fast_mean agrees with Stats::LikeR::mean');
like($out, qr/fast_mean\(1\.\.100\) = 50\.5/, 'fast_mean(1..100) = 50.5');

done_testing();
