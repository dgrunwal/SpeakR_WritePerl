# Makefile.PL - builds the Chapter 19 XS example.
#   cd ch19_xs_internals/xs_example
#   perl Makefile.PL && make && perl -Mblib demo.pl
use ExtUtils::MakeMaker;
use Config;
WriteMakefile(
    NAME         => 'My::FastMean',
    VERSION_FROM => 'lib/My/FastMean.pm',
    # Perl's own compiler flags, plus C99 for // comments, as LikeR.xs needs.
    # Leaving out $Config{ccflags} would replace Perl's flags, and a module
    # must be compiled with the same flags as the Perl that loads it.
    CCFLAGS      => "$Config{ccflags} -std=gnu99",
    # Name the source files explicitly instead of letting MakeMaker scan the
    # folders. On Windows/WSL, files copied from Windows can bring hidden
    # "name:Zone.Identifier" companions; a scanned file name with a colon in
    # it breaks make with "multiple target patterns".
    XS           => { 'FastMean.xs' => 'FastMean.c' },
    C            => [ 'FastMean.c' ],
    PM           => { 'lib/My/FastMean.pm' => '$(INST_LIB)/My/FastMean.pm' },
);
