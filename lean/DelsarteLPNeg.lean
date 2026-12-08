/-
  Negative Soundness Gate for DelsarteLPProof.lean (MUST FAIL TO COMPILE!).
  Tests claiming an impossible tighter bound (ratio 63 instead of 64) for d=8 at mu^2=1/5.
-/
def G2_d8 (R t : Int) : Int := 8 * t * t - R * R
def G4_d8 (R t : Int) : Int := 40 * t * t * t * t - 20 * t * t * R * R + R * R * R * R

theorem neg_false_d8_ratio_63 (R : Int) :
    5 * (R * R * R * R) + 15 * (R * R) * G2_d8 R R + 10 * G4_d8 R R
      = 63 * (5 * (R * R * R * R)) := by
  unfold G2_d8 G4_d8; grind
