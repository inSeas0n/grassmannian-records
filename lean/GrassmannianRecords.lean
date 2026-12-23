import DelsarteLPProof
import SubspaceCert_Gr4_8_N34
import SubspaceCert_Gr4_11_N56

/-!
# Grassmannian Records Umbrella Module (`GrassmannianRecords`)

Pure-`Init` Lean 4.36.0 umbrella module (`0` Mathlib, `0 sorry`, `0 native_decide`)
aggregating:
1. `DelsarteLPProof`: homogenized arbitrary-dimension `(d, N)` 2nd-level and degree-6
   Delsarte–Levenshtein LP upper-bound certificates (`d = 8, 10, 16`, sharpening Cohn's
   MIT Grassmannian table bounds and certifying exact `E_8` `N = 120` and `NR_16` `N = 144`
   optimality).
2. `SubspaceCert_Gr4_8_N34`: MIT-merged exact-rational `Gr(4, 8)`, `N = 34` shifted
   pure-`Nat` projector witness certifying `d_c^2(P_i, P_j) > 2058627429064 / 10^12`
   strictly above Cohn's prior table floor (`100%` constructive, `0 Classical.choice`).
3. `SubspaceCert_Gr4_11_N56` (`Gr4_11_N56`): v3.1.0 exact-rational `Gr(4, 11)`, `N = 56`
   shifted pure-`Nat` projector witness certifying `d_c^2(P_i, P_j) > 2591475389104 / 10^12`
   strictly above Meadows' live MIT table floor (`2.5914751274`, `0 Classical.choice`).

Because `lean/DelsarteLPProof.lean` is frozen untouched and its original `grind` tactic
proofs introduce `Classical.choice` in Lean 4.36.0, `GrassmannianRecords.Constructive`
provides purely constructive (`<= {propext, Quot.sound}`, `0 Classical.choice`) proofs
of the exact same Delsarte–Levenshtein LP theorem statements over `DelsarteLPProof`'s
definitions (`G2_gen`, `G4_gen`, `G2_d8`, `G4_d8`, `G6_d8`, `G2_d10`, `G4_d10`,
`G2_d16`, `G4_d16`).
-/

namespace GrassmannianRecords.Constructive

private theorem int_sq_nonneg (x : Int) : 0 ≤ x * x :=
  if hp : 0 ≤ x then
    Int.mul_nonneg hp hp
  else
    Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

private theorem nonpos_of_scaled_t2 (k A B R t : Int) (hk : 0 ≤ k)
    (h : A * (t * t) ≤ B * (R * R)) :
    k * (t * t) * (A * (t * t) - B * (R * R)) ≤ 0 :=
  Int.mul_nonpos_of_nonneg_of_nonpos (Int.mul_nonneg hk (int_sq_nonneg t)) (by omega)

private theorem pow4_eq (x : Int) : x * x * x * x = (x * x) * (x * x) := by
  rw [Int.mul_assoc (x * x) x x]

private theorem pow6_eq (x : Int) :
    x * x * x * x * x * x = (x * x) * (x * x) * (x * x) := by
  rw [Int.mul_assoc (x * x) x x, Int.mul_assoc ((x * x) * (x * x)) x x]

-- ============================================================================
-- PART I: Universal Arbitrary-Dimension (d, N) 2nd-Level Delsarte-Levenshtein
-- ============================================================================

theorem G2_gen_norm (d R : Int) :
    G2_gen d R R = (d - 1) * (R * R) := by
  unfold G2_gen
  rw [Int.sub_mul, Int.one_mul, Int.mul_assoc]

theorem G4_gen_norm (d R : Int) :
    G4_gen d R R = (d - 1) * (d + 1) * (R * R * R * R) := by
  unfold G4_gen
  rw [Int.mul_assoc (6 * (d + 2)) (R * R) (R * R), ← pow4_eq R]
  have hcoef : (d + 2) * (d + 4) - 6 * (d + 2) + 3 = (d - 1) * (d + 1) := by
    have h1 : (d + 2) * (d + 4) = d * d + 6 * d + 8 := by
      rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm d 4]
      omega
    have h2 : 6 * (d + 2) = 6 * d + 12 := by rw [Int.mul_add]; omega
    have h3 : (d - 1) * (d + 1) = d * d - 1 := by
      rw [Int.sub_mul, Int.mul_add, Int.mul_one, Int.one_mul]
      omega
    omega
  rw [← Int.sub_mul, ← Int.add_mul, hcoef]

private theorem lev2_coeff_a2 (d N : Int) :
    (d - 1) * (d + 4) - (3 * N + d * d - 4) + 3 * (N - d) = 0 := by
  have h1 : (d - 1) * (d + 4) = d * d + 3 * d - 4 := by
    rw [Int.sub_mul, Int.mul_add, Int.mul_comm d 4, Int.one_mul]
    omega
  have h2 : 3 * (N - d) = 3 * N - 3 * d := by rw [Int.mul_sub]
  omega

