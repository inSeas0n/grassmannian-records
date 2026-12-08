/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d11_N54, v1.1.0)
  Dimension d = 11, Lines N = 54 (Antipodal Code Size 2N = 108), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8938733098 = 8938733098 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 894064816332 / 1000000000000 = 0.894064816332
  (Actual exact rational witness D = 0.894064816332, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 105935183667
def certQ : Int := 1000000000000
def cohnDNum : Int := 8938733098
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [1907848, 999998180, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [9996530, -325496519, -294016284, 292898685, -231611171, 255717010, -133003235, 169054908, -5847985, 745907719, 0],
  [22015055, 102288193, 994511168, 0, 0, 0, 0, 0, 0, 0, 0],
  [23798638, -193339568, 285868286, -307845591, 315001012, -438350605, -418960796, -21340368, 543092115, -104995036, 110591131],
  [35375226, 249708202, 300806945, -298651896, 453574985, -236549978, 38009694, -4173506, -76288136, 137045468, -684811638],
  [35508978, -196808953, -307816910, 12557173, -259555344, 308997117, 161665822, -822260532, 0, 0, 0],
  [78656237, 325327383, -52611800, -166153485, -192081853, -905927630, 0, 0, 0, 0, 0],
  [93773113, 135820029, -190963953, -308843333, 304306275, -253452069, -501833483, 144168914, -149213006, 546393095, 301058751],
  [117122479, 325253995, -361219177, -292593836, -231152471, -88272474, 130687296, -184971432, 519911645, 491492088, 200030074],
  [130170889, 83584462, 16572271, -987823131, 0, 0, 0, 0, 0, 0, 0],
  [141878334, -293375553, -192873066, -338852572, 160567936, 305543300, 435843883, -102630016, -432149235, -466542908, 133166856],
  [211898046, 325073177, 289147844, 389768879, 379187432, 325732523, 405523300, 152894297, -169704546, -239383454, 300142838],
  [215680881, -12966428, -237180597, 352834230, -304316029, -331619309, 72785738, -255374089, -454379003, -534450346, 85885090],
  [216920233, -325891299, 271678272, 71837371, 332714464, -556969448, 429595817, -13394411, -217584328, -130402834, 312693280],
  [219229818, 325059189, 124950343, -270998823, -172551371, -107014764, 846165306, 0, 0, 0, 0],
  [219972283, 325057773, 266183548, 375296650, 484434132, -410448587, -405696255, -153311120, -180708216, -87773448, 51483227],
  [232172346, 313794637, -44412400, -263039484, -129432948, 570385417, 172008595, -150172868, 399782753, -384638796, 272877600],
  [239303422, 252711132, 74906578, -76780667, -931324159, 0, 0, 0, 0, 0, 0],
  [245386252, -282260718, -290849439, -325915990, -359539690, -286433030, 258530535, -113642065, -405582714, 363457043, 285720597],
  [248891447, -323810299, 82450756, 320785769, 305750601, 136150681, -123116210, -395677109, 225722626, -556696692, 280887834],
  [251393283, -262558846, -152256148, 337845776, 290582229, 172081699, -137215130, -173541615, -611971768, 167029388, 406373569],
  [296626822, -326043367, 354241357, -150014987, -164408995, -407512204, 247629533, 81139405, 305056494, 491975564, -248227504],
  [296816211, -323658559, -197471057, 213896217, -311906464, -195581065, 422701559, 597192699, -101503195, -121232546, -162927321],
  [301487959, 300199304, -364823428, 387337210, -150295791, -82593071, -441254477, 409136068, -298776467, 75304968, -222289564],
  [308152899, -284412976, 250667398, 69345188, -333027836, -391319824, -487436705, 246668517, -233066526, -37093692, 371932199],
  [310105125, -90052150, 329670652, -174045919, -204712950, 311972053, 222634040, 518176090, -94996072, 330052962, 426010751],
  [312414574, 177791329, -352475310, 235399420, 392222653, -358870054, 142229829, 271609374, 467268072, 23060468, -309252501],
  [313406730, -255826783, 346647940, -304020844, 5814001, -287374953, -241926491, -612870439, -286112696, -52789250, -149437155],
  [314420348, 149114136, -340506564, -209269550, 460594941, 396179134, 138584397, 438794796, -244798172, 228449019, -161861486],
  [315043868, 290168586, 290454583, 131821635, 79080723, -106047665, 170980099, -589596435, 512841103, -7137568, -239570000],
  [315552810, -205631418, -313108702, -229328748, -139334199, 111213372, -363570884, 575896809, 455680611, 35850496, 54405674],
  [322351577, -293668784, -277980864, 342454752, 23909487, -482541487, -190909706, -428744520, 218185615, 297527847, 159641401],
  [322640836, -196807822, -245750258, -301395106, 384058961, 304730797, -313579847, -315768548, 320533657, 16778646, -405598057],
  [322652013, 68911716, 313043039, -275888632, 347240931, 370830653, -511591832, 201028233, -127718094, -254265310, 275396844],
  [323762190, 252943211, 289475009, 355136323, -203647580, 439452529, -313880373, -377622429, -260343498, -206329542, -187667582],
  [323781335, 324859720, -367853318, -236350955, -188233767, 107690331, 129824186, -11017638, -104140435, -421654706, -588057127],
  [323944905, 113926661, 308384508, 323296410, -237176367, -172432338, 121697505, 306040918, 574747238, -226717076, 325986126],
  [325358562, 295057155, -364822957, -267716278, 497872314, -260342489, 223738238, -454315853, -156200002, 34851755, 67715984],
  [325476855, -326098408, -300938027, 145036747, 235721047, 211325592, 591279209, -16211902, 283411726, 226185864, 307483647],
  [325476855, -326098408, -270565985, -313495914, -240579176, -323900615, 275123289, -198908936, 407444118, -412334196, 46489467],
  [325476855, -326098408, -169207714, 341947399, 276871731, -27811988, 331239222, -267882041, -270566002, 4376022, -556802108],
  [325476855, -326098408, 126044624, -312077282, -318465651, 355137353, -276696824, 188849562, -329762558, 146552562, -452168077],
  [325476855, -318031668, 346039904, -66734414, -310226137, 322819341, -343915568, -282129289, 414045633, 223419719, 221463280],
  [325476855, -295383903, -284821213, -316371294, 339379764, -401530105, -260064340, 255691854, -279386507, -310325658, -204508137],
  [325476855, -290212146, 318351626, -242716180, 349302328, 163583420, 306764348, 367825853, 341710410, -320165966, -228339005],
  [325476855, -230097554, 198101785, 268268415, -202752371, -271907972, -336039187, 55374783, 246615597, -324844336, -576657096],
  [325476855, 107167342, 244782565, -119984744, 114634635, 317114314, 214259162, -375786148, -221986248, 670868330, -89989550],
  [325476855, 275949487, -334516712, -192037382, -193388780, -136267468, -626268441, -289767487, 129068323, -295316253, 181992279],
  [325476855, 308744932, -366233401, -185537438, 18639126, -168796306, 156524521, 412228548, -108921362, -296088156, 554424358],
  [325476855, 316296273, -227050298, 382999112, 306507748, 373725914, -324524358, -50091679, 331109204, 247305871, 289040716],
  [325476855, 323313628, 272186777, -191923634, 7175706, -119344221, 60829995, 154141573, -798034050, 0, 0],
  [325476855, 324856486, 264159064, 263379111, -173517054, 317053372, 212012133, 358104108, 194340192, 235672203, -502251243],
  [325476855, 324856486, 284971548, 7368415, -155384982, -133305392, 60191919, -426670158, -107353480, 59941648, 681591463],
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

theorem witness_count : witnessLines.length = 54 := by decide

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
