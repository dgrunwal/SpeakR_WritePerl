#!/usr/bin/env perl
# ch20_reproducible_report.pl - Chapter 20: Testing, Validation and Community
# A complete, reproducible mini-report that ties the book together: read,
# clean, summarise, test, model and write results to Excel, recording the
# Perl and module versions so the analysis can be repeated exactly.
use strict;
use warnings;
use FindBin qw($Bin);
use File::Temp qw(tempdir);
use Stats::LikeR qw(read_table assign agg chisq_test glm write_table view);

my $out = tempdir(CLEANUP => 1);   # change to a real folder to keep the files

my $titanic = read_table("$Bin/../data/titanic.csv", na_strings => 'NA');
$titanic = assign($titanic, survived => sub { $_->{survived} eq 'yes' ? 1 : 0 });

my $rates = agg($titanic, by => 'class', agg => { survived => ['mean', 'n'] });

my %n; $n{ $_->{class} }{ $_->{survived} }++ for @$titanic;
my $chi = chisq_test([ map { [ $n{$_}{1} // 0, $n{$_}{0} // 0 ] } sort keys %n ]);

my $fit = glm(formula => 'survived ~ class + gender', data => $titanic, family => 'binomial');
my $coef = [ map { { term => $_, odds_ratio => $fit->{exp}{$_}{estimate},
                     p_value => $fit->{summary}{$_}{'Pr(>|z|)'} } }
             grep { $_ ne 'Intercept' } sort keys %{ $fit->{summary} } ];

my $versions = [ { item => 'perl', value => sprintf('%vd', $^V) },
                 { item => 'Stats::LikeR', value => $Stats::LikeR::VERSION },
                 { item => 'chi-square p (class x survival)', value => $chi->{p_value} } ];

# One workbook, three sheets: pass a hash of frames, keys become sheet names.
write_table({ rates => $rates, model => $coef, versions => $versions },
            "$out/titanic_report.xlsx");
view($rates, n => 10);
view($coef, n => 20);
print "Report written to $out/titanic_report.xlsx\n";
