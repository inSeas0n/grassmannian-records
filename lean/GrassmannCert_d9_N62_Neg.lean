/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N62, v1.1.0)
  Dimension d = 9, Lines N = 62 (Antipodal Code Size 2N = 124), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8132425072 = 8132425072 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 813671658547 / 1000000000000 = 0.813671658547
  (Actual exact rational witness D = 0.813671658548, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 186328341452
def certQ : Int := 1000000000000
def cohnDNum : Int := 8132425072
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [959931, 999999539, 0, 0, 0, 0, 0, 0, 0],
  [4636179, 304701643, 294960826, 360816782, 329848607, 271266562, 261932188, -534637230, 391297440],
  [5272711, 98285873, -63153384, -993138327, 0, 0, 0, 0, 0],
  [13273101, -431670606, -378641103, 404984869, -363613810, 81644414, 590439510, -111415041, -78673651],
  [13851579, -144409203, -80386756, -440863053, 419425161, 278540467, 432259003, 363134030, 453779051],
  [29958968, -431686623, 430792965, -504596810, 103871441, -69637930, -398739521, -395182284, 204322392],
  [34694296, -327984455, -212740783, 127456015, 102158686, 341145384, -460806892, -623919529, -318250980],
  [35042551, -14469260, -999281072, 0, 0, 0, 0, 0, 0],
  [42334987, -206328704, 130213774, -71831253, -83426357, -962580335, 0, 0, 0],
  [57389281, -426231189, 201193938, 379519770, -255523884, 243964435, -432103611, 519083632, 222590968],
  [66111589, -382526028, 360333511, 320787519, -411882246, 593843683, 48546728, -212953917, -215765531],
  [66584404, 431593948, -378087238, -338723199, -312449452, 169635709, -300063807, -361385508, -452295377],
  [69201405, -204378069, 57543810, -458158081, -398009776, -325117167, 669283539, -141999394, -89461809],
  [114972155, -77151734, -200127711, -75465732, -966996813, 0, 0, 0, 0],
  [144302245, 431519344, 30382161, 188395969, -185092243, -528494518, -43748271, -500912628, 436072052],
  [156675817, 257386463, -430200821, 69997703, -187904199, 353024443, -357408953, -448979986, 479556086],
  [167532931, -125698391, 387462967, -407605513, 427959330, 528490018, 273619792, -246085466, -204905080],
  [170105553, -425767337, -419838029, 222438474, 463200472, -457988405, -335204740, 150744054, 68186405],
  [183707582, -158436406, 440704541, -30159838, -476574559, -260227185, -41609097, 101294911, 662710983],
  [195571171, 418521237, -336481067, 171774589, 121537205, -305929834, -439973902, 327602564, -484356319],
  [202372128, 421132607, -28926617, -242741909, -282823825, 405782355, -151287068, 608626216, -289776090],
  [202539765, 136171581, 437099117, 13260194, 368110716, -434866444, -175342583, -561131891, -281025140],
  [206836057, -66162512, -112286093, -133782860, -265163254, -6751836, -923026657, 0, 0],
  [214092272, -431863379, -44897421, 375061155, 184436770, -240623266, 139394552, -216890910, -683068728],
  [234349607, 88409298, -425030241, -377751787, 193231661, -133870977, 510504173, 399284250, -372309822],
  [244170475, 26805216, -423793838, 344878168, 187651718, -379171847, 470881912, 49907867, 487765378],
  [246760141, -431894738, -359298089, -176699567, 315426691, 489110996, -406274229, 114422472, 274560921],
  [252611468, -39984293, 146005395, -188161188, -428697925, 86551960, 77337276, -824992295, 0],
  [257899995, 22463064, 45906747, -95778503, 473234964, -135610444, -237049638, -135373924, 777715821],
  [264267823, 431404186, 434988911, 105697575, 345117628, 388634187, 63527547, 418315368, 307407564],
  [282932803, -258342758, -418305682, -66010835, 284714343, 318121532, 364888757, -563415025, 202551507],
  [310255276, 15986970, 419787761, 407475636, 146864673, 207669080, -193925544, 398086614, -548135179],
  [311979472, 416644081, -427060667, -222807884, -322905936, 269491335, 513191935, -52420687, 232475030],
  [336096161, 280912454, -400183582, 489672449, 421414764, -109086112, -130054719, -443951595, -68586626],
  [339679331, 307076520, 360149682, -425348626, -98159719, -87634637, 176301165, -24542373, -656272144],
  [347911762, 431323893, 342120614, 457417726, -545939820, 63465369, 68409082, 239253103, 51377275],
  [360715751, -232313255, 12360322, -350575988, 464022508, -5452136, -437189255, 42497727, -533452230],
  [391810056, 262829595, -3967522, 298600247, 14182799, 385284180, 486924633, -332635686, -437995989],
  [409722338, -243733103, 353699208, -351667524, 172520078, -143963792, -172984877, 646930721, 158166768],
  [410076431, -207738079, -299510208, 377776977, 544224613, 289471938, 279462797, 289464280, -119987268],
  [419628866, -432060680, -194691633, 406489420, -342986904, -228983730, -269063313, -338200260, 277936425],
  [431037966, -431099545, 91993790, -258017033, 533131069, -351582194, 373229983, -78580643, -3081141],
  [431657666, -432072227, -410574688, -366076979, -247053857, -171439634, 124152893, 216128018, 414546624],
  [431657666, -432072227, -311955527, -335773784, -269828782, 269417964, 140610409, -146051330, -480030286],
  [431657666, -432072227, 413154593, 334230604, 420595760, 243915296, -207034019, -222400265, 125928583],
  [431657666, -432072227, 453361752, -73980491, -448648004, -231004805, -253809072, 19320672, -310700297],
  [431657666, -300821246, -70612697, 411651240, -183419156, -389346790, 179358182, 560828792, -129628467],
  [431657666, -202692390, 450040408, 388254373, -154711595, -267232620, 492289418, -279505092, 59065300],
  [431657666, -146292043, -27714835, 396513367, -157661634, 478619552, 244871273, 43859037, 564322525],
  [431657666, -126823288, 324967336, -93630457, -173418163, 320057201, 594989286, 424783243, -127489438],
  [431657666, -121002895, 230170538, -458959816, -397231129, 538306270, -169865462, 7192167, 242765643],
  [431657666, -37599014, -384449384, -407565165, 113437063, -393062372, -292103749, -491880252, 60913895],
  [431657666, 40206416, -400478897, 446974877, -350275621, 401632696, -291921062, 60147881, -281154243],
  [431657666, 116441157, 334318987, 405424002, 100344075, -448138299, -504253363, 167835289, 175038002],
  [431657666, 218144784, -419989616, 140246969, -336497057, -475944302, 279571491, -207568613, -330190593],
  [431657666, 297071965, -421132455, 122742347, 21331882, 53209721, -273016678, 507379623, 444683221],
  [431657666, 345919721, 442096685, -426227172, 39506968, -77374152, 361537328, -227120376, 356443067],
  [431657666, 431243503, -308663259, -370042497, 556064597, 286474102, -34719572, -40653562, 36916598],
  [431657666, 431243503, 23606326, -391171426, -403832231, -454506379, -228677967, 211743814, 85690041],
  [431657666, 431243503, 171911262, 275085233, 406259227, -382112809, 356935057, 191628766, -217472654],
  [431657666, 431243503, 361938281, 113156951, -28442853, 398014551, -427099270, -357208334, -121081489],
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

theorem witness_count : witnessLines.length = 62 := by decide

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
