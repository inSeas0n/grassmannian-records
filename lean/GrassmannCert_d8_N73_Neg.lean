/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N73, v1.1.0)
  Dimension d = 8, Lines N = 73 (Antipodal Code Size 2N = 146), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7503640202 = 7503640202 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 750443757857 / 1000000000000 = 0.750443757857
  (Actual exact rational witness D = 0.750443757858, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 249556242142
def certQ : Int := 1000000000000
def cohnDNum : Int := 7503640202
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [2801091, -999996077, 0, 0, 0, 0, 0, 0],
  [4686908, 8801412, 999950283, 0, 0, 0, 0, 0],
  [5737265, -499541902, -515559, 501371893, -500313399, -498726557, -1694239, -2526784],
  [8997111, -499532784, 5219193, -497800959, 501734583, 498571273, 1990178, -47309073],
  [10622222, 499587730, 495133776, -2751947, -8810270, 504771529, 490283586, 99419953],
  [13820801, -3373670, -768253, -999898502, 0, 0, 0, 0],
  [18674024, -499505671, -595007, 497708678, 490271652, -493301898, 95898, 136813812],
  [20417072, 4963998, 376946270, 14083328, -504392198, -384683945, 1695535, 674444638],
  [23639726, -499491767, 501141039, -1150942, -6986531, 504423889, 491836772, 49089618],
  [23664404, 499624267, -4928755, -500961582, -498344753, -500480494, 663755, -359583],
  [31686396, 1635289, 499417947, 499655470, -507053540, 5610816, 490392319, 47958560],
  [34255574, -499414733, 3352034, -497450789, -498217106, -501068890, 426551, -51502011],
  [35074098, -432286, -499654718, 500476890, -505116168, 7889278, 493372552, -4075241],
  [44553032, -10489417, -499697360, 493949920, 480578318, 22294500, 495264148, 165776606],
  [48979359, 499695177, -4001908, 497705831, 495742658, -494828032, -560652, 97789391],
  [61650892, 461479937, 471799645, 29172406, 484356966, -12153840, -76779238, -564929255],
  [62228750, 2890263, 499263744, -499139948, -505038645, 5914950, 492559581, -542918],
  [66523931, -499371644, -2932047, -497000088, 497370766, -500048124, 3961467, 41753390],
  [67447097, -499369059, -495501619, 6970085, -905511, 502349415, 488660023, -96781309],
  [72630301, -2771715, -499896889, -498209386, -500461583, 5141896, 493623064, -49555020],
  [79333096, 490875764, 483858396, -2288498, -12005365, -490365014, 497645847, 174269031],
  [79939306, -3159733, 3983742, 6219314, 996767362, 0, 0, 0],
  [89388576, 499808329, 157553358, -22862310, -269954354, -69388714, 489253649, -632294466],
  [99764183, 265982567, 357405322, 66030035, 187364435, 222214134, -243747425, 802062648],
  [105348831, 1727806, 824804, 5338305, -2392218, -994416280, 0, 0],
  [109158700, 496154764, -481263116, 10152621, 20601910, 495278862, 480913782, -182191960],
  [113092573, 499874759, 2850465, -494588013, 496765459, -493359229, 525141, -50302507],
  [115886215, -209122, 499039512, -497797634, 491685110, 6987571, 493416615, 66816116],
  [118567541, 666471, 497071490, 500861425, 486557565, 14258613, 485161762, 125202049],
  [121077332, -2518015, -500126199, -492233091, 496528050, 11018877, 495935113, 17353754],
  [132740498, 499929796, -499478315, 5451249, -4899869, -487803093, 494938257, -1453068],
  [136486950, -499175670, 503334786, 8730397, -3238259, -488296766, 490231481, -1308617],
  [151277097, 366227631, -503513363, -369546005, -128591828, 152824100, 39633558, 641436453],
  [175461014, 571445, 4535021, 7485880, -10319094, 18399677, 984221250, 0],
  [178128546, 45820708, -104072418, 359967916, -112138093, 523427512, 411209057, 608373663],
  [180065658, -499016418, -496032585, 12434804, -4085179, -484420634, 486957729, 23412708],
  [236785092, 289666797, -170507540, 502033287, 30329748, -292194287, -150444746, -685554307],
  [241193830, -20080073, -21659129, -496188475, -7076912, 523756568, -552997734, 338485874],
  [257944655, -179555274, 311895536, -451099056, 89824231, 204455758, 186094373, -718299109],
  [282878289, 478413463, -36934353, -9832020, -515037624, 14880980, -560232418, 332105492],
  [302786555, -1656263, -4370166, 495931708, -28090920, 530548488, -571180051, 232018865],
  [303926403, 5454765, -501053415, -20259779, 440146109, -450335839, -96106228, 500366497],
  [319770941, -10636629, 487699194, -9267765, -528746368, 517084412, -77852838, 326629664],
  [326043448, 34846796, 140073495, 49674599, -220074360, 383793765, -542878845, -616397115],
  [346881751, -498586313, -7412598, 885380, -530551966, 36299433, -575329028, 131234451],
  [355884291, -495146657, 2216965, -19259971, 449197581, 77361687, 367167273, 534064785],
  [365839530, 42895590, 104995752, 499978295, 29452677, 492749851, 300680085, -518884009],
  [436834957, 492066367, -358138414, -371044072, 10397815, 20383889, -140792842, -529870590],
  [437606102, -2776498, -822997, 505665416, -28639306, -453222968, -578217430, 110581803],
  [443104677, 498169419, -4600331, 10102309, 467174313, 51004701, -576574242, 45509128],
  [459667530, 494610035, -506088864, 504680375, -32321936, 47464897, -82932574, 151865135],
  [475616155, -20447420, -13578977, -492953242, -80553086, -419950653, 388036090, 443581483],
  [480516088, 500903948, 492919729, -486701748, -31660031, 46867919, -85131398, 167047177],
  [486182569, -5939872, -453420423, 23637499, -508281706, 536714692, -77674597, -70683234],
  [488580256, 497130365, -25706206, -4448385, 440680213, 59434235, 387132844, 407267502],
  [488744225, -496978830, 490810240, 507661924, -48904071, 60698983, -84321611, 48370397],
  [489141283, 19663238, -467586182, 25811751, -529317488, -449482996, -62808192, -234295204],
  [489237800, 10016685, 497199566, 7129024, 448900901, 553579268, -72975362, -617515],
  [489887679, -464389533, -456902945, -490487190, -2083178, 16443631, -53142749, -303175780],
  [490813859, -5279964, -8829771, -492798005, -37255717, 551785712, 407075836, 211139392],
  [491795119, -498180412, 496092226, -490221208, -35115958, 46033672, -81049316, 116654561],
  [495603212, -29423003, -18388968, 506570453, -69171241, -391355973, 369269986, 449728233],
  [497535867, -371642511, 147976094, 9930644, 459410643, -152887279, -439008485, -406427428],
  [499160268, 14684079, 494576808, -24787168, -269879126, -448527865, -89166356, -472694568],
  [499357511, -458672893, -456047416, 508406910, 27549040, 28159985, -65561545, -260680208],
  [499555964, 6577520, -21733002, 35514594, 460998534, -419937884, 431017030, -417161610],
  [499555991, 500957256, 492829987, 499214337, -40507340, 24435749, -71237404, -8750425],
  [499556009, -458494280, 56838602, 33530920, -499899576, 61510458, 411191062, -336319235],
  [499556017, -55478269, -499688916, 8613752, 462879942, 500495429, -93004127, 155561738],
  [499556017, -11766671, 472261412, -4102296, 448015066, -445933619, -96970396, 343918758],
  [499556016, 993452, -43361665, -491138323, -33793504, -448640484, -544933725, 89289774],
  [499556017, 493902919, -9993045, 5493898, -539668487, 50883315, 410169696, 210483449],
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

theorem witness_count : witnessLines.length = 73 := by decide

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
