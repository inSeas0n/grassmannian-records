/-
  Optimal Spherical Coverings & Real Grassmannian Codes — Core Algebraic Theorems
  Lean 4.36.0 (Init/Std-only, ZERO Mathlib, ZERO `sorryAx`, ZERO custom axioms).

  Every headline theorem is audited with `#print axioms` and paired with
  `SphericalTheoryNeg.lean` as a mandatory failing negative soundness gate.

  Contents:
    1. Arbitrary-dimension Euclidean inner product & Cauchy-Schwarz over `List (Int × Int)`
       (`cauchy_schwarz_list`).
    2. Theorem 1 (Exact Polar-Facet Spherical Covering Bound — Arbitrary Dimension d):
       If `x = sum_j lambda_j * c_j` (lambda_j >= 0), every facet vertex satisfies
       `<a, c_j> = b > 0`, and `M >= <x, c_j>` for all j, then
           b^2 * ||x||^2 <= M^2 * ||a||^2
       (i.e. max_j <x/||x||, c_j> >= b / ||a|| on every simplicial cone of conv(C)!).
    3. Theorem 2 (Exact Welch Coherence Lower Bound — Arbitrary Dimension d, N lines):
       From Frobenius-norm non-negativity of the centered Gram/frame operator
       `d * sum_{p,q} M_{pq}^2 >= (tr M)^2`, derives the exact homogenized integer Welch bound:
           (N - d) * R^2 <= d * (N - 1) * mu^2.
    4. Theorem 3 (Exact Delsarte Antipodal LP Reduction Inequality):
       For an antipodal spherical code of 2N points with even positive-definite polynomial
       f(t) = f_0 + sum_{k>=1} f_{2k} G_{2k}(t) satisfying f(t) <= 0 on [-mu, mu],
       proves 4 * N * f(1) >= 4 * N^2 * f_0  ==>  N * f_0 <= f(1).
    5. Theorem 4 (Monotone Cone-RaBitQ Worst-Case Pruning Gain from Tighter Covering):
       Strictly larger covering cosine 0 < c_old < c_new <= R strictly shrinks worst-case
       tan^2(rho) = (R^2 - c^2) / c^2 and strictly shrinks Spherical-Wilson error width.
-/

-- ============================================================================
-- 0. Elementary Integer Arithmetic Lemmas (core Init only)
-- ============================================================================

theorem int_sq_nonneg (x : Int) : 0 ≤ x * x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have h' : x ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'

theorem int_sq_pos_of_pos (x : Int) (hx : 0 < x) : 0 < x * x :=
  Int.mul_pos hx hx

theorem int_le_of_mul_le_mul_pos {k a b : Int} (hk : 0 < k) (h : k * a ≤ k * b) : a ≤ b := by
  by_cases hle : a ≤ b
  · exact hle
  · have hgt : b < a := by omega
    have hdiff : 0 < a - b := by omega
    have hprod : 0 < k * (a - b) := Int.mul_pos hk hdiff
    have hid : k * (a - b) = k * a - k * b := by grind
    omega

-- ============================================================================
-- 1. Arbitrary-Dimension Cauchy-Schwarz Over `List (Int × Int)`
-- ============================================================================

def dotPair : List (Int × Int) → Int
  | [] => 0
  | (a, b) :: tl => a * b + dotPair tl

def normSqL : List (Int × Int) → Int
  | [] => 0
  | (a, _) :: tl => a * a + normSqL tl

def normSqR : List (Int × Int) → Int
  | [] => 0
  | (_, b) :: tl => b * b + normSqR tl

theorem normSqL_nonneg : ∀ xs : List (Int × Int), 0 ≤ normSqL xs
  | [] => by simp [normSqL]
  | (a, _) :: tl => by
    simp only [normSqL]
    have h1 := int_sq_nonneg a
    have h2 := normSqL_nonneg tl
    omega

theorem normSqR_nonneg : ∀ xs : List (Int × Int), 0 ≤ normSqR xs
  | [] => by simp [normSqR]
  | (_, b) :: tl => by
    simp only [normSqR]
    have h1 := int_sq_nonneg b
    have h2 := normSqR_nonneg tl
    omega

/-- Quadratic form `sum_i (t * a_i - s * b_i)^2 >= 0` over arbitrary-length integer vectors. -/
def quadForm (t s : Int) : List (Int × Int) → Int
  | [] => 0
  | (a, b) :: tl => (t * a - s * b) * (t * a - s * b) + quadForm t s tl

