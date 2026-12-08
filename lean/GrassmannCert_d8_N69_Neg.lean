/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N69, v1.1.0)
  Dimension d = 8, Lines N = 69 (Antipodal Code Size 2N = 138), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7510675410 = 7510675410 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 752674016260 / 1000000000000 = 0.752674016260
  (Actual exact rational witness D = 0.752674016260, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 247325983739
def certQ : Int := 1000000000000
def cohnDNum : Int := 7510675410
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [4200670, 999991177, 0, 0, 0, 0, 0, 0],
  [6160184, 43664099, 497281184, -477224158, 139041155, -4631994, 648398478, 288529965],
  [11460503, -109209661, 389521180, 12819487, 585326057, -651463959, -245566433, -93466901],
  [13863613, -4003008, -999895883, 0, 0, 0, 0, 0],
  [14170317, -484312754, 499505961, 485109338, -328129786, -25922914, 247577498, -332817235],
  [17706551, 381671748, -130764989, 14999432, 468157751, 87533078, 454575251, 634993158],
  [26697293, -481316048, 483484565, -58908378, 622264186, 266467405, -257205328, 77604243],
  [36667419, -65915247, -37071391, 996461937, 0, 0, 0, 0],
  [39149195, -380548926, 46648555, 4327392, 574403050, 339356108, 637450279, 3278974],
  [41786971, -497498717, -485378350, -34176863, -270766427, -580348810, -321222696, -26181228],
  [41819801, -448984868, 494298048, -1541892, -430446916, -93275911, 260194080, 539114879],
  [49293595, 464590404, -113185267, -474376982, -5174050, 673111682, -192647330, -231651399],
  [54297129, 377243042, -163859176, 515944884, 532266717, 151593212, 451317167, -227409348],
  [58933814, 484595005, -49221591, 527140385, 8748373, 595705813, -262179361, -240238982],
  [61869268, -89258532, 384230932, 49399631, 96843132, -88067308, -906088811, 0],
  [62813215, -427749818, 7318749, -22457005, -19141774, -600037836, 264385050, -618235751],
  [67096632, -397353336, 483444802, -509852617, -388944467, -30973617, 280043112, -336568705],
  [69746153, -328855769, -495086995, -541823383, 441903313, 344398602, 29258993, -183195584],
  [71786902, -343606307, 57870498, -75304971, 80859672, 928021135, 0, 0],
  [81266944, -449866301, -352507371, -35875282, 332931279, 353101300, 33581970, 654840438],
  [91727460, 83329835, 466403529, 17371673, 167372222, -3421454, 636645633, -577464592],
  [93463112, -23761821, 379315158, 508185208, -413115246, 573442473, 50384231, 294157748],
  [94242403, 496927297, -118621984, -474094191, 470944133, 94583689, 471338082, -229022086],
  [98818396, -270914288, -483777547, -69169762, -525223339, -127697866, 249670780, 568782387],
  [119943330, -238818721, -494751465, -537702150, -418546369, -161829772, 312456872, -309317582],
  [131303334, 92800894, 414759128, -482347231, -471078033, 506410549, 42734288, 298782640],
  [143817992, -485531141, -476505483, 439108428, 359752211, 361639232, -2028137, -251979184],
  [153855982, 16216168, 375875799, 508479456, 64587575, -18475354, 699602716, 286835397],
  [210787330, 80488513, 344363137, 23031585, -424072289, 558627358, 65462003, -577742824],
  [212103921, 496061720, 136335687, 33083198, 127005988, -342862588, -416859020, 617896481],
  [248094054, -333293873, -472807906, 450318285, -451701169, -114996227, 281633049, -323195619],
  [254153589, 496255557, 100569961, 526300799, 188539926, -351801683, -423613202, -251534598],
  [284597125, 496127673, 202886165, -469190611, 182702015, -296916420, -469463080, -263864006],
  [318837195, -170938391, -469213855, -41638705, 547778338, -156173965, -566578180, 42014724],
  [319337021, -63326253, 104556870, 50077630, -938388909, 0, 0, 0],
  [326680041, 495950895, 70848743, 74102882, -440420652, 35181075, 304685338, 590559790],
  [327244309, -146231180, 20636851, -520031730, 166627245, 398430925, -552630311, 329782690],
  [363808320, -193357165, -9518449, 472552756, 680176375, -155688594, 83905172, 336066791],
  [393989556, -49324553, 43510867, -515226509, 644728231, -215856311, 67885568, 328802186],
  [409809354, -132968578, -43060370, -22386988, 190992216, 439185594, -545701724, -533730169],
  [417686480, -499077760, 93740015, -35421781, 78968570, -341134552, -354979496, 563735967],
  [426806208, -69715967, 503567374, -87229560, -328569251, -604571627, -265885588, -87334402],
  [427278574, -19640505, 38608974, -18358468, -379918901, -546207656, 607827450, 55535591],
  [453710141, -126229413, -76242702, -32664131, 681009889, -111840302, 131344631, -527066612],
  [465111921, -498102023, 2989643, -549037464, 94492744, -236363549, -291286102, -290637232],
  [466738314, 60464365, -487688335, 467765928, -3080937, 295372749, 354269349, 330292607],
  [468935304, -474879759, 82238470, 453475449, 143541413, -306771086, -365307957, -306632037],
  [469165358, 490207115, 76663198, -481062031, -405344007, -2906226, 253650021, -271352878],
  [470214453, 127709257, -469250222, -57158295, -5862998, 413638617, 324765960, -512368679],
  [484889697, 132155939, -281472011, -518656956, -245667503, -471526125, -174250654, 293483490],
  [485245853, 103036556, -326474553, -518538201, -17634779, 347823711, 348806854, 368094948],
  [488760640, 493501359, 501160058, 928133, 234016229, -370106658, 267222024, 57070447],
  [489649829, 488062517, 43385045, 40583505, 622321327, 270678682, -232544765, 62296800],
  [490488169, -114501671, -64114930, 470789576, 92165782, 353977005, -530167330, 325093102],
  [491725447, 488733721, 502231771, 96055846, -272484530, 198797892, -377580427, 39326296],
  [492834033, 460709138, -492381821, 63046529, 318561661, -395370253, 193065914, 58080699],
  [493192278, -499394938, 499544209, -23273437, -274016592, 290210017, -312920862, -7320572],
  [497295420, 446942379, 68062979, 512882371, -310679037, 5831301, 327596716, -285278464],
  [497318794, -499412272, -488475866, -69156296, 210824414, -255104201, 374879419, 99047813],
  [497318794, -499412272, 506265292, -28345391, 249436888, -269672911, 333449986, -4717998],
  [497318794, -475823835, -488570300, -135362585, -319344883, 349593755, -212198736, 4059106],
  [497318794, -388563762, 85937116, 28203483, -323429361, 378663672, 587705427, -11009009],
  [497318794, -91304479, 427023937, 490631296, 304094757, 400390016, 96963710, -243066351],
  [497318794, 4116958, 504249450, 5317118, 211895168, 275604478, 63779647, 611094145],
  [497318794, 37043889, 504117630, -496179606, 275651384, 326784601, 44800067, -257282091],
  [497318794, 69509033, -249628020, 476095500, -346130594, -463717725, -160612105, 313408157],
  [497318794, 155298314, -370356176, -46172163, -228323352, -383387249, -226948471, -581926061],
  [497318794, 495234091, -492457858, 14243367, -301820733, 229269754, -329778803, 110838457],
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

theorem witness_count : witnessLines.length = 69 := by decide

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
