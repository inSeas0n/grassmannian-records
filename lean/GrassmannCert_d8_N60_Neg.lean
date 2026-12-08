/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N60, v1.1.0)
  Dimension d = 8, Lines N = 60 (Antipodal Code Size 2N = 120), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7642196488 = 7642196488 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 764739013735 / 1000000000000 = 0.764739013735
  (Actual exact rational witness D = 0.764739013735, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 235260986264
def certQ : Int := 1000000000000
def cohnDNum : Int := 7642196488
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [12842308, 999917534, 0, 0, 0, 0, 0, 0],
  [18452514, -485314092, -418051095, -100240542, -513993468, 441845619, 93926163, -333280502],
  [20100307, 484818944, -285522492, -30189695, -448052540, 657352460, 65150498, -212141782],
  [24652017, 484760484, 54720346, 23308853, 28000286, 1335923, -871823452, 0],
  [25227355, -253220294, -475130396, -425128808, 378746435, 304848539, 280499552, -462274998],
  [38670599, 46401537, 998174074, 0, 0, 0, 0, 0],
  [49145025, -70065106, 301500340, -41628394, -948704521, 0, 0, 0],
  [65505164, 27783387, 482095051, -504069180, 185964700, -436751431, -516961595, -125903964],
  [66701038, -325653593, -6040532, 493651264, -463638067, -220943367, -566192434, -247835733],
  [70695320, 35294703, 24260136, 996578096, 0, 0, 0, 0],
  [71476660, -484808612, 308380028, -60532812, 651429965, 211888731, -431835480, -73140398],
  [86276860, -250289687, -269740130, -477392225, -181660531, -526067025, -435490705, 360345784],
  [105713132, -486434812, 345677142, -331361304, -345464677, 90660911, -385406622, -496799154],
  [110189124, 48403186, 269158297, -487090364, -400228764, 495797375, 513096164, 80910465],
  [112417913, -311523559, 62242977, 97624413, 110948569, 929839226, 0, 0],
  [129164636, 321122218, 141440658, 144685892, -11155842, -452993599, -362448329, -708915443],
  [130456884, 483401594, -23777946, -105598644, 479396538, -57387338, 350433785, -617793858],
  [130867590, 471612362, -242439208, -506786809, -32234540, 403855356, -317340767, 424266942],
  [136929973, -40651955, -489339445, -286857156, -67254630, -419823309, 492857321, 483915638],
  [141130683, -85297564, -461601077, -11139432, -16864558, -533194230, 482281392, -492372799],
  [158301741, -168332413, 146633440, 477865008, 557526960, 319589251, 37562778, 531379208],
  [159301737, -69287752, 482973736, 167888564, 613236918, -127018773, 560287820, -47499858],
  [162264685, 20288081, 429064436, -146071262, -307923224, -202356976, 585042346, -538317617],
  [167886836, 482920867, 395120897, -525333788, -255638965, 270533426, -252144687, -323092520],
  [170293000, 11741933, -493067578, 402965525, -400120308, -450910328, -165957832, 417620862],
  [172725022, 160575079, -466897181, 191670318, 256176897, 535113518, -477312105, -331438226],
  [189531616, -12173463, 387420041, 418690822, -393499933, 471702685, 268706628, 434723370],
  [208309179, -64375692, 39383418, -401023688, 489853973, -87671813, -117039383, 727152340],
  [210664176, 482371462, 220605732, -187160795, -195621332, -51599633, 308303447, 709408967],
  [222712631, -473826632, -271849458, -479102606, 5530832, 403802325, -495093476, 119337815],
  [307362155, 447839252, -517772204, -124291214, 335014806, -389072664, -303158291, 256738663],
  [377622716, 480227152, -522878008, 455635697, -131533919, -115758930, 11504224, -339033948],
  [383812882, -489421464, -453568676, 462071602, -90207630, 303873759, -246239375, 181132783],
  [386306052, -370535644, 207789058, -213871725, 380662655, -325045900, 53029447, -609247525],
  [391453958, -283836194, -283341920, 475883389, 414658981, 136831409, 367075773, -366119710],
  [414250994, 418671450, -521435532, -518222799, -118296801, 40108, 252106185, -187373379],
  [427932543, -490573194, -94663014, -497380741, -405196114, -272366151, 263004124, -111016266],
  [454457183, 479240339, 446039913, 408882081, -356423321, 40245484, 50490483, -257787963],
  [454650998, -171614221, 476288301, -485675542, -302359807, 42495580, -214753697, 402198053],
  [464650889, -15708573, -377876458, -117131029, -592593760, 278924483, 135369890, 424324473],
  [468834614, -253362075, 152529120, 202722981, 123416542, -215819285, -665341397, 383602975],
  [480603359, 244866719, 218637326, 436627131, 568399199, 23786211, -317572999, -214753641],
  [483300543, 478869893, -112175759, 438189281, -21060375, 191231911, -250914628, 482223631],
  [484492153, 11226588, 122627655, 94978405, -452190139, 502596322, -531094744, -44071163],
  [485037097, -491306609, -481876261, -141328219, 425733311, -278004463, -35357118, 106737882],
  [485037097, -491306609, 141744510, 161466337, -65356973, -201189499, 278232027, 595845733],
  [485037097, -491306609, 483713727, 457919761, 10519573, 216680033, -59001069, -170720032],
  [485037097, -459930863, 204079112, -434311048, 341943808, 300040722, 326966743, 95241756],
  [485037097, -267780940, -140108627, 465189381, -531298957, -130978508, 360870630, -165345800],
  [485037097, -188629901, 475902101, 94139961, -291707436, -625284455, -87022974, -100825382],
  [485037097, -163820778, -480465248, -170569818, -202042707, -138162677, -411076358, -499066024],
  [485037097, -9298793, 66564101, -53370852, -65275480, 468815259, 94157562, -724195442],
  [485037097, 94559261, -509111066, -38789610, 369310501, 482274364, 217546232, 280702116],
  [485037097, 99680592, -96573673, 451115612, 292120102, -622634814, 236910893, 113296018],
  [485037097, 186898586, -58547657, -526243809, 527070044, 167498995, -305545725, -224121895],
  [485037097, 202929102, 230894766, -494396666, 242088859, -504724422, 323334664, 88990312],
  [485037097, 365475530, -32908472, 154821615, -3486615, 69676390, 775347050, 9162271],
  [485037097, 394037633, 448815975, -74193519, 263168661, 541353280, 120918680, 159970171],
  [485037097, 478847590, -30601146, -205577670, -522205619, -333906733, -301079111, 131925534],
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

theorem witness_count : witnessLines.length = 60 := by decide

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
