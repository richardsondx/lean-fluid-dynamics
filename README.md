# lean-fluid-dynamics

[![Lean](https://github.com/richardsondx/lean-fluid-dynamics/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-fluid-dynamics/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.23.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.23.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Fluid dynamics in standalone Lean core, with no Mathlib import. It proves continuity, Euler, and Navier-Stokes forms in an abstract model. It proves kinetic energy is non-negative. It proves enstrophy and dissipation are non-negative. It proves Navier-Stokes equals Euler when viscosity vanishes. It proves the Bernoulli split. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It uses standalone Lean core, with no Mathlib import. It builds on no floor repo. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. |

## Status

Pilot done. Tier 1, 28 Nov 2026, judge verdict DONE.

## What Lean has checked

49 theorems, all with `#print axioms` lines. 15 depend on no axioms. The rest depend only on propext and Quot.sound. Classical.choice appears 0 times. No sorryAx appears. Lean exits 0, no sorry, no admit, no axiom declaration.

No axioms:

- `rho_pos` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): density is positive. Axioms: none.
- `rho_ne_zero` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): density is non-zero. Axioms: none.
- `rho_nonneg` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): density is non-negative. Axioms: none.
- `twoInv_pos` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): one half is positive. Axioms: none.
- `twoInv_nonneg` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): one half is non-negative. Axioms: none.
- `kinematic_viscosity_nonneg` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): kinematic viscosity is non-negative. Axioms: none.
- `kinematic_viscosity_zero_of_mu_zero` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): kinematic viscosity is zero when dynamic viscosity is zero. Axioms: none.
- `energy_balance_add` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): energy balance terms add as stated. Axioms: none.
- `vec_eq_neg_of_add_eq_zero` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): a vector identity for negation. Axioms: none.
- `vec_add_eq_zero_of_eq_neg` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): a vector identity for negation. Axioms: none.
- `vec_eq_of_add_neg_eq_zero` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): a vector identity for negation. Axioms: none.
- `vec_add_neg_eq_zero_of_eq` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): a vector identity for negation. Axioms: none.
- `mul_perm` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): a scalar multiplication identity. Axioms: none.
- `neg_telescope` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): a scalar negation identity. Axioms: none.
- `log_mul_eq` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): a scalar logarithm identity. Axioms: none.

propext only:

- `specific_kinetic_nonneg` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): specific kinetic energy is non-negative. Axioms: propext.
- `kinetic_energy_nonneg` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): kinetic energy is non-negative. Axioms: propext.
- `continuity_expanded` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the expanded continuity form. Axioms: propext.
- `continuityEq_expanded` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the expanded continuity form from the continuity equation. Axioms: propext.
- `continuity_incompressible` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the continuity form for incompressible flow. Axioms: propext.
- `enstrophy_nonneg` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): enstrophy is non-negative. Axioms: propext.
- `vorticity_cross_orthogonal` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): vorticity is orthogonal to its cross product. Axioms: propext.
- `dissipation_nonneg` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): dissipation is non-negative. Axioms: propext.
- `bernoulli_split` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the Bernoulli function splits as stated. Axioms: propext.
- `dot_self_nonneg` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): a vector dot product with itself is non-negative. Axioms: propext.
- `dot_comm` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the dot product commutes. Axioms: propext.
- `dot_cross_self_left` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): a dot and cross product identity. Axioms: propext.
- `dot_cross_self_right` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): a dot and cross product identity. Axioms: propext.

Quot.sound only:

- `euler_dtU` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the Euler form for the time derivative of velocity. Axioms: Quot.sound.
- `euler_eq_iff_dtU` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the Euler equation holds exactly when the time derivative form holds. Axioms: Quot.sound.
- `euler_no_pressure` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the Euler form with no pressure gradient. Axioms: Quot.sound.
- `navier_stokes_eq_iff` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the Navier-Stokes form holds exactly when its expanded form holds. Axioms: Quot.sound.
- `navier_stokes_of_euler_no_viscosity` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): Navier-Stokes equals Euler when viscosity vanishes. Axioms: Quot.sound.
- `navier_stokes_of_euler_no_laplacian` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): Navier-Stokes equals Euler when the Laplacian term vanishes. Axioms: Quot.sound.
- `scale_zero_scalar` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): scaling by zero gives zero. Axioms: Quot.sound.

propext and Quot.sound:

