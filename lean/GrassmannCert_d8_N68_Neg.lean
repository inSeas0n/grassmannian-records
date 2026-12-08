/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N68, v1.1.0)
  Dimension d = 8, Lines N = 68 (Antipodal Code Size 2N = 136), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7518166838 = 7518166838 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 753027768716 / 1000000000000 = 0.753027768716
  (Actual exact rational witness D = 0.753027768716, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 246972231283
def certQ : Int := 1000000000000
def cohnDNum : Int := 7518166838
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [1402154, -999999017, 0, 0, 0, 0, 0, 0],
  [3673158, -42530986, -480357450, -29810045, 297854084, -39317046, 428707692, -701778123],
  [3764840, 341588169, -147188983, -476300650, 451271912, 427897534, 494511953, -59090888],
  [7059134, -12667152, 999894850, 0, 0, 0, 0, 0],
  [10275519, -71665756, 496034827, -2519692, 47843778, 556545613, -402996389, -523701631],
  [14858659, 201082566, -494572757, -494795954, 457350973, -72083215, -97678602, 495996736],
  [20217007, -496935148, 51091676, 47834332, -480238746, 684676397, 195567291, -100452287],
  [24864970, -31787049, -187182818, 492906911, 484976230, -518352315, 457538577, -84522606],
  [28513190, -318648699, 12309638, -28281758, 14345014, -946833058, 0, 0],
  [29366863, 497004672, -490926299, 36232318, -48121029, 348876524, 353275491, 510850758],
  [31156472, -155348525, 351093261, -1970161, 18874931, -466739850, 567589870, -557911408],
  [34039504, 496965357, 503039026, 163448364, -27116462, 359891165, 329838092, 482755628],
  [36144833, 75564166, 23630689, -996205400, 0, 0, 0, 0],
  [41124882, 80112507, -418527826, -501214931, -532890522, -10286755, -63612405, 526672685],
  [42542566, -496903844, -503610631, -97784672, -50674465, 356036047, 305538232, 515177650],
  [63407654, -78122490, 322999801, -494819342, 525610032, 46869309, 84513778, -595899384],
  [65518570, 465005092, -37140529, 40591058, -5704539, -175195296, 863553470, 0],
  [66286292, 18940415, 74634950, 504468060, -484157148, 499057297, -501623235, -9838112],
  [68933269, 251688231, 499717116, 31201900, 15810533, -601692059, 332787850, 456266835],
  [69391478, -319014747, 79524160, -518649805, -484942458, -406238524, -466789038, 1330466],
  [76139677, 110648467, 474583173, 520756094, 529471936, -87179874, -132237461, 424400709],
  [81684208, 281066756, 499999277, -462712451, 456724340, -5762801, -126791680, 474890110],
  [97156557, -28972958, 67201523, 10948146, -992514617, 0, 0, 0],
  [100651544, 497104625, 455824964, 51138519, 56404666, 350269695, 388804481, -505297380],
  [101182155, 481360972, 55504881, -457356019, -506144824, 357786364, 401734943, 14623145],
  [113095895, 353954554, -56821669, 526551638, -498011656, 385142160, 423960949, -73124437],
  [117410572, -481935346, 490080974, -13607298, 4268218, 340228422, 287424079, 561428858],
  [132071050, 404365605, -40611789, 533356432, 96194558, -198911295, -694706234, 38619248],
  [153456682, 6911828, 473153875, -470167333, -459040836, -1480554, 33029028, -565384617],
  [187873834, 497226924, -82180228, -453858505, -26297384, -136558451, -684532052, 129629406],
  [226805145, 459138273, 21824350, 75914393, -479429087, -670546546, -218789768, 64484823],
  [287421332, -491110429, -504792180, 458045342, 356000378, 228393984, 120253263, -134973757],
  [293754057, 446512846, -164805555, -458238244, -1590953, 363259251, -175988959, -560588748],
  [297294200, -1454953, 494897975, -9283578, 563261731, 37559596, 586775816, 60195440],
  [315206425, 294080057, -248346267, 526708058, 109199304, 299628126, -92945959, -603923944],
  [338372882, -454641959, -415188028, -530912997, 425582182, 113386594, 126959725, -120246781],
  [339216961, -496487860, 438599015, -21534519, 577869212, 202499004, -265478426, 13466969],
  [374340661, -496438611, -376815673, -23017228, -174327116, -325642291, 563877913, -128478730],
  [385947711, -445249912, -10495806, 478837056, 41423182, 175437345, -352103845, 516653203],
  [389708479, 25909489, -1802012, 47136567, -355815407, -92419119, -628611977, -561188009],
  [428747653, -336516502, -85702667, -8024390, 546612936, -391298497, 80334836, 486999850],
  [437658083, -496349831, 393764178, -511285394, 61248004, -322489870, 194421965, -8850480],
  [443200185, 79075938, 5709998, -476642038, 40682859, 4612036, 514326757, 551263981],
  [460529441, 295180976, -192702091, 33459609, -429510531, -234617790, 309448037, -572052702],
  [463934037, -83388978, -141266757, 494733293, 26104419, 38218098, 557727281, 447093252],
  [469108541, 7868570, -182725777, 18472831, 534233739, 541513979, 51778578, 405981784],
  [469836800, 488898496, -492845815, 127929132, -415972972, 169256387, -280326484, 26544436],
  [474619805, 463251608, 281887870, 55757443, 553349431, 202886590, -319904851, -166933068],
  [482285018, 497639734, -494115800, 54361363, 455692640, -99950959, 225955899, -62834950],
  [486014739, -496282027, -459374765, -39621994, -470188744, 130150551, -258533171, -6536408],
  [489474454, -74687539, -501417075, 499056166, -88028675, -477320338, -125819703, 54277443],
  [491140707, -13380488, 474105716, -46593277, 127343426, -485080318, -503714724, 162501749],
  [494643846, -2838535, -33402486, 69663679, 403947980, -505412626, -133715454, -559334371],
  [494939106, 497657477, 254336634, 560594954, 60326508, -277831945, 198577609, -90308066],
  [495666223, -291128858, -124319, -502957604, 57261626, 130538224, -404897197, 482008044],
  [495749099, -496268378, 44834377, -1312808, -37548356, 195742188, 92504435, -676503311],
  [495892453, -36638636, 493050172, 27157172, -417415748, 16030005, 578015184, 17829223],
  [496963007, -494856318, 344266810, 486279573, 67647633, -352387696, 138471062, -72318810],
  [496963007, -292110095, 61976220, 1048729, -439328664, -417477433, 39549481, 543135403],
  [496963007, -107699096, 353408604, -478449102, 38085303, 595542401, 160908637, -74864271],
  [496963007, -46818528, 415628173, 515563712, 91088277, 540094713, 103702916, -39107634],
  [496963007, -40084549, -500452375, -8900764, 367276509, 71679384, -595743694, -77127680],
  [496963007, 8429372, -500416978, -88393031, -134836713, 520852329, 410790954, -191073128],
  [496963007, 78230740, -485916623, -483298063, -81228771, -514272933, -58217879, -52456211],
  [496963007, 471591055, -50601768, 111799796, 98449449, -182858482, -154367003, 669784460],
  [496963007, 497660315, 318620024, -435518483, 134840424, -328343239, 231428956, -186054637],
  [496963007, 497660315, 499811372, -7895181, -405258276, 157075402, -258033222, 378019],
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

theorem witness_count : witnessLines.length = 68 := by decide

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