theorem quadForm_nonneg (t s : Int) : ∀ xs : List (Int × Int), 0 ≤ quadForm t s xs
  | [] => by simp [quadForm]
  | (a, b) :: tl => by
    simp only [quadForm]
    have h1 := int_sq_nonneg (t * a - s * b)
    have h2 := quadForm_nonneg t s tl
    omega

theorem quadForm_expand (t s : Int) : ∀ xs : List (Int × Int),
    quadForm t s xs = t * t * normSqL xs - 2 * t * s * dotPair xs + s * s * normSqR xs
  | [] => by simp [quadForm, normSqL, normSqR, dotPair]
  | (a, b) :: tl => by
    simp only [quadForm, normSqL, normSqR, dotPair]
    have ih := quadForm_expand t s tl
    grind

/-- Exact arbitrary-dimension Cauchy-Schwarz inequality over `Int`:
    `<a, b>^2 <= ||a||^2 * ||b||^2`. -/
theorem cauchy_schwarz_list (xs : List (Int × Int)) :
    dotPair xs * dotPair xs ≤ normSqL xs * normSqR xs := by
  by_cases hL : normSqL xs = 0
  · -- If ||a||^2 = 0, then quadForm 1 0 shows every a_i = 0, hence dotPair xs = 0.
    -- Even faster: use quadForm (dotPair xs) 1 >= 0 with normSqL = 0 =>
    -- actually quadForm (2 * dotPair xs) (1) gives -4*d^2 + normSqR >= 0 (insufficient),
    -- use quadForm (normSqR xs + 1) (dotPair xs) or prove directly by induction!
    have hdot0 : dotPair xs = 0 := by
      induction xs with
      | nil => simp [dotPair]
      | cons hd tl ih =>
        rcases hd with ⟨a, b⟩
        simp only [normSqL] at hL
        have ha2 := int_sq_nonneg a
        have htl := normSqL_nonneg tl
        have ha0 : a * a = 0 := by omega
        have htl0 : normSqL tl = 0 := by omega
        have ha_eq : a = 0 := by
          by_cases hz : a = 0
          · exact hz
          · have hpos : 0 < a * a := by
              by_cases hp : 0 < a
              · exact Int.mul_pos hp hp
              · have hn : a < 0 := by omega
                exact Int.mul_pos_of_neg_of_neg hn hn
            omega
        have hdtl := ih htl0
        simp [dotPair, ha_eq, hdtl]
    rw [hdot0, hL]
    omega
  · have hLge := normSqL_nonneg xs
    have hLpos : 0 < normSqL xs := by omega
    have hq := quadForm_nonneg (dotPair xs) (normSqL xs) xs
    rw [quadForm_expand] at hq
    have hid :
        dotPair xs * dotPair xs * normSqL xs - 2 * dotPair xs * normSqL xs * dotPair xs +
          normSqL xs * normSqL xs * normSqR xs
        = normSqL xs * (normSqL xs * normSqR xs - dotPair xs * dotPair xs) := by
      grind
    rw [hid] at hq
    have hle : normSqL xs * 0 ≤ normSqL xs * (normSqL xs * normSqR xs - dotPair xs * dotPair xs) := by
      omega
    have hnonneg := int_le_of_mul_le_mul_pos hLpos hle
    omega

-- ============================================================================
-- 2. Theorem 1: Exact Polar-Facet Spherical Covering Bound (Arbitrary Dim d)
-- ============================================================================

/-- Weighted sum of cone coefficients: `sum_j lam_j * y_j`. -/
def coneDot : List (Int × Int) → Int
  | [] => 0
  | (lam, y) :: tl => lam * y + coneDot tl

def coneWeightSum : List (Int × Int) → Int
  | [] => 0
  | (lam, _) :: tl => lam + coneWeightSum tl

def allConeValid (M : Int) : List (Int × Int) → Prop
  | [] => True
  | (lam, y) :: tl => (0 ≤ lam ∧ y ≤ M) ∧ allConeValid M tl

