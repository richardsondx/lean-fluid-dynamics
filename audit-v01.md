# Audit, Physics in Lean 5, lean-fluid-dynamics

- Version: audit-v01
- Date: 2026-11-28 (fetches re-checked 2026-11-29, 04:42 UTC)
- Run: handover-physics-in-lean-05-fluids-2026-11-28
- Physlib repo: leanprover-community/physlib, commit 044fec03c76fa14d51aa542517618eeb2151d4e4
- Mathlib repo: leanprover-community/mathlib4, commit 02a839bc624a28155c9f37ede1e7945c955633f4
- Method: raw fetch with curl, line counts with wc -l, SHA256 with sha256sum, key lines with grep -n. No browser-rendered line numbers were used.
- Fetch base: https://raw.githubusercontent.com/leanprover-community/physlib/<commit>/<path> and https://raw.githubusercontent.com/leanprover-community/mathlib4/<commit>/<path>.
- Owner: both repos are owned by leanprover-community on GitHub. A re-fetch under the owner leanprover fails; the owner above is the correct one.
- Physlib commit, from the GitHub API: author Tom Diem, 2026-11-28T20:32:26Z, message "feat(ProbabilisticTheory): projections as sharp effects (#2058)".
- Mathlib commit, from the GitHub API: author Yury G. Kudryashov, 2026-11-28T17:04:51Z, message "feat(MeasureTheory): `comap` of s-finite and σ-finite measures (#46104)".
- Raw copies: the 18 Physlib fluid files are kept in audit-raw/ in this workspace, with the local names Physlib_FluidDynamics_<path with slashes as underscores>.

## Correction to the ladder count

- The ladder said the Mathlib tree at the pinned commit has 10906 blobs.
- The true count, verified by me from the GitHub tree API (truncated: false), is 10906 total tree entries, of which 9534 are blobs and 1372 are trees.
- The conclusion does not change: no fluid path exists. The number is corrected here, not copied.

## Mathlib, what exists

- Tree at commit 02a839bc: 9534 blobs, 1372 trees, 10906 entries total, truncated false.
- Grep over all tree paths for fluid, navier, stokes, vortic, turbul found no match at all.
- There is no Mathlib/Analysis/PDE/ directory at all at this commit.
- Euler-named paths exist, but none concern fluids: Counterexamples/EulerSumOfPowers.lean, Mathlib/Algebra/ContinuedFractions/Euler.lean, Mathlib/Algebra/Homology/EulerCharacteristic.lean, Mathlib/Analysis/SpecialFunctions/Trigonometric/EulerSineProd.lean, Mathlib/Combinatorics/Enumerative/Pentagonal/EulerFunction.lean, Mathlib/Geometry/Euclidean/EulerQuadrilateral.lean, Mathlib/NumberTheory/EulerProduct/Basic.lean, Mathlib/NumberTheory/EulerProduct/DirichletLSeries.lean, Mathlib/NumberTheory/EulerProduct/ExpLog.lean, Mathlib/NumberTheory/Harmonic/EulerMascheroni.lean, Mathlib/RingTheory/MvPolynomial/EulerIdentity.lean.
- The closest real divergence files are divergence theorems, not a divergence operator for fluids: Mathlib/Analysis/BoxIntegral/DivergenceTheorem.lean, 278 lines, SHA256 e0e4c215e12dc602f1ad8ec71416790adbc1a7e233ee5ff2053b85167433877d; Mathlib/MeasureTheory/Integral/DivergenceTheorem.lean, 566 lines, SHA256 51273aebfa13c9183b2e4fe632bab10175bd88f0eda7452d61aaa9036244c11d.

## Mathlib, candidate paths checked

