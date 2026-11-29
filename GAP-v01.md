# GAP-v01, Physics in Lean 5, lean-fluid-dynamics

- Version: GAP-v01
- Date: 2026-11-28
- Run: handover-physics-in-lean-05-fluids-2026-11-28
- Rule: every hypothesis with no Lean proof is Fixed, Queued, or Accepted. Nothing is left open without a status.

## Fixed

- F1: energy_balance_add used an associativity step in the wrong direction. Fix cycle 1 changed one line, `(s.add_assoc _ _ _).symm` became `s.add_assoc _ _ _`. The full file then compiled with exit 0. Evidence: check-log.md.
- F2: the ladder said the Mathlib tree has 10906 blobs. The true count is 9534 blobs in 10906 total entries. The audit records the true count. Evidence: audit-v01.md, Correction to the ladder count.
- F3: A1 was listed as Accepted, but the user never explicitly accepted it in this run. Fix cycle 2 reclassified A1 as Queued Q13. Evidence: verifier-report.md, check 12.
- F4: A2 was listed as Accepted, but the user never explicitly accepted it in this run. Fix cycle 2 reclassified A2 as Queued Q14. Evidence: verifier-report.md, check 12.

## Queued

- Q1: Navier-Stokes forced blow-up, OpenAI, 2026-09-08. The written proof and Lean formalization exist, but the 2026-10-06 paper shows the Lean proof does not match the written proof, and neither is peer-reviewed or Clay-awarded. Status: Queued, never Accepted, never Fixed. Evidence: audit-v01.md, Navier-Stokes audit (1).
- Q2: Navier-Stokes unforced blow-up, Alpöge and Buckmaster, 2026-11-20. The final theorem is conditional on data satisfying CellSystemCondition, and the numerical certificate is missing from the release. Status: Queued, never Accepted, never Fixed. Evidence: audit-v01.md, Navier-Stokes audit (2).
- Q3: Clay Millennium status for Navier-Stokes. Clay lists the problem as active, not solved and not awarded. Status: Queued, never Accepted, never Fixed. Evidence: audit-v01.md, Navier-Stokes audit (3).
- Q4: PDE existence of smooth solutions for Navier-Stokes. No Lean proof exists in this run. Status: Queued.
- Q5: PDE regularity of Navier-Stokes solutions. No Lean proof exists in this run. Status: Queued.
- Q6: Finite-time blow-up as a PDE theorem in Lean. No Lean proof exists in this run. Status: Queued.
- Q7: Turbulence theory in Lean. No Lean proof exists in this run. Status: Queued.
- Q8: Boundary layers in Lean. No Lean proof exists in this run. Status: Queued.
- Q9: Vorticity dynamics and vortex stretching as PDE results in Lean. The pilot proves only abstract vector identities for vorticity. Status: Queued.
- Q10: Bernoulli law as a PDE result in Lean. Physlib defines Bernoulli predicates only, and the pilot proves only an algebraic split of the Bernoulli function. Status: Queued.
- Q11: Mathlib integration. Mathlib has no fluid dynamics library, and this run does not add one. Status: Queued.
- Q12: Mathlib version lock. The pilot uses standalone Lean core at Lean 4.23.0, with no Mathlib import and no pinned Mathlib version for fluids. Status: Queued.
- Q13: the pilot treats derivatives as abstract data, not as real calculus. Continuity, Euler, and Navier-Stokes are stated with derivative values supplied as fields, not computed as limits. This is a limit of the Tier 1 abstract model. No user acceptance was recorded, so it stays Queued. The PDE bottleneck stays open in Q4 to Q8.
- Q14: the pilot reuses the scalar and vector patterns from runs 3 and 4. It adds no new scalar law. No user acceptance was recorded, so it stays Queued.

## Accepted

- None. Accepted count is 0. No item in this run carries explicit user acceptance with reason recorded.
