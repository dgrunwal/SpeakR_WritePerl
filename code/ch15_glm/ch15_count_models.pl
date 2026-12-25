#!/usr/bin/env perl
# ch15_count_models.pl - Chapter 15: Generalized Linear Models
# Count outcomes: Poisson and negative binomial regression, a hurdle model for
# excess zeros, and a survey-weighted model.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table glm hurdle svyglm anova);

my $DATA = "$Bin/../data";

# Articles published by PhD biochemists (bioChemists data from R's pscl).
my $bio = read_table("$DATA/bioChemists.csv");
my $pois = glm(formula => 'art ~ fem + mar + kid5 + ment', data => $bio, family => 'poisson');
my $nb   = glm(formula => 'art ~ fem + mar + kid5 + ment', data => $bio, family => 'negbin');
printf "Poisson AIC %.1f vs negative binomial AIC %.1f (lower is better)\n",
    $pois->{aic}, $nb->{aic};
printf "NB rate ratio for each extra child under 5: %.3f\n", $nb->{exp}{kid5}{estimate};

# Hurdle model: one part for "any articles at all", one for how many.
my $h = hurdle(formula => 'art ~ fem + kid5 + ment', data => $bio, dist => 'negbin');
printf "hurdle: mentor effect on any article (log odds) %.3f, on the count %.3f\n",
    $h->{coefficients}{zero}{ment}, $h->{coefficients}{count}{ment};

# Survey-weighted regression on the California schools stratified sample.
my $api = read_table("$DATA/apistrat.csv");
my $s = svyglm(formula => 'api00 ~ ell + meals + mobility', data => $api,
               weights => 'pw', strata => 'stype', fpc => 'fpc');
printf "svyglm: meals coefficient %.3f (SE %.3f)\n",
    $s->{summary}{meals}{Estimate}, $s->{summary}{meals}{'Std. Error'};
