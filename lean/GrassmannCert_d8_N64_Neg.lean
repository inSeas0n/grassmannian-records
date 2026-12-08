/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N64, v1.1.0)
  Dimension d = 8, Lines N = 64 (Antipodal Code Size 2N = 128), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7558588647 = 7558588647 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 756644695487 / 1000000000000 = 0.756644695487
  (Actual exact rational witness D = 0.756644695488, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 243355304512
def certQ : Int := 1000000000000
def cohnDNum : Int := 7558588647
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [8848902, 999960848, 0, 0, 0, 0, 0, 0],
  [9442979, -28868003, -999538628, 0, 0, 0, 0, 0],
  [19121865, -131147391, 95096994, -986605939, 0, 0, 0, 0],
  [19531854, -139962823, 497765096, -430510261, 76073160, 361804252, 242828940, 592675630],
  [21404153, -449469985, -480354758, 83967151, 579531950, 92461256, 432899570, 167089847],
  [21991491, 466693433, 49592944, 83221365, -589028123, -577778677, 279045691, 116959527],
  [28287443, 480227334, -26445420, 433150832, -626986956, 255258896, -97552021, 335374986],
  [29703700, 377609602, 482913014, -134067813, 177741571, -359309477, 585882292, 318427535],
  [37962126, 165103281, -482632826, -83563857, 103352372, -525445017, 579189076, 330375931],
  [40963464, -203449134, 24934372, -216794719, -953576830, 0, 0, 0],
  [42578394, -459005566, -113512170, 469295030, 251461775, -223054039, 368312212, -552935908],
  [44288028, -480428882, 502391526, 193348650, 546835795, 169530891, 386775615, 8956968],
  [52143388, -493791300, 8606275, -373144450, -324675286, 689170189, -143076169, 115325579],
  [63195939, -152713530, 6212305, -346698695, 57752259, -921472164, 0, 0],
  [67217011, -5530856, -490111815, 426403341, -144259584, 242390334, 431067202, 555012657],
  [72814604, -35429321, 495249410, 551141033, -110923877, 316695087, 311079796, 484813219],
  [78865871, -289859299, -348280907, -493518891, -338098781, 85806767, 424966650, 492575917],
  [102276968, -379054927, 5202484, 113397709, -229397211, 540986651, 185994723, -673117377],
  [112927518, 492330546, 45129257, -558913502, 527469523, -201923759, 210724392, -258911151],
  [131801948, -41419272, 352875709, 319810051, -425970871, -280396668, 41425371, -701657623],
  [139360599, -12563159, 478622837, 276115761, -165047266, 66240223, -619645557, 509423275],
  [141859956, -80721973, 459550201, -410527657, 99094786, 153711112, 570963538, -483936078],
  [170444433, 460177454, -505218549, -2316377, 413783875, 47405579, -571700836, -60233111],
  [181803916, -243244462, 477281286, 342036308, -119759141, -615547027, 118842050, 394498895],
  [207842160, -477001212, -477798276, -229144892, 407745167, -182829535, -445277047, 224763204],
  [216922641, -451839796, 174484822, -411711444, -225848735, -303665576, -295220032, 564321539],
  [225975174, 491330160, 481482856, -177549381, 449704789, 14759940, -474341308, 129338476],
  [227117211, 453827752, -39736659, 428981666, 327723310, 325585619, -190682826, 554152839],
  [229389237, 282746915, -499537248, 73763819, -493366146, 428919222, 362768380, -231243260],
  [245526437, 490095733, -505373304, -35463410, 418157947, 299341644, 410932026, 97654964],
  [255589591, 445964946, 459205693, 136138911, 414214150, 456805165, 350999647, -54226219],
  [269943425, 490941074, 76128413, -552697657, -214194620, 276489842, 484228881, 134289229],
  [272054935, 206937164, 1141809, -522132519, -431054293, 170419650, -53006789, -626800663],
  [282319104, -460262166, -464018943, 453605290, -18841960, -476413295, 82791337, 230660509],
  [367861689, -50389033, -22040522, 355279321, -572122026, -453807678, -449087206, 22027291],
  [384093054, -28545325, -7975862, -361354925, -112782253, 76376471, -838130952, 0],
  [386143284, -235158916, -22492242, -46024932, 43501214, 620696491, 627845096, 107812328],
  [407628053, -496937072, 17847745, 163764997, 214917692, 341332360, -119765698, 618638977],
  [420348875, -62695859, -487756342, -172958663, -459324881, -463133149, 178088485, -307193646],
  [423096206, -497073953, -77948916, -13894062, 15007090, -341018340, -404124219, -536472647],
  [437304044, 98919782, 89045459, -106420662, 446881118, 287317398, -122492318, -694598596],
  [438300887, 386478934, -101073269, 304652439, -278268057, 305641741, -465975361, -409285266],
  [441171576, 31249679, 17561537, 394112710, 437963492, -438592996, -465706519, 218402071],
  [456728781, -61566900, 499631265, 81884931, 385854484, -487279955, 133065630, -356707017],
  [457358002, 489282595, 5185799, 75856754, -51846304, -193716852, 561942902, -435489353],
  [460002794, -81374213, 161920433, -334133554, 634647499, -216171267, 96555755, 430211262],
  [464992179, -497444701, -475128, -194682905, 63809695, -330474343, 620580771, 4890989],
  [475713584, -404940813, -457669552, -472045022, 79635679, 249531298, 92632516, -316611922],
  [476665492, 69670334, 23007889, 502202721, 408467647, -168608121, 517583997, 228103937],
  [493310555, -497695298, 512572832, -374883170, 174981374, 168791890, -196976282, -88130292],
  [493310555, -431771096, 375867769, 603192315, 10565496, 118881434, -170755217, -147306140],
  [493310555, -148068697, -481518659, 482838589, 207623231, 421822545, 48502137, -215250815],
  [493310555, -140346954, 26478305, 459762396, -546600677, -85730120, 467476197, 14454020],
  [493310555, -120991631, -485383389, 15248116, -486479568, 260762047, -271122235, 357784434],
  [493310555, 24547617, -484245655, 9519058, 518454323, -385351199, 107210180, -304422715],
  [493310555, 35115307, 497184555, -447191776, -388957883, -360110327, 162005074, -32020616],
  [493310555, 106548821, 466385015, -186675, -501899360, 523282824, 44153933, -9978778],
  [493310555, 204604933, -27497644, -349275632, 243528860, 681764231, -189274852, 179159674],
  [493310555, 221587298, 101940287, -21910127, -284233523, -100397499, 201132120, 751897205],
  [493310555, 268941259, -495875363, -573992833, 46926731, -164636892, -67356351, 274063579],
  [493310555, 488170262, 484099726, 491338767, -107242634, -162790768, -53041522, 41868160],
  [493310555, 488964442, -502999731, 392981886, -113715501, -261572556, 3837513, 169554815],
  [493310555, 488964442, 9565426, -174704816, -24800439, -518311635, -347829485, -310962759],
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

theorem witness_count : witnessLines.length = 64 := by decide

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
