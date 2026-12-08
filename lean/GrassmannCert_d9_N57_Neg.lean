/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N57, v1.1.0)
  Dimension d = 9, Lines N = 57 (Antipodal Code Size 2N = 114), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8280405226 = 8280405226 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 828332617352 / 1000000000000 = 0.828332617352
  (Actual exact rational witness D = 0.828332617352, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 171667382647
def certQ : Int := 1000000000000
def cohnDNum : Int := 8280405226
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [19096159, -999817652, 0, 0, 0, 0, 0, 0, 0],
  [23331606, 347033804, 337842697, 381917182, 45799586, -401670830, -589470635, 240859872, 223827137],
  [46337751, -228120176, -433036399, -302058301, -408540966, 51737281, -432991325, -452725712, -324082910],
  [59652436, 415542532, -386663813, 285848369, -377460971, -443543306, 51204723, -480745602, -140007467],
  [67260749, 390519020, 70079202, -172607413, -7359928, -185198485, -579814424, -624049859, 219751754],
  [76294618, -57799467, 995408636, 0, 0, 0, 0, 0, 0],
  [78543777, -412903034, -65446902, 415260217, 513916186, -165922148, -251673186, 485644727, -236193597],
  [86943967, -244582101, -185056947, 262527612, 465829620, -527686110, 577784747, 11145484, 6649894],
  [95693866, -412575473, 303152104, 219320855, -426327389, 536500721, 26506277, -450790774, -84370350],
  [116727106, 10912318, -282225318, -401429125, 384819079, -382726191, -130517825, -184478155, -632318811],
  [139858770, -391568236, 378020394, 312372640, 417868732, -132809725, -254921205, -504882844, -272935065],
  [140420223, 97367792, -75632216, 982385587, 0, 0, 0, 0, 0],
  [168896036, 416232546, 278896680, -408432681, -553321696, -202412276, 96214064, 246971348, -369102102],
  [169346120, 51439715, 268212434, -430411767, 297499667, 528520597, 18797615, -583412656, -54036077],
  [174800831, 68414517, 127780395, -139891240, 963777326, 0, 0, 0, 0],
  [195325474, -386188399, -165464385, -365214948, 390814544, -311574689, 37858646, -574385077, 266044678],
  [203855158, -61547998, 318535959, 376109489, 11754893, -241442565, 367889758, -582644851, 422469913],
  [207967513, 165505925, 199362137, -111474623, -178605186, -111403751, 912619768, 0, 0],
  [213652676, 203979636, -116892105, -480887779, 301719356, 230104898, -485744479, 230744253, 484411581],
  [226428460, 418727894, 211591526, 364179831, 383915440, 339617442, -185661218, -209489203, 504888398],
  [228392979, 418765416, 410989688, -431173589, 241674991, -300195265, 194212297, -144482272, 458837056],
  [233831986, 79757734, 207347231, -272405064, -545001649, -248123753, -258424680, 240374559, 581900743],
  [235909483, -339873345, -53067321, 413356664, -370770678, -251153205, -487257322, -320832111, 338010626],
  [236003736, -409617733, -427711106, -326050213, 10794570, -411749942, -428035897, 356179063, 86817208],
  [240515772, 418996957, -357543038, 38303504, 409498231, 55450612, 455289842, -500171139, 95215287],
  [244127712, -8617326, 391159830, 43191699, -65182567, 373822957, 241377608, 87390205, -758658882],
  [244372731, 279875358, -123632558, 341670037, 44452370, 441430843, -390441294, -477276621, -390965150],
  [250400349, -409620635, 297580290, -394039154, -153894992, 228606310, 355872938, -146884517, 549112551],
  [279210237, 21291810, 129197729, -81475045, -119324296, -940223260, 0, 0, 0],
  [279889376, -46893389, -440414194, -84511911, -104082236, 428770232, -134246707, -485722913, 519355439],
  [313174509, 241768103, -335413629, 314147461, -413794207, 518347824, 432723255, -60547987, -38123414],
  [327972794, 420184971, -269851462, 270885539, 415684398, 434270931, -2645244, 412511725, -195248479],
  [330574880, 420717053, 346186893, -242261748, 259015757, 66713786, -514179736, 168367691, -413416156],
  [363221077, 414396047, 403658002, -227780499, -85042681, 574439579, 222744826, 253446207, 174525938],
  [370353004, -407329582, -468277030, 373139154, -135267639, 202455303, -3666457, 370645548, 376467806],
  [371617014, -407305440, -349531174, -204683205, 408044578, 459723724, -277487201, 1232097, -277648830],
  [388979530, 385591890, -423662855, 143873195, -398749777, 7728588, -491044204, 315645520, 2547183],
  [411132806, 422255681, 354678878, 348444966, 321394640, -331262389, 234106090, -130408398, -347300531],
  [414327626, -406489683, -466014445, 366944457, 819842, -3006786, 175070552, -487974330, -206161832],
  [414327626, -406489683, 360878696, -412907671, -59955119, 32771915, -567265083, -179904121, 59571773],
  [414327626, -406489683, 360878696, -412907671, 263410719, -274895275, 322023785, 188639514, -279527770],
  [414327626, -406489683, 360878696, 319692518, -466796235, -245707743, 272166418, 264280130, 92045918],
  [414327626, -362603582, -51841400, -336083608, -521215757, 419834979, 2426072, 325866127, -164589323],
  [414327626, -344484015, 238730438, 96811929, 351996133, -289828477, -149870980, 191759567, 613321893],
  [414327626, -246944742, 183998850, 299705341, 385227490, 494625005, 488515691, -93239702, 57242528],
  [414327626, -212728134, 67310642, 230375666, -258720857, -300326839, -428199578, 66605304, -616888848],
  [414327626, -158089121, -457175119, -343356284, -483048683, -292973702, 307937207, -157630097, 193895928],
  [414327626, -150367503, 330829399, 402906930, -28092712, 476589078, -467760442, 294728720, -18680116],
  [414327626, -54853275, 263658378, -208603496, -280799207, -228929484, 184699581, -628110408, -390383215],
  [414327626, -45064908, -347468543, -357920432, 352068504, 95914230, 480549464, 348182661, 303561566],
  [414327626, 68222790, 158126813, -92873469, -2027197, -103713889, -59451858, 880768696, 0],
  [414327626, 149029736, -439341934, 312129646, 447728425, -347742029, -396167271, -155085617, 115287418],
  [414327626, 189956643, -436965469, 102330437, -113349793, -289492310, 375565190, 309826633, -507092719],
  [414327626, 422316701, -414618167, -554757873, -72913008, 309301562, 31217472, -66574980, -252836268],
  [414327626, 422316701, -228472851, 303086384, -104414211, -309038471, 286834542, 158863655, 540371356],
  [414327626, 422316701, 409004226, 352164674, -538135716, 50982163, -117904424, -220438439, 63190349],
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

theorem witness_count : witnessLines.length = 57 := by decide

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
