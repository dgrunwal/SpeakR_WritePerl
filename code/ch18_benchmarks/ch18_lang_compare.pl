#!/usr/bin/env perl
# ch18_lang_compare.pl - Chapter 18: Speed: Benchmarks Against R and Python
# Uses Stats::LikeR to analyse the project's own benchmark timings: for each
# function, compare Perl, R and Python times with Welch's one-way test.
# Based on the GitHub example lang.compare.pl and the *_benchmarks.tsv files.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table vals uniq filter col oneway_test);

my $DATA = "$Bin/../data";
my @lang = qw(perl r python);
my %d = map { $_ => read_table("$DATA/${_}_benchmarks.tsv") } @lang;

my @funcs = uniq(@{ vals($d{r}, 'Stats::LikeR function') });
printf "%-16s %12s %12s %12s %10s\n", 'function', 'Perl (s)', 'R (s)', 'Python (s)', 'p';
for my $func (@funcs) {
    my %times;
    for my $lang (@lang) {
        my $rows = filter($d{$lang}, col('Stats::LikeR function') eq $func);
        $times{$lang} = vals($rows, 'time');
    }
    next if grep { @{ $times{$_} } < 2 } @lang;      # need 2+ timings per language
    my $ow = oneway_test(\%times);
    my $m  = $ow->{group_stats}{mean};
    printf "%-16s %12.3g %12.3g %12.3g %10.3g\n", $func, @$m{@lang}, $ow->{Group}{'Pr(>F)'};
}
