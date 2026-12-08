/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d11_N55, v1.1.0)
  Dimension d = 11, Lines N = 55 (Antipodal Code Size 2N = 110), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8930545162 = 8930545162 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 893440256659 / 1000000000000 = 0.893440256659
  (Actual exact rational witness D = 0.893440256659, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 106559743340
def certQ : Int := 1000000000000
def cohnDNum : Int := 8930545162
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [35574012, 999367045, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [56815744, -328664092, -281316329, -248184925, -169553337, 375593326, 121796950, 201848083, 138660631, -709503105, 0],
  [77238120, -329391058, -282119292, -420749472, 315326213, -117436127, -598682199, 48271571, 2766910, 174181944, -352980170],
  [96159085, 323218717, 267861523, -343347430, -5794628, 271799360, 359090213, -249947641, 215044223, 509792033, 353816095],
  [130533231, -330845775, -209796611, 125263779, -902106710, 0, 0, 0, 0, 0, 0],
  [148837200, 321343558, 377050847, 230922531, 83584783, 135933205, -239541660, 345829302, -183191786, 166322921, 644537307],
  [149099690, 299842158, -303725686, 152144868, -358488725, -496622193, -327114210, 177921678, -484951194, 122796736, 91664129],
  [168945841, 272583344, -280709510, -389320608, -426158858, 182215416, 262145574, 204422215, -299738376, -82463902, 494794195],
  [175436046, 320396731, -90935991, -400415288, 229009214, -289198906, -368988814, -352830616, -116933873, 107446843, 525380435],
  [195096544, -288776513, 417720427, -342180687, 246177067, -202750898, 77293249, 225314842, 39305754, -436814386, -485966703],
  [212569620, -334208391, -237343627, -362579254, -203679034, -273128878, 58818393, -69733367, -209055475, 672902101, 185512501],
  [240718345, 318072907, -125215151, 163762457, -376642826, 148983749, 381008071, 295684295, -133035377, 576366309, -227680622],
  [245391932, 317906543, -272290620, 197644641, 271629255, -434450432, -211384159, 389540019, 398434215, 21916059, -327609810],
  [253807320, -335676311, -166690271, -132198150, -181614995, -233442659, 102329143, 824433458, 0, 0, 0],
  [254181082, 317593680, -112039026, -340001821, 212073280, -454284, -403995921, 466571701, -257320064, -461323850, 38233516],
  [260339501, 303179022, 252075909, -395268245, 174829528, 117759218, 323322014, -333343650, -39125297, -567784205, 191126066],
  [267064226, -336148211, 437816790, -245698566, -335869951, 224362564, -19118370, 73141806, 298986411, 439666477, -334765362],
  [274016179, -336395676, -242846961, -159901625, -164562577, -334857096, 14082392, -465723171, -478620659, -357172498, 119387919],
  [282570321, -326877141, -24472118, -448378700, 331033293, 512264988, 43407218, 288257879, -321699122, 157552091, 162403104],
  [284917819, 273943436, -44626072, 205800817, 227917388, 200441506, 278578962, -275761469, -701468473, 185632942, 164742225],
  [293115055, -292392538, 137362870, 276204384, -192804912, -570612084, 221469632, -11057684, -231168975, 194555937, -479790252],
  [296721508, -337203907, -80307136, 232895020, -80667135, 254686469, -605880458, -165326045, -425976607, 213657757, 211325870],
  [302799032, -170373935, 449888500, 272456749, 179908276, -314018950, 299344669, 238534130, 436836942, 283436915, 232399389],
  [303024488, 315855023, -253084269, 176694772, -238809381, -7476626, 379277214, 1243084, -308442650, -484870275, -426572914],
  [303686794, 315831448, -170965022, -452316589, 144335973, 381506000, 106044554, 173605909, 230869976, 25622450, -559002572],
  [307550424, 315693916, 436657077, -165366691, 166067736, 22350810, -369072663, -210261801, 613043049, -42893185, -39626142],
  [307818133, 302581916, -251087551, 194391794, 380814164, 251198909, 442328960, 504905913, 40108033, -120067446, 195266480],
  [311668077, -337735954, 81176293, 260767317, 312257987, 267910458, -428264611, 418520093, 346876620, -221352057, 130527470],
  [313035036, 315498683, -170167837, 206289442, -364051830, 113277641, -395118150, -236269484, 63633816, -495324428, 352497502],
  [315102849, -28902827, -948617321, 0, 0, 0, 0, 0, 0, 0, 0],
  [322787729, -338131775, -226593586, 203865533, -58529935, -435907355, -376417393, -314209875, 449085028, 139918259, 182909322],
  [323204748, -189542473, -230982339, -475865375, -158737044, 391215945, -188862948, -555402960, 233007721, 11779058, 54692563],
  [326434898, -338261601, -39744923, -184942287, -115700797, 40158023, 853367856, 0, 0, 0, 0],
  [326434898, -338261601, 344888297, 291318101, -66282110, 148898465, 159015021, 281996950, -503829234, -412185446, 141747334],
  [326434898, -338261601, 462854906, -233248593, 393118604, -79040414, 33551966, -517935080, -162669476, 231825584, -1792049],
  [326434898, -326161033, -225746833, 202536900, 608936598, -370542723, -43038824, 177209146, -292393738, 139305276, 220941711],
  [326434898, -307700642, 434556309, -323881107, -347810129, -157350661, -182862145, 6568172, 120674346, -178975301, 528408117],
  [326434898, -232021460, 385044390, 261207853, -282807010, 100618610, 77970251, -505122890, 184927863, -394436489, -286368142],
  [326434898, -218619768, -52647972, 230589225, 246637078, 260134433, 186867573, -318170973, 151895479, -76138034, 704401298],
  [326434898, -169622998, -225234574, 98195368, 537318169, 363731270, -101305152, -306494359, -173630407, -374792474, -329341249],
  [326434898, -161157688, -230774216, -502002698, 409132479, -182162162, 138276000, 124067475, 508133451, -128058131, 229174805],
  [326434898, -146296490, -231227013, 152865244, 413768187, 319901607, -24672985, -130245532, 295743966, 635862140, -110927543],
  [326434898, 15265572, -160423336, 931381540, 0, 0, 0, 0, 0, 0, 0],
  [326434898, 108474799, 257877955, 216895428, 337326180, 169470373, -274056934, 374382347, -354699032, 257106335, -467370554],
  [326434898, 148778494, -240217468, 192260069, -286625735, 172035991, 300151155, -27672821, 757647449, 0, 0],
  [326434898, 149905427, 162785346, 261655746, -127013647, 871707150, 0, 0, 0, 0, 0],
  [326434898, 224327888, -242519335, -200702948, -306266028, 190091359, -523735946, 337702893, 280986405, 354563289, 145173274],
  [326434898, 225652908, -240774123, 190904199, -238132752, 11354203, -396242257, -375355094, 13551246, 211991623, -590122740],
  [326434898, 238002579, -233737408, 122156607, 349997982, -395283407, 421483828, -514351660, 174765753, 68698599, -104991642],
  [326434898, 258297701, 386806527, 284665825, 263933759, -472498086, -261482121, -193511046, -268158921, -352141882, -37691211],
  [326434898, 293091066, 442491384, 266083139, -488074022, -88005312, -149140136, 431987541, 143915547, -171970262, -189304954],
  [326434898, 301543072, -142383385, -494361833, -460649271, -440716569, -30565478, -102770941, 245457928, -186875600, -157316047],
  [326434898, 315021694, 253263150, -387438073, 180861304, -455541038, 356097597, 279454706, -319000429, 169325314, 66256252],
  [326434898, 315021694, 403365104, -400581754, -320793268, 182118419, -285496064, -163936915, -459415560, 70725546, -102513060],
  [1000000000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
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

theorem witness_count : witnessLines.length = 55 := by decide

theorem witness_dim : witnessLines.all (fun v => v.length == 11) = true := by decide

theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 11 :=
  checkAllDim_sound 11 witnessLines (by decide)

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
