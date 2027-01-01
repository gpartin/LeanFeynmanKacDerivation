import LeanFeynmanKacDerivation
import Lean.Util.CollectAxioms

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanFeynmanKacDerivation mod then
      logInfo m!"AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "C19_FEYNMAN_KAC_AUDIT_PASS"

#check C19SpeedLimit.transverse_native_step
#check ProbabilityTheory.hasSum_one_poissonMeasure
#print axioms C19FeynmanKac.poisson_uniformization_hasSum
#print axioms C19FeynmanKac.periodic_feynman_kac
#print axioms C19FeynmanKac.periodic_pathPayoff_bounds
#print axioms C19FeynmanKac.native_force_eq_free_generator
#print axioms C19FeynmanKac.rest_removed_frequency_error

#print axioms C19FeynmanKac.native_step_generator_bridge
#print axioms C19FeynmanKac.periodic_feynman_kac_path
#print axioms C19FeynmanKac.nonzero_killing_control
#print axioms C19FeynmanKac.periodic_payoff_antitone_potential
#print axioms C19FeynmanKac.periodic_survival_sandwich
#print axioms C19FeynmanKac.killedKernel_symmetric
#print axioms C19FeynmanKac.killedKernel_l1_contracts
#print axioms C19FeynmanKac.killedKernel_total_range
#print axioms C19FeynmanKac.killedKernel_signed_l1_decay
#print axioms C19FeynmanKac.killedKernel_signed_linf_decay

#check Matrix.hasSum_uniformized_pow
#check ProbabilityTheory.integral_poissonMeasure
#print axioms C19FeynmanKac.transition_eq_tauUniformized
#print axioms C19FeynmanKac.native_force_eq_tauUniformized
#print axioms C19FeynmanKac.native_tauUniformized_matrix
#print axioms C19FeynmanKac.native_tauUniformized_path
#print axioms C19FeynmanKac.native_tauPoisson_integrable
#print axioms C19FeynmanKac.native_tauPoisson_expectation
#print axioms C19FeynmanKac.tauPoisson_nonzero_killing_expectation
