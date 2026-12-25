#!/usr/bin/env bash
# run_tests.sh - Runs the whole test suite in t/ with prove.
#   bash setup/run_tests.sh            all tests, summary only
#   bash setup/run_tests.sh -v         verbose: every check is listed
#   CHAPTER=14 bash setup/run_tests.sh -v t/02_chapters.t   one chapter only
cd "$(dirname "$0")/.."
if [ $# -eq 0 ] || [ "${@: -1}" = "-v" ]; then
  prove -j4 "$@" t/
else
  prove "$@"
fi
