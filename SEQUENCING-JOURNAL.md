# Sequencing Implementation Journal

Each chunk's assistant appends an entry here before ending. At the start of each
chunk, read the latest entry's **Carried forward** section and the entries for
any chunk the current one depends on. The rest is there for reference when you
need to trace a specific decision, but you do not need to read it all.

This is not a status log. It is a knowledge transfer document. Write it for the
next session that will read it cold: what does it need to know that it cannot get
from the Plan or the code alone? Nuances, surprises, non-obvious invariants,
things that only make sense if you were there when the code was written.

Do not edit earlier entries. If a later chunk invalidates something, note it in
the new entry and update the Carried forward section to reflect the correction.

The journal is a file of the working folder, outside `drools/`. Each entry is committed
there after its chunk is committed, so an entry that is in `git log` belongs to a chunk
whose gates passed.

The journal is the record. What a later session should do differently because of an
entry goes, in one or two lines, into `SEQUENCING-LEARNED.md`, which every session is
given as standing instructions.

## Entry format

```
### <chunk ID> — <heading>
**Carried forward:** <cumulative summary of what later chunks need to know from all earlier entries: key signatures as built, departures from the Plan, open items, and patterns that worked or failed. Start from the previous entry's Carried forward and add what this chunk contributes; remove anything this chunk made obsolete. If this is the first entry, write the initial summary. Keep it under 300 words>
**What changed:** <files modified, key implementation choices — be specific about signatures and patterns chosen>
**Differed from Plan:** <anything implemented differently from the Plan sketch, with the reason — or "nothing". Include the Plan section and what was changed. This is what stops the next session from expecting the Plan's version of the code>
**Nuances:** <non-obvious behavior, subtle invariants, hidden constraints, things that only work because of some other thing. Name the file and method where each lives: `LogicGate.onMatched` — the re-read of the mask after propagation is load-bearing because... These are what become code comments and commit message context. If there are none, say "nothing non-obvious">
**Unexpected:** <things the Plan didn't predict, things that surprised, edge cases found during implementation, existing code that behaved differently from what the Plan assumed>
**Pivots:** <where the approach changed significantly from the Plan during implementation, and why — or "none". Distinct from "Differed": a pivot is a deliberate change in direction, not a minor signature adjustment>
**Open:** <anything unresolved, any concern for later chunks — or "nothing">
**Squash group:** <which earlier or later chunks this naturally belongs with for a semantic commit — name the group by what it does, e.g. "filter-dispatch: 1.6 + 6.13-tier1" or "signal-processing-perf: 1.1 + 1.3 + 6.20". The implementer decides the final grouping; this is your suggestion>
```

---

### 0.3 — Defect fixes and benchmarks on the implementation branch
**Carried forward:** Branch `feature/sequence-within-completewithin-timeouts` in `drools/` now holds the three fix commits (`1b91046cfa0`, `f3506a93082`, `ffd5935fc1a`, in that order, hashes differ from `analysis/fix/sequencing-review-bugs` because they were cherry-picked) on top of `6c60f3cca75`. G1 baseline: 299 tests run, 1 skipped (`bug7_selfTriggeringStepIsRejectedBeforeItStarts`, enabled by 7.10): `drools-model-compiler` 219, `test-compiler-integration` 80 with 1 skipped. `SequencingReviewReproducerTest` runs 31 (30 pass, 1 skipped), `SequencingReviewSessionResetTest` 2, `SequencingReviewPathFlushTest` 4. `sequencing-review-bench/` is copied into `drools/` (four files, uncommitted until the person commits); `target/` is git-ignored. `run.sh` needs `drools-base` etc. compiled first; the G1 suite command does that. JDK 21.0.12 on this machine (the review used Corretto 22.0.2): chunk 0.1 re-records the baseline. Benchmarks print a Compiler Blackholes notice; that is expected.
**What changed:** No engine source. New files: `sequencing-review-bench/{.gitignore,run.sh,src/seqbench/ReviewBenchmarks.java,src/seqbench/Support.java}`. The three fix commits were cherry-picked by the person (the assistant may not commit in `drools/`).
**Differed from Plan:** nothing in the code. Procedure: step 1 says to cherry-pick, CLAUDE.md section 7 forbids committing in `drools/`; the session stopped, the person ran the cherry-picks, then the chunk continued from step 2.
**Nuances:** nothing non-obvious in code. `run.sh` reads jars from `~/.m2` at fixed versions (JMH 1.37, jopt-simple 5.0.4, commons-math3 3.6.1, slf4j-api 2.0.17); all present.
**Unexpected:** the three fix commits were missing from the branch at the start, so step 1 was not a mere confirmation. The benchmark sources compiled against them without change.
**Pivots:** none
**Open:** the Breakdown/CLAUDE.md conflict about cherry-picking is a document fault to report to the maintainer (suggest: make the cherry-pick a step of the person in the `chunk` script).
**Squash group:** benchmark-baseline: 0.3 + 0.1 + 0.2
