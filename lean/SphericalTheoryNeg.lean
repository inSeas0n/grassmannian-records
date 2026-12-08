/-
  Negative Soundness Gate for SphericalTheoryProof.lean (MUST FAIL TO COMPILE!).
  Attempts to prove a false weakening of `covering_tightening_shrinks_tan_sq` using `by grind`
  (nonlinear tactic — non-vacuous negative test per solver_patterns.md rule 7).
-/

theorem neg_false_covering_strict_equality (R c_old c_new : Int)
    (hR : 0 < R) (hold : 0 < c_old) (hle : c_old ≤ c_new) :
    (R * R - c_new * c_new) * (c_old * c_old) < (R * R - c_old * c_old) * (c_new * c_new) := by
  grind