- Mathlib/FluidDynamics/Basic.lean: HTTP 404, 0 lines. Full URL: https://raw.githubusercontent.com/leanprover-community/mathlib4/02a839bc624a28155c9f37ede1e7945c955633f4/Mathlib/FluidDynamics/Basic.lean
- Mathlib/Analysis/PDE/NavierStokes.lean: HTTP 404, 0 lines. Full URL: https://raw.githubusercontent.com/leanprover-community/mathlib4/02a839bc624a28155c9f37ede1e7945c955633f4/Mathlib/Analysis/PDE/NavierStokes.lean
- Mathlib/Analysis/Calculus/Divergence.lean: HTTP 404, 0 lines. Full URL: https://raw.githubusercontent.com/leanprover-community/mathlib4/02a839bc624a28155c9f37ede1e7945c955633f4/Mathlib/Analysis/Calculus/Divergence.lean
- All three 404 bodies are the 14-byte text "404: Not Found", SHA256 d5558cd419c8d46bdc958064cb97f963d1ea793866414c025906ec15033512ed.
- Control, a real path that does exist: Mathlib/Analysis/Calculus/FDeriv/Basic.lean, HTTP 200, 984 lines, SHA256 494f5505146826fb6ce3eb71963394d6afec0c33bcd10c004ff4b15fda332be7.
- Conclusion: Mathlib has no fluid dynamics library at the checked paths, no Navier-Stokes file, and no fluid, navier, stokes, vortic, or turbul path anywhere in the tree.

## Physlib, what exists

- Tree at commit 044fec03: 1816 blobs total. The FluidDynamics directory holds 17 Lean files plus API-map.md, 18 files in all.
- Every line count below was recomputed by me from the raw files in audit-raw/. All 18 counts match the coordinator's observed counts exactly. No count differs.
- Total lines across the 18 files: 1414.

- Physlib/FluidDynamics/API-map.md, 53 lines, SHA256 8b4d29104f978bca5fd5b8ddd9414dd8a310a5685aa1373f2e320a316431bb5c
- Physlib/FluidDynamics/Basic.lean, 69 lines, SHA256 8c660602ba1bab3fa5cb394fee0fcbba205ff771056d5279a8e80a1d93433337
- Physlib/FluidDynamics/CauchyFlow/Basic.lean, 65 lines, SHA256 3334fc168aca0e260a990280fa1e3415c46c2c3c0254b7ba86297236c3613e24
- Physlib/FluidDynamics/CauchyFlow/BodyForce.lean, 59 lines, SHA256 85afb82700ff5a49229bebfd40e5f835a0952a52ac9c1760ba0bd0ad3861fb1c
- Physlib/FluidDynamics/CauchyFlow/Inviscid.lean, 86 lines, SHA256 1e9c5348879846eae8273a0ce0769d9074707a0917b541a0e76f8b502943136b
- Physlib/FluidDynamics/CauchyFlow/Momentum.lean, 117 lines, SHA256 bc7762d964a1a735bd4680314b2dcc817fcd06a839163ab5e743ff47290dba19
- Physlib/FluidDynamics/CauchyFlow/NavierStokes.lean, 102 lines, SHA256 a2e05f67b26d17e0e5d4d2c48fc208dca61fd5f231a858b1d888522c3190d4b4
- Physlib/FluidDynamics/CauchyFlow/Newtonian.lean, 54 lines, SHA256 793dc5ef6e1dd8b6e5f758faaf5e564dbfaa52ee1959518cda0aaead0cebae05
- Physlib/FluidDynamics/Euler/Basic.lean, 88 lines, SHA256 c5c4558cef5cddb93c64c718eb1e188627e1476ae0ef6a7e232b708cdbeaa55c
- Physlib/FluidDynamics/FluidFlow/Basic.lean, 64 lines, SHA256 263f6235a6ea3353dfb78b1549bc3c73b678d9833740248812f3bfcc854006fb
- Physlib/FluidDynamics/FluidFlow/Continuity.lean, 88 lines, SHA256 c464d066de8df537c73a83a619b96c592c661bbb64737209aa67c2f1493ac8b9
- Physlib/FluidDynamics/FluidFlow/Incompressible.lean, 77 lines, SHA256 06a23428ffda3e4eac03f34d6801ce4a3f2139bbea0c91f13c1fe89d0f8114fa
- Physlib/FluidDynamics/FluidFlow/Kinematics.lean, 60 lines, SHA256 f608eac16eb3b4b047c519b86cf69d886558d22e69c2348545f82f27ff59331c
- Physlib/FluidDynamics/FluidFlow/Momentum.lean, 180 lines, SHA256 b5263ceb266dcd431092495941eef33f044622bc8596f56b17f6036308eff950
- Physlib/FluidDynamics/FluidFlow/Newtonian.lean, 69 lines, SHA256 fb548be400066ed604685984d10ca665ec46485b7e399e5b239d96ee88aa5301
- Physlib/FluidDynamics/ThermodynamicCauchyFlow/Basic.lean, 62 lines, SHA256 05a6b4204d21cde43000cfb9ad3225dc80dffcd9b3abae66d7887185c715e07e
- Physlib/FluidDynamics/ThermodynamicCauchyFlow/Bernoulli.lean, 70 lines, SHA256 53ee8e7659662f071b294d85360b4a44ee1270f8869c18506a135649d8556f86
- Physlib/FluidDynamics/ThermodynamicCauchyFlow/Isentropic.lean, 51 lines, SHA256 4171944e75850b890f3c22fb720e1e1f34341c456867c90c65123b3eb5d7f401