- `momentum_density_dot` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): momentum density as a dot product. Axioms: propext, Quot.sound.
- `specific_kinetic_zero_of_rest` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): specific kinetic energy is zero at rest. Axioms: propext, Quot.sound.
- `kinetic_energy_zero_of_rest` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): kinetic energy is zero at rest. Axioms: propext, Quot.sound.
- `incompressible_div_free` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): velocity is divergence-free under stated conditions. Axioms: propext, Quot.sound.
- `vorticity_zero_of_self_cross` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the cross product of a vector with itself is zero. Axioms: propext, Quot.sound.
- `dot_zero_left` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the dot product with zero on the left is zero. Axioms: propext, Quot.sound.
- `dot_zero_right` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the dot product with zero on the right is zero. Axioms: propext, Quot.sound.
- `dot_scale_left` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): scaling on the left passes through the dot product. Axioms: propext, Quot.sound.
- `dot_scale_right` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): scaling on the right passes through the dot product. Axioms: propext, Quot.sound.
- `cross_antisymm` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the cross product is antisymmetric. Axioms: propext, Quot.sound.
- `cross_self` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the cross product of a vector with itself is zero. Axioms: propext, Quot.sound.
- `cross_scale_left` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): scaling on the left passes through the cross product. Axioms: propext, Quot.sound.
- `cross_scale_right` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): scaling on the right passes through the cross product. Axioms: propext, Quot.sound.
- `bernoulli_at_rest` in [lean/FluidDynamics.lean](lean/FluidDynamics.lean): the Bernoulli function at rest. Axioms: propext, Quot.sound.

The file also holds 33 helper lemmas with no `#print axioms` line. Those are not part of the 49.

## What this project covers

- Continuity, Euler, and Navier-Stokes forms in an abstract model.
- Kinetic energy, non-negative and zero at rest.
- Enstrophy and dissipation, both non-negative.
- Navier-Stokes equals Euler when viscosity vanishes.
- Velocity divergence-free under stated conditions.
- The Bernoulli split in the abstract model.

## What this project does not claim

- It does not prove Navier-Stokes. It does not touch the PDE bottleneck.
- It does not prove PDE existence of smooth Navier-Stokes solutions.
- It does not prove PDE regularity of Navier-Stokes solutions.
- It does not prove finite-time blow-up as a PDE theorem.
- It does not prove turbulence theory.
- It does not prove boundary layers.
- It does not prove vorticity dynamics or vortex stretching as PDE results. It proves only abstract vector identities for vorticity.
- It does not prove the Bernoulli law as a PDE result. It proves only an algebraic split of the Bernoulli function.
- It does not settle the Navier-Stokes forced case, the unforced case, or the Clay status. All three are Queued, never proved.
- Derivatives are treated as abstract data, not as real calculus. Continuity, Euler, and Navier-Stokes are stated with derivative values supplied as fields, not computed as limits.
- It does not add a fluid dynamics library to Mathlib.
- It does not claim any open problem as proved.

Those items stay open. See [GAP-v01.md](GAP-v01.md). The gap file lists 4 Fixed, 14 Queued, and 0 Accepted items.

## Next work

- The final report named the re-verifier and the judge as the next step. Both are now done. The re-verifier passed 10 of 10 checks. The judge ruled DONE.
- Mathlib integration for fluids.
- PDE existence, regularity, blow-up, and turbulence as Lean results.
- Boundary layers, vorticity dynamics, and the Bernoulli law as PDE results.
- Real calculus for derivatives, in place of abstract data.

Each item needs its own approval and its own run.

## How to build and check it

Baseline: Lean 4.23.0, standalone Lean core, no Mathlib import.

```bash
cd lean
lean FluidDynamics.lean
```

Exit 0, no sorry. The check log is in the run report. The run report is [final-report.md](final-report.md). The audit is in [audit-v01.md](audit-v01.md). The judge verdict is [judge-verdict.md](judge-verdict.md).

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound. This file uses only propext and Quot.sound. Classical.choice appears 0 times.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## How it relates to the other projects

This project is a Tier 1 pilot. It builds on no floor repo. It uses standalone Lean core, with no Mathlib import. The hub index is [physics-in-lean](https://github.com/richardsondx/physics-in-lean).

## Prior work

Mathlib has no fluid dynamics library at all. A search of the Mathlib tree found no fluid, navier, stokes, vortic, or turbul path, and no Analysis PDE directory. Physlib defines the Navier-Stokes and Euler equations as structures and proves form equivalences and product rules around them, but it proves no PDE existence, regularity, blow-up, or turbulence result. Clay still lists Navier-Stokes as active, not solved and not awarded. Full detail is in [audit-v01.md](audit-v01.md).

## References

Full detail sits in [GAP-v01.md](GAP-v01.md) and [audit-v01.md](audit-v01.md).

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-fluid-dynamics,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-fluid-dynamics: Fluid Dynamics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-fluid-dynamics}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
