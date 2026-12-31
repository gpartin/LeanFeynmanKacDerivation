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
continuum convergence. Verify with Lean 4.37.0 and the exact package overrides
validated by the shared C19Workspace research preflight; run the owner audit
separately. See [STAGES.md](STAGES.md) and [RED_TEAM.md](RED_TEAM.md).

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
