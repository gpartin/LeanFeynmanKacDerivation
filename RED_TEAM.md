# Adversarial review

- **Native action bridge.** The geometry and face/edge weights come from
  C19Core's LeanDirac geometry. The proof compares the same transverse
  first variation furnished by the existing native-update theorem, with
  coefficient `38 = 2χ₀` after removal of the `361 = χ₀²` rest term. The
  mass-shell estimate bounds the approximation to the dispersion. It does
  not identify the exact finite-tick phase generator with a Markov process.
- **Probability normalization.** The Poisson trial count reuses Mathlib's
  probability normalization. A transition row sums to one for zero
  potential and has missing mass exactly `V(x)/rate` for nonnegative
  potential, provided the rate dominates the jump and killing rates.
  The power-to-path theorem includes repeated destinations on small tori.
- **No trivial zero-potential witness.** The period-five control has
  nonnegative transition probabilities with a nonzero missing mass of
  one third. The period-one result independently checks that self-jumps
  cancel from the free generator.
- **Claim scope.** The path formula is exact for the finite periodic
  Schrödinger generator in imaginary time. The potential is a declared
  static input to that generator. No derivation of nonlinear χ evolution,
  physical randomness, or infinite-volume passage is used.
- **Proof scope.** The verification driver follows the recurrence project's
  declaration-by-declaration audit. It checks exact production-module coverage
  and allows only `propext`, `Classical.choice`, and `Quot.sound`.
