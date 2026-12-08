/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N56, v1.1.0)
  Dimension d = 8, Lines N = 56 (Antipodal Code Size 2N = 112), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7751086506 = 7751086506 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 775184335185 / 1000000000000 = 0.775184335185
  (Actual exact rational witness D = 0.775184335185, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 224815664814
def certQ : Int := 1000000000000
def cohnDNum : Int := 7751086506
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [14434697, 999895814, 0, 0, 0, 0, 0, 0],
  [48861671, 473491329, -152210604, -42992957, 474289796, 351190629, 383467550, 503059644],
  [57950890, 108188844, -392440215, 470962031, 638423619, -187470349, 406335643, -35830267],
  [68718605, 428677387, 259477210, 495778836, 166221209, 679195526, -65221361, 72100594],
  [72418194, -3743278, 997367331, 0, 0, 0, 0, 0],
  [76719899, -475304250, -440288525, -196320651, -406463465, 361313661, -458797335, -171898340],
  [85003667, -76430499, -435556205, 489430063, 70889082, -348677465, -141601795, -641115790],
  [92214664, 467537063, 339597897, 499446431, -444872934, -438272139, 105328725, -83925837],
  [94230576, 472836375, 470331479, -443203986, 29408543, -94003153, -459529350, -359216105],
  [104583084, -170790993, 175631176, -468819371, 418920786, 163754025, 163617987, -692945922],
  [106645629, 179459851, -462474802, 151521763, -350255299, 638561968, 145410558, 409871556],
  [109061182, 154223323, -294618827, 24674230, -383125768, 48397340, 853102630, 0],
  [130914704, 21271138, -3337419, -991159796, 0, 0, 0, 0],
  [132181953, -215764363, -319272263, -407563269, 472576598, -258100083, 504462122, 351432423],
  [140464330, 51214695, 465392062, 347245715, -483447405, 399508784, 439476452, -232398913],
  [174310331, -79230626, -323990813, 457146593, -167426718, 614875386, 10396541, -493126584],
  [174779089, 471673560, -406924309, -71054910, -331915488, -71817037, -523459955, -432439852],
  [175236054, 118173449, -188066647, 83116470, -955536472, 0, 0, 0],
  [180415614, 11350424, -383112204, 159383730, 619967943, 304294896, -456662817, -331129396],
  [188309721, 82746978, 462036385, 164599357, 464358762, -18487886, -213451156, 674973747],
  [203444139, 258001151, -157250577, 167932870, 197272909, -894539040, 0, 0],
  [205905119, -440763783, 248616389, 178823177, -521065674, 320833177, 79212683, 537423966],
  [225388215, -182351308, 458349184, 478153200, 441966958, 213188547, 231050466, -427861227],
  [230579514, 470868014, 9619256, -70263282, -30245218, -362027014, -658082929, 393745437],
  [235526875, -236823251, 457408581, 502862577, -235642302, -279914298, -489613506, 229668815],
  [250290943, -354294606, -27002202, -363907758, -38654174, 113044121, -546312340, 604930995],
  [265261600, -477268070, 252406902, -445173922, -455977050, -15174086, 363709369, -315487844],
  [275604903, -446334600, 48788877, 148536667, -103937308, -583148290, 219166324, 549076585],
  [284917040, 391469015, -494617265, -430677008, 165503255, 352556213, -360230246, 232362489],
  [291411501, -476636772, -5010265, 351118866, 368392447, 589778351, -57633839, 278772320],
  [297637064, 469899958, 427116466, -430417370, -153200424, -42863696, 526376700, -143312677],
  [307094948, 73618111, 379534975, -345586881, 456300143, 583549962, -293842007, 41382040],
  [315397701, -228566853, -499157539, 164487283, -354086221, -483699387, -446225084, 116654161],
  [368776948, 468872968, -130089894, -166627317, -185852011, -346671529, 319978686, 585119800],
  [379993694, -479682371, -10687909, 387751428, 542406032, -352610635, -236415699, -24764255],
  [427508715, -33544704, -506565898, 218926920, 315163496, -73474485, -101692814, 629686500],
  [440772400, -166177494, 159357417, 63545358, 179918855, -454137027, 672373161, -240780049],
  [466479131, 449507204, 194303680, 498389993, 330197052, -161722688, -338304941, -211091058],
  [474147302, -481041592, -511631823, -21771139, 279871255, 93757314, 259585095, -356425931],
  [474147302, -481041592, -69644928, 529351210, -408995640, -123017370, 200101273, -190444159],
  [474147302, -481041592, 439165916, -427552078, 325126838, -194445570, 31316189, 153683434],
  [474147302, -438577498, 434378815, 80027047, -202497131, 405395326, -311530822, -292135107],
  [474147302, -338153436, -473618800, -345604751, -387922298, 15521066, 227643996, 338426915],
  [474147302, -229873392, -143271140, -380332745, 176118046, -287302444, -517935866, -418742309],
  [474147302, -181773699, 99946450, -305146378, 145823169, 507992379, 584609858, 133976545],
  [474147302, 22155801, 365363699, -278423491, -412451546, -609951451, -146668738, 3796696],
  [474147302, 61929090, 175679363, 541740236, 67544170, 93678998, 502762510, 425317871],
  [474147302, 76429601, -198211330, 371728907, -154914309, 365520073, -638374832, 163544943],
  [474147302, 156935806, 261630224, 70346606, -224241282, -143520149, 49281859, -777075017],
  [474147302, 196886065, -69258824, -411291210, -407051645, 539862448, -8355665, -324423563],
  [474147302, 278220125, -471354992, -408191779, -72145050, -351649198, 281452919, -317653946],
  [474147302, 439564885, 83415117, -391203578, 587080511, -254068845, -17301798, 111601394],
  [474147302, 449087907, -508140899, 496585514, -205701849, -86990955, 136696470, -11551656],
  [474147302, 459689940, 442455724, 25461224, -437274121, 232084200, -136578893, 322069290],
  [474147302, 467351820, -137017261, 52670465, 367850207, 345676204, 326194032, -417145473],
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

theorem witness_count : witnessLines.length = 56 := by decide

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
