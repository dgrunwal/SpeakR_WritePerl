#!/usr/bin/env perl
# ch16_mixed_models.pl - Chapter 16: Mixed Models, Survival and Dimension Reduction
# Linear and generalized linear mixed models, as R's lme4::lmer and glmer.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table lmer glmer);

my $DATA = "$Bin/../data";

# sleepstudy: reaction time over 10 days of sleep deprivation, 18 subjects.
# Each subject gets their own intercept and their own slope for Days.
my $sleep = read_table("$DATA/sleepstudy.csv");
my $m = lmer(formula => 'Reaction ~ Days + (Days | Subject)', data => $sleep);
printf "Days: %.2f ms per day (SE %.2f, df %.1f)\n",
    @{ $m->{summary}{Days} }{'Estimate', 'Std. Error', 'df'};
printf "between-subject sd: intercept %.1f, slope %.2f\n",
    $m->{varcor}[0]{sd}{Intercept}, $m->{varcor}[0]{sd}{Days};

# cbpp: contagious bovine pleuropneumonia in herds over 4 periods.
# A binomial model of the proportion sick, with a random intercept per herd.
my $cbpp = read_table("$DATA/glmer.cbpp.csv");
my $g = glmer(formula => 'prop ~ period + (1 | herd)', data => $cbpp,
              family => 'binomial', weights => 'size');
for my $term (qw(periodp2 periodp3 periodp4)) {
    printf "%-9s log odds %.3f  p = %.3g\n", $term,
        $g->{summary}{$term}{Estimate}, $g->{summary}{$term}{'Pr(>|z|)'};
}
printf "between-herd sd %.3f\n", $g->{varcor}[0]{sd}{Intercept};
