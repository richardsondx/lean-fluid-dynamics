# Judge verdict, Physics in Lean 5, lean-fluid-dynamics

- Date: 2026-11-29 (judge run, after 04:57 UTC)
- Run: handover-physics-in-lean-05-fluids-2026-11-28
- Predicate: pred-fluids-v01
- Judge: independent, fresh context. Ruled from the spec, the artifact, the evidence, and the verifier reports only. No generator reasoning used. No file edited except this verdict. No push, deploy, send, or publish.

VERDICT: DONE

## U1, ladder and approval: PASS

- The ladder in first-principles-ladder.md, Step 2, lists exactly 8 claims (Claim 1 through Claim 8), at most 8. Step 6 record is present.
- The ladder was filed before any claim was reported: its mtime is 2026-11-29 04:39:49 UTC, before stage1-package-v01.md and stage2-manifest-v01.md (04:40:52 UTC) and before the audit, Lean pilot, gap file, and final report. Decision-trail.log records it as the first entry, "ladder filed before any claim".
- Stage 1 (stage1-package-v01.md, section 4) names the bottleneck in one sentence: "Physlib defines the Navier-Stokes and Euler equations as structures but proves no PDE existence, regularity, blow-up, or turbulence result, and Mathlib has no fluid dynamics library at all."
- One downstream failing example: a researcher wants `#check @NavierStokes` in Mathlib, and Lean has no such identifier in Mathlib today.
- Novelty tier with justification: Tier 1, because it proves real theorems in an abstract model and does not touch the PDE bottleneck.
- Baseline reason: Lean 4.23.0 stays, the version runs 1 to 4 used, because the file is standalone Lean core.
- What the step unblocks: the map for runs 6 to 8, and the fluid statements that cosmology and condensed matter need.
- Approval: Stage 1 and Stage 2 record user approval in advance for all 8 runs, inside the envelope only.
- Claim 5 is marked assumed under the explicit-assumption exception, with the pilot named as the test. Claim 8 is cited from web search, with the generator audit named as the check. Both are handled as the ladder states, not smuggled in as verified.

## U2, Lean pilot: PASS

- I re-checked the artifact directly: `sha256sum lean/FluidDynamics.lean` returns 7cb3cdc2224b9eafec5f8c86f8d459584a61f59c5271ee426a8592ff7d74c9bd and `wc -l` returns 1109, exactly the claimed SHA256 and line count.
- `grep -n "sorry\|admit\|sorryAx"` over the file returns no match (exit 1). No `axiom` declaration exists.
- I re-ran Lean myself: `export PATH="$HOME/.elan/bin:$PATH"; lean lean/FluidDynamics.lean`, Lean 4.23.0 (commit 50aaf682e9b74ab92880292a25c68baa1cc81c87, Release). Exit code 0. Wall 6.5 seconds, user 3.8 seconds. No errors, no warnings.
- My run printed 49 `#print axioms` lines. A sorted diff between my output and the check-log.md axiom list is empty: every line matches exactly.
- Only propext and Quot.sound appear. Classical.choice appears 0 times. sorryAx appears 0 times. 15 theorems depend on no axioms at all. All 49 printed theorems stay inside the allowed set (propext, Classical.choice, Quot.sound).
- The file imports `Init` only. No Mathlib import appears anywhere.
- The Lean file header states Tier 1 honestly: "This file is Tier 1. It proves real theorems in an abstract fluid model. It does not touch the bottleneck. The bottleneck is PDE existence, regularity, blow-up, and turbulence for the Navier-Stokes equations, all of which stay open." It also states "This file does not prove Kerr stability. It does not prove the Yang-Mills mass gap. It does not prove Navier-Stokes."
- The new theorem `continuityEq_expanded` exists at line 866, takes `(hc : continuityEq sys d)` as its hypothesis at line 869, and its axiom line reads `'LeanFluids.continuityEq_expanded' depends on axioms: [propext]`. `continuityEq` appears on 5 lines (definition 765, comment 864, theorem name 866, hypothesis 869, `#print axioms` line 1072). Verifier check 14 is therefore closed on the artifact itself, not on a claim.
- Three compiled examples exist at lines 1044, 1049, and 1055 (kinetic energy nonnegative, Navier-Stokes is Euler at zero viscosity, enstrophy nonnegative), elaborated by the same exit-0 runs.

## U3, verification: PASS

