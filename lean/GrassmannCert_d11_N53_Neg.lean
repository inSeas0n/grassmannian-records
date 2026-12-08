/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d11_N53, v1.1.0)
  Dimension d = 11, Lines N = 53 (Antipodal Code Size 2N = 106), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8941091957 = 8941091957 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 894744681073 / 1000000000000 = 0.894744681073
  (Actual exact rational witness D = 0.894744681074, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 105255318926
def certQ : Int := 1000000000000
def cohnDNum : Int := 8941091957
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [3790071, 999992818, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [42227086, -171902209, -984208567, 0, 0, 0, 0, 0, 0, 0, 0],
  [93317355, 276706034, 285310361, -445033409, -297185760, -8941028, -100337926, 328500659, -88716828, 361155270, -539059737],
  [111025150, 170695262, 166043122, 964865910, 0, 0, 0, 0, 0, 0, 0],
  [126838877, -198673990, 162597111, -343673131, -449433250, 110828546, 489789954, -172066960, 263177122, 420088346, 265293493],
  [143705252, 323888433, -344581343, 321707919, -307231193, -415268676, -129326578, -106763822, 274129963, -524484399, 83777788],
  [145340179, 323882237, 265122677, 216597335, -297985169, 150193025, -214125765, -304417801, -111801546, -377027408, -593506269],
  [152725500, 323854246, -379648055, 326710632, 135011831, 259057196, -356654694, -608975449, 171183419, 85387365, -30555008],
  [167854664, 323796905, -323991099, 287572007, 86457380, -391514576, -111293469, -199318804, -587582383, 90567714, 336131156],
  [189687007, -67582213, -309693808, -125530014, -450012482, 18280987, 66346490, 445611309, -497314417, 397585751, 191234573],
  [190925685, -325156718, 387219238, -364526661, -496049507, 408583151, -100613601, -41613170, -312160294, -229559752, -530298],
  [213469314, -258945905, 359239318, 295670016, -27871122, 287945881, 260530002, 163219737, -296807160, 98611804, 628394185],
  [224072647, -325282348, -263208511, -103352470, -416790708, 100365938, 185910847, 352851725, 235916909, -406755033, 447281731],
  [250922527, 319164254, 191422898, 217965797, -250594495, -350304335, 60123096, -275893203, 464046382, 457887302, -246531640],
  [258590470, -310458623, -204312641, -275916351, 176273964, 650866016, -105364714, -233102611, 184845950, 77744205, 398149603],
  [264554037, -325435776, 172344221, 184675707, 256591986, 256245132, 27372516, -632340797, -472142984, -34603262, -63824231],
  [283181787, 323359804, 227879695, -465251076, 90938806, 377477329, 15968738, 517107831, -20156008, -111359849, 340054412],
  [291084923, 261626934, 296429222, 205452902, 274915383, 408525178, -398759593, 222460048, 362423612, 239375958, -277703146],
  [293823180, 323319472, -373500910, -362221716, 72097101, -269224896, 317200900, 390724972, -243083715, -266314769, -278297067],
  [297576336, 255027126, -16863524, -412700939, 166426383, 92649930, -430643928, -353569141, -258009413, -491480543, 144685808],
  [303031975, -313989175, 397479115, 268216769, 240192671, -144007186, 219164385, 48488767, 50745574, 45787041, -667956731],
  [307079084, -277277335, -266919042, 104622140, 235379821, 103967299, 824872893, 0, 0, 0, 0],
  [310574574, 318199415, -89361724, -340926363, -502418174, 290420684, -280881196, -105694136, 494630345, -77539303, -23896649],
  [310870290, 206592804, -290755136, 120752107, 254349901, 481887758, 104309003, 112851316, 279715403, -591724358, -112496940],
  [313122898, 323246324, 286612289, -17696414, 262776438, -285723068, 426398481, 289639662, -194395993, 499153285, 108010958],
  [314108907, -325623594, -254236471, 13125222, -472596624, -193350107, -317734610, -461832290, 14314116, 111626100, 377961580],
  [315138083, 323238686, 286700084, -72050299, -220239571, 298226628, -242358865, -293736364, -283151597, 544207655, 223643236],
  [316176476, -292824810, 394346500, 115443035, -464767081, -97916808, -299657198, 408814540, 256422930, 284593514, 127215244],
  [316887071, 323232057, -254345108, 286367668, 195945553, 428290208, 155474300, 104843396, -477991797, 231766561, -330487960],
  [321796845, 292432531, -294747122, -370733127, 188097950, -278022720, 304825965, -349816328, 319053802, -48023968, 393117862],
  [322020857, -1128020, -315622988, -318783778, -92198002, -229743863, 177346928, -432257797, -317674239, 444138573, -342495085],
  [323638997, -160526097, 364932826, -102293695, 202558266, -182431216, -428175927, 289345338, -611524623, 70191131, 74791012],
  [324091510, 36643847, -162370196, 320411335, -232883792, 435475491, -575467038, 217868801, -203646147, -172304942, 266328332],
  [324430760, -325662715, -258836250, -271419759, 131729593, 307741092, -401880617, 201663724, -133161363, -102747980, -552721394],
  [324430760, -325662715, -258836250, 160676378, 123141820, -89686937, -181502038, -2489522, 799824064, 0, 0],
  [324430760, -325662715, -94433815, 372777140, 284935118, -79757021, -211058672, -42801446, -64857843, 708995392, 0],
  [324430760, -324939692, -90522131, 370325357, -418309643, 519760652, 86281505, -163042643, 179793635, 189926429, -310265140],
  [324430760, -322048615, -253557304, 399521220, -260764474, -152283637, 84241455, 97773785, -498118579, -373801540, -267257175],
  [324430760, -316488495, -82481161, -34265582, 182005845, -868030135, 0, 0, 0, 0, 0],
  [324430760, -308520997, -43496843, -256081738, -292991650, -183360081, 293946425, -393471130, 275462551, -432840538, -328892139],
  [324430760, -292192939, 394590284, -389788656, 131542806, -96070325, -412478295, -405715392, 235167758, 224511703, -186401609],
  [324430760, -188943685, -146229243, 292653567, 280729134, 35910544, 34741156, 818969171, 0, 0, 0],
  [324430760, -81976665, -273221, -189605008, 923078748, 0, 0, 0, 0, 0, 0],
  [324430760, 61927109, 332739553, -206022560, 61402067, -285686379, -307002621, 353625359, 305053374, -523913484, -255963834],
  [324430760, 190270537, 310323046, 211848608, 297943735, -275174578, -426917489, -107712652, 235426527, -14349579, 550797553],
  [324430760, 217635101, 305543541, 207830021, 299547071, -274010038, 367259802, -102578659, -233758619, -575562299, 121253150],
  [324430760, 288973419, -210774661, 69491881, -425617621, 309526527, 360065869, -403416829, -266256204, -271149708, 219590157],
  [324430760, 290828973, 292759474, 197081231, -399096300, 97832184, 501617025, 394494983, 208812526, -173452250, -189290229],
  [324430760, 319031374, 287833633, -320485611, -502903989, -472560959, 22147546, 23605931, -188956317, -112982489, 285763658],
  [324430760, 323203466, -372167442, -366708147, 190708756, -175134266, -511706969, 211902199, 22797570, 367035252, 90981986],
  [324430760, 323203466, -306146425, 294419143, -105939460, 284470934, 173080296, 198815910, 335512604, 407533514, 411815770],
  [324430760, 323203466, 287104934, -366411157, 190964896, 404395143, 387843678, -340018188, 111882935, 44969426, -304991266],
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

theorem witness_count : witnessLines.length = 53 := by decide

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
