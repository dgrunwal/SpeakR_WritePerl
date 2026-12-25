#!/usr/bin/env perl
# ch15_titanic_logistic.pl - Chapter 15: Generalized Linear Models
# Logistic regression of Titanic survival, odds ratios, model fit and
# predicted probabilities. Based on the GitHub examples titanic.pl and glm.pl.
use strict;
use warnings;
use FindBin qw($Bin);
use Stats::LikeR qw(read_table assign dropna glm predict hosmer_lemeshow);

my $titanic = read_table("$Bin/../data/titanic.csv", na_strings => 'NA');
$titanic = assign($titanic, survived => sub { $_->{survived} eq 'yes' ? 1 : 0 });

# Passengers only (crew have no fare), and complete cases for the model.
$titanic = [ grep { $_->{class} =~ /^(1st|2nd|3rd)$/ } @$titanic ];
$titanic = dropna($titanic, cols => [qw(age fare)]);

my $fit = glm(formula => 'survived ~ age + class + gender',
              data => $titanic, family => 'binomial');

# exp() of each coefficient is an odds ratio; the module supplies them in ->{exp}.
printf "%-12s %8s %8s  %s\n", 'term', 'OR', 'p', '95% CI';
for my $term (sort keys %{ $fit->{summary} }) {
    next if $term eq 'Intercept';
    my $e = $fit->{exp}{$term};
    printf "%-12s %8.3f %8.3g  %.3f-%.3f\n", $term, $e->{estimate},
        $fit->{summary}{$term}{'Pr(>|z|)'}, $e->{conf_low}, $e->{conf_high};
}
printf "AIC %.1f, residual deviance %.1f on %d df\n",
    $fit->{aic}, $fit->{deviance}, $fit->{df_residual};

# Hosmer-Lemeshow goodness-of-fit test on the fitted probabilities.
my @ids  = sort { $a <=> $b } keys %{ $fit->{fitted_values} };
my @obs  = map { $titanic->[ $_ - 1 ]{survived} } @ids;
my @prob = map { $fit->{fitted_values}{$_} } @ids;
my $hl = hosmer_lemeshow(\@obs, \@prob, g => 10);
printf "Hosmer-Lemeshow: chi2 = %.2f, df = %d, p = %.3f\n",
    $hl->{statistic}, $hl->{parameter}, $hl->{p_value};

# Predicted survival for a 3rd-class man and a 1st-class woman, by age.
my @new;
for my $age (10, 30, 50) {
    push @new, { age => $age, class => '3rd', gender => 'male' },
               { age => $age, class => '1st', gender => 'female' };
}
my $p = predict($fit, \@new);
for my $i (1 .. @new) {
    my $r = $new[ $i - 1 ];
    printf "age %2d %-3s %-6s  P(survive) = %.2f\n", @$r{qw(age class gender)}, $p->{$i};
}
