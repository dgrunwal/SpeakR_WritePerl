#!/usr/bin/env perl
# ch07_join_reshape.pl - Chapter 7: Grouping, Joining and Reshaping
# Joins (merge, ljoin, add_data, concat), reshaping (melt, pivot_table)
# and set operations on lists.
use strict;
use warnings;
use Stats::LikeR qw(merge ljoin add_data concat melt pivot_table view
                    get_union intersection Lonly Ronly is_equivalent);

my $emp  = [ { id => 1, name => 'Alice', dept => 10 },
             { id => 2, name => 'Bob',   dept => 20 },
             { id => 3, name => 'Cara',  dept => 30 } ];
my $dept = [ { dept => 10, dname => 'Sales' },
             { dept => 20, dname => 'Engineering' } ];

# merge() is R's merge / pandas.merge: inner, left, right or outer.
view(merge($emp, $dept, how => 'left',  on => 'dept'));
view(merge($emp, $dept, how => 'inner', on => 'dept'));

# concat() stacks frames with the same columns (rbind).
my $more = [ { id => 4, name => 'Dev', dept => 10 } ];
printf "concat: %d rows\n", scalar @{ concat($emp, $more) };

# add_data() merges new data into an existing structure, in place.
my $people = { 'Jack Smith' => { age => 30 } };
add_data($people, { 'Jack Smith' => { dept => 'Eng' }, 'Jane Doe' => { age => 25 } });
print "add_data: Jack is $people->{'Jack Smith'}{age}, in $people->{'Jack Smith'}{dept}\n";

# ljoin() left-joins a Hash of Hashes by row name.
my %left  = (s1 => { score => 90 }, s2 => { score => 75 });
my %right = (s1 => { grade => 'A' });
ljoin(\%left, \%right);
print "ljoin: s1 grade = $left{s1}{grade}\n";

# Reshape wide -> long with melt, and long -> wide with pivot_table.
my $wide = [ { city => 'NY', y2020 => 10, y2021 => 30 },
             { city => 'LA', y2020 => 40, y2021 => 35 } ];
my $long = melt($wide, id_vars => 'city', var_name => 'year', value_name => 'temp');
view($long);
view(pivot_table($long, index => 'city', columns => 'year', values => 'temp'));

# Set operations on gene lists.
my @a = qw(TP53 BRCA1 EGFR);
my @b = qw(EGFR KRAS TP53);
print "union       : ", join(' ', sort(get_union(\@a, \@b))), "\n";
print "intersection: ", join(' ', sort(intersection(\@a, \@b))), "\n";
print "only in a   : ", join(' ', Lonly(\@a, \@b)), "\n";
print "only in b   : ", join(' ', Ronly(\@a, \@b)), "\n";
print "same sets?  : ", is_equivalent(\@a, [qw(EGFR BRCA1 TP53)]), "\n";
