# Drools sequencing restoration — working folder

Everything needed to restore and optimise the Drools sequencing engine, one chunk at a
time: the specification, the procedure, the instructions for an AI assistant, and the
scripts that guide each step.

## Start

```
git clone https://github.com/mdproctor/drools-sequencing-handover.git
cd drools-sequencing-handover
./setup.sh <your-fork-url> <your-branch>
```

The setup clones your drools branch into `drools/` and checks the original implementation
out into `drools-original/`. Both are ignored by this repository.

Then read `SEQUENCING-HANDOVER.md`, start your assistant **in this folder**, and run:

```
./chunk
```

It tells you where you are and what to do next, every time.

## What is here

| File | What it is |
|---|---|
| `SEQUENCING-HANDOVER.md` | The procedure for the person running the work. Read this first |
| `chunk` | `./chunk` shows progress and the next step; `./chunk <ID> brief`, `./chunk <ID>`, `./chunk <ID> review` and `./chunk <ID> commit` take you through a chunk |
| `CLAUDE.md`, `AGENTS.md` | What the assistant is told at the start of every session |
| `SEQUENCING-WORK-BREAKDOWN.md` | The 68 chunks: files, steps, gates |
| `SEQUENCING-RESTORATION-PLAN.md` | The specification the chunks refer to |
| `SEQUENCING-INSTRUCTIONS.md` | The principles (P1 to P15) and the gates (G1 to G11) |
| `SEQUENCING-COMPARISON.md` | The original implementation and the PR compared |
| `SEQUENCING-REVIEW-FINDINGS.md` | The record of the review behind the Plan |
| `SEQUENCING-JOURNAL.md` | One entry per chunk, written as the work proceeds |
| `SEQUENCING-LEARNED.md` | What earlier chunks taught; every session starts with it |
| `sequencing-review-bench/` | Benchmark sources that the first chunk copies into `drools/` |
| `setup.sh` | Run once, above |
