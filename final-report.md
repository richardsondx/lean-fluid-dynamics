# Final report, Physics in Lean 5, lean-fluid-dynamics

- Version: final-report-v02
- Date: 2026-11-29
- Run: handover-physics-in-lean-05-fluids-2026-11-28
- Predicate: pred-fluids-v01

## Result

- The pilot compiles with exit 0.
- It prints axiom lists for 49 theorems.
- No theorem uses sorry or admit.
- Every axiom list stays inside the allowed set.
- Only propext and Quot.sound appear.
- Classical.choice does not appear.
- The pilot proves continuity, Euler, and Navier-Stokes forms in an abstract model.
- It proves kinetic energy is nonnegative.
- It proves enstrophy and dissipation are nonnegative.
- It proves Navier-Stokes equals Euler when viscosity vanishes.
- It proves velocity is divergence-free under stated conditions.
- It proves the Bernoulli split in the abstract model.
- The new theorem continuityEq_expanded uses continuityEq directly.
- The audit covers Mathlib and Physlib by name.
- Clay still lists Navier-Stokes as active.

## Evidence

- Lean file: lean/FluidDynamics.lean.
- Line count: 1109 lines.
- SHA256: 7cb3cdc2224b9eafec5f8c86f8d459584a61f59c5271ee426a8592ff7d74c9bd.
- Old file: lean/FluidDynamics-v01.lean.
- Old SHA256: c4587187380d50dda0ace509558fbb7da950faae9df6295efc39aeb43b6194cc.
- Lean version: 4.23.0.
- Direct Lean run after fix cycle 2: exit 0 in 80.4 seconds.
- Fix cycle 2 added one theorem and one axiom print line.
- New theorem: continuityEq_expanded depends on propext only.
- Audit file: audit-v01.md.
- Physlib files checked: 18 files, 1414 lines in total.
- All 18 line counts match the coordinator counts.
- Mathlib blobs checked: 9534 blobs, with no fluid path.
- Candidate Mathlib paths checked: 3 paths, all return 404.
- OpenAI forced claim: checked at its own page.
- October 6 paper: checked at arXiv 2610.08144.
- Unforced claim: checked at the public repo.
- Clay status: checked at the Clay page.

## Units

- U1 ladder and approval: done.
- U2 Lean pilot: done, with fix cycle 2 applied.
- U3 verification: done, with verdict FAIL on checks 12 and 14.
- U4 judge: not started.
- U5 gap file and final report: gap file GAP-v01.md is updated, and this report is v02.

## Kit

- Kit name: Physics in Lean fluid dynamics formalization kit.
- Kit file: kit/check.sh.
- Commands: launch, doctor, drive, evidence, cleanup.
- Doctor: exit 0, lean found, file present.
- Launch: exit 0, with 49 axiom lines.
- Drive: exit 0, no sorry, no admit.
- Evidence: exit 0, SHA256 and listing printed.
- Cleanup: exit 0, drive log removed only.

## Gaps

- Navier-Stokes forced case: queued, not settled.
- Navier-Stokes unforced case: queued, certificate missing.
- Clay status: queued, problem stays active.
- PDE existence: queued.
- PDE regularity: queued.
- Blow-up: queued.
- Turbulence: queued.
- Boundary layers: queued.
- Mathlib integration: queued.
- Mathlib version lock: queued.
- Abstract derivatives: queued, as Q13.
- Reused scalar and vector patterns: queued, as Q14.
- Gap file: GAP-v01.md lists 4 fixed items, 14 queued items, and 0 accepted items.

## Cost and envelope

- Cost spent: $0.00.
- Cost cap: $2.00 hard.
- Model: Muse Spark only.
- Fix cycles used: 2 of 5.
- Subagents spawned: 3 of 4.
- No push happened.
- No deploy happened.
- No send happened.
- No publish happened.

## Next step

- The re-verifier runs next.
- The re-verifier re-runs Lean itself.
- The re-verifier re-checks checks 12 and 14.
- The re-verifier re-fetches the raw audit files itself.
- The judge rules after the re-verifier passes.
