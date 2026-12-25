#!/usr/bin/env perl
# ch15_iv_zerotrunc.pl - Chapter 15: Generalized Linear Models
# Two specialised models: instrumental-variables regression (two-stage least
# squares, as R's ivreg) and a zero-truncated count model (as countreg).
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table filter col ivreg zerotrunc);

my $DATA = "$Bin/../data";

# Demand for cigarettes in US states, 1995 (from R's AER package).
# Price is endogenous (it depends on demand), so tax variables are used as
# instruments for it.
my $cig = filter(read_table("$DATA/CigarettesSW.csv"), col('year') eq 'y1995');
my $iv = ivreg(formula => 'log(packs) ~ log(rprice) + log(rincome) | log(rincome) + tdiff + rtax',
               data => $cig);
printf "price elasticity of demand: %.3f (SE %.3f)\n",
    $iv->{summary}{'log(rprice)'}{Estimate}, $iv->{summary}{'log(rprice)'}{'Std. Error'};
printf "first-stage F for price: %.1f (above 10 means strong instruments)\n",
    $iv->{diagnostics}{weak}{'log(rprice)'}{statistic};

# Zero-truncated model: articles among biochemists who published at least one.
my $pubs = filter(read_table("$DATA/bioChemists.csv"), col('art') >= 1);
my $z = zerotrunc(formula => 'art ~ fem + kid5 + ment', data => $pubs, dist => 'negbin');
printf "zero-truncated NB: mentor coefficient %.4f, theta %.3f\n",
    $z->{coefficients}{ment}, $z->{theta};
