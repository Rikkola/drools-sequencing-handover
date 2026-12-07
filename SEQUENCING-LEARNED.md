# Learned notes

Standing guidance that earlier chunks earned. `CLAUDE.md` imports this file, so every
session starts with it. The journal is the record of what happened in each chunk; this
file is what to do differently because of it.

**It is revised at the end of every chunk** (`CLAUDE.md`, section 5, "After the gates"). The rules:

- A note is a rule or a fact that will change what a later session does. "Chunk 2.3 is
  done" is not a note. "`SequenceMemory` accessors take the gate, not its index, since
  2.3: every sketch in the Plan before 2.3 shows the old form" is.
- Every note ends with the chunk that taught it, in brackets: `[2.3]`. The journal entry
  of that chunk holds the detail.
- Edit, merge and delete. A note that a later chunk made untrue is removed, not
  contradicted by a second note. Keep the file under about 60 notes; when it grows past
  that, merge the ones that say the same thing.
- A note never overrides the Plan, the Instructions, a gate or a chunk's steps. If what
  was learned contradicts a document, the document has a fault: report it and write the
  note as "reported: ..." until the document is corrected.
- A note records what was verified, by a test, a search or a reading of the code, and
  says which. A guess does not go in.
- The person running the work reads the diff of this file with each report and may
  change or remove a note.

## How the code really is

Facts about the code as built that differ from what the Plan's sketches show, or that the
Plan does not mention.

- The implementation branch's three fix commits have different hashes from `analysis/fix/sequencing-review-bugs` (they were cherry-picked); G1 baseline is 299 tests, 1 skipped (`drools-model-compiler` 219; `test-compiler-integration` 80, 1 skipped). Verified by the G1 run. [0.3]

## Traps

Mistakes that were made, or nearly made, and how to avoid each.

(none yet)

## Performance

What was measured: which changes moved a benchmark or the allocation test and by how
much, and patterns that cost more than they looked.

(none yet)

## Working method

What made a chunk go smoothly or badly: commands, build order, what to read first, where
a search was misleading.

- `./sequencing-review-bench/run.sh` only works after `drools-base` is compiled; the G1 suite command compiles it, so run G1 first. Its `target/` is git-ignored. Verified by running it. [0.3]
- Any step that needs a git write in `drools/` (cherry-pick, commit) is the person's: stop and ask rather than run it. [0.3]

## Reported document faults

Faults reported and not yet corrected in the documents. Remove a line when a
`git pull` brings the correction.

- reported: Breakdown 0.3 step 1 tells the assistant to cherry-pick the fix commits, but CLAUDE.md section 7 forbids commits in `drools/`. [0.3]
