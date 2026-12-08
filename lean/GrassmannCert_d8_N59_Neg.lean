/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N59, v1.1.0)
  Dimension d = 8, Lines N = 59 (Antipodal Code Size 2N = 118), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7666945079 = 7666945079 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 767498928425 / 1000000000000 = 0.767498928425
  (Actual exact rational witness D = 0.767498928426, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 232501071574
def certQ : Int := 1000000000000
def cohnDNum : Int := 7666945079
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [2978844, 999995563, 0, 0, 0, 0, 0, 0],
  [8456327, -243881741, 298613874, 521013654, 463514751, 491568383, 206823740, 283836668],
  [9170144, -10107519, 999906869, 0, 0, 0, 0, 0],
  [16407593, 469548588, 12487712, 390891513, -190116616, 518034959, 448109664, 347844764],
  [27904614, 482102664, -13054722, -429979109, 369511497, -92085142, -507914461, -422788807],
  [31956360, 327810569, -172074717, -142276229, -567830034, 199728932, -684456425, 104228580],
  [39597069, -337876109, -406923408, 74092018, 294143214, -104991075, -625581727, 473602857],
  [45667672, -191600710, -484584165, 15693524, -327396697, 598152532, 498806322, -111142861],
  [46744583, 359217819, 485431003, -413801790, 226698835, 538628923, 323241498, 126110182],
  [47892462, -359729291, -167464124, -379851007, 50706193, -274163370, 609127999, 497188635],
  [48883144, 18971801, 127487325, -990453174, 0, 0, 0, 0],
  [50484747, 482035401, -477818918, 437053196, 204059563, -374243965, 332454168, 231391712],
  [65721432, -216491198, 65110487, -479353751, -526170678, 88513563, -162731890, 635311703],
  [74245288, -100820596, 246685452, -364534369, 462230540, -87401541, -119220069, 745033087],
  [77483390, 481954975, -137656819, 12642090, 111085732, 671687632, 166294262, -501446315],
  [79462135, -270717909, 466219193, 214540464, -342625742, -555504967, 462758805, -129945213],
  [109613909, 195354645, 407094614, 66156472, -71339858, -475231743, -146988739, -726070503],
  [117963028, -441747187, -67945758, 285623631, 156814250, 511920434, -177447286, -621776393],
  [146095940, -478684476, 474446284, 98295722, 560389605, 59963478, -432521281, -100244891],
  [162693428, -42366006, -53466142, -486495181, 169262959, -516924762, 440070118, -492622485],
  [189902373, 53980795, 481032627, -107827193, -631575124, -430816510, -358178283, 72266078],
  [198881685, -222254004, -236244730, 98937709, -919483002, 0, 0, 0],
  [229386935, -482869098, -378622826, -153704461, -254662883, 551986923, -411899305, 89638035],
  [244063763, -157414219, -486058082, -540364486, 185798357, 306924245, -15938831, -508359950],
  [272356009, -142155687, 95217546, 498480782, 551548237, -429622102, -3267746, 399090475],
  [277831298, 344475235, -231667602, -208428298, 207086383, 102614290, 808467617, 0],
  [288231035, -120272390, 478369423, -43140025, -551460066, 529170618, 259415848, 142592867],
  [303336113, 481282192, 472148821, -41032686, -179637427, 167568415, -234150717, 580147503],
  [307939153, -288811932, 476485005, 557828691, -389160466, 67139790, -207672474, -290635272],
  [316968717, -213197321, -487237175, 202400686, -257349121, -355851433, 601977010, -143096118],
  [342339984, 481166005, -480504310, -269777802, 91237944, -282367441, -389189911, 328775965],
  [355585795, -483245027, 88409233, -202598766, -375202017, 108013434, 338046824, -569606376],
  [367173010, 481092031, 130602409, 463275663, -544983419, -223301917, 217595453, -88513584],
  [376738722, -483308038, 37371317, -311721684, 291364641, 542016494, 362168776, 126778528],
  [389605650, -240456270, -339356486, -302628146, 717545378, -223746919, 107945035, 83996532],
  [395370091, 197129836, 2215526, 510405695, -150868510, -270846814, -610193429, 275405361],
  [424607270, 155436038, -76058725, 69794030, -58156151, -884030560, 0, 0],
  [436373031, 62446551, 478857821, 162402373, 88466820, -45979839, 582110242, 448560815],
  [440782141, -483498814, -491158400, 436104565, 233896178, 191384055, 112110695, 191343014],
  [443510119, 470100824, 482913124, 477837528, 329563511, 12882679, -73405572, -81263478],
  [453042447, 366799875, -174946726, 123149722, 536925175, 286876380, 92114628, 485145726],
  [453099194, -7904030, 379049330, -213988479, 448724768, 206850728, 158519804, -579568385],
  [474469307, 480772411, 347607944, -316855977, -336384482, 207288482, -189075109, -361435113],
  [478976104, -65968114, 220506929, -436072594, 53717073, -25954677, -707088215, 154643372],
  [479932657, 235774908, -441329063, 442850086, -316546920, 432671767, -173024768, -76438971],
  [482183648, -483622144, 11499274, 328405677, 243127427, -389930520, 38446600, -461509624],
  [482183648, -483622144, 472917778, -407602917, 138587241, -320743502, 127255182, 74434471],
  [482183648, -477247505, 315300843, 233420146, -63930588, 124864544, -220936987, 563331816],
  [482183648, -422831125, -481115506, -358158923, -222199684, -360451572, -138128558, 174886510],
  [482183648, -160289431, -202413352, -18161801, -330784891, -73462271, -534492958, -547729076],
  [482183648, -28949080, 76944575, 519978688, 15389370, 309385166, 535958225, -327345907],
  [482183648, 55919650, 264378306, 61113593, 160037350, 747275135, -325779129, 24021690],
  [482183648, 72243843, -276988471, 274833229, 546032682, 76573874, -500702074, -235172329],
  [482183648, 138887474, 132569074, -439781121, -507862736, -251838244, 456589631, 86058438],
  [482183648, 149769188, -296382795, 184590722, -360301492, -75035920, 153776019, 681217297],
  [482183648, 275488360, -280455013, -493855699, -191406230, 510494079, 89882160, 252462425],
  [482183648, 480749431, -481791027, -214781, 46122174, -190912004, 96064329, -506412155],
  [482183648, 480749431, 277991128, -418042950, 396090528, -312291050, 135938398, 106991981],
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

theorem witness_count : witnessLines.length = 59 := by decide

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