private theorem lev2_coeff_ab (d N : Int) :
    (3 * N + d * d - 4) * d - 6 * (d + 2) * (N - d)
      = -((d + 4) * (3 * N - d * (d + 2))) := by
  have h1 : (3 * N + d * d - 4) * d = 3 * (N * d) + d * d * d - 4 * d := by
    rw [Int.sub_mul, Int.add_mul, Int.mul_assoc 3 N d]
  have h2 : 6 * (d + 2) * (N - d) = 6 * (N * d) - 6 * (d * d) + 12 * N - 12 * d := by
    have h2a : 6 * (d + 2) = 6 * d + 12 := by rw [Int.mul_add]; omega
    rw [h2a, Int.add_mul, Int.mul_sub, Int.mul_sub, Int.mul_assoc 6 d N, Int.mul_comm d N,
      Int.mul_assoc 6 d d]
    omega
  have h3 : (d + 4) * (3 * N - d * (d + 2))
      = 3 * (N * d) - d * d * d + 12 * N - 6 * (d * d) - 8 * d := by
    have h3a : d * (d + 2) = d * d + 2 * d := by
      rw [Int.mul_add, Int.mul_comm d 2]
    rw [h3a, Int.add_mul, Int.mul_sub, Int.mul_sub, Int.mul_add, Int.mul_add]
    have hm1 : d * (3 * N) = 3 * (N * d) := by
      rw [Int.mul_comm d (3 * N), Int.mul_assoc]
    have hm2 : d * (d * d) = d * d * d := (Int.mul_assoc d d d).symm
    have hm3 : d * (2 * d) = 2 * (d * d) := by
      rw [← Int.mul_assoc, Int.mul_comm d 2, Int.mul_assoc]
    have hm4 : 4 * (3 * N) = 12 * N := by rw [← Int.mul_assoc]; rfl
    have hm5 : 4 * (2 * d) = 8 * d := by rw [← Int.mul_assoc]; rfl
    rw [hm1, hm2, hm3, hm4, hm5]
    omega
  omega

theorem delsarte_lev2_gen_decomp (d N R t : Int) :
    (d - 1) * (d + 4) * (R * R * R * R)
      + (3 * N + d * d - 4) * (R * R) * G2_gen d R t
      + (N - d) * G4_gen d R t
      = (d + 4) * (t * t) * ((d + 2) * (N - d) * (t * t) - (3 * N - d * (d + 2)) * (R * R)) := by
  unfold G2_gen G4_gen
  rw [pow4_eq R, pow4_eq t, Int.mul_assoc d t t]
  generalize R * R = a
  generalize t * t = b
  have hL1 : (3 * N + d * d - 4) * a * (d * b - a)
      = (3 * N + d * d - 4) * d * (a * b) - (3 * N + d * d - 4) * (a * a) := by
    rw [Int.mul_sub]
    have t1 : (3 * N + d * d - 4) * a * (d * b) = (3 * N + d * d - 4) * d * (a * b) := by
      rw [Int.mul_assoc (3 * N + d * d - 4) a (d * b),
        ← Int.mul_assoc a d b, Int.mul_comm a d, Int.mul_assoc d a b,
        ← Int.mul_assoc (3 * N + d * d - 4) d (a * b)]
    have t2 : (3 * N + d * d - 4) * a * a = (3 * N + d * d - 4) * (a * a) :=
      Int.mul_assoc _ _ _
    rw [t1, t2]
  have hL2 : (N - d) * ((d + 2) * (d + 4) * (b * b) - 6 * (d + 2) * b * a + 3 * (a * a))
      = (N - d) * ((d + 2) * (d + 4)) * (b * b)
        - 6 * (d + 2) * (N - d) * (a * b)
        + 3 * (N - d) * (a * a) := by
    rw [Int.mul_add, Int.mul_sub]
    have t1 : (N - d) * ((d + 2) * (d + 4) * (b * b))
        = (N - d) * ((d + 2) * (d + 4)) * (b * b) := (Int.mul_assoc _ _ _).symm
    have t2 : (N - d) * (6 * (d + 2) * b * a) = 6 * (d + 2) * (N - d) * (a * b) := by
      rw [Int.mul_assoc (6 * (d + 2)) b a, Int.mul_comm b a,
        ← Int.mul_assoc (N - d) (6 * (d + 2)) (a * b),
        Int.mul_comm (N - d) (6 * (d + 2))]
    have t3 : (N - d) * (3 * (a * a)) = 3 * (N - d) * (a * a) := by
      rw [← Int.mul_assoc, Int.mul_comm (N - d) 3]
    rw [t1, t2, t3]
  have hR : (d + 4) * b * ((d + 2) * (N - d) * b - (3 * N - d * (d + 2)) * a)
      = (N - d) * ((d + 2) * (d + 4)) * (b * b)
        - (d + 4) * (3 * N - d * (d + 2)) * (a * b) := by
    rw [Int.mul_sub]
    have t1 : (d + 4) * b * ((d + 2) * (N - d) * b)
        = (N - d) * ((d + 2) * (d + 4)) * (b * b) := by
      rw [Int.mul_assoc (d + 4) b ((d + 2) * (N - d) * b),
        ← Int.mul_assoc b ((d + 2) * (N - d)) b,
        Int.mul_comm b ((d + 2) * (N - d)),
        Int.mul_assoc ((d + 2) * (N - d)) b b,
        ← Int.mul_assoc (d + 4) ((d + 2) * (N - d)) (b * b)]
      have hc : (d + 4) * ((d + 2) * (N - d)) = (N - d) * ((d + 2) * (d + 4)) := by
        rw [Int.mul_comm (d + 4) ((d + 2) * (N - d)),
          Int.mul_assoc (d + 2) (N - d) (d + 4),
          Int.mul_comm (N - d) (d + 4),
          ← Int.mul_assoc (d + 2) (d + 4) (N - d),
          Int.mul_comm ((d + 2) * (d + 4)) (N - d)]
      rw [hc]
    have t2 : (d + 4) * b * ((3 * N - d * (d + 2)) * a)
        = (d + 4) * (3 * N - d * (d + 2)) * (a * b) := by
      rw [Int.mul_assoc (d + 4) b ((3 * N - d * (d + 2)) * a),
        ← Int.mul_assoc b (3 * N - d * (d + 2)) a,
        Int.mul_comm b (3 * N - d * (d + 2)),
        Int.mul_assoc (3 * N - d * (d + 2)) b a,
        Int.mul_comm b a,
        ← Int.mul_assoc (d + 4) (3 * N - d * (d + 2)) (a * b)]
    rw [t1, t2]
  rw [hL1, hL2, hR]
  have ha2 : ((d - 1) * (d + 4) - (3 * N + d * d - 4) + 3 * (N - d)) * (a * a) = 0 := by
    rw [lev2_coeff_a2 d N, Int.zero_mul]
  rw [Int.add_mul, Int.sub_mul] at ha2
  have hab : ((3 * N + d * d - 4) * d - 6 * (d + 2) * (N - d)) * (a * b)
      = -((d + 4) * (3 * N - d * (d + 2))) * (a * b) := by
    rw [lev2_coeff_ab d N]
  rw [Int.sub_mul, Int.neg_mul] at hab
  omega

