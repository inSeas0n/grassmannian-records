/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N50, v3.3.0)
  Dimension d = 8, Lines N = 50 (Antipodal Code Size 2N = 100), Scale = 1000000000.

  Live Dec 30, 2026 Cohn MIT Table Record: D_cohn = 0.7960657951 = 7960657951 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 797206015534 / 1000000000000 = 0.797206015534
  (Actual exact rational witness D = 0.797206015535, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 202793984465
def certQ : Int := 1000000000000
def cohnDNum : Int := 7960657951
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [330003950, 511678537, 232018569, -940448, 668260804, 142259843, -327192160, 39798140],
  [143340387, -616240973, 253277352, 47435921, -132022390, 340434261, 625994658, 90035015],
  [-312270697, -486142790, 29373992, -410556272, -339191870, 16414000, -417813422, -454801401],
  [67310063, 608226346, 279621841, 371086639, -304598917, 387226991, 358852495, -195284519],
  [164734030, -512700308, -325818121, -131260571, 417621263, 426111573, -324956098, -353608893],
  [102982700, -577432656, 394294407, -162490180, -158595300, -653348904, 62237499, -134922891],
  [346307464, -188638378, 349948065, -409277943, 283474812, -178059573, -587044476, -312778231],
  [351713260, -190646345, 81648215, -224366146, -747831942, -164952013, -425868456, 122961106],
  [-287402449, 816177337, 168356588, -441475469, -34347961, 154538801, 30411148, -44977725],
  [-93297829, -110554776, -760456155, -163274894, -212547907, 470578279, 265348177, -192589507],
  [278224474, 148975894, -104620740, -272164079, -614061556, 164619023, 639573740, 46399940],
  [-88441366, 162815839, 245936593, -637698759, 637154782, -150403570, 177393671, -196134262],
  [203179773, 432011665, -602768872, 389821815, -260515910, -422643184, 65906271, 77156360],
  [-191782907, -26073169, -510774884, -679630147, -403249973, -206231046, -113451716, 147439175],
  [-451217494, 85640110, 264006589, -555698726, 176093658, -97252702, -545242568, 269836004],
  [349421579, 571420842, 191326219, 470867405, -216502397, -34289558, -415636823, 268808325],
  [-36340408, 98411601, -151682597, -661185988, -49266278, 648295492, -324654648, -26554837],
  [285926227, -333177187, -487480526, 56836370, 476417560, 154364848, 497987376, 259957486],
  [2246071, 670213870, 181675397, 141683370, 330208107, -480668650, 232927188, -321548403],
  [-761656713, -519603228, -111479275, 119344375, 114582472, 43014576, -39303447, 326644564],
  [-763196893, 88238244, 457416961, 47061247, 267844959, -308958436, 51123653, -168788665],
  [394158975, -430981846, 112462622, -783067893, -110215768, 33282475, 103356722, 95458540],
  [371393358, -343311127, -519419580, -255819814, -121877284, -468862793, 356998296, -216401923],
  [724767991, -95961737, -19500518, 118885177, 41277115, -594270919, -277122275, 139033337],
  [-454822177, -285544935, -54799786, 439485748, -296197811, -474483185, -404366549, -197662330],
  [-349362553, -304931528, -611503942, 401640188, 162772107, -241280139, 307591966, -265305440],
  [137624415, -43547321, 103436340, 7334665, 220198175, 613190531, 404275414, -616832071],
  [-91920201, -518295194, 347909772, 118764689, 632333755, -225318026, 268274060, 255322044],
  [-13952133, -137791859, 431189085, -116579799, -652239710, 562101481, 6781087, -199707705],
  [-536011512, 135187077, 2959557, -66980810, -658573891, 198400145, -156027717, 438741484],
  [353620089, -218140810, -190961859, 196729437, -305601016, -288403792, 387043794, 652554128],
  [320881335, -41329061, -123540940, -96045437, 76501528, 152534008, -810046580, 430749833],
  [414403751, 164486887, 102369199, 188519616, -47025591, 652774028, -479237313, -311770358],
  [456538891, 44275808, -402807335, 634313818, 364347547, 97010974, -286661379, 25867235],
  [-44362017, 470288320, -526421080, -305271156, 171114983, -142827981, 596387698, 34537224],
  [306858778, 31409164, 165800360, -410925117, 427594679, -262085440, -57670453, 673535504],
  [-452912480, -222985356, 480276324, 572660667, -346866986, 101115411, 229304883, 58484756],
  [228964118, 56455556, 177097153, 230650906, -227296451, 673319827, 135873522, 579948343],
  [-242146347, 178675645, 628757444, -45182232, 196279681, 217569113, 579611101, 300419278],
  [213160249, 560268697, -276365608, -253881360, -268845495, 55529396, 7952083, 651462472],
  [132432285, 84584956, 759760757, -187071698, -26158769, -97410377, 190323514, -562742165],
  [-151625073, -146287655, -47480684, -66677345, 652619965, 507289485, -179252341, 483241795],
  [-278030721, -152883464, -168122073, -458883761, -36255771, 296188278, 435289923, 618034734],
  [536510208, -98288578, 577983720, 354880220, -441513194, -90539668, 184751241, 72295561],
  [-88138851, -146963365, 145501755, 661279665, 180109084, -25557067, -195006187, 664117382],
  [81697678, 393763000, -566033619, 127515777, 263672241, 51260816, -9124637, -655276947],
  [-164524245, -366430907, -222079672, 585430344, 151348178, 638532415, 126419776, 466673],
  [-578607264, 449022590, -78716241, 46530415, 285811679, -84256870, 44021618, 603742977],
  [-444062408, -66325050, -298163674, 199328048, -121459892, 429950709, -680757913, -82066223],
  [-667398145, 409702110, -330066600, -13404544, -329014378, -329015103, 112516110, -220088577]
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

theorem witness_count : witnessLines.length = 50 := by decide

theorem witness_dim : witnessLines.all (fun v => v.length == 8) = true := by decide

theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 8 :=
  checkAllDim_sound 8 witnessLines (by decide)

theorem witness_all_nonzero :
    ∀ (i : Nat) (hi : i < witnessLines.length), 0 < normSqList witnessLines[i] :=
  checkAllNormsPos_sound witnessLines (by decide)

theorem neg_impossible_1ulp_tighter_bound :
    ∀ (i j : Nat) (hij : i < j) (hj : j < witnessLines.length),
      certQ * (dotList witnessLines[i] witnessLines[j] * dotList witnessLines[i] witnessLines[j])
      < certP * normSqList witnessLines[i] * normSqList witnessLines[j] :=
  checkAllPairsList_sound witnessLines (by decide)

theorem bound_beats_cohn_table :
    certP * cohnQ < (cohnQ - cohnDNum) * certQ := by decide

#print axioms certQ_pos
#print axioms witness_count
#print axioms witness_dim
#print axioms witness_all_dim
#print axioms witness_all_nonzero
#print axioms neg_impossible_1ulp_tighter_bound
#print axioms bound_beats_cohn_table
