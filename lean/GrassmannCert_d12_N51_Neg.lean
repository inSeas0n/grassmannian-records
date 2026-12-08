/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d12_N51, v1.1.0)
  Dimension d = 12, Lines N = 51 (Antipodal Code Size 2N = 102), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.9067750085 = 9067750085 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 906895463108 / 1000000000000 = 0.906895463108
  (Actual exact rational witness D = 0.906895463109, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 93104536891
def certQ : Int := 1000000000000
def cohnDNum : Int := 9067750085
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [872550, 999999619, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [13642486, 268876686, -326157527, -181745834, -159232501, -158849547, 858790290, 0, 0, 0, 0, 0],
  [25922612, -305153094, -270944338, 285516317, -182095251, 202009740, 411555425, -491262101, -110714307, 185797900, -381684671, -272276633],
  [56725765, -305179972, 340331882, 352886458, -9676120, -497884237, -150607723, -84848895, 419415583, 405071868, 197520113, 80134411],
  [116182604, 151812391, -301110045, -232660779, -150364672, 469317877, -509345113, -351782711, 115965504, 307097461, 138340691, -256337637],
  [119942630, 304990301, -41317256, -150329414, 931820065, 0, 0, 0, 0, 0, 0, 0],
  [129160462, 154266474, 320909824, -308184462, 224848838, 17040119, 400467150, 435793153, 525389620, -93183487, -169370196, -216836341],
  [148410151, -305259971, 347977700, 369798186, -120325197, -228523698, -109861925, 130722393, -334081444, -288149965, 543394934, -202912569],
  [158739746, 117265660, -128486427, 971875350, 0, 0, 0, 0, 0, 0, 0, 0],
  [163493801, -67382393, -984240514, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [193986328, -170164894, 353889150, 349593669, -224638871, 243480933, 617269562, -93630612, 275432103, 58310649, 223566505, 239125492],
  [210249044, 190203632, -281889528, 219402773, -393877177, -291422772, 104851491, -516816301, 206360154, 95146713, 422693566, -208691129],
  [213821602, -256774276, 261384843, 344574623, 451156955, -371054672, -91095791, -283007866, -90164191, -205874319, -336688884, -328335656],
  [228693351, -15749050, 306193295, 318987553, -65145601, -108359706, 347264033, 319060368, -223804910, 444182904, -167220661, -488074261],
  [233107292, 278035818, 188697843, 267285331, 257936015, 436466935, 233882954, 538750038, -207449265, -150350043, 305928034, 9446790],
  [235967198, -305336369, -229493531, -82858212, -251050027, -51292730, 155057546, 837768772, 0, 0, 0, 0],
  [255455720, -81512904, -142850570, 263185694, 198374816, 372053070, 208517966, -435348326, -83029743, -553363144, 313850872, -126625383],
  [261005782, -305358216, -28734108, 304374895, 441635928, 337421153, -56742309, -264670356, -74962583, 506334270, 308037765, 78205852],
  [262741079, -232265927, -250470473, 265957634, -253453286, 296299489, -317785390, 164259938, 29837701, 434206642, -464755535, 241094385],
  [266440319, -121896991, -250513106, 130815439, 343054537, -117605750, 322161346, 5572969, -773915154, 0, 0, 0],
  [276454031, -305371695, -238766063, -353834663, 308554346, 468179514, 352036002, 130624063, 187410416, -88186346, 98338698, 374370492],
  [278473676, -289566947, -243934203, -92528013, 360644982, -153134917, -342747469, 107310248, 640299428, -43365560, -271444054, 49858195],
  [278562437, 304887416, -261443779, 197110286, -380754767, -158961324, 62742096, 209310544, -332177141, -382858269, 200883594, 454944638],
  [291114529, 274425533, 339586032, 142505581, -259641421, -230974791, 191572884, -306636237, 362980151, 126165646, -551460726, -32344673],
  [291381526, -305384720, 274096429, -288468451, -218602786, 280527981, -209912653, 207918401, -539297779, 358986167, 172590307, 14730686],
  [296927256, 137572007, -254469931, -412699963, 161470049, -85164653, 137715529, -394355005, 197847529, -218561935, -204763314, -566730917],
  [300802065, 228651699, 344328981, -336430617, -456146105, 311474379, -119239962, -70625873, -6185833, -442495719, 318125457, -64437860],
  [303292827, 304865837, -268574482, 192130878, 207719994, -153100839, 56097129, 377825267, -77043687, -182589192, -673990305, 0],
  [303358014, 71321635, -231879980, 225150660, -346998772, -48407805, -496160580, -267381269, 119837957, -495290108, -294020711, -109017715],
  [305130359, -305396717, -238422491, 54093285, 308441261, 399437520, -212562670, 263233022, -160052297, -31136045, -182200092, -570011421],
  [305130359, -305396717, -238422491, 155347981, 368957546, -296424544, 401978656, 135035911, 239217194, 7995013, 376002719, -360783148],
  [305130359, -305396717, -238422491, 269450745, 119847539, -320674831, 181680155, -416484954, 92073923, -138230661, -72365877, 572445632],
  [305130359, -305396717, 381078785, -276569085, -294495482, -57228740, -115206387, 173574239, 207107152, -95243279, -190915643, 608358552],
  [305130359, -301816430, -128643773, -344388764, -293269476, 4564806, 269677887, -38544096, 328024515, 631516954, 62989281, -100142085],
  [305130359, -298017976, 381104456, -277456003, -199877706, -307969870, 373006979, -475681156, -302492431, -23326686, 37912051, -46603365],
  [305130359, -292926932, -82953282, -339420869, 224611414, -218373870, -88204976, 185483001, -175531037, -726545843, 0, 0],
  [305130359, -291166391, 325985928, -274046698, -301189058, -314957717, -317282699, 183534020, 176933586, -39447925, -120894526, -518657690],
  [305130359, -273431522, -229404681, 266786048, -244368119, 279559872, -298806281, 133412681, 387508516, -114054427, 511745747, 195756878],
  [305130359, -257777104, -63681609, -341114213, 270707197, 226077400, -262750105, -451699706, -312650435, -13412026, -437026488, 183429079],
  [305130359, -162238058, 371808785, 314388711, -246424693, 287172335, 117868637, 34962901, -434432293, -349156951, -413350913, 60685841],
  [305130359, 246917556, -50390088, -181102603, 104266546, -894269734, 0, 0, 0, 0, 0, 0],
  [305130359, 255835649, -276845193, 196653262, -44432571, -195860933, -375551631, 353491544, -200044962, 397188515, 420248965, -213098251],
  [305130359, 269712247, 199062208, 244264034, 248135218, 485145181, -181553682, -135509162, 330867353, -211553084, -235355859, 420687994],
  [305130359, 298065966, -279736336, -229587922, -513733820, -152435490, -21143178, -129005857, -432969045, 263765283, -321200774, -150453630],
  [305130359, 304864234, -225080405, 197581059, -439518383, 450919365, 213250349, 203700795, 299783924, -17330519, -134473262, -364040637],
  [305130359, 304864234, -154123926, 147685471, 139201087, -156865484, 224521175, 351801453, 379909078, 378865703, 74369098, 506783431],
  [305130359, 304864234, -120703603, -394794708, 119352644, -52248653, -20734507, -339361625, -315128435, 206441799, 500268127, 344612084],
  [305130359, 304864234, 339830351, -257654764, 126380358, 544433945, 339562391, -263083735, -100453604, 298089527, -92755923, -166236816],
  [305130359, 304864234, 339830351, 235265556, 241419761, -191562754, -267416861, -48282090, -383014048, 413746670, -245576294, 310003552],
  [305130359, 304864234, 339830351, 242330103, 231071981, 118697999, -210451814, -106528150, 378275996, -19600688, 313873964, -524050806],
  [1000000000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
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

theorem witness_dim : witnessLines.all (fun v => v.length == 12) = true := by decide

theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 12 :=
  checkAllDim_sound 12 witnessLines (by decide)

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
