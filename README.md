# Drools Sequencing Restoration

This repository is a working folder for restoring and optimising the sequencing engine
in Apache Drools. It holds the specification, the step-by-step procedure, the
instructions for an AI assistant, and the scripts that guide each step.

The work is done in 68 chunks, each independently verifiable and independently
committable. An AI assistant implements each chunk from a written specification; you
review every change and make every commit. Nothing lands without your eyes on the diff.

## Context

**The PR:** [apache/incubator-kie#7346](https://github.com/apache/incubator-kie/pull/7346)
— the sequencing engine on your branch
(`feature/sequence-within-completewithin-timeouts`).

**What happened:** a detailed review compared the PR's implementation against the
original (`sequentiallogic` branch, commit `5fd8820e67c`). The review found two
correctness bugs (fixed on the PR in three commits), several performance regressions,
and 12 capabilities from the original that the PR removed. It also found 12 PR designs
that are better than the original.

**The plan:** merge the best of both — restore every removed capability, fix every
performance regression, keep every PR improvement — in a structured, verifiable sequence.
The plan is a written specification: every signature, every field, every invariant is
decided before implementation starts. The 68 chunks apply it one piece at a time.

**Why this layout:** the assistant implements from a specification, not from memory. This
repository is what it reads at the start of every session. Fresh conversation, fresh
read of the rules, fresh read of what earlier sessions learned. The specification, the
procedure, the journal and the learned notes all live here, versioned and shared.

## Prerequisites

- **JDK 17 or later** (the drools build requirement)
- **Maven** (`mvn`) on the PATH
- **Git** 2.26 or later (for sparse checkout in `setup.sh`)
- **jbang** on the PATH if you want to use `make dev`; optional — the Maven commands in
  the Work Breakdown work without it
- **Write access** to this repository (accept the invitation) — the journal and the
  learned notes are pushed here after each chunk

## Quick start

```bash
git clone https://github.com/mdproctor/drools-sequencing-handover.git
cd drools-sequencing-handover
./setup.sh https://github.com/Rikkola/drools.git feature/sequence-within-completewithin-timeouts
```

To skip re-downloading drools if you already have a clone:

```bash
REFERENCE=/path/to/your/existing/drools ./setup.sh <your-fork-url> <your-branch>
```

This creates two folders (both gitignored):

| Folder | What it is |
|---|---|
| `drools/` | Your fork on your branch — the code you change |
| `drools-original/` | The original implementation at `5fd8820e67c` — read-only reference |

Then:

1. Read `SEQUENCING-HANDOVER.md` — it is the full procedure and takes about 15 minutes
2. Open two terminals side by side, both in this folder: one for `./chunk` and git
   commands, one for your assistant
3. Run `./chunk` — it tells you where you are and what to do next

## How the work flows

Each chunk follows the same cycle:

```
./chunk              where you are, what is next
./chunk 2.3 brief    what the chunk is for and what your part is (~10 min read)
./chunk 2.3          the prompt — paste it into the assistant
                     ↓ assistant works ↓
./chunk 2.3 review   the checklist — read the report against it
./chunk 2.3 commit   the commit commands
./chunk              what is next
```

**Your part per chunk (~30 minutes):**

| When | What |
|---|---|
| Before | Read the brief and the chunk's Plan sections — what must be true when it is done |
| Start | Paste the prompt into a fresh conversation |
| During | If the assistant stops with pushback, read the evidence and decide |
| After | Read the report against the review checklist; open the diff yourself at the places it names |
| Commit | Run the commit commands the script prints |

**The assistant's part:** read the specification, review the code against it, implement
the chunk's steps, run every gate, review its own diff twice (against the Plan and for
performance cost), write a journal entry, and report. It does not commit, push, or make
design decisions.

## What is here

### You read these

| File | What it is | When |
|---|---|---|
| `SEQUENCING-HANDOVER.md` | The procedure: setup, the chunk cycle, the journal, the commit strategy | Once in full, then as reference |
| `SEQUENCING-INSTRUCTIONS.md` | The 15 principles (P1–P15) and 11 gates (G1–G11) | Once in full before chunk 0.3; then to check reports |

