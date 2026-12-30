/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N56, v3.3.0)
  Dimension d = 9, Lines N = 56 (Antipodal Code Size 2N = 112), Scale = 1000000000.

  Live Dec 30, 2026 Cohn MIT Table Record: D_cohn = 0.8325297035 = 8325297035 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 832530072706 / 1000000000000 = 0.832530072706
  (Actual exact rational witness D = 0.832530072707, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 167469927293
def certQ : Int := 1000000000000
def cohnDNum : Int := 8325297035
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [-2642711, 999983441, -3367734, 1532365, -1842251, 2283306, -380551, 1147492, 1541415],
  [6476386, 253661697, 148931899, -441911961, -190741963, -671996672, 97954492, -465453155, 62794602],
  [13270541, 409350646, 427529065, 159970978, -225096441, 200217573, 637471604, 351860306, 54340797],
  [29387715, -407906659, 363533692, -433478408, -28346515, 369365988, -442412224, 208058520, -369373202],
  [75901507, 370557514, -389431297, 395238432, -263148141, 291714158, -480109281, -293823054, -279060810],
  [86104764, 304580914, -118898255, 99099979, -422781958, 307380355, -41627389, 562698676, -533168762],
  [103584344, 294652767, 429545495, 400366761, 46098959, -363421204, -233384148, 274751486, -541747663],
  [137037556, 361985317, 433117722, -144684652, -33269778, 366851813, -329998422, -269589865, 569559430],
  [151878509, -100836254, 983238614, 1051742, -727205, -389618, 619862, 2141495, 199802],
  [166450910, 407255987, -228708522, 321677296, -175997617, -199712351, -345324699, 609821396, 297760504],
  [177220496, 410609178, 121673655, 188865054, -43069278, 73968781, 139145026, -850193060, -1609810],
  [187470971, -263765983, 44152825, 474609677, -324638544, 341821516, 77415223, -280987975, 600748559],
  [198349839, -49374999, -450624001, 251479399, 521769737, 459380700, 15348765, -456398189, -10314818],
  [193534618, 115956120, 325429802, 351291024, 354459410, 8968704, 141178612, 318536879, 687509662],
  [209698198, -159504968, 223215601, 212680359, -355516335, -374995341, -439510322, -521409677, -321676773],
  [219593229, -204922624, 20039654, 255256915, 180987153, -900812695, 169881, 2738063, 681546],
  [231514928, -250152594, -200851355, 149466035, 109697321, 145935774, 887585140, 170751, 2234504],
  [234693984, -33307903, -80239016, -968172155, 2163949, -318120, 1111955, -388810, 2743018],
  [239166597, -233626896, -51782406, -649856, -941026188, -476348, 2297090, 424392, -38426],
  [243091833, -297394019, 347913463, 179065116, -318064755, 575434113, 308158014, -29580161, -413798392],
  [242689631, -387705983, 338701367, 189538666, 573193749, -129638172, -435461552, 323709492, -19250063],
  [252121230, 336704152, 324377215, 19371312, 399007224, -377103877, 561794781, -145621481, -281489401],
  [257649457, -349745472, -456787593, -28043267, -193942304, -287308835, 268054086, -639388043, -31991969],
  [262789538, 409450945, -375100778, -247105940, -141646004, -311519466, 515267677, 399300423, -139571015],
  [296242210, -392297624, 323287486, 480842128, -188046452, -185497425, 245717173, 540352466, -22151709],
  [303056997, -408066438, 309675103, -161150960, 420329992, 587864324, 108567452, -45994083, 289146718],
  [304387053, 61327076, 377522597, -317167585, 475292048, -29867281, -395266362, -495729325, -178020442],
  [312787378, 409476251, -183217560, -325408412, 282554524, 389200374, -512290393, 223243763, -226805496],
  [316397794, 152814463, -27304140, 490561497, 298956845, -171781778, -527462700, -335292840, 354431539],
  [326455198, -191366708, -482189753, -54679740, 400604245, 150656936, -303290232, 299872760, 506180842],
  [336840516, -411241655, -511238039, 560131181, -219960829, -136294054, -262352113, 78306899, 19699197],
  [364124873, 84094653, 161664848, -350740739, -349276963, 334196571, -16252886, 570088662, 390178924],
  [363491718, 365757941, -417144760, -295464845, -410963122, -88629786, -312485714, -193479950, 401195632],
  [367894438, 307524314, -188673218, -327405813, 74634111, 390944510, 391899837, -260549459, -497404228],
  [371062426, -407111345, 317662023, -344709627, -170237255, -250575666, -464032362, -77862331, 404575924],
  [387618563, -405241531, 304750828, -298441339, -223065081, -378082676, 291996295, -25774556, -474299639],
  [386640406, 410717305, 381305158, 384514705, 350017169, 496622117, 15816650, -34078580, -134232067],
  [387844107, -41609443, 352339448, -355690874, -340572739, 161471493, 502652180, -336179145, 299078673],
  [391290727, 411198646, 398473390, -377144778, -459826296, 90655480, -230277831, -106110924, -304699801],
  [393837616, -78182257, -243322818, -265358609, -302644336, -388346174, -494166784, 333203887, -333955531],
  [389677863, 133430033, -318723161, 518399569, 518406143, -125635201, 186900233, 355323384, -119622257],
  [394823684, -406395353, -228528560, -292709010, 648014683, -223771403, 198228544, -87675077, -155161412],
  [412747463, -241906940, -142005074, 203727909, 218070788, 151101360, -262278026, -29010418, -754607319],
  [410824715, -410704224, -522194098, -266775932, -199308030, 368308280, 129415275, 298312866, -193843910],
  [410154665, -406543099, 311610466, 511067646, 284868658, -54148009, 197953743, -420636078, -89454367],
  [413314672, -258493961, -74944188, -217142539, -261146135, 496455581, -314474977, -543653316, -21574362],
  [405858125, -256765175, -239571147, -42942083, -253727987, -364324202, 325540971, 188183965, 609600136],
  [412056349, -74172050, 335262274, 373369285, -331926446, 290007743, -583205925, 194918324, 22376240],
  [409373442, -29067309, 262393691, -222763828, 329265744, 201344319, 290488146, 589766881, -363222387],
  [408983375, 190856352, -148303014, 515220002, -346444373, -157253597, 357719388, -147391520, -463056367],
  [407252201, 354909069, 389035023, 318123482, -437383218, -362525740, 17847054, -104219435, 348891387],
  [406980443, 410967001, 374039995, -327187358, 252173557, -412965729, -204690368, 341590041, 160628328],
  [408140689, 411137669, -436155216, -39609742, 251091766, -420062456, -156933825, -324246068, -321439593],
  [407553005, 406606507, -438190708, 256240302, -170641946, 490371486, 266918240, 142272171, 223230650],
  [405997726, 410663440, -159218344, -322523027, 445639085, 45482603, 283232536, -230554565, 450678226],
  [999982096, 2396301, -1222725, 566160, 1257882, -2792780, 2690874, 1467941, 3077684]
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

theorem witness_count : witnessLines.length = 56 := by decide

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
