/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N56)
  Dimension d = 8, Lines N = 56 (Antipodal Code Size 2N = 112), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7751086506 = 7751086506 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 775184301605 / 1000000000000 = 0.775184301605
  (Actual exact rational witness D = 0.775184301606, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 224815698394
def certQ : Int := 1000000000000
def cohnDNum : Int := 7751086506
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [1977940, 397770756, 133794359, 428471233, -245958710, -80691113, 734619382, 183340135],
  [6126202, 157117630, 111554219, 935746702, -29468897, -146703045, 31322614, -252663771],
  [11491553, -654608253, 471125363, 246698839, -63526514, 10697957, -532150669, -34672129],
  [12986063, 147641702, 589945786, 179912179, 224513731, -134924937, 242267423, 685801874],
  [17683647, 331840142, -673734347, -460412448, 237768441, -124883496, -383991706, 63972390],
  [31713934, -508137842, -30114516, 116963900, -578832618, 597051195, 169852761, 76390011],
  [48488666, 520211674, -100198777, -466829357, 304869900, 630594626, -73073278, -55895238],
  [58130861, -559733750, -86157065, -304667433, 607654225, -278885722, 213322223, 300909244],
  [58497401, 5043111, 313586110, -315703780, 173958547, 422708402, 125931213, -757459475],
  [68682384, 353863313, 306020164, -705237517, 125188873, -281676379, 332724861, -270805317],
  [79815936, 916866186, 302122109, 146707229, 132541740, 72390407, 28373760, 128733367],
  [80818642, 4877686, -76116958, 438676479, 450796466, -597877958, 430450353, 221924983],
  [98091199, -460201552, -300265198, -188170180, 326408137, 702059205, 151006203, -175479827],
  [112120595, 307304826, -580755156, 346678930, 5782425, 619585654, -133384057, -183898771],
  [114856781, 292127724, 178331084, 430418133, 574507189, 480405037, 206106984, -284745447],
  [134700878, -646699399, 498794848, -431974377, -9643769, 278107262, 222713636, -34632118],
  [154647375, -197916080, 528281243, 825656, 542751130, -187437914, 490812353, -295335630],
  [156140906, 46232108, -110796621, -259900956, 389160492, 405463014, 371893267, 662953592],
  [161199507, -625016305, -72963886, 556758928, 447183486, -53978265, 79769815, -242518367],
  [192586879, -102718080, 479610704, -401941998, 564301463, 180767636, -316935462, 330475909],
  [198760103, 350151971, 79026815, 49208364, -341450934, 696387232, -43147720, 475200668],
  [209237942, 267803163, 577718768, -199751549, 34155983, 443734143, 555784329, 62277220],
  [218030454, 42229246, -20764194, -166128850, -441823871, -663904085, 526326432, -98249603],
  [226151958, -107577090, 132710319, -127892334, 136845845, -594462471, -642650962, 343804174],
  [230297315, -263502407, 475708225, -153377430, -760292340, -70862928, -110779231, -179912874],
  [240332523, -214865327, -159335247, -412228229, 116616527, 69761458, 821456586, -86581401],
  [272496242, -446151956, -384959414, 361736752, -101075976, 9091310, 541266506, 379971797],
  [273165362, 194242942, 671030857, 147023631, -16342364, 501643953, -368809070, -166787729],
  [273818121, 393907979, 558908945, 182277874, -217678011, -245002871, 249442836, -504602672],
  [282923820, 645561631, -218980334, -43152830, 145644226, -8970747, -102267132, -649336938],
  [294466328, 234346052, -171089872, -461365360, 142199773, -512323435, 180720019, 548530735],
  [320004584, -120245401, 135360767, -347312314, -509572590, 64062974, 428421412, 544863776],
  [320520895, -6471142, -689848113, 220233867, 262488452, -90921332, 388844513, -380084431],
  [333689022, 292370844, -75399076, -391472888, -559525473, 210039636, 328940672, -422903670],
  [338028811, -369708495, 26285219, -242322663, -293148654, 248166271, -512447059, 528693055],
  [361922395, 272913574, -115501849, -354970214, -439237854, -244672959, -586619084, -241389999],
  [364345914, 328560369, -187941094, 627313253, 228888137, 174710730, 109596243, 485315785],
  [373941100, -435185324, 12463234, 83136783, -235766474, -123422803, 323579952, -698707182],
  [383524967, -49271326, -141045110, -204290194, 806467378, 35586613, -112986042, -352747565],
  [394676698, -12600889, 366784916, 552542637, -428377576, -75577195, -238392388, 397727031],
  [404554350, -424579519, 295219182, 320753585, 227007545, 534616852, 10364401, 358574620],
  [409286798, -193522840, 469080201, -257942747, 143850007, -339901815, -339370429, -507014965],
  [410072138, -26631326, -702492246, -326884186, -222058870, 329481267, 175167158, 205502816],
  [474336198, -349939916, -411319364, 222340533, -614102584, -128787168, -199057103, -24422264],
  [477500296, 48878117, 437961346, 451610491, 516890408, -200968043, -251156089, 56559639],
  [487834426, -280249956, -397978947, -545622132, 40434372, -402882259, 12130232, -251576202],
  [496825152, 427436601, -51953639, -4420352, 203079435, 201720728, -639887278, 276325464],
  [516356952, 550715314, -243915466, 83767517, -499567398, -156847713, 85410585, 286553016],
  [521706974, -138630676, -99645429, 366663246, 68182694, 181360374, -549081732, -474553483],
  [535370631, 156440693, -198128431, 302836877, -1318292, -682239839, -156096122, -260999260],
  [547929778, 335220163, 583790100, -311680180, -167405999, -195150122, -137991374, 253564640],
  [567966210, -294821583, -519188532, 161062025, 345596413, -143635267, -266348842, 289805511],
  [612562391, 101551818, 88853364, 468372978, -287649530, 427884097, 281899662, -204675127],
  [729922446, -477712766, 258931559, 7079476, -343916, -331372494, 175455615, 176961985],
  [737569761, 392437695, 44520762, -75033, 321090534, -126663113, 424431886, -26763739],
  [796068105, -88989181, 92757920, -383848254, 32586492, 416568097, -102412724, -131657737]
]

