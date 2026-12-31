# Derivation plan

1. Reuse the C19Core v40.5 geometry and the periodic free transverse force from
   LeanQuantumSpeedLimitDerivation at b1d48f215dc5f649bb2c41dc993bbb6c33948c09.
   Prove that the rest-removed leading kinetic generator is exactly the weighted
   C19 operator with directed rates w/19. Check the sign and the rest coefficient.
2. Construct the finite periodic transition from those rates. For a declared
   nonnegative scalar potential, prove the only missing row probability is
   the probability of killing on a trial. Maintain every bond contribution
   including repeated destinations on small periodic cubes.
3. Prove the imaginary-time exponential equals the Poisson average of weighted
   paths. Reuse Mathlib's Banach algebra exponential and Poisson mass.
4. Audit normalization, positivity, degenerate periods, the origin and scope of
   the potential, and the distinction between the leading Schrödinger generator
   and the exact centered-time dynamics. No simulations.
5. Prove path, terminal-payoff, and potential comparison; exact constant-rate
   survival; two-sided potential-range estimates; and semigroup composition.
6. Prove kernel positivity, reciprocity under reversed C19 bonds, row-mass
   control, total-mass and data-norm stability. Audit every new declaration.

The source action is C19Core c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7.
Framework and lock SHA-256 values are
57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33 and
aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76.
