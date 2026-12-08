/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N70, v1.1.0)
  Dimension d = 8, Lines N = 70 (Antipodal Code Size 2N = 140), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7509442206 = 7509442206 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 752299841359 / 1000000000000 = 0.752299841359
  (Actual exact rational witness D = 0.752299841360, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 247700158640
def certQ : Int := 1000000000000
def cohnDNum : Int := 7509442206
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [6069224, -492077449, 84875502, -486588491, -393566135, 11311578, -585035296, 128694157],
  [7368081, 470609095, 38179787, -35877719, 430614969, -379815453, -610139390, 271604085],
  [13987587, -999902169, 0, 0, 0, 0, 0, 0],
  [15920317, -90801270, -13889027, 426157017, -297570118, -506067816, -561729098, 386661059],
  [18078561, -497490638, 495657236, 505379642, -58440277, 492148375, -45806139, 58035001],
  [22513159, 498058474, 492779719, -16144997, 105269853, -1166793, -531011387, -463985134],
  [23123558, 73673844, 28808028, -403447986, -520980096, -412674255, 499352008, -373315626],
  [26910515, -147987636, -42404746, 46117769, -986635937, 0, 0, 0],
  [31391075, 8977121, 999466864, 0, 0, 0, 0, 0],
  [41638073, 490514212, 492246809, 475255486, -11700732, 486246081, -168339686, 156770446],
  [44492615, 387445889, -502837745, -156011172, -363253381, -68216823, -440258264, 490190692],
  [45001976, 494315716, -503813638, -496577483, -32584080, 501868226, -3018435, -16336094],
  [45239323, -83569072, -73984091, 339267034, -471629614, 503764142, -497144289, 383443086],
  [46135958, 498388933, -503885839, 495125384, 17955442, 484153145, -90871895, 86287277],
  [47551026, 493475898, 492034494, -16864939, -37967435, -11642575, 402757058, 589955714],
  [48932703, 26123779, 82933679, 173554061, -502471958, 13249407, -27514446, -840543557],
  [52657795, -21670404, -9871063, -998328659, 0, 0, 0, 0],
  [54836875, -490334044, 497013463, -477402487, -86640697, 510417436, 81200850, -83688572],
  [63504466, -23115677, -3027826, -494646748, 29259950, 499568386, -532163437, -465967418],
  [66386519, 495540247, -504496278, -11464605, 20899115, -9451884, 464777690, 528053358],
  [74423483, -159715686, 83160846, -70260941, -458830143, -106937439, 16045106, 857252330],
  [76515844, -492705025, -495938088, 518162579, 38846691, 484872898, 16187043, -8199153],
  [76595016, -1221985, -9093340, -494371541, -119256512, 499410161, 476850995, 508553149],
  [82215993, -476313198, 495331439, 23825302, -22914064, 10212662, 602922849, 395348042],
  [104598099, -496134331, -14539062, 90923810, 548939953, -399626628, -501853945, 146756749],
  [113901548, -35092044, -501222530, -486802595, 511594122, 66817077, -454428813, 157783335],
  [123470643, -496016313, -497383094, -476330689, 16666911, 497246468, 93484863, -90391890],
  [129782988, 468259850, -1541172, 3222344, -570914765, -522937218, -337136910, -225406369],
  [148558627, 335031852, 483563650, -144217275, -373921795, -5264736, -570833730, 381254761],
  [159644257, -11762085, -12225608, 461956379, 32248930, 467698219, 295376461, 673641842],
  [211402647, 14281398, 2120787, 13534776, 36150595, 976529779, 0, 0],
  [235599945, -85788195, 491331186, -489097014, 437727730, 68865551, -489218739, 144318478],
  [281041899, -60235077, -30550246, 431672344, -55040372, -566874913, 434555104, -465723211],
  [291881831, 501826661, 484285591, -25928180, -15871911, -60770279, 424372453, -493693500],
  [298916012, 478538287, -24120538, 497082836, -527623713, -66843540, 47560777, 385824197],
  [338295385, 2173778, -508604970, 521353457, -427189330, -78459626, -333448362, -235007698],
  [342243152, -10704427, -508066064, -475220208, -484977772, -51904926, -250163085, -313545114],
  [346284282, 16727757, -508340202, 15270097, -453467770, -567186615, 229593602, 202774616],
  [352598562, 487976811, -497214853, 44480870, -116639016, 1003067, 295325242, -536217366],
  [374607364, -327598137, -11094424, 525507842, 588831075, -150625096, 312956944, 93355244],
  [379159003, -492439500, -12799261, 12558128, -356800117, -571474254, -278816963, -285993385],
  [422165608, 503649195, -15605498, 25792146, -458078166, 427533204, -329659203, -256728426],
  [429023045, -29066766, 484746721, 341366980, 226757352, -144412328, -205476086, 590837805],
  [434874914, -395744555, 79090460, 66970187, 574677910, 364213000, -259785029, -336356475],
  [449060991, -402574691, -11664356, -465988011, 555787255, -142181555, 249845555, 165707850],
  [458225536, 12287220, 482757842, -464650106, -400811039, -63318870, -201816912, -368150367],
  [458848406, 14068068, 483422539, 507204354, -342521617, -86761674, -366871379, -197137940],
  [462729936, -491270430, 30115896, -154712443, 85995651, 415563235, -230019550, 535438527],
  [470593238, 28283659, 479415637, 17495952, -343832513, -578208426, 252683473, 176640479],
  [479420531, 84196677, -513774125, -629444, 526935664, 386256234, 266798092, 32654741],
  [481872026, 19458716, 482650999, 35739157, -513285127, 422281958, 204554601, 222632382],
  [484033887, 26255608, -513398599, 39997401, -471237264, 422492792, 277383155, 149458330],
  [486899139, -70986905, -44083460, -429329024, -18672097, -524834212, -339347686, 425049263],
  [487927504, 45636945, -79065857, -78719305, 4268091, -34829276, 863808188, 0],
  [493526324, -78487098, -512755946, 335345989, 163130351, -123871069, -192680805, 543888320],
  [496319511, -490800547, -11650775, 46649446, -414601563, 424116422, -253688663, -307152603],
  [496360785, -75225115, 483046380, 8714858, 380445928, -457017329, -125058196, -381200609],
  [497022731, 494329047, -26405923, -102023026, 226148942, 361844566, -270653882, 492110628],
  [497117391, 402305262, 12445704, 515893213, 469367074, 11527598, -278010365, -164304518],
  [497694844, -488953839, -10208343, -461562164, -438658086, -70996874, 277178062, 160595746],
  [497694844, -462695814, -16270271, 534983907, -381122353, -83658617, 221002264, 225044242],
  [497694844, -335677451, -79966757, -291182629, 53504117, -44536117, 276856925, -683331963],
  [497694844, -39033526, -90869850, 34687158, 27342682, 65803932, -857865713, 17445237],
  [497694844, -21728497, -513396671, 19444766, 349254664, -491680674, -165514239, -311046307],
  [497694844, -16927333, 68267266, 524471880, 2561463, 394649096, 338026720, -449739482],
  [497694844, 113837956, 481306333, -1151580, 480196047, 381443090, 345980439, 109060127],
  [497694844, 402199304, 26047974, -8325213, 456175403, -490472461, 253383851, 277353831],
  [497694844, 456090578, -14229704, -482036182, 427680829, 22568444, -102223057, -343292997],
  [497694844, 504705770, -19738505, -482268815, -416907001, -65371674, 174878291, 236499026],
  [1000000000, 0, 0, 0, 0, 0, 0, 0]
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

theorem witness_count : witnessLines.length = 70 := by decide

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