def dotList : List Int → List Int → Int
  | a :: as, b :: bs => a * b + dotList as bs
  | _, _ => 0

def normSqList (u : List Int) : Int := dotList u u

def checkAllDim (d : Nat) : List (List Int) → Bool
  | [] => true
  | u :: rest => decide (u.length = d) && checkAllDim d rest

def checkAllNormsPos : List (List Int) → Bool
  | [] => true
  | u :: rest => decide (0 < normSqList u) && checkAllNormsPos rest

def checkOneAgainst (u : List Int) : List (List Int) → Bool
  | [] => true
  | v :: rest =>
      let d := dotList u v
      decide (certQ * (d * d) < certP * normSqList u * normSqList v) && checkOneAgainst u rest

def checkAllPairsList : List (List Int) → Bool
  | [] => true
  | u :: rest => checkOneAgainst u rest && checkAllPairsList rest

-- Pure structural induction soundness bridges (ZERO axioms beyond core Init!)
theorem checkAllDim_sound (d : Nat) : ∀ (ws : List (List Int)),
    checkAllDim d ws = true →
    ∀ (i : Nat) (hi : i < ws.length), ws[i].length = d
  | [], _, i, hi => by simp at hi
  | u :: rest, h, 0, _ => by
    simp only [checkAllDim, Bool.and_eq_true] at h
    exact of_decide_eq_true h.1
  | u :: rest, h, i + 1, hi => by
    simp only [checkAllDim, Bool.and_eq_true] at h
    exact checkAllDim_sound d rest h.2 i (Nat.lt_of_succ_lt_succ hi)

theorem checkAllNormsPos_sound : ∀ (ws : List (List Int)),
    checkAllNormsPos ws = true →
    ∀ (i : Nat) (hi : i < ws.length), 0 < normSqList ws[i]
  | [], _, i, hi => by simp at hi
  | u :: rest, h, 0, _ => by
    simp only [checkAllNormsPos, Bool.and_eq_true] at h
    exact of_decide_eq_true h.1
  | u :: rest, h, i + 1, hi => by
    simp only [checkAllNormsPos, Bool.and_eq_true] at h
    exact checkAllNormsPos_sound rest h.2 i (Nat.lt_of_succ_lt_succ hi)

