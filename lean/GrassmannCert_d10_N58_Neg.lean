/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d10_N58)
  Dimension d = 10, Lines N = 58 (Antipodal Code Size 2N = 116), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8736221631 = 8736221631 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 873663842622 / 1000000000000 = 0.873663842622
  (Actual exact rational witness D = 0.873663842623, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 126336157377
def certQ : Int := 1000000000000
def cohnDNum : Int := 8736221631
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [1507521, -256640596, -199551578, -478876921, 246690615, 337361487, 153689181, 374625213, -469455701, 325526176],
  [2723549, -307191525, -232852859, -278938623, 155080177, -407373259, 154507175, 312958568, -416856610, -536666508],
  [4467546, 341817756, -676376662, 101979298, -324409121, 76332925, -46116599, -28435777, 547348101, 40770404],
  [18554174, 419468704, -400730124, -9530675, 447823426, -58557231, -105787123, -346581993, 180978433, -543128278],
  [18931143, -133852663, 446634295, -190606503, -382638115, -702814485, -256906427, 42430442, -115063729, -156559892],
  [19347247, -753290121, 124232978, 139061853, -200840036, -67693165, -397979799, -377250850, -217576701, 66654458],
  [24644365, 338448869, 121958945, -160269147, -57147539, -179342686, 624339078, 15790725, -641925048, 82090167],
  [29926410, -313617301, 256367036, 99856885, 653763822, 385351480, 15864088, -145159468, 204098415, -431475540],
  [32411956, 68047759, 216622697, -27046859, 431847773, -485156784, -188560551, 384098459, 399068626, -427141618],
  [32524199, 523805534, 241053983, -47161423, -375294950, -44101179, -450104196, 426436692, 369818039, -15494553],
  [42482231, -352904348, -76233311, -295292308, -296125792, -376534077, 125914791, 465488737, 554733146, 104466067],
  [53314054, 222080226, 469191051, -110584946, -2806037, -117078534, 324913866, -144407039, -68995517, -755361278],
  [53643511, -19007638, 282468378, -75352104, 421983403, -161463452, -428535443, -675243780, 211653333, 150865501],
  [71042145, 266963671, 477613345, -342394489, 127928208, 657839816, 321824560, -74901848, -106017393, 93781907],
  [71980193, -618203909, 223393114, -300012924, -191223536, 322659862, 452910934, 110142646, -21215990, -338149197],
  [75876120, 62451293, -175561467, 560309154, -562543242, 186163796, -527686568, -15795678, -119176701, 39457712],
  [96912674, 114999169, -56472957, 313249618, 744557655, -53426262, 275673900, 336725437, -357939290, -36708107],
  [97169558, 429212764, 47038619, 463020735, -139426133, -411924992, -80084659, 358584420, -344598785, -383232488],
  [105714127, 165035795, -262579107, -38320517, -311352936, -343862814, -297864741, -659210641, -344387048, -184674478],
  [106008878, 493560594, 68708392, 225793299, -52150297, 351174332, -61748244, 416843684, -417145687, 460251572],
  [121552465, 145908007, -21218385, 632791952, -176840932, -242853634, 141861687, 411227008, 345329142, 405369915],
  [126818668, 335276655, -398206863, -412071142, 323753166, -18916952, 132867661, -465189236, -198739844, 405473710],
  [132023156, 138618880, 419017959, 499613574, -216870695, -320253170, -5781779, -317521002, -376475039, 382077816],
  [151050428, -119391553, 278408040, 628071335, -71938676, 456340306, 468857829, 55880917, -230619994, -37245348],
  [156837115, 112137877, 232965953, -149138514, 184491356, 381643114, -205912387, 601275209, -300691233, -460734469],
  [158730088, -223239754, -457633608, -2305344, 487096861, -41134479, -536184120, -88082570, -424100750, -38290258],
  [161063043, -144885286, 321887871, 300414614, 180823610, -214283829, -633966041, 422530581, -134175139, 286606821],
  [189326584, 227690721, 63256710, -797268620, -394783806, 19985290, 132775559, 253961937, -72179745, -170540673],
  [200780351, 219704290, 268679365, -480313582, 120775617, -71168197, -33996075, 222938495, 240552179, 692930891],
  [219614231, 373499530, 203942212, 285755820, 370557583, -69909641, 545847531, -466422802, 167018386, 58512363],
  [219629024, -71233114, -190676412, 336217136, 65415061, 24359138, 512164473, 195106037, 517722648, -473287891],
  [247308684, -491626929, 484781539, 257654783, 53666915, -81602579, 166644429, -153517135, 535988411, 218132247],
  [255444651, -286465048, -100175388, -126314761, 190530891, -640732314, 84583513, 60357174, -357784663, 490966533],
  [284094963, -419140531, -705723986, -391368715, -246633844, -83456574, 32180187, -141919556, -37898373, 44600307],
  [304555134, 287912057, -228434012, -176437294, -87361850, -724813670, 361793502, -96320038, 172175703, -195543071],
  [310205077, -334002654, -48956751, 313301272, -700258114, -259537762, 330585359, -108319763, -1921817, -113647558],
  [311097384, 329255958, -226469188, -316536143, -69836118, 455993058, -618531329, -211641215, 50419650, 24568409],
  [328824331, -157696714, -187180773, -64722800, -60425439, 64383253, 753679871, 79006371, 139563224, 475637401],
  [352262746, -695535655, -255458880, 330473684, 119032393, 38671749, 58588500, 433287083, -99987598, 28930460],
  [364896606, -153381705, -366382165, 33568579, 636038188, -184455706, 34953906, -34686023, 465566593, 224089596],
  [389047579, 237035291, 217798469, -380162685, 78601656, 103258848, 46470380, -197940199, 707160721, -205522986],
  [398513987, 1065497, 709851722, 45179282, -247948651, 241774230, -386521122, -204100206, 3226412, -155742219],
  [404590117, 129454117, -620091879, 502667535, 993906, -103997775, 186071879, -145566901, -297161911, 165607026],
  [418274008, -181556822, 329207546, -435836829, -171474265, -193008751, 302134701, -559367564, -97964410, 115422479],
  [419874783, -203530914, -194265028, 244916067, -85691520, 338409683, 14062528, -690579853, 256156883, -141346263],
  [431969652, 494099061, 266449388, -342924584, 299078879, -310194188, -282354608, -41168792, -316132295, -116827046],
  [447240858, -23787670, -203175580, -96648450, -324897532, -116079278, -335015232, 101565526, 178281922, -689507441],
  [452828181, 622243193, 6163133, 111184025, -486528741, 216418623, 191004769, -192219541, -92995901, -172434124],
  [458942202, 189092190, -441065725, -192346309, 78863773, -180681064, -226084834, 644996509, -39486456, 120502912],
  [492034536, -498300585, 178109710, -524962437, 221071598, -38045642, -349332245, 139927821, 92950961, -41437873],
  [504630042, -143039943, -24294459, 16242885, -437900585, 535799286, -23758709, 309728438, 374532802, 91789128],
  [530001152, 334310797, 28201338, 536645849, 293472065, 275818722, -274984090, 120490424, 209295812, -149700498],
  [538963476, -250617368, 132768244, 356155735, 291739048, -445535973, -24560428, -262426994, -153832895, -354239065],
  [540206490, -137971199, 1334565, -84103987, -344097129, 23231277, -168269698, 122199373, -720994145, -6570593],
  [560646295, -197593342, 169862211, 124363701, 350921948, 320429341, -47625960, -201714830, -234335809, 527846143],
  [625502310, 21803160, 468624117, -10145556, -68985588, -230387959, 312418012, 480200861, 7980857, -49606328],
  [677477463, 16151202, -40031203, 65769529, -256602203, -342010497, -369880905, -182116637, 272963950, 327920349],
  [687028100, 30052409, -212411377, -274131133, 295656520, 252582369, 345132471, -46146535, -170771498, -324350598]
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

-- Pure structural induction soundness bridges (ZERO axioms beyond core Init!)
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

theorem witness_count : witnessLines.length = 58 := by decide

/-- Pure kernel-checked proof that every witness row has exact dimension 10 (preventing dotList truncation). -/
theorem witness_dim : witnessLines.all (fun v => v.length == 10) = true := by decide

/-- Indexed universal dimension soundness theorem for every row in `witnessLines`. -/
theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 10 :=
  checkAllDim_sound 10 witnessLines (by decide)

/-- Pure kernel-checked proof that every witness line vector is nonzero. -/
theorem witness_all_nonzero :
    ∀ (i : Nat) (hi : i < witnessLines.length), 0 < normSqList witnessLines[i] :=
  checkAllNormsPos_sound witnessLines (by decide)

/-- Pure kernel-checked proof that EVERY pair of distinct lines (all 1653 pairs!)
    satisfies `<w_i, w_j>^2 / (||w_i||^2 ||w_j||^2) < 126336157378 / 1000000000000`,
    proving D(C) > 873663842622/1000000000000 = 0.873663842622 > 0.8736221631 (Cohn Dec 2026)! -/
theorem neg_impossible_1ulp_tighter_bound :
    ∀ (i j : Nat) (hij : i < j) (hj : j < witnessLines.length),
      certQ * (dotList witnessLines[i] witnessLines[j] * dotList witnessLines[i] witnessLines[j])
      < certP * normSqList witnessLines[i] * normSqList witnessLines[j] :=
  checkAllPairsList_sound witnessLines (by decide)

/-- Pure kernel-checked proof that our certified rational lower bound strictly exceeds the
    live Dec 8, 2026 MIT Grassmannian table record: 1 - certP / certQ > cohnDNum / cohnQ. -/
theorem bound_beats_cohn_table :
    certP * cohnQ < (cohnQ - cohnDNum) * certQ := by decide

#print axioms certQ_pos
#print axioms witness_count
#print axioms witness_dim
#print axioms witness_all_dim
#print axioms witness_all_nonzero
#print axioms neg_impossible_1ulp_tighter_bound
#print axioms bound_beats_cohn_table
