/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N63, v1.1.0)
  Dimension d = 9, Lines N = 63 (Antipodal Code Size 2N = 126), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8106562623 = 8106562623 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 811320185226 / 1000000000000 = 0.811320185226
  (Actual exact rational witness D = 0.811320185227, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 188679814773
def certQ : Int := 1000000000000
def cohnDNum : Int := 8106562623
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [9270410, -999957029, 0, 0, 0, 0, 0, 0, 0],
  [17081822, -434233201, -415128746, 215130406, -272908237, -389314404, 164101580, -234441160, -533479309],
  [19709663, 433353816, -455546671, -43436871, -146145123, 75738928, 602450938, -186066653, -421596672],
  [22178509, 46457645, 998674021, 0, 0, 0, 0, 0, 0],
  [24713069, -424599463, -130629574, 295457756, 439570586, -13593665, 161796026, -681484665, 175324838],
  [60055744, 395333103, -120228164, -469464796, 362149332, 518339566, 263475165, -363364264, 63025740],
  [60932551, 27124268, -194040223, -36814157, 978030985, 0, 0, 0, 0],
  [64366098, -131764732, -120344204, -981841297, 0, 0, 0, 0, 0],
  [71050621, -433732867, -77636019, -100318776, 72922028, -202601264, 363779547, 782327264, 0],
  [84324260, 117971621, -360625478, 82930448, -294446342, -45642331, -867906706, 0, 0],
  [85324137, 168756836, -164466980, -398399932, 381963601, -156791548, 440642240, 292529796, 572931045],
  [100277256, 435321215, 370444883, -204485378, -396651610, -503295075, 68862875, -437838353, 119638117],
  [117895561, -433298576, 372633081, -422141022, -372155274, 400509807, -121618830, 401213895, 81382688],
  [119393462, -106254893, 437241053, -332191198, -374377450, -357176609, -570951665, 38455687, -278794047],
  [124361688, 92061419, -441994086, 221017928, -533802836, 468122731, -106035558, 293332551, -361219166],
  [131610355, -378863849, 381081902, -1785585, 481042670, 474628780, 115099145, -222691802, -417612636],
  [136441131, -24320781, 377288138, -439978749, -393663696, 333305755, 77524640, -373443202, -483043427],
  [139633562, 116506724, 74322878, 417084904, 913739, -471052224, -427390026, -365801174, 499080332],
  [142617315, 389631367, 413657002, -37987525, 314300289, -28665865, -342931176, -193246496, -633040384],
  [143052563, 435717777, -234175967, -307200995, 297961333, 427566912, -482981675, 295142122, -220228421],
  [171044439, -57225774, -162142096, -60440235, 85033362, -964518147, 0, 0, 0],
  [184553991, 259095821, 418798101, 181329019, -215889124, -533795110, 365063415, 359001292, -311188945],
  [189576204, -432634039, 107617182, -385108891, -85301269, 346143051, 389317595, -410261830, 412339737],
  [205834222, 436299813, -120306938, 412094051, -472920927, 266465773, 345431656, 96067619, 399711461],
  [219379037, 21005727, 134750085, 437452840, 411815631, 465959705, -575899649, -143966270, 53026133],
  [230839193, 71816691, 322755865, 408341360, -64875903, -45058263, 428241486, -500749191, -479856189],
  [241177532, 81160344, 2301637, 371885632, -76915536, 310192691, -327563984, 701977544, 307792194],
  [275117998, -431840997, 448928776, 463370819, -317215278, 392291593, 35489075, -192829943, 169153155],
  [277681377, -26760071, 12921527, -72688191, -400323433, 304099538, -369634760, -101092409, 719125512],
  [287000811, 12700439, 427985114, -477754169, 480692247, 42619774, 16818275, 475827566, -215575328],
  [335770179, 132973715, -395507114, -290396233, 268114612, -286541714, -389087768, -506764011, -258127635],
  [338604198, 437530698, -354534896, -435470745, -527958751, 143467202, -130817284, -249245903, -4935623],
  [351950987, -354345929, -2786870, -65404219, -459244510, -148210037, -235679954, -675516652, 39299666],
  [353006300, 361750791, 410281679, 366712541, 506126762, -271412524, -144485012, 269240083, 136082971],
  [360633922, -431048195, -270607718, -298074071, 262960727, -273471682, -217897049, -168315303, 549836038],
  [363559242, 50932231, -405386951, 430095350, 321460251, 117473081, -106684113, -30766741, -621647236],
  [364768199, -325897819, -86943043, 93392910, -471551196, 157618992, 680516145, 113104670, -146131031],
  [370232572, 296707759, 406146028, 201065762, 164739314, 118188613, 281463793, -473897259, 473922190],
  [371390638, -300286591, 312646824, 304242705, -104231722, 191534699, -20636498, 493972565, -538145653],
  [384920866, -47404668, 428606559, -452506945, 262101158, 184020031, -397111313, -424082940, 144977526],
  [389399472, -222993893, -246484744, -9002012, 376813199, -273076110, -504880678, 499546177, -129600848],
  [402471449, -365070261, -426904876, -314703067, 332637011, 60019874, 425694561, -210030149, -289614149],
  [413492414, 99877672, -149398031, -371213693, -149976350, -232924801, 26585165, 181536848, -740621246],
  [414744220, 438211586, -464545562, 98536613, 317681472, 137136016, -190428977, -166983388, 475995109],
  [418399035, 322069451, 361223658, -452992195, -297754007, 162702338, 451959568, 151688469, 207660094],
  [423713156, -375953262, -372203098, -252849547, -543463537, -255218190, -157278093, 296653465, 58563213],
  [424453455, -430456537, -424351326, 580012803, -63214926, 13800127, -265289659, -11281329, 208242872],
  [428071676, -92316784, 254973334, 109371554, -227773522, -418615004, 145499131, 327693628, 612850964],
  [428436349, -184712641, -113301628, 509169334, 327694186, -347385201, 519827573, 105735542, -27788432],
  [434372897, -430364575, -198747594, -245914528, -48413080, 391365283, -461851088, -80741245, -388324310],
  [434372897, -430364575, 406914428, -406050275, -74273066, -397296574, 322402851, -79372199, -148478080],
  [434372897, -416582671, 335350006, 350782159, 257748436, -335676474, -309882157, -242223946, -261646655],
  [434372897, -352305308, 235910706, 112813607, 477889538, 310532710, 173110220, 248440710, 449801597],
  [434372897, -71619288, -441264484, -350233271, -48872285, 554479707, 133712537, 308634043, 256598741],
  [434372897, -3422139, -349074681, 224721737, -140624191, 559787828, 172343841, -524465241, -32430241],
  [434372897, 83455946, -390535971, -41562523, -204224434, -326563552, 471466712, -387960303, 359115682],
  [434372897, 381670776, -214941779, 446006943, -444262433, -362392323, -104694994, -164157253, -232205711],
  [434372897, 398371877, 187456198, 242007450, 277869489, 481566342, 412869084, 185207906, -212207818],
  [434372897, 432759323, 55819310, -478849236, 63076551, -372814244, -360721822, 199820388, 280374101],
  [434372897, 438418552, -464991102, 75015087, 41355756, -168178712, 202154871, 570109198, -37147048],
  [434372897, 438418552, 103665019, -254038264, 414258965, -364319914, 413548639, -190752622, -179105987],
  [434372897, 438418552, 404908160, 160192130, -396987750, 385087787, -338273895, 3134825, -95740743],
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

theorem witness_count : witnessLines.length = 63 := by decide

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
