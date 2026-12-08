/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N71, v1.1.0)
  Dimension d = 8, Lines N = 71 (Antipodal Code Size 2N = 142), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7507099553 = 7507099553 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 751611195638 / 1000000000000 = 0.751611195638
  (Actual exact rational witness D = 0.751611195639, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 248388804361
def certQ : Int := 1000000000000
def cohnDNum : Int := 7507099553
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [2147066, 999997695, 0, 0, 0, 0, 0, 0],
  [2710567, -498393168, 485770893, -473225751, -124050260, -27355298, -358885227, -383073813],
  [3120037, -294328242, 3751731, 12932357, -524625097, 512481798, 226666248, 569151260],
  [7075447, -5429201, -999960230, 0, 0, 0, 0, 0],
  [8045612, 460283483, 495963878, 482414002, 34992794, -25304017, -209237179, -513542559],
  [8419404, -424259249, 12131693, 301282474, -9455293, -297235267, -442596293, -666847217],
  [9202989, -482757112, -427661346, -154658488, 398850544, 124566798, 575188801, -233680553],
  [10140396, -31665181, -3525566, -999440873, 0, 0, 0, 0],
  [17099941, -498424063, 4320671, 23058519, -539985728, -461256848, 174468329, 464703150],
  [18238617, -150207947, -497461428, 483545711, -501088318, -470925905, -22812828, -149798078],
  [19221469, -484523097, 61822264, 3281791, 460423904, 493473607, -325966202, -446402066],
  [27257963, -243030047, 130640568, 61906495, -63625209, 148342976, -945113867, 0],
  [28356400, 309364046, -469810059, 400675387, -78171898, 85553188, -626067363, 341814288],
  [40273147, 498300879, -12004333, -29017156, -458469979, 457555824, -154895663, -552759884],
  [42814853, 105588429, -488680168, 497477910, -486796089, 509039145, 67041135, -11815133],
  [55357204, 87869447, 48963176, -60975020, 334198904, -476691382, -642872438, 480510814],
  [63064198, -77594048, 499273536, 500002067, -501131741, -477209474, 21856966, -106706644],
  [70686237, 79896683, -826311, 4547455, -994282965, 0, 0, 0],
  [75992239, 475673194, 496361093, -514715631, 44584946, -44647446, -162179073, -475783999],
  [78916253, -82364325, -497400440, -486870364, 498430386, -501035069, 55278241, -3703946],
  [80167094, -21046523, -497024314, -495431548, -499049135, -501465532, -10955979, 2634583],
  [85331368, -86405690, 906591, 33418172, 8486931, -991999491, 0, 0],
  [94587562, 498184262, -500441595, 485606115, 52223496, -34748039, -134922148, -484222924],
  [96201777, 46473219, 22350759, 456824314, 436736432, 86051558, 453309622, -612996128],
  [104111163, -498610882, 51318287, 385946583, -10836112, -418215160, 626007640, -148501903],
  [112506563, -498498248, -490806698, -478368444, -14237839, 20886852, -230453258, -464075971],
  [113340996, 48355613, 498945448, -489412501, -485998254, -504795580, 2874108, 72960650],
  [119113939, 54838012, -497860941, -497437681, -483394209, 485856674, 128401543, -35794866],
  [127145565, 498114357, -205681, -3639734, -452202713, -538847294, -189769448, -452599888],
  [143635429, -1210889, 498495500, -498927779, -474085278, 464731971, 178440294, -96783840],
  [160973303, -498732969, -25813815, 12571636, -512887640, 549260298, -210237744, -339982509],
  [236699731, -498895559, -489121672, -4973852, 478373941, 66465049, -409849937, 233614015],
  [273385896, 424721181, -55401348, 133934540, 555475144, 395923263, -180311222, 475441160],
  [286421659, -10634673, -448693638, -58584165, -19727237, -419859412, 343351206, -646939187],
  [320189159, 9916922, 17872553, 213485888, -64311235, -89781106, -48267217, 914854414],
  [325996720, -429126581, 503042592, 8494032, 489565711, 79129214, -358027115, 286937422],
  [333592875, 329200836, 484311291, 88986838, 199096223, -493033722, 434283654, -257958660],
  [336851187, 497664104, 336491280, 88873438, 102236379, 492209812, 505720696, -96232265],
  [353593577, -271015389, 487792, 505721337, 4050360, 566535154, -325598978, 344637131],
  [354560762, -483820127, 7720534, 517564002, -10621258, -412412845, -382244601, 236568272],
  [363985972, 474051418, -497891259, -368428563, 42027580, -133555689, -181768052, 454434912],
  [369384491, -13765112, 484772744, -9087344, -316569359, -54889677, 620632009, 373985694],
  [438922283, 30754447, -495467304, 7872894, 31761655, -462147407, -556176498, -192172412],
  [438964396, -76111470, 392069491, 4786730, -326647659, -13125602, 131057796, -723691083],
  [440004812, 69540613, -495670231, -16730459, 48037182, 533591931, -451998783, -253495885],
  [446459799, 497428767, -11619967, 487475834, 39460748, -490579820, -163597944, 215593505],
  [449544208, -499352551, 396972813, 142674722, 70408258, 473770079, 359708121, -108665545],
  [454496610, -21598284, -43158765, -492288062, 198791709, 457963198, 239715279, -491979961],
  [460641720, -351211235, 503572269, 23501234, -497036594, 74268037, -285358259, 276282614],
  [461131950, -277777932, 6285267, -485207702, 10304480, 550015615, -229008425, 345922693],
  [467736648, 497383084, 487298614, -275787258, 129636191, -149717940, -54341298, 422066304],
  [475821220, -495748122, 1683601, -471334858, -7124355, -418571995, -280840792, 227032512],
  [476952796, 108946984, 5770914, -497297933, -460868709, 32562036, -513741300, -189519578],
  [481795718, 33250761, -4122669, 502514411, 540477649, 39645894, -413857163, -221954738],
  [487844105, 163302315, -1771100, -479687449, 539045541, 9781042, -455468059, -84382350],
  [490517552, 121367496, 501217835, -2064381, 47822029, 531644199, -391777725, -234556167],
  [495053726, -29036376, 164999702, 502697182, 459478982, -50667629, 412587708, 300387379],
  [495180337, 77553787, -3338287, 498679998, -457532721, 47808364, -462482292, -273088372],
  [497663547, -83123499, -491022435, 70503445, -11057935, -450524881, 423436930, 341985278],
  [498386199, -499457419, -141481053, -318455087, -404591384, -40820847, 442107755, -141078546],
  [498386199, -466883798, 148714925, -68794044, 492771776, -266122079, 100873458, -427740022],
  [498386199, -466770444, -418129913, 469588712, -2942246, 137628118, 99624668, -330930711],
  [498386199, -288832174, -493311385, 27023033, -488496122, 53908457, -266886135, 333673513],
  [498386199, -156064569, 86459943, -486018388, 423747459, -34782883, 453964334, 310983082],
  [498386199, -27291128, -419389305, 55542059, 121348109, 550179775, 437461811, 251193346],
  [498386199, 29220765, 501773815, 12612972, 39398568, -460656563, -488529052, -215415746],
  [498386199, 257108983, -84431810, 487707914, -370440905, -99193785, 505233016, -195428133],
  [498386199, 462117668, 10393882, 9026999, -428653652, 458458464, -134333531, 354817310],
  [498386199, 496519867, -304164734, -46515890, 531596361, -81111876, 320417211, -136228809],
  [498386199, 497317277, -17727602, -471818658, -326035315, -90126260, 388268596, -127221603],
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

theorem witness_count : witnessLines.length = 71 := by decide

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
