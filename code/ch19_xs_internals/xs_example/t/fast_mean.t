# fast_mean.t - Chapter 20: tests for the module of
# Chapter 19. Run it in ch19_xs_internals/xs_example, after
# "perl Makefile.PL" and "make":
#   prove -b t/fast_mean.t
use strict;
use warnings;
use Test::More;
use Stats::LikeR qw(mean rnorm);
use My::FastMean qw(fast_mean);

# 1) Values that we know
is(fast_mean([7]), 7, 'one value');
is(fast_mean([1 .. 100]), 50.5, '1 to 100');
is(fast_mean([1e16, 1, -1e16, 1]), 0.5,
   'nothing falls off');

# 2) The module as a judge, on random lists
srand 20;
my $worst = 0;
for my $n (1 .. 300) {
    my $x   = rnorm($n, mean => 10);
    my $off = abs(fast_mean($x) / mean($x) - 1);
    $worst = $off if $off > $worst;
}
cmp_ok($worst, '<', 1e-14, '300 random lists agree');

# 3) Bad input is refused
for my $bad ([], 'text', { a => 1 }) {
    my $name = ref $bad || 'a text';
    ok(!eval { fast_mean($bad); 1 }, "refused: $name");
}

# 4) What we would like, but do not have yet
TODO: {
    local $TODO = 'gaps are not refused yet';
    no warnings 'uninitialized';
    ok(!eval { fast_mean([1, undef, 3]); 1 },
       'refused: a gap');
}
done_testing();
