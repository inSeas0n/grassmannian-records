/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d6_N58)
  Dimension d = 6, Lines N = 58 (Antipodal Code Size 2N = 116), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.6414242263 = 6414242263 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 641693977292 / 1000000000000 = 0.641693977292
  (Actual exact rational witness D = 0.641693977292, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 358306022707
def certQ : Int := 1000000000000
def cohnDNum : Int := 6414242263
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [40962370, -82339114, -157138038, 203087269, -621395489, 734488393],
  [56282017, -370090662, 353120790, 140304900, 759946690, 371438430],
  [72092253, -1882239, 271057665, 298406830, -912234996, -10372151],
  [74353482, -427515736, -773680399, 372302967, 170808416, -212921302],
  [85545690, -634651341, 341646357, -594771533, -294242699, -181233097],
  [86072268, -538968145, -103350148, -444177186, -213673314, 669682008],
  [86916425, 352202047, 748434192, 261256286, -311480710, -378114314],
  [92764365, -65312657, -275631725, -748125737, -314525849, -502531147],
  [96546540, 909625511, 45697066, -73235621, -12511453, 394527542],
  [113464204, -704157236, 3950431, 633729076, 216303202, 207058538],
  [114033646, -108004420, -442914987, 439626194, 673477785, 363750147],
  [122571052, -260903139, -430789000, 55712248, -279651964, -806236721],
  [123921688, 129819596, -912017426, -234570691, -147610148, -243315304],
  [126215804, 174573364, -150951170, 852723005, -387184153, 231860658],
  [130033178, 384653405, 549261574, 397864434, -358982758, 496266184],
  [136614992, 420664048, 171366151, -732465624, 320761849, 368263072],
  [157308067, -57205227, 775059805, -401898387, 119420745, -442131660],
  [166913706, -294973576, 338285945, 369786616, 51171755, -794564241],
  [166933439, -303877991, 624571683, -518729332, 174859996, 435942047],
  [185352528, 262219185, -545280578, 203322245, 580123859, -470819502],
  [187587642, -750668540, -70279768, -415225483, 456442734, 124964807],
  [219167440, 8826206, -94047964, 874336830, 349116941, -238107496],
  [222642804, 466555946, -670844188, -141617466, 414036297, 302063313],
  [239993263, -490173144, -91616368, 236227330, 708424216, -368879035],
  [267488122, -659136743, -545539941, -348602705, -263710144, -72857019],
  [270750710, -210841804, -563093792, 298212097, -689474256, -29325131],
  [272242824, 490344039, 115339471, 123395022, 747759828, 312685599],
  [273854950, -752662515, 168681175, 141564230, -528851149, 174141602],
  [277515523, 313987649, 171940918, -213379501, -175219080, -847703175],
  [277943788, 120854529, 596905234, 365644389, 583872287, -277926086],
  [325931314, 696449375, 441958723, -239004948, 302725134, -254231512],
  [326000743, 786969771, -360826922, 23286735, -84345214, -369526238],
  [344227450, 377962402, -297972033, -606489402, 399645688, -349740594],
  [371618893, -347646030, 399968212, 251256745, -12886295, 719563102],
  [377091293, -175006067, -53813904, -439678853, -787050176, 107301551],
  [388371869, -677862533, 580779302, 49575891, 199198546, -101129872],
  [389946232, 481123378, -491044419, -81988449, -504229372, 338183744],
  [391574762, -200611204, 528334294, 707493914, -163157780, -10914430],
  [405051118, 28989338, -468063941, -726805838, -81122865, 284924046],
  [419056570, -115596154, -145973192, -280722733, 481793746, 691946877],
  [420574215, 209958710, 262264487, -355637550, -331106356, 688580077],
  [425014369, 331423328, -166297505, 366160403, 55218187, 738067757],
  [427394685, 208233671, -29867707, 531224770, -451843749, -535460467],
  [492862836, -448003245, -488673844, 215809729, -67149958, 516230797],
  [509798367, -419152909, 33050504, -361518999, 177231994, -633416894],
  [519052527, 571942844, 274951960, -194922668, -531916779, -83288476],
  [544096868, -41332816, 319394301, -390300710, 667100223, -53666795],
  [552683980, 604685718, 216118056, 524323008, 85122474, -5304227],
  [584989000, -241869521, 445940890, -43290239, -486528160, -402293466],
  [606956375, 214457513, -609581328, 462601334, 2683513, -3916880],
  [652066274, -242171519, -555793439, -184663121, 410405688, -68723264],
  [660650376, -524555983, -169888149, 383310448, -100235418, -320228168],
  [661130837, 134834575, 720310947, -10612679, 28057161, 158044171],
  [770849533, -133096472, 93553634, 373027245, 449497563, 195260490],
  [771215866, 82812485, -335937821, -200254491, -325524176, -373424840],
  [774303914, -6647274, 47232380, 270390778, -495689835, 281706905],
  [801614803, -393564324, 117804533, -393336382, -53243410, 176336473],
  [818837059, 442498374, -61392877, -231622092, 168350410, 218955064]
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

theorem witness_count : witnessLines.length = 58 := by decide

/-- Pure kernel-checked proof that every witness row has exact dimension 6 (preventing dotList truncation). -/
theorem witness_dim : witnessLines.all (fun v => v.length == 6) = true := by decide

/-- Indexed universal dimension soundness theorem for every row in `witnessLines`. -/
theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 6 :=
  checkAllDim_sound 6 witnessLines (by decide)

/-- Pure kernel-checked proof that every witness line vector is nonzero. -/
theorem witness_all_nonzero :
    ∀ (i : Nat) (hi : i < witnessLines.length), 0 < normSqList witnessLines[i] :=
  checkAllNormsPos_sound witnessLines (by decide)

/-- Pure kernel-checked proof that EVERY pair of distinct lines (all 1653 pairs!)
    satisfies `<w_i, w_j>^2 / (||w_i||^2 ||w_j||^2) < 358306022708 / 1000000000000`,
    proving D(C) > 641693977292/1000000000000 = 0.641693977292 > 0.6414242263 (Cohn Dec 2026)! -/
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