- The first verifier (verifier-report.md) ran Lean itself (exit 0), recomputed SHA and line count, re-fetched all 18 Physlib fluid files raw with matching line counts, SHA256 values, and identifier lines, re-fetched the Mathlib tree (9534 blobs in 10906 entries) and the three 404 candidate paths, and re-fetched all four Navier-Stokes primary sources. It passed 12 of 14 checks and failed checks 12 and 14 only.
- Fix cycle 2 closed both fails: GAP-v01.md reclassified A1 as Queued Q13 and A2 as Queued Q14 (recorded as F3 and F4), and the new theorem `continuityEq_expanded` gives `continuityEq` a use. The Lean file changed (old file preserved as lean/FluidDynamics-v01.lean, SHA256 c4587187380d50dda0ace509558fbb7da950faae9df6295efc39aeb43b6194cc, 1098 lines) and the new SHA256 is the one I verified above.
- The re-verifier (verifier-report-v02.md) re-ran Lean itself (exit 0, 72.4 seconds), recomputed both SHAs and line counts, re-checked the axiom output, the `continuityEq_expanded` theorem, the gap classification, final-report-v02.md, the budget ledger, and kit/check.sh. All 10 checks PASS. Failing checks: none.
- The Navier-Stokes audit matches the primary sources: the re-verifier and first verifier both fetched the OpenAI page, the arXiv:2610.08144 paper, the Alpöge-Buckmaster repo, and the Clay pages themselves. I additionally fetched the Clay problem page live myself (HTTP 200, 196555 bytes, identical size to the verifier's fetch): the visible page text reads "Millennium Problems — Navier-Stokes Equation Active", with no solved status and no prize announced; the Clay announcement page contains "has apparently been settled" and announces no prize and names no winner.

## U4, judge: PASS (this verdict)

- This verdict is written by a judge in a fresh context from the spec, artifact, evidence, and verifier reports only, with every gap recorded as Fixed, Queued, or Accepted only (see the table below).

## U5, gap file and final report: PASS

- GAP-v01.md lists Gaps F1 through F4 (Fixed) and Q1 through Q14 (Queued), and its Accepted section states "None. Accepted count is 0." Every hypothesis with no Lean proof in this run carries exactly one of the three allowed statuses. Q1, Q2, and Q3 cover the Navier-Stokes forced case, unforced case, and Clay status, each marked Queued, never Accepted, never Fixed.
- The A1/A2 reclassification is confirmed on the gap file itself: F3 records A1 reclassified as Queued Q13, F4 records A2 reclassified as Queued Q14, and Q13 (abstract derivatives, not real calculus) and Q14 (reused scalar and vector patterns) both state no user acceptance was recorded, so they stay Queued. No item in the file carries Accepted status.
- Final report v02 fixed order confirmed by the re-verifier and by my own read: Result, Evidence, Units, Kit, Gaps, Cost and envelope, Next step. That is exactly the fixed order Result, Evidence, Units, Kit, Gaps, Cost and envelope, Next step.
- The final report was written before the judge runs: final-report-v02.md mtime is 2026-11-29 04:54:53 UTC, before verifier-report-v02.md (04:57:19 UTC), and no judge-verdict.md existed in the workspace before this verdict (confirmed by `ls` before writing it).

## Gap classification table

| Gap | Title | Classification | Ruling |
|---|---|---|---|
| F1 | energy_balance_add associativity step | Fixed | Correct. One line changed in fix cycle 1, file then compiled exit 0. |
| F2 | Ladder Mathlib blob count 10906 | Fixed | Correct. True count is 9534 blobs in 10906 total entries, recorded in the audit. |
| F3 | A1 listed as Accepted without user acceptance | Fixed | Correct. Reclassified as Queued Q13 in fix cycle 2. |
| F4 | A2 listed as Accepted without user acceptance | Fixed | Correct. Reclassified as Queued Q14 in fix cycle 2. |
| Q1 | Navier-Stokes forced blow-up, OpenAI 2026-09-08 | Queued | Correct. Lean proof does not match the written proof per the 2026-10-06 paper; neither is peer-reviewed or Clay-awarded. |
| Q2 | Navier-Stokes unforced blow-up, Alpöge and Buckmaster 2026-11-20 | Queued | Correct. Final theorem is conditional on CellSystemCondition; the numerical certificate is missing. |
| Q3 | Clay Millennium status for Navier-Stokes | Queued | Correct. Clay lists the problem Active, not solved, not awarded. |
| Q4 | PDE existence of smooth Navier-Stokes solutions | Queued | Correct. No Lean proof exists in this run. |
| Q5 | PDE regularity of Navier-Stokes solutions | Queued | Correct. No Lean proof exists in this run. |
| Q6 | Finite-time blow-up as a PDE theorem in Lean | Queued | Correct. No Lean proof exists in this run. |
| Q7 | Turbulence theory in Lean | Queued | Correct. No Lean proof exists in this run. |
| Q8 | Boundary layers in Lean | Queued | Correct. No Lean proof exists in this run. |
| Q9 | Vorticity dynamics and vortex stretching as PDE results | Queued | Correct. The pilot proves only abstract vector identities for vorticity. |
| Q10 | Bernoulli law as a PDE result in Lean | Queued | Correct. Physlib defines Bernoulli predicates only; the pilot proves only an algebraic split. |
| Q11 | Mathlib integration | Queued | Correct. Mathlib has no fluid dynamics library; this run does not add one. |
| Q12 | Mathlib version lock | Queued | Correct. Standalone Lean core at Lean 4.23.0, no Mathlib import, no pinned Mathlib version for fluids. |
| Q13 | Derivatives treated as abstract data, not real calculus | Queued | Correct. A limit of the Tier 1 abstract model; no user acceptance recorded. |
| Q14 | Scalar and vector patterns reused from runs 3 and 4 | Queued | Correct. No new scalar law added; no user acceptance recorded. |

- Fixed: 4. Queued: 14 (Q1-Q14). Accepted: 0. Every gap carries exactly one of the three allowed statuses.

## Envelope: PASS

- Cost: $0.00 of the $2.00 hard cap, per budget-ledger.md and final-report-v02.md.
- Model: Muse Spark only. Scope: local only. No push, deploy, send, or publish anywhere in the record.
- Fix cycles: 2 of 5 used, inside the cap.
- Spawns: budget-ledger.md records 4 of 4 used before the judge (generator, verifier, fix cycle 2 agent, re-verifier). This judge is a 5th spawn, taken only on the parent's explicit approval (the user tapped "Approve one extra judge spawn for #5"). It is authorized outside the manifest cap by that approval, not by the manifest, and is recorded here as such. It is not a breach.
- No outward action was taken.

## Deviations found, and whether they matter

1. Ladder blob count still wrong in place: first-principles-ladder.md Step 3 still says the Mathlib tree has 10906 blobs. The audit corrects this to 9534 blobs in 10906 entries, and GAP F2 records the correction. The first verifier recorded the same observation and did not fail on it. Does not matter to the verdict: the corrected number is the one the audit and the verifiers used, and the conclusion (no fluid path) is unchanged.
2. Final-report-v02.md Units section is a pre-re-verification snapshot: it says "U3 verification: done, with verdict FAIL on checks 12 and 14" and "The re-verifier runs next." That was accurate when written; the re-verifier has since passed 10 of 10, recorded in verifier-report-v02.md and decision-trail.log. Does not matter to the verdict: the report was correctly written before verification and judgement, and the same snapshot pattern was accepted in run 3. The final state is established by the re-verifier report and this verdict, not by the report's stale line.
3. 33 helper lemmas have no `#print axioms` line in this file: 82 theorem declarations exist at line start, 49 have axiom print lines. The 33 without prints are small reused scalar and vector helper lemmas from runs 3 and 4 (for example add_add_swap, mul_swap_last, cross_one, two_pos). Does not matter to the verdict: the run's "49 theorems" claim covers the printed ones, all 49 are within the allowlist, and the whole file compiles exit 0 with no sorry, which rules out sorryAx anywhere. The predicate's axiom clause is scoped to new theorems, and the new fluid theorems are all among the 49 printed.
4. First verifier's wall-time notes: its Lean runs took 58.5 and 72.4 seconds against claimed 10.1 and 80.4 seconds. Both verifiers recorded this as Lean startup wait, not proof checking, and did not fail on it. My own run took 6.5 seconds wall with 3.8 seconds user time. Does not matter to the verdict: exit codes and axiom output match exactly.
5. Budget ledger staleness in v01 was fixed in fix cycle 2: the ledger now says U2 done, fix cycles 2 of 5, spawns 3 of 4 at the time of the fix (4 of 4 with the re-verifier recorded in the decision trail). No impact on the verdict.
