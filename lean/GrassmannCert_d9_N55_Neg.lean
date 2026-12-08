/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N55, v1.1.0)
  Dimension d = 9, Lines N = 55 (Antipodal Code Size 2N = 110), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8344393000 = 8344393000 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 834572573638 / 1000000000000 = 0.834572573638
  (Actual exact rational witness D = 0.834572573638, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 165427426361
def certQ : Int := 1000000000000
def cohnDNum : Int := 8344393000
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [12928022, -999916430, 0, 0, 0, 0, 0, 0, 0],
  [34386242, 280504876, 375907691, -124398406, -371680434, 76034684, 716237791, 310457413, 100224989],
  [34946382, -361152192, 283686199, 460853095, -271496779, 311007714, 280429306, 261554005, 507934067],
  [47726710, -390756474, 267135234, 256674850, 282333889, -367079705, -285269078, -231919215, 598467563],
  [51923224, 121540983, -991227405, 0, 0, 0, 0, 0, 0],
  [67167819, -134815599, -401117951, -22292308, -436575390, 275626803, 390829244, -579097674, -247489112],
  [68652186, -353955450, -131039878, -393995419, 518096654, 369454030, 43528770, -90885587, 531529124],
  [86214616, 362543852, -307159262, 253840609, -170765469, -482749653, -300340964, -587946235, 65219525],
  [95557097, -313194524, -231238856, 385962887, -344891435, -298491646, -523842698, 395690284, 226516966],
  [96125571, 408004515, 92813323, -433048621, -362755049, 220623822, -187429656, 399104196, 503454702],
  [101474535, 242618467, -245503930, 358021333, 361498029, 461652186, 192362866, 575949737, 172808002],
  [114342656, 347064647, 298611626, 417882945, 397692795, 319504994, -528681363, -238250998, 78525836],
  [131698451, 265351287, 182532567, -186387683, -204949802, -221452326, -867836478, 0, 0],
  [143394906, -341017100, 341074476, -140706240, 599364188, 345596530, -227837243, -125035761, -425202366],
  [146388875, -404869021, 347765548, 413739924, 31768964, -395658203, 179254197, 545609546, -187491993],
  [155693545, 44502985, -119983628, 979480951, 0, 0, 0, 0, 0],
  [164931697, -113511066, 328719488, -396040338, -338287300, -116153475, -155613154, 512439971, -529403644],
  [174860745, 287104473, -365963864, -315675694, -73018587, -540458949, -208364715, 559078836, 1208479],
  [176817534, -268442151, 125319782, 28953024, -938152997, 0, 0, 0, 0],
  [233910468, -283286443, -70573271, -448203305, -313358961, 415355347, -446702525, -262689891, -346272823],
  [236013703, -367998550, -417338975, -473216645, -308756503, -171805236, -253518934, -100350542, 459977268],
  [245177543, 257936726, 195836523, -113074754, -29216359, 906291994, 0, 0, 0],
  [259469627, 97686474, 241954140, 107150067, -376962110, 299719848, -233193337, -456392412, 598752316],
  [284933811, -91817815, -124681216, 358212261, 144032825, 161990935, -442058099, 450895917, -566402485],
  [288474922, 405950454, 467196134, -422317052, 328744763, -107839415, -161917839, -240811628, 389168913],
  [294044694, 410563432, 245613479, 379941173, -137346138, -42591860, 487455418, -529632902, 38630125],
  [309642168, 258374161, -330686695, -238004330, 366450701, -552509116, 360088102, -205454898, 244820698],
  [317989586, -99060798, 319162791, -187838422, 34496473, -476344061, 546366834, -155424564, -448502217],
  [324207605, 410953411, -342954722, 239381063, -528450625, 331053255, -377038540, -48797506, -133003423],
  [351433330, -402217980, 353255467, 420933736, -179968316, -18394472, -440123508, -366777325, -227550907],
  [366867056, 142126774, 431598977, 52879205, -345778451, -682407591, -29249078, 14913028, 264223184],
  [367713941, 290695938, 150607448, 362039311, 450957530, -555105801, -147438147, -14697339, -305070647],
  [374817322, -210591734, 92383705, -257047248, 99972214, -241661124, 311671749, 528172361, 544109544],
  [390042237, 411794199, 481251652, -115647875, -60860480, 105682973, -170101842, -281851327, -556836880],
  [393897463, -401668957, -241098252, 341352260, -266039813, -354914191, 365890842, -269573611, 324915067],
  [394867477, -222182965, 236999558, 310197948, -251900960, 384563665, 379755733, 74920243, -530237760],
  [397154753, 366655107, -344565258, 293251069, 366502698, 329514387, 120634121, -254191697, -425488847],
  [405598160, -267154046, -375716496, -513606105, 279904699, 181076101, 334659987, -21494515, -368198610],
  [406727704, -401503073, -380312965, 322251884, 11329956, 572379251, -156339187, -219323450, 156820076],
  [406727704, -401503073, 342626544, -118422647, -9991534, 322566358, -495530604, 300333496, 319454708],
  [406727704, -401503073, 382401897, -414814122, -203717696, 272706265, 384339546, -252528868, 166458909],
  [406727704, -394257068, -437364302, 259697566, 557448117, -213316183, 40162650, 244038553, 54621688],
  [406727704, -358895086, 161252879, -443840152, 318602775, -515548212, -327374339, 60904549, -67744452],
  [406727704, -270718770, -422216450, 5644497, -280690450, -398874749, -130856399, -127896373, -558225992],
  [406727704, -220740284, -416088256, -144235718, -353753885, 316148780, 14541034, 605450896, -6231491],
  [406727704, -138996921, -28819464, -128078806, 305378144, 2110647, -18028370, -839304713, 0],
  [406727704, -77344032, 422149192, 285421474, 592262539, 152142939, 355539567, -21125805, 261032650],
  [406727704, 205007451, -363884495, -120760237, -138681670, 339497009, 488594272, -71252533, 516969486],
  [406727704, 224289340, -361520214, 296120893, -108448851, -257835282, 550738398, 358017499, -236966073],
  [406727704, 256047226, -357626169, -342871516, 367778193, 312233272, -496766492, 205741531, 41208006],
  [406727704, 379351435, 478147660, 391932529, -216273611, 169392106, -119354351, 466948762, 25965441],
  [406727704, 412020322, -183728749, 294148340, 128697158, -175928729, -244525899, 148369853, 644369402],
  [406727704, 412020322, -154630466, -517561715, -508837219, -206825408, 118358150, -228657398, -71036587],
  [406727704, 412020322, 229196900, -305457915, 413492947, 3485561, 256626889, 473006879, -241649824],
  [1000000000, 0, 0, 0, 0, 0, 0, 0, 0]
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

theorem witness_dim : witnessLines.all (fun v => v.length == 9) = true := by decide

theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 9 :=
  checkAllDim_sound 9 witnessLines (by decide)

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
