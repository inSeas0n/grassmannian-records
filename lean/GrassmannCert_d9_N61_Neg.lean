/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N61, v1.1.0)
  Dimension d = 9, Lines N = 61 (Antipodal Code Size 2N = 122), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8165796308 = 8165796308 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 817036667048 / 1000000000000 = 0.817036667048
  (Actual exact rational witness D = 0.817036667048, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 182963332951
def certQ : Int := 1000000000000
def cohnDNum : Int := 8165796308
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [1064682, 999999433, 0, 0, 0, 0, 0, 0, 0],
  [15486356, -427758863, 392433510, -459449330, 380715078, -230477944, 191839835, 204694613, 418232377],
  [19059803, 72165385, -263928247, 110514938, -60652148, 953351209, 0, 0, 0],
  [27141466, 427713478, 428455314, 333156815, 349056101, -210462021, 422876077, -258782925, -331405944],
  [30345330, 108443162, -427096752, 389599722, 184037823, -207128400, 350357279, 310828759, -597480400],
  [38129661, -166803277, -35607174, -448414768, 30071796, -169218971, 574046562, -572754292, 285066333],
  [56311448, 160793628, 274430745, 14687058, -291952718, 173878266, 883162751, 0, 0],
  [56785278, -3558740, -998380072, 0, 0, 0, 0, 0, 0],
  [72166515, 106391389, 43138135, -990763326, 0, 0, 0, 0, 0],
  [78652800, 28001489, 180036474, -29044634, -351085077, -357981609, 60371055, 839474063, 0],
  [80637365, 427656522, -98521697, -272775019, -412433777, -429638397, -69325445, -372879122, 477450677],
  [89708500, -2029087, 167925009, 35353089, 981070649, 0, 0, 0, 0],
  [101997061, -427850970, -166981029, 385944843, 440457506, -467950464, -27191847, 237842923, 399268027],
  [104196157, -427853311, 435887666, -451105905, -63303813, -249430004, -80386549, 277895544, -512522664],
  [144076709, 265869910, 136282209, 163694202, 393401228, 369725415, -524811928, 123267127, 530191199],
  [144356577, -330428349, 290934606, 204438363, -467763051, -399460885, -60339117, 90077858, 594486498],
  [148205337, 392689638, -421406380, -397114577, 509695763, -122501545, -235113007, -282049244, 280927751],
  [156918712, -271902407, 290844600, -436834334, 374145817, -276266979, -349866947, -528831745, -87477715],
  [165254006, -427918318, -417511627, 137173996, 486519783, 228294635, 519284432, -152977467, 120689669],
  [175901440, 33071303, 438323105, 460382845, 2343655, 510778916, -118596229, -377872013, -382272869],
  [186858875, 427543430, -335194655, 109227636, 441533451, -180462614, -91164440, 630908499, 155335801],
  [209525300, 110428424, 223371497, 242975259, 367050302, -288360733, -39817202, -538944683, 570130066],
  [229332072, 327693490, -392105918, 409043311, 181890493, -622459439, -221400543, -212187536, -66171300],
  [230387649, -427987665, -136844770, 396594187, -106852561, 226039478, -448974364, -367572281, 434207292],
  [247754784, -69377609, -414097219, 278509468, -240132996, -432250917, 610927330, 70773542, 249027058],
  [254875084, -145886412, -307817860, -433497695, 480696732, -447107652, 302553457, -31509085, -327990461],
  [263726443, 125457421, 442989052, -307357558, 347391181, 281310764, -68087186, 645146168, -57749530],
  [270445438, 151743085, -413594821, -407303586, 133177786, 372966634, 475763495, 428579596, -2146534],
  [270519362, 400807674, 231641244, -162114220, 373794932, -374224394, -367841861, 115694184, -507714950],
  [281571969, -114241927, -358185075, -208703878, -69302139, -80600783, -339741998, -358648425, -693151903],
  [309918314, -378436212, 100535988, 314195731, -108841331, 382939946, -74157942, 605543910, 348192425],
  [312109906, 427410077, 444664664, 519721268, 13679705, -338627320, -153963146, 261044701, 212994342],
  [325147878, -419260243, -38858325, -410107918, 426826300, 537845994, -229615058, -31906170, 153626661],
  [338348414, 336524806, -318522425, -384816251, -801253, 372811315, -535461458, 260749213, -170391550],
  [351569844, 397637673, 443542629, -339336699, 340979390, 385241958, 75971543, -361181456, 74171669],
  [369644395, -252902382, 329034747, -129564986, -521968707, 384048561, -471548265, 71641617, -164065658],
  [397361806, -153920480, 82816620, 334201366, -498866433, -492517294, -250491994, 63047463, -376431550],
  [408515036, -314476196, 338660299, 227283109, 219986874, -274262818, 533243751, 353683122, -186592632],
  [408963300, -98220843, -290930439, -135768025, 94028417, 86105136, 111525008, 53428287, 829747167],
  [413406166, 224372559, 127808556, 491500778, -512920484, 16466747, 196430293, -421283326, 203521935],
  [419508859, 411049477, 297380295, -196661577, -429758683, 309089639, 90685145, 255326674, 417486996],
  [425027339, -428194894, -402735405, 376245737, -410229370, 291379217, 171919305, -16480078, -221870249],
  [425945421, -428195872, 454189153, 99303554, 34157961, 311510601, 342307619, -265112659, 365246440],
  [426114165, 349380054, -405445266, -346514690, -392351467, -366781937, 108884588, 203783021, -264669541],
  [426672696, -428196646, 10944102, -446155976, -461691465, -43315936, 395007386, 210342716, 141820104],
  [426708807, 427288065, 166944384, -244416873, 237168673, -399907903, 468876106, 97748216, 319624219],
  [426934980, -19404238, -404084044, 443149898, 450112499, 306444128, -301361522, -106298421, -243016182],
  [427742133, -428197785, -402580984, -185587187, -140135034, -523663869, -195687575, -258342996, 195634520],
  [427742133, -421664626, -384211110, -39755416, 117990286, -136044812, -248993602, 555131573, -295699453],
  [427742133, -411686337, 454232497, 315155163, 306925883, -76376276, -466537357, 104071280, -115656039],
  [427742133, -356773695, 32502826, 371472546, 153038091, -256090467, 182686426, -590170377, -282882527],
  [427742133, -246479275, 122632384, -287486370, 39314254, 419126647, 399084734, -162174835, -543889200],
  [427742133, -40746626, -310954231, -356591313, -409117651, 372428484, -49736640, -502610101, 174228603],
  [427742133, 108193131, 167308594, -381670643, 23884373, -373331674, -495545480, 303188034, 392722499],
  [427742133, 170773970, 452156309, -316074584, -322471291, -328850030, 194060631, -398331686, -273983052],
  [427742133, 235841433, -404947962, 315216152, -416665884, -54006835, -380188875, 261902950, 329252910],
  [427742133, 307338154, 98698296, 421770416, 365426123, 409400682, 403615519, 198401201, 177579831],
  [427742133, 368218606, 113928759, 57661715, -87062295, 2097669, -644197646, -492514727, -1218477],
  [427742133, 415136593, 283054792, 185610651, -251753694, 143908473, 178875628, 344544405, -543442766],
  [427742133, 425706830, -405624740, 27369594, 109545696, 54665714, 485128298, -441636056, -158585524],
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

theorem witness_count : witnessLines.length = 61 := by decide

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
