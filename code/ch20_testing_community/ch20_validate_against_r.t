#!/usr/bin/env perl
# ch20_validate_against_r.t - Chapter 20: Testing, Validation and Community
# A test file in the style of the project's t/ directory: each expected value
# below was produced by R 4.x, and the test checks Stats::LikeR agrees.
# Run with:  prove -v ch20_testing_community/ch20_validate_against_r.t
use strict;
use warnings;
use FindBin qw($Bin);
use Test::More;
use Stats::LikeR qw(read_table avals mean sd cor lm t_test kruskal_test
                    pnorm qt quantile);

# Compare to a relative tolerance, since printed R values are rounded.
sub near { my ($got, $want, $name, $tol) = @_; $tol //= 1e-6;
    ok(abs($got - $want) <= $tol * (abs($want) || 1), $name)
        or diag("got $got, expected $want") }

my $mtcars = read_table("$Bin/../data/mtcars.tsv", output_type => 'hoh',
                        auto_row_names => 'model');
my @mpg = avals($mtcars, 'mpg');
my @wt  = avals($mtcars, 'wt');

near(mean(\@mpg), 20.090625,  'mean(mtcars$mpg)');
near(sd(\@mpg),   6.0269481,  'sd(mtcars$mpg)');
near(cor(\@wt, \@mpg), -0.8676594, 'cor(wt, mpg)');
near(quantile(\@mpg, probs => 0.25)->{'25%'}, 15.425, 'quantile type 7, 25%');

my $fit = lm(formula => 'mpg ~ wt + hp', data => $mtcars);
near($fit->{coefficients}{Intercept}, 37.22727012, 'lm intercept');
near($fit->{coefficients}{wt},        -3.87783074, 'lm wt');
near($fit->{coefficients}{hp},        -0.03177295, 'lm hp');
near($fit->{r_squared},                0.8267855,  'lm R-squared');

near(pnorm(1.96),     0.9750021, 'pnorm(1.96)');
near(qt(0.975, 10),   2.2281389, 'qt(0.975, 10)');

# R: t.test(c(1,2,3,4), c(3,5,-3,5))
my $t = t_test([1, 2, 3, 4], [3, 5, -3, 5]);
near($t->{statistic}, 0,        't.test statistic', 1e-12);
near($t->{p_value},   1,        't.test p-value');

# R: kruskal.test(list(x, y, z)) from ?kruskal.test
my $kt = kruskal_test({ a => [2.9, 3.0, 2.5, 2.6, 3.2], b => [3.8, 2.7, 4.0, 2.4],
                        c => [2.8, 3.4, 3.7, 2.2, 2.0] });
near($kt->{statistic}, 0.7714, 'kruskal.test statistic', 1e-4);
near($kt->{p_value},   0.68,   'kruskal.test p-value',   1e-3);

# Errors are part of the contract too.
eval { mean() };
like($@, qr/no values|needs/, 'mean() with no data dies');

done_testing();