### The assistant reads these

| File | What it is |
|---|---|
| `CLAUDE.md` | The assistant's orientation: performance first, verify don't guess, the cycle of a chunk |
| `AGENTS.md` | Points tools that read this name to `CLAUDE.md` |
| `SEQUENCING-WORK-BREAKDOWN.md` | The 68 chunks: files, steps, gates, dependencies |
| `SEQUENCING-RESTORATION-PLAN.md` | The specification: signatures, invariants, the reason for each |
| `SEQUENCING-COMPARISON.md` | The original and the PR compared; the Hard Rules |
| `SEQUENCING-REVIEW-FINDINGS.md` | The record of the review — evidence, not instruction |

### You both use these

| File | What it is |
|---|---|
| `SEQUENCING-JOURNAL.md` | One entry per chunk. The assistant reads and appends; you review and correct |
| `SEQUENCING-LEARNED.md` | What earlier chunks taught. The assistant revises; you steer |
| `chunk` | The script that guides each step — status, brief, prompt, review checklist, commit commands |
| `chunk-purposes.txt` | One-line summary of each chunk, shown in the status output |

### Infrastructure

| File | What it is |
|---|---|
| `setup.sh` | Run once — clones your fork, adds the analysis remote, checks out the original |
| `sequencing-review-bench/` | Benchmark sources; chunk 0.3 copies them into `drools/` |

## Two workspaces, two gits

This repository and `drools/` are separate git repositories with separate histories.

| | This repository | `drools/` |
|---|---|---|
| **Tracks** | Documents, journal, learned notes | Engine source code |
| **Commits** | After each chunk: journal + learned notes | After each chunk: the code change |
| **Pushed to** | `mdproctor/drools-sequencing-handover` | Your fork |
| **Commit subject** | `sequencing chunk <ID>: journal and learned notes` | `[incubator-kie#7345] sequencing chunk <ID>: <heading>` |

The `./chunk <ID> commit` command prints both sets of commit commands.

## The journal and the learned notes

The journal (`SEQUENCING-JOURNAL.md`) is the running record of what was actually built.
Each entry opens with a **Carried forward** section — a cumulative summary of what later
chunks need to know, kept under 300 words. A new session reads the latest Carried forward
and the entries for chunks the current one depends on; it does not need to read every
entry. This keeps context cost roughly constant as the work progresses.

The learned notes (`SEQUENCING-LEARNED.md`) are the distilled lessons: facts about the
code as built that the Plan's sketches don't show, mistakes made once and how to avoid
them, what moved a benchmark. The assistant revises them at the end of every chunk; you
review the diff and can add, sharpen, or remove notes. Every session starts with them.

Both are committed in this repository, not in `drools/`, and pushed after each chunk so
the work's findings are visible early and document corrections can be pulled in.

## Key principles

1. **Performance is not negotiable.** The sequencing engine sits on the event path of a
   rule engine. Zero allocation on the hot path. As few virtual calls as possible. State
   in bitmasks and primitive arrays. Hot methods at most 325 bytecodes. These are
   measured by gates, not argued about.

2. **The assistant makes no design decisions.** Every signature, structure and order of
   operations is specified in the Plan. If a step seems to need a choice, the assistant
   stops and reports. You decide, or escalate.

3. **Every chunk has two reviews.** Before the change: the code is read against the Plan,
   step by step, and the hot-path cost is assessed. After the change: every gate is run
   with output, the diff is read against the Plan and again for cost, and the case most
   likely to be wrong is checked. Both are in the report.

4. **A fault in a document is never worked around.** It is reported, corrected at its
   source, and the chunk is restarted from a clean state.

## Where to start

1. Read `SEQUENCING-HANDOVER.md` — the full procedure
2. Read `SEQUENCING-INSTRUCTIONS.md` — the principles and the gates
3. Skim `CLAUDE.md` — what the assistant is told (it is short)
4. Run `./chunk` — it shows you chunk 0.3 and what to do