theorem checkOneAgainst_sound (u : List Int) : ∀ (ws : List (List Int)),
    checkOneAgainst u ws = true →
    ∀ (j : Nat) (hj : j < ws.length),
      certQ * (dotList u ws[j] * dotList u ws[j]) < certP * normSqList u * normSqList ws[j]
  | [], _, j, hj => by simp at hj
  | v :: rest, h, 0, _ => by
    simp only [checkOneAgainst, Bool.and_eq_true] at h
    exact of_decide_eq_true h.1
  | v :: rest, h, j + 1, hj => by
    simp only [checkOneAgainst, Bool.and_eq_true] at h
    exact checkOneAgainst_sound u rest h.2 j (Nat.lt_of_succ_lt_succ hj)

theorem checkAllPairsList_sound : ∀ (ws : List (List Int)),
    checkAllPairsList ws = true →
    ∀ (i j : Nat) (hij : i < j) (hj : j < ws.length),
      certQ * (dotList ws[i] ws[j] * dotList ws[i] ws[j])
      < certP * normSqList ws[i] * normSqList ws[j]
  | [], _, _, _, _, hj => by simp at hj
  | u :: rest, h, 0, j + 1, _, hj => by
    simp only [checkAllPairsList, Bool.and_eq_true] at h
    exact checkOneAgainst_sound u rest h.1 j (Nat.lt_of_succ_lt_succ hj)
  | u :: rest, h, i + 1, j + 1, hij, hj => by
    simp only [checkAllPairsList, Bool.and_eq_true] at h
    exact checkAllPairsList_sound rest h.2 i j (Nat.lt_of_succ_lt_succ hij) (Nat.lt_of_succ_lt_succ hj)

theorem certQ_pos : 0 < certQ := by decide

theorem witness_count : witnessLines.length = 56 := by decide

/-- Pure kernel-checked proof that every witness row has exact dimension 8 (preventing dotList truncation). -/
theorem witness_dim : witnessLines.all (fun v => v.length == 8) = true := by decide

/-- Indexed universal dimension soundness theorem for every row in `witnessLines`. -/
theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 8 :=
  checkAllDim_sound 8 witnessLines (by decide)

/-- Pure kernel-checked proof that every witness line vector is nonzero. -/
theorem witness_all_nonzero :
    ∀ (i : Nat) (hi : i < witnessLines.length), 0 < normSqList witnessLines[i] :=
  checkAllNormsPos_sound witnessLines (by decide)

/-- Pure kernel-checked proof that EVERY pair of distinct lines (all 1540 pairs!)
    satisfies `<w_i, w_j>^2 / (||w_i||^2 ||w_j||^2) < 224815698395 / 1000000000000`,
    proving D(C) > 775184301605/1000000000000 = 0.775184301605 > 0.7751086506 (Cohn Dec 2026)! -/
theorem neg_impossible_1ulp_tighter_bound :
    ∀ (i j : Nat) (hij : i < j) (hj : j < witnessLines.length),
      certQ * (dotList witnessLines[i] witnessLines[j] * dotList witnessLines[i] witnessLines[j])
      < certP * normSqList witnessLines[i] * normSqList witnessLines[j] :=
  checkAllPairsList_sound witnessLines (by decide)

/-- Pure kernel-checked proof that our certified rational lower bound strictly exceeds the
    live Dec 8, 2026 MIT Grassmannian table record: 1 - certP / certQ > cohnDNum / cohnQ. -/
theorem bound_beats_cohn_table :
    certP * cohnQ < (cohnQ - cohnDNum) * certQ := by decide

#print axioms certQ_pos
#print axioms witness_count
#print axioms witness_dim
#print axioms witness_all_dim
#print axioms witness_all_nonzero
#print axioms neg_impossible_1ulp_tighter_bound
#print axioms bound_beats_cohn_table
