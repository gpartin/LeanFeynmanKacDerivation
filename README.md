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

The exact formula concerns the Schrödinger generator in imaginary time and
a finite periodic lattice. The proof uses the centered update through its
native transverse first variation. The potential extension permits an
externally declared static scalar potential. The derivation makes no claim
about an interacting electron's trajectory or an evolving potential. No
simulations are used.

Run `python -X utf8 verify.py` with Lean 4.37.0 to build and audit every owned
declaration. See [STAGES.md](STAGES.md) and [RED_TEAM.md](RED_TEAM.md).

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)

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
trajectory, or a live interacting potential. The original action and proof
modules are unchanged.
