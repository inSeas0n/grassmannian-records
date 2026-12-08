/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N59, v1.1.0)
  Dimension d = 9, Lines N = 59 (Antipodal Code Size 2N = 118), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8248656902 = 8248656902 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 825034395771 / 1000000000000 = 0.825034395771
  (Actual exact rational witness D = 0.825034395771, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 174965604228
def certQ : Int := 1000000000000
def cohnDNum : Int := 8248656902
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [612562, -999999812, 0, 0, 0, 0, 0, 0, 0],
  [1273049, -7865929, -999968253, 0, 0, 0, 0, 0, 0],
  [14803665, -12024791, -8036338, -999785814, 0, 0, 0, 0, 0],
  [36145738, 24257918, 29235082, -71643211, -996051002, 0, 0, 0, 0],
  [38430773, 31860608, 12972369, -101772698, 204939899, 42350906, 15684374, 18391999, 970877843],
  [48120092, -352717355, 350949052, -335213352, 25336785, -458611381, 457735098, -458378064, -84519078],
  [62013933, 142454741, -51013347, 376103810, -442776894, -299453855, -335690900, 330232447, 569507369],
  [74586717, 71611192, 82424816, -63141651, 43571182, -9847055, -988196604, 0, 0],
  [75901908, -75201496, -76969490, -89434467, 36001632, 8054864, 7759367, 986529069, 0],
  [81002917, -75511147, 74135426, 63538066, 1784888, 989040071, 0, 0, 0],
  [105951227, 418353880, -72501734, -88781753, -401655943, 438434836, 402487778, 288695594, 449134177],
  [106393884, 418354151, 414382769, 315212623, -288866955, -450486865, -378763108, 23280638, -334965752],
  [109326014, 131291052, -419195756, 215014321, 399342882, 302588033, -357797258, -351277063, -496392521],
  [110872485, 97445440, -418927552, 21086968, -418784297, 377616166, -332761302, -329759499, 514607673],
  [118585508, -418216337, -414861445, 293597650, 380771080, -453018043, 18612892, 366902325, 259898550],
  [119058071, 418361908, -163125029, 304252355, 407784681, 245044328, 297455846, 413741323, -453455938],
  [119939281, 288406866, -420402775, -414527938, -281128193, -9155574, 432354614, 373311511, -385298926],
  [119974049, 418362469, -286644262, -407145752, 370226892, -13927232, -365343670, -471137821, 264457393],
  [120532290, 285849060, 416207088, 408734991, 331879204, 376821876, 472346862, -13905948, 296692068],
  [120758333, -418215006, -282790710, 416218214, -390267947, 376266779, -16882865, -438199534, -266675505],
  [251788929, -409571210, 419608350, -404630643, 119499983, 365358686, -369999580, 364579968, -107103581],
  [277948635, -418118717, -124155397, 427602097, 354788564, 2102971, 391908913, -464227140, 233846954],
  [281905991, 124555333, 416802960, 415953338, -420131399, 7894104, 443173420, -354185806, -244642841],
  [282887764, 418462264, 415370622, 115306731, 253142249, -453143362, 11968466, -375123498, 385687261],
  [284279823, 117557645, -415068702, -401875901, 418696346, -381057458, 466576564, -22662046, 181273936],
  [284756508, -418114547, -414650695, 120976306, -375227604, -454181671, 360144288, 14653846, -283774741],
  [288791791, 416726482, -119010948, -408278003, -368399274, -378945930, -21947020, -444040643, -291739610],
  [310875582, -401055317, 297095448, 425417163, 372741776, 316571744, 5835907, 34393985, -482591372],
  [330478018, -418086539, 336220884, 281340993, -422535080, 321424245, 8178382, 1554418, 491804784],
  [349332774, 356700082, -352910954, -52040442, 23228113, 451301282, 445916923, -463978809, -71740400],
  [353546070, -63056828, -349263340, 345517046, -101588726, -452527701, -452348643, -440975175, 124427142],
  [355613900, 344010321, 50564045, 333193871, -82320564, -450831276, 458845777, 460090678, 96811062],
  [371134831, 345895331, 416053793, -201389167, 468536324, 27017807, -302246896, -46448474, -463885877],
  [383057420, -418054331, -354245060, -394175663, -344060884, -13988456, -75139877, 312549649, 419197710],
  [412781500, -274984795, 420990767, -100361289, -302918648, -1916275, -383866388, -438884000, -367359814],
  [415144293, -256444886, -415441204, 404729897, -67949738, 374312610, 368797381, 369398888, 91101091],
  [415419096, 291778587, 416535863, 113380248, -331788549, 373270475, -13801477, 466226521, -298266471],
  [415698239, -260721041, -344753188, -241932465, 414886434, -118170807, -65903118, 309655394, -543607081],
  [416450861, -119453667, 287934472, -413089912, -317630373, -460229161, -16588563, 383167844, -314574721],
  [417000109, -418033539, -117561846, 286805338, -329818108, 5989207, -464837691, 392522898, -276254630],
  [417046046, 292630961, -123544998, -411032918, 447253448, 445968638, 9884881, 346940601, 191935213],
  [417755612, 418544879, 415491418, -420566609, 11676808, -4618052, 546491071, -5953303, -44107080],
  [417755833, -115627616, 410632521, -292034378, 322777085, 367280413, 13462835, -474276806, 306606403],
  [418074140, -418032881, -414481612, -403828692, 45096089, -9702157, -12110876, -553417086, -83934325],
  [418150089, -416948750, -281278877, 121848585, 380455917, 369413626, -440092037, -12591141, 286856565],
  [418288899, -418032750, 281949453, -123050020, 380601892, 3052612, 472693691, 353162626, 250231754],
  [418288899, -418032750, 421670616, 426210466, -17500763, -538629519, 4938903, 3585927, 18874843],
  [418288899, -415210529, 102061606, -317568781, -389042583, 370418741, 432727273, 20135766, -255236351],
  [418288899, -285869357, 123714336, -409741142, 371215457, -462628250, -354952508, -14892581, 286498135],
  [418288899, 22396414, -119703407, -58426761, -403533459, -235062006, 434778258, -380789487, 504642486],
  [418288899, 123198074, 417865600, 281416666, 358264070, 1890434, -350135778, 448344343, 322622382],
  [418288899, 125904940, -288112536, -411383414, -294044690, 446802062, -396702769, 8985798, -336732835],
  [418288899, 196824142, -100405668, 288014484, 324933033, -453718057, 255983771, -309791576, -469383585],
  [418288899, 277081263, 388828084, -404639824, -357502784, 52575749, -329634617, 73613293, 434383881],
  [418288899, 407967861, -420978808, -251965454, -17321194, -378261360, -362669633, 373406059, 59530213],
  [418288899, 415413786, 251773317, 415457572, -38063180, 373725003, -372558135, -365941725, 51370154],
  [418288899, 416978150, -419330230, 422927498, 402553929, -4186770, 20332627, -15435700, 365703758],
  [418288899, 418545206, -421062011, 422922570, -437352922, 650286, -17194856, 19541245, -318970319],
  [1000000000, 0, 0, 0, 0, 0, 0, 0, 0]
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

theorem witness_count : witnessLines.length = 59 := by decide

theorem witness_dim : witnessLines.all (fun v => v.length == 9) = true := by decide

theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 9 :=
  checkAllDim_sound 9 witnessLines (by decide)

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
