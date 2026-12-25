#!/usr/bin/env bash
# install_ubuntu.sh - Basic setup for the hands-on exercises (Ubuntu / WSL).
# Installs Perl, a C compiler and the Perl headers (Stats::LikeR is written
# in C/XS and is compiled on install), then cpanminus and Stats::LikeR.
set -euo pipefail

sudo apt update
sudo apt install -y perl cpanminus build-essential libperl-dev

# Install the module into ~/perl5 so no sudo is needed for CPAN modules.
cpanm --local-lib=~/perl5 local::lib
eval "$(perl -I ~/perl5/lib/perl5 -Mlocal::lib)"
grep -q 'Mlocal::lib' ~/.bashrc || \
  echo 'eval "$(perl -I ~/perl5/lib/perl5 -Mlocal::lib)"' >> ~/.bashrc

cpanm Stats::LikeR

# Confirm it loads and print the version.
perl -MStats::LikeR -e 'print "Stats::LikeR $Stats::LikeR::VERSION is installed\n"'

# Optional: R, for running the matching .R scripts in the GitHub archive.
# sudo apt install -y r-base
