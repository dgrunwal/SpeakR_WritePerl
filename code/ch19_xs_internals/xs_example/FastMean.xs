/* FastMean.xs - Chapter 19: a minimal XS function in the style of LikeR.xs.
   fast_mean(\@numbers) walks a Perl array from C and returns its mean,
   using Neumaier's compensated summation, so the low-order bits that a
   plain running sum throws away are carried along and added back. */
#define PERL_NO_GET_CONTEXT
#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"

MODULE = My::FastMean    PACKAGE = My::FastMean

NV
fast_mean(aref)
    SV *aref
  PREINIT:
    AV *av;
    size_t n, i;          // a count cannot be negative, so size_t
    NV sum = 0, c = 0;    // c carries the rounding error
  CODE:
    if (!SvROK(aref) || SvTYPE(SvRV(aref)) != SVt_PVAV)
        croak("fast_mean: argument must be an array reference");
    av = (AV *)SvRV(aref);
    n = (size_t)(av_len(av) + 1);
    if (n == 0)
        croak("fast_mean: needs at least 1 element");
    for (i = 0; i < n; i++) {
        SV **svp = av_fetch(av, i, 0);
        NV x = svp ? SvNV(*svp) : 0;
        NV t = sum + x;
        // whichever operand is larger keeps its bits; recover the smaller one's
        if (fabs(sum) >= fabs(x)) c += (sum - t) + x;
        else                      c += (x - t) + sum;
        sum = t;
    }
    RETVAL = (sum + c) / (NV)n;
  OUTPUT:
    RETVAL
