/-
  VerifyAxioms.lean — Exhaustive `#print axioms` Audit Gate for Grassmannian Records.

  Audits all 52 public Delsarte-Levenshtein LP theorems (`DelsarteLPProof`) and all 17
  public algebraic covering/Welch/Delsarte theorems (`SphericalTheoryProof`) under
  Pure-Init Lean 4.36.0 (`0` Mathlib, `0 sorryAx`, `0 Lean.ofReduceBool`,
  `0 Lean.trustCompiler`, `0` custom axioms; every theorem strictly within
  `{propext, Classical.choice, Quot.sound}`).

  Note: `lean/Challenge.lean`, `lean/GrassmannianRecords.lean`, `lean/lakefile.toml`,
  and `comparator.json` remain bit-exact (preserving the 5/5 Palomar `comparator_hash`),
  with constructive (`0 Classical.choice`) Delsarte LP proofs and Pure-Nat subspace
  certificates independently pinned in `Challenge.lean`.
-/
import DelsarteLPProof
import SphericalTheoryProof

-- ============================================================================
-- Module 1: DelsarteLPProof (52 public theorems; closes 54/54 with private closure)
-- ============================================================================
/-- info: 'G2_gen_norm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms G2_gen_norm

/-- info: 'G4_gen_norm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms G4_gen_norm

/-- info: 'delsarte_lev2_gen_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_lev2_gen_decomp

/-- info: 'delsarte_lev2_gen_coeffs_pos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_lev2_gen_coeffs_pos

/-- info: 'delsarte_lev2_gen_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_lev2_gen_nonpos

/-- info: 'delsarte_lev2_gen_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_lev2_gen_ratio

/-- info: 'G2_d8_norm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms G2_d8_norm

/-- info: 'G4_d8_norm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms G4_d8_norm

/-- info: 'G6_d8_norm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms G6_d8_norm

/-- info: 'G2_d10_norm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms G2_d10_norm

/-- info: 'G4_d10_norm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms G4_d10_norm

/-- info: 'G2_d16_norm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms G2_d16_norm

/-- info: 'G4_d16_norm' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms G4_d16_norm

/-- info: 'delsarte_d8_allN_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_allN_decomp

/-- info: 'delsarte_d8_allN_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_allN_nonpos

/-- info: 'delsarte_d8_allN_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_allN_ratio

/-- info: 'delsarte_d8_N56_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N56_decomp

/-- info: 'delsarte_d8_N56_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N56_nonpos

/-- info: 'delsarte_d8_N56_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N56_ratio

/-- info: 'delsarte_d8_N60_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N60_decomp

/-- info: 'delsarte_d8_N60_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N60_nonpos

/-- info: 'delsarte_d8_N60_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N60_ratio

/-- info: 'delsarte_d8_N64_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N64_decomp

/-- info: 'delsarte_d8_N64_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N64_nonpos

/-- info: 'delsarte_d8_N64_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N64_ratio

/-- info: 'delsarte_d8_N67_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N67_decomp

/-- info: 'delsarte_d8_N67_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N67_nonpos

/-- info: 'delsarte_d8_N67_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N67_ratio

/-- info: 'delsarte_d8_N68_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N68_decomp

/-- info: 'delsarte_d8_N68_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N68_nonpos

/-- info: 'delsarte_d8_N68_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N68_ratio

/-- info: 'delsarte_d8_N72_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N72_decomp

/-- info: 'delsarte_d8_N72_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N72_nonpos

/-- info: 'delsarte_d8_N72_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N72_ratio

/-- info: 'delsarte_d8_N76_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N76_decomp

/-- info: 'delsarte_d8_N76_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N76_nonpos

/-- info: 'delsarte_d8_N76_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N76_ratio

/-- info: 'delsarte_d8_N80_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N80_decomp

/-- info: 'delsarte_d8_N80_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N80_nonpos

/-- info: 'delsarte_d8_N80_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_N80_ratio

/-- info: 'delsarte_d8_E8_N120_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_E8_N120_decomp

/-- info: 'delsarte_d8_E8_N120_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_E8_N120_nonpos

/-- info: 'delsarte_d8_E8_N120_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d8_E8_N120_ratio

/-- info: 'delsarte_d10_allN_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d10_allN_decomp

/-- info: 'delsarte_d10_allN_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d10_allN_nonpos

/-- info: 'delsarte_d10_allN_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d10_allN_ratio

/-- info: 'delsarte_d10_N64_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d10_N64_decomp

/-- info: 'delsarte_d10_N64_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d10_N64_nonpos

/-- info: 'delsarte_d10_N64_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d10_N64_ratio

/-- info: 'delsarte_d16_NR16_N144_decomp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d16_NR16_N144_decomp

/-- info: 'delsarte_d16_NR16_N144_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d16_NR16_N144_nonpos

/-- info: 'delsarte_d16_NR16_N144_ratio' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_d16_NR16_N144_ratio

-- ============================================================================
-- Module 2: SphericalTheoryProof (17 public theorems; closes 27/27 with def closure)
-- ============================================================================
/-- info: 'int_sq_nonneg' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms int_sq_nonneg

/-- info: 'int_sq_pos_of_pos' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms int_sq_pos_of_pos

/-- info: 'int_le_of_mul_le_mul_pos' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms int_le_of_mul_le_mul_pos

/-- info: 'normSqL_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms normSqL_nonneg

/-- info: 'normSqR_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms normSqR_nonneg

/-- info: 'quadForm_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms quadForm_nonneg

/-- info: 'quadForm_expand' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms quadForm_expand

/-- info: 'cauchy_schwarz_list' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms cauchy_schwarz_list

/-- info: 'coneDot_le_mul_sum' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms coneDot_le_mul_sum

/-- info: 'polar_facet_covering_bound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms polar_facet_covering_bound

/-- info: 'centeredSqSum_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms centeredSqSum_nonneg

/-- info: 'centeredSqSum_expand' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms centeredSqSum_expand

/-- info: 'trace_sq_le_dim_mul_frob' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms trace_sq_le_dim_mul_frob

/-- info: 'welch_coherence_bound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms welch_coherence_bound

/-- info: 'delsarte_antipodal_bound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms delsarte_antipodal_bound

/-- info: 'covering_tightening_shrinks_tan_sq' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms covering_tightening_shrinks_tan_sq

/-- info: 'covering_tightening_strict_sharp' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms covering_tightening_strict_sharp