theorem delsarte_lev2_gen_coeffs_pos (d N : Int) (hd : 2 ≤ d) (hN : d ≤ N) :
    0 < (d - 1) * (d + 4) ∧ 0 < 3 * N + d * d - 4 ∧ 0 ≤ N - d := by
  have h1 : 0 < (d - 1) * (d + 4) := Int.mul_pos (by omega) (by omega)
  have hd2 : 4 ≤ d * d := by
    have hnn : 0 ≤ (d - 2) * (d + 2) := Int.mul_nonneg (by omega) (by omega)
    have hid : (d - 2) * (d + 2) = d * d - 4 := by
      rw [Int.sub_mul, Int.mul_add, Int.mul_comm d 2, Int.mul_add]
      omega
    omega
  exact ⟨h1, by omega, by omega⟩

theorem delsarte_lev2_gen_nonpos (d N R t : Int) (hd : 0 ≤ d)
    (h : (d + 2) * (N - d) * (t * t) ≤ (3 * N - d * (d + 2)) * (R * R)) :
    (d - 1) * (d + 4) * (R * R * R * R)
      + (3 * N + d * d - 4) * (R * R) * G2_gen d R t
      + (N - d) * G4_gen d R t ≤ 0 := by
  rw [delsarte_lev2_gen_decomp]
  have ht2 : 0 ≤ t * t := int_sq_nonneg t
  have hfac : 0 ≤ (d + 4) * (t * t) := Int.mul_nonneg (by omega) ht2
  exact Int.mul_nonpos_of_nonneg_of_nonpos hfac (by omega)

theorem delsarte_lev2_gen_ratio (d N R : Int) :
    (d - 1) * (d + 4) * (R * R * R * R)
      + (3 * N + d * d - 4) * (R * R) * G2_gen d R R
      + (N - d) * G4_gen d R R
      = N * ((d - 1) * (d + 4) * (R * R * R * R)) := by
  rw [delsarte_lev2_gen_decomp d N R R, pow4_eq R]
  generalize R * R = a
  have hr : (d + 4) * a * ((d + 2) * (N - d) * a - (3 * N - d * (d + 2)) * a)
      = (d + 4) * ((d + 2) * (N - d) - (3 * N - d * (d + 2))) * (a * a) := by
    rw [← Int.sub_mul, Int.mul_assoc (d + 4) a, Int.mul_comm a ((_ - _) * a),
      Int.mul_assoc (_ - _) a a, ← Int.mul_assoc (d + 4)]
  rw [hr, ← Int.mul_assoc N ((d - 1) * (d + 4)) (a * a)]
  have hcoef : (d + 4) * ((d + 2) * (N - d) - (3 * N - d * (d + 2)))
      = N * ((d - 1) * (d + 4)) := by
    have h1 : (d + 2) * (N - d) = N * d + 2 * N - d * d - 2 * d := by
      rw [Int.add_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm d N]
      omega
    have h2 : d * (d + 2) = d * d + 2 * d := by rw [Int.mul_add, Int.mul_comm d 2]
    have h3 : (d + 2) * (N - d) - (3 * N - d * (d + 2)) = (d - 1) * N := by
      rw [Int.sub_mul, Int.one_mul, Int.mul_comm d N]
      omega
    rw [h3, Int.mul_comm (d + 4) ((d - 1) * N), Int.mul_assoc (d - 1) N (d + 4),
      Int.mul_comm N (d + 4), ← Int.mul_assoc (d - 1) (d + 4) N,
      Int.mul_comm ((d - 1) * (d + 4)) N]
  rw [hcoef]

-- ============================================================================
-- PART II: Concrete Reduced-Form Specializations (d = 8, 10, 16)
-- ============================================================================

theorem delsarte_d8_allN_decomp (N R t : Int) :
    28 * (R * R * R * R) + (N + 20) * (R * R) * G2_d8 R t + (N - 8) * G4_d8 R t
      = 4 * (t * t) * (10 * (N - 8) * (t * t) - (3 * N - 80) * (R * R)) := by
  have hgen := delsarte_lev2_gen_decomp 8 N R t
  unfold G2_gen G4_gen at hgen
  unfold G2_d8 G4_d8
  rw [pow4_eq R, Int.mul_assoc 8 t t] at hgen ⊢
  rw [pow4_eq t] at hgen
  rw [Int.mul_assoc 40 t t, Int.mul_assoc (40 * (t * t)) t t, Int.mul_assoc 40 (t * t) (t * t),
    Int.mul_assoc 20 t t, Int.mul_assoc (20 * (t * t)) R R]
  revert hgen
  generalize R * R = a
  generalize t * t = b
  intro hgen
  have hscale :
      3 * (28 * (a * a) + (N + 20) * a * (8 * b - a)
          + (N - 8) * (40 * (b * b) - 20 * b * a + a * a))
      = (8 - 1) * (8 + 4) * (a * a)
          + (3 * N + 8 * 8 - 4) * a * (8 * b - a)
          + (N - 8) * ((8 + 2) * (8 + 4) * (b * b) - 6 * (8 + 2) * b * a + 3 * (a * a)) := by
    have hL : 3 * ((N + 20) * a * (8 * b - a)) = (3 * N + 8 * 8 - 4) * a * (8 * b - a) := by
      rw [← Int.mul_assoc 3 ((N + 20) * a), ← Int.mul_assoc 3 (N + 20) a]
      have hc : 3 * (N + 20) = 3 * N + 8 * 8 - 4 := by rw [Int.mul_add]; omega
      rw [hc]
    have hG4 : 3 * ((N - 8) * (40 * (b * b) - 20 * b * a + a * a))
        = (N - 8) * ((8 + 2) * (8 + 4) * (b * b) - 6 * (8 + 2) * b * a + 3 * (a * a)) := by
      rw [← Int.mul_assoc 3 (N - 8), Int.mul_comm 3 (N - 8), Int.mul_assoc (N - 8) 3]
      congr 1
      rw [Int.mul_add, Int.mul_sub, ← Int.mul_assoc 3 40, ← Int.mul_assoc 3 (20 * b),
        ← Int.mul_assoc 3 20 b]
      rfl
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc 3 28 (a * a), hL, hG4]
    rfl
  have hR : 3 * (4 * b * (10 * (N - 8) * b - (3 * N - 80) * a))
      = (8 + 4) * b * ((8 + 2) * (N - 8) * b - (3 * N - 8 * (8 + 2)) * a) := by
    rw [← Int.mul_assoc 3 (4 * b), ← Int.mul_assoc 3 4 b]
    rfl
  omega

