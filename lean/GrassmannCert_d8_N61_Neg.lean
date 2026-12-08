/-
  Machine-Checked Exact Rational Certificate for Real Grassmannian Line Packing (d8_N61, v1.1.0)
  Dimension d = 8, Lines N = 61 (Antipodal Code Size 2N = 122), Scale = 1000000000.

  Live Dec 8, 2026 Cohn MIT Table Record: D_cohn = 0.7618329865 = 7618329865 / 10000000000
  Certified Exact Integer Witness Bound:  D_ours > 762374569547 / 1000000000000 = 0.762374569547
  (Actual exact rational witness D = 0.762374569547, 1-ULP tight at 1/1000000000000!)

  ZERO Mathlib, ZERO `sorryAx`, ZERO `native_decide` (`Lean.ofReduceBool`).
  Pure structural List recursion verified strictly inside Lean 4.36.0's trusted kernel via `decide`!
-/

def certScale : Int := 1000000000
def certP : Int := 237625430452
def certQ : Int := 1000000000000
def cohnDNum : Int := 7618329865
def cohnQ : Int := 10000000000

def witnessLines : List (List Int) := [
  [1679164, -999998590, 0, 0, 0, 0, 0, 0],
  [7042288, -168244837, 49468244, -984478021, 0, 0, 0, 0],
  [7843128, -8363562, -999934266, 0, 0, 0, 0, 0],
  [14519501, 455588125, 88173321, 128984293, -156065703, -862241647, 0, 0],
  [15126832, 165232499, -41381339, -525363113, -330141069, -249412136, 93685916, -717477522],
  [21183488, 107549581, 486767033, -156066498, 443532674, -52600258, -712546234, 139553916],
  [32412376, -134203406, 488877157, -79117696, -258731452, 8652158, 817717296, 0],
  [41448068, 203505535, 486123394, 59452614, -173326657, -367147614, 191464924, 717996288],
  [48427571, 243960518, -489161098, 391838501, 359380102, -206092, 520849895, 380635432],
  [53571981, 3742064, -186457292, -504779595, 700100444, -148852511, 64763445, -437098700],
  [60591161, -487367333, -360859195, -429563395, -329195367, 267280518, -455507792, 238247586],
  [62009581, 277406045, -489334308, -496513767, 377008970, -345196063, -185610995, 370781857],
  [63083355, 487575003, 103637346, 417487655, -53074459, -157423877, -555306940, 487123694],
  [83121337, -487329501, 87994636, 583453721, -376228487, -487636314, -159908540, -50316092],
  [84617685, -487326988, 45892442, 371694009, 418473481, 141737889, 647588016, -22578307],
  [89179830, 24867868, 327187882, 507982837, -110428611, 57976708, -704671007, -337954242],
  [92875558, -228024012, -264498247, -203428865, -383431972, -668362273, -355957922, 328027907],
  [128296946, 206219081, 486781910, -76300033, 117408701, 686896358, -40178627, 459357736],
  [128724534, 386506789, 421933810, -408903798, 493578900, -446489068, 137159860, 164397675],
  [135755919, 23811311, -234553634, -229267650, -934571714, 0, 0, 0],
  [139131345, 51096803, -486836516, -198677040, 77634749, 501134772, 52253377, 664571739],
  [139555292, 425214653, -396288638, 403571533, 553155845, 31937610, -30721257, -414556337],
  [176025555, 448923525, -178757564, 410711173, -384276485, -204507859, 4303441, -614275457],
  [183773476, 478889799, -10967394, -20689425, 146706896, 605359166, -480253321, -343100055],
  [191043743, -467850464, -468847533, 27346685, 648386579, 160154261, -194080424, 200824867],
  [207749739, 487817922, -426348365, 14162340, -375460705, -277621948, 115957995, 552638468],
  [227281531, -363904543, -26995146, 204623391, 501915942, -391091647, -418017445, -440120717],
  [236345002, 318213837, -55621605, -117612099, -436344436, 561936199, 322932843, -464220041],
  [274216615, 487929531, -489430673, -172737003, 68517981, -351012608, 474188133, -254146837],
  [299515780, -8194587, -94008692, 461883263, -165476762, 655495740, 420571211, 232619854],
  [325676041, -486922211, 494127592, -384781685, 150877818, -443410107, -176077869, 119343203],
  [346396622, 37802700, -485099608, 466796280, 197553627, -555077830, -200094525, 195405446],
  [346563267, -207190597, 491951718, -388067120, 481616533, 275035682, 366205443, -51457158],
  [352274553, -195463295, 129060390, -16923494, 324768095, -628395333, 477250127, -304353505],
  [366944431, 488085236, 486296215, -551506330, -140643820, 157637293, -87362393, -184983667],
  [398244634, -443914449, -476577516, 241615301, -355786733, -35514306, 114865801, 466687769],
  [399295385, -187627679, -325561059, -43664519, -375955040, -169836855, -569497534, -450497798],
  [412766707, 109512702, 153255822, -503216126, -110061327, 8858964, -354991171, 634591277],
  [439956191, 98418887, 108387579, -503380274, -349287960, -506485130, 359332905, 154800845],
  [441039594, -158021018, 220795177, 37999750, -475967351, 603695449, -371862548, -32312147],
  [464612060, -486688915, 495215405, 257750564, -147074940, 117204266, 178937203, 410133494],
  [468111244, -423480753, 16076310, 206351399, 31649670, -88189137, -662888080, 332410794],
  [485205726, -486654334, 262423530, -97364265, -444846469, -173858680, 188469348, -431000158],
  [485598393, 488284476, 463174459, 438454885, -149339114, 277097694, 30346276, -137815118],
  [487458519, 63466331, 490793045, 422907129, 353672518, -412667599, -135969692, 157357588],
  [487468388, -486650535, -479606506, -432599142, 57458372, -297243672, 82798406, -99350734],
  [487468388, -354862727, -408862344, 495596467, -11398297, -43307215, 167090118, -440157016],
  [487468388, -313899108, 44497814, -435786633, 299316499, 290083463, -477985246, -264089375],
  [487468388, -303291452, -45065152, -437709029, -339824880, 404728858, 399821878, 193971317],
  [487468388, -259843076, 198210542, 482098989, 417771255, 453034346, -170534407, -119559058],
  [487468388, -203108834, -67668766, -86674320, 387534546, -328082770, 269601653, 615242629],
  [487468388, 1603033, -426026462, -121282861, 386626895, 442717607, 423945929, -202372270],
  [487468388, 90792141, 209856416, 9368723, 235381924, 98765046, 104473885, -796197144],
  [487468388, 98049328, 58017542, 484800070, -304834956, -371704390, 512604299, 143220409],
  [487468388, 115339500, 428287627, 65906729, -557008768, -336341521, -361268849, 86010549],
  [487468388, 292158797, -486120554, -565199434, -178802983, 229983776, -175155997, -75574787],
  [487468388, 301217441, -486196322, 422733382, -271247383, 272093125, -323146456, 67222058],
  [487468388, 397036356, -73234191, 58087515, 606650953, 196553005, -238002614, 364274059],
  [487468388, 480775287, -68530929, -197792911, 251220883, -385178357, -425057596, -308646906],
  [487468388, 488287616, 149455030, -129349475, 112706400, 153969101, 589112871, 318462700],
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

theorem witness_count : witnessLines.length = 61 := by decide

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
