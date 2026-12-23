import GrassmannianRecords

/-!
# The Theorems of Grassmannian Records, Restated, and Their Axioms (`Challenge.lean`)

`lake build` builds this file. Structured after the Palomar / minimal-import `Challenge.lean`
convention (Pure `Init`-only Lean 4.36.0, `0` Mathlib):
- Each definitional `example` shows by `rfl` how every polynomial, projector, and witness
  predicate used by the main theorems unfolds into primitive Lean `Init` types (`Nat`, `Int`,
  `Bool`, `List`).
- Each theorem `example` restates all 46 audited headline theorems with their full unabbreviated
  types:
  - 26 constructive Delsarte–Levenshtein LP upper-bound certificates (`GrassmannianRecords.Constructive.*`)
    covering the universal arbitrary-dimension `(d, N)` 2nd-level polynomial bound, universal
    reduced `d = 8` and `d = 10` families, concrete `d = 8` (`N = 56, 60, 64, 67, 68, 72, 76, 80`)
    and `d = 10` (`N = 64`) sharpenings of Cohn's MIT table, degree-6 `E_8` (`N = 120`) exact
    optimality, and `NR_16` (`d = 16, N = 144`) exact optimality.
  - 10 constructive exact-rational projector soundness and witness theorems
    (`SubspaceCert_Gr4_8_N34`) certifying the MIT-merged `Gr(4, 8), N = 34` packing strictly
    above Cohn's prior table floor (`d_c^2 > 2058627429064 / 10^12`).
  - 10 constructive exact-rational projector soundness and witness theorems
    (`Gr4_11_N56`, `v3.1.0`) certifying the `Gr(4, 11), N = 56` world-record packing strictly
    above B. Meadows' live MIT table floor (`d_c^2 > 2591475389104 / 10^12 > 2.5914751274`,
    strictly within `{propext}`).
- Every `#guard_msgs` block fails the build unless every audited theorem depends strictly on a
  subset of `{propext, Quot.sound}` (`0 Classical.choice`, `0 sorryAx`, `0 Lean.ofReduceBool`,
  `0 Lean.trustCompiler`, `0` custom axioms).
-/

namespace GrassmannianRecords.Challenge

/-! ## Definitions (Definitional Unfolding Checks) -/

example (d R t : Int) :
    G2_gen d R t = d * t * t - R * R := rfl

example (d R t : Int) :
    G4_gen d R t =
      (d + 2) * (d + 4) * (t * t * t * t) - 6 * (d + 2) * (t * t) * (R * R) + 3 * (R * R * R * R) :=
  rfl

example (R t : Int) : G2_d8 R t = 8 * t * t - R * R := rfl

example (R t : Int) :
    G4_d8 R t = 40 * t * t * t * t - 20 * t * t * R * R + R * R * R * R := rfl

example (R t : Int) :
    G6_d8 R t =
      896 * t * t * t * t * t * t - 840 * t * t * t * t * R * R
        + 180 * t * t * R * R * R * R - 5 * R * R * R * R * R * R := rfl

example (R t : Int) : G2_d10 R t = 10 * t * t - R * R := rfl

example (R t : Int) :
    G4_d10 R t = 56 * t * t * t * t - 24 * t * t * R * R + R * R * R * R := rfl

example (R t : Int) : G2_d16 R t = 16 * t * t - R * R := rfl

example (R t : Int) :
    G4_d16 R t = 120 * t * t * t * t - 36 * t * t * R * R + R * R * R * R := rfl

example : certScale = 1000000000 := rfl
example : certP = 1941372570936 := rfl
example : certQ = 1000000000000 := rfl
example : numOff = 28 := rfl
example : cohnFloorNum = 10292779801 := rfl
example : cohnFloorQ = 5000000000 := rfl

example (a b : Nat) (as bs : List Nat) :
    dotNat (a :: as) (b :: bs) = a * b + dotNat as bs := rfl

example : sumNat [] = 0 := rfl

example (a : Nat) (as : List Nat) :
    sumNat (a :: as) = a + sumNat as := rfl

example (di dj : Int) (a b : Nat) (as bs : List Nat) :
    dotOffInt di dj (a :: as) (b :: bs) = ((a : Int) - di) * ((b : Int) - dj) + dotOffInt di dj as bs :=
  rfl

