#!/usr/bin/env perl
# t/02_chapters.t - Test suite, part 2: every chapter script.
# Runs each chapter script in a separate perl, then checks that it exits
# cleanly, printed no Perl warnings, and printed the key results the book
# quotes. Expected values come from running the scripts on Stats::LikeR 0.3507;
# most also match R. Run one chapter only with:  CHAPTER=14 prove -v t/02_chapters.t
use strict;
use warnings;
use FindBin qw($Bin);
use Test::More;

my $root = "$Bin/..";

# script => [ list of patterns its output must contain ]
my %expect = (
  'ch01_why_perl_needs_r/ch01_synopsis.pl'          => [ qr/mean SBP 152\.1/, qr/drug - placebo: t = -6\.39/ ],
  'ch02_getting_started/ch02_stats.pl'              => [ qr/Mean: 30\b/, qr/Median: 30\b/, qr/Standard Deviation: 15\.811388/ ],
  'ch02_getting_started/ch02_imports_and_help.pl'   => [ qr/mean\(1\.\.10\) = 5\.5/, qr/MEAN/ ],
  'ch03_r_semantics/ch03_empty_nan_undef.pl'        => [ qr/mean\(1, NaN, 3\)\s+= NaN/i, qr/Guarded call returns undef/ ],
  'ch03_r_semantics/ch03_formulas.pl'               => [ qr/mpg ~ wt\s+R-squared = 0\.7528/, qr/mpg ~ wt \+ hp\s+R-squared = 0\.8268/ ],
  'ch04_data_frame_shapes/ch04_four_shapes.pl'      => [ qr/HoH\s+dftype=HoH/, qr/AoA\s+dftype=AoA\s+nrow=3/ ],
  'ch04_data_frame_shapes/ch04_convert_shapes.pl'   => [ qr/cor\(height, weight\) = 0\.9974/, qr/A=2 B=1/ ],
  'ch05_reading_viewing/ch05_read_table.pl'         => [ qr/titanic: AoH with 2207 rows/, qr/238 female rows/ ],
  'ch05_reading_viewing/ch05_view_summary.pl'       => [ qr/615 rows x 13 cols/, qr/Captured \d+ characters/ ],
  'ch06_select_filter_transform/ch06_titanic_cleaning.pl' => [ qr/Adult women in 1st class: 138/, qr/England\s+1125/ ],
  'ch06_select_filter_transform/ch06_dedupe_bin_seq.pl'   => [ qr/quartile edges: 22 32\.75 44 56\.5 70/, qr/seq\(1, 2, 0\.25\): 1, 1\.25, 1\.5, 1\.75, 2/ ],
  'ch07_group_join_reshape/ch07_group_agg.pl'       => [ qr/female\s+0\.7341/, qr/cyl 4: n = 11, mean mpg = 26\.66/ ],
  'ch07_group_join_reshape/ch07_join_reshape.pl'    => [ qr/intersection: EGFR TP53/, qr/ljoin: s1 grade = A/ ],
  'ch08_missing_data_writing/ch08_missing_data.pl'  => [ qr/ffill: 1 1 1 4 4/, qr/interpolate: 0 2\.5 7\.5 10/ ],
  'ch08_missing_data_writing/ch08_write_table.pl'   => [ qr/mpg_by_cyl\.xlsx/, qr/26\.6636363/ ],
  'ch09_descriptive/ch09_center_spread_shape.pl'    => [ qr/mean = 20\.0906/, qr/sd = 6\.0269/, qr/25%=15\.425/ ],
  'ch09_descriptive/ch09_cor_hist_density.pl'       => [ qr/Pearson\s+r\(wt, mpg\) = -0\.8677/ ],
  'ch09_descriptive/ch09_table_one.pl'              => [ qr/t-test/, qr/chi-squared/ ],
  'ch10_distributions/ch10_dpq_functions.pl'        => [ qr/pnorm\(1\.96\)\s+= 0\.9750021/, qr/qt\(0\.975, df => 10\)\s+= 2\.2281389/ ],
  'ch10_distributions/ch10_simulation.pl'           => [ qr/bootstrap 95% CI/, qr/audit sample: P\d+ P\d+ P\d+/ ],
  'ch11_comparing_groups/ch11_t_tests.pl'           => [ qr/Welch:\s+t = 4\.490/, qr/n = 63\.8 per group/ ],
  'ch11_comparing_groups/ch11_nonparametric.pl'     => [ qr/Kruskal-Wallis:\s+chi2 = 0\.7714/, qr/Dunn A - B\s+z = -2\.760/ ],
  'ch11_comparing_groups/ch11_anova.pl'             => [ qr/aov\s+cyl_f: F = 39\.698/, qr/Welch one-way: F = 31\.624/ ],
  'ch12_categorical/ch12_contingency.pl'            => [ qr/odds ratio = 10\.70/, qr/X2 = 5\.7947, p = 0\.2150/ ],
  'ch12_categorical/ch12_proportions_epi.pl'        => [ qr/binom_test 9\/10: p = 0\.0215/, qr/age-adjusted rate = 1312\.5/ ],
  'ch13_correlation_effects/ch13_cor_test_effects.pl' => [ qr/pearson\s+estimate = -0\.8677/, qr/Cohen's d .* = 1\.48/ ],
  'ch13_correlation_effects/ch13_p_adjust.pl'       => [ qr/BH\s+0\.0250\s+0\.0500/, qr/BH-adjusted < 0\.05: \d+/ ],
  'ch14_linear_regression/ch14_football_ml.pl'      => [ qr/Predicted points: 35\.00/ ],
  'ch14_linear_regression/ch14_mtcars_lm.pl'        => [ qr/Intercept\s+37\.2273/, qr/R-squared 0\.8268/ ],
  'ch15_glm/ch15_titanic_logistic.pl'               => [ qr/gendermale\s+0\.083/, qr/P\(survive\)/ ],
  'ch15_glm/ch15_count_models.pl'                   => [ qr/negative binomial AIC 3134\.1/, qr/svyglm: meals coefficient -3\.142/ ],
  'ch15_glm/ch15_iv_zerotrunc.pl'                   => [ qr/price elasticity of demand: -1\.277/ ],
  'ch16_mixed_survival_pca/ch16_mixed_models.pl'    => [ qr/Days: 10\.47 ms per day/, qr/between-herd sd 0\.642/ ],
  'ch16_mixed_survival_pca/ch16_survival.pl'        => [ qr/treatment median survival: 22/, qr/log-rank: chi2 = 19\.94/ ],
  'ch16_mixed_survival_pca/ch16_prcomp.pl'          => [ qr/PC1 explains\s+85\.5%/ ],
  'ch17_classifiers/ch17_roc_auc.pl'                => [ qr/AUC = 0\.933/, qr/BEDROC/ ],
  'ch18_benchmarks/ch18_lang_compare.pl'            => [ qr/^mean\s/m, qr/^lm\s/m ],
  'ch18_benchmarks/ch18_mini_benchmark.pl'          => [ qr/XS is [\d.]+x faster/ ],
  'ch19_xs_internals/ch19_numerical_accuracy.pl'    => [ qr/Stats::LikeR mean\s+= 0\.5/, qr/2 \* pnorm\(-9\)\s+= 2\.25718e-19/ ],
  'ch20_testing_community/ch20_reproducible_report.pl' => [ qr/titanic_report\.xlsx/, qr/gendermale/ ],
);

# Every chapter script on disk must have an entry above, so a new script
# cannot be forgotten.
my @on_disk = map { s{^\Q$root\E/}{}r } sort glob("$root/ch*/*.pl");
for my $s (@on_disk) {
    ok(exists $expect{$s}, "$s has expected results in this test") or next;
}

my $only = $ENV{CHAPTER};
for my $script (sort keys %expect) {
    next if defined $only && $script !~ /^ch0*\Q$only\E_/;
    subtest $script => sub {
        my $out = `"$^X" "$root/$script" 2>&1`;
        is($? >> 8, 0, 'exits with status 0') or diag($out);
        unlike($out, qr/^(?:Use of uninitialized|Argument ".*" isn't numeric)/m,
               'prints no Perl warnings');
        like($out, $_, "output matches $_") for @{ $expect{$script} };
    };
}

done_testing();