theorem delsarte_d8_allN_nonpos (N R t : Int)
    (h : 10 * (N - 8) * (t * t) ≤ (3 * N - 80) * (R * R)) :
    28 * (R * R * R * R) + (N + 20) * (R * R) * G2_d8 R t + (N - 8) * G4_d8 R t ≤ 0 := by
  rw [delsarte_d8_allN_decomp]
  exact nonpos_of_scaled_t2 4 (10 * (N - 8)) (3 * N - 80) R t (by omega) h

theorem delsarte_d8_allN_ratio (N R : Int) :
    28 * (R * R * R * R) + (N + 20) * (R * R) * G2_d8 R R + (N - 8) * G4_d8 R R
      = N * (28 * (R * R * R * R)) := by
  rw [delsarte_d8_allN_decomp N R R, pow4_eq R]
  generalize R * R = a
  have h1 : 4 * a * (10 * (N - 8) * a - (3 * N - 80) * a)
      = 4 * (10 * (N - 8) - (3 * N - 80)) * (a * a) := by
    rw [← Int.sub_mul, Int.mul_assoc 4 a, Int.mul_comm a ((_ - _) * a),
      Int.mul_assoc (_ - _) a a, ← Int.mul_assoc 4]
  have h2 : 4 * (10 * (N - 8) - (3 * N - 80)) = 28 * N := by
    rw [Int.mul_sub]; omega
  rw [h1, h2, ← Int.mul_assoc N 28 (a * a), Int.mul_comm N 28]

theorem delsarte_d8_N56_nonpos (R t : Int) (h : 60 * (t * t) ≤ 11 * (R * R)) :
    7 * (R * R * R * R) + 19 * (R * R) * G2_d8 R t + 12 * G4_d8 R t ≤ 0 := by
  have hall := delsarte_d8_allN_nonpos 56 R t (by omega)
  have hmul : 4 * (7 * (R * R * R * R) + 19 * (R * R) * G2_d8 R t + 12 * G4_d8 R t)
      = 28 * (R * R * R * R) + (56 + 20) * (R * R) * G2_d8 R t + (56 - 8) * G4_d8 R t := by
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc 4 7, ← Int.mul_assoc 4 (19 * (R * R)),
      ← Int.mul_assoc 4 19 (R * R), ← Int.mul_assoc 4 12]
    rfl
  omega

theorem delsarte_d8_N60_nonpos (R t : Int) (h : 26 * (t * t) ≤ 5 * (R * R)) :
    7 * (R * R * R * R) + 20 * (R * R) * G2_d8 R t + 13 * G4_d8 R t ≤ 0 := by
  have hall := delsarte_d8_allN_nonpos 60 R t (by omega)
  have hmul : 4 * (7 * (R * R * R * R) + 20 * (R * R) * G2_d8 R t + 13 * G4_d8 R t)
      = 28 * (R * R * R * R) + (60 + 20) * (R * R) * G2_d8 R t + (60 - 8) * G4_d8 R t := by
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc 4 7, ← Int.mul_assoc 4 (20 * (R * R)),
      ← Int.mul_assoc 4 20 (R * R), ← Int.mul_assoc 4 13]
    rfl
  omega

theorem delsarte_d8_N64_nonpos (R t : Int) (h : 5 * (t * t) ≤ R * R) :
    5 * (R * R * R * R) + 15 * (R * R) * G2_d8 R t + 10 * G4_d8 R t ≤ 0 := by
  have hall := delsarte_d8_allN_nonpos 64 R t (by omega)
  have hmul : 28 * (5 * (R * R * R * R) + 15 * (R * R) * G2_d8 R t + 10 * G4_d8 R t)
      = 5 * (28 * (R * R * R * R) + (64 + 20) * (R * R) * G2_d8 R t + (64 - 8) * G4_d8 R t) := by
    rw [Int.mul_add, Int.mul_add, Int.mul_add, Int.mul_add,
      ← Int.mul_assoc 28 5, ← Int.mul_assoc 28 (15 * (R * R)), ← Int.mul_assoc 28 15 (R * R),
      ← Int.mul_assoc 28 10, ← Int.mul_assoc 5 28, ← Int.mul_assoc 5 ((64 + 20) * (R * R)),
      ← Int.mul_assoc 5 (64 + 20) (R * R), ← Int.mul_assoc 5 (64 - 8)]
    rfl
  omega

