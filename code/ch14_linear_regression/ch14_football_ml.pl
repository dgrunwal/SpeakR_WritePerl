#!/usr/bin/perl
# ch14_football_ml.pl - Chapter 14: Linear Regression and Prediction
# The author's machine-learning example: train a linear model on known games,
# then predict points for a number of offensive yards it has never seen.
# The five training points lie exactly on points = 0.1 * yards - 10, so the
# prediction for 450 yards is 35.00.
use strict;
use warnings;
use Stats::LikeR qw(lm predict);

binmode(STDOUT, ':encoding(UTF-8)');   # so the copyright sign prints correctly

# Step 1: Prepare training data (a Hash of Arrays: one array per column)
my $training = {
    yards  => [200, 250, 300, 350, 400],
    points => [10, 15, 20, 25, 30]
};

# Step 2: Train the model (R formula: points explained by yards)
my $model = lm(
    formula => 'points ~ yards',
    data    => $training
);

# Step 3: Supply previously unseen data
my $test = {
    yards => [450]
};

# Step 4: Make a prediction. predict() returns a hashref keyed by row name;
# with no row names the rows are numbered from 1, hence ->{1}.
my $prediction = predict($model, $test);

# Step 5: Display results
print "Offensive yards: 450\n";
printf "Predicted points: %.2f\n", $prediction->{1};

print "\x{A9} 2026 David Grunwald. MIT License.\n";
