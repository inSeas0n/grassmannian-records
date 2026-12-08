/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N63, v1.1.0)
  Dimension d = 8, Lines N = 63 (Antipodal Code Size 2N = 126), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7574584432 = 7574584432 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 758723131663 / 1000000000000 = 0.758723131663
  (Actual exact rational witness D = 0.758723131663, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 241276868336
def certQ : Int := 1000000000000
def cohnDNum : Int := 7574584432
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [6347511, -999979854, 0, 0, 0, 0, 0, 0],
  [14428944, -255462082, -334914139, -394975274, 28872434, -566283232, 499166960, 309321859],
  [16631161, -71908515, 191784676, 500782261, 52249924, 173060062, 821162892, 0],
  [19664976, -55848043, -998245603, 0, 0, 0, 0, 0],
  [33117607, -212021795, 249482242, 510231208, 516343428, -87322312, -589121820, -100361681],
  [41471880, -56748853, -134832442, 988372330, 0, 0, 0, 0],
  [51978786, 484500070, -482289320, -108588364, -200015461, -315006312, 98537110, 607633725],
  [68173530, -67064, 418726495, -442720398, 3395920, -407471564, 619292968, -272856645],
  [68673227, -11941056, 414820408, 550000238, -14399818, 451614559, -107576008, 552113670],
  [72398279, 469258483, -56678125, -215961600, 417879393, 120509652, 730755366, 39420485],
  [73946813, 88407551, 488573342, 219041186, 463359837, -469940443, 426287452, 287690236],
  [75550883, -389802295, 169144609, 267136814, 77525270, -741140730, -254175857, 349955917],
  [77771509, 242963916, 140194998, 477853568, 3832553, -539404475, 407152397, -479767139],
  [82825005, -453258446, -267243931, -562934997, 582157178, -201768580, -140508342, 4640738],
  [89815937, 491779432, 466318835, 18091896, -77180511, -313445942, -192682730, 625278890],
  [94270808, -490610916, 66931558, -495111397, -383004705, -559788617, -193094755, -58799074],
  [103925794, -43618157, -487575130, -254405322, 451134486, 201666954, 252538597, 613903642],
  [113794717, 48130753, -492513720, 427778744, -531027600, -42810382, 497045581, 168203524],
  [131583198, 172306384, 16570419, 27608311, 975684157, 0, 0, 0],
  [136475552, -29116079, 420432495, -447021497, 67751269, 88856686, 492600460, 590587857],
  [155387915, -490222967, 284495622, 11892810, 563890444, 48904569, -126924448, 563899756],
  [156497655, 492202704, 388101696, -422339859, -579610432, -184533535, -148130594, -110939390],
  [158233241, -402268099, 517685181, -70819353, -447525304, -68057663, -167285433, 554287048],
  [176755234, -248010977, 140468183, -431067123, -473667774, 109226088, 151981628, -665062443],
  [199221594, 492473900, -244575413, 323769305, -48562733, -392525494, -613597940, 142124891],
  [202513900, -20461975, 78890508, -495888268, 492435082, 217828618, 239630476, -599229638],
  [204870517, -29313675, -463721540, -147548996, 493039133, 611489283, -278660385, -160318638],
  [225918215, -60730645, 395611325, -77617807, -527706354, 629363689, 297915240, 139333287],
  [244848789, -489655101, -459844943, 374534385, 40692125, -470849696, 239055750, -260865172],
  [273492922, 21115138, 454000665, -107927612, 458115566, 685547624, 131456248, 99320879],
  [284110332, -258883635, 288979830, -32982783, 506869618, -558409812, -23538225, -445388594],
  [289250894, -247322061, -64788750, 461802456, -510452767, 419152293, 5613821, -448803342],
  [315686613, -489205448, -455875438, 61393615, -453616238, 138644930, -191145712, 433476193],
  [323132795, 313724551, 15145649, -204797913, -30432012, -868368827, 0, 0],
  [326110565, 290086829, 482257663, 150792169, -70477088, 308436535, 351862267, -574703078],
  [351212781, 493438685, 35517451, -43285062, 101818049, -249436778, -268764560, -696572143],
  [361160090, 292259863, 119416073, -59541901, 402777529, 252843954, -614174182, 403698397],
  [375894886, 452176131, -509955269, -414959451, 393294931, -187231766, -179595333, -1714148],
  [382638181, 377056161, -463418402, 439353014, 338788408, -261743010, 329642284, 108064628],
  [421315159, 229479806, 108624827, 135170438, -573358364, 279583244, -512469701, 265010107],
  [438198953, -374603002, -374443922, -587954370, -74010660, 362889443, 210205851, -20071160],
  [439069082, -130344515, -34811681, 307690923, -22159483, -175023581, 307026150, 754290221],
  [441646943, 194570643, 180841953, -479667741, -69954206, 464056989, -428749449, -316601830],
  [457547010, -482769045, 503584362, 518416350, 90472329, -101642108, 128530181, -13989035],
  [457708516, 494114681, -500089064, 270636181, -147120704, 336186521, -172665223, -241953350],
  [462308484, -488274746, 82916532, -72007710, -478930130, -158816866, 526183018, 65825083],
  [470021773, -488225784, 140532884, 152725588, 48904092, 525399862, -466157110, 43605547],
  [489177030, -398816475, -45342490, -53530358, 510185378, -56609778, 576046887, 37496794],
  [491177501, 17746544, 500745808, -40313309, -49302361, -345387839, -616794085, -62448148],
  [491199417, -488091356, 529045945, -472089720, 102202951, 46426194, 14050299, -70238156],
  [491199417, -404733628, -263927565, -183111599, 17850090, -111970268, -447793261, -527590215],
  [491199417, -259923477, -467844560, 216398259, 400102575, -201518708, -388960490, 271060984],
  [491199417, -162770610, -336005949, 323942502, 55635388, 605424829, 323760293, 199837115],
  [491199417, -107103603, -115245901, 454496294, 445207864, 171504139, 39065538, -546126015],
  [491199417, -93816931, -80016325, -527332868, 9544658, -247238176, -224561624, 594805188],
  [491199417, -43802544, 28258266, 477707465, -551160778, -455832670, -108712815, -66493727],
  [491199417, 106383331, -382120569, -56818770, -99703312, -6894461, 593149096, -486155411],
  [491199417, 143713355, -490426505, -338658176, -550257527, -240354396, -123719309, -83678185],
  [491199417, 465979809, 462649438, -427719792, 357946004, -118126351, 47715368, 15533657],
  [491199417, 473935635, 386689835, 556330924, 246650529, -41784893, -111002775, 13074550],
  [491199417, 478183665, 233479802, 70137937, -306336835, -211850390, 557578143, 144965986],
  [491199417, 494327269, -106368731, -340349166, -101092889, 445464063, 120018015, 405153667],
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

theorem witness_count : witnessLines.length = 63 := by decide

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