example (p q : ShiftedProj) :
    projOverlapInt p q =
      (dotNat p.diag q.diag : Int) + 2 * dotOffInt (p.det : Int) (q.det : Int) p.off q.off := rfl

example (p q : ShiftedProj) :
    checkPairNat p q =
      Nat.blt
        (certQ * (dotNat p.diag q.diag + 2 * (dotNat p.off q.off + numOff * (p.det * q.det))))
        (certP * (p.det * q.det) + 2 * certQ * (q.det * p.offSum + p.det * q.offSum)) := rfl

example (p : ShiftedProj) : checkOneNatPair p [] = true := rfl

example (p q : ShiftedProj) (rest : List ShiftedProj) :
    checkOneNatPair p (q :: rest) = (checkPairNat p q && checkOneNatPair p rest) := rfl

example : checkAllNatPairs [] = true := rfl

example (p : ShiftedProj) (rest : List ShiftedProj) :
    checkAllNatPairs (p :: rest) = (checkOneNatPair p rest && checkAllNatPairs rest) := rfl

example : checkAllValid [] [] = true := rfl

example (W : List (List Int)) (ws : List (List (List Int))) (p : ShiftedProj) (ps : List ShiftedProj) :
    checkAllValid (W :: ws) (p :: ps) = (checkFrameProjValid W p && checkAllValid ws ps) := rfl

/-! ## Part I: Universal Arbitrary-Dimension `(d, N)` 2nd-Level Delsarte–Levenshtein LP Bounds (6 Theorems) -/

example (d R : Int) :
    G2_gen d R R = (d - 1) * (R * R) :=
  GrassmannianRecords.Constructive.G2_gen_norm d R

example (d R : Int) :
    G4_gen d R R = (d - 1) * (d + 1) * (R * R * R * R) :=
  GrassmannianRecords.Constructive.G4_gen_norm d R

example (d N R t : Int) :
    (d - 1) * (d + 4) * (R * R * R * R)
      + (3 * N + d * d - 4) * (R * R) * G2_gen d R t
      + (N - d) * G4_gen d R t
      = (d + 4) * (t * t) * ((d + 2) * (N - d) * (t * t) - (3 * N - d * (d + 2)) * (R * R)) :=
  GrassmannianRecords.Constructive.delsarte_lev2_gen_decomp d N R t

example (d N : Int) (hd : 2 ≤ d) (hN : d ≤ N) :
    0 < (d - 1) * (d + 4) ∧ 0 < 3 * N + d * d - 4 ∧ 0 ≤ N - d :=
  GrassmannianRecords.Constructive.delsarte_lev2_gen_coeffs_pos d N hd hN

example (d N R t : Int) (hd : 0 ≤ d)
    (h : (d + 2) * (N - d) * (t * t) ≤ (3 * N - d * (d + 2)) * (R * R)) :
    (d - 1) * (d + 4) * (R * R * R * R)
      + (3 * N + d * d - 4) * (R * R) * G2_gen d R t
      + (N - d) * G4_gen d R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_lev2_gen_nonpos d N R t hd h

example (d N R : Int) :
    (d - 1) * (d + 4) * (R * R * R * R)
      + (3 * N + d * d - 4) * (R * R) * G2_gen d R R
      + (N - d) * G4_gen d R R
      = N * ((d - 1) * (d + 4) * (R * R * R * R)) :=
  GrassmannianRecords.Constructive.delsarte_lev2_gen_ratio d N R

/-! ## Part II: Concrete `d = 8`, `d = 10`, and `d = 16` Delsarte–Levenshtein LP Specializations (20 Theorems) -/

example (N R t : Int) :
    28 * (R * R * R * R) + (N + 20) * (R * R) * G2_d8 R t + (N - 8) * G4_d8 R t
      = 4 * (t * t) * (10 * (N - 8) * (t * t) - (3 * N - 80) * (R * R)) :=
  GrassmannianRecords.Constructive.delsarte_d8_allN_decomp N R t

example (N R t : Int) (h : 10 * (N - 8) * (t * t) ≤ (3 * N - 80) * (R * R)) :
    28 * (R * R * R * R) + (N + 20) * (R * R) * G2_d8 R t + (N - 8) * G4_d8 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d8_allN_nonpos N R t h

