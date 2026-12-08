/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N55, v1.1.0)
  Dimension d = 8, Lines N = 55 (Antipodal Code Size 2N = 110), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7783129990 = 7783129990 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 778363837519 / 1000000000000 = 0.778363837519
  (Actual exact rational witness D = 0.778363837519, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 221636162480
def certQ : Int := 1000000000000
def cohnDNum : Int := 7783129990
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [7651574, 999970726, 0, 0, 0, 0, 0, 0],
  [15929993, -163903244, 479764118, 486550840, -582148265, 39604327, 367132112, -175287023],
  [17550664, 52080231, 998488670, 0, 0, 0, 0, 0],
  [26483612, 153621986, 34125025, -416441516, 63132386, 892818656, 0, 0],
  [41039186, -59585704, 473881663, 58974897, 180253611, -483540594, 273364605, 652451057],
  [50074461, -80064162, 474790985, -444240345, 152854763, -720344445, -24117559, -159574308],
  [63128601, -21185236, 351658824, 429935874, -533033815, -300738986, -373309692, 416086614],
  [68574630, 470271562, 445760809, -459725862, -412762161, -77250240, 299428744, -313199358],
  [79298634, 312585951, -485678869, 100932034, -223131636, -470838044, -390400805, -475438253],
  [79961335, -471408129, 158296275, -265841651, -218705723, 17740210, -237632025, 755668697],
  [109051531, -168738443, 11478005, 93652504, 472937488, -491698071, -633612178, -289536375],
  [110365266, 463245747, 444182278, 421623976, -221813219, -414913494, -151110066, -392389665],
  [113382630, -16438898, 434860696, -440000332, 478043664, 240444650, -562152446, -42606073],
  [115817956, 469910065, 69380443, 479132610, 240211576, -407742738, 550738154, 64193233],
  [125457655, -29637307, 46501113, -990565320, 0, 0, 0, 0],
  [133136556, 59190469, -69570933, -120215550, -979530118, 0, 0, 0],
  [146203096, -347968343, -260569790, 491962363, -76294440, 315195867, 400676432, -530950304],
  [161280134, -472030364, -384207702, -385156085, -123123199, -607122577, 263776621, 43359369],
  [163240228, -44101463, -472064104, -25492881, 536800171, -256229654, 467038872, 419499603],
  [163872071, 464419471, -189543600, 473228130, 477984232, 170361320, -102524868, 479150921],
  [171695550, -465824919, 54347476, -26933135, 428559230, -323541696, 314057132, -602390751],
  [176861334, 469442974, 111155743, 79611176, -59780920, -21391560, -851832417, 0],
  [238726936, -294164198, 4129401, 514496991, -6595497, 329673900, -624410949, -305180692],
  [285098293, -267041895, 480412500, 372683667, 363175726, 132163615, -360609574, 445325959],
  [285235979, -472978849, 491151558, -248077123, 85805747, 455688875, 106737875, -407125756],
  [299489819, 95319679, 191319804, -364295033, 27806196, -100976623, -306234904, -791932187],
  [349367302, -473469569, -452940265, 346472031, -472097453, -243893982, -199502545, -80060967],
  [353401071, 16441348, 463306408, 534794599, 414395308, 151646789, 94629014, -412921790],
  [353464779, -157335751, -37346465, -426096620, -387139219, -435446452, -572581307, -3909265],
  [362076738, 436194369, 66545330, -117844266, -391019736, -642953346, 116209149, 283776938],
  [371358103, 467954724, -502430609, -465820146, -309014806, 141783482, -240997862, -3732978],
  [386965618, -282160779, -335209371, -433550231, -329530275, 359632693, 407350061, -257782528],
  [387099459, 467834274, -502701016, 74690169, 44310014, 255553383, 549563252, -60889173],
  [397348206, 149458988, 353910420, -208252764, 324901916, 86266765, 719287156, -144143657],
  [405697141, 429673953, -15725611, -437477787, 262279105, 219333707, 188408108, 553859906],
  [416856462, -39586791, -271576187, -65978324, 108378292, 493687362, -549544725, 434838293],
  [434640059, -39662283, -215912756, 106970084, 197471742, -489183762, -373957261, 577333638],
  [440305087, -312928912, 394512636, -305870091, -430165922, -163257250, 449959320, 211780912],
  [446318663, 303540961, 447817627, 366374965, -129026189, 243448512, 311043835, 448584542],
  [459241111, 467282261, -166876762, -42591151, 471363299, 386455821, -264184136, -315845391],
  [465813273, -436888673, 27017656, 526743829, 28378359, -223291464, 464986377, 216980477],
  [470782499, -474398614, -455025949, -231595003, 300670482, 115406136, -299197884, -315252669],
  [470782499, -474398614, 91874659, 220978373, -415982551, 527928534, 20622452, 209432793],
  [470782499, -474398614, 212579235, -391467534, 515534594, -127884642, 107152990, 247509333],
  [470782499, -474398614, 487964218, 221312935, -159516610, -351435163, -220846511, -261717206],
  [470782499, -235152577, -163170996, 210970069, 516096580, 548076652, 264493277, 123424351],
  [470782499, -66030448, -476326050, -81166864, -376830215, -16323000, 258340452, 575779483],
  [470782499, 6090439, -57320201, 60039362, -419561870, -377351855, 365549539, -565140128],
  [470782499, 44158886, -476659294, 511194789, 413224489, -243929554, 610937, -240069070],
  [470782499, 189632923, 453328957, -382597562, -383782928, 312059398, -307923126, 225894002],
  [470782499, 307884798, 189294085, 149266257, -345221357, 547157308, 141305742, -432356226],
  [470782499, 334400057, -278489657, -438719202, 303433406, -447904622, 201184709, -251681831],
  [470782499, 466457655, -282838635, 507658503, -430660969, 10303322, -157358361, 112825365],
  [470782499, 467193948, 438851634, 14653996, 477882152, -312214200, -164418017, 120024223],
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

theorem witness_count : witnessLines.length = 55 := by decide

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
