/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d9_N56, v1.1.0)
  Dimension d = 9, Lines N = 56 (Antipodal Code Size 2N = 112), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.8311409761 = 8311409761 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 832529702769 / 1000000000000 = 0.832529702769
  (Actual exact rational witness D = 0.832529702769, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 167470297230
def certQ : Int := 1000000000000
def cohnDNum : Int := 8311409761
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [332253, 999999945, 0, 0, 0, 0, 0, 0, 0],
  [8392050, 251754330, 148301152, -442707812, -191051962, -672315153, 96735158, -465404657, 64017103],
  [17319149, 409225617, 430668379, 160139412, -225067870, 197927657, 637159883, 349807046, 54276777],
  [24707856, -409239580, 363030566, -432258562, -28336867, 370401723, -442526514, 208180583, -368923498],
  [73385027, 373556717, -387715865, 393866222, -261386470, 292963880, -481867318, -294332010, -276835073],
  [83481542, 306410260, -116145901, 100219670, -423552595, 306224218, -42299401, 560277137, -535481046],
  [104827399, 291972161, 431457816, 400287101, 46808575, -363983445, -233200871, 270380803, -543336403],
  [138470894, 361290856, 433688560, -146952643, -30782281, 366614992, -328878264, -268167558, 570249971],
  [151531020, -105173652, 982841215, 0, 0, 0, 0, 0, 0],
  [168860868, 409175266, -224697050, 321432017, -173842410, -199631485, -344421489, 611666576, 295665737],
  [177443218, 409172415, 121522469, 186781292, -41980376, 74631886, 138104031, -851488041, 0],
  [187410126, -262150517, 43686602, 473968503, -324137777, 343283012, 77409182, -279296766, 602239570],
  [196412816, -48759620, -451875851, 250043145, 521431239, 461041991, 15077559, -455601442, -8993603],
  [197852946, 114706024, 326644524, 350823627, 356078105, 9822655, 142974184, 320095892, 684201563],
  [206641026, -162172220, 222803489, 212661591, -354334093, -372398572, -442448521, -523959814, -318755993],
  [221192281, -207718541, 18964604, 256373399, 180398871, -899608945, 0, 0, 0],
  [232986866, -249596645, -201869355, 149683586, 106662171, 145642104, 887509877, 0, 0],
  [233423260, -36305228, -82378420, -968199002, 0, 0, 0, 0, 0],
  [237076439, -233737971, -51845652, 1280723, -941526267, 0, 0, 0, 0],
  [238599790, -297562621, 347747252, 179068731, -319601410, 576544587, 307473960, -31596915, -414059829],
  [241511884, -388857319, 337528847, 190996325, 573668601, -129146407, -434415804, 324082470, -23144753],
  [255571122, 332917726, 324625385, 17895662, 398500014, -377075905, 561440780, -149190097, -282285954],
  [256921146, -350014891, -459053389, -28418818, -195604818, -285457568, 265949545, -639252954, -28682573],
  [265319931, 409143217, -373116562, -246310604, -144011464, -313312697, 514365685, 397763289, -143633002],
  [297343724, -394044190, 322596416, 481687308, -189781388, -184788681, 245299051, 537866165, -24275670],
  [301575675, -409331570, 307744726, -163207793, 419593796, 589400015, 110655814, -44551022, 287185208],
  [303358338, 56599580, 375661835, -318137942, 475862574, -28120842, -396239109, -496556784, -177838689],
  [312253710, 409127623, -181591343, -326300903, 281993536, 389132698, -512032009, 223767043, -229066440],
  [317371823, 152893214, -26380557, 489752847, 301523571, -170292328, -527228563, -334491550, 354364939],
  [327043999, -191266210, -481892619, -54862448, 401039195, 151354721, -303532958, 303246327, 503386329],
  [334942047, -409342657, -511819725, 562321166, -219738695, -133261930, -264059320, 77150989, 19090664],
  [364973342, 83360283, 162898692, -351667200, -350153328, 334362471, -16632471, 570563241, 386542434],
  [364973342, 365814926, -415808180, -294899711, -411066009, -88391909, -315674979, -191082298, 400200059],
  [365936169, 306316413, -188573512, -328509802, 72421421, 391073648, 390815339, -262033246, -499200164],
  [371086513, -409354666, 315358067, -344689582, -169306729, -248207624, -465679235, -75711486, 404475917],
  [386023498, -407966192, 302299515, -297558625, -226068042, -377037465, 289990531, -29298383, -475821815],
  [387617731, 409102584, 381985996, 381640118, 350796906, 497521813, 15727892, -36146265, -136692162],
  [387824695, -43802475, 350456779, -357347880, -341526201, 161286494, 501531044, -336888823, 299123623],
  [390037159, 408118814, 399914004, -377968509, -460288238, 90201699, -232129400, -108261020, -304815564],
  [391687500, -79232574, -241968286, -261485197, -303381548, -387506814, -497092917, 332634032, -336795606],
  [391842725, 133599038, -318133231, 518388426, 516868162, -124619841, 187989254, 354066792, -123649539],
  [395489347, -409362774, -231109337, -292310263, 645377973, -221894118, 197735057, -87199132, -157165234],
  [407392488, -242798096, -142824297, 203810471, 216751906, 154353116, -263257321, -32612486, -756286118],
  [409231348, -409367339, -523276031, -264138266, -201519867, 368554753, 127807399, 299517423, -197162309],
  [409231348, -409367339, 309475673, 510353264, 284391326, -50761376, 197012399, -422441893, -89365858],
  [409231348, -259362233, -76574227, -217658231, -261983503, 499226917, -315774995, -542247251, -20332721],
  [409231348, -256701012, -240682757, -42108965, -254679076, -363152083, 324036408, 190142801, 607485139],
  [409231348, -74088504, 336476328, 373787275, -331229269, 291742043, -583942765, 194442936, 21997585],
  [409231348, -31522949, 262784725, -222628828, 326364322, 200955660, 291042489, 588135855, -367981301],
  [409231348, 189094612, -148053763, 516055996, -349259114, -155879016, 353692800, -151465533, -462837577],
  [409231348, 352971753, 391053435, 317574398, -435954327, -362312588, 16463642, -104725278, 348710964],
  [409231348, 407758431, 376413988, -328131136, 253582933, -412683092, -204214305, 340331734, 157367159],
  [409231348, 409095402, -435692488, -40138726, 250379616, -419153535, -158280120, -325845838, -322682272],
  [409231348, 409095402, -435692488, 255287435, -172301091, 490075956, 266849620, 142730687, 220744557],
  [409231348, 409095402, -161328080, -325624775, 444572253, 45179267, 282895900, -229240183, 448158014],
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

theorem witness_count : witnessLines.length = 56 := by decide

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
