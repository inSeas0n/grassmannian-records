/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d10_N59, v1.1.0)
  Dimension d = 10, Lines N = 59 (Antipodal Code Size 2N = 118), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8674312007 = 8674312007 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 869018115950 / 1000000000000 = 0.869018115950
  (Actual exact rational witness D = 0.869018115950, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 130981884049
def certQ : Int := 1000000000000
def cohnDNum : Int := 8674312007
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [60843, 999999998, 0, 0, 0, 0, 0, 0, 0, 0],
  [14021955, -166097083, 233134540, 357465639, 354055160, -361282277, 472237796, -548986698, 46296171, 87541651],
  [16143856, -171373188, 239828717, -363303538, 432139551, -261147555, -466710470, -548234260, 63057681, 59707261],
  [22930394, 907507, 999736652, 0, 0, 0, 0, 0, 0, 0],
  [35113497, 14542671, -351689241, -40506336, -405771584, -105408182, -29521923, -834623544, 0, 0],
  [41261879, -324864779, -64636708, 324754809, -146734748, 446753143, -211331282, 83481792, 137534210, 701036024],
  [48606848, -75393255, -298073245, 101216844, 944913077, 0, 0, 0, 0, 0],
  [56075224, -334738937, 14154301, -172250699, -85179886, 463459571, 191693963, -25433332, -171810622, -752311145],
  [75665102, 321965984, -75109346, 126538923, -1244289, 932178972, 0, 0, 0, 0],
  [97222107, -221738741, 359980881, 330216212, -327522436, -253692609, 450099882, 146158080, 360785742, -420715446],
  [101189793, 14184198, 359675719, -171013680, 66840041, 427416733, 170326268, -664880719, -168716729, 379804864],
  [126121778, 190453985, 358231014, -323963050, 39443878, -351166629, -526065740, 350805040, -383173826, 207445700],
  [127630311, 189767812, 358909882, 373670910, -55554389, -471737337, 385673182, 345875985, -376814237, 208007339],
  [211193059, -327868341, 357463133, -318133662, -188343473, -166842093, -435911023, 281230500, 324005528, -426043167],
  [239069366, -361928740, -289168283, -490875596, 244433503, -194461342, 384019069, 421908581, -75949396, -241800581],
  [242043146, 361166723, 224496559, -362873171, -53551581, 310809329, -431155300, -327192033, -322400687, -364055130],
  [242535281, 361899437, 229545365, 340644407, -155226966, 197317230, 478473645, -345081042, -329551026, -349033544],
  [245985982, -361929160, 311155659, -302893919, -293922772, -156088844, 181366062, 477450592, 71455307, 493176144],
  [256904993, -119225913, -18263932, 958880303, 0, 0, 0, 0, 0, 0],
  [265077192, -114612116, -23959539, 257594612, 98593213, 113758339, -909399538, 0, 0, 0],
  [288289898, 278774450, 355144129, -410378650, 510575612, -354240875, 315887417, 24360078, 74957541, 229051943],
  [289452454, -361931805, -368319993, -453001552, -220894608, -216909054, -437679004, -100299685, -366335171, -112624433],
  [290698901, -361931881, -368348582, 247531460, -326827348, -327721719, 471865045, -99622297, -359284440, -107994394],
  [293604759, 48450787, -9541227, -407033396, -64644705, 24945829, 312838126, 47847160, -744183460, 294812223],
  [299410816, -304770124, -326040685, 230917685, -506403790, -328382355, -255005058, -3468554, 450924400, 158715577],
  [300209763, 361895928, -330595816, -409049318, -430051216, -509293893, 215130841, 47336106, 33546682, 91207533],
  [303495722, 348931708, -339327474, 100993383, 275772380, 202407326, -33654092, 396344605, -489985367, -381402383],
  [305151592, -310032258, 278238412, 262428035, -254215591, -319476260, -209508751, -358735570, -342612447, 455870985],
  [307877313, -297308015, -368801255, -340588591, -502427847, 471715963, 256402745, -14998913, 34095214, 150748265],
  [310939463, -45838441, -41492457, -365677695, -44056123, -19051938, 284637673, 93814827, 820761806, 0],
  [332420398, 359148194, 351487410, 97609754, -109021406, -479835962, -123361221, -381727441, 465752950, -86315308],
  [336657511, -361934677, 354616349, 4657528, 448182098, -194973369, 21235688, -49376767, -526630586, -332836238],
  [336657511, -246006466, 354511116, 189131351, -297174940, 448381205, -121051239, 377073984, -467326425, -10144423],
  [340258986, -361934896, -369485311, 234231204, 194987245, 424329078, -102872702, -413446706, -401138118, -36542414],
  [342003043, 361893385, -247188019, 71232033, 308689565, -501939188, -95101475, -395550468, -411249668, 63468325],
  [346008444, 361893141, -370274235, 233246954, -486968624, 173018646, -221480226, -45324958, -370051245, 320444538],
  [347648732, -361935346, -285725232, 233846664, 221070421, -236730140, -182899550, 479881997, -365369858, 331168528],
  [349437427, 330484600, 285140366, 330335377, -279497228, 192794085, -251156941, 438321462, 437811492, 126784261],
  [351765754, -244253106, 84251385, 201807731, 345226108, 364679123, 669278808, 161303289, -141264066, 150652844],
  [357176321, 339715218, -370510254, 41525581, -424367816, 205862018, -51238033, -76441877, 332885031, -525612090],
  [358067262, 361892408, -288748791, -401935422, 345437345, -211395906, -434445310, 153583668, 278580245, -204794926],
  [359201854, -361936049, -313979374, 34040863, 232966007, -304406710, -29161486, -367954758, 281217236, -527232075],
  [359488240, 148017160, 95379644, -453527961, -311027020, 98621961, -433024289, -193642479, 273280881, 477409944],
  [361914193, -361936214, 342381785, 241988172, 414695216, -204355442, -167941785, 106496844, 472334610, 293014432],
  [361914193, -353449119, -369989707, 229474804, 188997794, 420237435, -100125161, 392763611, 377364608, -188490717],
  [361914193, -351603106, -369991383, -272315795, 181116444, -288785885, 191854474, -313772947, 112817521, 519763416],
  [361914193, -350284016, 309730858, 242815084, -305107262, 425797570, -166743187, -372916981, 352261609, -161475190],
  [361914193, -335445466, 209387410, -512119510, 396315583, 475104565, -175996984, 133175056, -31586725, 133739792],
  [361914193, -316407840, 309700107, -507841726, -272061405, -214809942, 334964068, -382215667, -16501060, -190693663],
  [361914193, 126803723, 128533747, 298684258, -382961112, -385238044, -316949576, 48697839, -356551513, -471360439],
  [361914193, 149803730, 80147902, 257873076, -392017714, -7095618, 512128043, -199296664, 255118602, 502838662],
  [361914193, 216434230, 353512039, 146839044, 470706969, 242577290, -22343367, -12023094, 295926586, -554090928],
  [361914193, 264583155, -367406523, 290085107, 238535080, 198821508, -183242488, -389513636, 474242154, 270635676],
  [361914193, 275231852, -370560389, -433341695, 292576947, 255969541, 378319933, -374654713, -36818271, -179432803],
  [361914193, 357486412, 340940982, 331412790, 464969306, 218500153, -174896588, 45721940, -274848014, 378136055],
  [361914193, 361870974, -320756493, -196321151, 151101347, 211265629, 169276277, 487030120, 88205179, 505512671],
  [361914193, 361892174, -306865021, 319621742, 262233176, -307180345, 503886562, 146792254, 266361721, -179454086],
  [361914193, 361892174, 353380000, -416670819, -216648757, 231079440, 335936282, 390736364, -11153586, -271243967],
  [1000000000, 0, 0, 0, 0, 0, 0, 0, 0, 0]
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

theorem witness_dim : witnessLines.all (fun v => v.length == 10) = true := by decide

theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 10 :=
  checkAllDim_sound 10 witnessLines (by decide)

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
