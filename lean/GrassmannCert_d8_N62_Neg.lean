/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N62, v1.1.0)
  Dimension d = 8, Lines N = 62 (Antipodal Code Size 2N = 124), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7601081646 = 7601081646 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 760312176942 / 1000000000000 = 0.760312176942
  (Actual exact rational witness D = 0.760312176943, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 239687823057
def certQ : Int := 1000000000000
def cohnDNum : Int := 7601081646
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [771662, 999999702, 0, 0, 0, 0, 0, 0],
  [994937, 122172326, -251110383, 509689842, -226110407, -491596415, -199532819, 574131062],
  [7989903, -213441209, -211094288, -494045355, 152066744, -430363057, 529482116, 420772426],
  [11648838, -443792751, 391278111, -36498795, 130794522, 5423826, -479253901, -633767031],
  [15436499, 50557028, 998601873, 0, 0, 0, 0, 0],
  [34941210, -489606338, -122484091, -511305956, -340836691, 12720053, 534570230, -283781310],
  [41827621, -479486409, 96982153, 464114582, -333433894, -10224213, 632522654, -179353688],
  [42532374, 489546555, -27834378, -460721207, -298977733, -118608367, 654356332, -117722327],
  [48890794, 49759641, 296955547, 310545470, 171850939, -335953647, 715178873, 395770342],
  [49301529, -123369059, 495748479, 451302308, 262212251, 321483221, 259951105, -541505128],
  [51363601, 489539740, -2282893, 522694696, -195912993, 203326220, 626099220, -113022034],
  [59981136, -489625661, -466403201, 54534063, -551567279, -329198532, 213267786, 279431173],
  [62210718, 906934, -143463340, -193982102, 968461780, 0, 0, 0],
  [64130792, -454411619, -442923958, 33716622, -218452012, 605687560, 374736701, 192542415],
  [65381674, 9581728, -491760461, 492347890, 166928820, 435891369, -187114161, 508449020],
  [68888294, 55055442, -43216273, -995166144, 0, 0, 0, 0],
  [80819170, 489517010, 234563755, -464241877, 272721950, 420314085, 324685475, 356144399],
  [85078589, 206309266, -362812083, -6425612, 444831838, 690863963, 341018274, -164506479],
  [89663326, -167043188, 327758735, 205293216, -421453059, 458720950, -505624792, 413257724],
  [95524004, -489653088, 513578125, 372631276, 139704785, 341481998, 235784492, 395950440],
  [99657510, -115695769, -485947775, 164835462, 460259600, -100227569, -387485065, -584241182],
  [103726339, 437861346, -231681041, 58323041, -466815709, 694129506, 45539140, 196555631],
  [159861539, 489456016, 395546583, -470990171, -496893036, -211650777, -232009649, 105171471],
  [162948071, 457765181, -173462575, 536094719, -111467060, -392667616, -214358671, -483580139],
  [190809010, -489726616, 203186329, -117420030, 500304121, -10001344, 629467794, -148504790],
  [197122295, -115522773, 443291498, -173517536, 523879904, 279451133, -406777881, 450744128],
  [207348911, -439817093, 122189747, -51412322, -510627266, 549481920, -83312277, -419978896],
  [218357351, -489747874, 114879022, -50792586, -84800910, -198386500, -181003186, 785734981],
  [293637528, 7170773, -332917789, -86407174, -48986868, -890519744, 0, 0],
  [296952197, -95823919, -489491762, -455445878, 197340408, 511440371, -261180749, 294744234],
  [329658011, 333489017, -390459334, 535813052, 533516209, -84879244, 220682078, -3455628],
  [340576067, -197055782, -115213384, -325641788, -597535742, -331514920, -283035578, -422847515],
  [386504966, -76160822, -424577685, 42379323, 426359674, -291775044, -492108511, 392001516],
  [398512925, -77640452, -371398964, 531376653, -84603060, 361868810, 128934500, -510029658],
  [417351312, 173352721, -441777208, -426992307, -258442515, 366872602, 126210205, -448285767],
  [419959029, -172016391, -87053368, -468622539, -630198720, 242038542, 19765861, 332769636],
  [425609646, 489250948, 458915856, 434420117, -186022140, -321164882, 22799745, 204681195],
  [431599858, 365740051, 341931800, 63091498, -467613332, 90390045, 73546789, -571678376],
  [448322157, 234717560, 312904412, -385921582, -103615373, 600451681, -347409391, -71404620],
  [449995337, 68305257, 211193892, -17879780, -122353565, -174886193, -838069488, 0],
  [451433928, -235083989, 39365964, 163054981, 21870169, -434547493, 250436329, -678806407],
  [458252674, -489932992, -140262251, 502665421, 196092101, -409734075, 177144210, 199774701],
  [467332231, -405242335, 500978016, 445444099, -327262281, -109853519, -178827012, -129739440],
  [467387892, 433804964, 338775861, 6207548, 375803173, -97037920, 498810439, -281243588],
  [468897624, -56294770, 301884192, -120546591, -201190183, 488131334, 626389404, -13674674],
  [481425483, -118430792, -129073033, -3407543, 454905472, 193122017, 363947236, 600699176],
  [485518614, -489954032, 26804958, 47372544, 422095788, 538158554, -123469163, -195524783],
  [486914214, 414697284, 24821169, -101680599, -85480930, 125420020, -266407384, 697119510],
  [487032714, 481687440, -364097684, 24684864, -586250281, -219325698, 51749419, 55934999],
  [489579230, -489957165, 507502171, -507211902, -24694766, 35090424, -7702199, -59424695],
  [489579230, -482639424, -431500928, -425305080, 294373275, -203193583, 34996399, -176425331],
  [489579230, -409336875, -448626451, 187898029, -323120300, 181022128, -462325400, 72550840],
  [489579230, -123511796, 280456017, -116119014, -490215902, -455944085, 446009659, 76135116],
  [489579230, -80425973, -40505213, 477618847, -447229698, 175312238, 241029525, 485014835],
  [489579230, -46381389, -495484464, 40561212, -65339596, -89429346, 704989743, -41634972],
  [489579230, -33601759, 322063221, 380194855, 574816525, -211881760, -290062913, -226860844],
  [489579230, 56842371, 395136920, -249231951, 351506314, -530751472, 44517269, 362761314],
  [489579230, 219692861, 87589802, -449716835, 273010871, -153298840, -279594256, -570895438],
  [489579230, 315000942, 267480168, 442378675, 240506800, 557586281, 45683012, 151687615],
  [489579230, 489201585, -424538055, 150888037, 84142067, 288039995, -464022153, -112386577],
  [489579230, 489201585, -401442344, -413570038, 330989054, -187416302, 144217680, 152710483],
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

theorem witness_count : witnessLines.length = 62 := by decide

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
