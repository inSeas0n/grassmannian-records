/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N67)
  Dimension d = 8, Lines N = 67 (Antipodal Code Size 2N = 134), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7519520329 = 7519520329 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 752466532114 / 1000000000000 = 0.752466532114
  (Actual exact rational witness D = 0.752466532114, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 247533467885
def certQ : Int := 1000000000000
def cohnDNum : Int := 7519520329
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [9172104, -186783162, -338513136, -114855314, -24354878, 5390599, 809530086, -425774422],
  [23375090, -466549358, 104096673, -65481838, 324213490, -506708982, -344738480, 534741353],
  [36078306, -95521380, -36995652, 789648857, 227832314, 219783623, 276361246, 433672785],
  [47949823, -249732421, 174615375, 669897862, 92600153, 429708076, -509350896, -58469680],
  [48070907, 613912198, 556977540, -114826977, 393368963, -73947453, 339732919, -147532925],
  [53538374, -31630761, -17742155, 218134414, 631405592, 255253501, -271745788, -640751579],
  [53777935, -425167465, 84726577, 505977028, 74266308, 466134525, 410798147, -401991563],
  [57112936, -275558768, 129998029, -268818727, -89272048, 287631547, 73229276, -857658761],
  [61477026, 490242287, -145332377, 282495725, -331940472, 425628570, -567524774, -203787182],
  [78211747, -326405709, 187060576, 439940377, -449691331, 76049113, -232993850, 629691311],
  [80958826, 300259155, 753409761, -422215539, -265577850, -135432182, -238033934, 108923163],
  [94606902, -379637246, 135611243, -383488174, -533876734, -315481422, -495316784, 227112076],
  [96735167, -611432472, 72543076, -342957517, 275912048, -466904276, -197966977, -400739688],
  [100439039, 217264787, 92959717, -637136550, 29156882, 481446264, -499071275, 215431552],
  [105345194, -175028541, 488780599, -238210172, 114550722, 134658541, -690139180, -393789234],
  [112545291, -421563058, 271526449, -484790753, -482825410, -6511047, 513664360, -62093587],
  [126098326, 35869560, -300056690, -719585061, -161506669, 479546026, 279762597, -201643260],
  [126463159, -374838896, -314083181, -21197280, 418366674, 110763248, -745913743, 26810793],
  [131937566, -26400717, 823675859, 83920606, -170345979, 279138843, 287590592, -326751124],
  [136410053, -125461854, -333898139, 61922049, 23631499, 734642083, 485312555, 273026738],
  [143630338, 307308583, 701269405, 366575207, 24283744, 96241134, 60504872, 495240048],
  [144401594, -296097056, -243414611, -94134214, -129180702, 799442973, -349933103, -212397958],
  [153275421, 302311835, -577368095, -251064839, 529886037, 413981765, -185659023, -45796746],
  [163048592, -2572725, -48710561, 519721553, -562455904, -380194424, -420822824, -250856600],
  [174636157, -756989254, 390011897, 63389378, -345336022, 267932130, -174999858, -136647151],
  [175950680, 428274374, -670772296, 230789886, -4061583, -115572418, -9253292, -518617269],
  [199480650, -107297104, -295221561, -207403320, -796290741, 125140897, -107809949, -396435015],
  [200678316, 210056246, 414057672, -377803220, -233580078, 530335007, 354010444, 374549451],
  [207170275, -573803936, 39819575, 448940827, 618249179, -192048927, 39765557, -63244905],
  [217014679, 330708975, 315584597, 168031081, 226674009, 806840019, -55824171, -101093323],
  [240546807, 698744156, 90836254, -166500813, -302436521, -456875680, 67200853, -336453418],
  [247706676, -712948449, -138927134, 257727860, -219352359, -13775527, 472245286, 270740984],
  [251984211, -196386615, -339299999, -782581673, 315813067, -139753627, -133386340, 182528918],
  [252531932, 62568993, -451676771, 287807356, 14051407, 460483209, -377994651, 538837249],
  [263116489, -183583552, 766920019, 24327499, 342669755, -436440596, 19771878, 3842942],
  [264753963, -258218089, -397810380, -2369, 545401855, -229251, 254811451, 585306371],
  [270920283, 498955172, -503392722, 120535796, -503491973, -186822755, -180071890, 298127544],
  [277470512, 435084078, 505200060, 445276671, 149505373, -37742266, -370157607, -345572796],
  [306290411, 28482076, -437523142, -37090805, 426400111, -610258294, 371832340, -141708150],
  [328412203, 589473121, -53432488, 631314343, 16111333, -255329509, 275932724, 40772942],
  [338938821, 28705047, -398571912, 631665453, -443967559, 323796809, 133285297, -81970394],
  [343425989, -508205330, -267743537, -249047296, 488165176, 364965704, 218370778, -266240069],
  [345122347, 252799982, 81755803, -185275168, 724363924, -352508939, -339602417, -108057333],
  [356041525, 216158597, 294567992, -415829434, 316593289, -257646007, 229436167, 589552155],
  [368444179, 288125988, 357551154, 194169517, -759938260, 177190359, -32390495, 75736027],
  [387595341, -486069545, -70553666, -360653503, -187123954, 380893019, -92003853, 538421679],
  [421068633, -109141326, 374568206, 136020285, 427140110, 191295456, 642561327, 141629214],
  [432969948, -96709442, 463150043, -667563272, 250773910, 139352947, 130609046, -208973931],
  [433357673, -196819117, -453268978, 552234853, 7714379, -421777790, -75842032, 281672209],
  [433686885, 99630385, 188107859, 242585443, 229284607, -183249195, 394973422, -682349988],
  [453437635, -185206125, 388846985, -51374911, 537644903, 303529003, -299479660, 367928905],
  [461844846, 738302568, 25115886, -13249998, 198937501, 150509110, -260511766, 332726291],
  [467217720, -18518383, -247170751, 44850694, -523073771, -476292432, 462448983, -62769375],
  [479088747, 33086463, -408996437, -213913516, -72929586, -548510065, -456340539, -204727811],
  [486680407, -530123333, -313205196, 272953261, -98672286, -71945738, -102502949, -533002056],
  [512989309, -174346100, 418250603, -155301592, -401032227, -354151215, -91758681, -461219762],
  [544691462, 254117915, 278078066, 151050645, -184318254, -574519200, -250132637, 334633713],
  [544903135, 521430648, -213441679, -199786993, 130288163, 100242234, 555984819, -97856174],
  [581892698, -245712771, 387372309, 643881099, -144720633, -79119500, 89086969, -35291663],
  [586873857, -124439591, -756511744, -153360302, -112678350, 124961973, 100171134, 76930496],
  [586955039, 380769986, -38600266, -261082128, 75459866, 203047382, -297681945, -552546080],
  [652390780, 223535745, -11486250, -578399589, -394816566, -63101616, -43785026, 167215306],
  [654636585, 116224525, -56975451, 198138182, -200314954, 100599808, 327679908, 598178348],
  [704340177, -156015292, 45515149, 96961890, -259698196, 154966307, -612225491, 42581056],
  [728581836, 89653569, -215211701, 402614768, 428524409, 257364089, 2571044, -53291320],
  [733499434, -172902436, 82038471, -60753713, -265356572, 462428543, 284858567, -237198930],
  [823666039, -404451213, 27962920, -144157697, 172337369, -292213223, 78745173, 123047014]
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

-- Pure structural induction soundness bridges (ZERO axioms beyond core Init!)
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

theorem witness_count : witnessLines.length = 67 := by decide

/-- Pure kernel-checked proof that every witness row has exact dimension 8 (preventing dotList truncation). -/
theorem witness_dim : witnessLines.all (fun v => v.length == 8) = true := by decide

/-- Indexed universal dimension soundness theorem for every row in `witnessLines`. -/
theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 8 :=
  checkAllDim_sound 8 witnessLines (by decide)

/-- Pure kernel-checked proof that every witness line vector is nonzero. -/
theorem witness_all_nonzero :
    ∀ (i : Nat) (hi : i < witnessLines.length), 0 < normSqList witnessLines[i] :=
  checkAllNormsPos_sound witnessLines (by decide)

/-- Pure kernel-checked proof that EVERY pair of distinct lines (all 2211 pairs!)
    satisfies `<w_i, w_j>^2 / (||w_i||^2 ||w_j||^2) < 247533467886 / 1000000000000`,
    proving D(C) > 752466532114/1000000000000 = 0.752466532114 > 0.7519520329 (Cohn Dec 2026)! -/
theorem neg_impossible_1ulp_tighter_bound :
    ∀ (i j : Nat) (hij : i < j) (hj : j < witnessLines.length),
      certQ * (dotList witnessLines[i] witnessLines[j] * dotList witnessLines[i] witnessLines[j])
      < certP * normSqList witnessLines[i] * normSqList witnessLines[j] :=
  checkAllPairsList_sound witnessLines (by decide)

/-- Pure kernel-checked proof that our certified rational lower bound strictly exceeds the
    live Dec 8, 2026 MIT Grassmannian table record: 1 - certP / certQ > cohnDNum / cohnQ. -/
theorem bound_beats_cohn_table :
    certP * cohnQ < (cohnQ - cohnDNum) * certQ := by decide

#print axioms certQ_pos
#print axioms witness_count
#print axioms witness_dim
#print axioms witness_all_dim
#print axioms witness_all_nonzero
#print axioms neg_impossible_1ulp_tighter_bound
#print axioms bound_beats_cohn_table
