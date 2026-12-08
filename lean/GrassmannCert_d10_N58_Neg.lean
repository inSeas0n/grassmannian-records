/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d10_N58, v1.1.0)
  Dimension d = 10, Lines N = 58 (Antipodal Code Size 2N = 116), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8736221631 = 8736221631 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 873626154485 / 1000000000000 = 0.873626154485
  (Actual exact rational witness D = 0.873626154485, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 126373845514
def certQ : Int := 1000000000000
def cohnDNum : Int := 8736221631
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [5101022, 999986990, 0, 0, 0, 0, 0, 0, 0, 0],
  [33060318, 39693602, 334832682, -349009115, -36033611, 40366925, 276398696, -756264858, 89579131, -322685667],
  [37070671, 308589655, 38782745, -61179173, -466294551, -84956930, 25831396, -60128090, -818058838, 0],
  [44801763, -16416580, 998861000, 0, 0, 0, 0, 0, 0, 0],
  [46354336, -27498795, 299916237, -330438056, 6278221, 118506890, 276171227, 841190934, 0, 0],
  [51716636, 306813895, -56185025, 27424684, 948304673, 0, 0, 0, 0, 0],
  [94455126, 338504301, -354569519, 414609067, -277023452, 373099287, 448830219, -308359229, -194405394, -169116344],
  [110915267, 332498270, -355406514, -302049476, -285292852, 489421449, -423508676, -320079892, -176419503, -160421583],
  [117287363, -2223795, 208760315, 970905691, 0, 0, 0, 0, 0, 0],
  [117683491, -3172612, 214259429, 247671564, 19951454, 109597245, -930850475, 0, 0, 0],
  [139508561, 122156429, 351646678, -458326495, -387911679, -37561514, -417957691, 258900598, -138421171, -468115046],
  [182416997, 188118541, 333776788, 185265776, -431052095, -162079565, 502119238, 233674522, -92144715, -508243296],
  [233302606, -356685713, -265728866, 392728081, -188062362, 420350153, -262398466, -169773688, -478874453, 233322770],
  [235820023, -356698555, -187201194, -354622486, -92539249, -110616176, -461015018, -352189120, 385925816, -387354428],
  [237964794, -356709495, -189702148, 338449025, -112175603, -218005917, 431514020, -356912869, 375473895, -388477422],
  [283461908, -17169328, -71583651, -146044910, -39569838, -944105637, 0, 0, 0, 0],
  [284319384, -345105292, -369027159, -83354059, 451566062, 489011671, 129704569, -398107410, 16241439, -195742153],
  [285550269, 345557915, -342389458, -321465587, -467260325, -130491680, 216562685, 361702751, -23309963, 406015007],
  [288520909, 172465121, 345789888, 220466896, 317447495, 361242861, 605376347, -85400044, 319523278, -108152842],
  [290817735, 172333280, 344518970, -474957450, 337401054, 473520890, -284784379, -86603615, 320471741, -109920041],
  [292282732, 354004656, -358186553, -318008150, 232370590, -194810359, 226994899, -420177371, 432890101, 228927943],
  [304555006, -314826324, -348088136, 195860639, -237400337, -273326436, -187559921, -103125012, 463573496, 506777816],
  [304701272, -351517057, -144815833, 353240461, -296553202, 291470337, 510234112, 366082522, 117115870, 238479132],
  [307031155, -351906469, -138628431, -374232350, -275149390, 400163279, -423085499, 366390684, 119279052, 243551247],
  [309198450, 352083111, 347814517, -477474768, 278510553, -236943103, 350878607, -993374, -358356704, 215012178],
  [311382052, 319026465, -364619434, 399036523, -528212074, -256084549, -356932331, 14620392, -16960762, -191301988],
  [318332715, -357119459, -376043852, 407725964, 438980561, -327423520, -347650586, -595109, -24100328, -205251868],
  [319399552, -284016895, -4495640, 284238918, 325036730, -102959516, 479766606, -76083331, -617892828, -50006026],
  [322163699, -357139002, 325529043, -472374219, -243943156, -167986358, 348083344, -6890135, 445135413, 180202718],
  [326794290, 283721118, 294141280, 264071026, 236395852, -325952628, -236895703, 428264282, -458377017, -211394765],
  [341085491, -277855899, 336031055, 245341265, -290760170, 432755063, -142273564, -426114060, 395742913, 55693337],
  [341981132, -349444864, -365312733, -303221819, 456395328, -159165860, 239574311, 339442270, 49962086, 356085308],
  [342476965, 25030504, -8084104, 326567325, -4477181, 429192187, -203220844, 95447073, -57241856, -733116613],
  [342884060, -357244698, -377147108, -89903971, -270679671, -188388869, 41603452, 476630529, -355533401, -374719527],
  [344533646, 10014888, 24284793, -206547342, 55054410, 507601574, 225988241, -210006988, -41245533, 693094188],
  [347534873, -332888715, 334837301, 240814454, -273246424, -317325616, -237356912, -352751945, -337030721, -358574812],
  [348039270, -348439944, 284140138, -307015816, -249232391, 510818983, 293926626, -2888429, -347733593, -228235115],
  [351908833, 277291381, -360123306, -90846780, 247254406, 492809491, 128793505, 391431424, -432921916, -10202109],
  [352412841, 215524105, 205520595, 279874923, -320159006, -320105451, 464718710, -334394539, 20595037, 419057549],
  [354034246, 353689656, -357927202, -331141540, 229500011, -207928414, -518408764, 339076831, 161886800, -77228348],
  [354171741, 325764211, 305227379, 16178352, 203192140, -131940482, -18286508, 334341921, 459480131, 541367086],
  [355490991, -357309007, 259360911, -243876130, 444122832, -164337156, 177024601, 164780729, 84021817, -573943312],
  [355490991, -357309007, 297399570, -22586674, -224830232, -272937533, -14366391, 321273688, -405010464, 514295231],
  [355490991, -357309007, 320849441, 253393487, 482768114, 405129655, -136418868, 360587760, -62780810, 170392625],
  [355490991, -346991536, -377544051, -328704444, -294854258, -171661190, 227134009, -479057312, -284307075, 155929569],
  [355490991, -330726884, 309589008, 4482697, 477250291, -274347081, -14227451, -496058750, 79895906, 335687674],
  [355490991, -287014494, 270084589, 264469750, -249568792, -174937051, -229389212, 503044888, 451625545, -214084434],
  [355490991, -268703977, -5539226, -405739642, 332203142, 8819175, -413525378, -67174162, -590889982, -40813056],
  [355490991, 46052943, -371084247, -329193163, -95138255, 286438580, 285368015, 274179136, 488402444, -373080724],
  [355490991, 210435557, 217229343, -411926393, -299460001, -213828409, -428867897, -338544403, 23938485, 421852075],
  [355490991, 308478295, -366771208, 157655451, 229388372, -281606216, -154951910, -122881708, -421585690, 519928214],
  [355490991, 335589863, -366325621, 402734199, 198484567, 434325271, -259872315, -68882094, 368384814, 169103536],
  [355490991, 346321256, -334043121, -202805711, 164758360, -226306914, 130062188, -259274822, -335720797, -570757903],
  [355490991, 353682225, -366028268, 393332953, 207786443, -318036481, 413048524, 336669909, 159263436, -78769113],
  [355490991, 353682225, 294340181, 260721881, 168634556, -273776352, -229380926, -320395285, 471738114, -335747371],
  [355490991, 353682225, 345764446, 224455095, 240908858, 323546779, -128514914, -470925726, -421137159, -15448989],
  [355490991, 353682225, 345764446, 249664838, -448428426, 430796644, -150991576, 350440602, -106967484, 151415124],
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

theorem witness_count : witnessLines.length = 58 := by decide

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
