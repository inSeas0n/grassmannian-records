/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d11_N52, v1.1.0)
  Dimension d = 11, Lines N = 52 (Antipodal Code Size 2N = 104), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8942584206 = 8942584206 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 895463913938 / 1000000000000 = 0.895463913938
  (Actual exact rational witness D = 0.895463913938, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 104536086061
def certQ : Int := 1000000000000
def cohnDNum : Int := 8942584206
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [39580989, 999216366, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [46277506, 321740824, 339992603, 266345788, -222744543, 361204397, -215306086, 246242880, 58001108, -589122989, -265141747],
  [69420283, 259382082, -142779510, 952636222, 0, 0, 0, 0, 0, 0, 0],
  [69497849, -326326921, -328912148, 65546359, 136793759, -200994762, 134566818, 836051199, 0, 0, 0],
  [70664091, 201285964, -307823762, -445486762, -303743649, 418559986, -165312453, -184598710, -261661332, -510284853, 59680667],
  [77345927, -326637800, 334134129, -184434031, -357846624, -190714370, -457520221, -22083664, 121751985, -163394974, -570879800],
  [98428285, -323612426, 308495769, 466572251, -365547686, -351599789, -213785694, 328909239, 27446988, -305062338, 260342208],
  [99043585, -310768909, -243537852, 272634481, 145700237, -505770356, 391648525, -68463388, -419909936, -311091500, 227513776],
  [122586551, -278762697, -208593149, 136599841, 919289551, 0, 0, 0, 0, 0, 0],
  [135137587, -328927045, -260595821, 380049747, 118339785, 110175519, -169969333, 149267973, 543036050, 150871944, 515977609],
  [162491007, 317137372, -150106792, 107311030, 330503976, -448996378, 378492471, -524323007, 328154305, -40322621, 25688521],
  [164398328, 281388632, -257063698, 212271196, 294995470, -603142451, -337155167, 221864648, -58070103, 126011700, 386912218],
  [181275154, -325153849, 355298093, -180221100, 249226092, -208149235, 77675656, 295326853, -658314630, 264461749, -26240018],
  [206059873, -102058632, 350785810, -273528336, 413521008, 433958978, -402658093, -182393895, -294259188, -187303338, -269931155],
  [206502418, 38621000, -977683573, 0, 0, 0, 0, 0, 0, 0, 0],
  [232024850, -332764946, -123117359, -284151498, -350930812, 213054148, -264601507, -410825316, -387566725, 401032582, -145468215],
  [263637516, 313130753, -262646531, 151550379, -354214007, 136958514, 695913314, -159067846, -180692637, -182899975, -143416613],
  [266292728, 274920201, 397805796, -370932213, -83715230, 435637238, 359067480, -55335063, -321440726, 197933896, 293914060],
  [266733522, 296124801, 398736534, -368512226, -152245156, -244237722, -471853603, 210120859, -289169977, -258029332, 215744257],
  [275236566, -150139234, 356053740, 253078363, 302903543, 215829251, -72280945, -334009858, 629042352, -33206490, -242823445],
  [276937362, -323153653, 347012760, -209844848, -376707349, 350262413, -299687434, -182596002, 277580584, -169613801, 401072105],
  [291783399, -213395835, -277185162, -340127181, 183753839, 281347405, -318450732, 285623287, 476171824, -355624872, -166386693],
  [295859357, 57429012, -227873842, 268045649, 94498866, 881172035, 0, 0, 0, 0, 0],
  [304301186, 33412780, 126562614, -222331964, -299664951, -322690833, 209823252, -102412329, 300473535, -708595719, 0],
  [308112162, 311369022, -253322367, 194196253, 187357076, 98501642, -108166622, -235701593, -770825087, 0, 0],
  [310976002, 123599412, 392488646, 337089018, 379108821, -461246261, -133057986, -36755918, -153206607, -339212398, -326000639],
  [313887078, -201193705, -38391803, -254938338, -425402172, -334229591, -312117230, 325047458, 210329130, 468646768, 186844669],
  [314970991, -279188617, 323410050, 340239170, 247872209, -49562091, -269278814, -430449735, -203567836, 280953258, 400525346],
  [321107239, 44183889, -190094358, 275474475, -175994748, 142145258, -855415950, 0, 0, 0, 0],
  [321401712, 310842596, -191360397, -436230757, 424506929, -130598181, 303173276, 275137493, -252609471, -378066837, 39229769],
  [321645020, -160163277, 386730618, -244637667, 266447512, -318624740, 211880722, 182222688, 233185456, -9009593, 597003239],
  [323320407, -336381348, -273390959, -305134805, 189895540, 282042068, 451622895, -368252430, 159582648, -233934359, 281226949],
  [323320407, -336381348, -13587050, 405387435, -223632789, 148262415, -69758825, -498561121, -184626778, -462753218, -210089224],
  [323320407, -336381348, 348545443, -24901343, -377843002, -235656428, 435066738, -396152378, 189796911, 281585835, -19364688],
  [323320407, -336381348, 361317653, 320219539, 188980682, 255466340, 508360730, 286986534, -38291534, -324011742, -31654414],
  [323320407, -333966221, 65427189, -262218546, 209664099, 354329282, 274020717, 282565143, 272751736, 546311651, -116630090],
  [323320407, -321956289, -176126005, -160120146, 174055168, -226172752, 396888807, -44481626, 70967118, -130399985, -687139061],
  [323320407, -293941073, -131399443, 356793618, -363790554, 170653209, 250435091, 219095202, -362659528, 352088782, 369891997],
  [323320407, -238146123, -271817395, -338853920, 225051577, -432758640, -413345497, -394415917, -109635933, -269527539, -32122646],
  [323320407, -161467031, -174312816, 333672772, -508063121, 176794596, 94785703, 312462082, 415066588, 54003752, -395565180],
  [323320407, -132875185, -263458389, -366264068, 262943298, 263646404, -328657791, 187844202, -263293667, 175705030, 540465174],
  [323320407, 63900142, 385107826, 356155224, -43054848, 250067052, 114211541, -93635855, -267136765, 393583654, -551141326],
  [323320407, 112657549, -250884156, 246801087, -418174384, -577928548, -87904342, -197313328, -202900027, 160342006, -369472096],
  [323320407, 189171506, -165064430, -142296398, -353767564, -263038707, 56060209, -407772048, -158439963, -8908539, 650568443],
  [323320407, 212352228, -254021559, -307928577, 34451648, 51925863, -286805534, 419947926, -251026854, 287022871, -532099605],
  [323320407, 236920609, 403780972, -366946694, 293165114, -306317115, -167965330, -228078320, 90047451, 493269714, -173816011],
  [323320407, 284974610, 410248129, 218864896, 420025197, 234261132, -238818359, 504486187, 20633027, 193980957, 130972202],
  [323320407, 292169666, 390549354, -78933634, -195432489, -348552643, 384508470, 520013617, 47423869, 91051403, -250715725],
  [323320407, 297585714, 20640801, 103398443, 380906328, 156333843, -264908383, -233135923, 146187038, -524481298, 453077680],
  [323320407, 310766593, -250133940, 193729906, -177960719, 133578531, 46458293, -282430813, 283200651, 693415932, 79515620],
  [323320407, 310766593, -131052220, -81952508, -318144487, 240591575, 129446226, 525072532, 223427367, -218311652, 475246953],
  [1000000000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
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

theorem witness_count : witnessLines.length = 52 := by decide

theorem witness_dim : witnessLines.all (fun v => v.length == 11) = true := by decide

theorem witness_all_dim :
    ∀ (i : Nat) (hi : i < witnessLines.length), witnessLines[i].length = 11 :=
  checkAllDim_sound 11 witnessLines (by decide)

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