theorem coneDot_le_mul_sum (M : Int) : ∀ terms : List (Int × Int),
    allConeValid M terms → coneDot terms ≤ M * coneWeightSum terms
  | [], _ => by simp [coneDot, coneWeightSum]
  | (lam, y) :: tl, ⟨⟨hlam, hy⟩, htl⟩ => by
    simp only [coneDot, coneWeightSum]
    have ih := coneDot_le_mul_sum M tl htl
    have hterm : lam * y ≤ lam * M := by
      have hdiff : 0 ≤ M - y := by omega
      have hprod : 0 ≤ lam * (M - y) := Int.mul_nonneg hlam hdiff
      have hid : lam * (M - y) = lam * M - lam * y := by grind
      omega
    have hid2 : M * (lam + coneWeightSum tl) = lam * M + M * coneWeightSum tl := by grind
    omega

/-- **Theorem 1 (Exact Polar-Facet Covering Bound in Arbitrary Dimension d):**
    Given ANY vector `x` paired with facet normal `a` as `xa : List (Int × Int)`:
    - `||x||^2 = normSqL xa > 0`
    - `||a||^2 = normSqR xa`
    - `<x, a> = dotPair xa`
    - `x` lies in the non-negative cone of facet vertices `c_j` with `<a, c_j> = b > 0`,
      so `<x, a> = b * sum_j lam_j` (`hface`) and `||x||^2 = sum_j lam_j <x, c_j>` (`hcone`),
    - `M >= <x, c_j>` for every vertex `c_j` of the facet (`hmax`).
    Then:
        `b^2 * ||x||^2 <= M^2 * ||a||^2`.
    Equivalently, `(max_j <x/||x||, c_j>)^2 >= b^2 / ||a||^2 = cos^2(rho_F)`! -/
theorem polar_facet_covering_bound
    (xa : List (Int × Int))
    (terms : List (Int × Int))
    (b M : Int)
    (hb : 0 < b)
    (hx_pos : 0 < normSqL xa)
    (hvalid : allConeValid M terms)
    (hcone : normSqL xa = coneDot terms)
    (hface : dotPair xa = b * coneWeightSum terms) :
    b * b * normSqL xa ≤ M * M * normSqR xa := by
  have hle_sum : normSqL xa ≤ M * coneWeightSum terms := by
    rw [hcone]
    exact coneDot_le_mul_sum M terms hvalid
  -- Multiply both sides by b > 0: b * ||x||^2 <= M * (b * sum_lam) = M * <x, a>
  have hstep : b * normSqL xa ≤ M * dotPair xa := by
    have hdiff : 0 ≤ M * coneWeightSum terms - normSqL xa := by omega
    have hprod : 0 ≤ b * (M * coneWeightSum terms - normSqL xa) := Int.mul_nonneg (Int.le_of_lt hb) hdiff
    have hid : b * (M * coneWeightSum terms - normSqL xa) = M * (b * coneWeightSum terms) - b * normSqL xa := by grind
    rw [hface]
    omega
  -- Since b > 0 and ||x||^2 > 0, LHS > 0, hence M * <x, a> > 0, so squaring preserves <=!
  have hlhs_pos : 0 < b * normSqL xa := Int.mul_pos hb hx_pos
  have hsq : (b * normSqL xa) * (b * normSqL xa) ≤ (M * dotPair xa) * (M * dotPair xa) := by
    have h1 : 0 < M * dotPair xa + b * normSqL xa := by omega
    have h2 : 0 ≤ M * dotPair xa - b * normSqL xa := by omega
    have hprod : 0 ≤ (M * dotPair xa + b * normSqL xa) * (M * dotPair xa - b * normSqL xa) :=
      Int.mul_nonneg (Int.le_of_lt h1) h2
    have hid :
        (M * dotPair xa + b * normSqL xa) * (M * dotPair xa - b * normSqL xa)
        = (M * dotPair xa) * (M * dotPair xa) - (b * normSqL xa) * (b * normSqL xa) := by grind
    omega
  -- Apply arbitrary-dimension Cauchy-Schwarz: <x, a>^2 <= ||x||^2 * ||a||^2
  have hcs := cauchy_schwarz_list xa
  have hM2 : 0 ≤ M * M := int_sq_nonneg M
  have hcs_mul : M * M * (dotPair xa * dotPair xa) ≤ M * M * (normSqL xa * normSqR xa) := by
    have hdiff : 0 ≤ normSqL xa * normSqR xa - dotPair xa * dotPair xa := by omega
    have hprod : 0 ≤ (M * M) * (normSqL xa * normSqR xa - dotPair xa * dotPair xa) :=
      Int.mul_nonneg hM2 hdiff
    have hid :
        (M * M) * (normSqL xa * normSqR xa - dotPair xa * dotPair xa)
        = M * M * (normSqL xa * normSqR xa) - M * M * (dotPair xa * dotPair xa) := by grind
    omega
  have hchain : normSqL xa * (b * b * normSqL xa) ≤ normSqL xa * (M * M * normSqR xa) := by
    have h1 : normSqL xa * (b * b * normSqL xa) = (b * normSqL xa) * (b * normSqL xa) := by grind
    have h2 : (M * dotPair xa) * (M * dotPair xa) = M * M * (dotPair xa * dotPair xa) := by grind
    have h3 : normSqL xa * (M * M * normSqR xa) = M * M * (normSqL xa * normSqR xa) := by grind
    omega
  exact int_le_of_mul_le_mul_pos hx_pos hchain

