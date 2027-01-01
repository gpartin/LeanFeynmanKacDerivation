# Quantitative Feynman-Kac extension

## Finish line and red-team preflight

Add substantive Lean results until the owner proof exceeds 1,000 qualifying Lean source lines. The target is a finite-lattice imaginary-time statement: a common nonnegative static killing potential makes path payoffs positive, order preserving, and quantitatively smaller than the free survival payoff. The potential remains an external static input, not a dynamic χ configuration.

Required gates: exact C19 generator; nonnegative transition and row deficit; order preservation of finite paths; transfer through the exact Poisson mixture; semigroup composition; a quantitative survival bound for a uniform positive lower killing rate; owner build, axiom audit and red-team review. The last gate must count Lean proof content excluding comments and blank lines. No claim of physical randomness or an interacting electron follows.

Disallowed mechanisms: adding a stochastic field, hardcoding a path law or coefficient in place of the C19 geometry, assuming a Markov process for the exact native real-time step, fitting a potential, or appending redundant theorem wrappers just to reach a line target. Every new theorem must strengthen a practical readout or an assumption boundary.

## Discovery and exact pins

The Lean 4.37.0 C19Workspace `before` command was attempted for this goal. It failed while scanning an unrelated missing registered checkout, `LeanHiggsSelfCouplingDerivation`. The public cached search has no snapshot. These are coverage gaps, not evidence of absence. The guarded `research-preflight --build` passed for this checkout before proof edits.

The exact current manifest pins C19Core `0604380407f4bf6806e378802ae226bcc0826383` and LeanQuantumSpeedLimitDerivation `7135d81a17b7de38b225460d8df198ad1e6d0669`. Closest compiled owner declarations: `C19FeynmanKac.generator_apply`, `transition_nonneg`, `transition_row_sum`, `pathPayoff_eq_power`, `pathPayoff_nonneg`, `pathPayoff_le_constant`, `poissonWeight_hasSum_one`, `periodic_feynman_kac_path`, `periodic_free_preserves_one`. They use the same finite periodic C19 site type, static potential, real imaginary-time parameter, and exact Poisson trial count. The missing implications are comparison between two potentials and a time-dependent quantitative survival bound, not a new action term.

## Claim boundary

Native cubes evolve complex Ψ and χ under the canonical action. The path representation is a mathematical readout of the action-derived transverse linear generator after rest-phase removal, at finite periodic size in lattice units. A continuum observer's probability interpretation, clock and ruler, and evolving χ potential are outside this proof.

## Completed extension and audit

The owner library now has 13 production Lean modules and 1,087 nonblank,
non-comment source lines inside those modules, including imports and code.
It adds finite-path and semigroup comparisons, exponential survival bounds,
kernel positivity and reciprocity, total-mass estimates, and ℓ¹/maximum-norm
stability for arbitrary terminal payoffs. These are distinct mathematical
properties of the existing finite C19 imaginary-time generator.

The guarded Lean 4.37.0 owner build passed with the shared exact package
overrides. The separate owner verifier checked every production declaration,
reported `C19_FEYNMAN_KAC_AUDIT_PASS`, and found only Lean's permitted
`propext`, `Classical.choice`, and `Quot.sound` axioms. Source scan found no
`sorry`, `admit`, `axiom`, or `unsafe` declaration. A pre-existing Mathlib
module import warning in `Evaluation.lean` remains; it did not affect proof
compilation or the axiom audit.
# Final signed-data decay margin

The existing `killedKernel_abs_payoff_le`, `killedKernel_total_range`, and
`killedKernel_payoff_range` at research commit d7793e6 imply quantitative
exponential decay for signed data whenever the action-derived killing
potential has a positive lower bound. This is a distinct consequence from
simple nonexpansiveness and supplies a margin above the source-line gate.
Keep the same finite C19 generator, static nonnegative potential, and
uniformization rate; add no fitted decay constant. The repeated discovery
attempt was blocked by the unrelated missing LeanHiggsSelfCouplingDerivation
checkout, so it remains a provider-coverage gap; these exact local
declarations were inspected and must be compiled in the consumer.
