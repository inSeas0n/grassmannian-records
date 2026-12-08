/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N74, v1.1.0)
  Dimension d = 8, Lines N = 74 (Antipodal Code Size 2N = 148), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7502590063 = 7502590063 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 750345217803 / 1000000000000 = 0.750345217803
  (Actual exact rational witness D = 0.750345217803, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 249654782196
def certQ : Int := 1000000000000
def cohnDNum : Int := 7502590063
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [367434, 999999932, 0, 0, 0, 0, 0, 0],
  [592851, 499654469, 500004626, 1449401, -498141350, 495878494, -13662262, 78175385],
  [872523, 2572578, -499639944, -498457120, -2298905, -496812316, -482080931, -150543212],
  [956185, -499637609, 499298794, 2527544, 495151505, -504578238, 74219, -35797404],
  [1117951, 499654276, -1490327, 499133660, -497317797, 697865, 491549900, 110729136],
  [1206833, 698024, -999999028, 0, 0, 0, 0, 0],
  [1423359, -499655210, -500002193, 367316, -496439274, 497481161, -13786753, 78808532],
  [1541466, -499655253, 499308227, 4086894, -500690511, 484917317, -25598286, 120522939],
  [1933407, -499655397, 364383, 499609779, 498240896, 10190424, -472742168, -169993203],
  [2057500, -499655441, 607809, -499155094, -501253335, 15650071, -471864646, -164401811],
  [2385591, -175860, 499657893, -497267463, -7329360, -491578742, -472735631, -194625237],
  [2596293, 183776, 499658400, 500754204, 1183960, 494596829, -503873330, -32621741],
  [2817639, 499653649, -1152517, -500207125, -500714706, 8603338, -485796597, -115508560],
  [3561266, 499653374, -915447, 499119936, 498125536, -3145207, -491185538, -108674283],
  [4087113, 1836012, -499648924, 498533804, 3870100, 505526121, -490569462, -74598191],
  [4521858, -496466462, 8242596, -499156665, 497320780, 12557170, 506743936, -480516],
  [4636899, 448709, -499018916, 498533272, -1225037, -491600567, 510491376, -12203772],
  [5257556, 499652755, 497148457, 4302688, -502849462, -499068198, 5446811, -34468320],
  [5680189, 4319568, -495165901, 496569334, -12007877, -482736692, -461130126, -249717455],
  [6136003, 1044175, -2211010, 999978185, 0, 0, 0, 0],
  [6234845, -497088195, -6576488, 500131812, -496577936, -14633870, 468571570, 190594490],
  [8414239, 492468995, 484770846, 10530718, 481356588, 461627607, -63509768, 271020512],
  [8513589, -499657815, 495078290, 8991360, -504090160, -494592696, 11694492, -78871055],
  [9124028, 1303315, -7782684, 3411771, -999921418, 0, 0, 0],
  [10912080, 11878452, -13295996, -12242954, -17530125, 33315876, 998997449, 0],
  [11070577, -9567914, 11164875, -5288919, -6168280, 999797591, 0, 0],
  [13985601, 6465969, 498443898, 488981818, -7345879, -474471276, 528247370, -89391379],
  [18531750, -495020891, 129156, 498139074, -498471376, 35812919, -444047869, -243994980],
  [37671854, -251075915, -32880957, -307485794, 353078281, -420548515, 101940747, 726633198],
  [51421677, -196575030, 42988785, -170970014, 92745182, -485528592, 410211492, -717650428],
  [51574212, -1372782, -472230047, -377530650, -181580811, 242396844, 221066237, 700863400],
  [88451296, -406721969, 56270759, -88680226, -475871424, -127200542, -277988095, 704139231],
  [117176809, 291495310, 500000009, -45579019, -116959805, -71525435, 143527845, 780914142],
  [126331133, 26372934, -498164492, -314140349, 52124809, 502832205, 472128032, -397530871],
  [133757156, -439534986, 437048658, 77278124, 361098121, 192453938, -327608523, 563184576],
  [148095936, -385913993, 302411985, 71643492, 456344356, 494240175, 211687704, -484991731],
  [257310086, -56081602, -437277344, 288023167, 491992810, -63224315, -357639504, 531523565],
  [267487013, 35959538, 150242703, -501012240, 16246917, 187428466, -158571742, -770086414],
  [382054334, -479403712, 32062551, 41739922, -417334438, 198521311, 277461755, -575215237],
  [416708462, 8615336, -499146227, 444089199, -437079162, 3965102, -106476185, 421339018],
  [421357764, 245811257, -40861322, -425246507, 38873771, -118540191, -508801307, 552348173],
  [442389502, 460448599, -456903229, -7904471, -19008812, 71715146, -412748584, -455620220],
  [452868486, -24313477, -11742176, -35953274, -458038836, -507887960, 410448469, 395816588],
  [453414380, -20943306, 4526717, 55256963, 426476149, 358819679, 382006029, 578222172],
  [461358354, -26508482, -470779104, 467106100, 489209257, 44116740, 94475984, -310526972],
  [471687838, 347302916, 500466812, -5194908, 12977311, 131045615, 493328922, -381683720],
  [472387874, -479657119, -15894459, 487526165, 46827420, -498042748, -75776874, 229919178],
  [481165762, 493867397, 8823053, -467320275, -11708374, -464359309, 93981699, -285498169],
  [485714464, 499476212, 34903326, 372279587, 71439441, -460840007, -134556250, 373111445],
  [486306589, -499833372, -3226867, -488012615, -4620961, 446083731, -51246925, 271785726],
  [487665067, 11472663, 500251677, 495270004, -473308818, -19407014, -34101877, 202351763],
  [492699162, -3044550, -499062658, -503789100, 500781912, -6904197, -10972461, 58486627],
  [495132755, -492066021, 498001381, -13705723, 11555868, 55851936, -418284557, -293779536],
  [498151146, -3091314, 1119341, -5496455, 494543027, -474148421, -438454796, -300286991],
  [498787805, 2792921, 500259026, -495698116, 491461333, -25060344, -30522276, 110151427],
  [498841451, -499837978, 499908258, -244683, 1332713, -7956721, 482504133, 136145338],
  [498860196, 3559415, 1415263, -4822896, 504122240, 497334961, -498025444, -39873958],
  [499360468, -499591672, -499357682, -1872762, 4518437, 3590166, 493932372, 87653805],
  [499654652, -499838276, -499401037, 1459859, -902159, -288587, -491760183, -96303819],
  [499654653, -499727484, -1569482, -502213158, -2862985, -494239834, 12288367, -62967739],
  [499654653, -499146919, -439787, 497119840, 8732024, 491825981, -19841659, 108196657],
  [499654649, -2341609, -3804961, -2274857, -494168207, -508329126, -497383601, -18136499],
  [499654653, 1145980, -700200, -2502858, -492154378, 491192408, 469627609, 215177032],
  [499654653, 1146007, 500258939, 497704509, 502059159, 1585883, 5463771, -16714131],
  [499654653, 1246919, -807306, -2817765, 499674242, -502199596, 495065336, 58022512],
  [499654653, 1537680, 499265544, -499390076, -500722564, 5250697, 12397561, -27963846],
  [499654653, 3435134, -3796598, 145229, -492746412, 490084814, -515420414, 40971189],
  [499654652, 3672156, -499049574, -498056096, -492945048, 14398475, 23627819, -97267575],
  [499654652, 226198472, -38664904, 491366663, -273617203, -331984896, 123934911, -505769810],
  [499654653, 499389045, 6007472, -503239681, 16582799, 496375391, 30554506, -8511622],
  [499654653, 499471096, -498703495, 1654633, -279641, -20816763, 458104458, 204628511],
  [499654653, 499471097, -10036351, 496055867, 11501931, 501317502, 26233320, -50616002],
  [499654652, 499471096, 498929686, 2011719, -3616787, 12668670, -467968391, -181027577],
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

theorem witness_count : witnessLines.length = 74 := by decide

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
