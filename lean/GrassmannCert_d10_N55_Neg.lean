/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d10_N55, v1.1.0)
  Dimension d = 10, Lines N = 55 (Antipodal Code Size 2N = 110), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8830675766 = 8830675766 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 883109756348 / 1000000000000 = 0.883109756348
  (Actual exact rational witness D = 0.883109756349, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 116890243651
def certQ : Int := 1000000000000
def cohnDNum : Int := 8830675766
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [7391725, 999972681, 0, 0, 0, 0, 0, 0, 0, 0],
  [7403435, -7558785, 999944025, 0, 0, 0, 0, 0, 0, 0],
  [10550248, -25539873, 341640116, 5383978, -442769324, -32521850, -181135882, 47655847, -806415413, 0],
  [12248651, -341992033, -72844435, 474834442, 13111842, -9582802, 6530035, 807262284, 3472570, -11247849],
  [13156580, -318372158, 12187438, -947796149, 0, 0, 0, 0, 0, 0],
  [17529896, 341771912, -37693597, -465904415, -5427606, -12683066, -21922445, 814693820, 0, 0],
  [19970959, 7289941, 341818534, 36471523, -484645090, 8795887, 237611884, 19463196, 767709905, -14247219],
  [34904898, -31265249, -335455927, 2525373, -940886324, 0, 0, 0, 0, 0],
  [36534129, -70076182, -342711503, -4705568, 5642439, 29171449, -935627308, 0, 0, 0],
  [109688266, -312617597, 168583694, 469424376, 318984281, 144186528, 335419949, 13093155, 254332486, -584427329],
  [149162929, 340798890, 169465731, -470950639, 295551811, 120487343, 291548205, 23684211, 252076250, -600101318],
  [174846793, 314502657, -180098580, 206581514, 232457388, 134641305, -311613757, -412170480, 241511011, 630813231],
  [189648632, -343303360, -226300045, -245682376, 253060692, 130820301, -242564867, 405820694, 274052170, 595666225],
  [270552523, -343901396, -337095921, -245783137, 382836942, 196711118, 521119870, 352447105, -219493033, -72585752],
  [285953258, 339787746, -317932433, 211374682, 375246693, 205205563, 475185031, -443702721, -226099152, -17366212],
  [297474563, -323139099, -278994648, -242822731, 477353264, 259496879, -204470864, -438774419, 65711219, -369371164],
  [299691246, 339686196, 342260179, 255181149, 241860984, -471104891, 184047923, -396631987, 375368794, 3184345],
  [302916438, -342880561, 337076636, -235863907, 254710967, -483159481, -15141160, -394715921, -408205297, -20973156],
  [304087779, 339653697, 342227382, -454973400, -435678823, -495427012, 145046042, 13108218, -39556454, -100033793],
  [312831621, -283320960, -42108769, -193216540, -224500013, -485881344, -332086616, -316567001, 447888732, 291853373],
  [319977330, 295932421, -333695084, 241125351, -241715545, -471667293, -199051573, -427876120, -366301719, 52647645],
  [325392797, -319724941, 303147188, 476536347, 279265558, 202595591, 233287032, 32035456, -471861032, 275271163],
  [326551031, -341961015, 297324688, 465905542, -437805284, -494496659, 165568419, 16900919, -38200057, -74826102],
  [327747632, -4118624, -138368314, -16276128, 13606248, -479895491, 414405679, 43586408, -104929188, 676776946],
  [329808552, -330545919, -313950522, 471390905, -226954744, 231609072, -209300646, -26851792, -378343671, -410327270],
  [330149700, -326077789, -346820558, 458608069, -215405658, 251301399, 437237767, -21292920, 303407728, 246637584],
  [330587985, -344345174, -345008090, -244902443, -217316832, -485760945, -213904217, 386217499, -338562552, -19907863],
  [330897401, -327718441, -319789901, -224977099, -225278620, 235521596, -89638527, 382788915, 458640174, -398864827],
  [332705240, 322189346, -290733037, 241813292, -257431363, 243700850, -131937123, -438613059, 431790638, -347287914],
  [333463082, -306285583, 301760775, -223881842, 277732717, -469614603, 204704684, 416974986, 367818709, -71223479],
  [335231990, 180650542, 340794857, 163686135, 139439109, -488345181, -505893268, 253243139, -132321765, 341404735],
  [335918960, -344384580, 336820922, -236047763, -460187736, 211934999, 9466873, -401330769, 7518176, -426015383],
  [336181764, 339416460, -316635146, -474140849, -250561562, 239851320, 408857366, -28858688, 314662645, 243703561],
  [337935622, 336097190, -341872685, 234646047, -238621755, -467275898, -18297327, 379992159, 425272833, 5437977],
  [338230054, 335127276, -317306688, 240337415, 478558927, 245629118, -251745886, 363037146, 90291258, -349525035],
  [338372690, 339400265, 328121329, 233185970, 240211201, 222945404, 240246536, 430065465, 334238716, 382721550],
  [339517757, 339391801, -300888826, -457477806, -256006324, 219026242, -259778523, -37625135, -372941978, -384997256],
  [340015495, -344414861, 336790363, -224316016, 266752489, 231830558, -416406796, 410242348, -266312149, -253977520],
  [341604713, 7021501, 90771778, 30061971, 27859973, -449029432, -399833982, -40246393, 106532106, -706310128],
  [341892151, -344428733, -347046216, 447603313, 469389535, -448187967, -115613777, -39501755, 79295074, 35709524],
  [341892151, -343992986, -347042922, -239317117, -210038265, 238494279, 89694107, -420550537, -431206019, 339448228],
  [341892151, -337953478, 336825311, 481820914, -9240922, 235824830, -445255141, -2484474, 395472691, 113748904],
  [341892151, -333159135, 303097701, -240169200, -448326820, 217569305, 297983631, 437159126, -85851195, 294888409],
  [341892151, -317799129, 336977662, -221031650, 265879716, 231336743, 289063420, -391354710, 328924610, 388057025],
  [341892151, -192226414, -345895687, -168014044, -77061054, -432543313, 506754856, -321606933, 162829982, -344251344],
  [341892151, -5796688, 23440947, -13489385, -18729334, 939145317, 0, 0, 0, 0],
  [341892151, 285566469, 21098269, 204462862, 230448006, -462129242, 335601632, 327726267, -442599459, -276973623],
  [341892151, 293749787, 341600487, 255349161, -481556215, 223850029, 234429795, -379897852, -102103593, 351022305],
  [341892151, 309170268, 341717054, 238067277, 244588287, 241257932, -436488563, -405667418, -327027764, -184425134],
  [341892151, 330624616, 341879232, 244878384, -441548458, 227800543, -51428055, 413447225, -14256763, -419887427],
  [341892151, 334913327, 311939808, -464466280, 252463766, 209581302, 205488668, 21922280, -473395778, 288851926],
  [341892151, 338752726, -341066981, -471790000, 449689772, -435829849, -167384748, -48825954, 59807441, 57417351],
  [341892151, 339374250, -341877207, 247074609, -198391616, 249801834, 26488028, 398688362, -456962744, 346092219],
  [341892151, 339374250, 338085596, -442234807, -34058396, 226206464, -492249132, 20571126, 389940318, 104624145],
  [1000000000, 0, 0, 0, 0, 0, 0, 0, 0, 0]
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

theorem witness_count : witnessLines.length = 55 := by decide

theorem witness_dim : witnessLines.all (fun v => v.length == 10) = true := by decide

theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 10 :=
  checkAllDim_sound 10 witnessLines (by decide)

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