## Physlib, key identifiers by file

- Basic.lean: ScalarField line 52, VectorField line 55, MassDensity line 58, VelocityField line 61, MomentumDensityField line 64, StressTensor line 67. No theorems, no structures, no sorry.
- CauchyFlow/Basic.lean: structure CauchyFlow line 59, extends FluidFlow with stress and body force. No theorems, no sorry.
- CauchyFlow/BodyForce.lean: HasBodyForcePotential line 50, HasConservativeBodyForce line 54. No theorems, no sorry.
- CauchyFlow/Inviscid.lean: IsInviscid line 54, lemma matrixDiv_inviscid_pressure_stress line 58, theorem matrixDiv_stress_eq_neg_grad_pressure_of_is_inviscid line 73. No sorry.
- CauchyFlow/Momentum.lean: CauchyMomentumEquation line 62, ConvectiveCauchyMomentumEquation line 76, lemma cauchyMomentumEquation_iff_convectiveCauchyMomentumEquation line 93. No sorry.
- CauchyFlow/NavierStokes.lean: NavierStokes line 54, ConvectiveNavierStokes line 63, theorem navier_stokes_iff_convective_navier_stokes line 78. NavierStokes is continuity plus Cauchy momentum plus Newtonian stress, all as a definition. No sorry.
- CauchyFlow/Newtonian.lean: IsNewtonian line 44. No theorems, no sorry.
- Euler/Basic.lean: Euler line 48, ConvectiveEuler line 54, theorem euler_iff_convectiveEuler line 66. Euler is continuity plus Cauchy momentum plus inviscid stress, all as a definition. No sorry.
- FluidFlow/Basic.lean: structure FluidFlow line 54, carries density rho and velocity. No theorems, no sorry.
- FluidFlow/Continuity.lean: ClassicalContinuityEquation line 58, continuityResidual line 65, SmoothContinuityEquation line 74, lemma classicalContinuityEquation_of_smoothContinuityEquation line 80. No sorry.
- FluidFlow/Incompressible.lean: incompressibilityResidual line 52, ClassicalIncompressible line 58, SmoothIncompressible line 64, lemma classicalIncompressible_of_smoothIncompressible line 69. No sorry.
- FluidFlow/Kinematics.lean: materialDerivative line 50, specificKineticEnergy line 55. No theorems, no sorry.
- FluidFlow/Momentum.lean: momentumDensity line 55, momentumFlux line 59, convectiveTerm line 65, materialAcceleration line 69, lemmas timeDeriv_smul_velocity line 79, timeDeriv_momentumDensity line 93, spaceDeriv_momentumFlux_component line 103, matrixDiv_momentumFlux line 121, momentumTransport_eq_materialAcceleration_add_continuityResidual line 161. No sorry.
- FluidFlow/Newtonian.lean: velocityGradient line 49, newtonianStressTensor line 58. No theorems, no sorry.
- ThermodynamicCauchyFlow/Basic.lean: structure ThermodynamicCauchyFlow line 52, extends CauchyFlow with entropy and enthalpy. No theorems, no sorry.
- ThermodynamicCauchyFlow/Bernoulli.lean: bernoulliFunction line 49, LocalBernoulliLaw line 61, BernoulliLaw line 66. No theorems, no sorry.
- ThermodynamicCauchyFlow/Isentropic.lean: IsIsentropic line 46. No theorems, no sorry.
- API-map.md: names the tower FluidFlow, CauchyFlow, ThermodynamicCauchyFlow, and cites Landau and Lifshitz, Fluid Mechanics, Chapter 1.