theorem delsarte_d8_N67_nonpos (R t : Int) (h : 590 * (t * t) ≤ 121 * (R * R)) :
    28 * (R * R * R * R) + 87 * (R * R) * G2_d8 R t + 59 * G4_d8 R t ≤ 0 :=
  delsarte_d8_allN_nonpos 67 R t (by omega)

theorem delsarte_d8_N68_nonpos (R t : Int) (h : 150 * (t * t) ≤ 31 * (R * R)) :
    7 * (R * R * R * R) + 22 * (R * R) * G2_d8 R t + 15 * G4_d8 R t ≤ 0 := by
  have hall := delsarte_d8_allN_nonpos 68 R t (by omega)
  have hmul : 4 * (7 * (R * R * R * R) + 22 * (R * R) * G2_d8 R t + 15 * G4_d8 R t)
      = 28 * (R * R * R * R) + (68 + 20) * (R * R) * G2_d8 R t + (68 - 8) * G4_d8 R t := by
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc 4 7, ← Int.mul_assoc 4 (22 * (R * R)),
      ← Int.mul_assoc 4 22 (R * R), ← Int.mul_assoc 4 15]
    rfl
  omega

theorem delsarte_d8_N72_nonpos (R t : Int) (h : 80 * (t * t) ≤ 17 * (R * R)) :
    7 * (R * R * R * R) + 23 * (R * R) * G2_d8 R t + 16 * G4_d8 R t ≤ 0 := by
  have hall := delsarte_d8_allN_nonpos 72 R t (by omega)
  have hmul : 4 * (7 * (R * R * R * R) + 23 * (R * R) * G2_d8 R t + 16 * G4_d8 R t)
      = 28 * (R * R * R * R) + (72 + 20) * (R * R) * G2_d8 R t + (72 - 8) * G4_d8 R t := by
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc 4 7, ← Int.mul_assoc 4 (23 * (R * R)),
      ← Int.mul_assoc 4 23 (R * R), ← Int.mul_assoc 4 16]
    rfl
  omega

theorem delsarte_d8_N76_nonpos (R t : Int) (h : 170 * (t * t) ≤ 37 * (R * R)) :
    7 * (R * R * R * R) + 24 * (R * R) * G2_d8 R t + 17 * G4_d8 R t ≤ 0 := by
  have hall := delsarte_d8_allN_nonpos 76 R t (by omega)
  have hmul : 4 * (7 * (R * R * R * R) + 24 * (R * R) * G2_d8 R t + 17 * G4_d8 R t)
      = 28 * (R * R * R * R) + (76 + 20) * (R * R) * G2_d8 R t + (76 - 8) * G4_d8 R t := by
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc 4 7, ← Int.mul_assoc 4 (24 * (R * R)),
      ← Int.mul_assoc 4 24 (R * R), ← Int.mul_assoc 4 17]
    rfl
  omega

theorem delsarte_d8_N80_nonpos (R t : Int) (h : 9 * (t * t) ≤ 2 * (R * R)) :
    7 * (R * R * R * R) + 25 * (R * R) * G2_d8 R t + 18 * G4_d8 R t ≤ 0 := by
  have hall := delsarte_d8_allN_nonpos 80 R t (by omega)
  have hmul : 4 * (7 * (R * R * R * R) + 25 * (R * R) * G2_d8 R t + 18 * G4_d8 R t)
      = 28 * (R * R * R * R) + (80 + 20) * (R * R) * G2_d8 R t + (80 - 8) * G4_d8 R t := by
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc 4 7, ← Int.mul_assoc 4 (25 * (R * R)),
      ← Int.mul_assoc 4 25 (R * R), ← Int.mul_assoc 4 18]
    rfl
  omega

