# Speak R. Write Perl.

**R-Style Statistics and Data Frames in Perl with Stats::LikeR**

This is the companion code for the book by David Grunwald. The book shows how to do in Perl the work that usually sends people to R: reading and reshaping data frames, running statistical tests, and fitting models. It uses [Stats::LikeR](https://metacpan.org/dist/Stats-LikeR), a Perl module by David E. Condon whose functions are modeled on R's and implemented in C and Perl XS.

The repository holds every chapter script in Perl, R versions to compare them with, the data files, and a test suite that checks the results against the numbers in the book.

A first taste, to run from the `code` folder:

```perl
use strict;
use warnings;
use Stats::LikeR qw(read_table lm);

my $cars = read_table('data/mtcars.tsv',
                      auto_row_names => 'model');
my $fit  = lm(formula => 'mpg ~ wt + hp', data => $cars);
printf "R-squared = %.4f\n", $fit->{r_squared};
```

```
R-squared = 0.8268
```

## Quick start

These steps are for Ubuntu, and for Windows with WSL.

**1. Get the code.** Use git as shown, or choose **Code** and then **Download ZIP** on this page.

```bash
git clone https://github.com/dgrunwal/SpeakR_WritePerl.git
cd SpeakR_WritePerl/code
```

**2. Install Perl's build tools and Stats::LikeR.** The script uses `sudo` to install system packages, puts the Perl modules in `~/perl5`, and adds one line to your `~/.bashrc`.

```bash
bash setup/install_ubuntu.sh
```

Open a new terminal afterwards, and return to the `code` folder.

**3. Check the installation, then run your first script.**

```bash
perl setup/check_install.pl
perl ch02_getting_started/ch02_stats.pl
```

Run every command in this README from inside `code`, unless it says otherwise.

### Other systems

- **You already have Perl, a C compiler and `cpanm`:** run `cpanm Stats::LikeR`. The module needs Perl 5.10.1 or later.
- **Windows without WSL:** install [Strawberry Perl](https://strawberryperl.com), which includes a C compiler and `cpanm`. Open a new Command Prompt and run `cpanm Stats::LikeR`. The install check and one Chapter 9 script were tested this way. The `.sh` scripts need WSL or another Unix-style shell.

Chapter 2 covers installation in detail, including perlbrew.

## Repository layout

```
code/
  setup/          install script, install check, and scripts that run everything
  t/              the test suite
  data/           the 20 data files
  ch01_.../       Perl scripts, one folder per chapter
  ...
  ch20_.../
  ch01_synopsis.R, ch02_stats.R, ...    the R versions
```

A Perl script and its R version share a name: `ch07_group_join_reshape/ch07_group_agg.pl` goes with `ch07_group_agg.R`.

## What each chapter's code covers

| Chapter | Folder | Topics |
|:--|:--|:--|
| **Part I. Foundations** | | |
| 1. Why Perl Needs R | [`ch01_why_perl_needs_r`](code/ch01_why_perl_needs_r) | A complete clinical analysis in a dozen lines |
| 2. Getting Started | [`ch02_getting_started`](code/ch02_getting_started) | First script, importing functions, built-in help |
| 3. Thinking in R Semantics | [`ch03_r_semantics`](code/ch03_r_semantics) | Empty input, NaN and undef, model formulas |
| **Part II. Data Frames in Perl** | | |
| 4. The Four Data Frame Shapes | [`ch04_data_frame_shapes`](code/ch04_data_frame_shapes) | AoA, AoH, HoA and HoH, and converting between them |
| 5. Reading and Viewing Data | [`ch05_reading_viewing`](code/ch05_reading_viewing) | CSV and TSV files, filtering while reading, summaries |
| 6. Selecting, Filtering and Transforming | [`ch06_select_filter_transform`](code/ch06_select_filter_transform) | Cleaning the Titanic data, duplicates, bins |
| 7. Grouping, Joining and Reshaping | [`ch07_group_join_reshape`](code/ch07_group_join_reshape) | Aggregation, joins, melt and pivot, set operations |
| 8. Missing Data and Writing Results | [`ch08_missing_data_writing`](code/ch08_missing_data_writing) | Dropping, filling and interpolating; CSV, TSV and Excel output |
| **Part III. Describing Data and Probability** | | |
| 9. Descriptive Statistics | [`ch09_descriptive`](code/ch09_descriptive) | Center, spread and shape, correlation, a clinical Table 1 |
| 10. Probability Distributions and Simulation | [`ch10_distributions`](code/ch10_distributions) | Distribution functions, random numbers, the bootstrap |
| **Part IV. Statistical Inference** | | |
| 11. Comparing Means and Distributions | [`ch11_comparing_groups`](code/ch11_comparing_groups) | t-tests, rank tests, ANOVA, sample size |
| 12. Categorical Data and Proportions | [`ch12_categorical`](code/ch12_categorical) | Chi-square, Fisher, McNemar and CMH tests, odds ratios |
| 13. Correlation, Effect Sizes and Multiple Testing | [`ch13_correlation_effects`](code/ch13_correlation_effects) | Correlation tests, Cohen's d, p-value adjustment |
| **Part V. Modeling and Machine Learning** | | |
| 14. Linear Regression and Prediction | [`ch14_linear_regression`](code/ch14_linear_regression) | Fitting, predicting, comparing models |
| 15. Generalized Linear Models | [`ch15_glm`](code/ch15_glm) | Logistic, count, survey-weighted and instrumental-variables models |
| 16. Mixed Models, Survival and Dimension Reduction | [`ch16_mixed_survival_pca`](code/ch16_mixed_survival_pca) | Mixed models, Kaplan-Meier and Cox, principal components |
| 17. Evaluating Classifiers | [`ch17_classifiers`](code/ch17_classifiers) | ROC curves, AUC, thresholds, BEDROC |
| **Part VI. Performance, Internals and the Project** | | |
| 18. Speed: Benchmarks Against R and Python | [`ch18_benchmarks`](code/ch18_benchmarks) | Timings in Perl, R and Python |
| 19. Inside the XS: C, Perl and Numerical Accuracy | [`ch19_xs_internals`](code/ch19_xs_internals) | Numerical accuracy, and a small C/XS module to build |
| 20. Testing, Validation and Community | [`ch20_testing_community`](code/ch20_testing_community) | Checking results against R, a reproducible Excel report |

Appendix D of the book describes every file, and Appendix B helps you find a program by task.

## Running the R versions

R is optional. You need it only to compare the results yourself.

```bash
sudo apt install -y r-base-core
Rscript ch01_synopsis.R
```

Run the R scripts from inside `code`, because they look for `data/` in the current folder. `ch20_r_side_by_side.R` is the exception: it is in `ch20_testing_community`, and you run it from there. `ch16_prcomp.R` and `ch20_reproducible_report.R` write their output files to the current folder.

Some scripts in three chapters use extra R packages:

| Chapter | Packages |
|:--|:--|
| 15 | `pscl`, `survey`, `AER` |
| 16 | `lme4`, `lmerTest` |
| 17 | `pROC` |

To install them on Ubuntu or WSL:

```bash
sudo apt install --no-install-recommends \
  r-cran-pscl r-cran-survey r-cran-aer \
  r-cran-lme4 r-cran-lmertest r-cran-proc
```

On any system, from within R:

```r
install.packages(c("pscl", "survey", "AER",
                   "lme4", "lmerTest", "pROC"))
```

## Testing

```bash
bash setup/run_tests.sh
```

The suite runs every Perl chapter script and compares key results with the values in the book. It also checks 15 results against R's answers (R itself is not needed) and builds the Chapter 19 C example. It takes a few seconds and should end like this:

```
All tests successful.
Files=4, Tests=115, ...
Result: PASS
```

| To do this | Run |
|:--|:--|
| List every check | `bash setup/run_tests.sh -v` |
| Test one chapter, such as 14 | `CHAPTER=14 prove -v t/02_chapters.t` |
| Run every Perl script, pass or fail only | `bash setup/run_all.sh` |

To build and test the Chapter 19 C/XS module yourself:

```bash
cd ch19_xs_internals/xs_example
perl Makefile.PL && make
perl -Mblib demo.pl
prove -b t/fast_mean.t
```

## Versions

The book uses Stats::LikeR 0.3507. The test suite passes with 0.3507 and 0.3508, on Perl 5.38 and Ubuntu 24.04. The R scripts were run with R 4.3.3. To install the version the book uses:

```bash
cpanm Stats::LikeR@0.3507
```

## Troubleshooting

| What you see | What to do |
|:--|:--|
| `Can't locate Stats/LikeR.pm in @INC` | Open a new terminal. If that does not help, the module was installed for a different Perl: run `which perl`, then install it again for that one. |
| `EXTERN.h` or `perl.h: No such file` | `sudo apt install libperl-dev` |
| `make: not found` or `cc: not found` | `sudo apt install build-essential` |
| `cannot open file 'data/...'` from R | Run the script from inside `code`. |
| `there is no package called '...'` from R | Install the extra R packages listed above. |
| `multiple target patterns` from `make`, on WSL | Windows added hidden files when you copied the folder. Remove them with `find . -name '*:Zone.Identifier' -delete`. |

## Data

`patients.csv` is synthetic: its 120 patients were invented for the book. `rerun_benchmarks.tsv` was also made for the book. The other files come from R and its packages, or from the [Stats::LikeR repository](https://github.com/hhg7/stats). Appendix D describes each one.

## Questions and corrections

If a script fails or a result differs from the book, please [open an issue](https://github.com/dgrunwal/SpeakR_WritePerl/issues). Include the script's name, the output of `perl setup/check_install.pl`, and the full error message. Report problems with the module itself in the [Stats::LikeR repository](https://github.com/hhg7/stats/issues).

## Credits

Stats::LikeR is written by David E. Condon. Many of the scripts are adapted from examples in its repository, and those say so in their opening comments.

## License

The code in this repository is © 2026 David Grunwald and released under the [MIT License](LICENSE). You may use, change and share it, including in commercial work, as long as you keep the copyright and license notice.

The license does not cover:

- **The book.** The text and figures of *Speak R. Write Perl.* are © 2026 David Grunwald. All rights reserved.
- **The data files** in `code/data`, most of which come from other sources (see [Data](#data)).
- **Stats::LikeR**, which is a separate project, licensed by its author under the same terms as Perl itself.
