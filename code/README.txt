Perl and R: R-Style Statistics and Data Frames in Perl with Stats::LikeR
Hands-on code for every chapter
(c) 2026 David Grunwald. The code is released under the MIT License: see the
LICENSE file at https://github.com/dgrunwal/SpeakR_WritePerl. The license does
not cover the book's text and figures, or the data files in data/.

WHAT IS HERE
  setup/        install_ubuntu.sh  - installs Perl, a C compiler, cpanminus and Stats::LikeR
                check_install.pl   - run first: confirms the module and its C/XS code load
                run_all.sh         - runs every chapter script and reports pass/fail
                run_tests.sh       - runs the full test suite in t/ (recommended)
  t/            the test suite: 01_setup.t, 02_chapters.t, 03_validate_against_r.t,
                04_xs_example.t (115 checks, about 5 seconds)
  data/         the data sets the scripts read (mtcars, Titanic, Hepatitis C,
                sleepstudy, bioChemists, apistrat, CigarettesSW, cbpp, crab
                satellites, lung cancer, retinopathy and heart transplants from
                R's survival package, the project's benchmark timings, and a
                synthetic patients.csv made for this book)
  chNN_.../     one folder per chapter, scripts named chNN_topic.pl

BASIC SETUP (Ubuntu or Windows WSL)
  1. bash setup/install_ubuntu.sh       (or: sudo apt install perl cpanminus
                                          build-essential libperl-dev; cpanm Stats::LikeR)
  2. perl setup/check_install.pl
  3. perl ch02_getting_started/ch02_stats.pl
  4. bash setup/run_tests.sh            (should end with "All tests successful")

TESTING
  On Windows/WSL, if you copied the folder from Windows, first remove the
  hidden Zone.Identifier files Windows adds:
      find . -name '*:Zone.Identifier' -delete
  bash setup/run_tests.sh               whole suite, summary only
  bash setup/run_tests.sh -v            every check listed
  CHAPTER=14 prove -v t/02_chapters.t   one chapter only
  The suite checks the environment and data files, runs every chapter script
  and compares its key printed results with the values the book quotes,
  re-checks 15 results against R, and builds the Chapter 19 C example.

  Run each script from anywhere: it finds data/ relative to its own folder.

VERSIONS
  Every script was run against Stats::LikeR 0.3507 on Perl 5.38. The book's
  author has also run the setup and Chapter 2 and 14 scripts on Perl 5.42.
  The Chapter 19 XS example builds with:
      cd ch19_xs_internals/xs_example && perl Makefile.PL && make && perl -Mblib demo.pl
  ch19_fast_mean.R also needs a C compiler and make.
  ch20_validate_against_r.t is a test file: prove -v ch20_testing_community/
  ch20_r_side_by_side.R needs R (sudo apt install r-base-core). Start it from
  its own folder. It was run with R 4.3.3.
  ch19_xs_internals/xs_example/t/fast_mean.t tests the Chapter 19 module. After
  building the module, run it in xs_example with:  prove -b t/fast_mean.t

SOURCES
  Most examples are adapted from the Stats::LikeR GitHub repository
  (https://github.com/hhg7/stats) and its README; each script's header names
  the repository example it is based on. Data sets in data/ come from the
  repository's t/ folder and are the standard R data sets of the same names.
