# Feynman–Kac on the periodic C19 lattice

This project proves a finite-lattice imaginary-time path formula for the
leading free transverse Schrödinger generator obtained from the C19 action.
A bounded nonnegative static potential can be included in the same formula
as a killing rate.

At a site, the six face directions carry twice the weight of the twelve edge
directions. The individual jump rate is the native bond weight divided by
19, and the sum of all eighteen rates is 24/19. At a chosen positive trial
rate, paths can stay at the current site as well as follow bonds. With a
static potential present, some trial weight is lost. Every finite path payoff
is averaged over the exact Poisson law for the number of trials.

| Result | Lean declaration |
| --- | --- |
| Exact native transverse-force comparison | `C19FeynmanKac.native_force_eq_free_generator` |
| Rest-frequency remainder for the leading kinetic sector | `C19FeynmanKac.rest_removed_frequency_error` |
| Path expansion of the periodic imaginary-time evolution | `C19FeynmanKac.periodic_feynman_kac_path` |
| Unit-payoff preservation with zero potential | `C19FeynmanKac.periodic_free_preserves_one` |
| Nonzero killing control | `C19FeynmanKac.nonzero_killing_control` |
| Potential and payoff comparison | `C19FeynmanKac.periodic_payoff_antitone_potential`, `periodic_payoff_mono_terminal` |
| Exact survival and potential-range bounds | `C19FeynmanKac.constant_potential_exact_survival`, `periodic_survival_sandwich` |
| Kernel reciprocity and time composition | `C19FeynmanKac.killedKernel_symmetric`, `killedKernel_composition` |
| Total mass and data stability | `C19FeynmanKac.killedKernel_total_range`, `killedKernel_l1_nonexpansive`, `killedKernel_linf_nonexpansive` |
| Exponential decay of signed data under a positive killing floor | `C19FeynmanKac.killedKernel_signed_l1_decay`, `killedKernel_signed_linf_decay` |

The exact formula concerns the Schrödinger generator in imaginary time and
a finite periodic lattice. The proof uses the centered update through its
native transverse first variation. The potential extension permits an
externally declared static scalar potential. The derivation makes no claim
about an interacting electron's trajectory or an evolving potential. No
simulations are used.

The expanded owner source exceeds 1,000 nonblank, non-comment Lean lines. Its
new results are finite-lattice imaginary-time properties of the same static
generator. They do not prove a live χ potential, physical stochasticity, or
continuum convergence. Verify the reconciled dependency lock with Lean 4.37.0
using the owner audit and hosted CI. See [STAGES.md](STAGES.md) and
[RED_TEAM.md](RED_TEAM.md).

Run `python -X utf8 verify.py` with Lean 4.37.0 to build and audit every owned
declaration.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)

## LeanPool acceptance

[LeanPool PR #1820](https://github.com/LeanPool/lean-pool/pull/1820) merged on
January 1, 2027 (UTC), at the immutable
[accepted revision](https://github.com/LeanPool/lean-pool/tree/1ee8d8b0cce91527cbdc3431e70fb495ca33b397/LeanPool/C19FeynmanKac).
The accepted [project card](https://github.com/LeanPool/lean-pool/blob/1ee8d8b0cce91527cbdc3431e70fb495ca33b397/LeanPool/projects/c19-feynman-kac.yaml)
records the finite-periodic imaginary-time Poisson path formula, the
period-five nonzero-killing witness, and the signed-data exponential decay
bound for declared static nonnegative killing. The source snapshot is
[`5bd567e6`](https://github.com/gpartin/LeanFeynmanKacDerivation/tree/5bd567e6c142bdd0eca911b4f7ce247c3cb2244d),
whose [complete owner proof audit](https://github.com/gpartin/LeanFeynmanKacDerivation/actions/runs/53127541334)
passed under pinned Lean 4.37.0.

The accepted port adapts module headers/imports and lint-sensitive syntax,
including removal of unused nonzero-period typeclass arguments from three
helper theorems. The owner statements and existing API are retained. The
final maintainer correction to the submission is project-card metadata only.
**The separate Tau Ceti/Mathlib independent-library bridge below is present
and verified in the owner repository but was not included in this accepted
LeanPool port.** Acceptance certifies the stated formal mathematics, not
continuum Feynman–Kac, measured physical randomness, a live interacting
potential, or experimental validation.

## Independent library endpoint

The native finite-periodic generator and transition now connect directly to
Tau Ceti's independent `Matrix.uniformized` and `Matrix.hasSum_uniformized_pow`
at pin `8da081f38942c3b2b4930ac863f772106d6ef9d8`. The actual finite native
imaginary-time terminal payoff is the expectation under the independently
implemented Mathlib `ProbabilityTheory.poissonMeasure`; integrability holds
for an admissible trial rate and nonnegative static killing, including signed
bounded terminal data. No equality to a target equation is assumed.

| Result | Lean declaration |
| --- | --- |
| Exact native transition in the independently defined matrix | `C19FeynmanKac.transition_eq_tauUniformized` |
| Actual native transverse force expressed through that matrix | `C19FeynmanKac.native_force_eq_tauUniformized` |
| Imported matrix law gives the native periodic path sum | `C19FeynmanKac.native_tauUniformized_path` |
| Integrability for the finite killed path payoff | `C19FeynmanKac.native_tauPoisson_integrable` |
| Native terminal payoff is an actual Mathlib Poisson expectation | `C19FeynmanKac.native_tauPoisson_expectation` |
| Positive trial loss and exact survival for a nonzero unit potential | `C19FeynmanKac.tauPoisson_nonzero_killing_expectation` |

The nonzero unit-potential witness is on a period-five lattice with trial
rate three, giving one-third missing mass per trial. At imaginary time one
its independent Poisson expectation is exp(-1). This is the finite-lattice
leading free transverse generator with optional declared static potential;
it does not establish continuum Feynman--Kac, a real-time stochastic physical
trajectory, or a live interacting potential. Both bridges use the original
action-derived generator.

## Published research preprint

[Finite-Lattice Feynman-Kac Paths and Killed-Kernel Bounds from a Reciprocal Cubic Action: A path expansion and quantitative comparison in Lean 4](https://doi.org/10.5281/zenodo.25881904) (version 1.0, January 1, 2027). The [stable concept DOI](https://doi.org/10.5281/zenodo.25881903) and [exact paper archive](paper/README.md) preserve the published files, proof source and current acceptance scope.
