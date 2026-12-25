#!/usr/bin/env perl
# ch14_mtcars_lm.pl - Chapter 14: Linear Regression and Prediction
# Fit, read and check a multiple regression on the Motor Trend data, predict
# new cars, compare nested models and check collinearity.
# Based on the GitHub example lm.pl.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table lm predict anova vif);

my $mtcars = read_table("$Bin/../data/mtcars.tsv", output_type => 'hoh',
                        auto_row_names => 'model');

my $fit = lm(formula => 'mpg ~ wt + hp', data => $mtcars);

# The coefficient table, laid out like R's summary(lm(...)).
printf "%-10s %10s %10s %8s %10s\n", 'term', 'Estimate', 'Std.Error', 't', 'p';
for my $term (qw(Intercept wt hp)) {
    my $s = $fit->{summary}{$term};
    printf "%-10s %10.4f %10.4f %8.3f %10.3g\n", $term, $s->{Estimate},
        $s->{'Std. Error'}, $s->{'t value'}, $s->{'Pr(>|t|)'};
}
printf "R-squared %.4f, adjusted %.4f, model F p-value %.3g\n",
    $fit->{r_squared}, $fit->{adj_r_squared}, $fit->{f_pvalue};

# Predict mpg for two hypothetical cars.
my $new = [ { wt => 2.5, hp => 100 }, { wt => 4.0, hp => 220 } ];
my $yhat = predict($fit, $new);
printf "predicted mpg: light car %.1f, heavy car %.1f\n", $yhat->{1}, $yhat->{2};

# Largest residual: which car does the model fit worst?
my ($worst) = sort { abs($fit->{residuals}{$b}) <=> abs($fit->{residuals}{$a}) }
              keys %{ $fit->{residuals} };
printf "largest residual: %s (%.2f mpg)\n", $worst, $fit->{residuals}{$worst};

# Does adding displacement help? Compare nested models (R's anova(m1, m2)).
my $cmp = anova($mtcars, 'mpg ~ wt + hp', 'mpg ~ wt + hp + disp');
printf "adding disp: F = %.3f, p = %.3f\n", $cmp->[1]{F}, $cmp->[1]{'Pr(>F)'};

# Variance inflation factors: above about 5 signals collinearity.
my $v = vif($mtcars, 'mpg ~ wt + hp + disp');
printf "VIF %-5s %.2f\n", $_, $v->{$_} for sort { $v->{$b} <=> $v->{$a} } keys %$v;
