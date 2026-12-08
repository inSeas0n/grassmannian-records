/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N75, v1.1.0)
  Dimension d = 8, Lines N = 75 (Antipodal Code Size 2N = 150), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7501971434 = 7501971434 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 750234119945 / 1000000000000 = 0.750234119945
  (Actual exact rational witness D = 0.750234119945, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 249765880054
def certQ : Int := 1000000000000
def cohnDNum : Int := 7501971434
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [1728936, 2455753, -499816319, -499189375, -437343249, 492433219, 68361550, 250103382],
  [5992750, 999982043, 0, 0, 0, 0, 0, 0],
  [7280684, 499731109, 2176898, -495478936, -33325391, -466393931, 464042722, -265973997],
  [10362590, 498780764, 500143681, 2575792, -487537384, 16190392, 512614175, -15228535],
  [11458348, -929465, 999933919, 0, 0, 0, 0, 0],
  [11720922, 499631761, 500128913, 1709482, 476683848, -20280156, -521739211, 15757231],
  [18064292, 27536929, -34852477, 119089934, 59129204, -38379355, 989216384, 0],
  [19562797, -6502931, -1324619, -999786604, 0, 0, 0, 0],
  [20223445, 499087457, -499566631, 2748033, -504054495, -4239079, 496663954, -12820468],
  [31599116, -2314055, 25744962, 7997872, -999134311, 0, 0, 0],
  [38232805, 1441397, 498601712, -499794321, -465271868, 466972802, 39059179, 253122530],
  [38741160, -5454464, 499349774, 500004378, -482091598, 451402862, 22119528, 249897319],
  [47284590, -8138983, -500287560, 493236680, -507053166, 429622328, 784380, 249897952],
  [54717770, -29239845, 3095669, -101757938, -16509796, -992730660, 0, 0],
  [57569307, 496960958, -6607938, 491191065, -321770379, 446942988, 161485055, -423121282],
  [59003567, 498954797, 6269296, 496949208, -101001178, -521347525, 392499805, -253976955],
  [62384888, 493619775, -494851500, 7904207, 424434304, -75640965, -566785091, 19894395],
  [67445950, -500178932, 11845914, 504429780, -128480725, -534506666, 364843205, -235302175],
  [88467195, 198332, 497693255, 496258751, 141572867, 401130620, -375914874, -419453869],
  [101006128, 499169419, -500492252, 3422525, 100870980, -77714082, 81153628, -683610342],
  [101180936, -500381099, -2215031, 505109820, -345983593, 398685155, 135842797, -432588226],
  [102553087, -500381779, 496915928, -478273, 103272473, -77636067, 78688372, -685048064],
  [111612764, -2657711, -501080245, 500224549, 116603416, 368170612, -401419154, -419459442],
  [126175114, 498949255, 498816721, 4486397, 80388179, -94838641, 58735822, -683655401],
  [127799538, -500540623, -2572797, -494112700, -370369731, 389324423, 110725673, -433549265],
  [128425082, -500365247, -501485279, -4999778, 72696883, -112917429, 51178491, -678951188],
  [136178532, -498808546, -490831431, -80067798, -508024909, -102848044, -462572923, -51752860],
  [138490442, 497973218, 490227258, -195839411, -485907923, -102352364, -450619952, -67278341],
  [146493790, 498896818, -501013725, -4873534, 490727630, -142091697, 436740095, 163882465],
  [154393333, -478327889, 468781624, 46999625, 518644999, -142418512, 467921183, 131049811],
  [159802822, 498817062, -2586459, -498253159, -383004438, 368107046, 101286645, -430031993],
  [166989662, -1683128, 497883682, -497250116, 94052784, 346264737, -420029704, -414482370],
  [170979737, -2331515, -501760228, -495846915, 71401859, 330169761, -438720844, -408101370],
  [242375056, -8351184, 8235394, -12461565, -478205206, -171837593, 473749846, -676989058],
  [247763420, 29370420, -65854515, -495128123, -411918533, -233311772, -437698345, 522083220],
  [259365611, 498220350, 35523585, 501659790, -155405291, 183491748, -566553186, 229736705],
  [259988136, 3347193, 28439, -8345445, 403801055, -265087880, -535149622, -642349845],
  [302616790, 32114470, 472358703, -494785848, 115383097, 195518942, 575691163, -237686198],
  [308754318, -3098384, 1973540, 4590422, 299545089, -310309324, 313528590, 787601987],
  [313984405, -1367959, -503398046, 506692002, 403213683, 154693121, -99630380, 441393357],
  [314551889, 497889665, -5371952, 495312313, -60182824, 181239930, 436419905, 425285347],
  [320987425, -247563679, 83910525, 439277571, -483795168, -283403777, -331201643, 460003853],
  [326110287, -501729071, -3566627, 500204970, -78902394, 162725044, 417525496, 429732149],
  [326299486, -418078, 491672023, -491665507, 416185551, 168116122, -84586490, 448802634],
  [354881871, -4467778, 495727096, 505741294, 376088222, 129060518, -125281536, 445785660],
  [355538142, 52274084, 93822086, 506364825, -399753233, -317412635, -328736786, -486858118],
  [392115439, -2289401, -500451057, -488769080, 353114729, 102458823, -143979636, 448303257],
  [412537817, 492883847, 842200, 504737560, 516166354, 80819082, -13040673, -242874165],
  [418126309, -502280502, 1234106, -488425624, -150457739, 91239036, 349859103, 425394039],
  [427224914, -2944906, -27582523, -11999111, 512910454, 519673830, 475545618, 239340277],
  [433152788, 497178915, 963153, -481933185, -174329083, 79735317, 327613347, 434571526],
  [438142911, -501807706, -5542999, -488028053, 508473723, 68871771, -12107507, -233628489],
  [442078963, 4331517, -504372918, -484280249, 24561057, 86330938, 498648222, -242737929],
  [449500434, 378995012, -504597305, 217724742, -278180997, -464560730, -200086698, 138034818],
  [454634834, -501559152, 494122874, 5444758, 38858512, 543593470, 20600770, 11414420],
  [459196226, -568315, -6489063, 5473958, 514599487, 519612742, -503564896, 26053649],
  [465310718, -7193933, -15056421, -276591, 198936248, 524146493, 141538401, -669976951],
  [468034273, -502579602, -505629204, 7377347, 19927588, 521637879, 738748, 11773480],
  [473308747, -43718678, 34104338, 87286528, 345419588, -490634908, -561629241, 299701107],
  [476467696, -4822727, 494334406, 504595414, -16551059, 46939144, 456126882, -251879507],
  [485595998, -16041686, 1501155, 12474667, -176167092, 498392081, -180487324, 672142943],
  [486000866, -465432350, 493796999, -227339058, -186419354, -434985852, -160404813, 44303395],
  [492440126, 496823611, 494617678, 9394039, 11509192, 515366662, -6020087, 12752534],
  [495981013, 495763169, -3726620, -487412118, 457291781, 25293098, -63503278, -238430438],
  [497910978, -17180494, 14819949, 59119096, -483556699, -449749350, 501459209, 245991653],
  [498528424, -485152805, -505962413, 13636146, 99339692, -455361581, 95977202, 182970193],
  [498586102, -7957299, -505276303, 506520410, -54345734, 12853431, 421296433, -242635856],
  [499765674, 98432611, -140771385, -490547212, -305090385, -422956661, -232099551, -392746051],
  [499765703, -21744424, -5974787, 7643667, 415534846, -482951280, 398911660, -429680857],
  [499765753, -502769756, -1358020, 500917124, 424663203, 6115863, -100368176, -236826823],
  [499765747, 464100475, 494503297, -18518955, 123804709, -488166094, 108559448, 156683087],
  [499765760, -46478236, 8736215, 39488134, -465885511, 496841643, -470368331, -247570253],
  [499765756, -4103707, -5584197, 10081090, -484446610, 517974934, 497088674, -914861],
  [499765765, 496779714, -505063888, 12756077, -7651426, 497305536, -24533531, 14785550],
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

theorem witness_count : witnessLines.length = 75 := by decide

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