example (N R : Int) :
    28 * (R * R * R * R) + (N + 20) * (R * R) * G2_d8 R R + (N - 8) * G4_d8 R R
      = N * (28 * (R * R * R * R)) :=
  GrassmannianRecords.Constructive.delsarte_d8_allN_ratio N R

example (R t : Int) (h : 60 * (t * t) ≤ 11 * (R * R)) :
    7 * (R * R * R * R) + 19 * (R * R) * G2_d8 R t + 12 * G4_d8 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d8_N56_nonpos R t h

example (R t : Int) (h : 26 * (t * t) ≤ 5 * (R * R)) :
    7 * (R * R * R * R) + 20 * (R * R) * G2_d8 R t + 13 * G4_d8 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d8_N60_nonpos R t h

example (R t : Int) (h : 5 * (t * t) ≤ R * R) :
    5 * (R * R * R * R) + 15 * (R * R) * G2_d8 R t + 10 * G4_d8 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d8_N64_nonpos R t h

example (R t : Int) (h : 590 * (t * t) ≤ 121 * (R * R)) :
    28 * (R * R * R * R) + 87 * (R * R) * G2_d8 R t + 59 * G4_d8 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d8_N67_nonpos R t h

example (R t : Int) (h : 150 * (t * t) ≤ 31 * (R * R)) :
    7 * (R * R * R * R) + 22 * (R * R) * G2_d8 R t + 15 * G4_d8 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d8_N68_nonpos R t h

example (R t : Int) (h : 80 * (t * t) ≤ 17 * (R * R)) :
    7 * (R * R * R * R) + 23 * (R * R) * G2_d8 R t + 16 * G4_d8 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d8_N72_nonpos R t h

example (R t : Int) (h : 170 * (t * t) ≤ 37 * (R * R)) :
    7 * (R * R * R * R) + 24 * (R * R) * G2_d8 R t + 17 * G4_d8 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d8_N76_nonpos R t h

example (R t : Int) (h : 9 * (t * t) ≤ 2 * (R * R)) :
    7 * (R * R * R * R) + 25 * (R * R) * G2_d8 R t + 18 * G4_d8 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d8_N80_nonpos R t h

example (R t : Int) (h : 4 * (t * t) ≤ R * R) :
    28 * (R * R * R * R * R * R) + 80 * (R * R * R * R) * G2_d8 R t
      + 77 * (R * R) * G4_d8 R t + 5 * G6_d8 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d8_E8_N120_nonpos R t h

example (R : Int) :
    28 * (R * R * R * R * R * R) + 80 * (R * R * R * R) * G2_d8 R R
      + 77 * (R * R) * G4_d8 R R + 5 * G6_d8 R R
      = 120 * (28 * (R * R * R * R * R * R)) :=
  GrassmannianRecords.Constructive.delsarte_d8_E8_N120_ratio R

example (N R t : Int) :
    42 * (R * R * R * R) + (N + 32) * (R * R) * G2_d10 R t + (N - 10) * G4_d10 R t
      = 14 * (t * t) * (4 * (N - 10) * (t * t) - (N - 40) * (R * R)) :=
  GrassmannianRecords.Constructive.delsarte_d10_allN_decomp N R t

example (N R t : Int) (h : 4 * (N - 10) * (t * t) ≤ (N - 40) * (R * R)) :
    42 * (R * R * R * R) + (N + 32) * (R * R) * G2_d10 R t + (N - 10) * G4_d10 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d10_allN_nonpos N R t h

example (N R : Int) :
    42 * (R * R * R * R) + (N + 32) * (R * R) * G2_d10 R R + (N - 10) * G4_d10 R R
      = N * (42 * (R * R * R * R)) :=
  GrassmannianRecords.Constructive.delsarte_d10_allN_ratio N R

example (R t : Int) (h : 9 * (t * t) ≤ R * R) :
    7 * (R * R * R * R) + 16 * (R * R) * G2_d10 R t + 9 * G4_d10 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d10_N64_nonpos R t h

example (R : Int) :
    7 * (R * R * R * R) + 16 * (R * R) * G2_d10 R R + 9 * G4_d10 R R
      = 64 * (7 * (R * R * R * R)) :=
  GrassmannianRecords.Constructive.delsarte_d10_N64_ratio R

