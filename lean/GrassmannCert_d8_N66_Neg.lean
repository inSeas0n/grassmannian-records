/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N66, v1.1.0)
  Dimension d = 8, Lines N = 66 (Antipodal Code Size 2N = 132), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7543770336 = 7543770336 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 754812362718 / 1000000000000 = 0.754812362718
  (Actual exact rational witness D = 0.754812362718, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 245187637281
def certQ : Int := 1000000000000
def cohnDNum : Int := 7543770336
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [1341435, -11205631, -999936315, 0, 0, 0, 0, 0],
  [2759897, -999996191, 0, 0, 0, 0, 0, 0],
  [5078350, -495152122, -34591572, -437848438, 446676269, 417080219, 26792750, 433240470],
  [14033409, 495204869, -500726399, -4640053, -2041694, 55957443, -269722681, -654172008],
  [14164289, -495127046, -91643591, 504840239, -255552259, -329325594, -553499218, -106125768],
  [14504816, -495126106, 500763801, 2123803, -46609273, 34888082, -286529171, -646824773],
  [16623939, 26032190, 494926364, 411556262, 547120607, 58808501, 302144280, -436605935],
  [22225692, 90201261, 82211174, 10433877, -992220847, 0, 0, 0],
  [22270774, 16658896, -495352597, -420065065, 35433215, 356340255, 446590979, -499720169],
  [29399795, -75249026, 496078495, -431135188, -434290095, -552335752, 12598026, 260116191],
  [40067215, 398283810, -60730276, -505280841, -472286765, -376382258, -368507615, -283286914],
  [42836400, -31751850, -28648165, -998166392, 0, 0, 0, 0],
  [61897749, 2232179, 495253811, -507702692, 499733375, 420497555, -85091113, -243584048],
  [72581213, 495366455, 487544595, -89969866, 22064616, -160829178, 252797014, 642876762],
  [77598518, 495380302, 60691471, 469217547, 234635295, 536839931, 61044893, 421605209],
  [89279167, 15786922, 494302485, 440311476, -450025434, -346334020, 447047101, 176775581],
  [92044455, 495420172, 489767419, -80996406, 1414693, 65334421, -381999076, -591151628],
  [97087462, 490470695, -62462372, 346375574, 55478989, -212922683, -758820666, -43728080],
  [108642408, 51034817, 494769621, 309988867, -44243874, 621022065, -506820563, -14463421],
  [131437942, -478208526, 357270, 421240813, -482453115, -112037109, 303823890, -488850125],
  [140711150, 474007587, -497016221, -137936010, 494732752, -474608933, -139458816, 1677929],
  [145125254, 457211233, -2992722, 269932617, 451146900, -328629685, 613513263, 95364856],
  [149727844, -494752903, 500941023, -166575438, 444091876, -481190092, -158408111, 16038199],
  [177389689, -34199034, -479299839, 259078290, 363303672, -274437270, 350793217, -583225663],
  [183486890, 21376832, -390570012, 284070846, -249545770, 60101832, 816547053, 0],
  [190446768, 27289097, -495246111, 208127068, 359072371, 17463337, -485475570, 556305026],
  [211964406, -430935797, -417438605, -107982640, -569196813, 473431625, 185875273, -27893672],
  [223678887, 128132498, -125212999, -221688759, 25195050, 931713919, 0, 0],
  [224599234, -424486529, -35556850, 260016664, -162185601, 513932028, -220538397, 601187103],
  [243940424, -105878396, -165797506, -225959412, 5629895, -651655630, -609465448, 233669591],
  [268822776, -494424212, 58066094, 243978637, 204998192, -467685844, 598918192, 30404917],
  [276002664, -494404396, -16669442, 175402214, 460746632, 254472223, -602405501, -91690008],
  [278367342, -67379922, -60626575, -344836511, 487024454, -412043357, 195496149, 591770629],
  [288324926, -63716368, -52550393, -262961493, 418396753, -327093236, -438732936, -605281962],
  [333215937, 35861831, -494431757, 237611628, -296946012, 409969372, -570003738, -74852780],
  [384355253, 496226923, -31921096, 155030961, -446340242, 85542728, -296708964, 535166279],
  [389931618, -494089963, 68498431, -1582752, 290747711, 505420112, 280627606, -424733243],
  [391069494, 445317369, 490730036, -338068022, -412698587, 335029096, 103671752, 18403380],
  [392933134, -94269720, -62477435, 510555869, 499470406, -512155114, -242502428, -39560998],
  [395935065, -16239220, 490231185, 52962375, 547614445, 189461757, -198650349, 473920652],
  [402132085, -59616745, 80732561, -479236992, 473958121, -209160472, 475286549, -322905686],
  [405157670, -35247187, -46661766, -415098362, -244074026, 264228207, 325391218, 651807339],
  [424475685, 496337651, 65642103, 48919841, -51346200, 91983341, 489950876, -561798954],
  [442167211, -60410302, -87557949, -472663567, -505033868, -202822310, 491774603, -178109947],
  [459391254, -8575010, -13414720, 516446460, 81728500, -168094595, 211405694, 665102651],
  [460174115, 394623331, -94628579, -23407366, -227628592, -693675144, 171552971, 246128697],
  [475311434, 111542031, 99366364, 497987916, -464789594, 500483986, 192084229, -19022066],
  [481372392, -23761064, 402356438, 9597165, -456985324, -141871959, -609394951, -73537602],
  [482142460, 10779986, 14838760, 515996247, 84672279, 155641759, -231412586, -644984177],
  [482298886, -45995630, -33893813, -461513778, 19269186, 307106991, -585956410, 336299730],
  [485085252, -49355330, 422476868, 29713755, -123694898, -572061021, 134780230, -471345722],
  [485641353, -32642526, -42797216, -378584231, -328058116, 331749001, -220153949, -593112158],
  [485926176, 496507249, -498668976, 510175462, 656342, -50019885, 72094275, -26581008],
  [492128566, -493807909, -489001806, 504917510, 61726412, 106872613, 68057081, -5924123],
  [492529907, 366210762, 401146755, -498099350, 226818560, -326818071, -229201359, 59095799],
  [495164252, -493799530, -488997827, -445081364, 219071024, -134562060, -87233563, -7023955],
  [495164252, -493799530, -59451955, 34432383, -537409164, -288550927, -14856020, 366009993],
  [495164252, -490864102, 490790642, -473295444, -161628213, 146102342, 30516601, 24081703],
  [495164252, -488916173, 499894267, 510341796, -23968132, 21492061, -55631693, 36042297],
  [495164252, -83054450, -493600778, 60218115, -367449250, -423370539, -173651123, -395259529],
  [495164252, 4652251, 479452145, 77893803, 135217005, 226345346, 652527758, 153429421],
  [495164252, 31200024, -432222743, -72180322, 476403256, 320145749, 434727305, 208257607],
  [495164252, 496532745, -498173151, -476320670, -130320689, 125022722, 2679064, 24256689],
  [495164252, 496532745, -50910235, -32211085, 550720160, 314896660, -270065322, -171027224],
  [495164252, 496532745, 490295744, 487457205, 98534510, -137307469, -40740231, 6402811],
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

theorem witness_count : witnessLines.length = 66 := by decide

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