-- (8, 1, 120) (E_8 Root System): Degree-6 exact optimality (mu^2 >= 1/4, D <= 3/4)
private theorem delsarte_d8_E8_N120_decomp_c (R t : Int) :
    28 * (R * R * R * R * R * R) + 80 * (R * R * R * R) * G2_d8 R t
      + 77 * (R * R) * G4_d8 R t + 5 * G6_d8 R t
      = 1120 * (t * t * t * t) * (4 * (t * t) - R * R) := by
  unfold G2_d8 G4_d8 G6_d8
  rw [pow6_eq R, pow4_eq R, pow4_eq t]
  have hb8 : 8 * t * t = 8 * (t * t) := Int.mul_assoc 8 t t
  have hb40 : 40 * t * t * t * t = 40 * ((t * t) * (t * t)) := by
    rw [Int.mul_assoc 40 t t, Int.mul_assoc (40 * (t * t)) t t, Int.mul_assoc 40 (t * t) (t * t)]
  have hb20 : 20 * t * t * R * R = 20 * ((R * R) * (t * t)) := by
    rw [Int.mul_assoc 20 t t, Int.mul_assoc (20 * (t * t)) R R,
      Int.mul_assoc 20 (t * t) (R * R), Int.mul_comm (t * t) (R * R)]
  have hb896 : 896 * t * t * t * t * t * t = 896 * ((t * t) * (t * t) * (t * t)) := by
    rw [Int.mul_assoc 896 t t, Int.mul_assoc (896 * (t * t)) t t,
      Int.mul_assoc (896 * (t * t) * (t * t)) t t, Int.mul_assoc 896 (t * t) (t * t),
      Int.mul_assoc 896 ((t * t) * (t * t)) (t * t)]
  have hb840 : 840 * t * t * t * t * R * R = 840 * ((R * R) * ((t * t) * (t * t))) := by
    rw [Int.mul_assoc 840 t t, Int.mul_assoc (840 * (t * t)) t t,
      Int.mul_assoc (840 * (t * t) * (t * t)) R R, Int.mul_assoc 840 (t * t) (t * t),
      Int.mul_assoc 840 ((t * t) * (t * t)) (R * R), Int.mul_comm ((t * t) * (t * t)) (R * R)]
  have hb180 : 180 * t * t * R * R * R * R = 180 * ((R * R) * (R * R) * (t * t)) := by
    rw [Int.mul_assoc 180 t t, Int.mul_assoc (180 * (t * t)) R R,
      Int.mul_assoc (180 * (t * t) * (R * R)) R R,
      Int.mul_assoc (180 * (t * t)) (R * R) (R * R),
      Int.mul_assoc 180 (t * t) ((R * R) * (R * R)),
      Int.mul_comm (t * t) ((R * R) * (R * R))]
  have hb5 : 5 * R * R * R * R * R * R = 5 * ((R * R) * (R * R) * (R * R)) := by
    rw [Int.mul_assoc 5 R R, Int.mul_assoc (5 * (R * R)) R R,
      Int.mul_assoc (5 * (R * R) * (R * R)) R R, Int.mul_assoc 5 (R * R) (R * R),
      Int.mul_assoc 5 ((R * R) * (R * R)) (R * R)]
  rw [hb8, hb40, hb20, hb896, hb840, hb180, hb5]
  generalize R * R = a
  generalize t * t = b
  have h1 : 80 * (a * a) * (8 * b - a) = 640 * (a * a * b) - 80 * (a * a * a) := by
    rw [Int.mul_sub]
    have t1 : 80 * (a * a) * (8 * b) = 640 * (a * a * b) := by
      rw [Int.mul_assoc 80 (a * a) (8 * b), ← Int.mul_assoc (a * a) 8 b,
        Int.mul_comm (a * a) 8, Int.mul_assoc 8 (a * a) b, ← Int.mul_assoc 80 8 (a * a * b)]
      rfl
    have t2 : 80 * (a * a) * a = 80 * (a * a * a) := Int.mul_assoc 80 (a * a) a
    rw [t1, t2]
  have h2 : 77 * a * (40 * (b * b) - 20 * (a * b) + a * a)
      = 3080 * (a * (b * b)) - 1540 * (a * a * b) + 77 * (a * a * a) := by
    rw [Int.mul_add, Int.mul_sub]
    have t1 : 77 * a * (40 * (b * b)) = 3080 * (a * (b * b)) := by
      rw [Int.mul_assoc 77 a (40 * (b * b)), ← Int.mul_assoc a 40 (b * b),
        Int.mul_comm a 40, Int.mul_assoc 40 a (b * b), ← Int.mul_assoc 77 40 (a * (b * b))]
      rfl
    have t2 : 77 * a * (20 * (a * b)) = 1540 * (a * a * b) := by
      rw [Int.mul_assoc 77 a (20 * (a * b)), ← Int.mul_assoc a 20 (a * b),
        Int.mul_comm a 20, Int.mul_assoc 20 a (a * b), ← Int.mul_assoc a a b,
        ← Int.mul_assoc 77 20 (a * a * b)]
      rfl
    have t3 : 77 * a * (a * a) = 77 * (a * a * a) := by
      rw [Int.mul_assoc 77 a (a * a), Int.mul_assoc a a a]
    rw [t1, t2, t3]
  have h3 : 5 * (896 * (b * b * b) - 840 * (a * (b * b)) + 180 * (a * a * b) - 5 * (a * a * a))
      = 4480 * (b * b * b) - 4200 * (a * (b * b)) + 900 * (a * a * b) - 25 * (a * a * a) := by
    rw [Int.mul_sub, Int.mul_add, Int.mul_sub,
      ← Int.mul_assoc 5 896, ← Int.mul_assoc 5 840, ← Int.mul_assoc 5 180, ← Int.mul_assoc 5 5]
    rfl
  have hR : 1120 * (b * b) * (4 * b - a) = 4480 * (b * b * b) - 1120 * (a * (b * b)) := by
    rw [Int.mul_sub]
    have t1 : 1120 * (b * b) * (4 * b) = 4480 * (b * b * b) := by
      rw [Int.mul_assoc 1120 (b * b) (4 * b), ← Int.mul_assoc (b * b) 4 b,
        Int.mul_comm (b * b) 4, Int.mul_assoc 4 (b * b) b, ← Int.mul_assoc 1120 4 (b * b * b)]
      rfl
    have t2 : 1120 * (b * b) * a = 1120 * (a * (b * b)) := by
      rw [Int.mul_assoc 1120 (b * b) a, Int.mul_comm (b * b) a]
    rw [t1, t2]
  rw [h1, h2, h3, hR]
  omega

theorem delsarte_d8_E8_N120_nonpos (R t : Int) (h : 4 * (t * t) ≤ R * R) :
    28 * (R * R * R * R * R * R) + 80 * (R * R * R * R) * G2_d8 R t
      + 77 * (R * R) * G4_d8 R t + 5 * G6_d8 R t ≤ 0 := by
  rw [delsarte_d8_E8_N120_decomp_c]
  have ht2 : 0 ≤ t * t := int_sq_nonneg t
  have ht4 : 0 ≤ t * t * t * t := by
    rw [pow4_eq t]
    exact Int.mul_nonneg ht2 ht2
  exact Int.mul_nonpos_of_nonneg_of_nonpos (Int.mul_nonneg (by omega) ht4) (by omega)

theorem delsarte_d8_E8_N120_ratio (R : Int) :
    28 * (R * R * R * R * R * R) + 80 * (R * R * R * R) * G2_d8 R R
      + 77 * (R * R) * G4_d8 R R + 5 * G6_d8 R R
      = 120 * (28 * (R * R * R * R * R * R)) := by
  rw [delsarte_d8_E8_N120_decomp_c R R, pow6_eq R, pow4_eq R]
  generalize R * R = a
  have h1 : 4 * a - a = 3 * a := by omega
  rw [h1, Int.mul_assoc 1120 (a * a) (3 * a), ← Int.mul_assoc (a * a) 3 a,
    Int.mul_comm (a * a) 3, Int.mul_assoc 3 (a * a) a, ← Int.mul_assoc 1120 3 (a * a * a),
    ← Int.mul_assoc 120 28 (a * a * a)]
  rfl