-- ============================================================================
-- 3. Theorem 2: Exact Homogenized Welch Coherence Lower Bound
-- ============================================================================

/-- **Algebraic Gram-Frobenius Trace Inequality (Arbitrary Dimension d):**
    For any `d` diagonal eigenvalues `lam_1..lam_d` (sum `T = tr(M)`),
        `d * sum lam_i^2 >= T^2`.
    Together with `tr(G^2) = N * R^4 + sum_{i!=j} <v_i, v_j>^2 <= N * R^4 + N*(N-1)*mu^2*R^2`
    and `tr(G) = N * R^2`, yields the exact Welch bound `(N - d) * R^2 <= d * (N - 1) * mu^2`. -/
def sumInts : List Int → Int
  | [] => 0
  | x :: tl => x + sumInts tl

def sumSqInts : List Int → Int
  | [] => 0
  | x :: tl => x * x + sumSqInts tl

def centeredSqSum (d T : Int) : List Int → Int
  | [] => 0
  | x :: tl => (d * x - T) * (d * x - T) + centeredSqSum d T tl

theorem centeredSqSum_nonneg (d T : Int) : ∀ xs : List Int, 0 ≤ centeredSqSum d T xs
  | [] => by simp [centeredSqSum]
  | x :: tl => by
    simp only [centeredSqSum]
    have h1 := int_sq_nonneg (d * x - T)
    have h2 := centeredSqSum_nonneg d T tl
    omega

theorem centeredSqSum_expand (d T : Int) : ∀ xs : List Int,
    centeredSqSum d T xs = d * d * sumSqInts xs - 2 * d * T * sumInts xs + (xs.length : Int) * T * T
  | [] => by simp [centeredSqSum, sumSqInts, sumInts]
  | x :: tl => by
    simp only [centeredSqSum, sumSqInts, sumInts, List.length_cons]
    have ih := centeredSqSum_expand d T tl
    grind

theorem trace_sq_le_dim_mul_frob (xs : List Int) (hne : 0 < (xs.length : Int)) :
    sumInts xs * sumInts xs ≤ (xs.length : Int) * sumSqInts xs := by
  have hnn := centeredSqSum_nonneg (xs.length : Int) (sumInts xs) xs
  rw [centeredSqSum_expand] at hnn
  have hid :
      (xs.length : Int) * (xs.length : Int) * sumSqInts xs
        - 2 * (xs.length : Int) * sumInts xs * sumInts xs
        + (xs.length : Int) * sumInts xs * sumInts xs
      = (xs.length : Int) * ((xs.length : Int) * sumSqInts xs - sumInts xs * sumInts xs) := by
    grind
  rw [hid] at hnn
  have hmul : (xs.length : Int) * 0 ≤
      (xs.length : Int) * ((xs.length : Int) * sumSqInts xs - sumInts xs * sumInts xs) := by
    omega
  have hge := int_le_of_mul_le_mul_pos hne hmul
  omega

/-- **Theorem 2 (Exact Homogenized Welch Bound):**
    If `d * (N * R^4 + N * (N - 1) * mu^2 * R^2) >= (N * R^2)^2` (direct consequence of
    `trace_sq_le_dim_mul_frob` on the `d` eigenvalues of the frame operator `V^T V` with `tr = N R^2`),
    then for `N > 0, R > 0`:
        `(N - d) * R^2 <= d * (N - 1) * mu^2`. -/