example (R t : Int) (h : 16 * (t * t) ≤ R * R) :
    25 * (R * R * R * R) + 57 * (R * R) * G2_d16 R t + 32 * G4_d16 R t ≤ 0 :=
  GrassmannianRecords.Constructive.delsarte_d16_NR16_N144_nonpos R t h

example (R : Int) :
    25 * (R * R * R * R) + 57 * (R * R) * G2_d16 R R + 32 * G4_d16 R R
      = 144 * (25 * (R * R * R * R)) :=
  GrassmannianRecords.Constructive.delsarte_d16_NR16_N144_ratio R

/-! ## Part III: Live MIT-Merged `Gr(4, 8), N = 34` Exact-Rational Projector Certificate (10 Theorems) -/

example (di dj : Nat) (xs ys : List Nat) (hlen : xs.length = ys.length) :
    dotOffInt (di : Int) (dj : Int) xs ys + ((dj * sumNat xs + di * sumNat ys : Nat) : Int)
      = ((dotNat xs ys + xs.length * (di * dj) : Nat) : Int) :=
  dotOffInt_shift di dj xs ys hlen

example (p q : ShiftedProj)
    (hLenP : p.off.length = numOff) (hLenQ : q.off.length = numOff)
    (hSumP : sumNat p.off = p.offSum) (hSumQ : sumNat q.off = q.offSum)
    (hPair : checkPairNat p q = true) :
    (certQ : Int) * projOverlapInt p q < (certP : Int) * (p.det : Int) * (q.det : Int) :=
  nat_shift_proj_sound p q hLenP hLenQ hSumP hSumQ hPair

example (ws : List (List (List Int))) (ps : List ShiftedProj) (h : checkAllValid ws ps = true) :
    ws.length = ps.length ∧
    ∀ (i : Nat) (hi : i < ws.length) (hpi : i < ps.length), checkFrameProjValid ws[i] ps[i] = true :=
  checkAllValid_sound ws ps h

example (W : List (List Int)) (p : ShiftedProj) (h : checkFrameProjValid W p = true) :
    p.off.length = numOff ∧ sumNat p.off = p.offSum :=
  checkFrameProjValid_meta W p h

example (p : ShiftedProj) (ps : List ShiftedProj) (h : checkOneNatPair p ps = true) :
    ∀ (j : Nat) (hj : j < ps.length), checkPairNat p ps[j] = true :=
  checkOneNatPair_sound p ps h

example (ps : List ShiftedProj) (h : checkAllNatPairs ps = true) :
    ∀ (i j : Nat) (hij : i < j) (hj : j < ps.length), checkPairNat ps[i] ps[j] = true :=
  checkAllNatPairs_sound ps h

example : witnessFrames.length = 34 :=
  witness_count

example :
    ∀ (i : Nat) (_hi : i < witnessFrames.length) (_hpi : i < witnessProjs.length),
      checkFrameProjValid witnessFrames[i] witnessProjs[i] = true :=
  witness_all_valid_projectors

example :
    ∀ (i j : Nat) (hij : i < j) (hj : j < witnessProjs.length),
      (certQ : Int) * projOverlapInt witnessProjs[i] witnessProjs[j]
      < (certP : Int) * (witnessProjs[i].det : Int) * (witnessProjs[j].det : Int) :=
  witness_chordal_bound

example : cohnFloorNum * certQ < (4 * certQ - certP) * cohnFloorQ :=
  bound_beats_cohn_table

/-! ## Part IV: `v3.1.0` `Gr(4, 11), N = 56` Exact-Rational Projector Certificate (10 Theorems) -/

example : Gr4_11_N56.certScale = 1000000000 := rfl
example : Gr4_11_N56.certP = 1408524610896 := rfl
example : Gr4_11_N56.certQ = 1000000000000 := rfl
example : Gr4_11_N56.numOff = 55 := rfl
example : Gr4_11_N56.cohnFloorNum = 1036590051 := rfl
example : Gr4_11_N56.cohnFloorQ = 400000000 := rfl

example (di dj : Nat) (xs ys : List Nat) (hlen : xs.length = ys.length) :
    Gr4_11_N56.dotOffInt (di : Int) (dj : Int) xs ys
        + ((dj * Gr4_11_N56.sumNat xs + di * Gr4_11_N56.sumNat ys : Nat) : Int)
      = ((Gr4_11_N56.dotNat xs ys + xs.length * (di * dj) : Nat) : Int) :=
  Gr4_11_N56.dotOffInt_shift di dj xs ys hlen