-- ----------------------------------------------------------------------------
-- d = 10 family: Universal reduced identity for all N >= 10 (D <= 3N / (4(N-10)))
-- ----------------------------------------------------------------------------

theorem delsarte_d10_allN_decomp (N R t : Int) :
    42 * (R * R * R * R) + (N + 32) * (R * R) * G2_d10 R t + (N - 10) * G4_d10 R t
      = 14 * (t * t) * (4 * (N - 10) * (t * t) - (N - 40) * (R * R)) := by
  have hgen := delsarte_lev2_gen_decomp 10 N R t
  unfold G2_gen G4_gen at hgen
  unfold G2_d10 G4_d10
  rw [pow4_eq R, Int.mul_assoc 10 t t] at hgen ⊢
  rw [pow4_eq t] at hgen
  rw [Int.mul_assoc 56 t t, Int.mul_assoc (56 * (t * t)) t t, Int.mul_assoc 56 (t * t) (t * t),
    Int.mul_assoc 24 t t, Int.mul_assoc (24 * (t * t)) R R]
  revert hgen
  generalize R * R = a
  generalize t * t = b
  intro hgen
  have hscale :
      3 * (42 * (a * a) + (N + 32) * a * (10 * b - a)
          + (N - 10) * (56 * (b * b) - 24 * b * a + a * a))
      = (10 - 1) * (10 + 4) * (a * a)
          + (3 * N + 10 * 10 - 4) * a * (10 * b - a)
          + (N - 10) * ((10 + 2) * (10 + 4) * (b * b) - 6 * (10 + 2) * b * a + 3 * (a * a)) := by
    have hL : 3 * ((N + 32) * a * (10 * b - a)) = (3 * N + 10 * 10 - 4) * a * (10 * b - a) := by
      rw [← Int.mul_assoc 3 ((N + 32) * a), ← Int.mul_assoc 3 (N + 32) a]
      have hc : 3 * (N + 32) = 3 * N + 10 * 10 - 4 := by rw [Int.mul_add]; omega
      rw [hc]
    have hG4 : 3 * ((N - 10) * (56 * (b * b) - 24 * b * a + a * a))
        = (N - 10) * ((10 + 2) * (10 + 4) * (b * b) - 6 * (10 + 2) * b * a + 3 * (a * a)) := by
      rw [← Int.mul_assoc 3 (N - 10), Int.mul_comm 3 (N - 10), Int.mul_assoc (N - 10) 3]
      congr 1
      rw [Int.mul_add, Int.mul_sub, ← Int.mul_assoc 3 56, ← Int.mul_assoc 3 (24 * b),
        ← Int.mul_assoc 3 24 b]
      rfl
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc 3 42 (a * a), hL, hG4]
    rfl
  have hR : 3 * (14 * b * (4 * (N - 10) * b - (N - 40) * a))
      = (10 + 4) * b * ((10 + 2) * (N - 10) * b - (3 * N - 10 * (10 + 2)) * a) := by
    rw [← Int.mul_assoc 3 (14 * b), Int.mul_comm 3 (14 * b), Int.mul_assoc (14 * b) 3]
    congr 1
    rw [Int.mul_sub, ← Int.mul_assoc 3 (4 * (N - 10)) b, ← Int.mul_assoc 3 4 (N - 10),
      ← Int.mul_assoc 3 (N - 40) a]
    have hc : 3 * (N - 40) = 3 * N - 10 * (10 + 2) := by rw [Int.mul_sub]; omega
    rw [hc]
    rfl
  omega

theorem delsarte_d10_allN_nonpos (N R t : Int)
    (h : 4 * (N - 10) * (t * t) ≤ (N - 40) * (R * R)) :
    42 * (R * R * R * R) + (N + 32) * (R * R) * G2_d10 R t + (N - 10) * G4_d10 R t ≤ 0 := by
  rw [delsarte_d10_allN_decomp]
  exact nonpos_of_scaled_t2 14 (4 * (N - 10)) (N - 40) R t (by omega) h

theorem delsarte_d10_allN_ratio (N R : Int) :
    42 * (R * R * R * R) + (N + 32) * (R * R) * G2_d10 R R + (N - 10) * G4_d10 R R
      = N * (42 * (R * R * R * R)) := by
  rw [delsarte_d10_allN_decomp N R R, pow4_eq R]
  generalize R * R = a
  have h1 : 14 * a * (4 * (N - 10) * a - (N - 40) * a)
      = 14 * (4 * (N - 10) - (N - 40)) * (a * a) := by
    rw [← Int.sub_mul, Int.mul_assoc 14 a, Int.mul_comm a ((_ - _) * a),
      Int.mul_assoc (_ - _) a a, ← Int.mul_assoc 14]
  have h2 : 14 * (4 * (N - 10) - (N - 40)) = 42 * N := by
    rw [Int.mul_sub]; omega
  rw [h1, h2, ← Int.mul_assoc N 42 (a * a), Int.mul_comm N 42]

theorem delsarte_d10_N64_nonpos (R t : Int) (h : 9 * (t * t) ≤ R * R) :
    7 * (R * R * R * R) + 16 * (R * R) * G2_d10 R t + 9 * G4_d10 R t ≤ 0 := by
  have hall := delsarte_d10_allN_nonpos 64 R t (by omega)
  have hmul : 6 * (7 * (R * R * R * R) + 16 * (R * R) * G2_d10 R t + 9 * G4_d10 R t)
      = 42 * (R * R * R * R) + (64 + 32) * (R * R) * G2_d10 R t + (64 - 10) * G4_d10 R t := by
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc 6 7, ← Int.mul_assoc 6 (16 * (R * R)),
      ← Int.mul_assoc 6 16 (R * R), ← Int.mul_assoc 6 9]
    rfl
  omega

