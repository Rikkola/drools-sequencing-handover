#!/bin/bash
# Completes the working folder for the sequencing restoration. Run it once, in the clone
# of this repository:
#
#   ./setup.sh <your-fork-url> <your-branch>
#
#       <your-fork-url>   the drools repository you push to
#       <your-branch>     your PR branch
#
# It adds two folders, both ignored by this repository's git:
#   drools/            your clone, on <your-branch>: the code you change
#   drools-original/   the original implementation, to read and port tests from; never edited
#
# To save a download, set REFERENCE=/path/to/an/existing/drools/clone in front of the command.

set -euo pipefail

ANALYSIS_URL="${ANALYSIS_URL:-https://github.com/mdproctor/drools.git}"
ORIG_COMMIT="5fd8820e67c781df738d96a844807375ed934dec"
ORIG_PATHS="drools-base drools-core drools-test-coverage/test-compiler-integration"

say()  { printf '%s\n' "$*"; }
fail() { printf 'setup: %s\n' "$*" >&2; exit 1; }

[ $# -eq 2 ] || { sed -n '2,14p' "$0" | sed 's/^# \{0,1\}//'; exit 1; }
FORK="$1"
BRANCH="$2"
ROOT="$(cd "$(dirname "$0")" && pwd)"

command -v git >/dev/null || fail "git is not on the PATH"
[ -f "$ROOT/SEQUENCING-WORK-BREAKDOWN.md" ] || fail "run this in the clone of the handover repository"
[ ! -e "$ROOT/drools" ] || fail "drools/ already exists; the setup has been run. Run ./chunk to see where you are."
[ ! -e "$ROOT/drools-original" ] || fail "drools-original/ already exists; remove it and run the setup again"

say "1/3  Cloning $FORK ($BRANCH) into drools/"
if [ -n "${REFERENCE:-}" ]; then
  git clone --reference-if-able "$REFERENCE" --dissociate --branch "$BRANCH" "$FORK" "$ROOT/drools"
else
  git clone --branch "$BRANCH" "$FORK" "$ROOT/drools"
fi

say "2/3  Fetching the original implementation and the fix commits"
git -C "$ROOT/drools" remote add analysis "$ANALYSIS_URL"
git -C "$ROOT/drools" fetch --no-tags analysis sequentiallogic fix/sequencing-review-bugs

say "3/3  Checking out the original implementation into drools-original/"
git -C "$ROOT/drools" worktree add --detach --no-checkout "$ROOT/drools-original" "$ORIG_COMMIT"
# Only the modules that hold the original's sequencing code and tests; fall back to everything.
# shellcheck disable=SC2086
if ! git -C "$ROOT/drools-original" sparse-checkout set --cone $ORIG_PATHS 2>/dev/null; then
  git -C "$ROOT/drools-original" sparse-checkout disable 2>/dev/null || true
fi
git -C "$ROOT/drools-original" checkout --quiet --detach "$ORIG_COMMIT"

say ""
say "The three fix commits on your branch:"
MISSING=0
for SUBJECT in 'lost events, stale timer actions' 'one event advances a tuple by at most one step' 'deliveries that begin inside a delivery'; do
  if [ -n "$(git -C "$ROOT/drools" log --oneline --grep="$SUBJECT" -1)" ]; then
    say "  present   $SUBJECT"
  else
    say "  MISSING   $SUBJECT"
    MISSING=1
  fi
done
[ "$MISSING" = 0 ] || say "  Chunk 0.3 cherry-picks the missing commits from analysis/fix/sequencing-review-bugs, in the order above."

say ""
command -v mvn   >/dev/null || say "Note: mvn is not on the PATH; the test suite needs it."
command -v jbang >/dev/null || say "Note: jbang is not on the PATH; 'make dev' needs it. The Maven commands in the Work Breakdown work without it."

say "Done. Next:"
say "  1. Read SEQUENCING-HANDOVER.md. It is short, and it is the procedure for every chunk."
say "  2. Start your assistant in this folder ($ROOT), not in drools/. It reads CLAUDE.md from here."
say "  3. ./chunk           shows where you are and what to do next"
say "     ./chunk 0.3 brief what the first chunk is for and what your part is"
say "     ./chunk 0.3       the prompt for it; paste it to the assistant"
