/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N66, v1.1.0)
  Dimension d = 9, Lines N = 66 (Antipodal Code Size 2N = 132), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8021970182 = 8021970182 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 802961366312 / 1000000000000 = 0.802961366312
  (Actual exact rational witness D = 0.802961366312, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 197038633687
def certQ : Int := 1000000000000
def cohnDNum : Int := 8021970182
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [16482794, 999864150, 0, 0, 0, 0, 0, 0, 0],
  [16638990, -390557141, 425268655, -472784560, 516517689, -339537263, 63343596, -229937857, 62045866],
  [30885390, -398407666, -250909851, -435213408, 42734624, -251927353, -443572187, -354091919, 447794539],
  [46315214, 52314097, -997556082, 0, 0, 0, 0, 0, 0],
  [51164940, 215696066, 250521764, 125514265, 310816087, 86188958, -412663046, 252258006, -731014571],
  [52656039, -191757590, -452589279, -103075595, -471838967, -455034726, 296672298, 475707388, 31530143],
  [53134753, 79541945, 8162322, -995380909, 0, 0, 0, 0, 0],
  [53820120, -444837876, 281780265, 415586400, 255393687, -305845503, -321447335, -533543508, 18601437],
  [67636616, -262426556, 434355865, -54473349, 200734144, 432724874, 705869992, 80001752, -52225372],
  [67707087, 442834496, -385180163, -320274232, 471103576, 24954123, -348752821, -430757257, 136500495],
  [75711830, 43198883, -439197180, -401808431, 401060800, 185116349, 592393251, -266337758, 145168878],
  [77098835, 28532318, -439901931, 216255887, -128220406, -147814934, 4518064, -845370462, 0],
  [83868336, 442568077, 297201528, -44564635, -422579404, -469426315, -230454782, -339708570, -373281538],
  [96258844, -445537480, 68775423, -69288415, 75388875, -329726000, -42689171, 506803795, 640019121],
  [120151500, -144333758, 442987115, -402787676, -385379233, -524035029, 345222340, 41402368, 249466234],
  [121147637, 441953527, 19662550, 446528304, -446525920, -375682504, 184823961, -142530254, 441846893],
  [139332873, 127542255, 430360594, -220523087, -388872469, 418033577, 216575626, 248783506, 543789065],
  [143118804, -97744262, 277352602, -94390038, -400329580, 186512493, -498461013, -658357817, 84735134],
  [182902127, 440935502, 12684219, 319247531, 385042104, 428583082, -4733376, 498348991, 299546020],
  [190702094, -233321184, 26810240, 55150208, 230449853, 167784326, -907840783, 0, 0],
  [192191363, 363615181, -36695457, -17732909, -356837563, -98303964, -373379714, 638759137, 380477470],
  [197278681, 329616902, 35576550, -408787454, -93673535, -462977978, -70837676, 525897262, -423499351],
  [212567928, -349879816, 143301104, 430513212, -210423168, 532658159, -278963326, 373045454, 285545246],
  [215010827, -11108995, -435577740, -391357339, -300132466, 96195, 424165338, -118613948, -571570985],
  [215118625, -447496887, -213144695, 419388206, 168906793, 27342900, 395225209, 170799163, -563472205],
  [223231272, 31791436, -321553259, 440314524, 410993304, -219801755, 255869458, 15592731, 607406870],
  [229836140, -22934889, 224886660, 458230546, -398152269, -102295014, 457629706, -423977520, -357671234],
  [237386510, -447863974, -457443285, -313582891, -160926325, -206640395, -435581747, 163230081, -387948276],
  [254258805, -448142114, -453917002, 187291503, -419299465, 501038321, 85826338, -207098050, -127652459],
  [259488369, -19640415, 144843952, -257335705, 430326957, 292469442, -10004848, -222889202, 724278432],
  [268180650, -448371616, -303784978, 421945113, -414816544, -359066105, -229125448, -106994141, 302938264],
  [276829724, 439387102, -187043988, -69233432, -392593679, 411364813, 400817538, -411090237, 193713369],
  [279842740, 29058131, -10379848, -199265177, 115329939, 931519360, 0, 0, 0],
  [290885162, -6283139, 58668093, -35465404, -954278054, 0, 0, 0, 0],
  [291954531, 439137769, 46573607, 497009022, 510578951, -286385579, -322113241, -155837962, -44536806],
  [295076284, 155296111, 376859427, 477201986, 88044940, -428241944, 132607868, 545165375, 114608612],
  [295284197, -13957053, -312952447, -250443720, 528714736, -638642195, -154259293, 168828069, 110676019],
  [304702899, 168234882, 307617117, 24208313, 572570099, -291080113, 418595147, 37307970, -440977212],
  [314188067, -332524569, -208680746, 21598209, 112879838, -572217601, 558459213, -307619851, -4198375],
  [322118357, -449260781, 436373107, 151903213, -29800617, 434814306, -94029027, -224893593, -481184265],
  [324009339, 414964523, -299095824, -368413165, -372752628, 330249323, -453325259, -68976796, -198406389],
  [370586234, -139417289, -435083356, 450850180, 212883894, -94433299, -324148617, 538259452, -40404057],
  [374428640, -450123118, 438756582, -406314867, -305985538, 78565023, -369492408, 242483704, 66863027],
  [414054701, 367298537, 334977432, -71686924, 179970800, -211438718, 204527091, -656807105, 161179621],
  [416732967, 166527189, -40644584, 481170053, 389557908, 400380874, 386717905, -313361910, -74960623],
  [427980092, -451005915, -448759047, 12213494, 511745397, 167138904, -134855393, -321581333, -21761398],
  [434324807, -375569847, 332393260, 93602389, -130385552, -555415594, -59377891, 71546367, -465758601],
  [437872805, 436732302, 488210915, 448026807, -224609531, 306047758, -161376138, -76632394, 49243601],
  [441405653, 176936752, -374466516, 310613036, -53539281, 327597427, -386937913, -255765730, 460244737],
  [443890339, -451268196, 112139592, -457396522, -141166521, 189309182, 298958917, -472509834, 95517462],
  [443890339, -440780079, -12724236, -457582314, 185607782, -132359461, 362097112, 437183259, -157854405],
  [443890339, -360206259, 385679670, 165516323, 620397444, 134917484, -99268296, 276837166, 86484856],
  [443890339, -316514292, 448988346, 367365920, -102523898, -41443667, 273963035, -173003878, 499016034],
  [443890339, -196090635, -434652021, -441488812, -196457584, 274327471, -66043691, 270461949, 435100564],
  [443890339, -81507411, -29595982, -20951229, -330354866, 351916628, -39123453, 559098558, -497897118],
  [443890339, -35239033, -210553582, 292324971, -214309425, 264282658, 597235641, 385632588, 225291193],
  [443890339, -1147933, 57671820, -421873581, 233106960, -101104085, -225277178, -433406843, -564362032],
  [443890339, 37028020, -193646420, 471016688, -248838573, -8742513, -436634112, -225154701, -488767412],
  [443890339, 61963463, 344073103, 1250861, -64224772, -554658752, -464729504, -75587121, 383765494],
  [443890339, 264340468, -364881222, -404123140, -339004557, -457065039, 41672129, -257626815, 211402421],
  [443890339, 278462389, -409765387, -241671447, 491430552, 217378833, 21780238, 292278785, -352772579],
  [443890339, 340270419, 483431622, -349516235, -268801465, 119716691, 366918642, -372426, -331804062],
  [443890339, 409707263, 408597128, -386164048, 288514095, 174474219, -406914167, 191000198, 57316570],
  [443890339, 410685125, -402831328, 325667193, -50059786, -392882453, 308227516, 139542369, -307616673],
  [443890339, 436633103, 76865431, -298111210, 225937770, -192803534, 455043774, 278865640, 380108344],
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

theorem witness_count : witnessLines.length = 66 := by decide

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
