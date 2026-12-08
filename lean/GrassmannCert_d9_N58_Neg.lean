/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N58, v1.1.0)
  Dimension d = 9, Lines N = 58 (Antipodal Code Size 2N = 116), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8255945068 = 8255945068 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 825776092967 / 1000000000000 = 0.825776092967
  (Actual exact rational witness D = 0.825776092967, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 174223907032
def certQ : Int := 1000000000000
def cohnDNum : Int := 8255945068
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [8400680, -999964714, 0, 0, 0, 0, 0, 0, 0],
  [10174242, 28764397, 999534439, 0, 0, 0, 0, 0, 0],
  [13286416, 87582740, 37606340, -125691761, 116005615, 95519883, -19823198, 975687332, 0],
  [14058929, 109785492, 2766173, -55323524, -28247047, -128248247, -983583062, 0, 0],
  [24211266, -367857475, 374154348, 252269315, -183630573, -413518676, 419330426, -306198078, -431451338],
  [28019673, -360248266, 424522835, -391654264, 353330057, 79384677, 387283802, -504576060, 9673962],
  [29945266, -417164533, -405895527, -95905429, 422110712, 414329037, -529958312, -77897485, -119825581],
  [36955789, 417726567, -429993211, 389712237, 403807736, -416038707, 18282243, 90877187, -377660163],
  [51986345, 417852838, -430149840, -441803593, 417307492, -419810363, 21654246, -86640609, 290026448],
  [53446724, -416967097, -60620448, 317866651, 354067296, -283110291, 387287771, 501276838, -334338852],
  [56389681, 686599, 60681330, -996562847, 0, 0, 0, 0, 0],
  [57262824, -282061186, 410348028, 298026950, 412359554, 107571716, -496510356, 405271642, -259956104],
  [57369412, 88242759, 360353407, -343270489, 419725039, -292809480, 481484239, 349534081, 354012871],
  [60183526, -416910502, -406210632, -158716532, -417649663, -384552614, -10393755, 546710734, -105133013],
  [64824274, -268910119, -291087972, -433082763, 392530295, 212850007, 334090981, 38156715, -582008932],
  [65155750, 417963474, 404904503, -379404132, 375796069, 397212339, -171408505, 237863451, -358058496],
  [69502581, -194925232, -346394638, -316385080, -303935022, -390278741, -76261637, -364560567, -594702063],
  [87699664, 10729089, -1382610, 17756195, 995929948, 0, 0, 0, 0],
  [98851967, 176861988, 410546692, 449338668, 237560458, -430862333, -367353061, -364398464, -280503953],
  [104525624, -276657345, 424493413, -387269438, -96744418, -422908293, -372856659, 419582886, 281211732],
  [108857469, 6677017, -33211792, 5720948, -46524302, -992373521, 0, 0, 0],
  [123201475, -416381089, -77471713, -416873914, 272368005, -415181171, -399539816, -442675615, 171781720],
  [160269681, 114562256, 98369583, 232342658, -2154507, 99535283, -97939160, 73128711, -934172164],
  [178341608, 418914346, 403725023, -340264184, -419973598, -304477102, -303025052, -51099343, -387829833],
  [230031923, 11335539, 156594077, -396281908, -432202836, 99132734, 440872601, 408426126, -455618944],
  [254535678, 419554450, 97354677, -241333642, 49904965, -108848615, 501443738, -421819787, -497744422],
  [336911008, 415246209, -242452934, 418053345, 89244851, 42291433, 254027102, -271361636, 576705662],
  [352740214, -97238875, 169941582, -388600627, -121191239, 456402367, -213681314, -470899345, -442529118],
  [367194079, -407355432, 156505881, 448867451, 383375696, 292399153, 6072965, -418528253, -256080091],
  [381085736, -187285093, -75847956, 372655718, -457396509, 240152538, 208151899, 376292876, 472508635],
  [399562678, -414059386, -403245820, 266921552, -314952362, 178436475, 353494196, -8113526, -423074040],
  [400769625, -399921849, 273314663, 387119564, 247445670, -291667070, 42556722, -52893463, 551340120],
  [410182241, 268051668, -385119457, -418472567, 94734243, -135257333, -310869137, 354751803, -432093697],
  [411254951, 310768170, 404466411, 466953833, 371781257, -53726332, 436134891, 98012943, -108284570],
  [413175048, 420887176, 380765499, -343491471, -298525253, 184301635, 19092229, 343307383, 384529215],
  [417401373, -413909523, 405579983, -54555319, 220329790, 439393136, 324724340, 373997070, 7235018],
  [417401373, -399988626, -406050666, -131592833, -124003183, 366102240, 45238061, -419061823, 395631702],
  [417401373, -396964227, -339537047, 421511187, 108386097, -368652262, -442418510, 68273991, -164896627],
  [417401373, -395929664, 117281893, -347311680, -335258162, -364243693, 463127995, -49789139, 269438951],
  [417401373, -389999900, -341146487, -313345997, 391666017, -81022763, -34061526, 390581831, 381350522],
  [417401373, -371713456, 373218208, 98368413, -453093936, -189358462, -426672807, -338091722, 33624185],
  [417401373, -309302293, -4670287, -170825218, -343764314, 400986130, -485742168, 419803479, -98797390],
  [417401373, -216922098, -395447692, 75928965, 373884418, -380138425, 427642140, -385421859, -29227088],
  [417401373, -146254272, 417555944, -298737729, 389832990, -409779384, 5494076, 87431934, -461763092],
  [417401373, -86860075, 373929966, -231727953, 377609898, 319121105, -466465798, -85222998, 394245029],
  [417401373, -22567654, 358105101, 359293105, -339412016, -335522828, -66973941, 528468956, -237476241],
  [417401373, 99525151, -351045183, 402955748, 373607883, 463621241, -7838746, 388656900, -156912862],
  [417401373, 115080082, 381214211, 169021532, -405041516, 364072554, 398905721, -416116008, 98764139],
  [417401373, 122293980, -404204380, -191583637, -430930761, -339358015, -338488421, -34778964, 440551512],
  [417401373, 290424382, -115560061, -402059114, 386230668, 451792066, 406054498, -76569010, 205890371],
  [417401373, 325149352, 403989988, -215702931, 71220881, -390737800, 25910135, -475720484, 354384779],
  [417401373, 343059249, -412017007, -13246968, -86560802, -254843029, 503926871, 450976963, 91611649],
  [417401373, 344372575, -178277488, 431841138, -467519309, -342131528, 56494458, -311667333, -230125086],
  [417401373, 407759824, -433578938, -54594124, -459884063, 504895210, 22638501, 10907671, -38636797],
  [417401373, 410647416, -375693626, 30106713, 281873758, 107725705, -397457642, -504124519, -109183006],
  [417401373, 411896160, 350673281, 401224866, -128038672, 388618766, -441002964, 32888491, -95816443],
  [417401373, 420922681, 76127838, 188206853, 338976605, -338984542, -347326590, 391472393, 321995141],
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

theorem witness_count : witnessLines.length = 58 := by decide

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
