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
