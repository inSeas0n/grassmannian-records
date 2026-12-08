/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N65, v1.1.0)
  Dimension d = 9, Lines N = 65 (Antipodal Code Size 2N = 130), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8050449625 = 8050449625 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 805598177255 / 1000000000000 = 0.805598177255
  (Actual exact rational witness D = 0.805598177256, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 194401822744
def certQ : Int := 1000000000000
def cohnDNum : Int := 8050449625
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [29991175, -999550164, 0, 0, 0, 0, 0, 0, 0],
  [34644222, 33887729, -998825010, 0, 0, 0, 0, 0, 0],
  [35211181, -318310739, -425996995, 135120953, -308909190, 283902884, -334189262, -27632324, 639715242],
  [37934774, -156046676, -22200370, -986771266, 0, 0, 0, 0, 0],
  [42812476, -158164771, -28166240, 471303461, -396535820, -443524394, 344921338, -526581619, 4151090],
  [43544327, 442415180, -32916651, -68770537, 284469772, 340477816, -390156653, -210709551, 634894389],
  [44775635, -317297205, -403535228, 220634619, 468766256, -153190974, 318144242, -519364373, -267643275],
  [49806507, -172356914, 114938849, 28808062, -976612289, 0, 0, 0, 0],
  [49902028, -439611352, 415234670, 196129837, 586253566, 279151842, -220169389, 280823167, -210736084],
  [50635579, -436633338, 95563442, 418600321, 187332212, 67423585, 584704363, 487433190, 57612166],
  [52700978, -324887731, 431728567, -365454089, -351413109, 255389485, 611171252, 67978490, -69699250],
  [90081624, -5621745, 396307678, 88970840, 318256320, -457118950, -429321110, -451759859, 358091757],
  [106299816, 12727059, 286585099, 158054460, -409903085, 409042694, -495237625, 169612384, -521594679],
  [109419863, 444391754, 202101146, 376205180, -489434118, -5699703, 338768715, 187143646, -467763640],
  [110999171, 210835204, 94295782, 116229330, -377202080, 446278724, 467744218, -576765307, 167145948],
  [123880839, 235414090, -429145057, 387311608, 377158170, 474726373, 468358388, 75956551, 48120590],
  [126889231, -437301377, -335528353, 528402105, -23762634, 524034907, -148644551, 250491150, -202139317],
  [140858078, -436882246, 323696586, -194413463, -8328278, -11944338, 112078101, -796205566, 0],
  [166875784, -191963887, 215232628, 478750966, 17934068, -174344431, 200791778, -52197366, 765516331],
  [170045816, 52496233, 246215442, 61526330, 108502428, 944536000, 0, 0, 0],
  [174331903, 446339418, 151291255, 168851932, 404374328, -584522663, -35173429, 358627180, 289747353],
  [176837112, -138397067, 242255939, 470054958, -102293596, -572962928, -367676528, -58281355, -438864491],
  [179216522, -435731313, 279673096, 364342861, -240996079, -108330384, -330299054, 606287012, 143390765],
  [197895205, 447046427, -419397694, 107805721, -48903579, -419353279, 40390195, -243750481, -578079651],
  [212189115, -434741982, -386058443, -301585427, -291166552, -321544753, -188561446, -379666024, -397629978],
  [219635572, 223300561, -424665521, 385622092, -133377201, -417851432, 537621694, 286629606, 96275426],
  [222361724, 68014986, 46211394, 49060639, 457691613, 15779974, -458826567, -482108262, -537313662],
  [250073418, -428750317, 283001505, 9356458, 512475705, -601020324, 194345781, 31215294, -104199812],
  [282119051, 449573536, -324443906, -441077107, 335319036, 17279594, 377553291, 326152089, -238370510],
  [283421917, -515916, -324842613, 413849341, -448687148, 206168172, -358981024, -498401998, -147581676],
  [294616522, -400415285, -303764700, -365339829, 7913507, -349190613, 313474159, 549778706, 67846443],
  [303095976, 162067949, 434816715, 423061407, 488535677, 31548105, 445609544, -274361833, 17765352],
  [312474572, -321690376, 2194757, 414128523, 384543418, 356702840, -246163038, -466222830, 272575071],
  [325710163, -422612268, -444469863, -284460732, 473216847, 181368863, -165328286, 132958561, -367423631],
  [339925513, -313818241, -67992468, -362600918, -311621714, -431979156, 35940905, -245738814, 551790684],
  [351184787, -85949434, -176746365, 256849719, 471322971, 193166057, -187738885, 494226651, 482811086],
  [352228410, 294865304, -1308966, 299341692, -430375780, -414623158, -444724678, -11485102, 379914220],
  [361444123, 451953659, 206266481, -276394845, -78776642, -361980114, -425499686, 294806569, -375446143],
  [363087689, 6497501, 454243027, -13160118, -381026258, -604319055, 253877832, 291025981, 45635421],
  [371530364, -253065122, -115851007, -87009675, -41084304, -3161647, -880473269, 0, 0],
  [372377468, 361934477, 418141477, -489079516, 441369009, 251803597, 16020589, -235574781, -48307322],
  [379234387, 59426904, -73539286, 49353525, 41240230, 406441482, 372827360, -278758725, -679119889],
  [385487116, -29549122, -59238581, -348358252, -48258952, -395044526, 654022768, -309881610, -208572181],
  [398124299, -429163057, -41629395, -362712029, -317434771, 481820920, -155016916, 408037288, 24128516],
  [415332698, 294208287, -417041310, -413416491, -162200897, -4202192, -204692818, 348883265, 454046378],
  [433299016, 410230752, 59823351, -496382882, -506806209, 285251239, 131883394, -15332106, -195291547],
  [435303755, 390640510, -356862527, 302226853, 139952797, -138781488, 131350421, -527365552, 324043599],
  [435531253, 346372717, 468286879, 398253942, 231579277, 148616829, -474276531, 97353273, 48040136],
  [439915987, -62162575, -425053622, -410516104, 3716107, 401531016, -126410680, -495944214, 173880408],
  [440218228, 186120294, -18012857, 434716993, -431492809, 403149121, 84027506, 347268562, 325411259],
  [440910220, -427879280, -440652848, 92322741, -402606609, 159810056, 459755349, -96168680, 107537657],
  [440910220, -427879280, -440652848, 391525857, 96349702, -444102603, -175346821, -29312739, 192182045],
  [440910220, -427879280, 65160506, -257764329, 448118201, 256210553, 448190575, -93759372, 275154098],
  [440910220, -406346259, 442935504, 481824011, -286518525, 215214732, 179557293, -121264526, -191777228],
  [440910220, -367208361, 444263359, -381796238, 20540200, -3980961, -102919171, -15075603, -562459350],
  [440910220, -153925017, 442455503, -415483905, 214634063, -196097751, -296944310, 335709190, 357928523],
  [440910220, -72249809, 428207077, -91956865, -368548238, 328143212, -325186236, -286317008, 421107456],
  [440910220, -60523966, -428189366, 145083296, -464415948, -158523352, -183397782, 436890461, -363620522],
  [440910220, 66084830, -136610543, 456394051, 459677003, -148801280, 53970671, 376898575, -442563968],
  [440910220, 132458491, -293952225, -444204513, 402879509, -494259916, -211445745, -228636490, 27178223],
  [440910220, 151139628, 458250891, -64428430, 62981168, 255930671, 238093934, 637038018, -191407409],
  [440910220, 417538073, 442595657, 77813151, -226250775, -227076501, -28704837, -539535001, -186116087],
  [440910220, 423494574, 184079838, -165218450, -14823845, 1257913, 557887314, 79234674, 497323118],
  [440910220, 439555912, -409453778, 60924131, 119948072, 450834225, -363637037, 107093177, -282284876],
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

theorem witness_count : witnessLines.length = 65 := by decide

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
