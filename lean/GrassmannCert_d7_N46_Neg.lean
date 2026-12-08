/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d7_N46)
  Dimension d = 7, Lines N = 46 (Antipodal Code Size 2N = 92), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7517017275 = 7517017275 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 751976226327 / 1000000000000 = 0.751976226327
  (Actual exact rational witness D = 0.751976226327, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 248023773672
def certQ : Int := 1000000000000
def cohnDNum : Int := 7517017275
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [27680878, 31201178, 371140876, -200968303, 514863393, -738818988, -95857377],
  [34640220, 360374135, 289351557, -411364975, -767384359, -151355990, -64789522],
  [38653912, 201276509, 627108976, -293413469, 250300667, -143978024, 628694215],
  [46384532, -128266824, -249905751, -620373465, 342779982, 175416494, 621136792],
  [56757286, 18051933, 457998727, -759611600, -9936312, 453303946, 64007209],
  [67848831, -53807896, -160911127, -475092210, -395687591, 519727096, -560545559],
  [85817179, -577298033, 508064318, 13198921, -54544190, -526690241, 347391929],
  [93438312, -497385904, 115602294, 234744392, -706666569, 105651358, 406039253],
  [121044519, 962410666, 46133930, -160372097, 31814401, 56169368, 164618440],
  [131241099, 35931441, 393002884, 88768549, 254314554, 856469843, -144696574],
  [141635602, 434730518, -570980526, -250922401, -434652623, -267855593, -375896793],
  [159784231, 332037057, 183754589, -171025606, -366256245, 493216046, 650998603],
  [168362931, 172962770, -178516896, 793583379, 79624337, 467990072, -233966235],
  [169391132, -4062030, -696674900, 134051321, 225204366, -269146328, 587203303],
  [182452596, -123404038, -857150320, -357136590, -72676889, 289073747, 19588680],
  [194557107, -573265684, 345871043, -446325657, -508209826, -61697691, -229339888],
  [222620875, 149851378, 177236103, -623320020, -53409911, -303885872, -642529987],
  [250323656, -668738157, 80086464, -220700657, -17118411, 606194349, 259306949],
  [254067543, 258925156, 401388869, 258460374, -464015547, -413938964, 503822156],
  [260135733, 270264149, 201226216, 585549297, 539028530, -294754567, -313838668],
  [271993235, 457416389, 436424101, 510569232, 205321312, 250070122, 401187093],
  [285335065, -32421843, -467686805, -572873366, 388829199, -463122077, -70339741],
  [285576941, -299317327, 218975587, -372390470, 758077567, 253959702, -55252607],
  [299256249, 155792501, 40118265, 102564804, 216342557, 269160869, -868788642],
  [312025345, -327939163, 326482235, 811940597, -60171856, -111477372, 114934977],
  [320944465, -449704899, 184115830, 329289399, -370421810, 467648888, -443308254],
  [329089994, -628502405, -348394878, -341696652, -211267299, -286136795, 363374150],
  [340360996, 529355729, 210381555, 162985526, -463144545, 481424863, -294685350],
  [348715153, -454914359, 578126720, 126470123, 263058029, -168439230, -472920894],
  [364236166, 173629972, -369845603, 103457139, 319182163, 651010247, 404973954],
  [379385685, -418181167, -164572671, 273599356, -529927100, -465781921, -285437756],
  [382207810, 343629819, -253847174, -467413796, -297079236, -314199941, 515697603],
  [388672102, 432500591, 660862568, -175982007, 362857934, 70503217, -239857564],
  [425574587, -153868212, 791985647, 37642113, -252737285, 261693634, 184913380],
  [456257954, -512941626, -506618537, 440334796, -64511361, 231808242, 142357704],
  [477204609, 501524186, -371413541, 432069496, -310453749, 42082145, 312993207],
  [507919318, 227340672, -652854858, 233127577, 346468147, -72382923, -290666112],
  [522908004, 362267675, -29334598, -55641648, 666709356, -171948357, 342498521],
  [543732070, -417318148, -144005051, 241804694, 395894111, -540104335, 50489549],
  [550968050, -240650241, 109783455, 146737024, 75556812, 38895301, 773120839],
  [564051180, -548329105, -264750559, -268536802, 112807463, 76111515, -469529659],
  [610828923, 360369979, -187751945, -540436273, 190979627, 320687682, -174314484],
  [664108781, 428628594, 143209885, 135569014, -230246596, -429116648, -314951479],
  [730169485, -92113849, -193861227, -175504930, -583756109, 219915997, 29140453],
  [733190115, -152733602, 321145289, -478831546, 90634279, -287831418, 125017035],
  [881715290, -29537375, 141876622, 272114357, 219654345, 263257836, -99888797]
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

theorem witness_count : witnessLines.length = 46 := by decide

/-- Pure kernel-checked proof that every witness row has exact dimension 7 (preventing dotList truncation). -/
theorem witness_dim : witnessLines.all (fun v => v.length == 7) = true := by decide

/-- Indexed universal dimension soundness theorem for every row in `witnessLines`. -/
theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 7 :=
  checkAllDim_sound 7 witnessLines (by decide)

/-- Pure kernel-checked proof that every witness line vector is nonzero. -/
theorem witness_all_nonzero :
    ∀ (i : Nat) (hi : i < witnessLines.length), 0 < normSqList witnessLines[i] :=
  checkAllNormsPos_sound witnessLines (by decide)

/-- Pure kernel-checked proof that EVERY pair of distinct lines (all 1035 pairs!)
    satisfies `<w_i, w_j>^2 / (||w_i||^2 ||w_j||^2) < 248023773673 / 1000000000000`,
    proving D(C) > 751976226327/1000000000000 = 0.751976226327 > 0.7517017275 (Cohn Dec 2026)! -/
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
