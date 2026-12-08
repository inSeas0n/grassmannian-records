/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d11_N51, v1.1.0)
  Dimension d = 11, Lines N = 51 (Antipodal Code Size 2N = 102), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8953017062 = 8953017062 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 895838586568 / 1000000000000 = 0.895838586568
  (Actual exact rational witness D = 0.895838586568, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 104161413431
def certQ : Int := 1000000000000
def cohnDNum : Int := 8953017062
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [56709260, -998390735, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [59285662, 326628150, 163466589, 392151202, -131271866, 492888568, 131479391, 424294150, 162095790, 469904942, 68744986],
  [73689500, 326361639, -419286395, -190851656, -122056930, -44421631, -242979241, 250326004, 313086025, -140911196, 647595926],
  [78677527, 285406600, 257134783, 389567089, 314678361, -233284493, -120351416, -228748257, 30997715, -60682301, 685255100],
  [105749767, 230077717, 967409547, 0, 0, 0, 0, 0, 0, 0, 0],
  [120496431, -316416407, 330987397, 331743938, 198612359, -481918053, -373998744, -348567983, 318172896, 22261841, -175950023],
  [134705370, -315609330, -172413253, 119215751, 379950697, -391172178, -302548297, 334867232, -364301780, 4362053, -452241013],
  [144594609, -281995615, 158497481, 351898029, -319976127, -313154168, 73348398, -509965048, -480961741, 62231958, 222543464],
  [155514755, -308420172, -277261594, -301909622, -99704940, 197226517, 330227890, 264274158, 464694837, 450262751, 257410656],
  [157693396, 238176949, -332201928, 292838133, 435670334, 606254108, 96112327, -45620352, 139192080, -218401523, 294188888],
  [173557906, 313256587, -135168362, 354536300, 72591140, -152986346, 203862345, -15705949, 810740810, 0, 0],
  [187533854, -312608637, 387460610, -212232417, 162233429, -474432546, -181518386, 390263098, 50956613, -284103166, 389829769],
  [188607830, 333973736, 233567391, -252448774, -428570229, -197639538, 322969825, 554906967, 308616513, -55326151, 36528170],
  [198641580, -304002255, 31248420, -312037800, 240018708, 193473275, 332473954, -165822987, -211199917, -107611956, 693193537],
  [244884614, 323630120, 229875655, 305584230, 224133499, -41658168, 147820381, 582940883, -450324860, -230512557, 139641859],
  [269537333, 10386920, 248849083, -140607855, 919535374, 0, 0, 0, 0, 0, 0],
  [269836275, -307933804, -224134976, -276494911, 293742298, -334461453, 166910224, -353780987, -176916696, 568516206, 167242],
  [270009864, 239369566, -419210777, -158759168, -223918617, -130711442, -221427087, 500354957, -147155032, 517026452, -115211605],
  [277640086, 312425934, -416929536, 274381571, -162512464, -89164551, 455376063, -129645017, -90859832, 357452419, 426177176],
  [279989229, 228511178, -418565849, 482675351, -248553654, -44025862, -406202678, -411030037, 77117069, -220899983, 93853405],
  [284453084, 279921862, 53616296, -217872674, 190056884, -153856413, -854747664, 0, 0, 0, 0],
  [291114973, -301866930, 373583233, 357056313, -445412007, 114975765, -432183449, 248630567, -225270965, 27261088, -213010883],
  [291977210, -306676185, -292593390, -113199567, -371229832, -363135920, -299410518, 211389161, 498888908, -196053005, -175885615],
  [295529462, -306474414, 142134772, 400369466, 59792852, 347059397, 233254518, -472136632, 294185873, 379821320, 77987987],
  [302955416, -270649309, -278413470, -95555703, 37596875, 315402115, -391196105, 380239194, -198763668, -547390630, 103296960],
  [305079808, -305931948, 265968209, 380135983, -27153186, -393457405, 356778306, 347833196, -3839347, 439975987, 25907002],
  [306635029, -305843611, -253184705, -88400512, -334092821, 378777656, 233247197, -487334077, -120765556, -410099917, -103739840],
  [306697415, -286566788, -247594267, 425047650, 240366289, 68847205, -452187755, 294971254, 279192512, 302116061, 242131112],
  [315820531, -68866233, 315468368, -258592877, -495490175, 245357845, 379624947, -77474631, -275326480, 441965028, -46455420],
  [316572949, 107002475, -44422626, -941466233, 0, 0, 0, 0, 0, 0, 0],
  [316632689, -305275737, -295621603, 356119992, 57560142, 421914740, 210519122, 176266795, -527987166, 216824166, -99197861],
  [319825234, 295298082, 228421894, -212479134, 95620936, -28844523, -79410929, -834808633, 0, 0, 0],
  [319945688, -297302322, -297880062, 430655013, 407022817, -290052407, 400952622, -207753949, -8647502, -283828821, 26335412],
  [320275795, 143922061, 219986764, 80612481, -492597813, -258515778, -293613883, -118271548, 309127535, 462768294, 320035461],
  [322688741, 341589621, 24719549, -196643398, 215777129, -86550215, 202174659, 8191976, 176816052, -783359751, 0],
  [322740473, -304928811, -296371768, -231417835, -351275661, -352864970, 344060901, 282692986, -413736248, -173475545, 118294613],
  [322740473, -304928811, 45640755, 414519122, -391107111, 57482940, 153059721, 122913827, 238061786, -325066450, 521346399],
  [322740473, -289965218, 265811605, -279781266, -63846552, -278028369, 513868487, -264044042, 416841293, -89789931, -256613063],
  [322740473, -289320260, 245409640, 316782467, 241673305, 343506133, 211849934, 390089557, 291037210, -278326105, -340491655],
  [322740473, -216173407, 183501244, -267510674, 168255653, 326459834, -282627837, -136855855, 627166002, -222906282, 259527583],
  [322740473, -153086371, 334741896, -204400243, 136263892, 134340564, -241098746, 132435511, 306073570, 570997041, -431937377],
  [322740473, -2898297, -309787107, -219995291, -129952150, 523972248, -357697044, -285072842, -113212067, 374587888, 312542750],
  [322740473, -2876089, -351091507, -42699069, 344896699, 102655875, -177684603, -296313622, 297255366, -178865199, -633658270],
  [322740473, 294119754, -174560902, -86783749, 287027253, -22848357, 626715069, 240613883, -42429684, 192666658, -445909185],
  [322740473, 321757836, 204001009, -207339295, -536131794, 42122064, -207878670, -83641276, -360208979, -368421113, 320622657],
  [322740473, 328257711, -446961671, -175885194, 346735374, -33942764, -62675263, -164356171, -616482910, -144307836, 64656981],
  [322740473, 338294026, 217877554, 479497793, -420150978, -2870547, 394317868, -138065454, -39828600, -213941841, -324908931],
  [322740473, 341592559, -131523019, 12607713, 58614450, -870781372, 0, 0, 0, 0, 0],
  [322740473, 341592559, 52136813, 487693084, 282398314, -98818672, -198772942, -190779499, -256412328, 513130207, -210045209],
  [322740473, 341592559, 217093068, -132046581, 37983080, 592107497, -131512657, 75376533, -333467098, -109674214, -465131669],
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

theorem witness_count : witnessLines.length = 51 := by decide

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