example (p q : Gr4_11_N56.ShiftedProj)
    (hLenP : p.off.length = Gr4_11_N56.numOff) (hLenQ : q.off.length = Gr4_11_N56.numOff)
    (hSumP : Gr4_11_N56.sumNat p.off = p.offSum) (hSumQ : Gr4_11_N56.sumNat q.off = q.offSum)
    (hPair : Gr4_11_N56.checkPairNat p q = true) :
    (Gr4_11_N56.certQ : Int) * Gr4_11_N56.projOverlapInt p q
      < (Gr4_11_N56.certP : Int) * (p.det : Int) * (q.det : Int) :=
  Gr4_11_N56.nat_shift_proj_sound p q hLenP hLenQ hSumP hSumQ hPair

example (ws : List (List (List Int))) (ps : List Gr4_11_N56.ShiftedProj)
    (h : Gr4_11_N56.checkAllValid ws ps = true) :
    ws.length = ps.length ∧
    ∀ (i : Nat) (hi : i < ws.length) (hpi : i < ps.length),
      Gr4_11_N56.checkFrameProjValid ws[i] ps[i] = true :=
  Gr4_11_N56.checkAllValid_sound ws ps h

example (W : List (List Int)) (p : Gr4_11_N56.ShiftedProj)
    (h : Gr4_11_N56.checkFrameProjValid W p = true) :
    p.off.length = Gr4_11_N56.numOff ∧ Gr4_11_N56.sumNat p.off = p.offSum :=
  Gr4_11_N56.checkFrameProjValid_meta W p h

example (p : Gr4_11_N56.ShiftedProj) (ps : List Gr4_11_N56.ShiftedProj)
    (h : Gr4_11_N56.checkOneNatPair p ps = true) :
    ∀ (j : Nat) (hj : j < ps.length), Gr4_11_N56.checkPairNat p ps[j] = true :=
  Gr4_11_N56.checkOneNatPair_sound p ps h

