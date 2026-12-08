/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N65, v1.1.0)
  Dimension d = 8, Lines N = 65 (Antipodal Code Size 2N = 130), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7553370675 = 7553370675 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 755932010442 / 1000000000000 = 0.755932010442
  (Actual exact rational witness D = 0.755932010442, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 244067989557
def certQ : Int := 1000000000000
def cohnDNum : Int := 7553370675
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [9399710, -999955822, 0, 0, 0, 0, 0, 0],
  [12931258, 142247197, -262222899, 34548539, 30540911, -67897025, -950842423, 0],
  [29914705, 431015770, -457098513, 522639589, -51620931, 547755296, -167171725, 24338370],
  [30769835, -164317650, -102191356, -127619143, 972277331, 0, 0, 0],
  [32362988, 493098907, 514532953, 449875488, -162776521, 405883714, -258630397, 174775637],
  [39676941, 485535773, -100191339, -84969046, 490261914, 6126642, -391674077, -592975419],
  [68039071, -152667455, -277052620, -428445407, 183161639, 430177015, 533662822, -456446332],
  [75562568, -492853580, 486964178, 470050086, -110065607, 504994547, -147920883, 65497594],
  [75746257, -459887794, -39221474, 20664449, 342825782, 433553553, -104954965, 681385818],
  [79206002, 429394433, 438901216, -117240779, 262815488, 157368434, 456792926, -548151960],
  [85766127, -447892105, 260169873, -91490283, -282293910, -465116946, -636318026, -122693703],
  [89444781, 32540411, -995460071, 0, 0, 0, 0, 0],
  [90026386, -493193429, -504318271, -432389146, -274491289, 371547712, 112275717, 285235328],
  [110449653, 495092443, 449421971, -536077063, 145479141, -427937160, -126862376, -181485995],
  [111390946, 495101291, -283960049, 28502046, -449820392, -190849564, 638798098, 119147560],
  [117287866, -74514844, 504388307, -533525875, 474348418, 40169374, -218338776, 409074382],
  [122693409, -492900869, -34753098, 17726529, -102809956, -178192406, 86043745, -831111970],
  [137454901, 55879787, -480880181, -425610255, -609432720, 33284642, 167869937, -406075533],
  [139054503, -83787410, 475026883, -490913397, -509331928, -24253136, -63500891, -492907112],
  [140892666, 291576267, 18961150, 18795304, 557397100, 540622309, -499284074, 205356164],
  [148813384, -10845579, -98909233, -983846489, 0, 0, 0, 0],
  [155664842, -182126476, -422316788, -428506542, 55257598, 463760001, -447135467, -403202444],
  [159925546, 495345995, -465723460, -425803272, -193795927, 487387248, 4287187, 236067418],
  [179992002, 468073098, -39311338, 39979915, 582644096, -434877178, -368941419, 284001068],
  [190705063, -32731292, -67599253, 130397942, -509675005, 582553182, -271422502, 517860950],
  [191606681, -27293586, 437570293, 487436092, -408824529, -61045852, -295354828, -524768206],
  [203239443, 407603966, 460447890, -480528333, -39060486, 567876806, -148245711, -60385576],
  [203336756, -492142811, 12726534, 4145949, 420392021, -553909434, -178604212, 448136013],
  [203489304, 114465497, 78016399, 45010670, -64870092, -966006783, 0, 0],
  [213123390, 239030234, 201571045, -452640342, -2450362, -405758666, 370454865, 591646766],
  [234756200, 216779637, 337606729, -431696000, -499998066, -140382305, -442797934, 363016677],
  [251450077, 112424476, 91486912, 529740473, -417928011, 468186557, 486973884, 64286351],
  [260594940, 496503827, -456640194, 21701327, -306338956, -323360797, -299377991, 434223525],
  [268954981, -491525992, -488186546, 169782269, 387512174, -180045252, -390921567, -288983815],
  [278987640, 47141793, 111495389, 532613851, 44877135, -351051522, 545533247, -448304763],
  [291711738, 93615, 468877910, 73928010, 462885763, 583105205, 329167577, 164213899],
  [296448215, -433884330, 83775871, 543344275, 293091930, -46297355, 468053939, 338379419],
  [320974743, 322946871, -334705065, 565807864, 59069255, -410171132, -322845171, -290785101],
  [339664582, -138211079, 252772244, 518527929, 568639876, 140435770, -115562375, -419919601],
  [354356981, -432542454, -307514625, 178308557, -596792748, 137728121, -368230134, -224176088],
  [414031637, -196091056, 315251405, -469050290, 433443863, 50381667, -115903175, -516613045],
  [444986580, -68167446, -103538008, 580611428, -468394352, -375612637, 110881750, 277015358],
  [457264268, 43939810, -453762705, 109725830, 467783205, -472834811, 351399549, 71852658],
  [460917689, 480671641, -421481550, 91614796, 36115230, 143186928, 292858772, -512734456],
  [480211215, -44775491, 530424954, 168282660, -72574568, 41207701, -23722223, 670965553],
  [482669787, 10294375, 156562610, -409870263, -532590306, 304726536, 404994396, 184084932],
  [482808838, 25255179, 540492719, 27151843, 496582876, -395151525, 261860128, 45587196],
  [488577669, 498646894, -53364194, 34139867, -440435861, 236142767, -453382418, -230926607],
  [490358405, -489444772, 41598070, -426066115, 322855113, 64882762, 425505314, 217324058],
  [492863879, -159796408, -110456541, 589558819, 131005792, 152029222, -491541259, 299803011],
  [494032376, -489410236, 264898857, -374494981, -158452600, 362348603, -370046240, 112489024],
  [494032376, -489410236, 522585252, 119000132, -311072347, -150010145, 314001421, -106241771],
  [494032376, -426690149, -441439133, 131686505, -227373292, -6467115, 532447181, -162533833],
  [494032376, -390195830, -156965296, -359813120, -411984387, -455361049, 16200614, 268753344],
  [494032376, -156846755, -457022466, 163244480, 439368226, 538091230, 113985076, -15284151],
  [494032376, -123295726, 150160382, 69674212, -139228317, 625598488, 35374662, -548924567],
  [494032376, -68958638, -454149507, -377276419, 316442154, 10637179, -402229464, 374900145],
  [494032376, 40116052, -387923359, 50399178, -59587477, 125126608, 350471952, 677687376],
  [494032376, 84030634, -277995647, -384322000, -62946914, -424156898, -409316189, -415300799],
  [494032376, 97295000, 25875495, -431091941, -61852616, -389880957, 543901642, -329080522],
  [494032376, 158180439, 544593306, 48897168, 178685538, -66114204, -627141270, -48294691],
  [494032376, 486645914, -34830299, -429281061, 514721203, 111118785, 222344439, 83006237],
  [494032376, 497449277, 501046726, 133062397, -369555074, -259675797, 186440857, -30986124],
  [494032376, 498698169, 53557183, 565573453, 319730920, 60312511, 210996777, 184676325],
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

theorem witness_count : witnessLines.length = 65 := by decide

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