theorem delsarte_d10_N64_ratio (R : Int) :
    7 * (R * R * R * R) + 16 * (R * R) * G2_d10 R R + 9 * G4_d10 R R
      = 64 * (7 * (R * R * R * R)) := by
  have hall := delsarte_d10_allN_ratio 64 R
  have hmul : 6 * (7 * (R * R * R * R) + 16 * (R * R) * G2_d10 R R + 9 * G4_d10 R R)
      = 42 * (R * R * R * R) + (64 + 32) * (R * R) * G2_d10 R R + (64 - 10) * G4_d10 R R := by
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc 6 7, ← Int.mul_assoc 6 (16 * (R * R)),
      ← Int.mul_assoc 6 16 (R * R), ← Int.mul_assoc 6 9]
    rfl
  have hr : 6 * (64 * (7 * (R * R * R * R))) = 64 * (42 * (R * R * R * R)) := by
    rw [← Int.mul_assoc 6 64, Int.mul_comm 6 64, Int.mul_assoc 64 6, ← Int.mul_assoc 6 7]
    rfl
  omega

-- ----------------------------------------------------------------------------
-- d = 16, N = 144 (NR_16 + Coordinate Frame): Exact Optimality (D <= 15/16)
-- ----------------------------------------------------------------------------

private theorem delsarte_d16_NR16_N144_decomp_c (R t : Int) :
    25 * (R * R * R * R) + 57 * (R * R) * G2_d16 R t + 32 * G4_d16 R t
      = 240 * (t * t) * (16 * (t * t) - R * R) := by
  have hgen := delsarte_lev2_gen_decomp 16 144 R t
  unfold G2_gen G4_gen at hgen
  unfold G2_d16 G4_d16
  rw [pow4_eq R, Int.mul_assoc 16 t t] at hgen ⊢
  rw [pow4_eq t] at hgen
  rw [Int.mul_assoc 120 t t, Int.mul_assoc (120 * (t * t)) t t, Int.mul_assoc 120 (t * t) (t * t),
    Int.mul_assoc 36 t t, Int.mul_assoc (36 * (t * t)) R R]
  revert hgen
  generalize R * R = a
  generalize t * t = b
  intro hgen
  have hscale :
      12 * (25 * (a * a) + 57 * a * (16 * b - a)
          + 32 * (120 * (b * b) - 36 * b * a + a * a))
      = (16 - 1) * (16 + 4) * (a * a)
          + (3 * 144 + 16 * 16 - 4) * a * (16 * b - a)
          + (144 - 16) * ((16 + 2) * (16 + 4) * (b * b) - 6 * (16 + 2) * b * a + 3 * (a * a)) := by
    rw [Int.mul_add, Int.mul_add,
      ← Int.mul_assoc 12 25 (a * a),
      ← Int.mul_assoc 12 (57 * a), ← Int.mul_assoc 12 57 a,
      ← Int.mul_assoc 12 32]
    have hG4 : (12 * 32) * (120 * (b * b) - 36 * b * a + a * a)
        = (144 - 16) * ((16 + 2) * (16 + 4) * (b * b) - 6 * (16 + 2) * b * a + 3 * (a * a)) := by
      have h3 : (12 * 32 : Int) = (144 - 16) * 3 := rfl
      rw [h3, Int.mul_assoc (144 - 16) 3]
      congr 1
      rw [Int.mul_add, Int.mul_sub, ← Int.mul_assoc 3 120, ← Int.mul_assoc 3 (36 * b),
        ← Int.mul_assoc 3 36 b]
      rfl
    rw [hG4]
    rfl
  have hR : 12 * (240 * b * (16 * b - a))
      = (16 + 4) * b * ((16 + 2) * (144 - 16) * b - (3 * 144 - 16 * (16 + 2)) * a) := by
    rw [← Int.mul_assoc 12 (240 * b), ← Int.mul_assoc 12 240 b]
    have hc : (12 * 240 : Int) = (16 + 4) * 144 := rfl
    rw [hc, Int.mul_assoc (16 + 4) 144 b, Int.mul_comm 144 b, ← Int.mul_assoc (16 + 4) b 144,
      Int.mul_assoc ((16 + 4) * b) 144]
    congr 1
    rw [Int.mul_sub, ← Int.mul_assoc 144 16 b]
    rfl
  omega

theorem delsarte_d16_NR16_N144_nonpos (R t : Int) (h : 16 * (t * t) ≤ R * R) :
    25 * (R * R * R * R) + 57 * (R * R) * G2_d16 R t + 32 * G4_d16 R t ≤ 0 := by
  rw [delsarte_d16_NR16_N144_decomp_c]
  have ht2 : 0 ≤ t * t := int_sq_nonneg t
  exact Int.mul_nonpos_of_nonneg_of_nonpos (Int.mul_nonneg (by omega) ht2) (by omega)

theorem delsarte_d16_NR16_N144_ratio (R : Int) :
    25 * (R * R * R * R) + 57 * (R * R) * G2_d16 R R + 32 * G4_d16 R R
      = 144 * (25 * (R * R * R * R)) := by
  rw [delsarte_d16_NR16_N144_decomp_c R R, pow4_eq R]
  generalize R * R = a
  have h1 : 16 * a - a = 15 * a := by omega
  rw [h1, Int.mul_assoc 240 a (15 * a), ← Int.mul_assoc a 15 a, Int.mul_comm a 15,
    Int.mul_assoc 15 a a, ← Int.mul_assoc 240 15 (a * a), ← Int.mul_assoc 144 25 (a * a)]
  rfl

end GrassmannianRecords.Constructive
