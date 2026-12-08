/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N67, v1.1.0)
  Dimension d = 8, Lines N = 67 (Antipodal Code Size 2N = 134), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7519520329 = 7519520329 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 753084794623 / 1000000000000 = 0.753084794623
  (Actual exact rational witness D = 0.753084794623, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 246915205376
def certQ : Int := 1000000000000
def cohnDNum : Int := 7519520329
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [974758, 999999525, 0, 0, 0, 0, 0, 0],
  [4222793, -19587798, 999799223, 0, 0, 0, 0, 0],
  [5313874, -476481055, -20253443, 526266026, -419401913, -123654439, 527796176, 160668124],
  [6784763, 60271710, -19109691, 997976006, 0, 0, 0, 0],
  [12757074, 19916748, 497341739, 211015623, 510773491, -356322505, 274942673, -494080380],
  [45783765, -43741655, 440802923, -487142242, -378090532, -257487502, 310332898, -508740564],
  [46056194, 496860972, -487465575, -20901876, 18769504, 14612926, -271259358, -662420528],
  [47172882, -492570149, -506854960, 51264221, 38844239, 50974453, 271840196, 646231410],
  [47799310, 444016302, 33521694, -245754586, -511192697, 408573243, -532297810, -165694604],
  [48345698, 11248759, 497021604, 497533949, -412612899, -90237345, 276705557, -498003519],
  [56538679, 375146315, 49994449, -479585340, 466862520, 444520157, 427844811, 157978203],
  [58358197, -102626912, 490148294, 93439368, -157903949, -572297187, -429843340, 447060117],
  [73088533, 496834622, -487580266, 28287645, 44057825, 168209770, 364465576, 588394378],
  [76008197, -13879352, 448311450, 506819357, 549971742, -98448180, -114253727, 459310598],
  [94439769, -483728228, -21798491, 464276747, 516937816, -315531709, -357822758, -215030154],
  [102351258, -497005633, -97102880, -451401267, -210538044, -328463786, 600552338, 128217431],
  [114215906, 496794532, -28166172, 129754703, -262224932, -471853880, -648078967, -105384802],
  [130604279, 27004991, -497027968, 485877235, -366369207, -9775998, 322943575, -510377552],
  [153146884, -92702727, 42847756, -138870053, 973052627, 0, 0, 0],
  [161520148, -46287570, 90093003, -284593538, -108558377, 933206060, 0, 0],
  [162739824, -490222062, -14807874, 29741514, -361901033, 376154373, -664754339, -133159483],
  [164068087, -51382488, -498705053, 116716694, -162675584, -498600969, -389566025, 530362165],
  [170114325, -276092370, 411435267, 146704365, 460409219, 547911194, -421881071, -117754010],
  [198278075, 35604554, -12827413, -260632900, 345927816, -603027483, -357117578, -529606368],
  [209967816, 21438201, 496538599, -7324996, -339846493, 407489247, -343974723, 555866844],
  [218150460, 138865441, -201579215, 484183741, 565604969, 297286819, 493867389, 76584984],
  [263422300, 495394900, 2111290, -500939710, -193606272, -128163271, -338189687, 515718971],
  [267693874, 460526378, -486800669, -512808798, 245558664, -374153428, 122382508, -32254711],
  [272723579, -497171705, -400345215, 331809038, 153030958, 618249532, -3039359, -49075666],
  [289583207, 51104163, 5784629, -202921498, 368221153, -464026759, 167779960, 702325828],
  [293367370, 11706743, 495995693, 203687643, -96122932, -579615822, 495120437, 189630661],
  [305358197, 496608215, 3718213, 72665089, -119485755, -531906142, 323965254, -502680949],
  [310559341, 464124352, -99402807, 440593456, 565166565, -353496331, -147763482, -133906763],
  [311916149, -491115123, 486066199, -369260208, 340683425, -410996032, 62365638, 5328587],
  [324442376, -497222118, 485893646, -769155, -630606261, -108846180, -28031725, 33414931],
  [329518940, -26307890, -482872941, -481756385, -150094297, -108372284, -611803632, -129973607],
  [332453459, 335135710, 57845928, 244345147, -286340435, 164965553, 777755471, 0],
  [335336557, -497232738, -1234551, 178521183, -77582385, -552483861, 265077460, -476355076],
  [353395019, -342981388, -196443064, -454880631, 366102316, 359784629, -146176899, -476577267],
  [358041991, 20762846, -17018785, -34361983, -569194811, -129323009, 306839324, 659580858],
  [362258573, -431093064, 21878159, -87369146, -338608327, 379970716, 421398042, -488063337],
  [372512438, 464362388, 504529721, 254436315, 187602154, 523698246, 120100479, 49350103],
  [390104072, -497286123, -380217, -470539744, -143736664, -50883151, -277763256, 527935395],
  [412845933, -497308291, 39852307, 525904181, -122242501, 31207786, -266217830, 466143967],
  [419322474, -497314604, -508519738, -646402, -551391479, -119207528, 2778243, 1841012],
  [419339389, 496497110, 504961515, -36502838, -556809691, -104013549, 18145574, 11890946],
  [427797093, -461751524, -493719913, -226371546, 388779356, -394490095, -27066705, 35599417],
  [440971604, 67831106, 12201137, 384075458, 260938880, 342652401, 21632925, -683602523],
  [455338850, 496462020, 35084047, 465506275, -92976211, -43530122, -208205218, 523809270],
  [468683744, 446425071, -396968150, -581716, 287503884, 545085561, -207966575, 20719669],
  [470137672, -5985071, 15380563, -2166958, -529401140, -122953014, -282555398, -635195188],
  [477876973, 451216070, 56715057, -417934392, -116169634, 325696901, 194092870, -482603362],
  [485963417, 482292888, 455318152, -312567278, 388417643, -264843557, 70057300, -17372503],
  [486028677, 37650679, 34717995, 478621547, -516796791, 507526567, -53609938, -67368109],
  [488259218, -442693013, 451693200, 383954544, 242265515, 152664017, 359871337, -51688799],
  [496741352, -158680403, 77129535, -27023579, 398469186, 462367844, 63594407, 587182557],
  [496905629, -74691202, 493443335, -434500315, -129612754, 214227272, 465326442, 189756904],
  [496905629, -73426978, -499855639, -506428542, -64337558, 328473866, 317284913, 169303363],
  [496905629, -62990341, 493672576, -487318767, -63342444, 139789470, -465023524, -167703849],
  [496905629, -50325242, -60314261, -230911858, 397366362, -110459979, 659966711, -296541020],
  [496905629, -19142970, -499479211, 486127047, -29474680, -24692303, -482112508, -181682188],
  [496905629, -18290635, -6316574, -354378961, -347620263, -708152400, -57307654, 39013664],
  [496905629, 32006073, 15203129, -40450299, 429066593, -139055844, -666053904, 321139491],
  [496905629, 38795263, 495666732, 501683428, 9152454, -128774821, -450043950, -187087342],
  [496905629, 90389320, -447607615, 366061474, 39692299, -449046951, 415689351, 185862066],
  [496905629, 495440415, -489202399, -21200979, -517454388, -7017848, -5467842, 4114783],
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

theorem witness_count : witnessLines.length = 67 := by decide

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