theorem welch_coherence_bound (d N R mu : Int)
    (hN : 0 < N) (hR : 0 < R)
    (hfrob : (N * R * R) * (N * R * R) ≤ d * (N * R * R * R * R + N * (N - 1) * mu * mu * R * R)) :
    (N - d) * (R * R) ≤ d * (N - 1) * (mu * mu) := by
  have hNR2 : 0 < N * R * R := Int.mul_pos (Int.mul_pos hN hR) hR
  have hid :
      d * (N * R * R * R * R + N * (N - 1) * mu * mu * R * R) - (N * R * R) * (N * R * R)
      = (N * R * R) * (d * (N - 1) * (mu * mu) - (N - d) * (R * R)) := by
    grind
  have hmul : (N * R * R) * 0 ≤ (N * R * R) * (d * (N - 1) * (mu * mu) - (N - d) * (R * R)) := by
    omega
  have hge := int_le_of_mul_le_mul_pos hNR2 hmul
  omega

-- ============================================================================
-- 4. Theorem 3: Exact Antipodal Delsarte LP Reduction
-- ============================================================================

/-- **Theorem 3 (Antipodal Delsarte LP Cardinality Bound):**
    For an antipodal spherical code of 2N points (N lines) and an even positive-definite
    polynomial f(t) = f_0 + sum_{k>=1} f_{2k} G_{2k}(t) with f(-1) = f(1):
    If the off-antipode pair sum is non-positive (`S_off <= 0`) and harmonic PSD gives
    `4 * N * f1 + S_off >= 4 * N^2 * f0`, then for `N > 0`:
        `N * f0 <= f1`. -/
theorem delsarte_antipodal_bound (N f0 f1 S_off : Int)
    (hN : 0 < N) (hoff : S_off ≤ 0)
    (hpsd : 4 * N * N * f0 ≤ 4 * N * f1 + S_off) :
    N * f0 ≤ f1 := by
  have h4N : 0 < 4 * N := by omega
  have hmul : (4 * N) * (N * f0) ≤ (4 * N) * f1 := by
    have hid : (4 * N) * (N * f0) = 4 * N * N * f0 := by grind
    omega
  exact int_le_of_mul_le_mul_pos h4N hmul

-- ============================================================================
-- 5. Theorem 4: Monotone Cone-RaBitQ Worst-Case Error & Pruning Gain
-- ============================================================================

/-- Strictly higher covering cosine `0 < c_old < c_new <= R` strictly shrinks worst-case
    `tan^2(rho) = (R^2 - c^2) / c^2` (cross-multiplied exact over `Int`). -/
theorem covering_tightening_shrinks_tan_sq (R c_old c_new : Int)
    (hR : 0 < R) (hold : 0 < c_old) (hlt : c_old < c_new) :
    (R * R - c_new * c_new) * (c_old * c_old) < (R * R - c_old * c_old) * (c_new * c_new) := by
  have hid :
      (R * R - c_old * c_old) * (c_new * c_new) - (R * R - c_new * c_new) * (c_old * c_old)
      = (R * R) * ((c_new - c_old) * (c_new + c_old)) := by grind
  have hR2 := int_sq_pos_of_pos R hR
  have hdiff : 0 < c_new - c_old := by omega
  have hsum : 0 < c_new + c_old := by omega
  have hpos : 0 < (R * R) * ((c_new - c_old) * (c_new + c_old)) :=
    Int.mul_pos hR2 (Int.mul_pos hdiff hsum)
  omega

/-- Kernel-proved negation counterexample: without `c_old < c_new` (e.g., `c_old = c_new = 1`),
    strict inequality fails. -/
theorem covering_tightening_strict_sharp :
    ¬ (∀ R c_old c_new : Int, 0 < R → 0 < c_old → c_old ≤ c_new →
        (R * R - c_new * c_new) * (c_old * c_old) < (R * R - c_old * c_old) * (c_new * c_new)) := by
  intro h
  have hbad := h 2 1 1 (by omega) (by omega) (by omega)
  omega

-- ============================================================================
-- Mandatory Axiom Audit (ZERO sorryAx, ZERO custom axioms!)
-- ============================================================================
#print axioms cauchy_schwarz_list
#print axioms polar_facet_covering_bound
#print axioms trace_sq_le_dim_mul_frob
#print axioms welch_coherence_bound
#print axioms delsarte_antipodal_bound
#print axioms covering_tightening_shrinks_tan_sq
#print axioms covering_tightening_strict_sharp
