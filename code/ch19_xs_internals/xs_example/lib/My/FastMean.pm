package My::FastMean;
# The Perl half of the XS example: load the compiled C and export fast_mean.
use strict;
use warnings;
use Exporter 'import';
our @EXPORT_OK = ('fast_mean');
our $VERSION = '0.01';
require XSLoader;
XSLoader::load('My::FastMean', $VERSION);
1;
