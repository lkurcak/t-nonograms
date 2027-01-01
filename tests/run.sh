#!/bin/sh
# Checks t-nonograms: it type-checks with no warnings, it's formatted, its
# tests pass, with its transcript: what it prints for tests/input.txt,
# tests/more.txt and on a command line is what main.run says, compiled and
# interpreted; and `keys` plays on a terminal (tests/terminal.py). Run from anywhere; `t` must be on PATH,
# and python3, for the terminal.
# `t test --bless main.t` rewrites main.run with what it prints now.
set -eu
cd "$(dirname "$0")/.."

t check --deny-warnings main.t
t fmt --check ./*.t
t test --deny-warnings main.t

# The transcript again, in the interpreter, which checks as it goes what
# the checker proved: the compiled game must do just what it does.
t test --interp main.t main.run

# Play with the keys on a terminal.
t build -o tests/nonograms main.t
python3 -I tests/terminal.py tests/nonograms
rm tests/nonograms
echo "ok"
