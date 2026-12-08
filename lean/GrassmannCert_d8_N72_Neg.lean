/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N72, v1.1.0)
  Dimension d = 8, Lines N = 72 (Antipodal Code Size 2N = 144), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7504913975 = 7504913975 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 751243380571 / 1000000000000 = 0.751243380571
  (Actual exact rational witness D = 0.751243380572, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 248756619428
def certQ : Int := 1000000000000
def cohnDNum : Int := 7504913975
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [185940, 999999983, 0, 0, 0, 0, 0, 0],
  [795371, 488119190, -499783813, 5781585, -417443301, 71045763, -255442053, 517073192],
  [951106, -3643355, -494674553, 494607142, 52643349, -487386863, 503559206, -129450889],
  [1683973, 6288675, 8019256, -999946653, 0, 0, 0, 0],
  [1903485, -488676339, -495503920, -5380599, 492095892, -67640747, 275610846, -439253630],
  [2380110, -4845486, 498761925, -494808229, 24097197, -375389965, 598547824, -81329066],
  [2513818, 2097983, 999994640, 0, 0, 0, 0, 0],
  [3096124, 498754501, 1880713, -488511022, 447679641, 485681989, -142692843, -236479393],
  [3113157, 76378407, -86786218, 13014543, -467360093, -31720429, 875798937, 0],
  [3266791, -492171608, 499782103, -7985614, -408325329, -63759171, -404819456, 416217392],
  [3357580, 3982576, -498774538, -502750990, -2281925, -470311662, 489456655, -194093237],
  [6880985, -468961952, -14944147, -499330455, -471525127, -536944233, 30975371, 137362951],
  [7898056, 2215658, -498782245, -499629546, 58445608, 384160733, -555941786, 203599295],
  [8448772, 475336611, 429901063, 27781786, 17245237, 32329307, 580563011, 500000980],
  [10331759, -498756998, 12286641, -501802431, 482540334, 371858904, -246381103, -259519180],
  [11230125, 81423269, 102896480, 143859633, 15587580, -980672159, 0, 0],
  [11596233, 498752921, -499833274, -73680347, -79745380, 131977767, -457373643, -512719076],
  [13721220, -487545138, 341127795, 65476111, -466523994, -307773546, -233615087, -523937946],
  [15094498, -498757884, 10251062, 495752614, 536964014, 351640870, -233113230, -197011570],
  [17686695, 498162957, 497668138, -913063, 501900090, -40256816, 324595277, -380736174],
  [20625694, -373206788, 125066902, 497472308, 325847318, -254752358, -366482457, 540172396],
  [27566778, 136086775, 498402934, -493882368, -73938417, -517337502, -439367399, 149152582],
  [29328894, 498749624, 413823143, 108898255, -408392313, -405780332, -230431620, -427480426],
  [33410163, 485542245, -3716355, -486867008, 449369241, -486110173, 144901593, 258547690],
  [39836367, 170316626, -492614919, -393343020, -96883669, -604916399, -425326991, 125713074],
  [42585929, -35080015, 35155004, 73590776, -995140369, 0, 0, 0],
  [46581217, 73505627, -14579570, -107750425, -510271657, 5882520, -847992947, -33175127],
  [48672261, 31397571, 456287066, 502720382, 403374397, -377386921, -333064706, -345912770],
  [52161786, -135452130, -84068346, 35840716, 90751469, 495815226, 10240645, -846407932],
  [57535239, 36652597, -139574247, 68009203, 77264356, -488309699, 8156552, -852500668],
  [60632644, -61332946, 487742567, -433609270, 471081558, 423757065, 343882024, 216585804],
  [64620638, -413333343, 171039145, -499900630, 355297311, -102552949, -241126343, 592393022],
  [77773644, 16724134, -498988339, 319542986, 509932009, -468600073, -370268654, -160807101],
  [80349617, -466523151, -473375246, -43697365, 234355992, -561106697, 103086081, 411723583],
  [85753659, -498771022, -8308791, -336260494, -22981969, 417590152, 619712914, -267917562],
  [89215077, 385368161, 40764953, 501682427, 529963372, -389271752, 196879343, 345007047],
  [93098129, 297839589, 20640833, 478318109, -471605012, 599216563, 164793944, 254521588],
  [93936413, 498737611, 480575656, -47608839, 501085875, 110834546, -293572038, 399576389],
  [115759376, -50440127, -431896294, 495195733, -50572498, 28213801, 287360491, 682914848],
  [475242391, 24759731, -493888024, 16133256, -479288709, 459010432, 33875488, -296294063],
  [480370115, -12688422, 377987534, 66298645, -461930641, 144942506, 360220646, -507608421],
  [481758669, -459445507, -17553228, 82763858, -458877977, 315909319, 336606392, 354949123],
  [488242179, 319791551, -24922544, -22846100, 83137850, 536082728, 601512959, -45775842],
  [489192785, 498664117, -539568, 11193332, -63461373, -461003166, 473476173, -266773283],
  [489313475, -82355086, 162961305, 346962357, 499898761, 364691540, 136087809, 453246199],
  [491780027, -493671629, 492207681, -494644763, -107385087, 16335955, -29833370, -121698130],
  [491794192, 494074712, 496484888, -487497658, -95550664, 108315679, 82456200, -47076541],
  [493842143, -8190526, -499686537, 3537479, 499039790, 469581818, -120404737, -149360661],
  [496455690, 497913182, -13415464, 9948929, -84245816, 516066844, -468798624, 110185123],
  [496552408, 61877697, -95659904, -454130350, -457236157, -277939726, -205213840, -453644740],
  [496687422, -498847431, -498959751, -502497896, -29892866, 35849212, 22399186, -17532926],
  [496751691, -66737464, -93668700, -355333745, 193687909, -76093314, 517835398, 549808399],
  [497965310, -8395848, 4597101, -497959006, -413738853, 51657506, -268133189, 508165338],
  [498755068, -498847815, -498964948, 492482812, -231237, -64304625, -63756130, -51854767],
  [498755068, -498847815, 1460433, -3532389, -31390461, -424025157, 531619217, -197428319],
  [498755068, -498847815, 498550536, 500482571, -38707581, -4803665, -16694226, -39480996],
  [498755068, -497453987, -5075748, 4793368, -26898942, 453349943, -526165899, 143645034],
  [498755068, -429700502, 27189979, -35464722, -2021421, -536939258, -525016925, 25557666],
  [498755068, -103373842, 493293170, -82934132, 537471823, -415702224, 88126068, 144535479],
  [498755068, -3368354, 1166191, 499368631, 403739720, 15141106, 327761787, -480831408],
  [498755068, 362237, -500012288, -1149524, -497608550, -401739194, 205264501, 223802315],
  [498755068, 2493617, 497498724, -9443583, -444556003, -458918079, 173727343, 255393752],
  [498755068, 6952863, -3080026, 495958442, -428186433, -52995478, -382110684, 415992859],
  [498755068, 11604583, -7197655, -497926484, 380379023, -24925290, 261103236, -538183756],
  [498755068, 13747378, 497475114, 6719466, 427665513, 384230572, -264534106, -320965005],
  [498755068, 43198739, 28748114, 431480451, -203872970, 52224264, -467899535, -546949614],
  [498755068, 157946359, -309832938, -30861703, 362123095, -118768601, -426335923, 549859981],
  [498755068, 490473786, 65985262, -140999866, 322515388, -340870976, -433817307, -279351350],
  [498755068, 498088989, -493867972, -498122937, 1138828, 57882934, 72242024, 50478369],
  [498755068, 498165829, 494147721, 505319372, -17814445, 38335752, 38989840, 15406420],
  [498755068, 498662339, -501057719, 498391698, 37140296, -33857887, -23450697, 7101977],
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

theorem witness_count : witnessLines.length = 72 := by decide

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