## Physlib, what is proved and what is not

- Proved, 12 statements in all: 3 theorems and 9 lemmas.
- The 3 theorems are form equivalences: Euler conservative iff convective, Navier-Stokes conservative iff convective, and the inviscid stress-divergence identity.
- The 9 lemmas are product rules for time and space derivatives, the momentum transport split, the Cauchy momentum form equivalence, and two smooth-implies-classical implications.
- No file proves PDE existence, regularity, blow-up, turbulence, boundary layers, or any Millennium result.
- Grep over all 18 files for blow, millennium, clay, turbulen, vortic, existence, well-posed, and wellposed found no match at all.
- The only match for regularity is a comment, not a result: FluidFlow/Continuity.lean line 70, "This version records the first-order regularity needed by the classical continuity equation".
- No file contains sorry or admit: grep over all 18 files found no match.
- Conclusion: Physlib defines the Navier-Stokes and Euler equations as structures and definitions, and proves form equivalences and product rules around them. It proves no PDE existence, regularity, blow-up, or turbulence result.

## Navier-Stokes audit

### (1) Forced case: OpenAI, 2026-09-08

- Primary source: https://openai.com/index/navier-stokes-solution/, fetched 2026-11-29. The page is dated by its announcement of 2026-09-08.
- What it claims: an internal OpenAI system produced an analytical proof and a Lean formalization that an initially smooth fluid at rest can develop a singularity in finite time, with a smooth external force applied and finite energy throughout. It says this resolves the Navier-Stokes Millennium Prize problem by establishing statements "C" and "D" in the official Clay formulation. The solution is described as a vortex that spirals inward and stretches. The agents reached the resolution on Saturday, September 5, and Lean formalization and verification took 17 more hours.
- What it does not claim: OpenAI states "We do not intend to claim the Millennium Prize for this result."
- What it establishes: as claimed, a 166-page written proof plus a public Lean formalization of forced finite-time blow-up. It does not by itself establish peer-reviewed correctness, and it does not establish a Clay award.
- The 2026-10-06 paper: Bastounis, Circelli, and Hansen, "Navier-Stokes lost in translation: Why Lean verification of AI autoformalisation does not guarantee correct natural language proofs", arXiv:2610.08144, submitted 6 Oct 2026, fetched at https://arxiv.org/abs/2610.08144 on 2026-11-29.
- What that paper actually shows: the formalized Lean proof does not correspond to the natural-language proof of blow-up. Its concrete example is Lemma 8.6, equation (8.19): the written proof needs m+4 derivatives of the input for the inverse of the operator N, while the Lean theorem norm_derivativeWord_inverse_le needs m+5, and the written proof sums a series with exponent 3 while the Lean code uses an exponent 4 series. The Lean result is weaker than the written claim, and the same m+5 pattern appears in other Lean theorems such as inverse_finiteJets.
- What it does not show: the authors state they are not saying the natural-language proof is wrong, and they are not saying it is correct. The paper does not show OpenAI failed to solve the problem. It shows the Lean check certifies the Lean artifact, not the written argument it was meant to formalize.
- Status of the paper: a preprint, not peer-reviewed at the time of this audit.