example (ps : List Gr4_11_N56.ShiftedProj) (h : Gr4_11_N56.checkAllNatPairs ps = true) :
    ∀ (i j : Nat) (hij : i < j) (hj : j < ps.length),
      Gr4_11_N56.checkPairNat (ps[i]'(Nat.lt_trans hij hj)) ps[j] = true :=
  Gr4_11_N56.checkAllNatPairs_sound ps h

example : Gr4_11_N56.witnessFrames.length = 56 :=
  Gr4_11_N56.witness_count

example :
    ∀ (i : Nat) (_hi : i < Gr4_11_N56.witnessFrames.length) (_hpi : i < Gr4_11_N56.witnessProjs.length),
      Gr4_11_N56.checkFrameProjValid Gr4_11_N56.witnessFrames[i] Gr4_11_N56.witnessProjs[i] = true :=
  Gr4_11_N56.witness_all_valid_projectors

example :
    ∀ (i j : Nat) (hij : i < j) (hj : j < Gr4_11_N56.witnessProjs.length),
      (Gr4_11_N56.certQ : Int) * Gr4_11_N56.projOverlapInt
        (Gr4_11_N56.witnessProjs[i]'(Nat.lt_trans hij hj)) Gr4_11_N56.witnessProjs[j]
      < (Gr4_11_N56.certP : Int)
        * ((Gr4_11_N56.witnessProjs[i]'(Nat.lt_trans hij hj)).det : Int)
        * (Gr4_11_N56.witnessProjs[j].det : Int) :=
  Gr4_11_N56.witness_chordal_bound

example :
    Gr4_11_N56.cohnFloorNum * Gr4_11_N56.certQ
      < (4 * Gr4_11_N56.certQ - Gr4_11_N56.certP) * Gr4_11_N56.cohnFloorQ :=
  Gr4_11_N56.bound_beats_cohn_table

/-! ## Strict Constructive Axiom Pinning (`⊆ {propext, Quot.sound}`, `0 Classical.choice`, `0 sorryAx`) -/

/-- info: 'GrassmannianRecords.Constructive.G2_gen_norm' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.G2_gen_norm

/-- info: 'GrassmannianRecords.Constructive.G4_gen_norm' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.G4_gen_norm

/-- info: 'GrassmannianRecords.Constructive.delsarte_lev2_gen_decomp' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_lev2_gen_decomp

/-- info: 'GrassmannianRecords.Constructive.delsarte_lev2_gen_coeffs_pos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_lev2_gen_coeffs_pos

/-- info: 'GrassmannianRecords.Constructive.delsarte_lev2_gen_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_lev2_gen_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_lev2_gen_ratio' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_lev2_gen_ratio

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_allN_decomp' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_allN_decomp

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_allN_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_allN_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_allN_ratio' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_allN_ratio

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_N56_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_N56_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_N60_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_N60_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_N64_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_N64_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_N67_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_N67_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_N68_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_N68_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_N72_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_N72_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_N76_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_N76_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_N80_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_N80_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_E8_N120_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_E8_N120_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d8_E8_N120_ratio' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d8_E8_N120_ratio

/-- info: 'GrassmannianRecords.Constructive.delsarte_d10_allN_decomp' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d10_allN_decomp

/-- info: 'GrassmannianRecords.Constructive.delsarte_d10_allN_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d10_allN_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d10_allN_ratio' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d10_allN_ratio

/-- info: 'GrassmannianRecords.Constructive.delsarte_d10_N64_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d10_N64_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d10_N64_ratio' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d10_N64_ratio

/-- info: 'GrassmannianRecords.Constructive.delsarte_d16_NR16_N144_nonpos' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d16_NR16_N144_nonpos

/-- info: 'GrassmannianRecords.Constructive.delsarte_d16_NR16_N144_ratio' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms GrassmannianRecords.Constructive.delsarte_d16_NR16_N144_ratio

/-- info: 'dotOffInt_shift' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms dotOffInt_shift

/-- info: 'nat_shift_proj_sound' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms nat_shift_proj_sound

/-- info: 'checkAllValid_sound' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms checkAllValid_sound

/-- info: 'checkFrameProjValid_meta' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms checkFrameProjValid_meta

/-- info: 'checkOneNatPair_sound' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms checkOneNatPair_sound

/-- info: 'checkAllNatPairs_sound' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms checkAllNatPairs_sound

/-- info: 'witness_count' does not depend on any axioms -/
#guard_msgs (whitespace := lax) in
#print axioms witness_count

/-- info: 'witness_all_valid_projectors' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms witness_all_valid_projectors

/-- info: 'witness_chordal_bound' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms witness_chordal_bound

/-- info: 'bound_beats_cohn_table' does not depend on any axioms -/
#guard_msgs (whitespace := lax) in
#print axioms bound_beats_cohn_table

/-- info: 'Gr4_11_N56.dotOffInt_shift' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms Gr4_11_N56.dotOffInt_shift

/-- info: 'Gr4_11_N56.nat_shift_proj_sound' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms Gr4_11_N56.nat_shift_proj_sound

/-- info: 'Gr4_11_N56.checkAllValid_sound' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms Gr4_11_N56.checkAllValid_sound

/-- info: 'Gr4_11_N56.checkFrameProjValid_meta' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms Gr4_11_N56.checkFrameProjValid_meta

/-- info: 'Gr4_11_N56.checkOneNatPair_sound' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms Gr4_11_N56.checkOneNatPair_sound

/-- info: 'Gr4_11_N56.checkAllNatPairs_sound' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms Gr4_11_N56.checkAllNatPairs_sound

/-- info: 'Gr4_11_N56.witness_count' does not depend on any axioms -/
#guard_msgs (whitespace := lax) in
#print axioms Gr4_11_N56.witness_count

/-- info: 'Gr4_11_N56.witness_all_valid_projectors' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms Gr4_11_N56.witness_all_valid_projectors

/-- info: 'Gr4_11_N56.witness_chordal_bound' depends on axioms: [propext] -/
#guard_msgs (whitespace := lax) in
#print axioms Gr4_11_N56.witness_chordal_bound

/-- info: 'Gr4_11_N56.bound_beats_cohn_table' does not depend on any axioms -/
#guard_msgs (whitespace := lax) in
#print axioms Gr4_11_N56.bound_beats_cohn_table

end GrassmannianRecords.Challenge
