#!/usr/bin/env perl
# t/01_setup.t - Test suite, part 1: is the environment ready?
# Checks the Perl version, that Stats::LikeR loads (including its compiled
# C/XS part), that every data file is present, and that the setup check runs.
use strict;
use warnings;
use FindBin qw($Bin);
use Test::More;

my $root = "$Bin/..";

ok($] >= 5.010001, "Perl $] is 5.10.1 or newer");
use_ok('Stats::LikeR', qw(mean sd)) or BAIL_OUT('Stats::LikeR is not installed: run setup/install_ubuntu.sh');
diag("Stats::LikeR $Stats::LikeR::VERSION on Perl " . sprintf('%vd', $^V));
is(Stats::LikeR::mean([1, 2, 3, 4]), 2.5, 'C/XS code answers: mean(1..4) = 2.5');

for my $f (qw(mtcars.tsv titanic.csv HepatitisCdata.csv sleepstudy.csv bioChemists.csv
              apistrat.csv CigarettesSW.csv glmer.cbpp.csv patients.csv
              perl_benchmarks.tsv r_benchmarks.tsv python_benchmarks.tsv)) {
    ok(-r "$root/data/$f", "data/$f is present");
}

my $out = `"$^X" "$root/setup/check_install.pl" 2>&1`;
is($? >> 8, 0, 'setup/check_install.pl exits cleanly');
like($out, qr/Setup OK/, 'setup/check_install.pl reports Setup OK');

done_testing();