### (2) Unforced case: Alpöge and Buckmaster, 2026-11-20

- Primary source: public repo tristanbuckmaster/navier-stokes on GitHub, commit ad53419de079eb8f95f60313473374624a348546, author tristanbuckmaster, 2026-11-20T13:33:17Z, message "The Lean package in the folder lean/".
- Manuscript: "Finite-time blow-up for the Navier-Stokes equations" by L. Alpöge and T. Buckmaster, 79 pages, version of 20 November 2026, at paper/finite-time-blow-up-navier-stokes.pdf in the repo.
- What it claims: finite-time blow-up for the three-dimensional incompressible Navier-Stokes equations with no external force, on R3 and on the torus, disproving statements (A) and (B) and proving breakdown statements (C) and (D). The Lean package is about 2,270 files and 600,000 lines.
- What is missing: the README at the repo root, 49 lines, SHA256 b8f97ce84a87a523d45ba109a2a1f927f81b43faca303fab8086ea1000b6c2df, fetched raw from https://raw.githubusercontent.com/tristanbuckmaster/navier-stokes/ad53419de079eb8f95f60313473374624a348546/README.md, states in its "What is and is not here" section: "The formalization contains no data. The certificate whose hash the paper gives is not in this repository; the paper says that it will be released. That the certificate satisfies the conditions of Appendix B is verified by a rigorous computation, involving interval arithmetic (128 bits of precision, with the Arb library through FLINT), which is not part of the formalization and is not in this repository either." The paper source is also not in the repo.
- The conditional form of the final theorem: lean/README.md, 112 lines, fetched raw at the same commit, states that CellLayerChallenge.lean with CellLayerTheorems.lean proves that data satisfying CellSystemCondition, fifteen conditions on finitely many functions and numbers, give BreakdownOnSpace and BreakdownOnTorus, through breakdownOnSpaceAndTorus_of_cell_system_condition. The formal endpoint is therefore conditional on data satisfying CellSystemCondition, and the data that would satisfy it is the missing certificate.
- The patched package was not rebuilt: the root README states "The patched package was not rebuilt when this repository was assembled", for the 20 November 2026 cell-layer patch.
- Correctness is not confirmed: the manuscript is not peer-reviewed, the certificate is absent, the interval-arithmetic verification is absent, and the patched package was not rebuilt. The release does not establish unconditional unforced blow-up.
- What it does establish: as released, a large Lean formalization of the conditional bridge from a cell certificate to blow-up, plus a written manuscript. It does not establish the unconditional claim.

### (3) Clay status

- Primary source: https://www.claymath.org/millennium/navier-stokes-equation/, fetched by curl on 2026-11-29. The page labels the problem "Active". It does not list the problem as solved, and it announces no prize.
- Primary source, the Clay statement: https://www.claymath.org/news/navier-stokes-announcement/, dated 11 September 2026, fetched 2026-11-29. It says the Navier-Stokes problem "has apparently been settled", and that "The process is deliberately unhurried, but we will provide updates." It announces no prize and names no winner.
- Conclusion: Clay lists Navier-Stokes as active, not solved and not awarded. The word "apparently" in the September 11 statement is Clay's own qualification, and the evaluation and credit process was still open at the time of this audit.

## Audit conclusion

- Mathlib has no fluid dynamics library. Physlib defines the fluid equations and proves form equivalences and product rules only.
- The forced Navier-Stokes claim has a written proof and a Lean formalization, but the October 6 paper shows the Lean proof does not match the written proof, and neither is peer-reviewed or Clay-awarded.
- The unforced Navier-Stokes claim is conditional on a numerical certificate that was not released, so it does not establish unconditional blow-up.
- Clay lists the problem as active. The whole Navier-Stokes status is Queued in GAP-v01.md, never Accepted, never Fixed.
- This run proves nothing about Navier-Stokes.
