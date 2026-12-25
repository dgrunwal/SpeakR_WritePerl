#!/usr/bin/env perl
# ch17_roc_auc.pl - Chapter 17: Evaluating Classifiers
# Train a logistic model, then judge how well its scores separate the
# classes: ROC curve, AUC with confidence interval, best threshold, and the
# early-recognition metric BEDROC used in virtual screening.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table glm roc auc auroc bedroc);

my $mtcars = read_table("$Bin/../data/mtcars.tsv", output_type => 'hoh',
                        auto_row_names => 'model');

# Predict whether a car has a manual gearbox (am = 1) from its weight.
my $fit = glm(formula => 'am ~ wt', data => $mtcars, family => 'binomial');
my @cars   = sort keys %$mtcars;
my @scores = map { $fit->{fitted_values}{$_} } @cars;
my @labels = map { $mtcars->{$_}{am} } @cars;

my $r = roc(\@scores, \@labels);
printf "AUC = %.3f (95%% CI %.3f-%.3f)\n", $r->{auc}, @{ $r->{auc_ci} };
my $cut = $r->{youden};
printf "best threshold %.3f: sensitivity %.2f, specificity %.2f\n",
    $cut->{threshold}, $cut->{sensitivity}, $cut->{specificity};

# The same AUC two other ways; note auroc takes (labels, scores),
# like scikit-learn's roc_auc_score(y, s).
printf "auc() = %.3f, auroc() = %.3f\n", auc(\@scores, \@labels), auroc(\@labels, \@scores);

# BEDROC rewards models that rank the positives at the very top of the list.
my $b = bedroc(\@scores, \@labels, alpha => 20);
printf "BEDROC (alpha 20) = %.3f\n", $b->{bedroc};
