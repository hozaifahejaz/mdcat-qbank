-- Doctor question corrections from the deep audit (doctors_basic_a, doctors_basic_b, doctors_medicine, app_diagrams_doctors part B).

UPDATE questions SET why = 'The **bicipital aponeurosis** is a sheet of tendon that runs from the biceps tendon medially into the deep fascia of the forearm. It lies between the **median cubital vein** (superficial) and the **brachial artery** and **median nerve** (deep).

## Contents of the cubital fossa, lateral to medial ("TAN")
| Letter | Structure |
|---|---|
| **T** | Biceps **T**endon (most lateral) |
| **A** | Brachial **A**rtery (dividing into radial and ulnar arteries) |
| **N** | Median **N**erve (most medial) |

The radial nerve lies at the lateral edge, under brachioradialis. The ulnar nerve is **not** in the fossa: it passes behind the medial epicondyle.

> The aponeurosis stops the needle reaching the brachial artery beneath the vein.', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0016';
UPDATE questions SET difficulty = 'moderate', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0029';
UPDATE questions SET why = 'This is **tarsal tunnel syndrome**: compression of the **tibial nerve** (or its medial and lateral plantar branches) as it passes **behind the medial malleolus** under the flexor retinaculum.

## Contents of the tarsal tunnel, front to back ("Tom, Dick And Very Nervous Harry")
| Letter | Structure |
|---|---|
| **T** | **T**ibialis posterior tendon |
| **D** | Flexor **D**igitorum longus tendon |
| **A**, **V** | Posterior tibial **A**rtery and **V**eins |
| **N** | Tibial **N**erve |
| **H** | Flexor **H**allucis longus tendon |

## Compare with carpal tunnel syndrome
| Letter | Carpal tunnel | Tarsal tunnel |
|---|---|---|
| Nerve | Median | **Tibial** |
| Where | Under the flexor retinaculum of the wrist | Under the flexor retinaculum **behind the medial malleolus** |
| Symptoms | Lateral fingers | **Sole** of the foot |

> Burning sole + Tinel''s sign behind the medial malleolus = tibial nerve in the tarsal tunnel.', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0039';
UPDATE questions SET why = 'The **main intercostal vessels and nerve** run in the **costal groove** on the **lower border** of each rib, between the internal and innermost intercostal muscles.

## Order in the costal groove, top to bottom: **VAN**
| Letter | Structure |
|---|---|
| **V** | Posterior intercostal **V**ein (highest) |
| **A** | Posterior intercostal **A**rtery |
| **N** | Intercostal **N**erve (lowest, least protected) |

So a needle passed **just above the rib below** keeps away from the main bundle. Small collateral branches run along the upper border of the rib below, but they are much smaller.

## Safe triangle for a chest drain
- Front: lateral edge of **pectoralis major**
- Back: anterior edge of **latissimus dorsi**
- Below: a line at the level of the **nipple** (5th intercostal space)
- Apex: just below the axilla

> Go **over the top of the rib**: the vein, artery and nerve hide under the rib above.', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0041';
UPDATE questions SET wrong = '{"0": "In front, the left lung runs down beside the sternum to the **4th** costal cartilage, then curves out (the cardiac notch) and continues down to the **6th** costal cartilage. It does not stop at the 4th rib.\n\n**Would be correct if** the question asked at which costal cartilage the left lung''s anterior border **turns away** from the sternum to form the cardiac notch.", "1": "The costodiaphragmatic recess lies low and lateral, between the diaphragm and the lower ribs, far from the sternum.\n\n**Would be correct if** the needle were passed in the **9th intercostal space in the mid-axillary line**, which enters pleura without lung.", "2": "The left lung does have an anterior border below the 3rd cartilage. It is notched, not absent.\n\n**Would be correct if** the question asked about the **lingula**, the tongue of left upper lobe below the cardiac notch.", "3": "The internal thoracic artery runs down about 1 cm from the sternal edge. It does not move the lung and is itself a structure to avoid.\n\n**Would be correct if** the question asked which vessel may be **damaged** by a parasternal needle passed too far from the midline."}', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0053';
UPDATE questions SET wrong = '{"0": "L1 is the transpyloric plane, where the **SMA** and the renal arteries arise.\n\n**Would be correct if** the question asked where the **superior mesenteric artery** leaves the aorta.", "2": "T12 is where the aorta **enters** the abdomen through the aortic opening and gives off the coeliac trunk.\n\n**Would be correct if** the question asked where the **coeliac trunk** arises.", "3": "S2 is the level of the **posterior superior iliac spines** and the end of the dural sac, below the bifurcation.\n\n**Would be correct if** the question asked where the **dural sac (subarachnoid space)** ends.", "4": "L2 is where the **gonadal** arteries usually arise. The landmark is wrong too: the tips of the ninth costal cartilages mark the **transpyloric plane at L1**, not L2.\n\n**Would be correct if** the question asked the level of origin of the **testicular or ovarian arteries**."}', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0077';
UPDATE questions SET why = 'The uterus is held up mainly by the **pelvic floor** (levator ani, perineal body) and by thickened fascia at the **cervix**. Of the ligaments, the **cardinal (transverse cervical) ligaments** are the strongest support. When they stretch, the cervix descends: **uterine prolapse**.

## Supports of the uterus
| Support | Type | Role |
|---|---|---|
| **Levator ani and perineal body** | Muscle | **Main** support from below |
| **Cardinal (transverse cervical)** | Fascial condensation, cervix to side wall | **Strongest ligament**; carries the uterine vessels |
| **Uterosacral** | Cervix to sacrum | Hold the cervix back, keeping anteversion |
| Pubocervical | Cervix to pubis | Front support |
| Round ligament | Uterine cornu (just below the tube), through the inguinal canal to the labium majus | Keeps **anteversion**; little support against prolapse |
| Broad ligament | Peritoneal fold | **No real support** |

## Degrees of uterine prolapse
```flow
First degree: cervix descends but stays inside the vagina
Second degree: cervix reaches the vaginal opening
Third degree: cervix outside the opening
Procidentia: whole uterus outside
```

> The cardinal ligaments are the key ligamentous support; the broad ligament is just a sheet of peritoneum.', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0092';
UPDATE questions SET difficulty = 'moderate', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0093';
UPDATE questions SET options = '["Maxillary sinus", "Frontal sinus", "Sphenoidal sinus", "Mastoid air cells", "Ethmoidal air cells"]', why = 'The **ethmoidal air cells** are separated from the orbit only by the **paper-thin lamina papyracea** (orbital plate of the ethmoid), with small holes for vessels. In children, ethmoid sinusitis is the **commonest cause of orbital cellulitis**.

## Walls of the orbit and their neighbours
| Wall | Bone | Neighbour |
|---|---|---|
| **Medial** | **Ethmoid (lamina papyracea)**, lacrimal, frontal process of maxilla, body of sphenoid | **Ethmoidal cells**, nasal cavity |
| Floor | Maxilla, zygomatic, palatine | **Maxillary sinus** |
| Roof | Frontal, lesser wing of sphenoid | **Anterior cranial fossa**, frontal sinus |
| Lateral | Zygomatic, greater wing of sphenoid | Temporal fossa, middle cranial fossa |

## Preseptal vs orbital cellulitis
```flow
? Is the infection behind the orbital septum? | No (preseptal): swollen lid, eye moves normally, vision normal | Yes (orbital): painful or limited eye movement, bulging eye, reduced vision → urgent IV antibiotics, CT, may need drainage
Untreated orbital cellulitis can spread backwards to the cavernous sinus or brain
```

> Paper-thin medial wall: ethmoid sinusitis spreads to the orbit.', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0127';
UPDATE questions SET why = '**Bridging veins** cross from the surface of the brain to the **superior sagittal sinus**. In older people the brain **shrinks**, stretching these veins, so a small knock can tear them. Blood collects slowly between the **dura and arachnoid**: a **subdural haematoma**.

## Why it is crescent-shaped and crosses sutures
- The dura stays attached to the skull, so the blood spreads freely **over the brain surface** under it.
- It is not limited by the **sutures** (unlike an extradural bleed, where the dura is stuck to the skull at the sutures).

## Who gets it
```flow
? Risk factors | Brain shrinkage: old age, chronic alcohol use | Anticoagulants or bleeding problems | Shaken babies (with retinal haemorrhages)
Slow venous bleeding
Symptoms build over days to weeks: headache, confusion, fluctuating drowsiness
```

## Comparing the bleeds
| Feature | Extradural | **Subdural** | Subarachnoid |
|---|---|---|---|
| Vessel | Middle meningeal **artery** | **Bridging veins** | Berry aneurysm |
| Space | Skull–dura | **Dura–arachnoid** | Arachnoid–pia |
| CT | Lens, stops at sutures | **Crescent, crosses sutures** | Blood in sulci and cisterns |
| Speed | Hours (lucid interval) | **Days to weeks** (chronic) | Sudden |

> Old, drinking, slowly confused after a minor fall: subdural from bridging veins.', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0136';
UPDATE questions SET stem = 'After a high-speed car crash, a driver has a fracture through both pedicles (pars interarticularis) of an upper cervical vertebra from sudden hyperextension of the neck, with the body of that vertebra slipped forward on the one below. What is this injury called?', options = '["Jefferson fracture", "Clay-shoveller''s fracture", "Hangman''s fracture", "Odontoid (dens) fracture", "Flexion teardrop fracture"]', wrong = '{"0": "A Jefferson fracture breaks the **ring of the atlas (C1)**, from a heavy load on the top of the head, as in diving into shallow water.\n\n**Would be correct if** the diver had a **burst fracture of C1** with the lateral masses pushed outwards.", "1": "A clay-shoveller''s fracture is an avulsion of the **spinous process of C7 or T1**, a stable injury.\n\n**Would be correct if** a labourer felt a sudden pain at the base of the neck while shovelling heavy soil.", "3": "A dens fracture breaks the **peg** of C2 that projects up into C1. It is common in elderly falls.\n\n**Would be correct if** an older person fell and broke the **odontoid process**.", "4": "A flexion teardrop fracture is a triangular fragment broken off the front-lower corner of a vertebral body by severe **flexion with axial loading**, usually in the lower cervical spine and often with cord injury.\n\n**Would be correct if** a man who dived into shallow water with his neck bent had a triangular fragment off the front of **C5** and weakness of all four limbs."}', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0144';
UPDATE questions SET why = '**Duchenne muscular dystrophy** is an **X-linked recessive** disease (frameshift deletions in the **DMD gene** for **dystrophin**). Dystrophin links the **actin cytoskeleton** inside the muscle fibre to the **dystroglycan complex** in the membrane and the **basal lamina** outside. Without it, the membrane tears during contraction, and fibres die.

## The link that fails
```flow
Actin (inside the fibre)
Dystrophin
Dystroglycan complex in the sarcolemma
Laminin in the basal lamina
Extracellular matrix
```

## Features of Duchenne
| Feature | Reason |
|---|---|
| Boys, about 3 to 5 years | X-linked recessive |
| **Gowers'' sign** (climbing up the legs to stand) | Weak **hip and thigh** muscles |
| **Big calves** (pseudohypertrophy) | Dead muscle replaced by **fat and fibrous tissue** |
| Very high **creatine kinase** | Leaking from damaged fibres |
| Wheelchair by early teens; heart and breathing failure | Progressive |

## Duchenne vs Becker
| Feature | Duchenne | Becker |
|---|---|---|
| Mutation | **Frameshift**: no dystrophin | In-frame: some (faulty) dystrophin |
| Severity | Severe, early | Milder, later |

> Boy + Gowers'' sign + big calves + very high CK = Duchenne (no dystrophin).', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0193';
UPDATE questions SET stem = 'A woman has a macrocytic (megaloblastic) anaemia with tingling in her feet. She has antibodies against one type of cell in her gastric glands. Which cell is destroyed, and which of its products, once lost, explains her anaemia?', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0194';
UPDATE questions SET why = 'The adrenal cortex has **three zones**, each making a different class of steroid. The **outermost**, **zona glomerulosa**, makes **aldosterone**. An aldosterone-secreting adenoma (**Conn''s syndrome**) causes **high blood pressure** (salt and water kept) and **low potassium** (potassium lost in urine).

## Layers of the adrenal gland, outside to inside: ''GFR''
| Zone | Hormone | Controlled by | Memory aid |
|---|---|---|---|
| **Zona Glomerulosa** | **Aldosterone** (mineralocorticoid) | **Renin-angiotensin II**, high K⁺ | **Salt** |
| Zona Fasciculata | **Cortisol** (glucocorticoid) | ACTH | **Sugar** |
| Zona Reticularis | **Androgens** (DHEA) | ACTH | **Sex** |
| Medulla | **Adrenaline**, noradrenaline | Sympathetic (preganglionic) nerves | |

''The deeper you go, the sweeter it gets'': **salt, sugar, sex**.

## Conn''s syndrome
```flow
Aldosterone-secreting adenoma in the zona glomerulosa
More sodium and water kept, more potassium and H⁺ lost
High blood pressure, low potassium, metabolic alkalosis
Renin LOW (switched off by the high blood pressure)
```

> Outer zone = glomerulosa = aldosterone = salt.', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0198';
UPDATE questions SET why = 'In **transposition of the great arteries**, the **aorticopulmonary septum fails to spiral**. The two circulations run **in parallel**: blue blood goes round the body and red blood goes round the lungs. Life depends on **mixing** through a **PDA**, **foramen ovale/ASD** or **VSD**.

## Normal vs transposition
| Feature | Normal | **Transposition** |
|---|---|---|
| Septum | **Spirals** | **Straight** |
| Right ventricle → | Pulmonary trunk | **Aorta** |
| Left ventricle → | Aorta | **Pulmonary trunk** |
| Circulations | In series | **In parallel** (fatal without mixing) |

## Early management
```flow
Deep cyanosis at birth, not improved by oxygen
Prostaglandin E1 to keep the ductus OPEN
Balloon atrial septostomy to enlarge the foramen ovale (more mixing)
Arterial switch operation in the first weeks
```

Risk factor: **maternal diabetes**. X-ray: ''egg on a string''.

> Transposition: septum fails to spiral; survival needs mixing (keep the PDA open with PGE1).', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0210';
UPDATE questions SET why = '## Levels of protein structure
| Level | Description | Bonds |
|---|---|---|
| **Primary** | Amino acid sequence | **Peptide** (covalent) bonds |
| **Secondary** | **α-helix**, **β-pleated sheet** | **Hydrogen bonds** between backbone C=O and N–H |
| **Tertiary** | 3-D folding of one chain | Hydrophobic interactions, H-bonds, ionic bonds, **disulfide** bonds |
| **Quaternary** | Several subunits (e.g. haemoglobin α₂β₂) | Non-covalent (and sometimes disulfide) |

**Proline** breaks α-helices (rigid ring, no N–H). **Denaturation** (heat, acid, urea) breaks secondary to quaternary structure but **not peptide bonds**.

Misfolding into **β-sheets** underlies **amyloid** and **prion** diseases.

> Secondary structure = backbone hydrogen bonds.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0002';
UPDATE questions SET why = 'A **reducing sugar** has a free **anomeric carbon** (aldehyde or ketone group) that can reduce Cu²⁺ (Benedict test). In **sucrose** (glucose **α1→β2** fructose), both anomeric carbons are in the bond, so it is **non-reducing**.

## Disaccharides
| Sugar | Units | Bond | Reducing? | Enzyme |
|---|---|---|---|---|
| **Sucrose** | Glucose + fructose | α1→β2 | **No** | Sucrase |
| **Lactose** | Galactose + glucose | β1→4 | Yes | **Lactase** |
| **Maltose** | Glucose + glucose | α1→4 | Yes | Maltase |
| Isomaltose | Glucose + glucose | α1→6 | Yes | Isomaltase |

## Polysaccharides
| Molecule | Bonds |
|---|---|
| **Glycogen** | α1→4, **α1→6 branches every 8–10** |
| Amylose (starch) | α1→4 |
| Amylopectin | α1→4 + α1→6 (every ~25) |
| **Cellulose** | **β1→4** (humans lack the enzyme) |

> Sucrose: both anomeric carbons bonded → non-reducing.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0005';
UPDATE questions SET why = '**Allosteric enzymes** are usually **multi-subunit**. Substrate binding or **effector** binding at a separate **regulatory site** changes the shape and affinity of other sites (**cooperativity**) → **sigmoid** curve (like haemoglobin). They usually catalyse **rate-limiting** steps and are controlled by **feedback**.

| Feature | Michaelis-Menten enzyme | Allosteric enzyme |
|---|---|---|
| Curve | **Hyperbolic** | **Sigmoid** |
| Subunits | Often one | Several |
| Regulation | Mostly by substrate | **Activators and inhibitors** shift the curve |

**Examples**: **PFK-1** (ATP inhibits, AMP activates), **aspartate transcarbamoylase**, **carbamoyl phosphate synthetase I** (N-acetylglutamate activates), acetyl-CoA carboxylase (citrate activates).

**Feedback inhibition**: the final product inhibits the first committed enzyme (e.g. CTP inhibits ATCase).

> Sigmoid kinetics = allosteric, multi-subunit, cooperative.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0018';
UPDATE questions SET why = '**Cori disease (GSD type III)**: deficiency of the **debranching enzyme**. Phosphorylase shortens the outer chains until it reaches 4 residues from a branch point, then stops. Without debranching, glycogen with **short outer chains (limit dextrin)** builds up.

## Why lactate stays normal
| Feature | **Von Gierke (I)** | **Cori (III)** |
|---|---|---|
| Glucose release from glycogen | Blocked at the last step | Partly possible (outer chains) |
| **Gluconeogenesis** | **Blocked** (needs G6Pase) | **Intact** |
| Lactate, uric acid | **↑** | **Normal** |
| Hypoglycaemia | Severe | Milder |
| Muscle involvement | No | **Often (CK ↑, weakness)** |
| Glycogen structure | Normal | **Abnormal (limit dextrin)** |

## Glycogen breakdown
```flow
Glycogen → (phosphorylase, PLP) → glucose-1-P from outer chains
→ stops 4 residues before each branch
→ debranching enzyme: moves 3 residues (transferase) + frees 1 glucose at the α-1,6 bond
→ phosphorylase continues
```

> Hypoglycaemia + hepatomegaly + NORMAL lactate + short outer chains = Cori (debranching).', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0031';
UPDATE questions SET why = '**Fructose-2,6-bisphosphate (F-2,6-BP)** is the strongest activator of **PFK-1** (glycolysis) and inhibitor of **fructose-1,6-bisphosphatase** (gluconeogenesis). Its level is set by the bifunctional enzyme **PFK-2 / FBPase-2**.

```flow
Fasting → glucagon ↑ → cAMP ↑ → PKA
→ phosphorylates bifunctional enzyme
→ PFK-2 OFF, FBPase-2 ON
→ fructose-2,6-BP ↓
→ PFK-1 less active (glycolysis ↓)
→ FBPase-1 released from inhibition (gluconeogenesis ↑)
PKA also phosphorylates and inactivates hepatic pyruvate kinase
```

## Fed vs fasting liver
| Feature | Fed (insulin) | Fasting (glucagon) |
|---|---|---|
| Bifunctional enzyme | Dephosphorylated: **PFK-2 active** | Phosphorylated: **FBPase-2 active** |
| **F-2,6-BP** | **↑** | **↓** |
| Glycolysis | ↑ | ↓ |
| Gluconeogenesis | ↓ | ↑ |
| Pyruvate kinase | Active | **Inactive** (phosphorylated) |
| Glycogen | Synthase active | **Phosphorylase active** |

> Glucagon lowers F-2,6-BP: glycolysis off, gluconeogenesis on.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0037';
UPDATE questions SET difficulty = 'easy', why = '**Succinyl-CoA synthetase** converts **succinyl-CoA → succinate**. The energy of the thioester bond makes **GTP** (or ATP in some tissues). This is the **only substrate-level phosphorylation** in the TCA cycle.

## TCA cycle energy yield (per acetyl-CoA)
| Step | Enzyme | Product |
|---|---|---|
| Isocitrate → α-KG | **Isocitrate dehydrogenase** (**rate-limiting**) | NADH + CO₂ |
| α-KG → succinyl-CoA | **α-KG dehydrogenase** (TPP, lipoate, CoA, FAD, NAD⁺) | NADH + CO₂ |
| Succinyl-CoA → succinate | **Succinyl-CoA synthetase** | **GTP** |
| Succinate → fumarate | **Succinate dehydrogenase** (= **complex II**) | **FADH₂** |
| Malate → oxaloacetate | Malate dehydrogenase | NADH |

**Total per turn**: 3 NADH + 1 FADH₂ + 1 GTP ≈ **10 ATP**.

Glycolysis has its own two substrate-level steps: **phosphoglycerate kinase** and **pyruvate kinase**.

> The only GTP-making step in the TCA cycle: succinyl-CoA synthetase.', wrong = '{"1": "Isocitrate dehydrogenase is the rate-limiting step and yields NADH, not GTP.\n\n**Would be correct if** the question asked for the **rate-limiting enzyme** of the TCA cycle.", "2": "α-Ketoglutarate dehydrogenase makes NADH and CO₂ and needs the same cofactors as PDH.\n\n**Would be correct if** the question asked which TCA enzyme is **impaired in thiamine deficiency**.", "3": "Succinate dehydrogenase makes FADH₂ and is also complex II of the electron transport chain.\n\n**Would be correct if** the question asked for the TCA enzyme **embedded in the inner mitochondrial membrane**.", "4": "Malate dehydrogenase makes NADH and regenerates oxaloacetate.\n\n**Would be correct if** the question asked which step **regenerates oxaloacetate** to close the cycle."}', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0040';
UPDATE questions SET why = 'Acetyl-CoA combines with oxaloacetate to form **citrate**, which leaves via the **citrate transporter**. In the cytosol, **ATP-citrate lyase** splits it back to acetyl-CoA and oxaloacetate.

```flow
Mitochondria: pyruvate → acetyl-CoA + OAA → citrate
→ citrate transporter → cytosol
→ ATP-citrate lyase → acetyl-CoA + OAA
→ acetyl-CoA carboxylase (biotin; + citrate, insulin) → malonyl-CoA
→ fatty acid synthase (NADPH) → palmitate (C16)
OAA → malate → (malic enzyme) → pyruvate + NADPH
```

## Fatty acid synthesis vs β-oxidation
| Feature | **Synthesis** | **β-Oxidation** |
|---|---|---|
| Location | **Cytosol** | **Mitochondria** |
| Carrier | **Citrate** shuttle | **Carnitine** shuttle |
| Rate-limiting | **Acetyl-CoA carboxylase** | **CPT-I** |
| Redox | Uses **NADPH** | Makes NADH, FADH₂ |
| Hormone | **Insulin** | Glucagon, adrenaline |
| Product / substrate | Palmitate | Acetyl-CoA |

Citrate also **activates acetyl-CoA carboxylase**, linking excess glucose to fat storage.

> Acetyl-CoA leaves mitochondria as citrate.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0051';
UPDATE questions SET why = '**Refsum disease** (autosomal recessive): deficiency of **phytanoyl-CoA hydroxylase**. **Phytanic acid**, a branched-chain fatty acid from chlorophyll in **dairy, ruminant meat and fish**, has a methyl group at the β-carbon that blocks β-oxidation. It must first lose one carbon by **α-oxidation** in peroxisomes.

```flow
Dietary phytol (dairy, beef, fish) → phytanic acid
→ α-oxidation in peroxisome (phytanoyl-CoA hydroxylase)
→ pristanic acid → then β-oxidation
Enzyme absent → phytanic acid accumulates in nerves, retina, skin
```

## Refsum disease
| Feature | Detail |
|---|---|
| **Retinitis pigmentosa** | Night blindness |
| **Peripheral neuropathy**, cerebellar ataxia | |
| **Ichthyosis** | |
| Cardiac arrhythmia, deafness, anosmia | |
| **Short 4th metatarsals** | |
| Treatment | **Diet low in phytanic acid**, plasmapheresis |

> Refsum: phytanic acid, peroxisomal α-oxidation, treat with diet.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0054';
UPDATE questions SET why = '**Familial dysbetalipoproteinaemia (type III)**: homozygous **apoE2/E2**. ApoE2 binds poorly to the **LDL receptor and LDL receptor-related protein (LRP)**, so **chylomicron remnants and IDL** (β-VLDL) are not cleared. Usually needs a second hit (obesity, diabetes, hypothyroidism).

## ApoE isoforms
| Isoform | Effect |
|---|---|
| **E2** | Poor receptor binding → **type III hyperlipoproteinaemia** |
| E3 | Commonest, normal |
| **E4** | Raised LDL; **↑ risk of late-onset Alzheimer disease** |

## Type III clues
| Feature | Detail |
|---|---|
| Cholesterol ≈ TG (both raised) | Remnants carry both |
| **Palmar crease (striate) xanthomas** | **Pathognomonic** |
| Tuberous / tuberoeruptive xanthomas | Elbows, knees |
| **Broad β band** on electrophoresis | |
| Premature coronary and peripheral vascular disease | |

Responds well to diet, statins and fibrates.

> Palmar xanthomas + cholesterol ≈ TG = apoE2/E2 (remnants accumulate).', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0056';
UPDATE questions SET why = '**Ornithine transcarbamylase (OTC) deficiency** is the **commonest urea cycle disorder** and is **X-linked** (boys severely affected). Carbamoyl phosphate cannot combine with ornithine, so it spills into the **cytosol** and drives **pyrimidine synthesis** → **orotic acid**.

```flow
NH₃ + CO₂ → (CPS-I, mitochondria) → carbamoyl phosphate
→ (OTC) + ornithine → citrulline  ✗ blocked
Carbamoyl phosphate leaks to cytosol → pyrimidine pathway → OROTIC ACID ↑
NH₃ ↑ → brain oedema, coma; hyperventilation → respiratory alkalosis
```

## Telling urea cycle defects apart
| Defect | Citrulline | Orotic acid | Other clue |
|---|---|---|---|
| **CPS-I** | Low | **Normal / low** | AR |
| **OTC** | Low | **↑↑** | **X-linked** |
| Argininosuccinate synthetase (citrullinaemia) | **↑↑** | Mild ↑ | |
| Argininosuccinate lyase | ↑ | Mild ↑ | **Argininosuccinic acid ↑**, brittle hair |
| **Arginase** | Normal | Mild ↑ | **Spastic diplegia**, mild hyperammonaemia |

**Orotic aciduria without hyperammonaemia** = UMP synthase defect (megaloblastic anaemia).

> Hyperammonaemia + low citrulline + HIGH orotic acid = OTC deficiency.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0065';
UPDATE questions SET why = '**Cystinuria** (autosomal recessive): defect of the dibasic amino acid transporter in the **proximal tubule and gut**, so **Cystine, Ornithine, Lysine and Arginine (COLA)** are lost in urine. **Cystine is poorly soluble** and forms stones; the others are harmless.

## Cystinuria
| Feature | Detail |
|---|---|
| Crystals | **Hexagonal**, flat |
| Stones | Staghorn possible, faintly radio-opaque (sulfur) |
| Screening | **Cyanide-nitroprusside** test |
| Treatment | **High fluid intake**, **urinary alkalinisation** (potassium citrate), chelators (**penicillamine**, tiopronin) |

## Do not confuse with
| Disorder | Defect | Features |
|---|---|---|
| **Cystinosis** | **Lysosomal cystine efflux** (cystinosin) | Fanconi syndrome, corneal crystals, renal failure |
| **Hartnup disease** | Neutral amino acid transporter | **Pellagra-like rash** (tryptophan lost) |

> Hexagonal crystals + COLA in urine = cystinuria.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0067';
UPDATE questions SET why = 'Creatine synthesis needs **glycine**, **arginine** (donates the amidino group) and **methionine** (as **SAM**, donates a methyl group).

```flow
Kidney: arginine + glycine → (arginine:glycine amidinotransferase) → guanidinoacetate
Liver: guanidinoacetate + SAM (from methionine) → creatine
Muscle: creatine + ATP ⇌ creatine phosphate (creatine kinase)
Creatine / creatine phosphate → spontaneous, non-enzymatic → CREATININE → urine
```

## Why creatinine reflects GFR
| Feature | Detail |
|---|---|
| Made at a near-constant rate | Proportional to **muscle mass** |
| Freely filtered | Small, not protein-bound |
| Slight tubular secretion | Overestimates GFR a little (trimethoprim, cimetidine block it) |
| Low in | Elderly, amputees, cachexia (GFR overestimated) |

## Common tripeptide confusion
**Glutathione** = **glutamate, cysteine, glycine**.

> Creatine: glycine + arginine + methionine (SAM). Glutathione: glutamate + cysteine + glycine.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0077';
UPDATE questions SET why = '**Tyrosinaemia type I** (hepatorenal): deficiency of **fumarylacetoacetate hydrolase**, the last enzyme of tyrosine breakdown. Toxic **fumarylacetoacetate** and **succinylacetone** damage liver and kidney.

```flow
Tyrosine → 4-hydroxyphenylpyruvate
→ (4-HPPD, BLOCKED BY NITISINONE) → homogentisate
→ maleylacetoacetate → fumarylacetoacetate
→ (FAH, deficient) → fumarate + acetoacetate
FAH ↓ → fumarylacetoacetate + SUCCINYLACETONE → liver failure, Fanconi syndrome, porphyria-like crises
```

## Tyrosinaemia type I
| Feature | Finding |
|---|---|
| Liver | Failure, coagulopathy, **high risk of hepatocellular carcinoma** |
| Kidney | **Fanconi syndrome**, hypophosphataemic rickets |
| Nerves | Porphyria-like crises (succinylacetone inhibits ALA dehydratase) |
| Odour | Cabbage |
| Treatment | **Nitisinone** + low tyrosine and phenylalanine diet; liver transplant if needed |

Nitisinone stops toxic products forming upstream; it is also used in **alkaptonuria**.

> Succinylacetone = tyrosinaemia I; treat with nitisinone.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0079';
UPDATE questions SET why = '**Lynch syndrome (hereditary non-polyposis colorectal cancer, HNPCC)**: autosomal dominant germline mutation in a **mismatch repair** gene (**MLH1, MSH2, MSH6, PMS2**). Errors made by DNA polymerase during replication, especially in short repeated sequences, are not corrected, causing **microsatellite instability**.

## Lynch syndrome
| Feature | Detail |
|---|---|
| Colon cancer | **Right-sided**, younger age, few polyps |
| Other cancers | **Endometrium** (commonest extracolonic), ovary, stomach, urinary tract |
| Tumour test | **Microsatellite instability**, loss of MMR protein staining |
| **Amsterdam criteria** | 3 relatives, 2 generations, 1 under 50 ("3-2-1") |

## Contrast: familial adenomatous polyposis
| Feature | **Lynch** | **FAP** |
|---|---|---|
| Gene | **MMR genes** | **APC** |
| Polyps | Few | **Hundreds to thousands** |
| Pathway | Microsatellite instability | Chromosomal instability |

> MSI + right colon + endometrial cancer in family = mismatch repair defect (Lynch).', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0082';
UPDATE questions SET why = '**Prader-Willi syndrome**: loss of **paternal** gene expression from **15q11-q13**. In this region the **maternal** genes are normally **silenced by methylation (imprinting)**, so if the paternal copy is deleted, nothing is expressed.

## Prader-Willi vs Angelman
| Feature | **Prader-Willi** | **Angelman** |
|---|---|---|
| Missing expression | **Paternal** | **Maternal** (UBE3A) |
| Causes | **Paternal deletion** (70%), **maternal UPD** (25%) | **Maternal deletion**, **paternal UPD**, UBE3A mutation |
| Features | Neonatal hypotonia, **hyperphagia, obesity**, hypogonadism, small hands/feet | **Happy puppet**: laughter, seizures, ataxia, severe ID |

Mnemonic: **P**rader-Willi = **P**aternal missing; **A**ngelman = **M**aternal missing ("Angel Mother").

**Epigenetics**: heritable changes in expression **without changes in DNA sequence** (DNA methylation, histone modification).

> Paternal 15q deletion + obesity + hypotonia = Prader-Willi (imprinting).', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0096';
UPDATE questions SET why = 'Acetylation of **lysine** residues on histone tails removes their **positive charge**, so histones bind negatively charged DNA less tightly. Chromatin relaxes into **euchromatin**, and transcription factors can reach the DNA.

## Chromatin modifications
| Change | Effect on chromatin | Transcription |
|---|---|---|
| **Histone acetylation** (HATs) | **Opens** (euchromatin) | **↑** |
| **Histone deacetylation** (HDACs) | Closes (heterochromatin) | ↓ |
| **DNA methylation** (CpG islands) | Closes | **↓** (imprinting, X inactivation, tumour suppressor silencing) |
| Histone methylation | Either, depends on site | ↑ or ↓ |

## Heterochromatin vs euchromatin
| Feature | Heterochromatin | Euchromatin |
|---|---|---|
| Appearance | Dense, dark | Light, open |
| Activity | Silent | **Active** |
| Example | **Barr body** (inactive X) | Active genes |

Mnemonic: **acetylation activates**, **methylation mutes** (DNA).

> More histone acetylation = open chromatin = more transcription.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0098';
UPDATE questions SET why = 'Both **Duchenne (DMD)** and **Becker (BMD)** muscular dystrophy are X-linked and caused by **dystrophin** gene mutations, usually **deletions**. Severity depends on the **reading frame**, not the size of the deletion.

| Feature | **Duchenne** | **Becker** |
|---|---|---|
| Mutation | **Frameshift** (or nonsense) | **In-frame** deletion |
| Dystrophin | **Absent** | **Reduced / shorter but working** |
| Onset | 2–5 years (Gowers sign) | Adolescence or later |
| Wheelchair | ~12 years | Often 30s or later |
| Death | 20s–30s (cardiorespiratory) | Middle age |

```flow
Frameshift deletion → all downstream codons wrong → early stop → no dystrophin → Duchenne
In-frame deletion (multiple of 3) → shortened but partly working dystrophin → Becker
```

**Exon-skipping drugs** (eteplirsen) try to turn a Duchenne frameshift into a Becker-like in-frame deletion.

> Duchenne = frameshift (no dystrophin). Becker = in-frame (some dystrophin).', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0099';
UPDATE questions SET why = '**Hereditary orotic aciduria**: autosomal recessive deficiency of **UMP synthase** (orotate phosphoribosyltransferase + OMP decarboxylase). Pyrimidine synthesis stops at orotic acid, so DNA synthesis fails in dividing marrow cells: **megaloblastic anaemia** that does not respond to B12 or folate.

```flow
Glutamine + CO₂ → (CPS-II, cytosol) → carbamoyl phosphate
→ ... → dihydroorotate → (DHODH) → OROTIC ACID
→ (UMP synthase) → UMP  ✗ blocked
→ orotic acid ↑ in urine, pyrimidines ↓ → megaloblastic anaemia
Uridine → UMP by salvage → bypasses the block and switches off CPS-II
```

## Orotic aciduria: two causes
| Feature | **UMP synthase deficiency** | **OTC deficiency** |
|---|---|---|
| Ammonia | **Normal** | **High** |
| Anaemia | **Megaloblastic** | No |
| Pathway | Pyrimidine synthesis | Urea cycle |
| Treatment | **Uridine** | Protein restriction, ammonia scavengers |

> Megaloblastic anaemia not fixed by B12/folate + orotic acid + normal ammonia = UMP synthase deficiency → uridine.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0100';
UPDATE questions SET options = '["It increases transferrin receptor expression on erythroblasts", "It binds iron in the plasma and carries it to the marrow", "It binds ferroportin and causes its degradation, blocking iron export from enterocytes and macrophages", "It reduces Fe³⁺ to Fe²⁺ on the duodenal brush border", "It stores iron inside cells in a soluble form"]', why = '**Hepcidin** (from the liver) is the master regulator of iron. It binds **ferroportin**, the only cellular iron exporter, causing its internalisation and degradation. Iron is then **trapped in enterocytes and macrophages**.

```flow
Inflammation → IL-6 → hepcidin ↑
→ ferroportin degraded
→ gut iron absorption ↓ + macrophage iron release ↓
→ serum iron ↓ (but ferritin normal or high) → anaemia of chronic disease
```

## Iron handling proteins
| Protein | Role |
|---|---|
| **Duodenal cytochrome b** | Reduces Fe³⁺ → Fe²⁺ |
| **DMT1** | Takes Fe²⁺ into enterocytes |
| **Ferroportin** | Exports iron from cells (blocked by hepcidin) |
| **Hephaestin**, caeruloplasmin | Oxidise Fe²⁺ → Fe³⁺ for transferrin |
| **Transferrin** | Carries iron in plasma |
| **Ferritin** | Stores iron inside cells |
| **Hepcidin** | **Lowers** iron availability |

## Iron studies
| Feature | Iron deficiency | Anaemia of chronic disease | Haemochromatosis |
|---|---|---|---|
| Ferritin | **↓** | N / **↑** | **↑↑** |
| TIBC | **↑** | **↓** | ↓ |
| Transferrin saturation | ↓ | ↓ | **↑↑** |
| Hepcidin | ↓ | **↑** | **↓** (inappropriately) |

> Hepcidin degrades ferroportin: iron trapped, serum iron falls.', wrong = '{"0": "Higher transferrin receptor expression is a response to iron deficiency, not the action of hepcidin.\n\n**Would be correct if** the question asked why **soluble transferrin receptor rises** in true iron deficiency.", "1": "Transferrin carries iron in the plasma.\n\n**Would be correct if** the question asked which protein **transports iron in blood** (measured as TIBC).", "3": "Reduction of Fe³⁺ to Fe²⁺ is done by duodenal cytochrome b, helped by vitamin C.\n\n**Would be correct if** the question asked why **vitamin C improves iron absorption**.", "4": "Ferritin stores iron inside cells; haemosiderin is the insoluble form.\n\n**Would be correct if** the question asked which protein **stores iron** and is the best single test of iron stores."}', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0108';
UPDATE questions SET wrong = '{"0": "ATP7B mutations cause Wilson disease (copper overload): liver disease, Kayser-Fleischer rings and movement disorder.\n\n**Would be correct if** a **young** patient had liver disease with **Kayser-Fleischer rings** and low caeruloplasmin.", "1": "ATP7A mutations cause Menkes disease, a copper **deficiency** in infant boys with kinky hair.\n\n**Would be correct if** an infant boy had **brittle kinky hair, seizures and hypotonia**.", "2": "Classic ferroportin disease gives high ferritin with **normal or low** transferrin saturation and iron in macrophages, unlike this picture.\n\n**Would be correct if** ferritin were high but **transferrin saturation normal**, with a dominant family pattern.", "3": "CFTR mutations cause cystic fibrosis, which can cause diabetes but not iron overload or bronze skin.\n\n**Would be correct if** he had **recurrent chest infections, pancreatic insufficiency and a high sweat chloride**."}', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0109';
UPDATE questions SET stem = 'A 17-year-old boy has tremor, drooling, clumsy speech and recent poor school performance. His ALT is raised. Slit-lamp examination shows golden-brown rings at the edge of the cornea. Serum caeruloplasmin is low and 24-hour urinary copper is high. Which process is defective?', options = '["Intestinal absorption of copper (ATP7A)", "Hepatocyte excretion of copper into bile and incorporation into caeruloplasmin (ATP7B)", "Hepcidin regulation of iron export", "Zinc uptake by enterocytes", "Selenium incorporation into glutathione peroxidase"]', why = '**Wilson disease** (hepatolenticular degeneration), autosomal recessive mutation of **ATP7B**. The liver cannot load copper onto **caeruloplasmin** or excrete it into **bile**, so copper accumulates in the **liver**, then the **brain (basal ganglia)**, **cornea** and kidney.

## Wilson disease
| Feature | Detail |
|---|---|
| Liver | Hepatitis, cirrhosis, acute liver failure (with Coombs-negative haemolysis) |
| Brain | **Tremor (wing-beating)**, dysarthria, drooling, dystonia, **psychiatric change** |
| Eye | **Kayser-Fleischer rings** (Descemet membrane), sunflower cataract |
| Kidney | Fanconi syndrome |
| Tests | **Caeruloplasmin ↓**, **urinary copper ↑**, liver copper ↑ |

**Treatment**: chelators (**penicillamine**, trientine), **zinc** (blocks gut absorption), liver transplant.

## Copper disorders compared
| Feature | **Wilson (ATP7B)** | **Menkes (ATP7A)** |
|---|---|---|
| Problem | Copper **overload** | Copper **deficiency** |
| Inheritance | AR | X-linked |
| Key features | Liver + brain + KF rings | **Kinky hair**, seizures, **lysyl oxidase ↓** (weak vessels) |

> Young + liver + movement disorder + KF rings + low caeruloplasmin = Wilson (ATP7B).', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0110';
UPDATE questions SET why = 'The **neural tube closes by day 28 after conception** (about 6 weeks after the last menstrual period), often before a woman knows she is pregnant. Folic acid must therefore be taken **before conception** and continued until **12 weeks**.

## Folic acid doses
| Group | Dose |
|---|---|
| All women planning pregnancy | **400 µg** daily |
| **High risk**: previous NTD pregnancy, either partner with NTD, **antiepileptics** (valproate, carbamazepine), diabetes, obesity (BMI ≥ 30), sickle cell, thalassaemia | **5 mg** daily |

## Folate
| Feature | Detail |
|---|---|
| Absorbed | **Jejunum** |
| Active form | **Tetrahydrofolate** (one-carbon transfer: purines, dTMP) |
| Stores | ~3 months (deficiency appears fast) |
| Deficiency | **Megaloblastic anaemia**, **neural tube defects**, raised homocysteine |
| Drug causes | **Methotrexate**, trimethoprim, **phenytoin**, valproate |

> Folate: start before conception, continue to 12 weeks; 5 mg if high risk.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0111';
UPDATE questions SET stem = 'A 3-month-old boy has seizures, hypotonia and failure to thrive. His scalp hair is sparse, steely, twisted and brittle. Angiography shows tortuous arteries. Serum copper and caeruloplasmin are very low. Which enzyme''s reduced activity explains his fragile blood vessels and hair?', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0114';
UPDATE questions SET why = '**Selenium** is incorporated as **selenocysteine** into **glutathione peroxidase**, which removes H₂O₂ and lipid peroxides, and into **iodothyronine deiodinases** (T4 → T3).

## Selenium deficiency
| Feature | Detail |
|---|---|
| **Keshan disease** | **Cardiomyopathy** (low-selenium regions of China) |
| Kashin-Beck disease | Osteoarthropathy |
| Muscle | Myalgia, weakness |
| Nails | White nail beds |
| Thyroid | Impaired T4 → T3 conversion |
| Risk | Long-term **parenteral nutrition**, severe malabsorption |

## Antioxidant enzymes and their minerals
| Enzyme | Mineral / cofactor |
|---|---|
| **Glutathione peroxidase** | **Selenium** |
| Superoxide dismutase | **Copper + zinc** (cytosol), manganese (mitochondria) |
| Catalase | **Iron** (haem) |
| Glutathione reductase | **FAD** (riboflavin), NADPH |

> Cardiomyopathy on TPN = selenium (glutathione peroxidase).', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0117';
UPDATE questions SET stem = 'A 60-year-old man has painless jaundice, pale stools, dark urine and itching. Liver tests show bilirubin 210 µmol/L (12.3 mg/dL, mostly conjugated), ALP 980 U/L, GGT 760 U/L, ALT 85 U/L. Urine urobilinogen is absent. What pattern does this show?', why = '**Cholestatic (obstructive) pattern**: **ALP and GGT** are much more raised than ALT, with **conjugated** hyperbilirubinaemia. Conjugated bilirubin cannot reach the gut, so no urobilinogen forms (**absent in urine**, **pale stools**), and water-soluble conjugated bilirubin spills into urine (**dark urine**). **Painless** jaundice in an older man suggests **carcinoma of the pancreatic head** (Courvoisier: palpable gallbladder).

## Jaundice patterns
| Feature | **Pre-hepatic** (haemolysis) | **Hepatocellular** | **Obstructive** |
|---|---|---|---|
| Bilirubin type | **Unconjugated** | Mixed | **Conjugated** |
| ALT / AST | Normal | **↑↑↑** | Mildly ↑ |
| ALP / GGT | Normal | Mildly ↑ | **↑↑↑** |
| Urine bilirubin | **Absent** (acholuric) | Present | **Present** |
| Urine urobilinogen | **↑** | ↑ or normal | **Absent** |
| Stools | Dark | Normal / pale | **Pale** |

**GGT** confirms that a raised ALP comes from the **liver** (not bone).

> ALP + GGT ≫ ALT, conjugated bilirubin, no urobilinogen = obstruction.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0121';
UPDATE questions SET why = '**Porphyria cutanea tarda (PCT)** is the **commonest porphyria**. Reduced **uroporphyrinogen decarboxylase (UROD)** activity in the liver lets **uroporphyrins** accumulate. Porphyrins in skin absorb light and generate reactive oxygen species.

## PCT
| Feature | Detail |
|---|---|
| Skin | **Blistering, fragility, erosions, milia** on hands and face; **hypertrichosis**, hyperpigmentation |
| Urine | **Tea- or cola-coloured**, uroporphyrin ↑, fluoresces |
| Triggers | **Alcohol, hepatitis C, HIV**, **iron overload** (HFE), oestrogens, smoking |
| Acute attacks | **None** |
| Treatment | **Venesection** (reduce iron), **low-dose hydroxychloroquine**, sun protection, treat hepatitis C, stop alcohol |

> Blisters on sun-exposed hands + alcohol/hep C/iron = porphyria cutanea tarda (UROD).', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0124';
UPDATE questions SET why = '**Serum lipase** (or amylase) **> 3 × the upper limit of normal** is one of the diagnostic criteria. **Lipase** is more **specific** and stays raised **longer** than amylase.

## Diagnosis of acute pancreatitis (2 of 3)
1. Typical **epigastric pain** radiating to the back
2. **Lipase or amylase > 3 × ULN**
3. Characteristic imaging (CT, MRI, ultrasound)

## Amylase vs lipase
| Feature | Amylase | **Lipase** |
|---|---|---|
| Rises | 6–12 h | 4–8 h |
| Returns to normal | **3–5 days** | **8–14 days** |
| Specificity | Lower (salivary glands, bowel perforation, ectopic pregnancy, DKA, macroamylasaemia) | **Higher** |

**Enzyme level does not predict severity**. Severity uses **Glasgow (Imrie)**, Ranson, APACHE II, CRP > 150 at 48 h.

**Causes** ("I GET SMASHED"): Idiopathic, **Gallstones**, **Ethanol**, Trauma, Steroids, Mumps, Autoimmune, Scorpion, Hypertriglyceridaemia / hypercalcaemia, ERCP, Drugs.

> Lipase > 3 × ULN is more specific; levels do not show severity.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0129';
UPDATE questions SET stem = 'A well 40-year-old woman has routine bloods. Potassium is 7.4 mmol/L and calcium is 0.6 mmol/L (2.4 mg/dL), with normal renal function. Her ECG is normal and she has no symptoms. The sample was drawn through a tight tourniquet and the lab notes no visible haemolysis. What is the most likely explanation?', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0131';
UPDATE questions SET why = '**BNP / NT-proBNP** is released by **ventricular myocytes** when they are **stretched** by volume or pressure overload. A **normal level makes heart failure unlikely** (high negative predictive value). A raised level needs **echocardiography**.

## Natriuretic peptides
| Feature | Detail |
|---|---|
| Source | **Ventricles** (BNP); atria (ANP) |
| Stimulus | **Wall stretch** |
| Actions | Natriuresis, diuresis, vasodilation, inhibits renin, aldosterone and ADH |
| Raised also in | **Renal failure**, age, AF, PE, sepsis, LVH |
| Falsely low | **Obesity**, treatment with diuretics, ACE inhibitors |
| **Sacubitril** | Inhibits neprilysin, which breaks down natriuretic peptides (BNP rises, NT-proBNP does not) |

## Other tests here
| Test | Use |
|---|---|
| Troponin | Myocardial injury (MI, myocarditis) |
| **D-dimer** | Rule out VTE in low-risk patients |

> NT-proBNP: normal level rules out heart failure; high level → echo.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0135';
UPDATE questions SET why = 'Fever, meningism and a **petechial rash** suggest **meningococcal (bacterial) meningitis**. Bacteria and neutrophils consume glucose, and inflammation breaks the blood-brain barrier, raising protein.

## CSF patterns
| CSF | Cells | Protein | Glucose (CSF:blood) |
|---|---|---|---|
| **Normal** | < 5 lymphocytes | 0.15–0.45 g/L | > 0.6 |
| **Bacterial** | **Neutrophils ↑↑** | **↑** | **↓↓** (< 0.4) |
| **Viral** | **Lymphocytes ↑** | Normal / mildly ↑ | **Normal** |
| **Tuberculous** | **Lymphocytes ↑** | **↑↑** (fibrin web) | **↓** |
| Fungal (cryptococcal) | Lymphocytes | ↑ | ↓; India ink, antigen |
| **Guillain-Barré** | **Normal** | **↑↑** | Normal |
| Idiopathic intracranial hypertension | Normal | Normal / low | Normal; **high opening pressure** |

**Do not delay antibiotics** (IV ceftriaxone) for the LP when meningococcal disease is suspected.

> Bacterial meningitis: neutrophils, high protein, low glucose.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0140';
UPDATE questions SET why = 'Collagen chains have the repeating sequence **Gly-X-Y** (X often proline, Y often hydroxyproline). In the triple helix, every third residue faces the **crowded centre**, where only **glycine** (side chain = H) fits. A bulkier amino acid kinks the helix, and because one abnormal chain spoils the whole trimer, the effect is **dominant negative**.

## Osteogenesis imperfecta
| Feature | Detail |
|---|---|
| Gene | **COL1A1 / COL1A2** (type I collagen), mostly AD |
| Bone | Multiple fractures with minimal trauma (may mimic **child abuse**) |
| Eyes | **Blue sclerae** (thin collagen shows choroid) |
| Ears | **Conductive hearing loss** (ossicles) |
| Teeth | **Dentinogenesis imperfecta** |
| Treatment | Bisphosphonates, orthopaedic care |

## Collagen synthesis steps
| Step | Where | Defect |
|---|---|---|
| Gly-X-Y chain synthesis | RER | **OI** (glycine substitution) |
| **Hydroxylation** of Pro, Lys (vitamin C) | RER | **Scurvy** |
| Glycosylation, triple helix | RER | |
| Procollagen peptidase cleavage | Outside cell | EDS (dermatosparaxis) |
| **Cross-linking** (lysyl oxidase, Cu) | Outside cell | **Menkes** |

> Glycine every third residue; substitutions break the triple helix in OI.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0141';
UPDATE questions SET why = '**Ehlers-Danlos syndrome (EDS)**: a group of disorders of **collagen synthesis or processing**. The **classical** form usually involves **type V collagen** (COL5A1/2); the **vascular** form involves **type III** collagen.

## Collagen types
| Type | Where | Disease |
|---|---|---|
| **I** | **Bone**, skin, tendon, dentine, cornea | **Osteogenesis imperfecta** |
| **II** | **Cartilage**, vitreous | Stickler, achondrogenesis |
| **III** | **Blood vessels**, skin, uterus, granulation tissue | **Vascular EDS** (arterial, bowel, uterine rupture) |
| **IV** | **Basement membrane** | **Alport**, **Goodpasture** (antibodies) |
| **V** | Skin, with type I | **Classical EDS** |

Mnemonic: "**Be So Totally Cool, Read Books**" (I bone, II cartilage, III reticular/vessels, IV basement membrane).

## Connective tissue disorders compared
| Feature | **EDS** | **Marfan** |
|---|---|---|
| Defect | Collagen | **Fibrillin-1** |
| Skin | **Hyperextensible, fragile** | Striae |
| Joints | **Hypermobile** | Hypermobile |
| Build | Normal | **Tall, long limbs** |
| Eye | — | Lens up and out |

> Stretchy fragile skin + hypermobile joints + poor scars = Ehlers-Danlos (collagen).', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0142';
UPDATE questions SET stem = 'Fetal haemoglobin (HbF, α₂γ₂) has a higher oxygen affinity than adult HbA (α₂β₂), helping the fetus take oxygen from maternal blood. What is the molecular reason?', why = '**2,3-BPG** binds in the central cavity between the two **β chains** of deoxy-HbA and stabilises the low-affinity **T (tense) state**. In γ chains, a positively charged **histidine (H143) is replaced by serine**, so **2,3-BPG binds weakly**. HbF therefore stays more in the high-affinity state: its **O₂ curve is shifted left**.

## Oxygen dissociation curve
| Shift **RIGHT** (O₂ released more easily, P50 ↑) | Shift **LEFT** (O₂ held tighter, P50 ↓) |
|---|---|
| **↑ CO₂**, ↑ H⁺ (**↓ pH**; Bohr effect) | ↓ CO₂, ↑ pH |
| **↑ 2,3-BPG** (altitude, anaemia) | ↓ 2,3-BPG (stored blood) |
| **↑ Temperature** | ↓ Temperature |
| Exercise | **HbF**, **CO**, methaemoglobin |

Mnemonic for right shift: "**CADET face Right**": CO₂, Acid, 2,3-DPG, Exercise, Temperature.

**Clinical use**: **hydroxyurea** raises HbF in **sickle cell disease**, reducing sickling.

> HbF binds 2,3-BPG poorly, so it has higher O₂ affinity (left shift).', wrong = '{"0": "Each globin chain carries one haem with one iron, whatever the chain type.\n\n**Would be correct if** the question asked how many **O₂ molecules one haemoglobin** binds (four, one per haem).", "1": "All functional haemoglobins have the proximal histidine (F8) bonding the haem iron.\n\n**Would be correct if** the question asked about the residue linking **haem iron to globin**.", "3": "HbF moves between T and R states like HbA; it is just less stabilised in the T state.\n\n**Would be correct if** the question asked about **myoglobin**, a monomer with a hyperbolic curve and no cooperativity.", "4": "CO₂ binding (carbamino groups) is not the reason for HbF''s higher O₂ affinity.\n\n**Would be correct if** the question asked how CO₂ is carried as **carbaminohaemoglobin**."}', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0144';
UPDATE questions SET why = '**Glycogen** is the animal storage polysaccharide. Its glucose units are joined by **α-1,4** bonds, with **α-1,6** branches about **every 8–10 residues** (amylopectin branches every 24–30). More branches give:
- **More non-reducing ends**, where phosphorylase and synthase work → **rapid release and storage**.
- Greater **solubility**.

## Glucose polymers
| Polymer | Bonds | Branching | Found in |
|---|---|---|---|
| **Glycogen** | α-1,4 + α-1,6 | **Highly branched** (8–10) | **Liver, muscle** |
| Amylopectin | α-1,4 + α-1,6 | Less (24–30) | Plant starch (~80%) |
| Amylose | α-1,4 only | None (helix) | Plant starch (~20%) |
| **Cellulose** | **β-1,4** | None | Plant cell walls (fibre) |

## Glycogen stores
| Feature | Liver | Muscle |
|---|---|---|
| Amount | ~100 g | ~400 g (total) |
| Role | **Blood glucose** | Muscle''s own fuel |
| Glucose-6-phosphatase | **Yes** | **No** |

> Glycogen: α-1,4 chains, α-1,6 branches every 8–10 residues.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0146';
UPDATE questions SET why = '**Alkaline phosphatase** exists as **isoenzymes** from bone, liver, intestine and placenta. A normal **GGT** shows the ALP is **not from the liver**. In a teenager in a **growth spurt**, active **osteoblasts** release bone ALP: this is **physiological**.

## Is a raised ALP from bone or liver?
| Feature | Bone source | Liver source |
|---|---|---|
| **GGT** | **Normal** | **Raised** |
| 5''-Nucleotidase | Normal | Raised |
| Examples | **Growth**, **Paget disease**, **osteomalacia/rickets**, bone metastases, healing fracture, hyperparathyroidism | Cholestasis, liver metastases, PBC, PSC |

## ALP isoenzymes
| Source | Raised in |
|---|---|
| **Bone** | Growth, Paget, osteomalacia, metastases |
| **Liver** | Cholestasis |
| **Placenta** | **Third trimester** of pregnancy; Regan isoenzyme in some cancers |
| Intestine | After fatty meals (blood groups O and B) |

ALP is **normal** in **myeloma** (osteoclasts active, osteoblasts suppressed) and in **osteoporosis**.

> Raised ALP + normal GGT in a growing teenager = bone ALP, normal.', updated_at = unixepoch() * 1000 WHERE id = 'BCH-0159';
UPDATE questions SET options = '["Ask the son to interpret, as he is willing and available", "Proceed with gestures and a physical examination only", "Arrange an adult interpreter, such as a trained interpreter or a Pashto-speaking female member of staff, rather than the child", "Postpone indefinitely until she learns Urdu", "Ask another patient in the waiting room to translate"]', why = 'Using a **child as an interpreter** is poor practice: it burdens the child, risks **inaccurate translation** of clinical terms, and breaches the patient''s **privacy and dignity**, especially for sensitive or gynaecological matters. It may also cause the patient to **withhold information**. A **trained interpreter**, ideally of the patient''s own gender for intimate topics, or a Pashto-speaking female member of staff, or a **telephone interpreting service**, should be used.

## Good practice with an interpreter
| Point | Detail |
|---|---|
| Speak to the **patient**, not the interpreter | Maintain eye contact with her |
| Short, plain sentences | Avoid jargon, idiom and double questions |
| Ask for **everything** to be translated | Not summarised or filtered |
| **Check understanding** | Teach-back: ask her to explain the plan |
| Confidentiality | Remind the interpreter of their duty |
| Allow extra time | Consultations take longer |

## Culturally sensitive care
Respect for **gender preferences** in examination, modesty, family roles in decision-making (while the patient''s own consent governs), religious practices such as **fasting** and medication timing, and **health beliefs** about illness causation. Avoid assumptions: ask.

> Never use a child as an interpreter; use a trained interpreter.', wrong = '{"0": "Willingness does not make a child an appropriate interpreter for a sensitive consultation.\n\n**Would be correct if** no interpreter were available and the matter were an **immediate emergency**, where any means of communication is used temporarily and documented.", "1": "Gestures cannot support history-taking or valid consent, and examination without explanation is unacceptable.\n\n**Would be correct if** the patient were **unconscious** and emergency treatment were needed.", "3": "Indefinite delay denies care and is not a reasonable expectation.\n\n**Would be correct if** a **non-urgent** appointment were rescheduled by a short interval to secure an interpreter.", "4": "Another patient has no duty of confidentiality and no training.\n\n**Would be correct if** that person were a **member of staff** who speaks Pashto and is bound by confidentiality, and the woman agreed; a fellow patient is never appropriate."}', updated_at = unixepoch() * 1000 WHERE id = 'BEH-0015';
UPDATE questions SET options = '["Major depressive disorder", "Generalised anxiety disorder", "Adjustment disorder", "Burnout", "Normal fatigue requiring no action"]', updated_at = unixepoch() * 1000 WHERE id = 'BEH-0016';
UPDATE questions SET why = 'The features described are **red flags for physical abuse**: an **inconsistent or changing history**, **delayed presentation**, an injury **not consistent with the stated mechanism or developmental stage**, and **bruises of different ages** in sites unusual for accidental injury.

## The clinician''s duty
| Step | Detail |
|---|---|
| **Treat the child** | Medical needs first |
| **Document** | Verbatim history, body map, measurements, photographs where protocol allows |
| **Examine fully** | Including growth, development, neglect signs, other injuries |
| **Investigate** | Skeletal survey in young children, clotting screen, imaging for head injury as indicated |
| **Refer** | To the hospital **child protection** team and the provincial child protection agency (in Punjab the Child Protection and Welfare Bureau, helpline 1121) |
| **Share information** | With relevant agencies; **safeguarding overrides confidentiality** |
| **Communicate honestly** | Explain to parents that further assessment is needed, without accusation |
| **Consider siblings** | They may also be at risk |

The clinician''s role is to **recognise and refer**, not to investigate or determine culpability.

## Other forms of abuse
Neglect (commonest), emotional abuse, sexual abuse, fabricated or induced illness. Similar principles apply to **vulnerable adults** and to **domestic violence**, where routine enquiry should be made privately and never in the presence of the suspected perpetrator.

> Suspected child abuse: treat, document, refer through safeguarding procedures.', updated_at = unixepoch() * 1000 WHERE id = 'BEH-0066';
UPDATE questions SET why = 'Most complaints are driven by **poor communication, feeling dismissed and lack of an apology**, rather than by clinical error. The effective response is **LEARN**: **Listen**, **Empathise**, **Apologise**, **Resolve** (say what will be done), and **Notify** him of the formal route if he wishes to pursue it.

## Elements of a good response
| Element | Detail |
|---|---|
| **Listen without interrupting** | In a private place, sitting down |
| **Acknowledge** | Name the specific failing: "You are right that a three-hour wait is not acceptable" |
| **Apologise** | A genuine apology is not an admission of legal liability |
| **Explain** | Without excuses; explanation comes after acknowledgement |
| **Act** | What will change, and by whom |
| **Signpost** | The hospital complaints office or medical superintendent, and the provincial healthcare commission |
| **Document and feed back** | Use it to improve the service |

A sincere apology **reduces** the likelihood of formal complaint and litigation. Defensiveness, excuses and blame-shifting escalate complaints.

> Listen, acknowledge, apologise, act, and signpost the formal route.', updated_at = unixepoch() * 1000 WHERE id = 'BEH-0071';
UPDATE questions SET difficulty = 'easy', why = '**Opioid substitution (agonist) therapy** with **methadone** (full agonist) or **buprenorphine** (partial agonist) is the best-evidenced treatment for opioid dependence: it reduces illicit heroin use, injecting, **HIV and hepatitis C transmission**, crime and **overall mortality**, and retains people in care. **Detoxification alone** has high relapse rates and raises **overdose risk** through lost tolerance.

## Components of care
| Element | Detail |
|---|---|
| **Agonist therapy** | Methadone or buprenorphine, adequate dose, supervised initially |
| **Psychosocial support** | Contingency management, counselling, keyworking |
| **Harm reduction** | **Needle and syringe programmes**, **take-home naloxone**, wound care, safer injecting advice |
| **Infection care** | Testing and treatment for **HIV, hepatitis B and C**, hepatitis B vaccination, TB screening |
| **Relapse prevention** | **Naltrexone** for motivated abstinent patients |
| Social | Housing, employment, family, legal support |

## Key risks
**Overdose** after release from prison or after detoxification (lost tolerance); respiratory depression with concurrent **benzodiazepines or alcohol**; QT prolongation with high-dose methadone. In Pakistan substitution therapy is available only through a few programmes, so check what exists locally; the evidence is the same.

Dependence is a **chronic relapsing condition**: relapse is treated as part of the course, not as failure.

> Opioid dependence: substitution therapy with psychosocial support and harm reduction.', updated_at = unixepoch() * 1000 WHERE id = 'BEH-0076';
UPDATE questions SET why = 'Build a 2 × 2 table for 10,000 people with **100 diseased** and **9,900 healthy**:

| Test result | Disease + | Disease − | Total |
|---|---|---|---|
| **Test +** | 90 (true positive) | **990** (false positive) | 1,080 |
| **Test −** | 10 | 8,910 | 8,920 |
| Total | 100 | 9,900 | 10,000 |

**PPV = 90 / 1,080 ≈ 8.3%**, so more than nine in ten positives are **false positives**. **NPV = 8,910 / 8,920 ≈ 99.9%**.

## Key properties
| Measure | Formula | Depends on prevalence? |
|---|---|---|
| **Sensitivity** | TP / (TP + FN) | **No** |
| **Specificity** | TN / (TN + FP) | **No** |
| **PPV** | TP / (TP + FP) | **Yes**, rises with prevalence |
| **NPV** | TN / (TN + FN) | **Yes**, falls with prevalence |
| Likelihood ratio + | sensitivity / (1 − specificity) | No |

This is why screening a **low-prevalence** population generates many false positives, with consequent anxiety, cost and harm from further investigation, and why tests perform better in **higher-risk** groups.

> At low prevalence, even a good test has a low positive predictive value.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0003';
UPDATE questions SET difficulty = 'easy', why = 'Pakistan''s **EPI** schedule gives, at **6, 10 and 14 weeks**, the **pentavalent** vaccine (**DTP + hepatitis B + Hib**), **OPV**, and **pneumococcal conjugate (PCV)**, with **rotavirus** at 6 and 10 weeks. **IPV** is given at 14 weeks (IPV-1) and again at 9 months (IPV-2).

## Outline of the EPI schedule (Pakistan, as of 2025)
| Age | Vaccines |
|---|---|
| **Birth** | **BCG**, **OPV-0**, **hepatitis B birth dose** |
| **6 weeks** | Pentavalent-1, OPV-1, PCV-1, **rotavirus-1** |
| **10 weeks** | Pentavalent-2, OPV-2, PCV-2, rotavirus-2 |
| **14 weeks** | Pentavalent-3, OPV-3, PCV-3, **IPV-1** |
| **9 months** | **Measles-rubella 1**, **typhoid conjugate**, **IPV-2** |
| **15 months** | Measles-rubella 2 |
| Girls, 9 years | **HPV** (introduced in 2025) |
| Pregnancy | **Tetanus-diphtheria** doses to prevent neonatal tetanus |

## Principles
- **Cold chain**: 2 to 8 °C for most vaccines; **vaccine vial monitors** indicate heat exposure
- **Missed doses**: continue the schedule, do not restart
- **Minor illness** is not a contraindication; **live vaccines** are avoided in immunosuppression and pregnancy
- **Herd immunity** protects those who cannot be vaccinated, requiring high coverage (about 95% for measles)
- **AEFI** (adverse events following immunisation) must be reported and investigated

> At 6 weeks: pentavalent, OPV, PCV and rotavirus.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0011';
UPDATE questions SET difficulty = 'easy', why = '**Immediate notification** of a suspected case of an epidemic-prone disease allows the health authority to investigate, confirm, trace the source, treat contacts, and prevent further cases. Waiting for culture confirmation loses critical days. In Pakistan the report goes at once to the district health office through the **Integrated Disease Surveillance and Response (IDSR)** system.

## Surveillance
| Type | Description |
|---|---|
| **Passive** | Routine reporting by clinicians and facilities |
| **Active** | Health workers seek cases out, as in **polio AFP surveillance** |
| **Sentinel** | Selected sites report in detail, for example influenza |
| **Syndromic** | Based on clinical syndromes for rapid signal detection |
| **Laboratory-based** | Confirmed isolates and resistance |

## Notifiable conditions (varies by jurisdiction)
Cholera, plague, yellow fever (the classic International Health Regulations trio), **polio and AFP**, **measles**, **diphtheria**, **neonatal tetanus**, **dengue**, **CCHF**, **rabies**, **tuberculosis**, HIV, viral haemorrhagic fevers, meningococcal disease, and any unusual cluster or event of international concern.

## Cholera control during an outbreak
**Rapid rehydration** (ORS, IV Ringer lactate) in treatment centres, **safe water and sanitation**, hygiene promotion, **oral cholera vaccine** campaigns, antibiotics for severe cases, and prompt reporting under the **International Health Regulations**.

> Notify suspected epidemic-prone disease immediately: do not wait for confirmation.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0015';
UPDATE questions SET why = '**Integration of mental health into primary care**, with training, supervision and a referral pathway, is the recommended strategy where specialists are scarce. **Task sharing** allows trained non-specialist health workers to deliver effective interventions for **depression, anxiety, alcohol use and epilepsy**, with specialists providing supervision and managing complex cases.

## Key points
| Element | Detail |
|---|---|
| **Treatment gap** | A large majority of people with mental disorders in low-resource settings receive no treatment |
| **mhGAP** | WHO intervention guide for non-specialists |
| **Burden** | Depression is a leading cause of **years lived with disability**; mental disorders carry high mortality from suicide and physical comorbidity |
| **Community care** | Preferred over long-stay institutions, which are costly and associated with abuse and stigma |
| **Stigma** | A major barrier; addressed through education, contact-based interventions and involving people with lived experience |
| **Suicide prevention** | Means restriction (**pesticides**, medication pack sizes), responsible media reporting, crisis support, treating depression |
| Essential medicines | A short list (an antidepressant, an antipsychotic, an anticonvulsant, lithium) available at primary level |

Measuring burden uses **DALYs** (years of life lost plus years lived with disability), which reveals the weight of non-fatal conditions such as depression that mortality statistics miss.

Pakistan has its own evidence: the **Thinking Healthy Programme**, cognitive behavioural therapy for perinatal depression delivered by **Lady Health Workers**, halved depression rates in a rural trial.

> Integrate mental health into primary care with training, supervision and referral.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0020';
UPDATE questions SET why = '## The arithmetic

| Exposure | Disease | No disease | Total | Incidence |
|---|---|---|---|---|
| Smokers | 240 | 960 | 1,200 | 240/1,200 = 0.20 |
| Non-smokers | 60 | 1,140 | 1,200 | 60/1,200 = 0.05 |

**Relative risk** = 0.20 / 0.05 = **4**

**Attributable risk** (risk difference) = 0.20 - 0.05 = 0.15, i.e. 15 excess cases per 100 smokers over ten years.

**Attributable risk per cent** among the exposed = (RR - 1)/RR x 100 = (4-1)/4 x 100 = **75%**, which is the same as 0.15/0.20 x 100.

## What each number answers

| Measure | Question it answers |
|---|---|
| Relative risk 4 | smokers are four times as likely to get the disease: **strength of association** |
| Attributable risk 0.15 | 15 extra cases per 100 exposed: **public health impact in the exposed** |
| Attributable risk per cent 75% | three-quarters of the disease in smokers is due to smoking: **share preventable by removing exposure in the exposed** |
| Population attributable risk | excess in the whole population, which also depends on how common smoking is |

```flow
RR tells you how strong the link is
-> AR tells you how much disease it adds
-> AR% tells you how much you could prevent in the exposed
-> PAR% tells you how much you could prevent in the whole population
```

> Key point: a large relative risk with a rare exposure may matter little to the population, while a modest relative risk with a very common exposure matters enormously. That is why population attributable risk, which weights by exposure prevalence, drives policy.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0041';
UPDATE questions SET difficulty = 'moderate', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0042';
UPDATE questions SET why = '## Which properties depend on prevalence

| Property | Depends on prevalence? |
|---|---|
| Sensitivity | no: it is measured within the diseased |
| Specificity | no: it is measured within the non-diseased |
| Positive predictive value | **yes: falls as prevalence falls** |
| Negative predictive value | yes: rises as prevalence falls |

## The numbers, per 10,000 screened

At 5% prevalence: 500 diseased, 9,500 well.

| Test result | Disease | No disease |
|---|---|---|
| Test + | 450 | 950 |
| Test - | 50 | 8,550 |

PPV = 450 / 1,400 = **32%**

At 0.5% prevalence: 50 diseased, 9,950 well.

| Test result | Disease | No disease |
|---|---|---|
| Test + | 45 | 995 |
| Test - | 5 | 8,955 |

PPV = 45 / 1,040 = **4.3%**

```flow
Prevalence falls tenfold
-> true positives fall tenfold
-> false positives barely change (they come from the well, who now dominate)
-> PPV collapses
```

> Key point: in a low-prevalence population almost every positive is a false positive. This is why screening is targeted at higher-risk groups, and why a positive screen is followed by a confirmatory test rather than acted on directly.

## The harms that follow a low PPV

| Harm |
|---|
| Anxiety in people who are well |
| Cost and risk of confirmatory investigation |
| Overdiagnosis of disease that would never have caused harm |
| Loss of confidence in the programme |

This is the arithmetic behind the WHO screening criteria requiring that the condition be sufficiently frequent and that facilities for diagnosis and treatment be available before a programme begins.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0043';
UPDATE questions SET why = '## The three criteria for a confounder

A variable confounds an exposure-outcome relationship when all three hold:

| Criterion | Smoking here |
|---|---|
| Associated with the exposure | smokers drink more coffee |
| An independent cause of the outcome | smoking causes lung cancer regardless of coffee |
| Not an intermediate step between exposure and outcome | coffee does not cause lung cancer **by** causing smoking |

```flow
        smoking
       /       \
      v         v
  coffee ---?--- lung cancer
  (the apparent link is borrowed from smoking)
```

Because smoking causes both the appearance of exposure and the outcome, it creates a spurious association that vanishes on adjustment. That disappearance is the signature of confounding.

> Key point: the third criterion is what separates a confounder from a mediator. Adjusting for a mediator removes a real causal pathway and understates the true effect; adjusting for a confounder removes a false one and reveals the truth. You must know the causal structure to tell them apart, which is why a directed acyclic graph is drawn before choosing what to adjust for.

## How to deal with confounding

| Stage | Method |
|---|---|
| Design | randomisation, restriction, matching |
| Analysis | stratification, standardisation, multivariable regression, propensity scores |

Randomisation is uniquely powerful because it balances **unmeasured** confounders too, which no analytical method can do.

## Confounding versus effect modification

| Feature | Confounding | Effect modification |
|---|---|---|
| Nature | a nuisance to be removed | a real finding to be reported |
| Sign | adjusted estimate differs from crude | stratum-specific estimates differ from each other |
| Action | adjust and report the adjusted figure | report each stratum separately |', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0044';
UPDATE questions SET why = '## The food-specific attack rate table

| Outcome | Ate korma | Did not eat korma |
|---|---|---|
| Ill | 160 | 20 |
| Well | 40 | 80 |
| Total | 200 | 100 |
| Attack rate | 160/200 = **80%** | 20/100 = **20%** |

Relative risk = 0.80 / 0.20 = **4**

The overall attack rate, 180/300 = 60%, is a distractor: the question asks for the attack rate among korma eaters.

## How an outbreak investigation uses this

```flow
List every dish
-> compute attack rate in those who ate it
-> compute attack rate in those who did not
-> the implicated food has HIGH AR in eaters, LOW AR in non-eaters
-> and the largest difference between the two
```

A food is incriminated by the **combination** of a high attack rate in those who ate it and a low rate in those who did not. A dish everyone ate cannot be distinguished; a dish with a high rate in eaters but an equally high rate in non-eaters is not the vehicle.

> Key point: the 20% attack rate among non-eaters is not noise to be dismissed. It may reflect cross-contamination, a second vehicle, person-to-person spread, or misreporting of what was eaten.

## Fitting the incubation period to the agent

| Agent | Onset after ingestion | Clinical picture |
|---|---|---|
| *Staphylococcus aureus* toxin | 1-6 hours | vomiting predominant, no fever |
| *Bacillus cereus*, emetic toxin | 1-6 hours | vomiting, rice |
| *Clostridium perfringens* | 8-16 hours | cramps, diarrhoea, little vomiting |
| Salmonella | 12-48 hours | fever, diarrhoea |
| Norovirus | 12-48 hours | vomiting and diarrhoea |

Onset within six hours with vomiting points to a **preformed toxin**, most often staphylococcal, from food handled by a carrier and then held warm, which fits a wedding buffet exactly.

## The steps of an outbreak investigation

| Step |
|---|
| Confirm the outbreak and the diagnosis |
| Define a case and count cases |
| Describe by time, place and person (epidemic curve) |
| Generate hypotheses |
| Test them with an analytical study |
| Implement control measures |
| Communicate and write up |', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0045';
UPDATE questions SET why = '## Failing to reject is not proving

A hypothesis test can reject the null hypothesis or fail to reject it. It can never prove it. A non-significant result is compatible with:

| Possibility |
|---|
| There really is no difference |
| There is a difference but the study was too small to detect it |
| There is a difference but measurement was too imprecise |
| Chance |

```flow
p = 0.28
-> fail to reject H0
-> "no evidence of a difference"
-> NOT "evidence of no difference"
```

> Key point: "no evidence of a difference" and "evidence of no difference" are different statements. Only a study designed as an equivalence or non-inferiority trial, with a pre-specified margin, can support the second.

## The confidence interval tells you what the p value hides

Suppose the 95% confidence interval for the difference were -2.5 to +8.5 mmHg. That interval includes 8.5 mmHg, a difference most clinicians would consider worth having. The data are therefore compatible with an important difference, and the honest conclusion is that the trial was inconclusive.

| Interval for the difference | Interpretation |
|---|---|
| -1 to +1 mmHg | genuinely equivalent, narrow and centred on zero |
| -2.5 to +8.5 mmHg | inconclusive: an important difference is not excluded |
| +1 to +12 mmHg | significant and possibly important |

This is why journals require confidence intervals and not p values alone.

## Errors and power

| Decision | H0 true | H0 false |
|---|---|---|
| Reject H0 | type I error (alpha) | correct |
| Fail to reject | correct | type II error (beta) |

Power = 1 - beta, conventionally set at 80% or 90%. An underpowered trial has a high type II error rate, which is precisely the situation that produces a misleading claim of equivalence.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0048';
UPDATE questions SET why = '## Reading the shape first

Length of stay is bounded below at zero and has a long upper tail: a few patients stay for months. This is a classic **right-skewed (positively skewed)** distribution.

| Distribution | Centre | Spread |
|---|---|---|
| Symmetrical | mean | standard deviation |
| Skewed | **median** | **interquartile range** |
| Nominal categories | mode | - |

In a right-skewed distribution the order is: mode < median < mean, because the mean is dragged toward the tail. A mean length of stay of 9 days would describe almost nobody in this hospital, while a median of 3 days describes the typical patient.

```flow
Few extreme long stays
-> mean pulled upward
-> SD inflated
-> mean ± SD gives an impossible negative lower bound
=> use median and IQR
```

> Key point: if mean minus 2 SD gives a negative value for a quantity that cannot be negative, the distribution is skewed and the mean and SD are the wrong summary.

## Why the interquartile range and not the range

The range uses only the two most extreme observations, so it is determined entirely by the least typical patients and grows with sample size. The interquartile range, the 25th to 75th centile, describes the middle half and is unaffected by how extreme the extremes are.

| Measure of spread | Robust to outliers? | Uses all the data? |
|---|---|---|
| Range | no | no, only two points |
| Interquartile range | yes | no, but describes the middle half |
| Standard deviation | no | yes |
| Variance | no | yes |

## Standard deviation versus standard error

| Measure | Describes |
|---|---|
| Standard deviation | the spread of individuals in the sample |
| Standard error of the mean | the precision of the sample mean as an estimate; SD / square root of n |

Use SD to describe the data and SE or a confidence interval to describe the precision of an estimate. Reporting SE because it looks smaller is a common and misleading practice.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0050';
UPDATE questions SET why = '## Population strategy versus high-risk strategy

| Feature | Population strategy | High-risk strategy |
|---|---|---|
| Target | everyone | those at greatest individual risk |
| Method | shift the whole distribution of risk | find and treat individuals |
| Benefit per person | small | large |
| Total benefit | **large**, because the many at modest risk generate most cases | smaller, because high-risk individuals are few |
| Cost | low per person, needs policy | high per person, needs services |
| Motivation | weak for the individual | strong for the individual |

This is Rose''s prevention paradox: **a measure that brings large benefit to the population offers little to each participating individual**, which is why population measures must be structural rather than reliant on persuasion.

```flow
Most cases of diabetes arise in the large group at MODEST risk
-> not in the small group at very high risk
=> shifting the whole distribution prevents more cases
   than treating the tail
```

## What a population strategy for diabetes looks like

| Measure | Mechanism |
|---|---|
| Taxation of sugar-sweetened beverages | price reduces consumption |
| Front-of-pack labelling | informs choice, shifts reformulation |
| Safe walking and cycling space, public transport | raises habitual activity |
| School and workplace food standards | changes the default |
| Restriction of marketing to children | reduces demand formation |

These are WHO''s "best buys" for non-communicable disease, chosen because they are cheap, population-wide and do not depend on access to a doctor.

> Key point: the two strategies are complementary, not alternatives. A district needs both the population measures that reduce incidence and the services that detect and treat the cases that still occur. The question asks specifically for the population strategy.

## Why diabetes matters so much in Pakistan

South Asians develop insulin resistance at a lower body mass index and with a more central fat distribution than Europeans, which is why the overweight and obesity cut-offs are lowered for Asian populations and why prevalence has risen so steeply with urbanisation.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0057';
UPDATE questions SET why = '## Why helmets

Head injury is the mechanism of death in the majority of motorcycle fatalities. A standard helmet absorbs and distributes impact energy, and the evidence from multiple settings is consistent:

| Outcome | Reduction with helmet use |
|---|---|
| Death | about 40% |
| Head injury | about 70% |

```flow
Crash occurs
-> head strikes road or vehicle
-> helmet absorbs and spreads impact energy
-> skull fracture and diffuse axonal injury reduced
-> survival
```

The qualification is **enforced** and **universal**. A law covering only the rider leaves the pillion passenger unprotected, which in Pakistan often means a woman or a child. Helmets must also be standard-certified and correctly fastened; an unfastened helmet leaves the head at impact.

> Key point: helmets are secondary injury prevention. They do not prevent the crash; they reduce the harm when a crash happens. Both halves of the Haddon matrix are needed.

## The Haddon matrix applied to motorcycle injury

| Feature | Human | Vehicle | Environment |
|---|---|---|---|
| Pre-crash | licensing, no alcohol, training, speed choice | brakes, lights, tyres | road design, lane separation, lighting, speed limits |
| Crash | helmet use, protective clothing | crash-protective design | forgiving roadside, barriers |
| Post-crash | first aid knowledge | fuel system integrity | ambulance response, trauma centre, rehabilitation |

The matrix is useful precisely because it stops planners fixating on driver behaviour, which is the hardest thing to change and the least reliable to sustain.

## WHO''s priority road safety risk factors

| Factor |
|---|
| Speed |
| Drink driving |
| Non-use of helmets |
| Non-use of seat belts |
| Non-use of child restraints |

Speed management is the measure with the broadest effect across all road users, because kinetic energy rises with the square of speed, but among motorcyclists specifically the helmet is the intervention with the clearest, largest and best-documented effect.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0060';
UPDATE questions SET why = '## The 4 kHz notch

Noise-induced hearing loss characteristically produces a dip centred on **4,000 Hz**, with partial recovery at 8,000 Hz, giving the notched audiogram.

| Why 4 kHz | Mechanism |
|---|---|
| Resonance of the external auditory canal amplifies sound around 3-4 kHz | greater energy delivered |
| The corresponding region of the basal cochlea is relatively poorly vascularised | more vulnerable |
| Outer hair cells there are damaged first | high-frequency loss |

Because speech energy is concentrated below 4 kHz, the worker does not notice early loss. By the time conversation becomes difficult, the damage is permanent: outer hair cells do not regenerate.

```flow
95 dB(A) for 8 hours daily
-> temporary threshold shift (recovers overnight at first)
-> repeated exposure
-> permanent threshold shift
-> 4 kHz notch
-> spreads to speech frequencies
```

## The hierarchy of control

| Rank | Control | Example in a weaving shed |
|---|---|---|
| 1 | Elimination or substitution | quieter loom technology |
| 2 | **Engineering** | enclosure, damping, vibration isolation, maintenance, barriers |
| 3 | Administrative | limiting exposure time, rotation, restricting access |
| 4 | Personal protective equipment | earplugs, earmuffs |

Engineering control protects every worker all the time without depending on anyone''s compliance. Personal protection is last because it must be correctly fitted, consistently worn and maintained, and its real-world attenuation is far below its laboratory rating.

> Key point: the permissible exposure is 85 dB(A) over eight hours, and because the scale is logarithmic each 3 dB rise halves the permitted time. 95 dB(A) therefore permits only about 45 to 50 minutes, so an eight-hour shift exceeds the limit about tenfold.

| Level dB(A) | Permitted duration (3 dB exchange rate) |
|---|---|
| 85 | 8 hours |
| 88 | 4 hours |
| 91 | 2 hours |
| 94 | 1 hour |
| 97 | 30 minutes |

## Prevention programme components

- Noise survey and mapping
- Engineering control, then administrative, then PPE
- Pre-placement and periodic audiometry
- Worker education on the irreversibility of the loss
- Removal from exposure if progressive loss is documented', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0066';
UPDATE questions SET why = '## Two kinds of radiation effect

| Feature | Deterministic | Stochastic |
|---|---|---|
| Examples | skin erythema, cataract, acute radiation syndrome, sterility | **cancer, heritable mutation** |
| Threshold | yes, a clear one | assumed **none** |
| Dose affects | severity | **probability** |
| Underlying event | cell killing in large numbers | a single mutagenic event in one cell |

Radiation protection against stochastic effects is built on the **linear no-threshold** model: the probability of cancer is taken to rise linearly with dose, with no dose so small that it carries zero risk. The consequence is that every dose must be justified, because there is no "free" exposure.

```flow
Linear no-threshold assumption
-> no safe dose
=> three principles of radiation protection:
   1. JUSTIFICATION: the examination must do more good than harm
   2. OPTIMISATION: ALARA, as low as reasonably achievable
   3. DOSE LIMITATION: statutory limits for workers and public
```

| Limit | Occupational | Public |
|---|---|---|
| Effective dose | 20 mSv/year averaged over 5 years, max 50 in any year | 1 mSv/year |
| Lens of the eye | 20 mSv/year | 15 mSv/year |
| Skin, hands and feet | 500 mSv/year | 50 mSv/year |

Note that dose **limits do not apply to patients**, because the examination is for their own benefit; patients are protected by justification and optimisation instead. This is a point routinely misunderstood.

> Key point: the linear no-threshold model is deliberately conservative. The evidence at very low doses is genuinely uncertain, and the model may overstate risk, but for a protection framework it is prudent to assume no threshold rather than to assume one that may not exist.

## Practical protection

| Principle | Application |
|---|---|
| Time | minimise fluoroscopy screening time |
| Distance | inverse square law: doubling distance quarters dose |
| Shielding | lead aprons, thyroid shields, lead glass, structural shielding |
| Collimation | irradiate only the region of interest |
| Technique | correct exposure factors, avoid repeats, use digital dose-reduction |
| Monitoring | film badge or TLD for every exposed worker |

## Typical effective doses, for perspective

| Examination | Approximate effective dose |
|---|---|
| Chest radiograph | 0.02 mSv |
| Abdominal radiograph | 0.7 mSv |
| CT head | 2 mSv |
| CT abdomen and pelvis | 10 mSv |
| Natural background, per year | 2-3 mSv |', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0070';
UPDATE questions SET why = '## Why cost per DALY averted

Priority setting needs a common currency that combines **how much health is gained** with **how much it costs**. The disability-adjusted life year provides the first half.

DALY = years of life lost (YLL) + years lived with disability (YLD)

| Component | Captures |
|---|---|
| YLL | premature mortality: years lost against a reference life expectancy |
| YLD | morbidity: years lived with a condition, weighted by its disability weight |

So one DALY is one lost year of healthy life. An intervention''s cost-effectiveness is its cost divided by the DALYs it averts.

```flow
Many competing needs, one budget
-> estimate burden in DALYs for each condition
-> estimate cost per DALY averted for each intervention
-> rank, then adjust for EQUITY, FEASIBILITY, acceptability, political reality
-> allocate
```

| Rough cost-effectiveness band | Interpretation |
|---|---|
| Below 1x GDP per capita per DALY averted | highly cost-effective |
| 1-3x GDP per capita | cost-effective |
| Above 3x GDP per capita | not cost-effective by convention |

These GDP-per-capita bands are an older WHO-CHOICE convention; in 2016 WHO authors advised against using them as a decision rule.

> Key point: cost-effectiveness ranks interventions, it does not decide. A highly cost-effective intervention that reaches only the already-advantaged may be rejected on equity grounds, and one that cannot be delivered with the available staff is irrelevant however good its ratio. The judgement is informed by the numbers, not replaced by them.

## Why DALYs rather than deaths

A measure based on deaths alone would value nothing done for blindness, depression, epilepsy, musculoskeletal pain or disability, which together account for a large and growing share of the burden. Counting years lived with disability is what brings those into view, and it is why the Global Burden of Disease work changed health priorities worldwide.

## Criticisms worth knowing

| Criticism |
|---|
| Disability weights derive from preference surveys and are contested |
| Age weighting and discounting, used in the original formulation, were ethically disputed and have largely been dropped |
| It values health gain, not the fairness of its distribution |
| It handles prevention and chronic care less comfortably than acute intervention |

## The planning cycle

Situation analysis, priority setting, setting objectives, appraising options, programming and budgeting, implementation, monitoring, evaluation, and back to situation analysis. Priority setting is one step in a loop, not a single decision.', wrong = '{"1": "Community demand matters for acceptability, uptake and accountability, and ignoring it produces programmes nobody uses. But demand reflects visibility and the power of those who can make themselves heard, which systematically under-represents the poorest, the mentally ill and the very young.\n\n**Would be correct if** the question asked what must be taken into account to ensure a programme is used and politically sustainable.", "2": "Equal division is administratively simple and avoids conflict, but it is indefensible on health grounds: it treats a highly effective cheap intervention and an ineffective expensive one identically, and it entrenches historical allocations regardless of current need.\n\n**Would be correct if** the programmes had already been shown to be equally cost-effective and equally needed, when an equal split would lose no health; it is, however, how budgets are often allocated in practice.", "3": "Case fatality measures how lethal a disease is once contracted, not how much health it costs the population. A condition with 90% case fatality affecting three people a year matters far less to the district than one with 2% case fatality affecting ten thousand.\n\n**Would be correct if** the question concerned the clinical urgency of an individual case, or outbreak response to a highly lethal pathogen.", "4": "Cost per person reached ignores effectiveness entirely. Handing out a useless leaflet is extremely cheap per person reached and averts nothing. The denominator must be health gained, not people contacted.\n\n**Would be correct if** two interventions were known to be equally effective, where the cheaper per person reached would indeed be preferred."}', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0079';
UPDATE questions SET why = '## The two modes

| Feature | Passive | Active |
|---|---|---|
| Who initiates | the reporting provider | the health authority |
| Method | routine notification forms, laboratory reports | telephoning facilities, visiting, reviewing registers, searching the community |
| Cost | low | high |
| Completeness | **incomplete**, often badly so | high |
| Timeliness | variable | good |
| Sustainability | indefinite | short bursts only |
| Use | continuous routine monitoring of trends | outbreaks, eradication, new or re-emerging disease, verifying elimination |

```flow
Routine times
-> passive surveillance, cheap, good enough for trends
Outbreak, eradication endgame, or a new pathogen
-> ADD active case finding
-> house-to-house search, register review, ring investigation
```

Active surveillance is central to polio eradication: every case of acute flaccid paralysis is actively sought, investigated and stool-tested, because passive reporting alone would miss cases in exactly the under-served populations where the virus persists. It is also used to verify measles elimination and to search for cases during a cholera or dengue outbreak.

> Key point: passive surveillance under-reports, and it under-reports unevenly, worst where services are weakest. That is precisely where disease is most likely, so passive data systematically understate the burden in the places that matter most.

## Attributes of a surveillance system

| Attribute | Question |
|---|---|
| Sensitivity | what proportion of true cases are captured? |
| Specificity | what proportion of reports are true cases? |
| Timeliness | how quickly does information reach those who can act? |
| Representativeness | does it reflect the whole population? |
| Simplicity | can busy staff use it? |
| Flexibility | can it accommodate a new disease? |
| Acceptability | do providers cooperate? |
| Usefulness | does it lead to action? |

## Other forms worth distinguishing

| Form | Description |
|---|---|
| Sentinel surveillance | selected high-quality reporting sites, good for trends, not for rare events |
| Sentinel event | a single occurrence signalling a system failure, such as a maternal death |
| Syndromic surveillance | reporting by syndrome rather than diagnosis, fast, used in emergencies and after disasters |
| Laboratory-based | reporting from laboratory results, specific but misses untested cases |
| Environmental | sewage testing for poliovirus; a form of active surveillance without patients |', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0082';
UPDATE questions SET why = '## Why crude rates mislead

A crude death rate is the overall deaths divided by the total population, and it is heavily influenced by **age structure**, because the risk of death rises steeply with age. A district with many elderly people will have a high crude death rate even if its health services are excellent.

```flow
District A: many elderly
-> many deaths occur simply because of age
-> high CRUDE rate
-> but at each AGE BAND, mortality is low
-> low STANDARDISED rate
```

| Rate | What it reflects |
|---|---|
| Crude | the actual burden on services, but confounded by age structure |
| Age-specific | mortality within one age band; the raw material |
| Age-standardised | what the rate would be if both districts had the same age structure: **comparable** |

So the reversal is not a paradox but the expected finding when the two populations have very different age structures. It is confounding by age, removed by standardisation.

> Key point: use crude rates to plan services, because they describe the real workload. Use standardised rates to compare populations, because only they remove the effect of differing age structures. Reporting one when the other is needed is a common and consequential error.

## The two methods

| Method | How | Yields |
|---|---|---|
| **Direct** | apply each population''s age-specific rates to one standard population | standardised rates, directly comparable |
| **Indirect** | apply a standard set of age-specific rates to each population''s age structure | expected deaths, hence the standardised mortality ratio |

| Method | Needs |
|---|---|
| Direct | age-specific rates for each study population |
| Indirect | only total deaths and age structure; used when age-specific rates are unreliable or numbers are small |

The standardised mortality ratio is observed deaths divided by expected deaths, times 100. An SMR of 100 means mortality as expected; 130 means 30% higher than the standard population would predict.

## Other uses of the same logic

The reasoning extends beyond age: rates can be standardised for sex, social class, parity or case mix. Hospital mortality comparisons are meaningless without case-mix adjustment, for exactly the reason that district mortality comparisons are meaningless without age standardisation: a tertiary centre receiving the sickest patients will look worse on crude figures while performing better at every level of severity.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0085';
UPDATE questions SET why = '## What a confidence interval is

The interval is a statement about the **estimate**, not about individuals. The procedure that generated it has the property that 95% of intervals constructed this way, over many repetitions, would contain the true parameter. In practice it is read as the range of values for the population prevalence that the data are reasonably compatible with.

```flow
Sample of 400, p = 0.25
-> standard error = sqrt(p(1-p)/n)
 = sqrt(0.25 x 0.75 / 400) = sqrt(0.000469) = 0.0217
-> 95% CI = 0.25 ± 1.96 x 0.0217
 = 0.25 ± 0.0425
 = 21% to 29%
```

## Width depends on sample size

| n | Standard error | Approximate 95% CI around 25% |
|---|---|---|
| 100 | 4.3% | 17% to 33% |
| 400 | 2.2% | 21% to 29% |
| 1,600 | 1.1% | 23% to 27% |
| 6,400 | 0.5% | 24% to 26% |

Quadrupling the sample halves the interval width, because the standard error depends on the square root of n. This is the law of diminishing returns in survey design: precision becomes expensive.

> Key point: a confidence interval conveys more than a p value, because it shows both whether an effect is present and how large it might plausibly be. An interval that excludes the null value corresponds to p below 0.05, but the interval additionally shows whether the compatible range includes clinically important values.

## Confidence interval versus reference range

| Measure | Describes |
|---|---|
| Confidence interval | the precision of an estimate of a parameter; narrows as n rises |
| Reference range (mean ± 2 SD) | the spread of individuals; does **not** narrow as n rises |

Confusing them is a frequent error. A larger survey gives a more precise estimate of mean blood pressure, but the spread of blood pressures among individuals is a property of the population and does not shrink.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0087';
UPDATE questions SET wrong = '{"0": "Border closures and flight bans are precisely what the Regulations are designed to make unnecessary, because the fear of them is what deters countries from reporting. Measures must be proportionate, evidence based and no more restrictive than the alternatives.\n\n**Would be correct if** WHO''s temporary recommendations for that specific event advised entry screening or travel measures; even then they must be proportionate, and a blanket border closure is not what the Regulations ask for.", "1": "Waiting for confirmation and publication defeats the purpose, which is speed. The obligation is to notify on assessment, before certainty, exactly as with domestic notification of suspected cholera or measles.\n\n**Would be correct if** the event were a contained, expected local event that clearly fails the decision instrument in Annex 2, when ordinary national confirmation is enough; an event that **may** be a PHEIC is notified on assessment.", "2": "The three-disease list belongs to the pre-2005 Regulations. The 2005 version is deliberately all-hazards, covering biological, chemical and radiological events and novel pathogens not yet described.\n\n**Would be correct if** the question concerned the International Health Regulations of 1969 as amended, which were limited to cholera, plague and yellow fever.", "4": "Informing neighbours is sensible and often required bilaterally, but the formal obligation runs to WHO through the National IHR Focal Point, and WHO has an explicit verification role, including the power to act on unofficial reports.\n\n**Would be correct if** it were an informal bilateral alert about an event that does not meet the notification criteria; a possible PHEIC goes to WHO through the National IHR Focal Point."}', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0095';
UPDATE questions SET why = '## The prevention paradox applied to blood pressure

Blood pressure is continuously distributed, and cardiovascular risk rises continuously with it, with no threshold. Most strokes and infarcts therefore occur in people whose blood pressure is only moderately raised, simply because there are so many of them.

| Group | Number of people | Risk each | Total events |
|---|---|---|---|
| Severe hypertension | few | high | modest share |
| Mild to moderate elevation and high-normal | **very many** | modest | **most events** |

```flow
Shift the whole distribution down by 2-3 mmHg
-> a tiny benefit to each individual
-> but applied to tens of millions
-> thousands of strokes and infarcts prevented
-> more than treating the hypertensive tail alone
```

A 2 to 3 mmHg fall in population mean systolic pressure, achievable by salt reduction, produces a larger absolute reduction in cardiovascular events than treating everyone above 140 mmHg, and it costs a fraction as much.

## Why salt specifically

| Fact |
|---|
| WHO recommends under 5 g of salt (2 g sodium) daily |
| Actual intake in South Asia is typically 9-12 g |
| Most intake is from processed and restaurant food plus salt added in cooking, not from the table |
| A 1 g reduction in daily salt lowers systolic pressure by roughly 1-2 mmHg |
| Reduction also lowers gastric cancer risk and reduces fluid retention in heart failure and renal disease |

Reformulation works because it requires nothing of the consumer: the salt simply is not in the bread, biscuits and snacks. Gradual, staged reduction across a product category is not detected by the palate, and the taste threshold itself adjusts within weeks.

> Key point: population and high-risk strategies are complementary. The district still needs to detect and treat hypertension, because an individual with a pressure of 180/110 needs drugs, not labelling policy. The question asks which produces the greatest population benefit.

## The WHO best buys for cardiovascular disease

| Measure |
|---|
| Salt reduction: reformulation, labelling, public awareness, procurement standards |
| Tobacco control through taxation and MPOWER |
| Elimination of industrially produced trans fats |
| Drug therapy and counselling for those at high total cardiovascular risk |
| Treatment of acute myocardial infarction with aspirin |

Note the fourth: treatment is targeted by **total cardiovascular risk**, assessed with charts combining age, sex, smoking, diabetes and blood pressure, rather than by blood pressure alone. This directs scarce drugs to those who benefit most.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0096';
UPDATE questions SET why = '## Sunshine is not the same as skin exposure

Cutaneous synthesis requires UVB photons to reach **skin**. Several factors interrupt that in an urban Pakistani child:

| Factor | Effect |
|---|---|
| Clothing covering most of the body | blocks UVB |
| Indoor living, narrow streets, high-rise shade, air pollution | reduces incident UVB |
| Dark skin pigmentation | melanin absorbs UVB; several-fold longer exposure needed |
| Maternal vitamin D deficiency | low stores at birth and low breast milk content |
| Prolonged breastfeeding without supplementation | breast milk is a poor source, roughly 20-60 IU/L |
| Glass windows | glass blocks UVB entirely |

```flow
Low cutaneous synthesis + low intake
-> low 25-hydroxyvitamin D
-> reduced intestinal calcium absorption
-> compensatory secondary hyperparathyroidism
-> PTH maintains serum calcium but wastes PHOSPHATE in urine
-> low phosphate, raised alkaline phosphatase
-> failure of mineralisation at the growth plate = RICKETS
```

This explains the biochemistry precisely: calcium low-normal because parathyroid hormone defends it, phosphate low because parathyroid hormone is phosphaturic, alkaline phosphatase high because osteoblasts are working hard on unmineralised matrix.

## Clinical signs by site

| Site | Sign |
|---|---|
| Skull | craniotabes, frontal bossing, delayed fontanelle closure |
| Chest | rachitic rosary (costochondral swelling), Harrison sulcus, pigeon chest |
| Wrists and ankles | widening of the epiphyses |
| Legs | genu varum or valgum, once weight-bearing |
| Spine and pelvis | kyphoscoliosis, narrowed pelvis with later obstetric consequences |
| General | delayed walking, hypotonia, delayed dentition, hypocalcaemic seizures or tetany in infancy |

> Key point: vitamin D deficiency is common in sunny countries, and the paradox resolves once you separate sunshine from skin exposure. It is also common in women who are fully covered, so the mother and infant are frequently deficient together.

## Prevention and treatment

| Use | Dose |
|---|---|
| Prevention, breastfed infant | 400 IU daily |
| Prevention, pregnancy | 400-600 IU daily, more if deficient |
| Treatment of rickets | 2,000-6,000 IU daily for 8-12 weeks by age, or single high dose (stoss), **with adequate calcium intake** |

Calcium must be given alongside, because giving vitamin D to a child with a low calcium intake mobilises bone and can precipitate hypocalcaemia as mineralisation resumes, the "hungry bone" effect.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0101';
UPDATE questions SET why = '## Vitamin A supplementation: the model intervention

| Feature | Detail |
|---|---|
| Target | children 6-59 months, and postpartum women in some protocols |
| Dose | 100,000 IU at 6-11 months; 200,000 IU every 6 months from 12-59 months |
| Delivery | child health weeks, national immunisation days, routine EPI contacts, lady health workers |
| Effect | prevents xerophthalmia and blindness; reduces all-cause under-five mortality by roughly 12-24% where deficiency is prevalent |
| Why biannual | vitamin A is fat soluble and stored in the liver, so a large dose lasts months |

```flow
High-dose vitamin A
-> stored in hepatic stellate cells
-> released steadily as retinol bound to RBP
-> maintains epithelial integrity and immune function
-> fewer deaths from measles and diarrhoea
```

> Key point: the mortality benefit, not the eye disease alone, is what makes this one of the most cost-effective child survival interventions available. Vitamin A maintains epithelial barriers and immune function, so deficiency raises case fatality from measles and diarrhoea sharply.

## Pakistan''s nutrition interventions through the health system

| Intervention | Target |
|---|---|
| Vitamin A, biannual high dose | children 6-59 months |
| Iron and folic acid | pregnant women; adolescent girls in some programmes |
| Zinc with low-osmolarity ORS | every child with diarrhoea |
| Deworming, albendazole or mebendazole | preschool and school-age children in endemic areas |
| Therapeutic feeding (RUTF) through CMAM | severe acute malnutrition |
| Supplementary feeding | moderate acute malnutrition, pregnant and lactating women |
| Universal salt iodisation | whole population |
| Wheat flour fortification with iron and folic acid; oil and ghee with vitamins A and D | whole population |
| Infant and young child feeding counselling | mothers of children under two |

## Why the fat-soluble and water-soluble logic differs

| Vitamins | Storage | Dosing implication |
|---|---|---|
| Fat soluble: A, D, E, K | stored in liver and fat | intermittent high dose possible; overdose possible |
| Water soluble: B group, C | little storage, excreted | need regular intake; overdose rare |

This is precisely why vitamin A can be given twice a year while iron and folic acid must be taken daily or at least weekly, and it is also why vitamin A dosing must be recorded, since excess causes raised intracranial pressure, bulging fontanelle, vomiting and, in pregnancy, teratogenicity.', wrong = '{"0": "Iron is given orally for prevention of anaemia. Injectable iron is reserved for specific indications, mainly severe anaemia with intolerance of or failure to respond to oral iron, and it is unsuitable for mass programmes because of cost, the need for supervised administration and the risk of hypersensitivity.\n\n**Would be correct if** the programme described weekly iron and folic acid **tablets** for adolescent girls, which is a recognised intervention.", "1": "Protein powder distribution reflects an outdated view that protein deficiency is the central problem. The deficit in most undernourished populations is total energy plus micronutrients, and the modern therapeutic product is ready-to-use therapeutic food, which is energy dense with added micronutrients, given to the specific children who need it rather than to all households.\n\n**Would be correct if** the question described ready-to-use therapeutic food given to children with severe acute malnutrition through a CMAM programme.", "3": "Growth hormone has no role in nutritional stunting, which results from inadequate nutrition and repeated infection rather than from growth hormone deficiency. It is expensive, requires injection and would not work.\n\n**Would be correct if** the child had documented growth hormone deficiency, which is an endocrine diagnosis entirely distinct from stunting.", "4": "Intravenous micronutrients at antenatal visits would be dangerous, unaffordable and unnecessary: oral iron and folic acid are effective, cheap and safe, and intravenous access at every visit would introduce infection risk.\n\n**Would be correct if** it meant a single supervised dose of **intravenous iron** for a woman with severe iron-deficiency anaemia late in pregnancy who cannot take or absorb oral iron; this is targeted treatment, never a routine programme."}', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0105';
UPDATE questions SET why = '## The conventional treatment train

```flow
Raw surface water (turbid, with organisms)
-> SCREENING: removes debris
-> AERATION: removes taste, odour, iron, manganese, CO₂
-> COAGULATION (alum) + FLOCCULATION: fine particles clump
-> SEDIMENTATION: flocs settle out
-> FILTRATION (rapid or slow sand): removes remaining particles,
   most bacteria, cysts and helminth ova
-> DISINFECTION (chlorination): kills remaining pathogens,
   leaves a protective residual
-> storage and distribution
```

| Step | Chief function |
|---|---|
| Screening | gross debris |
| Aeration | dissolved gases, iron, manganese, taste and odour |
| Coagulation and flocculation | aggregate colloidal particles so they can settle |
| Sedimentation | removes the flocs, and with them most turbidity |
| **Filtration** | final turbidity removal; 98-99% of bacteria, plus cysts and ova which chlorine does not reliably kill |
| Disinfection | kills remaining bacteria and viruses; provides residual protection |

> Key point: disinfection cannot substitute for the earlier steps. Chlorine is consumed by organic matter, is shielded by particles, and does **not** reliably kill *Cryptosporidium* oocysts or *Giardia* cysts at usual doses. Those are removed physically, by coagulation, sedimentation and filtration. That is why the order matters: clarify first, then disinfect.

## Alum coagulation, in brief

Aluminium sulphate hydrolyses to form aluminium hydroxide floc, which neutralises the negative surface charge on colloidal clay and organic particles so they can aggregate. Optimum pH is about 6.5 to 7.5, and the dose is set by a jar test on the actual raw water, because the demand varies with turbidity and organic load.

## Slow versus rapid sand filtration

| Feature | Slow sand | Rapid sand |
|---|---|---|
| Rate | 0.1-0.4 m/h | 5-15 m/h |
| Mechanism | biological: the schmutzdecke, a living mat at the surface | mainly physical and chemical |
| Needs prior coagulation | usually no | yes |
| Bacterial removal | excellent, 99.9% | good, 99%, relies on disinfection after |
| Land required | large | small |
| Operation | simple, scraping of the top layer | backwashing, skilled operation |
| Suits | rural schemes with low turbidity and available land | urban works with variable high turbidity |

## Household and small-scale treatment

| Method | Notes |
|---|---|
| Boiling | rolling boil for 1 minute; kills all pathogens; does **not** remove turbidity, chemicals or taste |
| Chlorine tablets or solution | effective against bacteria and viruses; poor against *Cryptosporidium*; needs clear water |
| Ceramic or membrane filters | remove protozoa and bacteria |
| Solar disinfection (SODIS) | clear PET bottles in sunlight, needs low turbidity |
| Three-pot system, cloth filtration | reduces turbidity and, for cholera, substantially reduces risk |', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0109';
UPDATE questions SET wrong = '{"0": "Adequate pay is a necessary condition and underpayment certainly drives absence and informal charging, so this is not irrelevant. But evidence from many settings shows that pay rises without monitoring and support do not by themselves reduce absenteeism.\n\n**Would be correct if** the question asked which single factor most contributes to staff dissatisfaction and attrition.", "2": "Frequent transfer destroys continuity of care, prevents any relationship with the community, and removes all incentive to invest in the facility. It is also used punitively and corrosively in many systems.\n\n**Would be correct if** it were a single transfer of named staff after an inquiry found collusion in stock theft at that facility; routine three-monthly rotation is never the remedy.", "3": "Records are the instrument of accountability and also of clinical care: the stock register, the attendance roster and the patient register are how absence and leakage become visible at all. Removing them guarantees that neither can be detected.\n\n**Would be correct if** the specific registers were genuinely duplicative, where rationalising the number of forms, not abolishing records, is the answer.", "4": "Full centralisation removes the local discretion needed to respond to local circumstances, lengthens every decision, and replaces local accountability with distant procedure. Decentralisation with accountability, not centralisation, is the general direction of reform.\n\n**Would be correct if** the problem were inconsistent standards or inequitable allocation between districts, where some central standard setting and pooled procurement genuinely help."}', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0119';
UPDATE questions SET why = '## Bradford Hill''s considerations

| Consideration | Meaning |
|---|---|
| Strength | a large effect is less easily explained by bias |
| Consistency | repeated in different populations, by different investigators and methods |
| Specificity | one exposure, one outcome; weak and often absent in real causes |
| **Temporality** | the exposure precedes the outcome: the only **necessary** criterion |
| **Biological gradient (dose-response)** | risk changes progressively with the level of exposure |
| Plausibility | a credible biological mechanism |
| Coherence | fits with other knowledge of the disease |
| Experiment | removing the exposure reduces the disease |
| Analogy | similar exposures cause similar effects |

A dose-response gradient is persuasive because it is difficult for most forms of confounding or bias to produce a smooth monotonic gradient across several exposure levels, whereas a single dichotomous association is easily so produced.

```flow
Lowest intake -> baseline risk
Low -> slightly raised
Medium -> higher
High -> highest
=> a gradient, hard to explain by chance or simple bias
```

> Key point: temporality is the only criterion that must be met. All the others, including the gradient, strengthen or weaken the argument but none is sufficient alone, and Hill himself insisted they were viewpoints for judgement, not a checklist to be scored.

## Why the others in Hill''s list are weaker than they look

| Criterion | Caveat |
|---|---|
| Specificity | most real causes have many effects: smoking causes a dozen diseases |
| Plausibility | limited by what is currently known; many true causes were implausible when discovered |
| Analogy | easily abused, since almost any analogy can be constructed |
| Strength | a weak association can still be causal, as with passive smoking |

## What a p value and a large sample do and do not do

| Result | Addresses | Does not address |
|---|---|---|
| Small p value | the role of chance | bias, confounding, reverse causation |
| Large sample | random error, so narrower confidence intervals | **systematic error**: a large biased study is precisely biased |

A very large study with an unmeasured confounder produces a tight confidence interval around the wrong answer, which is more dangerous than a small study that is honestly imprecise.

## The alternative explanations to exclude first

| Explanation | Assessed by |
|---|---|
| Chance | p value, confidence interval |
| Bias | critical appraisal of design and conduct |
| Confounding | adjustment, stratification, causal diagram |
| Reverse causation | temporality, lag analysis, excluding early outcomes |

Only once these are addressed does the Hill reasoning become relevant, which is why the order matters: first ask whether the association is real, then whether it is causal.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0121';
UPDATE questions SET why = '## The scales of measurement

| Scale | Property | Examples |
|---|---|---|
| **Nominal** | named categories with no order | sex, blood group, religion, district |
| **Ordinal** | ordered categories, but the intervals are not equal | pain mild/moderate/severe, NYHA class, tumour stage, Likert scale |
| **Discrete quantitative** | counts; whole numbers only | number of admissions, parity, number of seizures |
| **Continuous quantitative** | any value within a range, limited only by measurement precision | creatinine, weight, blood pressure, temperature |

So: sex is nominal, pain severity is ordinal, number of admissions is discrete, creatinine is continuous.

```flow
Is it a number?
  No -> is there a natural order?
        No -> NOMINAL
        Yes -> ORDINAL
  Yes -> can it take any value in a range?
        No, counts only -> DISCRETE
        Yes -> CONTINUOUS
```

> Key point: the scale determines the permissible summary and the permissible test. A mean of blood groups is meaningless; a mean pain score of 2.4 on a mild/moderate/severe scale is close to meaningless, because the distance from mild to moderate is not assumed equal to the distance from moderate to severe. Ordinal data are summarised by the median and analysed by rank-based methods.

## What each scale permits

| Scale | Summary | Typical test |
|---|---|---|
| Nominal | proportions, mode | chi-squared, Fisher exact |
| Ordinal | median, range, percentiles | Mann-Whitney, Kruskal-Wallis, Spearman |
| Quantitative, normal | mean, SD | t test, ANOVA, Pearson, regression |
| Quantitative, skewed | median, IQR | non-parametric equivalents, or transform |

## Interval and ratio, the finer distinction

| Scale | Equal intervals | True zero | Example |
|---|---|---|---|
| Interval | yes | no | temperature in Celsius: 40 is not twice as hot as 20 |
| Ratio | yes | yes | weight, height, blood pressure, temperature in Kelvin |

The practical consequence is that ratios are meaningful only on a ratio scale, which is why a doubling of weight makes sense while a doubling of degrees Celsius does not.

## Why categorising a continuous variable loses information

Converting creatinine into normal or abnormal discards the magnitude, reduces statistical power, and makes the result depend on an arbitrary cut-off. It is sometimes justified for clinical decision making, but it should be done consciously and reported, not as a default.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0126';
UPDATE questions SET why = '## The calculation

| Outcome | Exposed | Unexposed | Total |
|---|---|---|---|
| Cases | 100 | 100 | 200 |
| Controls | 40 | 160 | 200 |

Odds of exposure in cases = 100/100 = 1.0
Odds of exposure in controls = 40/160 = 0.25

Odds ratio = 1.0 / 0.25 = **4**

Or by cross-products: (100 × 160) / (100 × 40) = 16,000 / 4,000 = **4**

## Why relative risk is not calculable

Relative risk requires the **incidence** in the exposed and in the unexposed. In a case-control study the investigator chooses how many cases and how many controls to recruit, so the ratio of cases to controls in the study is an artefact of design, not of nature.

```flow
Investigator recruits 200 cases and 200 controls
-> apparent "risk" in the exposed = 100/140 = 71%
-> but if 400 controls had been recruited instead,
   the same exposure pattern would give a different figure
=> the number is a property of the SAMPLING, not the population
```

Recruit twice as many controls and the odds ratio is unchanged while any calculated "risk" halves. That invariance is precisely why the odds ratio is the valid measure for this design.

> Key point: the odds ratio approximates the relative risk when the disease is **rare** (conventionally under about 10%), because the odds then approach the risk. For a common outcome the odds ratio exaggerates the relative risk, moving further from 1 than the risk ratio does, which is why odds ratios from cross-sectional and cohort studies of common outcomes should not be reported as if they were risk ratios.

## Which measure each design yields

| Design | Measure |
|---|---|
| Cohort | relative risk, risk difference, incidence rate ratio |
| Case-control | odds ratio |
| Cross-sectional | prevalence ratio, prevalence odds ratio |
| RCT | relative risk, risk difference, number needed to treat |
| Nested case-control / case-cohort | odds ratio or rate ratio estimating the cohort''s measure |

## Population attributable fraction from a case-control study

Although relative risk is unavailable, the population attributable fraction can still be estimated if the exposure prevalence in the population is known, using the odds ratio as an approximation to the relative risk when the disease is rare. This is how the share of lung cancer attributable to smoking was estimated from case-control data.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0128';
UPDATE questions SET why = '## The 2 × 2 table

| Test result | Disease + | Disease - | Total |
|---|---|---|---|
| Test + | 90 (TP) | 180 (FP) | 270 |
| Test - | 10 (FN) | 720 (TN) | 730 |
| Total | 100 | 900 | 1,000 |

| Quantity | Calculation | Value |
|---|---|---|
| Sensitivity | TP / (TP + FN) = 90/100 | **90%** |
| Specificity | TN / (TN + FP) = 720/900 | **80%** |
| Positive predictive value | TP / (TP + FP) = 90/270 | **33%** |
| Negative predictive value | TN / (TN + FN) = 720/730 | 98.6% |
| Prevalence | 100/1,000 | 10% |
| Accuracy | (90 + 720)/1,000 | 81% |

```flow
Read the table by COLUMNS for sensitivity and specificity
   (they are properties of the test within disease status)
Read it by ROWS for predictive values
   (they answer the patient''s question, given the result)
```

> Key point: only a third of positives have the disease, even with a sensitivity of 90% and specificity of 80%, because the 900 people without disease greatly outnumber the 100 with it, and 20% of 900 is 180 false positives against only 90 true ones. This is why a positive screening result must be confirmed.

## The likelihood ratios, which are prevalence independent

| Ratio | Formula | Value |
|---|---|---|
| Positive likelihood ratio | sensitivity / (1 - specificity) = 0.90/0.20 | 4.5 |
| Negative likelihood ratio | (1 - sensitivity) / specificity = 0.10/0.80 | 0.125 |

A positive result multiplies the pre-test odds by 4.5; a negative result multiplies them by 0.125, an eightfold reduction. Likelihood ratios are useful precisely because they can be applied to any patient''s pre-test probability.

| Likelihood ratio + | Usefulness |
|---|---|
| above 10 | strong evidence for the diagnosis |
| 5 to 10 | moderate |
| 2 to 5 | weak |
| 1 | useless |

## Moving the cut-off

| Cut-off moved | Sensitivity | Specificity |
|---|---|---|
| Lowered (easier to call positive) | rises | falls |
| Raised (harder to call positive) | falls | rises |

The trade-off is displayed by the receiver operating characteristic curve, which plots sensitivity against 1 minus specificity across all cut-offs. The **area under the curve** summarises discrimination: 0.5 is no better than chance, 1.0 is perfect, and the optimal cut-off depends on the relative cost of the two errors, not on statistics alone.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0129';
UPDATE questions SET wrong = '{"1": "The relative risk reduction is correct arithmetic, and it is the right measure for judging whether the drug has a real effect. But quoted alone it conceals the baseline risk, and a 25% reduction of a small risk is a small benefit.\n\n**Would be correct if** the question asked which measure best expresses the drug''s intrinsic efficacy, transferable across populations.", "2": "An odds ratio of about 0.74 is roughly right for these figures, and odds ratios are standard in case-control studies and in logistic regression. For a trial with a reasonably frequent outcome the risk ratio is preferred, and in any case an odds ratio is harder for a patient to interpret than a relative risk.\n\n**Would be correct if** the analysis were a logistic regression or the design a case-control study.", "3": "A hazard ratio is the right measure for time-to-event data and conveys information a simple risk ratio does not, so reporting it is appropriate. But it is a relative measure, so alone it has the same limitation, and it is the least intuitive of all for a patient.\n\n**Would be correct if** the question asked which measure accounts for the timing of events and for censoring.", "4": "A p value is the probability of data this extreme if the drug had no effect. It says nothing about how large the benefit is or how likely it is for this patient, and it is perhaps the least useful number to bring into a consultation.\n\n**Would be correct if** the question were whether the trial result could be explained by **chance**, which is all a p value addresses; it does not tell this patient how likely he is to benefit."}', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0130';
UPDATE questions SET why = '## The diagnosis

A chronic, painless, slowly enlarging ulcer with a raised crusted edge on an exposed site, unresponsive to antibiotics, in an endemic district, is cutaneous leishmaniasis, the "oriental sore".

| Feature | Detail |
|---|---|
| Organism | *Leishmania tropica* (anthroponotic, urban) or *L. major* (zoonotic, rural, rodent reservoir) |
| Vector | female **sandfly**, *Phlebotomus* species |
| Site | exposed skin: face, arms, legs, where the sandfly bites |
| Course | months; heals with a disfiguring depressed scar |
| Diagnosis | slit-skin smear with Giemsa showing Leishman-Donovan bodies (amastigotes); culture, PCR, histology |
| Treatment | intralesional or systemic pentavalent antimonials; alternatives include paromomycin, cryotherapy, thermotherapy, miltefosine |

```flow
Sandfly bites, injects promastigotes
-> taken up by dermal macrophages
-> become amastigotes, multiply
-> granulomatous reaction
-> papule -> nodule -> ulcer with raised edge
-> heals over months with a scar
```

## Sandfly biology, which dictates control

| Characteristic | Control implication |
|---|---|
| Very small, passes through ordinary mosquito netting | needs **fine-mesh** or insecticide-treated nets |
| Weak flier, short range, breeds in cracks, organic debris, animal shelters | environmental management: plaster cracks, remove rubble and debris, move animal sheds away from houses |
| Bites at night, rests indoors on walls | **indoor residual spraying** is effective |
| Zoonotic reservoirs: rodents (*L. major*), dogs (visceral disease) | reservoir control where applicable |

## Visceral leishmaniasis, for contrast

| Feature | Cutaneous | Visceral (kala-azar) |
|---|---|---|
| Organism | *L. tropica*, *L. major* | *L. donovani*, *L. infantum* |
| Picture | skin ulcer, self-limiting | fever, massive splenomegaly, pancytopenia, wasting, darkening of skin |
| Outcome untreated | scar | **usually fatal** |
| Treatment | local or systemic antimonials | liposomal amphotericin B, miltefosine, antimonials |
| Diagnosis | slit-skin smear | splenic or bone marrow aspirate, rk39 rapid test |

> Key point: cutaneous leishmaniasis is not fatal but is profoundly stigmatising, because the scar is on the face, and in some communities it affects marriage prospects, particularly for girls. That is a legitimate and sufficient reason to treat it, and it is why case detection and treatment matter even for a self-limiting disease.

## Why it is prominent in Pakistan now

Cutaneous leishmaniasis has expanded with population displacement, conflict, movement across the Afghan border, poor housing and interrupted control programmes. It is a neglected tropical disease in the WHO sense: concentrated in poor, remote populations, under-reported, and with treatments that are old, toxic and in short supply.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0133';
UPDATE questions SET why = '## Why prevention rather than replacement

| Stage of intervention | Cost per patient | Population reach |
|---|---|---|
| Prevention and early treatment | low | very wide |
| Slowing progression in known CKD | moderate | wide |
| Dialysis | very high, lifelong | narrow |
| Transplantation | high initially, then lower than dialysis | very narrow, limited by organ availability |

A single haemodialysis patient consumes resources sufficient to treat hundreds of people with hypertension or diabetes. In a system that cannot afford dialysis for all who need it, the only strategy with population reach is to reduce the number who reach end-stage disease.

## The causes, and what can be done about each

| Cause | Preventive action |
|---|---|
| **Diabetic nephropathy** | glycaemic control, blood pressure control, ACE inhibitor or ARB, SGLT2 inhibitor, annual albuminuria screening |
| **Hypertensive nephrosclerosis** | detection and control of blood pressure |
| Glomerulonephritis | treatment of streptococcal infection, management of chronic glomerular disease |
| Obstructive uropathy and stones | high fluid intake, treatment of obstruction, management of stone disease |
| Chronic infection and reflux in children | detection and management of urinary tract infection and reflux |
| **Nephrotoxins** | avoid NSAID overuse, aminoglycosides where avoidable, unregulated herbal and heavy-metal-containing remedies, contrast without precautions |
| Infections: hepatitis B and C, HIV | vaccination, injection safety, treatment |

```flow
Diabetes or hypertension uncontrolled
-> glomerular hyperfiltration and damage
-> ALBUMINURIA (the earliest marker)
-> declining GFR
-> CKD stages 3-4
-> end-stage renal disease
=> intervene at the albuminuria stage: progression can be slowed
   substantially, and sometimes halted
```

> Key point: albuminuria is the earliest and most actionable marker. Screening a high-risk group, meaning people with diabetes, hypertension, cardiovascular disease, a family history of kidney disease or a history of acute kidney injury, with a urine albumin-to-creatinine ratio and a serum creatinine is cheap and changes management. Screening the general population is not recommended, because the yield is low and the harms of false positives are real.

## Staging, which guides action

| Stage | eGFR (mL/min/1.73 m²) |
|---|---|
| 1 | 90 or more, with evidence of kidney damage |
| 2 | 60-89, with damage |
| 3a | 45-59 |
| 3b | 30-44 |
| 4 | 15-29 |
| 5 | under 15, or on dialysis |

Albuminuria is staged alongside (A1, A2, A3), because the two together predict outcome far better than either alone.

## The Pakistani particulars

| Factor |
|---|
| High and rising diabetes prevalence, with onset at a younger age |
| Widespread unregulated over-the-counter NSAID and antibiotic use |
| Unregulated herbal remedies, some containing heavy metals |
| High burden of hepatitis B and C from unsafe injections, both nephrotoxic through immune complex disease |
| Stone disease in hot climates with low fluid intake |
| Out-of-pocket financing, so dialysis impoverishes families or is simply not accessed |

The last point is the ethical heart of the matter: in a system financed out of pocket, the choice between prevention and dialysis is not abstract, because families sell land to pay for treatment that prevention would have made unnecessary.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0140';
UPDATE questions SET options = '["Pregnancy: +1,000 kcal and +60 g protein; lactation: no additional requirement", "No additional requirement in either state, since the body becomes more efficient", "Pregnancy: about +350 kcal and +23 g protein; lactation: about +600 kcal and +19 g protein", "Pregnancy: +600 kcal; lactation: +300 kcal, because the infant is small", "Pregnancy and lactation both require a halving of energy intake to prevent obesity"]', why = '## The additional allowances

Figures are the ICMR 2010 recommended dietary allowances, as printed in recent editions of Park. Older editions print the 1989 table (pregnancy +300 kcal and +15 g; lactation 0-6 months +550 kcal and +25 g), so do not mix the two.

| State | Additional energy | Additional protein |
|---|---|---|
| Pregnancy, first trimester | minimal | small |
| Pregnancy, second and third trimesters | **+350 kcal/day** | **+23 g/day** |
| Lactation, 0-6 months | **+600 kcal/day** | **+19 g/day** |
| Lactation, 6-12 months | +520 kcal/day | +13 g/day |

Lactation requires **more** than pregnancy, which surprises people. The reason is arithmetic: producing roughly 750 mL of milk a day at about 65-70 kcal per 100 mL means exporting around 500 kcal, and conversion is not fully efficient.

- **Pregnancy**: about 3.3 kg of fetus, placenta, uterus and breast, plus about 3 kg of fat, built over 9 months: a modest daily increment.
- **Lactation**: about 500 kcal of milk exported every day: a larger daily increment.

## The micronutrient increments matter more than the energy

| Nutrient | Change in pregnancy | Reason |
|---|---|---|
| **Folate** | sharply increased; 400 micrograms daily, from before conception | neural tube closes by day 28 |
| **Iron** | sharply increased; 60 mg elemental daily where anaemia is prevalent | expanded red cell mass, fetal and placental needs |
| Calcium | increased | fetal skeleton; 1,000 mg daily, with supplementation where intake is low |
| Iodine | increased | fetal neurodevelopment; deficiency causes cretinism |
| Vitamin D | increased | fetal skeleton, maternal status |
| Vitamin A | modest increase | but **avoid high-dose retinol, which is teratogenic** |
| Zinc, vitamin B12 | increased | growth, haematopoiesis |

> Key point: pregnancy is not a time for "eating for two" in energy terms, since the energy increment is roughly one extra meal-sized snack a day. It is emphatically a time for increased **micronutrient** density, and the mismatch between those two messages is why a woman can gain excessive weight while remaining anaemic and folate deficient.

## Weight gain targets

| Pre-pregnancy BMI | Recommended total gain |
|---|---|
| Under 18.5 | 12.5-18 kg |
| 18.5-24.9 | 11.5-16 kg |
| 25-29.9 | 7-11.5 kg |
| 30 or more | 5-9 kg |

## Why maternal nutrition echoes across generations

A woman who was herself stunted has a smaller pelvis and a higher risk of obstructed labour, and is more likely to bear a low-birth-weight infant. That infant has a higher risk of stunting, and if female, of repeating the cycle. Low birth weight also carries a raised adult risk of diabetes and cardiovascular disease, the developmental origins hypothesis. The practical conclusion is that adolescent girls'' nutrition is a maternal and child health intervention, delivered a decade before the pregnancy.

## Foods and substances to avoid

| Avoid | Reason |
|---|---|
| High-dose vitamin A supplements, liver in excess | teratogenic |
| Alcohol | fetal alcohol spectrum disorder; no safe amount established |
| Tobacco, including smokeless, and second-hand smoke | low birth weight, preterm birth, stillbirth |
| Unpasteurised milk and soft cheese, undercooked meat | listeriosis, toxoplasmosis |
| Large predatory fish | methylmercury |
| Raw or undercooked eggs | salmonella |', wrong = '{"0": "An extra 1,000 kcal and 60 g of protein greatly exceeds requirement and would cause excessive weight gain, with a raised risk of gestational diabetes, macrosomia and operative delivery. Saying lactation needs nothing extra is the opposite of the truth, since lactation has the larger requirement of the two.\n\n**Would be correct if** only the lactation half were asked, for a mother who is **not breastfeeding** at all; the pregnancy figures are about three times too high for any woman.", "1": "Metabolic efficiency does improve somewhat in pregnancy, with increased iron and calcium absorption, but it nowhere near covers the needs of fetal growth and milk production. A woman in energy deficit produces a smaller infant and depletes her own stores.\n\n**Would be correct if** it were limited to the **first trimester** of pregnancy, when the extra need for energy is minimal.", "3": "The figures are transposed. Pregnancy needs about 350 extra kilocalories; lactation needs about 600. The infant''s small size is irrelevant, because what matters is the energy exported in the milk, not the weight of the baby drinking it.\n\n**Would be correct if** only the lactation half were asked, for a mother partly breastfeeding an older infant who is mostly on family food, whose milk output and extra need are far lower; no stage of pregnancy needs +600 kcal.", "4": "Restricting energy intake in pregnancy causes fetal growth restriction, and in lactation reduces milk volume while depleting the mother. Weight management in an obese pregnant woman means a lower rate of gain under supervision, never a halving of intake.\n\n**Would be correct if** it meant only a **lower weight gain** for an obese pregnant woman (about 5 to 9 kg in total, under supervision); halving her intake is never advised."}', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0142';
UPDATE questions SET why = '## The physiology that makes oral rehydration work

In cholera and other secretory diarrhoeas, the enterotoxin raises intracellular cyclic AMP and drives chloride and therefore water secretion. Crucially, the **sodium-glucose cotransporter SGLT1 in the brush border remains functional**.

```flow
Glucose in the lumen
-> SGLT1 carries 1 glucose + 2 Na⁺ into the enterocyte
-> Na⁺ pumped out basolaterally by Na/K ATPase
-> osmotic gradient drives WATER absorption
-> net absorption exceeds secretion
=> rehydration without any intravenous access
```

This single insight, that glucose-coupled sodium transport survives in secretory diarrhoea, is why oral rehydration therapy could replace intravenous fluid for most cases and has saved tens of millions of lives. It is often described as the most important medical advance of the twentieth century for child survival.

## The composition of low-osmolarity ORS

| Constituent | mmol/L |
|---|---|
| Sodium | 75 |
| Chloride | 65 |
| Glucose (anhydrous) | 75 |
| Potassium | 20 |
| Citrate | 10 |
| **Total osmolarity** | **245** |

| Constituent''s purpose |
|---|
| Sodium: replaces the dominant loss, and is the ion carried by SGLT1 |
| **Glucose: the cotransport driver, in roughly equimolar ratio with sodium** |
| Potassium: replaces stool potassium loss, preventing hypokalaemia and ileus |
| Citrate (or bicarbonate): corrects the metabolic acidosis |

The glucose-to-sodium ratio matters: roughly 1:1 is needed for optimal cotransport. More glucose than that adds osmotic load without benefit.

## What goes wrong when it is made up incorrectly

| Error | Consequence |
|---|---|
| **Too little water (too concentrated)** | hyperosmolar solution draws water into the lumen: **osmotic diarrhoea, hypernatraemia**, which in an infant causes irritability, seizures and cerebral injury |
| Too much water (too dilute) | insufficient sodium and glucose; slow correction, risk of hyponatraemia |
| Glucose omitted | no cotransport, sodium not absorbed, diarrhoea may worsen |
| Sugar substituted in excess, or a soft drink used | very high osmolarity, very low sodium and potassium: worsens diarrhoea |

> Key point: the single most important instruction to a mother is the **volume of water** for the sachet, and that it must be made up fresh and discarded after 24 hours. A sachet dissolved in too little water is more dangerous than no sachet at all.

## Why low-osmolarity replaced the original formulation

| Feature | Original WHO ORS | Low-osmolarity ORS |
|---|---|---|
| Osmolarity | 311 | 245 |
| Sodium | 90 | 75 |
| Glucose | 111 | 75 |

The reduction lowers stool output, reduces vomiting, and reduces the need for unscheduled intravenous fluid, because the lower osmotic load avoids drawing water into the lumen. It is slightly less able to replace sodium in severe cholera in adults, which is the one setting where the higher-sodium formulation retains some advantage, but for children it is clearly superior.

## Home-available fluids, when no sachet is at hand

Rice water, yoghurt drink, soup, or plain water with continued feeding are all better than nothing, and rice-based solutions have the advantage of delivering glucose slowly as starch is digested, keeping luminal osmolarity low. Plain sugary soft drinks are **not** suitable: too much sugar, almost no sodium or potassium.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0145';
UPDATE questions SET why = '## The heat balance, and where the intervention acts

Core temperature rises when heat production plus heat gain exceeds heat loss.

| Term | In a labourer at 42 degrees |
|---|---|
| Metabolic heat production | high, from the work itself |
| Radiant and convective gain | high, because ambient exceeds skin temperature |
| Evaporative loss (sweating) | the only effective route, and it fails if humidity is high or fluid is inadequate |

```flow
Reduce heat PRODUCTION -> lighter work, slower pace, mechanisation
Reduce heat GAIN -> shade, reflective barriers, cooler hours
Increase heat LOSS -> airflow, light clothing, water for sweating
Allow RECOVERY -> scheduled rest in shade: this is what work-rest
                  cycling provides, and it addresses production,
                  gain and recovery at once
```

Work-rest cycling with shade and water is the measure recommended by every occupational heat standard, because it is the only one that acts on all three terms of the balance and does not depend on the worker''s own judgement in a state where judgement is already impaired.

| Heat stress level | Work-rest ratio, illustrative |
|---|---|
| Moderate | 45 min work, 15 min rest per hour |
| High | 30 min work, 30 min rest |
| Very high | 15 min work, 45 min rest, or stop |

## The full package

| Measure |
|---|
| Rescheduling heavy work to early morning and evening |
| Shaded rest areas with airflow |
| **Cool water available within easy reach, with scheduled drinking rather than reliance on thirst** |
| Acclimatisation protocol: graded exposure over 7 to 14 days for new and returning workers |
| Light, loose, light-coloured clothing; reflective shields against radiant sources |
| Buddy system: workers watch each other for confusion, which the affected person cannot self-detect |
| Training in recognition of heat illness and the emergency response |
| Identification of susceptible workers: cardiac, renal, diabetic, pregnant, those on relevant drugs |
| An emergency plan: cooling equipment on site, transport arranged |

> Key point: **thirst lags behind need**, and a working adult can lose 1 to 2 litres of sweat per hour while voluntarily replacing only part of it, a phenomenon called voluntary dehydration. Drinking must therefore be scheduled, roughly a cup every 15 to 20 minutes, not left to thirst.

## Acclimatisation: real but limited

Over 7 to 14 days of graded exposure, sweating begins at a lower core temperature, sweat volume rises, sweat sodium falls through aldosterone-mediated conservation, plasma volume expands and heart rate at a given workload falls. It confers genuine protection, but it is lost within about a week away from the heat, which is why the highest-risk workers are the newly arrived and those returning after leave or illness, and why acclimatisation cannot be left to happen by itself under full workload.

## Exertional versus classical heat stroke

| Feature | Classical | Exertional |
|---|---|---|
| Who | elderly, chronically ill, during heatwaves | young, fit, working or exercising |
| Sweating | typically absent, hot dry skin | often **still sweating** |
| Onset | over days | over hours |
| Complications | similar in both | similar, with rhabdomyolysis more prominent |

The practical warning is that a sweating patient is not thereby excluded: an exertional heat stroke victim may be drenched in sweat and still have a core temperature above 40 degrees with altered consciousness, and the management remains immediate aggressive cooling.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0148';
UPDATE questions SET why = '## Why these findings raise concern

| Finding | Why it is suspicious |
|---|---|
| **Spiral (torsional) fracture of a long bone** in a young child | requires a twisting force, not a simple fall |
| **Posterior rib fractures** | require anteroposterior compression, as in forceful squeezing; highly specific for abuse in infants and toddlers |
| **Multiple circular burns of uniform size** | pattern suggesting cigarette burns; accidental burns are irregular and single |
| Injuries of **different ages** | repeated episodes |
| **Explanation inconsistent with the injury** or with the child''s developmental stage | the central red flag |
| Delay in seeking care | common in abuse |
| Changing or vague history | common in abuse |

```flow
Injury pattern + inconsistent history + injuries of differing ages
-> suspicion of physical abuse
-> examine the WHOLE child, undressed
-> document meticulously, with body maps and, where permitted,
   photographs
-> radiological skeletal survey, coagulation screen, fundoscopy
   as indicated
-> treat injuries; admit if the child cannot safely go home
-> refer to child protection, per law and local protocol (in Punjab the Child Protection and Welfare Bureau, helpline 1121; in Sindh the Child Protection Authority; in Khyber Pakhtunkhwa the Child Protection and Welfare Commission)
-> consider other children in the household
```

## What the clinician''s role is, and is not

| Is | Is not |
|---|---|
| Recognise and document | investigate the family |
| Treat the injuries | determine guilt |
| Ensure the child''s immediate safety | confront or accuse |
| Refer to the agency with the statutory role | decide the outcome |
| Consider siblings, who are also at risk | - |

> Key point: suspicion, not proof, is the threshold for referral. The clinician''s duty is to recognise, document, treat, protect and refer; establishing what happened and who is responsible is the role of the statutory child protection and legal system. Confronting a carer before the child is safe can precipitate removal of the child from care and loss of the opportunity to protect them.

## Differential diagnosis to consider, not to hide behind

| Condition | Distinguishing features |
|---|---|
| Osteogenesis imperfecta | blue sclerae, family history, wormian bones, osteopenia, dentinogenesis imperfecta |
| Rickets | metaphyseal changes, raised alkaline phosphatase, biochemical profile |
| Bleeding disorder | bruising pattern, coagulation screen, family history |
| Congenital dermal melanocytosis (slate-grey patches, formerly "Mongolian blue spots") | congenital, sacral, do not evolve like bruises |
| Cultural practices such as cupping or coining | characteristic pattern, history volunteered freely |

These must be considered and excluded, but their existence is not a reason to avoid raising the concern.

## The forms of child maltreatment

| Form |
|---|
| Physical abuse |
| Sexual abuse |
| Emotional and psychological abuse |
| Neglect: physical, medical, educational, emotional, supervisory |
| Exploitation: child labour, trafficking, child marriage |
| Witnessing domestic violence |

Neglect is the commonest form and the least often recognised, presenting as faltering growth, poor hygiene, untreated disease, missed immunisation and repeated non-attendance.

## Prevention at population level

Home visiting programmes for high-risk families, parenting support, reduction of harsh physical punishment including in schools, alcohol and substance misuse treatment, management of maternal depression, reducing household poverty, and mandatory reporting with a functioning service to report to. The last clause matters: mandatory reporting without an agency able to respond simply moves the burden back to the clinician.', wrong = '{"0": "Accepting an explanation inconsistent with the injury pattern, and with the child''s developmental stage, returns the child to the situation that produced the injuries. Fatal abuse is frequently preceded by an attendance at which injuries were attributed to a fall.\n\n**Would be correct if** the child had a single injury that fitted the story and the age, such as a bruise over the shin of a toddler who fell while running, with no other findings.", "1": "Confrontation before the child is assessed and safe risks the carer removing the child from care, destroys the clinical relationship and compromises any later investigation. The history is taken without accusation, and concerns are communicated to child protection services.\n\n**Would be correct if** it were the neutral version: telling the adult calmly that injuries like these always need further assessment and that a referral will be made; accusation is never the clinician''s role.", "2": "The child must be examined and treated, and injuries must be documented, before or alongside any referral. Referral is to the agency with the statutory child protection role under local law, which may or may not be the police.\n\n**Would be correct if** the child had already been examined and treated and was in immediate danger, for example the carer was trying to take the child away by force; then the police are called alongside the child protection referral.", "3": "Toddler injuries are indeed common, and most are accidental, which is why the pattern matters. Spiral and posterior rib fractures with patterned burns of differing ages are not the pattern of ordinary childhood accidents, and the welfare of a child is not a private matter in any professional or legal framework.\n\n**Would be correct if** the injury were a single bruise over a bony prominence in a mobile toddler with a consistent history, which is the pattern of ordinary accidental injury."}', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0154';
UPDATE questions SET why = '## Health education versus health promotion

| Feature | Health education | Health promotion |
|---|---|---|
| Focus | knowledge, attitudes, skills of individuals | the conditions that make healthy choices possible |
| Tools | information, counselling, teaching | policy, legislation, environment, services, community action, plus education |
| Assumption | people act on what they know | behaviour is shaped by environment, norms, cost and convenience |

The Ottawa Charter defines health promotion as the process of enabling people to increase control over their health, with five action areas:

| Action area | Example for hand hygiene |
|---|---|
| Build healthy public policy | handwashing facilities required in schools and food premises |
| Create supportive environments | **a tap and soap beside every latrine and kitchen** |
| Strengthen community action | community-led total sanitation, local champions |
| Develop personal skills | demonstrating the technique, not just urging it |
| Reorient health services | prevention as part of every clinical contact |

```flow
Poster: "wash your hands with soap"
-> no tap near the latrine
-> no soap, or soap kept for laundry
-> hands washed with water only, or not at all
=> the barrier is PHYSICAL and economic, not informational
```

> Key point: the knowledge-attitude-practice gap is the central finding of health education research. Most people in most settings already know that hand washing prevents disease. What determines whether they do it is whether water and soap are **within arm''s reach at the moment of need**, whether it is habitual, and whether those around them do it.

## What does work for hand hygiene

| Measure | Why |
|---|---|
| Facilities at the point of use: tippy-tap, handwashing station with soap, placed beside the latrine and the kitchen | removes the physical barrier |
| Soap, or soapy water solution where soap cost is a barrier | water alone is much less effective |
| Cues and prompts: coloured paths, stickers, nudges | triggers the habit at the right moment |
| Emotional and social motivators: disgust, nurture, status, affiliation | these change behaviour more reliably than disease-risk messages |
| School-based programmes with children as agents of change | habit formation and household diffusion |
| Demonstration and practice, not exhortation | skills |

Note the fourth entry: campaigns framed around disgust at contamination, or around being a good mother, consistently outperform those framed around germ theory, which is a finding that surprises clinicians and should change how they design messages.

## Models of behaviour, for reference

| Model | Core idea |
|---|---|
| Health belief model | perceived susceptibility, severity, benefits, barriers, cues to action, self-efficacy |
| Stages of change (transtheoretical) | precontemplation, contemplation, preparation, action, maintenance, relapse |
| Theory of planned behaviour | attitude, subjective norm and perceived control shape intention |
| Social cognitive theory | observation, modelling, self-efficacy, reciprocal influence of person and environment |
| Diffusion of innovations | innovators, early adopters, early and late majority, laggards |

Each of them, in different language, says the same thing: **information is one input among several**, and the others are usually the binding constraint.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0156';
UPDATE questions SET stem = 'A 45-year-old woman with known metastatic breast cancer comes in breathless and dizzy. Her blood pressure is 82/60 mmHg, falling by 16 mmHg on inspiration. Her pulse is 124/min, her JVP is raised to the ear, her heart sounds are muffled, and her ECG shows low-voltage complexes that alternate in height from beat to beat. What is the most appropriate immediate treatment?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0009';
UPDATE questions SET why = '## Regular narrow-complex tachycardia: the ladder

```flow
Regular narrow-complex tachycardia (usually AVNRT or AVRT)
   -> UNSTABLE (shock, syncope, ischaemia, heart failure)? -> synchronised DC cardioversion
   -> STABLE:
        1. VAGAL manoeuvres (modified Valsalva: strain, then lie flat with legs raised)
        2. ADENOSINE 6 mg rapid bolus, then 12 mg, then 18 mg (UK resuscitation guidance; Davidson gives 3, 6, then 12 mg)
           (blocks the AV node for seconds, breaking the re-entry circuit)
        3. if adenosine is CONTRAINDICATED or fails:
           VERAPAMIL IV (or a beta-blocker if no asthma)
   => adenosine CONTRAINDICATIONS: severe or unstable ASTHMA (bronchospasm),
      pre-excited AF, second or third degree heart block, sick sinus
```

| Drug | Main caution |
|---|---|
| Adenosine | Bronchospasm in asthma; dipyridamole increases its effect, theophylline blocks it |
| Verapamil | Never with IV beta-blocker (asystole); avoid in heart failure, broad-complex VT, pre-excited AF |
| Beta-blocker | Asthma |

> Key point: in severe asthma, skip adenosine and give verapamil for a stable SVT that does not respond to vagal manoeuvres.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0011';
UPDATE questions SET why = '## Emergency, not urgency: target-organ damage

```flow
Very high BP (usually above 180/120) + ACUTE TARGET-ORGAN DAMAGE
   brain: encephalopathy, stroke | eyes: papilloedema, haemorrhages (grade 4)
   kidneys: AKI, haematuria | heart: pulmonary oedema, ACS | aorta: dissection
   = HYPERTENSIVE EMERGENCY (malignant hypertension if papilloedema)
   -> admit, ARTERIAL LINE, IV titratable drug
        labetalol, nicardipine, sodium nitroprusside, GTN (if pulmonary oedema)
   -> lower MAP by NO MORE THAN 20 to 25% in the FIRST HOUR
   -> then to about 160/100 over the next 2 to 6 hours
   -> then towards normal over 24 to 48 hours
   => cerebral autoregulation has RESET upward: a fast fall -> stroke, blindness, AKI
EXCEPTIONS (faster targets): aortic dissection (SBP under 120 within minutes),
   severe pre-eclampsia, phaeochromocytoma (alpha-blocker first)
```

| Feature | Hypertensive urgency | Hypertensive emergency |
|---|---|---|
| BP | Very high | Very high |
| New organ damage | No | YES |
| Treatment | Oral drugs, lower over days | IV drugs in hospital, staged lowering |

> Key point: severe hypertension with papilloedema and AKI is an emergency. Lower it with IV drugs, but slowly: about 25% in the first hour.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0013';
UPDATE questions SET why = '## Preventing recurrence is the whole game

```flow
Group A streptococcal pharyngitis -> 2 to 4 weeks later
   -> MOLECULAR MIMICRY: anti-M protein antibodies cross-react with heart, joints, brain, skin
   -> ACUTE RHEUMATIC FEVER (Jones criteria)
   -> every RECURRENCE adds valve damage -> chronic rheumatic heart disease
      (mitral first, then aortic)
   => SECONDARY PROPHYLAXIS: benzathine penicillin G IM every 3 to 4 weeks
      (oral penicillin V twice daily if injections are refused; erythromycin if allergic)
```

| Jones criteria | Detail |
|---|---|
| MAJOR (J-O-N-E-S) | Joints (migratory polyarthritis), Carditis (O for the heart), Nodules (subcutaneous), Erythema marginatum, Sydenham chorea |
| MINOR | Fever, arthralgia, raised ESR/CRP, prolonged PR interval |
| Diagnosis | Evidence of strep infection + 2 major, or 1 major + 2 minor |

| Duration of prophylaxis | Detail |
|---|---|
| No carditis | 5 years or until age 21, whichever is longer |
| Carditis, no residual valve disease | 10 years or until age 21, whichever is longer |
| **Carditis WITH residual valve disease** | **10 years or until age 40, whichever is longer** (sometimes lifelong) |

> Key point: rheumatic fever with persisting valve disease needs penicillin every 3 to 4 weeks for at least 10 years or until 40.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0016';
UPDATE questions SET why = '## Risk-stratified invasive strategy in NSTE-ACS

```flow
Chest pain + ST DEPRESSION or T inversion + RAISED troponin = NSTEMI
   -> antithrombotic therapy:
        ASPIRIN 300 mg loading
        + P2Y12 inhibitor (ticagrelor or prasugrel preferred; clopidogrel if bleeding risk; ESC 2023: no routine pre-treatment when angiography is planned within 24 h)
        + anticoagulant: FONDAPARINUX (or LMWH / unfractionated heparin)
   -> NO thrombolysis (no benefit and harmful in NSTEMI)
   -> timing of angiography by risk:
        VERY HIGH risk (shock, ongoing pain, arrhythmia, heart failure, mechanical complication)
            -> IMMEDIATE, within 2 hours
        HIGH risk (confirmed NSTEMI, dynamic ST changes, GRACE above 140)
            -> EARLY, within 24 hours
        lower risk -> invasive or non-invasive testing before discharge
```

> Key point: thrombolysis is only for ST ELEVATION (or new LBBB with a typical story). NSTEMI gets dual antiplatelets, an anticoagulant and risk-timed angiography.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0017';
UPDATE questions SET stem = 'A 68-year-old ex-smoker with COPD has had three days of worsening breathlessness and purulent sputum. After one hour of nebulised bronchodilators, prednisolone, antibiotics and controlled oxygen at SpO₂ 88 to 92%, his arterial gas shows pH 7.28, PaCO₂ 9.1 kPa and PaO₂ 8.0 kPa. He is alert and cooperative. What is the most appropriate next step?', why = '## When to start NIV in COPD

```flow
COPD exacerbation -> maximal medical therapy for about an hour
   -> arterial gas:
        pH 7.25 to 7.35 AND PaCO₂ above 6.5 kPa (RESPIRATORY ACIDOSIS persisting)
        -> start NIV (BiPAP): IPAP supports ventilation and blows off CO₂,
           EPAP splints the airways open
        -> recheck the gas after 1 to 2 hours
   -> pH below 7.25 -> NIV still possible but in HDU/ICU with a low threshold to intubate
   -> intubate if: respiratory arrest, falling consciousness, cannot protect airway,
      haemodynamic instability, NIV failing
   => decide the ceiling of treatment BEFORE starting NIV
```

| NIV contraindications | Detail |
|---|---|
| Undrained pneumothorax | Facial trauma or burns |
| Vomiting, upper GI bleeding, cannot protect airway | Copious secretions |
| Fixed upper airway obstruction | Recent upper GI surgery |

> Key point: COPD + respiratory acidosis (pH under 7.35, PaCO₂ over 6.5) despite an hour of medical treatment = NIV.', wrong = '{"0": "Uncontrolled high-flow oxygen in a CO₂ retainer worsens hypercapnia (V/Q mismatch and the Haldane effect) and can cause CO₂ narcosis.\n\n**Would be correct if** he were critically hypoxic during resuscitation (for example in cardiac arrest), or had no risk of CO₂ retention.", "2": "Doxapram, a respiratory stimulant, is far less effective than NIV and is used only when NIV is unavailable or not tolerated.\n\n**Would be correct if** NIV was unavailable or refused and the patient was not a candidate for intubation.", "3": "CPAP gives one constant pressure. It improves oxygenation but does not add the inspiratory support needed to wash out CO₂.\n\n**Would be correct if** the problem were hypoxic failure from cardiogenic pulmonary oedema or obstructive sleep apnoea.", "4": "He is alert and cooperative, and his pH is above 7.25, so NIV is the right step first. Intubating straight away carries more risk.\n\n**Would be correct if** he were drowsy and unable to protect his airway, had a respiratory arrest, had a pH far lower, or was failing on NIV."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0022';
UPDATE questions SET why = '## A clinical diagnosis, treated before X-ray

```flow
One-way valve in the lung or chest wall -> air enters the pleura but cannot leave
   -> rising intrapleural pressure -> lung collapses
   -> MEDIASTINUM SHIFTS AWAY from the affected side (trachea deviates away)
   -> great veins kinked -> venous return falls
   -> HYPOTENSION + DISTENDED NECK VEINS + absent breath sounds + HYPER-RESONANCE
   => IMMEDIATE DECOMPRESSION:
        needle: 4th/5th intercostal space mid-axillary line (ATLS 10th ed adults)
                or 2nd intercostal space mid-clavicular line
        or finger thoracostomy (trauma)
   => then a formal CHEST DRAIN (5th ICS, safe triangle, mid-axillary line)
```

| Feature | Tension pneumothorax | Massive haemothorax | Tamponade |
|---|---|---|---|
| Trachea | Away from the side | Away (if huge) | Central |
| Percussion | HYPER-resonant | DULL | Normal |
| Neck veins | Distended | Flat (blood loss) | Distended |
| Breath sounds | Absent on that side | Absent on that side | Normal |

> Key point: tension pneumothorax is diagnosed clinically. Decompress first. Waiting for a chest X-ray can kill.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0025';
UPDATE questions SET options = '["Sweat chloride test", "Serum caeruloplasmin", "Serum ferritin and transferrin saturation", "Aspergillus-specific IgE", "Serum alpha-1 antitrypsin level and phenotyping (PiZZ)"]', wrong = '{"0": "Cystic fibrosis causes BRONCHIECTASIS (mainly upper lobe) and pancreatic insufficiency, not panacinar emphysema.\n\n**Would be correct if** a young adult had recurrent chest infections with Pseudomonas, bronchiectasis, malabsorption and male infertility.", "1": "Wilson disease causes liver disease and neuropsychiatric problems with low caeruloplasmin and Kayser-Fleischer rings. It does not cause emphysema.\n\n**Would be correct if** a young patient had liver disease with a tremor, dystonia or psychiatric symptoms and copper rings in the cornea.", "2": "Haemochromatosis causes cirrhosis, diabetes, skin pigmentation and arthropathy. It does not damage the lung.\n\n**Would be correct if** a middle-aged man had liver disease with bronze skin, diabetes and pain in the 2nd and 3rd MCP joints.", "3": "Aspergillus IgE is used to diagnose allergic bronchopulmonary aspergillosis, which gives central bronchiectasis in asthmatics, not panacinar emphysema.\n\n**Would be correct if** an asthmatic had worsening wheeze, fleeting infiltrates, eosinophilia and central bronchiectasis."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0037';
UPDATE questions SET why = '## Ammonia from the gut, unfiltered by the liver

```flow
Gut bacteria break down protein -> AMMONIA
   -> failing liver + portosystemic shunts -> ammonia reaches the BRAIN
   -> astrocyte swelling, altered neurotransmission
   -> confusion, day-night reversal, ASTERIXIS (flap), fetor hepaticus, coma
   => LACTULOSE: acidifies the colon (NH₃ -> NH₄⁺, trapped) and speeds transit
   => add RIFAXIMIN to prevent recurrence
   => FIND THE TRIGGER:
```

| Precipitants: think of ''CONSTIPATED'' causes | Detail |
|---|---|
| CONSTIPATION | Most common, as here |
| Infection, especially SBP | Do a paracentesis |
| GI bleeding | Protein load in the gut |
| Electrolytes: low K, low Na; dehydration, diuretics | Alkalosis increases NH₃ |
| Sedatives, opioids | Avoid them |
| TIPS, hepatocellular carcinoma, portal vein thrombosis | Worsening shunting |

> Key point: hepatic encephalopathy = lactulose, then treat the precipitant. Constipation, infection, bleeding and sedatives are the usual triggers.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0043';
UPDATE questions SET why = '## Direct-acting antivirals cure hepatitis C

```flow
HCV RNA positive (antibody alone means past or present infection)
   -> assess fibrosis: FibroScan, APRI, FIB-4
   -> check HBV (DAAs can REACTIVATE hepatitis B), HIV, drug interactions
   => PANGENOTYPIC DAA, usually 12 weeks:
        SOFOSBUVIR (NS5B polymerase inhibitor)
        + VELPATASVIR or DACLATASVIR (NS5A inhibitors)
        (glecaprevir-pibrentasvir 8 weeks is an alternative)
   => cure = SVR12: undetectable RNA 12 weeks after finishing (over 95%)
   => cirrhosis: keep screening for HCC (ultrasound every 6 months) even after cure
```

| HCV in Pakistan | Detail |
|---|---|
| Prevalence | One of the highest in the world |
| Main routes | Unsafe injections, reused needles and syringes, dental and barber equipment |
| Commonest genotype | 3 |
| Vaccine | None (unlike HBV) |

> Key point: every viraemic patient is offered a 12-week pangenotypic DAA course, sofosbuvir-based in Pakistan. Interferon is obsolete.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0045';
UPDATE questions SET why = '## Tests only work while she is eating gluten

```flow
Gluten (gliadin) -> deamidated by tissue transglutaminase
   -> presented by HLA-DQ2 / DQ8 -> T-cell attack on the small bowel
   -> VILLOUS ATROPHY, crypt hyperplasia, intraepithelial lymphocytes
   -> malabsorption: iron, folate, B12, calcium (osteoporosis), weight loss
   => TESTING (must be ON GLUTEN, at least one meal a day for 6 weeks):
        tTG-IgA (first-line) + TOTAL IgA (2 to 3% are IgA-deficient: false negative)
        IgA-deficient -> IgG-based tests (DGP-IgG or tTG-IgG)
        positive -> DUODENAL BIOPSIES (4 or more, including the bulb) to confirm
   => treat: lifelong strict gluten-free diet; DEXA; pneumococcal vaccine (hyposplenism)
```

| Associations | Detail |
|---|---|
| Dermatitis herpetiformis | Itchy blisters on elbows and knees |
| Type 1 diabetes, autoimmune thyroid disease | Screen them |
| IgA deficiency, Down syndrome | Higher risk |
| Enteropathy-associated T-cell lymphoma | Long-term complication |

> Key point: serology and biopsy turn negative on a gluten-free diet. Reintroduce gluten for 6 weeks before testing.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0046';
UPDATE questions SET stem = 'A 17-year-old boy has a tremor, slurred speech and declining school performance. His ALT is raised, and slit-lamp examination shows a golden-brown ring at the edge of the cornea. Which findings confirm the likely diagnosis?', options = '["High serum ferritin and high transferrin saturation", "Low serum caeruloplasmin and high 24-hour urinary copper", "Low serum alpha-1 antitrypsin", "Positive antimitochondrial antibody", "High serum caeruloplasmin and low urinary copper"]', why = '## Copper that cannot leave the liver

```flow
ATP7B mutation (chromosome 13), autosomal RECESSIVE
   -> copper is not excreted into BILE and not loaded onto caeruloplasmin
   -> copper accumulates in the LIVER: hepatitis, cirrhosis, acute liver failure
      (often with Coombs-negative HAEMOLYSIS)
   -> spills into the BRAIN (basal ganglia): tremor, dysarthria, dystonia,
      parkinsonism, psychiatric change
   -> CORNEA: KAYSER-FLEISCHER rings (Descemet membrane)
   => tests: LOW serum CERULOPLASMIN, HIGH 24-hour URINARY COPPER,
      high hepatic copper on biopsy, ATP7B genetics
   => treat: CHELATION (penicillamine or trientine), then ZINC (blocks gut absorption);
      LIVER TRANSPLANT for acute liver failure
```

| Disease | Key test |
|---|---|
| Wilson | Low caeruloplasmin, high urinary copper |
| Haemochromatosis | High ferritin, transferrin saturation over 45%, HFE gene |
| Alpha-1 antitrypsin deficiency | Low AAT, PiZZ |
| Primary biliary cholangitis | AMA |
| Autoimmune hepatitis | ANA/ASMA, high IgG |

> Key point: young person + liver disease + movement disorder + Kayser-Fleischer rings = Wilson disease. Low caeruloplasmin, high urinary copper.', wrong = '{"0": "Iron overload (haemochromatosis) causes liver disease, diabetes and bronze skin in middle age. It does not cause KF rings or a movement disorder in teenagers.\n\n**Would be correct if** a 50-year-old man had cirrhosis, diabetes, skin pigmentation and arthropathy of the 2nd and 3rd MCP joints.", "2": "AAT deficiency causes liver disease and early emphysema, not neurological disease or corneal rings.\n\n**Would be correct if** a young non-smoker had basal panacinar emphysema and liver disease.", "3": "AMA is the marker of primary biliary cholangitis, a cholestatic disease of middle-aged women.\n\n**Would be correct if** a 50-year-old woman had itching, fatigue and a raised ALP.", "4": "This is the reverse of Wilson disease. Caeruloplasmin is LOW because copper cannot be loaded onto it, and urinary copper is HIGH.\n\n**Would be correct if** the question asked about a pregnant woman or one on oestrogen with cholestasis, where caeruloplasmin rises and urinary copper may be normal."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0050';
UPDATE questions SET why = '## Iron that the gut keeps absorbing

```flow
HFE mutation (C282Y), autosomal RECESSIVE, common in northern Europeans
   -> low HEPCIDIN -> the gut keeps absorbing iron
   -> iron deposits over decades (women later: menstruation protects)
   -> LIVER: fibrosis, CIRRHOSIS, hepatocellular carcinoma
   -> PANCREAS: DIABETES (''bronze diabetes'')
   -> SKIN: bronze or slate-grey pigmentation
   -> JOINTS: arthropathy of 2nd and 3rd MCP joints, chondrocalcinosis
   -> HEART: dilated cardiomyopathy, arrhythmia
   -> PITUITARY: hypogonadism, erectile dysfunction
   => screen: TRANSFERRIN SATURATION over 45% + high ferritin -> HFE genotype
   => TREAT: VENESECTION (500 mL weekly) until ferritin about 50, then lifelong maintenance
   => ferritin over 1,000: assess for cirrhosis (biopsy or elastography)
   => screen first-degree relatives
```

| Condition | Venesection | Chelation (desferrioxamine, deferasirox) |
|---|---|---|
| Hereditary haemochromatosis | FIRST LINE | Only if venesection impossible |
| Transfusional overload (thalassaemia) | Not possible (anaemic) | FIRST LINE |

> Key point: hereditary haemochromatosis is treated by venesection. Chelation is for transfusion-dependent patients such as those with thalassaemia.', wrong = '{"1": "Chelators are expensive and have side effects. They are used when the patient is anaemic and cannot be venesected.\n\n**Would be correct if** this were transfusional iron overload in beta-thalassaemia major, which is common in Pakistan.", "2": "Penicillamine chelates COPPER (Wilson disease), not iron.\n\n**Would be correct if** the diagnosis were Wilson disease with low caeruloplasmin and Kayser-Fleischer rings.", "3": "Diet alone barely changes total body iron in established overload. Advice to avoid iron supplements, vitamin C supplements and raw shellfish is an add-on only.\n\n**Would be correct if** the question asked about lifestyle advice ADDED to venesection: avoid iron and vitamin C supplements and raw shellfish (Vibrio vulnificus).", "4": "Transplantation is for decompensated cirrhosis or liver cancer. He has only mild liver changes, and venesection prevents progression.\n\n**Would be correct if** he had decompensated cirrhosis (ascites, encephalopathy, variceal bleeding) or early hepatocellular carcinoma within transplant criteria."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0051';
UPDATE questions SET stem = 'A 25-year-old woman with hypothyroidism has had fatigue and jaundice for six weeks. ALT is 820 U/L, ALP is mildly raised, IgG is markedly raised, and anti-smooth muscle and antinuclear antibodies are positive. Viral hepatitis serology is negative, caeruloplasmin is normal and she takes no regular drugs. Liver biopsy shows interface hepatitis with plasma cells. What is the most appropriate treatment?', wrong = '{"0": "Ursodeoxycholic acid treats the CHOLESTATIC disease primary biliary cholangitis. It does not control autoimmune liver inflammation.\n\n**Would be correct if** a middle-aged woman had itching, a high ALP and a positive antimitochondrial antibody.", "1": "Tenofovir treats hepatitis B (and HIV). Her viral serology is negative.\n\n**Would be correct if** she had chronic hepatitis B with high viral load and raised ALT, or significant fibrosis.", "2": "Penicillamine chelates copper in Wilson disease. Her caeruloplasmin is normal and the antibody pattern points to autoimmune hepatitis.\n\n**Would be correct if** she had low caeruloplasmin, high urinary copper and Kayser-Fleischer rings.", "4": "Untreated autoimmune hepatitis with this degree of inflammation often progresses to cirrhosis or liver failure. Treatment improves survival markedly.\n\n**Would be correct if** she had very mild disease with only minimal inflammation on biopsy, where some specialists observe closely."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0052';
UPDATE questions SET why = '## Treat the tissue form, then the gut form

```flow
Faecal-oral spread of E. histolytica CYSTS (contaminated water and food)
   -> trophozoites invade the COLON: flask-shaped ulcers, bloody diarrhoea
   -> via the PORTAL VEIN to the LIVER (usually RIGHT lobe, often single)
   -> fever, RUQ pain, tender liver, raised right hemidiaphragm
   -> ''anchovy sauce'' pus (rarely aspirated now)
   -> SEROLOGY positive in over 90%; ultrasound or CT
   => TISSUE amoebicide: METRONIDAZOLE (or tinidazole) for 7 to 10 days
      (most abscesses respond within 72 hours)
   => then LUMINAL amoebicide: DILOXANIDE FUROATE or PAROMOMYCIN
      (clears cysts in the gut, prevents relapse and spread)
   => ASPIRATE only if: no response in 3 to 5 days, very large (over 5 to 10 cm),
      LEFT lobe (risk of rupture into the pericardium), diagnostic doubt
```

| Feature | Amoebic abscess | Pyogenic abscess | Hydatid cyst |
|---|---|---|---|
| Patient | Young man, endemic area | Older, biliary disease, diabetes | Contact with dogs, sheep |
| Number | Usually single, right lobe | Often multiple | Cyst with daughter cysts |
| Test | Serology | Blood cultures, aspirate | Serology, ''water lily'' sign |
| Treatment | Metronidazole + luminal agent | Drainage + antibiotics | Albendazole + PAIR / surgery |

> Key point: amoebic liver abscess responds to metronidazole without drainage in most cases. Always follow with a luminal agent.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0058';
UPDATE questions SET stem = 'A 28-year-old labourer is found collapsed after working in 45 °C heat. His urine is dark brown. Dipstick is strongly positive for blood but microscopy shows no red cells. Creatine kinase is 85,000 U/L, potassium 5.9 mmol/L, calcium 1.9 mmol/L (7.6 mg/dL) and creatinine 190 µmol/L (2.1 mg/dL). What is the most important initial treatment?', why = '## Rhabdomyolysis

```flow
Muscle breakdown (crush, heat, seizures, statins, cocaine, exertion)
   -> myoglobin released
      -> haem pigment: tubular toxicity + cast obstruction + vasoconstriction
      -> AKI
   -> K⁺, phosphate, urate released; CALCIUM deposits in muscle
      -> hyperkalaemia, hyperphosphataemia, early HYPOcalcaemia
   Dipstick "blood" +++ but NO red cells on microscopy = myoglobin
   => EARLY, LARGE-VOLUME isotonic fluid (0.9% saline or balanced)
      target urine 200 to 300 mL/h until CK falls under 5,000
```

| Problem | Management |
|---|---|
| Pigment AKI | IV fluids (key) |
| Hyperkalaemia | Standard protocol |
| Hypocalcaemia | Treat ONLY if symptomatic or severe hyperkalaemia |
| Compartment syndrome | Fasciotomy |

> Key point: in rhabdomyolysis the treatment that protects the kidney is early, generous isotonic fluid; bicarbonate and mannitol have no proven benefit.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0064';
UPDATE questions SET why = '## Post-streptococcal GN versus IgA nephropathy

| Feature | Post-streptococcal GN | IgA nephropathy |
|---|---|---|
| Timing after infection | 1 to 3 weeks (throat), 3 to 6 weeks (skin) | 1 to 2 DAYS (synpharyngitic) |
| C3 | LOW (returns to normal in 6 to 8 weeks) | Normal |
| Age | Children | Young adults |
| Course | Recovery in over 95% of children | Recurrent episodes; 25% ESKD over 20 years |

```flow
Group A strep throat/skin infection
   -> immune complex deposition (subepithelial "humps")
   -> complement activation (ALTERNATIVE pathway: C3 low, C4 normal)
   -> NEPHRITIC: haematuria, red cell casts, oedema, hypertension, oliguria
   => supportive: salt + fluid restriction, loop diuretic, antihypertensive;
      antibiotic only if infection still present
```

If C3 stays low beyond 8 weeks, think of C3 glomerulopathy or lupus and biopsy.

> Key point: nephritis 1 to 3 weeks after strep with low C3 that recovers is post-streptococcal GN; children usually recover fully with supportive care.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0068';
UPDATE questions SET why = '## Small-vessel vasculitis

| Feature | GPA (Wegener) | MPA | EGPA (Churg-Strauss) |
|---|---|---|---|
| ANCA | c-ANCA / PR3 (about 90%) | p-ANCA / MPO | p-ANCA / MPO (about 40%) |
| Upper airway | Sinusitis, crusting, saddle nose | No | Nasal polyps, allergic rhinitis |
| Lung | Cavitating NODULES | Haemorrhage | Asthma, infiltrates |
| Granulomas | Yes | No | Yes + EOSINOPHILIA |
| Kidney | Pauci-immune crescentic GN | Common | Less common |

```flow
Organ-threatening ANCA vasculitis
   -> induction: high-dose steroids + RITUXIMAB (or cyclophosphamide)
   -> plasma exchange only in selected severe cases
   -> maintenance: rituximab (or azathioprine) 18 to 24+ months
   -> PJP prophylaxis (co-trimoxazole)
```

> Key point: sinus disease plus cavitating lung nodules plus glomerulonephritis is granulomatosis with polyangiitis, which is PR3 (c-ANCA) positive.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0071';
UPDATE questions SET stem = 'A 58-year-old man with type 2 diabetes has an eGFR of 48 mL/min/1.73 m² and a urine albumin-to-creatinine ratio of 85 mg/mmol (about 750 mg/g). He takes metformin and ramipril at the maximum dose. Blood pressure is 128/78 mmHg and HbA1c 7.4% (57 mmol/mol). Which drug addition most reduces his risk of kidney failure and cardiovascular death?', why = '## Kidney protection in diabetic kidney disease

```flow
Type 2 diabetes + CKD (albuminuria or eGFR under 60)
   -> 1. ACEi OR ARB at maximum tolerated dose (not both)
   -> 2. SGLT2 inhibitor if eGFR 20 or above (DAPA-CKD, CREDENCE, EMPA-KIDNEY)
         - lowers intraglomerular pressure (tubuloglomerular feedback
           -> afferent constriction)
         - slows eGFR decline, cuts ESKD, heart failure and death
   -> 3. finerenone (non-steroidal MRA) if albuminuria persists
   -> 4. GLP-1 agonist for glucose/weight/CV risk (FLOW trial)
   + statin, BP target, stop smoking
```

| Expected after starting SGLT2i | Detail |
|---|---|
| Small early eGFR dip (up to 3 to 5) | Haemodynamic, not harmful |
| Glycosuria, genital mycotic infection | Advise hygiene |
| Euglycaemic DKA | Stop before surgery/acute illness |

> Key point: on top of maximum ACE inhibitor, an SGLT2 inhibitor is the next step in diabetic kidney disease because it lowers kidney failure, heart failure and death.', wrong = '{"0": "Dual RAS blockade (ACEi + ARB) increased hyperkalaemia and AKI without benefit (ONTARGET, VA NEPHRON-D).\n\n**Would be correct if** he could not tolerate ramipril because of cough, when an ARB REPLACES the ACE inhibitor.", "1": "Sulfonylureas lower glucose but have no kidney or cardiovascular protection and cause hypoglycaemia, which is more likely in CKD.\n\n**Would be correct if** he had symptomatic hyperglycaemia needing rapid, cheap glucose lowering where SGLT2 inhibitors and GLP-1 agonists were unavailable or unaffordable.", "3": "Aliskiren combined with an ACEi/ARB in diabetes increased stroke, hyperkalaemia and AKI (ALTITUDE).\n\n**Would be correct if** a non-diabetic patient with hypertension could take neither ACEi nor ARB and needed a renin inhibitor as monotherapy.", "4": "Pioglitazone causes fluid retention and heart failure, and does not protect the kidney.\n\n**Would be correct if** a patient without heart failure had biopsy-proven NASH (MASH) with type 2 diabetes, where pioglitazone improves liver histology."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0073';
UPDATE questions SET stem = 'A 66-year-old man with long-standing type 2 diabetes and eGFR 45 mL/min/1.73 m² has potassium 6.0 mmol/L, bicarbonate 17 mmol/L, chloride 112 mmol/L and sodium 138 mmol/L. Urine pH is 5.2. Plasma renin and aldosterone are both low. What is the diagnosis?', why = '## Normal anion gap acidosis: which RTA?

Anion gap = 138 - (112 + 17) = 9: NORMAL (hyperchloraemic).

| Feature | Type 1 (distal) | Type 2 (proximal) | Type 4 |
|---|---|---|---|
| Defect | Cannot secrete H⁺ | Cannot reabsorb HCO₃⁻ | Low aldosterone (or resistance) |
| Potassium | LOW | LOW | HIGH |
| Urine pH | Over 5.5 always | Under 5.5 once HCO₃ falls | Under 5.5 |
| Stones | Calcium phosphate stones, nephrocalcinosis | No | No |
| Causes | Sjogren, SLE, amphotericin | Fanconi, myeloma, tenofovir, acetazolamide | DIABETES, ACEi/ARB, NSAIDs, heparin, trimethoprim |

```flow
Diabetic nephropathy -> damaged juxtaglomerular apparatus -> LOW RENIN
   -> LOW ALDOSTERONE -> less K⁺ and H⁺ secretion in collecting duct
   -> hyperkalaemia -> less ammoniagenesis -> mild acidosis
   => stop K-raising drugs, low-K diet, loop/thiazide diuretic,
      fludrocortisone if no hypertension/oedema, K binder
```

> Key point: hyperkalaemic normal-gap acidosis in a diabetic with low renin and aldosterone is type 4 RTA.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0076';
UPDATE questions SET why = '## Euvolaemic hyponatraemia: SIADH

```flow
Low serum osmolality + INAPPROPRIATELY concentrated urine (over 100)
 + urine Na over 30 + euvolaemic + normal TSH and cortisol + no diuretics
   = SIADH (lung cancer, CNS disease, pneumonia, SSRIs, carbamazepine)
   -> SEVERE symptoms (seizures, coma): 150 mL 3% saline bolus,
      repeat to raise Na 4 to 6 mmol/L, then stop
   -> MILD/MODERATE (as here): FLUID RESTRICTION (under 800 mL/day)
      -> then salt tablets + urea, or tolvaptan (caution)
   LIMIT: under 8 to 10 mmol/L in 24 h (under 8 if high ODS risk)
```

| Why limit the rate? | Detail |
|---|---|
| Chronic hyponatraemia (over 48 h) | Brain cells have lost osmolytes to adapt |
| Rapid rise | Water leaves cells → OSMOTIC DEMYELINATION (pons): dysarthria, quadriparesis, locked-in |
| High-risk groups | Alcohol, malnutrition, hypokalaemia, liver disease, Na under 105 |

> Key point: chronic SIADH without severe symptoms is treated with fluid restriction and slow correction, no more than 8 to 10 mmol/L a day, to avoid osmotic demyelination.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0077';
UPDATE questions SET why = '## Renovascular hypertension

| Feature | Atherosclerotic | Fibromuscular dysplasia |
|---|---|---|
| Who | Older, smokers, vascular disease | Young women |
| Site | Ostium/proximal | Mid-distal, "string of beads" |
| Treatment | Medical first (statin, antiplatelet, BP control) | ANGIOPLASTY (good results) |

```flow
Stenosis -> low glomerular perfusion
   -> RENIN-ANGIOTENSIN activation -> hypertension, sodium retention
   -> GFR depends on angiotensin II constricting the EFFERENT arteriole
   => ACE inhibitor removes efferent tone -> GFR falls
      (creatinine rise over 30% suggests bilateral RAS / single kidney)
   Clues: resistant HTN, FLASH pulmonary oedema, asymmetric kidneys,
          bruit, AKI on ACEi
   Imaging: Doppler ultrasound, CT or MR angiography
   Revascularise (stent) only if flash oedema, rapidly declining
   function or refractory HTN (ASTRAL, CORAL: no routine benefit)
```

> Key point: an old arteriopath with resistant hypertension, flash pulmonary oedema and a creatinine rise on an ACE inhibitor has bilateral renal artery stenosis.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0079';
UPDATE questions SET stem = 'A 19-year-old woman with type 1 diabetes has vomiting and abdominal pain. Glucose is 28 mmol/L (504 mg/dL), blood ketones 5.2 mmol/L, pH 7.08, bicarbonate 8 mmol/L and potassium 4.1 mmol/L. She weighs 60 kg. After the first litre of 0.9% saline, which insulin regimen should be started?', why = '## DKA: fluids, insulin, potassium

```flow
Diagnosis: ketones 3+ (or urine 2+), glucose over 11 (or known DM),
           pH under 7.3 or HCO₃ under 15
   -> FLUIDS: 0.9% saline 1 L over 1 h, then 1 L over 2 h, 2 h, 4 h ...
   -> FIXED-RATE IV INSULIN 0.1 unit/kg/h (no bolus)
      + CONTINUE long-acting basal insulin (prevents rebound)
   -> POTASSIUM in fluids:
        K over 5.5: none | 3.5 to 5.5: 40 mmol/L | under 3.5: senior review
   -> glucose falls under 14: add 10% glucose, keep insulin going
      (insulin is for KETONES, not glucose)
   -> targets: ketones fall 0.5/h, HCO₃ rises 3/h, glucose falls 3/h
   -> resolved: pH over 7.3 + ketones under 0.6 -> subcutaneous insulin
      with a meal, stop IV 30 to 60 min later
```

| Danger | Prevention |
|---|---|
| Hypokalaemia | Add K⁺ to fluids from the second bag |
| Cerebral oedema (young) | Avoid over-rapid fluids/osmolality falls |
| Hypoglycaemia | Add 10% glucose under 14 mmol/L |

> Key point: DKA is treated with fluids, a fixed-rate insulin infusion of 0.1 units/kg/hour with basal insulin continued, and careful potassium replacement.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0081';
UPDATE questions SET why = '## HHS versus DKA

| Feature | HHS | DKA |
|---|---|---|
| Who | Older, type 2 | Younger, type 1 |
| Onset | Days | Hours |
| Glucose | Usually over 30 | Over 11 |
| Ketones/pH | Under 3, pH over 7.3 | Over 3, pH under 7.3 |
| Osmolality | Over 320 | Variable |
| Fluid deficit | 100 to 220 mL/kg | Around 100 mL/kg |
| Main risk | Thrombosis, osmotic shifts | Cerebral oedema, hypokalaemia |

```flow
HHS
   -> 0.9% SALINE first (glucose often falls with fluid alone)
   -> aim: osmolality falls 3 to 8 mOsm/kg/h, glucose under 5 mmol/L/h
   -> INSULIN only once glucose stops falling with fluids
      (or ketones over 1): low dose 0.05 units/kg/h
   -> sodium may RISE at first as glucose falls: acceptable if
      osmolality is falling
   -> LMWH prophylaxis; check feet; find trigger (infection, MI)
```

> Key point: HHS is treated first with 0.9% saline; insulin is added at a low dose only when fluids stop lowering the glucose, because rapid osmolar shifts are dangerous.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0082';
UPDATE questions SET stem = 'A 74-year-old man with type 2 diabetes and eGFR 30 mL/min/1.73 m² is found confused and sweaty. Capillary glucose is 1.9 mmol/L (34 mg/dL). He takes glibenclamide. He improves after IV glucose but becomes confused again 3 hours later with glucose 2.4 mmol/L (43 mg/dL). What is the best plan?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0083';
UPDATE questions SET why = '## Hyperthyroidism in pregnancy

| Feature | Propylthiouracil | Carbimazole / methimazole |
|---|---|---|
| First trimester | PREFERRED | Avoid: embryopathy (aplasia cutis, choanal/oesophageal atresia) |
| Second/third trimester | Switch away | Preferred (PTU liver toxicity) |
| Major risk | Severe hepatotoxicity | Agranulocytosis (both) |

```flow
Graves in pregnancy
   -> 1st trimester: PTU, lowest dose, keep FT4 at upper-normal
      (both drugs cross the placenta: over-treatment -> fetal hypothyroidism)
   -> 2nd trimester: switch to carbimazole
   -> TRAb high in late pregnancy -> monitor fetus for thyrotoxicosis
   NEVER radioiodine (destroys fetal thyroid after 10 to 12 weeks)
   Surgery: 2nd trimester only if drugs fail or are not tolerated
```

Warn every patient: sore throat or fever → stop the drug and check a full blood count (agranulocytosis).

> Key point: in the first trimester Graves disease is treated with propylthiouracil; switch to carbimazole from the second trimester.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0086';
UPDATE questions SET why = '## Adrenal crisis

```flow
Known adrenal insufficiency + vomiting/infection/surgery
 OR unexplained shock with low Na, high K, low glucose
   => HYDROCORTISONE 100 mg IV/IM IMMEDIATELY (do not wait for tests;
      take a cortisol sample first if possible)
   => 0.9% saline 1 L over 1 hour, then guided by response
   => glucose (10% dextrose) for hypoglycaemia
   => hydrocortisone 50 mg 6-hourly or 200 mg/24 h infusion
   => at 100 mg/day+ hydrocortisone gives enough mineralocorticoid effect:
      fludrocortisone not needed acutely
   => find trigger; sick day rules + IM emergency kit on discharge
```

| Sick day rules | Detail |
|---|---|
| Fever/illness | Double the hydrocortisone dose |
| Vomiting, cannot take tablets | IM hydrocortisone 100 mg and go to hospital |

> Key point: suspected adrenal crisis is treated immediately with 100 mg hydrocortisone plus saline; never delay steroids for tests.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0091';
UPDATE questions SET why = '## Primary hyperaldosteronism (Conn)

```flow
Resistant hypertension, hypokalaemia, adrenal incidentaloma,
young-onset HTN, or HTN + AF/sleep apnoea
   -> SCREEN: aldosterone-to-renin ratio (ARR)
      (correct K⁺ first; stop MRAs/diuretics if possible;
       ACEi/ARB raise renin -> false negatives; beta-blockers -> false positives)
   -> CONFIRM: saline infusion or captopril/fludrocortisone suppression
   -> CT adrenals
   -> ADRENAL VEIN SAMPLING to lateralise before surgery
      unilateral adenoma -> laparoscopic adrenalectomy
      bilateral hyperplasia (commonest) -> SPIRONOLACTONE / eplerenone
```

| Feature | Primary hyperaldosteronism | Secondary (renal artery stenosis) |
|---|---|---|
| Aldosterone | High | High |
| Renin | SUPPRESSED | HIGH |

> Key point: resistant hypertension with hypokalaemia should be screened for primary hyperaldosteronism with the aldosterone-to-renin ratio.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0093';
UPDATE questions SET stem = 'A 66-year-old man with squamous cell lung cancer is confused, constipated and thirsty. Corrected calcium is 3.6 mmol/L (14.4 mg/dL), PTH is suppressed and creatinine is 150 µmol/L (1.7 mg/dL; baseline 90 µmol/L, 1.0 mg/dL). What is the first treatment?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0098';
UPDATE questions SET why = '## Water deprivation test

| Diagnosis | After water deprivation | After desmopressin |
|---|---|---|
| Normal / primary polydipsia | Concentrates (over 600) | - |
| CRANIAL DI | Stays dilute (under 300) | CONCENTRATES (over 600, rise over 50%) |
| NEPHROGENIC DI | Stays dilute | Stays dilute (kidney resistant) |
| Partial DI | 300 to 600 | Intermediate |

```flow
Polyuria over 3 L/day -> exclude glucose, calcium, potassium causes
   -> serum Na high-normal/high -> DI more likely
   -> serum Na low-normal -> primary polydipsia more likely
   -> water deprivation (or hypertonic saline + copeptin)
CRANIAL causes: head injury, pituitary surgery, tumours (craniopharyngioma),
   sarcoid, histiocytosis -> treat with DESMOPRESSIN
NEPHROGENIC causes: LITHIUM, hypercalcaemia, hypokalaemia, genetic (AVPR2)
   -> treat cause; thiazide, low-salt diet, NSAIDs
```

> Key point: dilute urine after water deprivation that concentrates after desmopressin is cranial diabetes insipidus.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0099';
UPDATE questions SET why = '## MEN syndromes

| Feature | MEN1 (MEN1 gene, menin) | MEN2A (RET) | MEN2B (RET) |
|---|---|---|---|
| Main tumours | PARATHYROID, PANCREAS (gastrinoma, insulinoma), PITUITARY ("3 Ps") | MEDULLARY thyroid, PHAEO, parathyroid | MEDULLARY thyroid, PHAEO, mucosal neuromas, marfanoid |

```flow
Medullary thyroid carcinoma (parafollicular C cells, calcitonin, CEA)
   -> test for RET mutation (about 25% hereditary)
   -> EXCLUDE PHAEOCHROMOCYTOMA before any surgery
      (unrecognised phaeo -> fatal intraoperative crisis)
   -> if phaeo present: alpha-block and REMOVE PHAEO FIRST,
      then total thyroidectomy + central neck dissection
   -> screen relatives for RET: prophylactic thyroidectomy in carriers
```

Medullary carcinoma does not take up iodine: radioiodine has no role.

> Key point: before operating on medullary thyroid carcinoma, exclude phaeochromocytoma (MEN2); if present it is removed first.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0100';
UPDATE questions SET stem = 'A 67-year-old man develops sudden right arm and face weakness with expressive dysphasia. He was last seen well 2 hours ago. Blood pressure is 172/96 mmHg, glucose 6.8 mmol/L (122 mg/dL) and non-contrast CT head shows no haemorrhage. CT angiography shows no large-vessel occlusion. He takes no anticoagulant. What is the most appropriate treatment?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0101';
UPDATE questions SET why = '## Myasthenia gravis versus Lambert-Eaton

| Feature | Myasthenia gravis | Lambert-Eaton |
|---|---|---|
| Target | Postsynaptic ACh receptor (or MuSK) | Presynaptic voltage-gated CALCIUM channel |
| Weakness | FATIGABLE; ocular, bulbar, proximal | Proximal legs, IMPROVES with repeated effort |
| Reflexes | Normal | Reduced, increase after exercise |
| Autonomic | No | Dry mouth, impotence |
| Association | THYMOMA (10 to 15%), thymic hyperplasia | Small-cell lung cancer |
| Repetitive stimulation | Decrement | INCREMENT |

```flow
Myasthenia
   -> AChR antibodies (85% generalised) -> MuSK if negative
   -> CT chest: thymoma -> thymectomy (also helps non-thymomatous
      generalised MG in under-65s)
   -> PYRIDOSTIGMINE (symptomatic) -> steroids, azathioprine
   -> CRISIS: IVIG or plasma exchange, FVC monitoring
   Avoid: aminoglycosides, macrolides, fluoroquinolones, magnesium, beta-blockers
```

> Key point: fatigable ocular and bulbar weakness is myasthenia gravis; test for AChR antibodies and image the chest for thymoma.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0107';
UPDATE questions SET why = '## Parkinson disease

```flow
Loss of dopaminergic neurons in SUBSTANTIA NIGRA pars compacta
   (Lewy bodies: alpha-synuclein)
   -> bradykinesia + (rest tremor or rigidity) +/- postural instability
   -> ASYMMETRIC onset; good response to levodopa
   => motor symptoms affecting quality of life:
      LEVODOPA + carbidopa/benserazide (blocks peripheral conversion
      -> less nausea, more reaches brain): MOST EFFECTIVE
   => alternatives: dopamine agonists (ropinirole, pramipexole; impulse
      control disorders), MAO-B inhibitors (rasagiline)
   => long term: wearing-off, dyskinesias -> COMT inhibitor, apomorphine,
      deep brain stimulation
```

| Parkinsonism red flags (Parkinson-plus) | Detail |
|---|---|
| Early falls, vertical gaze palsy | Progressive supranuclear palsy |
| Early autonomic failure, cerebellar signs | Multiple system atrophy |
| Early dementia, hallucinations | Dementia with Lewy bodies |
| Symmetrical, on antipsychotics | Drug-induced |

> Key point: levodopa with a decarboxylase inhibitor is the most effective treatment for motor symptoms of Parkinson disease.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0109';
UPDATE questions SET wrong = '{"0": "Topiramate is teratogenic and needs effective contraception, conflicting with her pregnancy plans.\n\n**Would be correct if** she were using reliable contraception and not planning pregnancy, with asthma ruling out propranolol.", "1": "Valproate carries a high risk of neural tube defects and developmental delay.\n\n**Would be correct if** a man over 55 with migraine had failed propranolol, amitriptyline and topiramate (since 2024, UK rules restrict valproate in younger men too).", "2": "Regular opioids cause medication-overuse headache and dependence.\n\n**Would be correct if** the question were about short-term severe pain where other analgesics were contraindicated, not migraine.", "3": "Daily ergotamine causes ergotism, vasospasm and medication-overuse headache.\n\n**Would be correct if** the question were about an occasional acute attack in a patient without vascular disease when triptans fail (now rarely used)."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0111';
UPDATE questions SET why = '## Trigeminal autonomic cephalalgias

| Feature | Cluster | Paroxysmal hemicrania | SUNCT |
|---|---|---|---|
| Duration | 15 to 180 min | 2 to 30 min | Seconds |
| Frequency | 1 to 8/day, in bouts | Over 5/day | Many/day |
| Treatment | O₂, SC triptan; VERAPAMIL prevention | INDOMETHACIN (diagnostic) | Lamotrigine |

```flow
Cluster: young men, smokers; strictly unilateral orbital pain;
   ipsilateral lacrimation, red eye, rhinorrhoea, ptosis/miosis (Horner);
   RESTLESS (unlike migraine); alcohol triggers; circadian
   => ACUTE: high-flow 100% O₂ for 15 min, SC sumatriptan 6 mg
      or intranasal zolmitriptan
   => TRANSITIONAL: prednisolone, greater occipital nerve block
   => PREVENTION during bout: VERAPAMIL (ECG monitoring), lithium
```

Oral drugs are too slow for a 45-minute attack.

> Key point: cluster headache attacks are treated with high-flow oxygen or subcutaneous sumatriptan; verapamil prevents attacks during a bout.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0112';
UPDATE questions SET why = '## Facial nerve palsy: upper or lower motor neuron?

| Feature | LMN (Bell palsy) | UMN (stroke) |
|---|---|---|
| Forehead | INVOLVED | SPARED (bilateral cortical supply) |
| Onset | Hours, often noticed on waking | Sudden, with other deficits |

```flow
Acute isolated LMN facial palsy, no other cause
   = BELL PALSY (idiopathic, probably HSV-related)
   => PREDNISOLONE 50 mg 10 days (or 60 mg taper) within 72 h
      (improves full recovery)
   => EYE CARE: lubricating drops, tape eyelid at night (exposure keratitis)
   => antivirals only with steroids in severe cases (small/uncertain benefit)
   => 70 to 85% recover fully; refer if no improvement in 3 weeks
Ramsay Hunt: vesicles in ear/palate + palsy (+/- deafness, vertigo)
   -> prednisolone + ACICLOVIR; worse prognosis
```

> Key point: Bell palsy (forehead involved) is treated with prednisolone within 72 hours and eye protection.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0118';
UPDATE questions SET stem = 'A 32-year-old woman with heavy periods is tired. Haemoglobin is 8.6 g/dL, MCV 68 fL, ferritin 6 µg/L. Coeliac serology is negative. She has no GI symptoms. She is started on ferrous sulfate. When should the haemoglobin be rechecked, and what rise is expected?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0121';
UPDATE questions SET why = '## Autoimmune haemolytic anaemia

| Feature | WARM | COLD |
|---|---|---|
| Antibody | IgG | IgM (complement) |
| Temperature | 37 °C | Under 37 °C (agglutinates in cold) |
| DAT | IgG +/- C3 | C3 only |
| Causes | Idiopathic, SLE, CLL, lymphoma, methyldopa | Mycoplasma, EBV, lymphoma |
| Site of destruction | SPLEEN (extravascular): spherocytes | Liver/intravascular |
| Treatment | STEROIDS → rituximab → splenectomy | Avoid cold, rituximab; steroids don''t work |

```flow
Haemolysis: high retics, unconjugated bilirubin, LDH, low haptoglobin
   -> DAT positive -> autoimmune
   -> warm (IgG) -> PREDNISOLONE 1 mg/kg (response in 2 to 3 weeks)
      + folic acid; treat cause; VTE prophylaxis
   -> relapse/refractory -> RITUXIMAB -> splenectomy
```

> Key point: warm (IgG) autoimmune haemolytic anaemia is treated first with prednisolone; cold agglutinin disease is managed by avoiding cold and with rituximab.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0123';
UPDATE questions SET why = '## Microangiopathic haemolytic anaemia (MAHA)

| Feature | TTP | HUS | DIC |
|---|---|---|---|
| Cause | LOW ADAMTS13 (autoantibody) → ultra-large vWF multimers | Shiga toxin (E. coli O157), or complement (atypical) | Sepsis, trauma, APL, obstetric |
| Main organs | BRAIN, fever | KIDNEY | Everywhere, bleeding |
| PT/APTT | NORMAL | Normal | PROLONGED, low fibrinogen |

```flow
Low platelets + MAHA (schistocytes) + normal clotting
   -> think TTP (PLASMIC score) -> ADAMTS13 sample but DO NOT WAIT
   => urgent PLASMA EXCHANGE (removes antibody, replaces ADAMTS13)
      + methylprednisolone + CAPLACIZUMAB (anti-vWF) + rituximab
   => AVOID PLATELET TRANSFUSION (can fuel thrombosis) unless
      life-threatening bleeding
   untreated mortality about 90%; treated about 10 to 20%
```

> Key point: TTP (MAHA, low platelets, normal clotting, neurological signs) needs urgent plasma exchange; platelet transfusion is avoided.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0127';
UPDATE questions SET stem = 'A 72-year-old man has a routine blood test showing lymphocytes of 28 × 10⁹/L. He is well, with small painless cervical nodes. Haemoglobin and platelets are normal. The film shows small mature lymphocytes and smudge cells; flow cytometry shows CD5, CD19, CD23 positivity. What is the best management now?', why = '## CLL

```flow
Clonal B cells (CD5+, CD19+, CD23+, weak surface Ig) over 5 × 10⁹/L
   -> often found by chance; smudge cells on film
   -> Binet / Rai staging
   => EARLY, asymptomatic: WATCH AND WAIT (no survival benefit from early treatment)
   => TREAT if ACTIVE disease:
      B symptoms (fever, night sweats, weight loss),
      marrow failure (Hb under 10, platelets under 100),
      massive/progressive nodes or spleen,
      lymphocyte doubling under 6 months,
      autoimmune cytopenia not responding to steroids
   => BTK inhibitors (ibrutinib, acalabrutinib), venetoclax + obinutuzumab;
      check TP53/del(17p) (poor response to chemotherapy)
```

| Complications | |
|---|---|
| Hypogammaglobulinaemia → infections | |
| Warm AIHA, ITP | |
| Richter transformation (to high-grade lymphoma) | |

> Key point: early asymptomatic CLL is managed by watch and wait; treatment starts only for active disease.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0132';
UPDATE questions SET why = '## Hodgkin versus non-Hodgkin lymphoma

| Feature | Hodgkin | Non-Hodgkin (e.g. DLBCL) |
|---|---|---|
| Age | Bimodal: 20s and over 60 | Older |
| Cells | REED-STERNBERG (CD15+, CD30+) | B cells (CD20+) mostly |
| Spread | Contiguous node groups | Non-contiguous, extranodal |
| Associations | EBV | EBV, HIV, H. pylori (MALT) |
| Treatment | ABVD +/- radiotherapy; BEACOPP for advanced | R-CHOP |

```flow
Hodgkin: staging PET-CT (Ann Arbor; B symptoms = fever, night sweats,
   over 10% weight loss in 6 months)
   -> ABVD (early: 2 to 3 cycles + involved-site RT)
   -> PET-guided escalation; brentuximab (anti-CD30), PD-1 inhibitors
   Long-term risks: second cancers (breast after mediastinal RT),
   bleomycin LUNG fibrosis, doxorubicin CARDIOTOXICITY, infertility
```

Alcohol-induced node pain is rare but classic for Hodgkin.

> Key point: Reed-Sternberg cells (CD15, CD30) mean Hodgkin lymphoma, treated with ABVD with or without radiotherapy.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0134';
UPDATE questions SET why = '## Bleeding disorders

| Disorder | Platelets | PT | APTT | Bleeding |
|---|---|---|---|---|
| HAEMOPHILIA A (VIII) / B (IX) | Normal | Normal | PROLONGED | Joints, muscles (deep) |
| von Willebrand disease | Normal (function low) | Normal | Normal/prolonged | Mucosal |
| Vitamin K deficiency / warfarin | Normal | PROLONGED | +/- | |
| DIC | LOW | Prolonged | Prolonged | |

```flow
X-linked recessive: affected boys, carrier mothers, maternal uncles
   -> severe (under 1%): spontaneous HAEMARTHROSES -> arthropathy
   => acute bleed: FACTOR VIII concentrate (recombinant) promptly
   => prophylaxis: regular factor VIII or EMICIZUMAB (mimics VIII)
   => mild: DESMOPRESSIN (releases stored VIII and vWF)
   => inhibitors (antibodies to VIII): bypassing agents, emicizumab
   AVOID: IM injections, NSAIDs/aspirin
```

Mixing study: APTT CORRECTS with normal plasma → factor deficiency; does NOT correct → inhibitor (e.g. lupus anticoagulant, acquired haemophilia).

Where recombinant factor VIII is not available, as in much of Pakistan, plasma-derived factor VIII concentrate is used, and cryoprecipitate only if no concentrate can be had.

> Key point: a haemarthrosis in haemophilia A is treated immediately with factor VIII concentrate; avoid IM injections and aspirin.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0140';
UPDATE questions SET stem = 'A 14-year-old boy in Karachi has 9 days of stepwise rising fever, headache, abdominal pain and constipation. Pulse is 84/min at 39.8 °C. Blood culture grows Salmonella Typhi resistant to ampicillin, chloramphenicol, co-trimoxazole, fluoroquinolones and ceftriaxone. He is not vomiting and has no complications. What is the most appropriate oral treatment?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0141';
UPDATE questions SET why = '## Falciparum malaria

| SEVERE if any | Detail |
|---|---|
| Impaired consciousness, seizures | Cerebral malaria |
| Parasitaemia over 2% (non-immune) to 10% | |
| Hypoglycaemia, acidosis, lactate over 5 | |
| AKI, jaundice, severe anaemia (Hb under 7) | |
| Shock, pulmonary oedema/ARDS, bleeding/DIC | |
| Haemoglobinuria (blackwater fever) | |

```flow
SEVERE -> IV ARTESUNATE 2.4 mg/kg at 0, 12, 24 h then daily
   (faster parasite clearance and lower mortality than quinine:
    SEAQUAMAT, AQUAMAT)
   -> switch to full oral ACT once able to eat (at least 24 h IV)
   -> check glucose often; ICU; monitor for delayed haemolysis
UNCOMPLICATED -> oral ACT (artemether-lumefantrine)
VIVAX/OVALE -> chloroquine (where sensitive) or ACT
   + PRIMAQUINE for liver hypnozoites (check G6PD)
```

> Key point: severe falciparum malaria is treated with IV artesunate, followed by a full oral artemisinin combination once the patient can eat.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0143';
UPDATE questions SET stem = 'A 38-year-old man with untreated HIV (CD4 40 cells/µL) has 3 weeks of progressive breathlessness and dry cough. Oxygen saturation drops from 93% to 84% on walking. PaO₂ on air is 8.1 kPa (61 mmHg). Chest X-ray shows bilateral perihilar interstitial shadowing. Induced sputum PCR is positive for Pneumocystis jirovecii. What is the best treatment?', why = '## Pneumocystis pneumonia (PJP)

```flow
HIV with CD4 under 200 (or steroids, transplant, chemo)
   -> subacute breathlessness, DRY cough, fever
   -> EXERCISE DESATURATION (classic), often normal chest exam
   -> CXR: bilateral perihilar ground-glass (may be normal);
      PNEUMOTHORAX risk
   -> diagnosis: induced sputum/BAL (PCR, silver stain), beta-D-glucan
   => HIGH-DOSE CO-TRIMOXAZOLE (IV or oral) 21 days
   => + PREDNISOLONE if PaO₂ under 9.3 kPa (70 mmHg) or A-a gradient
      over 4.7 kPa: reduces death and ventilation
   => alternatives: primaquine + clindamycin, atovaquone, pentamidine
   => start ART within 2 weeks; then secondary prophylaxis until CD4 over 200
```

> Key point: PJP with hypoxia (PaO₂ under 9.3 kPa) is treated with high-dose co-trimoxazole plus prednisolone.', wrong = '{"0": "Co-trimoxazole is right, but with PaO₂ under 9.3 kPa adding steroids reduces mortality.\n\n**Would be correct if** his PaO₂ were 11 kPa with only mild disease.", "1": "Pneumocystis lacks ergosterol in its membrane, so azoles do not work.\n\n**Would be correct if** he had oral or oesophageal candidiasis, or cryptococcal maintenance therapy.", "2": "These cover typical and atypical bacterial pneumonia, not Pneumocystis.\n\n**Would be correct if** he had community-acquired lobar pneumonia with productive cough and a high CD4.", "4": "ART without treating PJP leaves a life-threatening infection untreated, and early ART may provoke IRIS.\n\n**Would be correct if** he had no active opportunistic infection, when ART is started at once."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0148';
UPDATE questions SET stem = 'A 55-year-old man with diabetes has a red, swollen thigh after a small abrasion 2 days ago. The pain is far worse than the visible skin changes suggest. There is crepitus, dusky skin and blisters. He is febrile, pulse 124/min, BP 88/54 mmHg. What is the most important treatment?', why = '## Necrotising soft tissue infection

| Clue | Detail |
|---|---|
| Pain OUT OF PROPORTION to skin findings | Earliest sign |
| Rapid spread, skin anaesthesia, bullae, dusky/black skin | Late |
| Crepitus (gas) | Type I (polymicrobial) or clostridial |
| Shock, high CRP, low sodium (LRINEC score) | |

```flow
Type I: polymicrobial (diabetes, perineum = Fournier gangrene)
Type II: Group A Strep (+/- S. aureus), healthy people, toxic shock
   => SURGEON NOW: radical DEBRIDEMENT (diagnostic + therapeutic),
      repeat look within 24 h; delay is the main cause of death
   => IV broad-spectrum: e.g. piperacillin-tazobactam (or meropenem)
      + CLINDAMYCIN (stops toxin synthesis) +/- vancomycin (MRSA)
   => sepsis resuscitation, ICU; IVIG in streptococcal toxic shock
```

Imaging must not delay surgery.

> Key point: necrotising fasciitis is a surgical emergency: immediate debridement plus broad-spectrum IV antibiotics including clindamycin.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0149';
UPDATE questions SET why = '## Glandular fever (EBV)

```flow
EBV infects B cells via CD21 -> CYTOTOXIC T cells respond
   (= ATYPICAL LYMPHOCYTES on film)
   -> fever, exudative pharyngitis, POSTERIOR cervical nodes,
      splenomegaly, hepatitis, fatigue (weeks)
   -> Monospot (heterophile antibodies); EBV VCA IgM if negative/young
   => SUPPORTIVE: rest, fluids, paracetamol
   => AVOID CONTACT SPORT for 3 to 4 weeks (or until spleen normal):
      splenic rupture risk
   => STEROIDS only for airway obstruction, severe haemolysis or
      thrombocytopenia
   AMOXICILLIN/ampicillin -> widespread maculopapular RASH (not true allergy)
```

Complications: airway obstruction, splenic rupture, haemolysis (cold agglutinins), later Burkitt and Hodgkin lymphoma, nasopharyngeal carcinoma.

> Key point: in infectious mononucleosis, avoid contact sports for at least 3 to 4 weeks, and until the spleen is no longer enlarged, because of splenic rupture risk; avoid amoxicillin, which causes a rash.', wrong = '{"0": "This is viral; amoxicillin causes a characteristic rash in EBV infection.\n\n**Would be correct if** this were group A streptococcal tonsillitis (high Centor score, negative Monospot), when penicillin V is preferred.", "1": "Aciclovir does not change the course of infectious mononucleosis.\n\n**Would be correct if** this were HSV encephalitis, or shingles or chickenpox in an adult.", "2": "Steroids are reserved for complications.\n\n**Would be correct if** the tonsils were so enlarged that they threatened the airway.", "4": "Splenic rupture can occur with minor trauma in the first weeks.\n\n**Would be correct if** this were an uncomplicated viral pharyngitis without splenomegaly."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0155';
UPDATE questions SET stem = 'A 32-year-old man waded through flood water in Karachi 10 days ago. He now has high fever, severe calf pain, conjunctival suffusion, deep jaundice and reduced urine output. Creatinine is 340 µmol/L (3.8 mg/dL), bilirubin 280 µmol/L (16.4 mg/dL), and transaminases only mildly raised. What is the most likely diagnosis and treatment?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0157';
UPDATE questions SET why = '## Occupational exposure

```flow
Sharps injury / mucosal splash
   -> WASH with soap and running water; encourage gentle bleeding;
      do NOT scrub or suck
   -> REPORT; risk assess: source HIV/HBV/HCV status, injury type
      (hollow, deep, visible blood, high viral load = higher risk)
   -> HIV PEP: start AS SOON AS POSSIBLE (ideally within 1 h,
      not after 72 h), 28 days
      e.g. tenofovir + emtricitabine + dolutegravir/raltegravir
   -> baseline HIV test of the worker (do not delay PEP for result)
   -> HBV: vaccine booster/HBIG depending on worker''s immunity
   -> HCV: no PEP; test at 6 and 12 weeks, treat early infection
   -> follow-up HIV test at 6 weeks after PEP ends (4th-gen)
```

| Risk of transmission (per exposure, untreated) | Detail |
|---|---|
| HBV (e-antigen positive) | Up to 30% |
| HCV | About 2% |
| HIV | About 0.3% |

> Key point: after a high-risk needle-stick, wash the wound and start HIV PEP as soon as possible, ideally within an hour and no later than 72 hours, for 28 days.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0158';
UPDATE questions SET stem = 'A 55-year-old man wakes with an exquisitely painful, red, swollen first metatarsophalangeal joint. He drinks beer most evenings and takes hydrochlorothiazide. Joint aspiration shows needle-shaped, negatively birefringent crystals and no organisms. eGFR is normal and he has no peptic ulcer history. What is the best treatment now?', why = '## Gout: treat the attack, then lower urate

```flow
Monosodium urate crystals (NEEDLE-shaped, NEGATIVELY birefringent)
   triggers: alcohol (beer), purine-rich food, THIAZIDE/loop diuretics,
   low-dose aspirin, dehydration, surgery, ciclosporin
ACUTE ATTACK
   => NSAID (+ PPI) or low-dose COLCHICINE (500 micrograms 2 to 4 times daily)
   => steroids (oral or intra-articular) if these are unsuitable
   => rest, ice; continue urate-lowering therapy if already on it
URATE-LOWERING THERAPY (ULT): recurrent attacks, tophi, erosions, CKD, stones
   => ALLOPURINOL (start low, titrate), target urate under 360 µmol/L (6 mg/dL)
      (under 300 if tophi); FEBUXOSTAT second-line
   => cover with colchicine for up to 6 months (flares on starting)
   => switch thiazide to losartan if possible
```

| Crystal | Shape | Birefringence |
|---|---|---|
| Urate (gout) | Needle | NEGATIVE |
| Calcium pyrophosphate | Rhomboid | Weakly POSITIVE |

> Key point: acute gout is treated with an NSAID or colchicine; urate-lowering therapy such as allopurinol is for long-term prevention.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0161';
UPDATE questions SET stem = 'An 80-year-old woman develops an acutely swollen, warm left knee 3 days after a hip fracture repair. Aspiration shows rhomboid-shaped, weakly positively birefringent crystals and no organisms. X-ray shows linear calcification of the menisci. Which blood tests look for a metabolic disorder associated with this condition?', options = '["Anti-CCP antibodies", "HLA-B27", "Serum calcium, magnesium, phosphate, ferritin and TSH", "Serum urate", "ANCA"]', updated_at = unixepoch() * 1000 WHERE id = 'MED-0163';
UPDATE questions SET why = '## Rheumatoid arthritis: treat early, treat to target

```flow
Inflammatory symmetrical small-joint polyarthritis
   + RF / ANTI-CCP (more specific, predicts erosions)
   -> refer urgently: "window of opportunity"
   => conventional DMARD within 3 months:
      METHOTREXATE (weekly!) + FOLIC ACID (on a different day)
      or leflunomide/sulfasalazine; hydroxychloroquine for mild disease
   => short-term BRIDGING steroid while DMARD takes effect
   => measure DAS28 monthly; TARGET remission/low activity
   => inadequate after 2 csDMARDs -> BIOLOGIC (anti-TNF, abatacept,
      tocilizumab, rituximab) or JAK inhibitor
```

| Methotrexate | Detail |
|---|---|
| Toxicity | Marrow suppression, hepatotoxicity, pneumonitis, mouth ulcers |
| Monitoring | FBC, LFT, U&E every 2 weeks then 3-monthly |
| Pregnancy | Teratogenic: stop 3 months before conception (both partners advised) |
| Interaction | TRIMETHOPRIM/co-trimoxazole → marrow toxicity |

> Key point: methotrexate (weekly, with folic acid) is the first-line DMARD for active rheumatoid arthritis, with a short steroid bridge.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0164';
UPDATE questions SET stem = 'A 68-year-old man on weekly methotrexate for rheumatoid arthritis is given co-trimoxazole by a GP for a urinary tract infection. A week later he has mouth ulcers, fever and bruising. White count is 0.8 × 10⁹/L and platelets 22 × 10⁹/L. What is the antidote?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0165';
UPDATE questions SET why = '## Psoriatic arthritis

| Pattern | Detail |
|---|---|
| DIP joint disease | With NAIL changes (pitting, onycholysis) |
| Asymmetrical oligoarthritis | Commonest |
| Symmetrical polyarthritis | RA-like but RF negative |
| Spondylitis | Axial |
| ARTHRITIS MUTILANS | Telescoping fingers |

```flow
Features: DACTYLITIS (sausage digit), ENTHESITIS, nail disease
X-ray: "PENCIL-IN-CUP", periostitis, erosions with new bone
   => NSAIDs, intra-articular steroids
   => METHOTREXATE (also helps skin), leflunomide, sulfasalazine
   => biologics: anti-TNF, anti-IL-17 (secukinumab), anti-IL-23,
      JAK inhibitors, apremilast
   => avoid systemic steroids: withdrawal FLARES psoriasis (pustular)
   => hydroxychloroquine may WORSEN psoriasis
```

> Key point: psoriatic arthritis (DIP disease, dactylitis, nail changes, pencil-in-cup) is treated with methotrexate, then biologics.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0168';
UPDATE questions SET difficulty = 'easy', stem = 'A 24-year-old woman has 3 months of arthralgia, a photosensitive malar rash sparing the nasolabial folds, mouth ulcers and pleuritic chest pain. ANA is positive at 1:640. Which antibody, specific for SLE, rises with disease activity, especially lupus nephritis?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0169';
UPDATE questions SET why = '## Systemic sclerosis

| Feature | Limited cutaneous | Diffuse cutaneous |
|---|---|---|
| Skin | Distal to elbows/knees, face | Proximal limbs, trunk |
| Antibody | Anti-CENTROMERE | Anti-Scl-70, anti-RNA polymerase III |
| Organ | Pulmonary HYPERTENSION (late) | ILD, RENAL CRISIS (early) |
| Features | CREST: calcinosis, Raynaud''s, oesophageal dysmotility, sclerodactyly, telangiectasia | |

```flow
SCLERODERMA RENAL CRISIS
   risk: diffuse disease, anti-RNA pol III, HIGH-DOSE STEROIDS
   -> malignant hypertension, AKI, MAHA, headache, retinopathy
   => ACE INHIBITOR (captopril), even if creatinine rises
      (transformed survival from 10% to over 70%)
   => add CCB etc. if needed; dialysis may be temporary
   => avoid high-dose steroids in diffuse SSc (prednisolone over 15 mg)
```

> Key point: scleroderma renal crisis is treated with an ACE inhibitor, continued despite rising creatinine; high-dose steroids are a trigger.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0171';
UPDATE questions SET why = '## Osteoporosis

```flow
T-score -2.5 or below, OR a FRAGILITY FRACTURE (fall from standing)
   -> exclude secondary causes: steroids, hypogonadism, hyperthyroidism,
      hyperparathyroidism, myeloma, coeliac, vitamin D deficiency, CKD
   -> FRAX for 10-year fracture risk
   => first-line: ORAL BISPHOSPHONATE (ALENDRONATE 70 mg weekly,
      risedronate): fasting, upright 30 min, full glass of water
   => intolerant/can''t stay upright: IV ZOLEDRONATE yearly, DENOSUMAB
   => VERY HIGH risk (multiple vertebral fractures): ANABOLIC first
      (teriparatide, romosozumab), then antiresorptive
   => replete calcium/vitamin D; falls prevention
```

| Bisphosphonate risks | Detail |
|---|---|
| Oesophagitis | Take upright with water |
| Osteonecrosis of the jaw | Dental check before starting |
| Atypical femoral fracture | Drug holiday after 5 years (oral) |

> Key point: after a fragility fracture with osteoporosis, an oral bisphosphonate such as alendronate is first-line, with calcium and vitamin D if needed.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0176';
UPDATE questions SET why = '## Paget disease

```flow
Increased, DISORGANISED bone turnover:
   osteoclastic (lytic) -> mixed -> osteoblastic (sclerotic)
   -> bigger, weaker, vascular bone
   Sites: pelvis, skull, spine, femur, tibia
   ISOLATED HIGH ALP; calcium and phosphate NORMAL
   Complications:
      bone pain, BOWING, fractures, OA, DEAFNESS (VIII nerve),
      cord/nerve compression, high-output heart failure,
      OSTEOSARCOMA (under 1%), hypercalcaemia if immobilised
   => BISPHOSPHONATE for PAIN: single IV ZOLEDRONATE (long remission)
      or oral risedronate; simple analgesia
   => surgery for fractures/deformity/OA
```

| Condition | Calcium | Phosphate | ALP | PTH |
|---|---|---|---|---|
| Osteoporosis | N | N | N | N |
| Paget | N | N | HIGH | N |
| Osteomalacia | LOW | LOW | HIGH | HIGH |
| Primary hyperparathyroidism | HIGH | LOW | N/high | HIGH |

> Key point: Paget disease shows an isolated raised ALP with normal calcium; symptomatic bone pain is treated with a bisphosphonate such as IV zoledronate.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0177';
UPDATE questions SET stem = 'A 70-year-old farmer has a slowly growing, pearly, rolled-edge nodule with telangiectasia and a central ulcer near his nasolabial fold for 18 months. There are no enlarged lymph nodes. What is the best treatment?', why = '## Skin cancers

| Feature | BCC | SCC | Melanoma |
|---|---|---|---|
| Look | PEARLY, rolled edge, telangiectasia, central ulcer (rodent ulcer) | Keratotic, ulcerated, crusted, grows over weeks | Pigmented, ABCDE |
| Spread | Local invasion; METASTASIS VERY RARE | Can metastasise (lips, ears, immunosuppressed) | High metastatic risk |
| Precursor | None | ACTINIC keratosis, Bowen | Naevi |

```flow
BCC
   => SURGICAL EXCISION with 4 mm margin
   => MOHS surgery: high-risk FACE sites (nose, eyes, lips),
      recurrent, ill-defined (tissue-sparing, highest cure)
   => superficial BCC: imiquimod, 5-FU, PDT, curettage
   => advanced: vismodegib (Hedgehog inhibitor)
```

> Key point: basal cell carcinoma is locally invasive but rarely metastasises; treat by excision, with Mohs surgery for high-risk facial sites.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0182';
UPDATE questions SET why = '## Plaque psoriasis: step-up

```flow
Mild to moderate (limited BSA)
   => TOPICAL: potent CORTICOSTEROID once daily + VITAMIN D ANALOGUE
      (calcipotriol) once daily (or combined product) for up to 4 weeks
      -> then vitamin D alone twice daily
      -> then coal tar / dithranol
   => scalp: potent steroid shampoo/lotion
   => face, flexures: mild steroid or calcineurin inhibitor (tacrolimus)
Moderate to severe (PASI over 10, BSA over 10%, special sites)
   => PHOTOTHERAPY (narrowband UVB)
   => SYSTEMIC: METHOTREXATE, ciclosporin, acitretin
   => BIOLOGICS: anti-TNF, anti-IL-17, anti-IL-23
```

| Triggers | Detail |
|---|---|
| Drugs | LITHIUM, BETA-BLOCKERS, antimalarials, NSAIDs |
| Steroid WITHDRAWAL | Pustular flare |
| Strep throat | GUTTATE psoriasis (children) |

> Key point: limited plaque psoriasis is treated with a potent topical steroid plus a vitamin D analogue.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0183';
UPDATE questions SET why = '## Acne ladder

```flow
Mild (comedones): TOPICAL RETINOID (adapalene) +/- BENZOYL PEROXIDE
Moderate (papules/pustules): + topical clindamycin
   or ORAL TETRACYCLINE (doxycycline, lymecycline) up to 3 months
   + topical retinoid/BPO (avoid antibiotic monotherapy: resistance)
   women: combined pill (co-cyprindiol) as alternative
Severe (nodules, cysts, SCARRING) or failed treatment:
   => ORAL ISOTRETINOIN (specialist)
```

| Isotretinoin | Detail |
|---|---|
| TERATOGENIC | Pregnancy Prevention Programme; contraception from 1 month before to 1 month after |
| Mucocutaneous dryness | Emollients, lip balm |
| Lipids, LFTs | Check before and during |
| Mood changes | Ask about depression and suicidal thoughts |
| Avoid | Tetracyclines (benign intracranial hypertension), vitamin A |

> Key point: isotretinoin is highly teratogenic and requires a pregnancy prevention programme; it must not be combined with tetracyclines.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0185';
UPDATE questions SET why = '## Severe cutaneous adverse reactions

| Feature | SJS | SJS/TEN overlap | TEN |
|---|---|---|---|
| Detachment | Under 10% | 10 to 30% | Over 30% |

```flow
Drug 4 days to 8 weeks before (ALLOPURINOL, CARBAMAZEPINE, lamotrigine,
   phenytoin, sulfonamides/co-trimoxazole, nevirapine, NSAIDs)
   -> fever, flu-like prodrome -> painful dusky macules, blisters,
      MUCOSAL erosions (2+ sites), Nikolsky positive
   => STOP THE CULPRIT DRUG IMMEDIATELY (biggest effect on survival)
   => BURNS/ICU: fluids, warmth, wound care, nutrition, analgesia,
      eye care (ophthalmology daily), infection surveillance
   => SCORTEN predicts mortality; ciclosporin/IVIG sometimes used
   => never re-challenge; avoid related drugs (cross-reactivity:
      carbamazepine, phenytoin, oxcarbazepine)
   Prevention: HLA-B*15:02 testing before carbamazepine in
   South/South-East Asian ancestry
```

> Key point: in SJS/TEN, stop the culprit drug immediately and manage in a burns or ICU unit; aromatic anticonvulsants cross-react.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0188';
UPDATE questions SET why = '## Blistering diseases

| Feature | Bullous pemphigoid | Pemphigus vulgaris |
|---|---|---|
| Age | ELDERLY | Middle age |
| Blisters | TENSE, itchy | FLACCID, erosions |
| Mouth | Rare | ALMOST ALWAYS (often first) |
| Nikolsky | Negative | POSITIVE |
| Split | SUBEPIDERMAL | Intraepidermal (suprabasal, acantholysis) |
| Target | BP180, BP230 (hemidesmosomes) | DESMOGLEIN 3 (+/- 1) |
| IF | LINEAR at basement membrane | "Chicken-wire" intercellular |
| Treatment | CLOBETASOL topical, doxycycline, oral steroid | Oral STEROIDS + RITUXIMAB |

Drugs can trigger BP: gliptins (DPP-4 inhibitors), diuretics.

> Key point: bullous pemphigoid (elderly, tense blisters, no mouth involvement, linear IgG) is treated with very potent topical steroids; pemphigus needs systemic steroids and rituximab.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0189';
UPDATE questions SET why = '## Rosacea versus acne

| Feature | Rosacea | Acne vulgaris |
|---|---|---|
| Age | 30 to 60 | Teenagers |
| COMEDONES | ABSENT | PRESENT |
| Flushing, telangiectasia | Yes | No |
| Triggers | Heat, alcohol, spicy food, sun | Hormones |

```flow
Rosacea
   => avoid triggers, sun protection, gentle skin care
   => persistent ERYTHEMA: topical BRIMONIDINE (vasoconstrictor)
   => PAPULES/PUSTULES: topical IVERMECTIN, METRONIDAZOLE or AZELAIC ACID
      -> moderate/severe: + oral DOXYCYCLINE (40 mg modified release)
   => TELANGIECTASIA: laser/IPL
   => RHINOPHYMA (men): surgery/laser
   => OCULAR rosacea: lid hygiene, doxycycline; ophthalmology if keratitis
   AVOID topical steroids: they cause and worsen rosacea
```

> Key point: papulopustular rosacea (no comedones) is treated with topical ivermectin, metronidazole or azelaic acid, plus doxycycline if severe; avoid topical steroids.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0197';
UPDATE questions SET difficulty = 'easy', why = '## Lichen planus: the 6 Ps

The six Ps: **purple, pruritic, planar (flat-topped), polygonal papules and plaques**.

| Feature | Detail |
|---|---|
| WICKHAM STRIAE | Fine white lines on surface |
| KOEBNER phenomenon | Lesions along scratches/trauma (also psoriasis, vitiligo, warts) |
| ORAL | Lacy white reticular buccal lesions; erosive form painful |
| Nails | Ridging, pterygium |
| Scalp | Scarring alopecia (lichen planopilaris) |

```flow
T-cell mediated attack on basal keratinocytes
   Associations: HEPATITIS C, drug-induced lichenoid eruptions
   (thiazides, beta-blockers, antimalarials, gold, ACE inhibitors)
   => POTENT topical steroid; oral: steroid mouthwash/gel
   => extensive: oral steroids, phototherapy, acitretin
   => usually resolves in 1 to 2 years (oral may persist);
      erosive oral LP: small SCC risk (monitor)
```

> Key point: lichen planus (purple, pruritic, polygonal papules with Wickham striae and oral lace pattern) is associated with hepatitis C.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0198';
UPDATE questions SET why = '## Depression (DSM-5: 5+ symptoms for 2 weeks, including low mood or anhedonia)

```flow
Moderate to severe depression
   => SSRI (SERTRALINE, citalopram, fluoxetine) + CBT
      - effect in 2 to 4 weeks; review at 2 weeks (under 25s: 1 week,
        early suicidality warning)
      - continue at least 6 months after remission
        (2 years if recurrent)
   => no response at adequate dose after 4 to 6 weeks:
      switch (another SSRI, SNRI venlafaxine, mirtazapine) or augment
      (lithium, antipsychotic)
   => severe with psychosis/catatonia/not eating or drinking -> ECT
   STOP gradually (discontinuation syndrome; paroxetine worst)
```

| SSRI cautions | Detail |
|---|---|
| Hyponatraemia (elderly) | SIADH |
| GI bleeding (with NSAIDs) | Add PPI |
| Citalopram | QT prolongation |
| Serotonin syndrome | With tramadol, triptans, MAOIs |
| Pregnancy | Sertraline often preferred |

> Key point: an SSRI such as sertraline, with psychological therapy, is first-line for moderate to severe depression.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0201';
UPDATE questions SET why = '## NMS versus serotonin syndrome

| Feature | NMS | Serotonin syndrome |
|---|---|---|
| Drug | Dopamine ANTAGONISTS (antipsychotics, metoclopramide), or stopping levodopa | Serotonergic: SSRIs, MAOIs, tramadol, triptans, MDMA, linezolid |
| Onset | Days to weeks | HOURS |
| Muscles | LEAD-PIPE RIGIDITY, bradyreflexia | HYPERREFLEXIA, CLONUS (inducible, ocular), tremor |
| Other | High CK, high WCC | Diarrhoea, dilated pupils, agitation |
| Treatment | Stop drug, cool, fluids; DANTROLENE, BROMOCRIPTINE | Stop drug, BENZODIAZEPINES, CYPROHEPTADINE |

```flow
NMS
   => STOP antipsychotic; ICU; cooling; IV fluids (rhabdomyolysis -> AKI)
   => benzodiazepines; DANTROLENE (muscle) and/or BROMOCRIPTINE (D2 agonist)
   => after recovery: wait at least 2 weeks; restart a low-potency
      atypical cautiously
```

> Key point: fever, lead-pipe rigidity, autonomic instability and high CK after starting an antipsychotic is neuroleptic malignant syndrome; stop the drug and support.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0202';
UPDATE questions SET source = 'Davidson''s Principles and Practice of Medicine (poisoning); Psychiatry by Ten Teachers', stem = 'A 52-year-old woman on lithium for bipolar disorder was recently started on hydrochlorothiazide and ibuprofen. She has vomiting, diarrhoea, coarse tremor, ataxia, slurred speech and confusion. Lithium level is 3.2 mmol/L and creatinine has doubled. What is the best treatment?', why = '## Lithium

| Level (12 h post-dose) | Detail |
|---|---|
| Therapeutic | 0.4 to 1.0 mmol/L |
| Toxic | Over 1.5 |
| Severe | Over 2.5 |

```flow
Narrow therapeutic index; excreted by the KIDNEY (handled like sodium)
   Toxicity triggers: DEHYDRATION, vomiting/diarrhoea, AKI,
      THIAZIDES, NSAIDs, ACE inhibitors/ARBs, low-salt diet
   -> GI upset, COARSE tremor (fine tremor is a normal side-effect),
      ataxia, dysarthria, confusion, hyperreflexia, seizures, coma
   => STOP lithium (and interacting drugs)
   => IV 0.9% saline
   => HAEMODIALYSIS: level over 4 (or over 2.5 with neuro signs or
      renal impairment)
   => charcoal does NOT bind lithium; whole bowel irrigation for
      modified-release overdose
Long term: hypothyroidism, nephrogenic DI, CKD, hyperparathyroidism,
   weight gain; Ebstein anomaly in pregnancy
```

> Key point: severe lithium toxicity with neurological signs and AKI is treated by stopping lithium, IV fluids and haemodialysis; charcoal does not bind lithium.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0203';
UPDATE questions SET why = '## Schizophrenia

```flow
Positive symptoms (hallucinations, delusions, thought disorder)
 + negative symptoms (blunted affect, alogia, avolition) for 6 months
   => ANTIPSYCHOTIC (atypical first-line) + CBTp + family intervention
   => adherence poor -> DEPOT (long-acting injection)
   => TREATMENT-RESISTANT: no response to 2 antipsychotics
      (at least one atypical) at adequate dose/duration
      -> CLOZAPINE (most effective; reduces suicide)
```

| Clozapine adverse effects | Monitoring |
|---|---|
| AGRANULOCYTOSIS (about 1%) | FBC (neutrophils) WEEKLY for 18 weeks, then 2-weekly to 1 year, then monthly (the long-standing UK schedule; some countries relaxed it in 2025, so follow the current local product information) |
| Myocarditis/cardiomyopathy | Troponin, CRP early; ECG |
| Constipation → ileus (can kill) | Laxatives |
| Seizures, hypersalivation, weight gain/diabetes | Glucose, lipids |
| Smoking changes levels | Stopping smoking raises levels |

> Key point: schizophrenia unresponsive to two antipsychotics is treated with clozapine, which needs regular blood count monitoring for agranulocytosis.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0204';
UPDATE questions SET why = '## Delirium versus dementia

| Feature | Delirium | Dementia |
|---|---|---|
| Onset | ACUTE (hours to days) | Insidious (months to years) |
| Course | FLUCTUATING, worse at night | Slowly progressive |
| ATTENTION | IMPAIRED (key) | Preserved until late |
| Consciousness | Altered (hyper- or HYPOactive) | Clear |
| Reversible | Usually | Mostly not |

```flow
Screen: 4AT; CAM
   -> causes ("PINCH ME"): Pain, Infection, Nutrition, Constipation,
      Hydration, Medication (opioids, anticholinergics, benzos),
      Environment; urinary retention, hypoxia, electrolytes, alcohol
      withdrawal, sleep
   => TREAT THE CAUSE
   => non-drug: reorientation, glasses/hearing aids, family,
      lighting, sleep, mobilise, avoid catheters and ward moves
   => drugs ONLY if distressed or a danger: low-dose haloperidol
      SHORT term (avoid in Parkinson/Lewy body: use lorazepam/quetiapine)
```

> Key point: delirium (acute, fluctuating, inattention) is managed by finding and treating the cause with supportive non-drug measures; sedatives are a last resort.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0206';
UPDATE questions SET why = '## Assessing suicide risk after self-harm

| Higher risk | Detail |
|---|---|
| Demographics | MALE, OLDER, single/divorced/widowed, unemployed, living alone |
| Illness | Depression, psychosis, alcohol/drug misuse, chronic pain or illness, personality disorder |
| History | Previous attempts, family history of suicide |
| ACT features | PLANNED, done ALONE, precautions against discovery, FINAL ACTS (note, will), violent method, believed it would be lethal, regrets SURVIVING |
| Now | Hopelessness, ongoing intent, access to means |

```flow
After self-harm: psychosocial assessment by a trained clinician
   -> risk formulation (not a score alone; scales are poor predictors)
   -> safety plan, means restriction, follow-up within days
   -> high risk: admission (voluntary or under the law)
```

> Key point: high suicide risk is shown by being older, male, isolated, with alcohol misuse or depression, and an act that was planned, done alone, with precautions against discovery and a final note.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0213';
UPDATE questions SET why = '## Postpartum mental illness

| Feature | Baby blues | Postnatal depression | POSTPARTUM PSYCHOSIS |
|---|---|---|---|
| Frequency | 50 to 80% | 10 to 15% | 1 to 2 per 1,000 |
| Onset | Days 3 to 5 | Within 1 year (often 1 to 3 months) | First 2 WEEKS (often days) |
| Features | Tearful, labile; mild | Low mood, anhedonia, guilt | Confusion, mania/depression, DELUSIONS about baby, hallucinations |
| Management | Reassure, support | CBT, SSRI (sertraline) | PSYCHIATRIC EMERGENCY: admit (MOTHER AND BABY UNIT) |

```flow
Risk: BIPOLAR DISORDER (risk about 25 to 50%), previous postpartum
   psychosis, family history
   => urgent admission; antipsychotic +/- mood stabiliser; ECT if severe
   => risk to mother (suicide) and baby (infanticide)
   => prevention: perinatal psychiatry plan in pregnancy
```

> Key point: postpartum psychosis is a psychiatric emergency needing urgent admission, ideally to a mother and baby unit; bipolar disorder is the major risk factor.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0214';
UPDATE questions SET why = '## Extrapyramidal side-effects of antipsychotics

| Effect | Timing | Treatment |
|---|---|---|
| ACUTE DYSTONIA (torticollis, oculogyric crisis) | Hours to days | ANTICHOLINERGIC (procyclidine, benzatropine) |
| Parkinsonism | Days to weeks | Reduce dose, switch; anticholinergic |
| AKATHISIA (inner restlessness) | Days to weeks | Reduce dose, PROPRANOLOL |
| TARDIVE DYSKINESIA (lip smacking, choreiform) | Months to years | Stop/switch (clozapine), tetrabenazine; anticholinergics WORSEN it |
| NMS | Days | Stop drug, supportive, dantrolene/bromocriptine |

Risk: high-potency typical antipsychotics (haloperidol), young men, metoclopramide.

> Key point: acute dystonia after an antipsychotic is treated with an anticholinergic such as procyclidine.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0219';
UPDATE questions SET why = '## Paracetamol overdose

```flow
Toxic metabolite NAPQI (CYP2E1) normally conjugated with GLUTATHIONE
   -> overdose exhausts glutathione -> centrilobular (zone 3) necrosis
   SINGLE acute ingestion, known time (4 to 15 h):
      -> 4-h level on the nomogram (UK line: 100 mg/L at 4 h)
      -> above -> acetylcysteine
   TREAT IMMEDIATELY (do not wait for level) if:
      - STAGGERED overdose (over more than 1 hour)
      - time unknown
      - presents over 8 h after a significant dose (over 150 mg/kg)
      - any evidence of liver injury (raised ALT, INR)
   => ACETYLCYSTEINE (12-hour SNAP or 21-hour regimen)
      replenishes glutathione; anaphylactoid reactions -> pause,
      antihistamine, restart
   => King''s College criteria for transplant: pH under 7.3, or
      INR over 6.5 + creatinine over 300 µmol/L (3.4 mg/dL) + grade 3/4 encephalopathy
```

> Key point: staggered paracetamol overdoses cannot be judged on the nomogram; start acetylcysteine immediately.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0222';
UPDATE questions SET stem = 'A 35-year-old woman took 40 amitriptyline tablets 2 hours ago. She is drowsy, with dilated pupils, dry flushed skin, urinary retention and pulse 128/min. ECG shows QRS 140 ms and a dominant R wave in aVR. Blood gas pH is 7.30. What is the key treatment?', wrong = '{"1": "Flumazenil can precipitate seizures in TCA overdose.\n\n**Would be correct if** a patient without seizure risk or TCA co-ingestion had iatrogenic benzodiazepine over-sedation.", "2": "Physostigmine can cause asystole in TCA overdose.\n\n**Would be correct if** she had pure anticholinergic toxicity (e.g. from an antihistamine) with a NORMAL QRS.", "3": "Amiodarone (class III) and class Ia/Ic drugs worsen sodium-channel and QT toxicity.\n\n**Would be correct if** a patient had a stable VT from ischaemic heart disease without poisoning.", "4": "Haloperidol lowers the seizure threshold and prolongs QT.\n\n**Would be correct if** a patient had agitation from acute psychosis without QT prolongation or overdose."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0224';
UPDATE questions SET why = '## Carbon monoxide

```flow
CO binds Hb with about 240 times the affinity of O₂ -> CARBOXYHAEMOGLOBIN
   + shifts the O₂ dissociation curve LEFT + inhibits cytochrome oxidase
   -> HEADACHE, nausea, dizziness, confusion, seizures, coma,
      myocardial ischaemia; "cherry red" is rare and late
   PULSE OXIMETRY FALSELY NORMAL (reads COHb as oxyHb)
   -> diagnose with CO-OXIMETRY (COHb: smokers up to 10%)
   => 100% OXYGEN via non-rebreather (half-life of COHb: about 5 h on air, about 40 to 80 min on 100% O₂)
   => HYPERBARIC oxygen (limited evidence): consider if pregnant,
      loss of consciousness, neurological signs, very high COHb
   => look for other casualties; heater check
   Late: delayed neuropsychiatric sequelae (2 to 40 days)
```

> Key point: in CO poisoning pulse oximetry is falsely normal; measure carboxyhaemoglobin and give 100% oxygen through a non-rebreather mask.', wrong = '{"0": "Pulse oximeters cannot distinguish carboxyhaemoglobin from oxyhaemoglobin.\n\n**Would be correct if** this were a simple tension headache with no CO exposure and a normal COHb.", "1": "Controlled low-concentration oxygen is for CO₂ retainers; CO needs the highest concentration possible.\n\n**Would be correct if** a COPD patient with known type 2 respiratory failure needed target saturations of 88 to 92%.", "3": "Methylene blue treats methaemoglobinaemia.\n\n**Would be correct if** a patient had cyanosis with chocolate-brown blood after dapsone or nitrites, with a high methaemoglobin level.", "4": "Hydroxocobalamin is the antidote for cyanide.\n\n**Would be correct if** a house-fire victim had severe lactic acidosis and shock suggesting cyanide poisoning from burning plastics."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0226';
UPDATE questions SET stem = 'A 25-year-old man is stabbed in the right chest. He is severely breathless, with SpO₂ 82%, BP 75/40 mmHg, distended neck veins, absent breath sounds and hyper-resonance on the right, and the trachea is deviated to the left. What is the immediate action?', why = '## Tension pneumothorax

```flow
One-way valve -> air accumulates -> mediastinal shift ->
   kinked great veins -> REDUCED VENOUS RETURN -> obstructive shock
   Clinical diagnosis: respiratory distress, hypotension,
   distended neck veins, absent breath sounds, hyper-resonance,
   tracheal deviation AWAY (late)
   => DO NOT WAIT FOR X-RAY
   => NEEDLE DECOMPRESSION: 4th/5th intercostal space, mid-axillary
      line (ATLS 10th ed, adults; 2nd ICS mid-clavicular in children),
      or FINGER THORACOSTOMY in trauma
   => then CHEST DRAIN (safe triangle) in the same space
```

| Tension pneumothorax vs cardiac tamponade | Detail |
|---|---|
| Both | Hypotension, raised JVP |
| Pneumothorax | Absent breath sounds, hyper-resonance, tracheal shift |
| Tamponade | Muffled heart sounds, normal breath sounds (Beck triad) |

> Key point: tension pneumothorax is a clinical diagnosis treated by immediate decompression, without waiting for imaging.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0232';
UPDATE questions SET source = 'NICE NG232 Head injury (2023); Davidson''s Principles and Practice of Medicine; Kumar and Clark''s Clinical Medicine', stem = 'A 35-year-old man is hit on the head in a fight. He had a brief loss of consciousness and has vomited twice. GCS is now 15. He takes no anticoagulant or antiplatelet drugs. According to NICE head injury guidance (NG232, 2023), what should be done?', options = '["Discharge home with head injury advice", "CT head within 1 hour", "Observe for 4 hours and CT only if GCS falls", "CT head within 8 hours only", "MRI brain next week"]', why = '## CT head after head injury (adults, NICE)

| CT WITHIN 1 HOUR if any | |
|---|---|
| GCS under 13 at first assessment, or under 15 at 2 h | |
| Suspected open/depressed skull fracture | |
| Signs of BASAL SKULL FRACTURE (haemotympanum, panda eyes, CSF leak, Battle sign) | |
| POST-TRAUMATIC SEIZURE | |
| Focal neurological deficit | |
| MORE THAN 1 EPISODE OF VOMITING | |

| CT WITHIN 8 HOURS if LOC/amnesia and any | |
|---|---|
| Age 65 or over | |
| Bleeding/clotting disorder | |
| Dangerous mechanism | |
| Retrograde amnesia over 30 min | |

On an anticoagulant (warfarin, DOAC) or an antiplatelet other than aspirin alone: consider CT within 8 hours even without other features (NICE NG232, 2023).

> Key point: more than one episode of vomiting after head injury is an indication for CT head within 1 hour.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0235';
UPDATE questions SET stem = 'A 74-year-old woman is acutely breathless, sitting upright, with frothy sputum and bilateral crackles to the mid-zones. SpO₂ is 85% on air, BP 168/96 mmHg, pulse 112/min in sinus rhythm. ECG shows no ST elevation. After sitting her up and giving oxygen, what is the next step?', why = '## Acute heart failure with pulmonary oedema

```flow
Sit up, OXYGEN (target 94 to 98%)
   -> IV LOOP DIURETIC (furosemide 40 mg or more; higher if on
      oral diuretic)
   -> SBP over 110 mmHg: IV NITRATE (venodilator, lowers preload)
   -> persistent hypoxia/acidosis: CPAP / non-invasive ventilation
   -> SBP under 85 / shock: inotropes, vasopressors, mechanical support
   -> find cause: ACS (ECG, troponin), arrhythmia, valve, hypertension,
      infection, non-adherence
   -> do NOT start or up-titrate beta-blockers in acute decompensation
      (continue if already on them unless shocked)
   -> routine MORPHINE: not recommended (more ventilation, deaths)
```

> Key point: acute pulmonary oedema is treated with oxygen, IV loop diuretic and, if BP allows, IV nitrates, with CPAP for persistent hypoxia.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0242';
UPDATE questions SET why = '## Mechanical complications of MI (days 2 to 7)

| Complication | Murmur | Key features |
|---|---|---|
| PAPILLARY MUSCLE RUPTURE | Apical PANSYSTOLIC to axilla (may be soft) | Sudden pulmonary oedema; INFERIOR MI (posteromedial muscle: single blood supply) |
| VSD (septal rupture) | Harsh pansystolic at LEFT STERNAL edge + THRILL | O₂ step-up RA to RV on catheter |
| Free wall rupture | None | TAMPONADE, PEA, sudden death |
| LV aneurysm (weeks) | - | Persistent ST elevation, HF, thrombus, VT |
| Dressler (weeks) | Pericardial rub | Fever, pleuritic pain, high ESR |

```flow
Suspect -> urgent ECHO
   => stabilise: vasodilators (nitroprusside) if BP allows, diuretics,
      INTRA-AORTIC BALLOON PUMP / mechanical support
   => EMERGENCY SURGERY (mitral repair/replacement)
```

> Key point: sudden pulmonary oedema with a new apical pansystolic murmur a few days after inferior MI suggests papillary muscle rupture; it needs urgent echo and surgery.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0247';
UPDATE questions SET why = '## Pericarditis after MI

| Feature | Early (peri-infarct) | DRESSLER (post-cardiac injury) |
|---|---|---|
| Timing | Days 1 to 3 | 2 to 6 WEEKS |
| Mechanism | Transmural inflammation | AUTOIMMUNE |
| Features | Rub, pain | Fever, pleuritic pain, rub, effusion, high ESR |

```flow
=> HIGH-DOSE ASPIRIN (preferred after MI over other NSAIDs,
   which impair scar healing) + COLCHICINE (reduces recurrence)
=> avoid steroids early (risk of rupture/aneurysm, recurrence)
=> echo for effusion/tamponade
=> stop or reduce anticoagulation if large effusion
Same autoimmune picture can follow cardiac surgery
(post-pericardiotomy syndrome)
```

> Key point: Dressler syndrome (fever, pericarditis weeks after MI) is treated with high-dose aspirin and colchicine.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0250';
UPDATE questions SET why = '## Solid pulmonary nodule (BTS approach)

```flow
Solid nodule
 -> under 5 mm (or under 80 mm³) -> discharge
 -> 5 to 8 mm -> CT surveillance (volume doubling time)
 -> 8 mm or more (or 300 mm³) -> risk score (Brock)
     Brock 10% or more -> PET-CT -> Herder score
        high risk -> biopsy or SURGICAL RESECTION
        low risk -> CT surveillance
```

| Features raising malignancy risk |
|---|
| Size over 8 mm, SPICULATION, upper lobe |
| Older age, smoking, emphysema, female, family history |

> Key point: a large spiculated upper-lobe nodule in a smoker is high risk and needs PET-CT and tissue or resection, not watchful waiting.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0279';
UPDATE questions SET stem = 'A 58-year-old man on long-term omeprazole and hydrochlorothiazide has weakness. Potassium is 2.8 mmol/L and stays low despite 3 days of IV and oral potassium replacement. ECG shows U waves. What should be checked and corrected next?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0302';
UPDATE questions SET why = '## Renal tubular acidosis

| Feature | Type 1 (distal) | Type 2 (proximal) | Type 4 |
|---|---|---|---|
| Defect | H⁺ secretion | HCO₃ reabsorption | Low aldosterone effect |
| Potassium | LOW | LOW | HIGH |
| Urine pH | Over 5.5 always | Under 5.5 once HCO₃ low | Under 5.5 |
| Stones | YES (Ca phosphate, nephrocalcinosis) | No (rickets/osteomalacia) | No |
| Causes | Sjogren, SLE, amphotericin, lithium | Fanconi, myeloma, tenofovir, acetazolamide | Diabetes, ACEi, spironolactone |

Anion gap = Na - (Cl + HCO₃) = 140 - 129 = 11 (normal).

> Key point: normal anion gap acidosis with low K, urine pH over 5.5 and stones = distal RTA (think Sjogren).', updated_at = unixepoch() * 1000 WHERE id = 'MED-0304';
UPDATE questions SET why = '## Amiodarone and the thyroid

Amiodarone is 37% iodine by weight and toxic to thyroid cells.

| Feature | Type 1 AIT | Type 2 AIT |
|---|---|---|
| Mechanism | Iodine-driven excess HORMONE SYNTHESIS in an abnormal gland | DESTRUCTIVE thyroiditis (release of stored hormone) |
| Gland | Nodular goitre or latent Graves | Normal |
| Doppler flow | Increased | LOW/absent |
| Treatment | Carbimazole (+ perchlorate) | PREDNISOLONE |

Radioiodine uptake is low in both because of the iodine load, so radioiodine cannot be used.

Amiodarone also commonly causes HYPOthyroidism (Wolff-Chaikoff effect).

> Key point: amiodarone thyrotoxicosis with a normal gland and low Doppler flow is type 2 thyroiditis, treated with steroids.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0323';
UPDATE questions SET stem = 'A 45-year-old woman has episodes of sweating, confusion and odd behaviour before breakfast and after exercise, relieved by eating. She has gained weight. During a supervised 72-hour fast, glucose falls to 2.1 mmol/L (38 mg/dL) with symptoms; at that time insulin and C-peptide are both raised and the sulfonylurea screen is negative. What is the most likely diagnosis?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0337';
UPDATE questions SET why = '## Subdural versus extradural

| Feature | Subdural | Extradural |
|---|---|---|
| Vessel | Bridging VEINS | Middle meningeal ARTERY |
| Shape | CRESCENT, crosses sutures | BICONVEX (lens), limited by sutures |
| Typical | Elderly, alcohol, anticoagulants, minor fall | Young, temporal fracture, lucid interval |
| Chronic | Weeks: fluctuating confusion, HYPODENSE | Acute, rapid deterioration |

```flow
Chronic SDH -> reverse anticoagulation
 -> symptomatic/large -> burr-hole drainage
 -> small, mild -> observe
```

> Key point: fluctuating confusion weeks after a minor fall in an older anticoagulated patient = chronic subdural haematoma (crescent, hypodense).', updated_at = unixepoch() * 1000 WHERE id = 'MED-0343';
UPDATE questions SET options = '["Refer to a neurologist for EEG and MRI, and stop driving until cleared", "Start sodium valproate today and continue driving", "No investigation needed after a single seizure", "Lumbar puncture today", "Admit for prolonged video-EEG telemetry"]', why = '## First seizure

```flow
Exclude provoked causes: glucose, Na, Ca, alcohol/drug withdrawal,
 head injury, infection
 -> ECG (exclude cardiac syncope, long QT)
 -> specialist review within 2 weeks: EEG, MRI brain
 -> treatment usually NOT started after a single seizure
    unless high recurrence risk (structural lesion, epileptiform EEG)
 -> DRIVING: stop and inform the licensing authority
    (UK Group 1: 6 months after first unprovoked seizure;
     Group 2 commercial: 5 years off medication if recurrence risk is low, otherwise 10 years)
```

> Key point: after a first unprovoked seizure, arrange specialist assessment with EEG and MRI and stop driving.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0346';
UPDATE questions SET stem = 'A 17-year-old girl has jerks of her arms in the morning, often dropping her teacup, and had a tonic-clonic seizure after a late night out. EEG shows generalised polyspike-and-wave discharges. She is sexually active and not using contraception. What is the best drug?', updated_at = unixepoch() * 1000 WHERE id = 'MED-0348';
UPDATE questions SET difficulty = 'easy', wrong = '{"0": "Amitriptyline is used for chronic neuropathic pain; it is not first-line for the brief paroxysms of trigeminal neuralgia, though it is sometimes tried when carbamazepine is not tolerated.\n\n**Would be correct if** she had postherpetic neuralgia or painful diabetic neuropathy.", "1": "Glucocorticoids are not first-line for trigeminal neuralgia; they appear only among the alternatives when carbamazepine is not tolerated.\n\n**Would be correct if** she had giant cell arteritis with jaw claudication and high ESR.", "3": "Triptans treat migraine and cluster attacks.\n\n**Would be correct if** she had throbbing unilateral headaches lasting hours with nausea and photophobia.", "4": "Oxygen is used for acute cluster headache.\n\n**Would be correct if** a man had nightly 45-minute orbital pain with tearing and a red eye."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0350';
UPDATE questions SET why = '## Myasthenia gravis versus Lambert-Eaton

| Feature | Myasthenia gravis | LEMS |
|---|---|---|
| Target | Postsynaptic ACh RECEPTOR | PRESYNAPTIC voltage-gated CALCIUM channel |
| Weakness | Ocular, bulbar; fatigues with use | PROXIMAL LEGS; improves briefly with use |
| Reflexes | Normal | REDUCED, potentiate after exercise |
| Autonomic | No | Dry mouth, constipation, impotence |
| EMG | Decrement on repetitive stimulation | INCREMENT after exercise/high-rate stimulation |
| Associations | Thymoma | SMALL CELL LUNG CANCER (about 50%) |

Treat the cancer; 3,4-diaminopyridine (amifampridine).

> Key point: proximal weakness, autonomic symptoms and post-exercise facilitation in a smoker = LEMS; look for small cell lung cancer.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0351';
UPDATE questions SET difficulty = 'easy', updated_at = unixepoch() * 1000 WHERE id = 'MED-0353';
UPDATE questions SET why = '## Essential versus parkinsonian tremor

| Feature | Essential tremor | Parkinson disease |
|---|---|---|
| Type | POSTURAL/ACTION | REST (pill-rolling) |
| Side | Bilateral, symmetric | Asymmetric |
| Head/voice | Often | Rare (jaw) |
| Alcohol | IMPROVES | No effect |
| Family history | Often (AD) | Usually sporadic |
| Other signs | None | Rigidity, bradykinesia |

First-line: PROPRANOLOL or PRIMIDONE; refractory: deep brain stimulation (thalamus).

> Key point: a bilateral action tremor that improves with alcohol and runs in families is essential tremor; treat with propranolol or primidone.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0354';
UPDATE questions SET why = '## GBS versus CIDP

| Feature | Guillain-Barre (AIDP) | CIDP |
|---|---|---|
| Time to nadir | Under 4 weeks | OVER 8 WEEKS (progressive or relapsing) |
| Trigger | Infection (Campylobacter) often | Rarely |
| Steroids | NOT effective | EFFECTIVE |
| Treatment | IVIG or plasma exchange | STEROIDS, IVIG, plasma exchange |

Both: areflexia, raised CSF protein with normal cells (albuminocytological dissociation), demyelinating nerve studies.

> Key point: a demyelinating neuropathy progressing for more than 8 weeks is CIDP, which, unlike GBS, responds to steroids.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0359';
UPDATE questions SET stem = 'A 58-year-old woman with active rheumatoid arthritis has Hb 9.8 g/dL, MCV 80 fL. Ferritin is 260 µg/L, serum iron low, total iron-binding capacity low and CRP 45 mg/L. What is the most likely cause of her anaemia?', why = '## Iron studies

| Feature | Iron deficiency | Chronic disease | Thal trait | Sideroblastic |
|---|---|---|---|---|
| Ferritin | LOW | NORMAL/HIGH | Normal | High |
| Serum iron | Low | Low | Normal | High |
| TIBC | HIGH | LOW | Normal | Normal/low |
| Other | - | Raised CRP | High HbA2 | Ring sideroblasts |

```flow
Inflammation (IL-6) -> HEPCIDIN up
 -> blocks ferroportin -> iron trapped in macrophages + less gut absorption
 -> normocytic or mildly microcytic anaemia
 -> treat the underlying disease
```

Ferritin is an acute-phase protein, so iron deficiency can coexist if ferritin is under about 100 with inflammation.

> Key point: low iron with low TIBC and normal or high ferritin in inflammation = anaemia of chronic disease.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0363';
UPDATE questions SET why = '## Plasma cell disorders

| Feature | MGUS | Smouldering myeloma | Myeloma |
|---|---|---|---|
| Paraprotein | Under 30 g/L | 30 or more | Any |
| Marrow plasma cells | Under 10% | 10 to 60% | 10% or more |
| End-organ damage (CRAB) | NONE | NONE | YES |

CRAB = hyperCalcaemia, Renal failure, Anaemia, Bone lesions.

```flow
MGUS -> about 1% per year progress to myeloma, amyloid, lymphoma
 -> MONITOR (frequency by risk), no treatment
```

> Key point: MGUS has a small paraprotein, under 10% marrow plasma cells and no organ damage; it is monitored, not treated.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0370';
UPDATE questions SET why = '## TRALI versus TACO

| Feature | TRALI | TACO |
|---|---|---|
| Mechanism | Donor anti-HLA/HNA antibodies activate recipient neutrophils in lung | Volume overload |
| Risk products | PLASMA-rich (FFP, platelets) from multiparous women | Any, fast or large volume, elderly, HF, CKD |
| BP | LOW | HIGH |
| JVP | Normal | Raised |
| Fever | Often | Uncommon |
| Echo / BNP | Normal | Raised BNP, LV dysfunction |
| Diuretics | No help (may harm) | Help |

> Key point: hypoxia with bilateral infiltrates, hypotension and normal JVP within 6 hours of plasma = TRALI.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0372';
UPDATE questions SET why = '## Ring-enhancing lesions in HIV

| Feature | Toxoplasmosis | Primary CNS lymphoma |
|---|---|---|
| Number | MULTIPLE | Often SINGLE |
| Site | Basal ganglia, corticomedullary junction | Periventricular |
| Toxo serology | Positive | May be positive |
| EBV PCR in CSF | Negative | POSITIVE |
| Thallium SPECT/PET | Cold | Hot |

```flow
Multiple ring lesions + toxo IgG positive + CD4 under 100
 -> EMPIRICAL PYRIMETHAMINE + SULFADIAZINE + FOLINIC ACID 6 weeks
 -> repeat imaging at 2 weeks: improvement confirms diagnosis
 -> no response -> biopsy (lymphoma)
 -> prophylaxis: co-trimoxazole if CD4 under 100 and IgG positive
```

> Key point: multiple ring-enhancing basal ganglia lesions in advanced HIV are treated empirically as toxoplasmosis.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0389';
UPDATE questions SET why = '## Drug-induced lupus

```flow
Drugs: HYDRALAZINE, PROCAINAMIDE, ISONIAZID, minocycline, anti-TNF, quinidine
 -> slow acetylators at higher risk
 -> arthralgia, serositis, rash, fever
 -> RARELY kidney or CNS disease
 -> ANTI-HISTONE positive; dsDNA usually negative (except anti-TNF);
    complement normal
 -> STOP the drug -> resolves in weeks to months
```

| Feature | SLE | Drug-induced lupus |
|---|---|---|
| Sex | Women 9:1 | Equal, older |
| Kidney/CNS | Common | Rare |
| Antibody | Anti-dsDNA, anti-Smith | ANTI-HISTONE |
| Complement | Low in flares | Normal |

> Key point: lupus symptoms on hydralazine with anti-histone antibodies and normal complement settle after stopping the drug.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0407';
UPDATE questions SET why = '## Systemic sclerosis: limited versus diffuse

| Feature | LIMITED (CREST) | DIFFUSE |
|---|---|---|
| Skin | Hands, forearms, face | Trunk and proximal limbs |
| Antibody | ANTI-CENTROMERE | ANTI-SCL-70 (topoisomerase), anti-RNA polymerase III |
| Lung | PULMONARY HYPERTENSION (late) | INTERSTITIAL LUNG DISEASE (early) |
| Kidney | Rare | RENAL CRISIS (RNA pol III, steroids) |

CREST: Calcinosis, Raynaud, oEsophageal dysmotility, Sclerodactyly, Telangiectasia.

Screen yearly: echo + lung function (low DLCO).

> Key point: breathlessness in limited systemic sclerosis with anti-centromere antibodies is classically due to pulmonary arterial hypertension.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0410';
UPDATE questions SET why = '## Contact dermatitis

| Feature | IRRITANT | ALLERGIC |
|---|---|---|
| Mechanism | Direct damage (soap, water, detergents) | TYPE IV delayed hypersensitivity |
| Who | Anyone with enough exposure (hand eczema in cleaners, nurses) | Sensitised people |
| Common causes | Soaps, solvents | NICKEL, fragrances, hair dye (PPD), rubber, chromate (cement) |
| Test | None | PATCH TESTING |

```flow
Type IV reaction -> patch test (read at 48 and 96 h)
Type I (immediate: urticaria, anaphylaxis) -> skin prick test / specific IgE
```

> Key point: allergic contact dermatitis is a type IV reaction confirmed by patch testing; nickel is the commonest cause.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0423';
UPDATE questions SET why = '## Severe cutaneous adverse reactions

| Feature | DRESS | SJS/TEN |
|---|---|---|
| Onset after drug | 2 to 8 WEEKS (late) | 4 days to 4 weeks |
| Skin | Morbilliform rash, FACIAL OEDEMA | Blisters, SKIN DETACHMENT, target lesions |
| Mucosa | Mild or none | SEVERE (2 or more sites) |
| Systemic | EOSINOPHILIA, atypical lymphocytes, HEPATITIS, nephritis, lymphadenopathy | Less organ involvement |
| Drugs | Anticonvulsants, ALLOPURINOL, sulfonamides, dapsone, minocycline | Similar drugs |

DRESS: stop drug, supportive care, systemic steroids if organ involvement; HHV-6 reactivation; never re-challenge.

> Key point: rash, fever, facial swelling, eosinophilia and hepatitis weeks after starting an anticonvulsant = DRESS.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0426';
UPDATE questions SET why = '## Guttate psoriasis

```flow
Children and young adults
 -> 2 to 4 weeks after STREPTOCOCCAL throat infection
 -> showers of small DROP-LIKE scaly papules on trunk and limbs
 -> often clears in 3 to 4 months; may lead to plaque psoriasis
 -> treat: emollients, topical steroid/vitamin D analogue, UVB phototherapy
```

| Feature | Guttate psoriasis | Pityriasis rosea |
|---|---|---|
| Trigger | Streptococcus | HHV-6/7 (viral) |
| First lesion | None | HERALD PATCH |
| Pattern | Drops everywhere | "Christmas tree" on the back, collarette scale |

> Key point: small drop-like scaly papules after a streptococcal sore throat = guttate psoriasis.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0430';
UPDATE questions SET why = '## Leg ulcers

| Feature | VENOUS | ARTERIAL | NEUROPATHIC |
|---|---|---|---|
| Site | GAITER area, MEDIAL malleolus | Toes, pressure points, lateral | Plantar, pressure areas |
| Look | Shallow, irregular, sloughy | PUNCHED-OUT, deep | Callus rim |
| Skin | Haemosiderin, eczema, lipodermatosclerosis | Shiny, hairless, cold | Normal or dry |
| Pain | Mild, better elevated | SEVERE, worse elevated (rest pain) | Painless |

```flow
Check ABPI BEFORE compression
 -> 0.8 to 1.3 -> full COMPRESSION (40 mmHg multilayer)
 -> 0.5 to 0.8 -> reduced compression, vascular review
 -> under 0.5 -> NO compression, urgent vascular referral
 -> over 1.3 -> calcified vessels (diabetes): toe pressures
```

> Key point: venous ulcers heal with compression once ABPI confirms adequate arterial supply.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0431';
UPDATE questions SET why = '## Angioedema: histamine or bradykinin?

| Feature | HISTAMINE (allergic) | BRADYKININ |
|---|---|---|
| Urticaria | YES | NO |
| Itch | Yes | No |
| Onset | Minutes | Hours, lasts 2 to 5 days |
| Response | Antihistamine, steroid, ADRENALINE | NO response |
| Causes | Allergy, idiopathic | HEREDITARY (C1-INH), ACE inhibitors, acquired (lymphoma) |

```flow
HAE: autosomal dominant, low C1-INH level or function
 -> LOW C4 (also between attacks) = screening test
 -> triggers: trauma, dental work, oestrogen (COCP), stress
 -> acute: C1-INH concentrate, ICATIBANT (bradykinin B2 blocker)
 -> prophylaxis before procedures; lanadelumab long-term
```

> Key point: recurrent swelling without urticaria, unresponsive to adrenaline, with low C4 and family history = hereditary angioedema.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0436';
UPDATE questions SET why = '## Neurocutaneous syndromes

| Feature | NF1 | NF2 | Tuberous sclerosis | Von Hippel-Lindau |
|---|---|---|---|---|
| Chromosome | 17 (neurofibromin) | 22 (merlin) | TSC1 9 / TSC2 16 | 3 |
| Skin | CAFE-AU-LAIT, axillary freckling, neurofibromas | Few | Ash-leaf, shagreen, angiofibromas | - |
| Key tumours | OPTIC GLIOMA, plexiform neurofibroma, MPNST, phaeochromocytoma | BILATERAL VESTIBULAR schwannomas, meningiomas | Cardiac RHABDOMYOMA, renal ANGIOMYOLIPOMA, SEGA | Haemangioblastoma, RCC, phaeo |
| Eye | LISCH nodules | Cataracts | Retinal hamartoma | Retinal haemangioblastoma |

NF1 also: scoliosis, learning difficulty, HYPERTENSION (renal artery stenosis, phaeochromocytoma).

> Key point: NF1 children need yearly eye checks for optic pathway glioma and BP monitoring.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0439';
UPDATE questions SET why = '## Serotonin syndrome versus NMS

| Feature | SEROTONIN SYNDROME | NMS |
|---|---|---|
| Cause | SSRIs + tramadol, MAOIs, linezolid, triptans, MDMA, St John''s wort | Dopamine ANTAGONISTS (antipsychotics) or stopping levodopa |
| Onset | HOURS (under 24 h) | DAYS to weeks |
| Muscles | HYPERREFLEXIA, CLONUS (legs), myoclonus | "LEAD-PIPE" RIGIDITY, bradyreflexia |
| Pupils | Dilated | Normal |
| GI | DIARRHOEA | Normal |
| Treatment | Stop drugs, benzodiazepines, CYPROHEPTADINE, cooling | Stop drug, cooling, dantrolene, bromocriptine |

> Key point: rapid onset of clonus, hyperreflexia, diarrhoea and hyperthermia after combining serotonergic drugs = serotonin syndrome.', wrong = '{"1": "NMS develops over days with lead-pipe rigidity and reduced reflexes, after antipsychotics.\n\n**Would be correct if** she had been started on haloperidol and developed rigidity, fever and very high CK over several days.", "2": "Anticholinergic toxicity gives DRY hot skin, urinary retention and absent bowel sounds, not sweating, diarrhoea and clonus.\n\n**Would be correct if** she had dry flushed skin, retention and confusion after an amitriptyline or antihistamine overdose.", "3": "Malignant hyperthermia happens during anaesthesia with volatile agents or suxamethonium.\n\n**Would be correct if** she had rising temperature, rigidity and high end-tidal CO₂ during surgery.", "4": "She has no alcohol history, and the clonus with a serotonergic combination points elsewhere.\n\n**Would be correct if** she drank heavily and became tremulous and sweaty 24 to 48 hours after stopping."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0441';
UPDATE questions SET why = '## Functional neurological disorder (FND)

```flow
Genuine symptoms from a problem in nervous system FUNCTIONING,
 not structure, and NOT deliberately produced
 -> diagnosis made on POSITIVE SIGNS, not only normal tests:
    HOOVER SIGN (hip extension returns with contralateral hip flexion),
    give-way weakness, entrainment of tremor,
    dissociative seizures with eyes closed, long duration
 -> explain the diagnosis clearly
 -> physiotherapy, psychological therapy (CBT)
```

| Feature | Functional | Factitious | Malingering |
|---|---|---|---|
| Symptoms produced deliberately? | NO | YES | YES |
| Motive | Not conscious | Sick role | External gain (money, avoiding work) |

> Key point: a positive Hoover sign with normal reflexes and imaging indicates functional weakness, which is not deliberate.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0454';
UPDATE questions SET why = '## Postpartum mood disorders

| Feature | Baby blues | POSTNATAL DEPRESSION | Postpartum psychosis |
|---|---|---|---|
| How common | Up to 80% | About 10 to 15% | 1 to 2 per 1,000 |
| Onset | Days 3 to 5 | Within the first year (often first months) | First 2 weeks |
| Duration | Under 2 weeks | Weeks to months | Emergency |
| Features | Tearful, labile | Depression, guilt, anhedonia | Delusions, confusion, mania |
| Treatment | Reassure | Psychological therapy; SSRI (sertraline, paroxetine) if moderate-severe | Admit to MOTHER AND BABY UNIT |

Screen with the Edinburgh Postnatal Depression Scale; always ask about thoughts of self-harm or harm to the baby.

> Key point: postnatal depression lasting weeks is treated with psychological therapy and, if needed, sertraline, which is compatible with breastfeeding.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0455';
UPDATE questions SET why = '## Delusional disorder

```flow
One or more fixed, often PLAUSIBLE-SOUNDING delusions for 3 months or more
 -> function relatively PRESERVED
 -> NO prominent hallucinations, thought disorder or negative symptoms
 -> types: EROTOMANIC (De Clerambault: someone of higher status loves them),
    PERSECUTORY, JEALOUS (Othello: risk of violence), SOMATIC, grandiose
 -> treat: antipsychotic, engagement; insight often poor
```

| Feature | Delusional disorder | Schizophrenia |
|---|---|---|
| Delusions | Non-bizarre, single theme | Often bizarre |
| Hallucinations | Absent or minor | Prominent |
| Function | Preserved | Declines |

> Key point: a single fixed non-bizarre delusion with preserved function and no hallucinations is delusional disorder.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0460';
UPDATE questions SET why = '## Calcium channel blocker (CCB) poisoning

| Feature | Dihydropyridine (AMLODIPINE, nifedipine) | Non-dihydropyridine (verapamil, diltiazem) |
|---|---|---|
| Main effect | VASODILATION, reflex TACHYCARDIA | BRADYCARDIA, heart block |
| Both | HYPOTENSION, HYPERGLYCAEMIA (blocked insulin release), lactic acidosis | |

```flow
Fluids -> IV CALCIUM (gluconate or chloride)
 -> HIGH-DOSE INSULIN EUGLYCAEMIC THERAPY (1 unit/kg bolus + infusion + glucose,
    watch K)
 -> VASOPRESSORS (noradrenaline)
 -> lipid emulsion, ECMO if refractory
 -> modified-release: whole bowel irrigation, delayed toxicity
```

> Key point: severe CCB overdose is treated with IV calcium, high-dose insulin with glucose and vasopressors; hyperglycaemia is a clue.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0467';
UPDATE questions SET stem = 'A 30-year-old trekker who climbed rapidly to 4,800 m in the Karakoram has headache, vomiting, confusion and an ataxic gait. SpO₂ is 74%. Weather allows descent. What is the most important treatment?', why = '## Altitude illness

| Feature | AMS | HACE | HAPE |
|---|---|---|---|
| Features | Headache, nausea, fatigue, poor sleep | AMS + CONFUSION, ATAXIA, drowsiness | Breathlessness at rest, cough, crackles, cyanosis |
| Treatment | Stop ascent, analgesia, acetazolamide | DESCENT, O₂, DEXAMETHASONE | DESCENT, O₂, NIFEDIPINE |

```flow
Prevention: ascend slowly (over 3,000 m: about 300 to 500 m sleeping
 altitude per day, rest day every 3 to 4 days); acetazolamide prophylaxis
DESCENT is the definitive treatment for HACE and HAPE; portable
 hyperbaric (Gamow) bag if descent impossible
```

> Key point: ataxia and confusion at altitude are HACE; descend immediately with oxygen and dexamethasone.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0474';
UPDATE questions SET why = '**Natural killer (NK) cells** are innate lymphocytes (**CD16+, CD56+**). They carry **inhibitory receptors (KIR)** that recognise **MHC class I**. When a cell loses MHC I (as viruses and tumours often cause), the "**missing self**" removes inhibition, and NK cells kill using **perforin and granzymes**, which trigger apoptosis.

## NK cells
| Feature | Detail |
|---|---|
| Markers | **CD16** (Fc receptor), **CD56**; no TCR |
| Activation | **Missing MHC I**, stress ligands; **IL-12, IFN-α/β** enhance |
| Killing | **Perforin, granzyme**, Fas ligand |
| **ADCC** | CD16 binds IgG on target cells, then kills |
| Role | Early antiviral defence, tumour surveillance |
| Prior sensitisation | **Not needed** |

## Lymphocyte cytotoxicity compared
| Cell | Needs MHC? |
|---|---|
| **CD8+ T cell** | Recognises peptide **on MHC I** |
| **NK cell** | Kills when **MHC I is absent** |

> MHC I loss → NK cells kill via perforin and granzymes.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0013';
UPDATE questions SET why = 'The **indirect antiglobulin test (IAT)** detects **free antibodies in serum**. Patient serum is mixed with **reagent red cells**; if antibodies are present they coat the cells, and **anti-human globulin** causes agglutination. It is used for **antenatal antibody screening** and **crossmatching**.

## Coombs tests
| Feature | **Direct (DAT)** | **Indirect (IAT)** |
|---|---|---|
| Detects | Antibody or complement **already on the patient''s red cells** | **Free antibody in serum** |
| Sample | Patient red cells | Patient serum + reagent red cells |
| Uses | **Autoimmune haemolytic anaemia**, **haemolytic disease of the newborn** (baby''s cells), **haemolytic transfusion reaction** | **Antenatal screening**, **crossmatch** |

**Rh prevention**: give **anti-D immunoglobulin** to Rh-negative mothers at 28 weeks and within **72 hours** of delivery of an Rh-positive baby or any sensitising event.

> Free antibody in serum = indirect Coombs; antibody on cells = direct.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0020';
UPDATE questions SET why = '**Acute rheumatic fever** follows **group A streptococcal pharyngitis** (not skin infection) after **2–4 weeks**. Antibodies against the **M protein** cross-react with **myosin, valve glycoproteins, joint and brain antigens**: **molecular mimicry** (type II hypersensitivity).

## Jones criteria (with evidence of recent GAS infection: ASO, anti-DNase B, culture)
| Major ("**J♥NES**") | Minor |
|---|---|
| **J**oints: migratory polyarthritis | Fever |
| **♥** Carditis (pancarditis; **mitral** valve) | Arthralgia |
| **N**odules (subcutaneous) | Raised ESR/CRP |
| **E**rythema marginatum | Prolonged PR interval |
| **S**ydenham chorea | |

Diagnosis: 2 major, or 1 major + 2 minor.

**Pathology**: **Aschoff bodies** with **Anitschkow (caterpillar) cells**. Long-term: **mitral stenosis**.

## Post-streptococcal sequelae compared
| Feature | Rheumatic fever | **Post-streptococcal GN** |
|---|---|---|
| After | **Pharyngitis only** | Pharyngitis **or skin** |
| Mechanism | **Type II** (mimicry) | **Type III** (immune complex) |
| Prevented by antibiotics | **Yes** | No |

**Prevention**: treat strep throat with penicillin; secondary prophylaxis with **benzathine penicillin**.

> Rheumatic fever: M protein mimicry after strep throat.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0022';
UPDATE questions SET why = '**Diphtheria toxin** (from **Corynebacterium diphtheriae**, encoded by a **β-prophage**) has two parts: **B** binds cells, **A** **ADP-ribosylates elongation factor 2 (EF-2)**, so translation stops and the cell dies. It damages **heart** (myocarditis, arrhythmias, heart block) and **nerves** (palatal paralysis, cranial and peripheral neuropathy).

## Diphtheria
| Feature | Detail |
|---|---|
| Organism | **Gram-positive club-shaped rods** in "Chinese letter" arrangement; **metachromatic (Babes-Ernst) granules** |
| Culture | **Loeffler serum** (granules); **tellurite agar** (black colonies) |
| Toxin test | **Elek test** (immunodiffusion) |
| Clinical | **Pseudomembrane** that bleeds, bull neck, airway obstruction |
| Treatment | **Antitoxin** (urgently) + penicillin or erythromycin; isolate |
| Prevention | **Toxoid** vaccine (DTP / pentavalent) |

## Toxins with similar or contrasting actions
| Toxin | Action |
|---|---|
| **Diphtheria**, Pseudomonas exotoxin A | **EF-2** ADP-ribosylation |
| **Shiga**, Shiga-like | Cleave **60S rRNA** |
| **Cholera**, ETEC heat-labile | ↑ cAMP (**Gs** on) |
| **Pertussis** | ↑ cAMP (**Gi** off) |
| **Tetanus** | Blocks **glycine and GABA** release |
| **Botulinum** | Blocks **ACh** release |

> Diphtheria toxin: ADP-ribosylates EF-2.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0024';
UPDATE questions SET why = '**Tetanus**: **Clostridium tetani** spores germinate in anaerobic wounds and release **tetanospasmin**. The toxin travels **retrogradely** along motor axons to the spinal cord and cleaves **synaptobrevin**, blocking release of **glycine and GABA** from **Renshaw cells and inhibitory interneurons**. Without inhibition, motor neurons fire continuously: **spastic paralysis**.

## Features
| Feature | Detail |
|---|---|
| **Trismus** (lockjaw) | Often first sign |
| **Risus sardonicus** | Fixed grin |
| **Opisthotonus** | Back arching |
| Spasms | Triggered by noise, light, touch |
| Autonomic | Tachycardia, sweating, BP swings |
| **Neonatal tetanus** | Unclean cord care; prevented by maternal tetanus toxoid |

## Management
Human **tetanus immunoglobulin**, wound debridement, **metronidazole**, benzodiazepines, quiet dark room, airway support (often ICU), and **toxoid** (disease does not give immunity).

## Tetanus vs botulism
| Feature | **Tetanus** | **Botulism** |
|---|---|---|
| Blocks | **Glycine/GABA** (inhibitory) | **ACh** at NMJ |
| Paralysis | **Spastic** | **Flaccid**, descending |
| Both | Cleave **SNARE** proteins | |

> Tetanus toxin blocks inhibitory glycine and GABA → spastic paralysis.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0025';
UPDATE questions SET why = '**Listeria monocytogenes**: a **Gram-positive rod** with **tumbling motility** at 25 °C, **β-haemolysis**, and growth at **refrigerator temperatures** ("**cold enrichment**"). It spreads from cell to cell using **actin rockets** and escapes the phagosome with **listeriolysin O**.

## Listeria
| Feature | Detail |
|---|---|
| Sources | **Unpasteurised dairy, soft cheese**, deli meats, coleslaw |
| At risk | **Pregnancy**, **neonates**, elderly, immunocompromised (cell-mediated immunity defects) |
| Disease | **Amnionitis, abortion**, granulomatosis infantiseptica, **neonatal sepsis and meningitis**, adult meningitis |
| Treatment | **Ampicillin** ± gentamicin; co-trimoxazole if allergic |
| Resistant | **All cephalosporins** (intrinsic) |

**Empirical meningitis cover** in neonates, over-50s and immunocompromised adults adds **ampicillin** to a cephalosporin to cover Listeria.

> Pregnancy + soft cheese + tumbling Gram-positive rod = Listeria → ampicillin.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0027';
UPDATE questions SET why = '**Gas gangrene (clostridial myonecrosis)** is caused mainly by **Clostridium perfringens**. Its **α-toxin** is a **lecithinase (phospholipase C)** that splits membrane phospholipids, destroying muscle, red cells, platelets and white cells (hence **few neutrophils** in the wound). Fermentation produces **gas** (crepitus).

## C. perfringens
| Feature | Detail |
|---|---|
| Lab | **Double zone of β-haemolysis**; **Nagler reaction** (lecithinase, inhibited by antitoxin); **stormy fermentation** of milk |
| Diseases | **Gas gangrene**, **food poisoning** (reheated meat), necrotising enteritis |
| Treatment | **Urgent surgical debridement**, high-dose **penicillin + clindamycin** (clindamycin suppresses toxin production), hyperbaric oxygen |

## Clostridial diseases
| Species | Toxin | Disease |
|---|---|---|
| **C. perfringens** | **α-toxin** (lecithinase) | **Gas gangrene**, food poisoning |
| C. tetani | Tetanospasmin | Tetanus |
| C. botulinum | Botulinum | Botulism |
| C. difficile | Toxins A and B | Pseudomembranous colitis |

> Gas gangrene: C. perfringens α-toxin (lecithinase).', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0030';
UPDATE questions SET why = '**Neisseria gonorrhoeae** changes its **pili (pilin)** and **Opa proteins** by **antigenic and phase variation**, so antibodies from a previous infection do not protect. There is **no vaccine**.

## Gonorrhoea
| Feature | Detail |
|---|---|
| Lab | Gram-negative **intracellular diplococci**; **Thayer-Martin** medium; **NAAT** is the test of choice |
| Men | Urethritis, epididymitis |
| Women | Cervicitis, **PID**, infertility, ectopic pregnancy; often asymptomatic |
| Neonates | **Ophthalmia neonatorum** (days 2–5) |
| Disseminated | **Septic arthritis** (knee), tenosynovitis, pustular skin lesions |
| Treatment | **IM ceftriaxone**; add **doxycycline** if chlamydia not excluded; treat partners |

## Gonococcus vs meningococcus
| Feature | Gonococcus | Meningococcus |
|---|---|---|
| Capsule | **No** | **Yes** |
| Sugar fermentation | Glucose | **Glucose + maltose** |
| Vaccine | **None** | Yes |
| Treatment | Ceftriaxone | Ceftriaxone |

> Gonorrhoea: pilus variation → no lasting immunity; treat with ceftriaxone.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0032';
UPDATE questions SET why = '**Haemophilus influenzae** requires **factor X (haemin)** and **factor V (NAD⁺)**. **Chocolate agar** (lysed blood) releases both. On blood agar, it grows near S. aureus, which supplies NAD by lysing red cells: **satellitism**.

## H. influenzae
| Feature | Detail |
|---|---|
| Type b (Hib) capsule | **Polyribosyl-ribitol phosphate (PRP)** |
| Hib disease | **Epiglottitis**, **meningitis**, septic arthritis, cellulitis, bacteraemia (under 5s) |
| Non-typeable | **Otitis media**, sinusitis, COPD exacerbations, conjunctivitis |
| Treatment | **Ceftriaxone** (invasive); amoxicillin ± clavulanate (mucosal) |
| Prophylaxis | Rifampicin for close contacts |
| Vaccine | **Hib conjugate** (PRP + protein), in pentavalent |

## Acute epiglottitis
"**4 Ds**": drooling, dysphagia, dysphonia, distress. **Thumb sign** on lateral neck X-ray. **Do not examine the throat**; secure the airway in theatre.

## Fastidious organisms and their needs
| Organism | Needs |
|---|---|
| **Haemophilus** | **X + V** |
| **Legionella** | **Cysteine + iron** (BCYE) |
| Bordetella | Charcoal, blood (Bordet-Gengou, Regan-Lowe) |

> H. influenzae: needs X and V, grows on chocolate agar, satellitism with S. aureus.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0033';
UPDATE questions SET why = 'This is **typhoid fever** caused by **extensively drug-resistant (XDR) Salmonella Typhi**, which emerged in **Sindh, Pakistan, in 2016**. XDR strains resist the first-line drugs (**ampicillin, chloramphenicol, co-trimoxazole**), **fluoroquinolones** and **third-generation cephalosporins**. Treatment: **azithromycin** (uncomplicated) or **meropenem** (complicated or severe).

## Typhoid
| Feature | Detail |
|---|---|
| Transmission | Faecal-oral (water, food); humans only reservoir; **carriers** (gallbladder) |
| Pathogenesis | Invades **Peyer patches** → macrophages → bloodstream → reticuloendothelial system |
| Week 1 | **Step-ladder fever**, relative bradycardia, **blood culture +** |
| Week 2 | **Rose spots**, splenomegaly, **stool/urine culture +**, Widal rises |
| Week 3 | Complications: **ileal perforation**, bleeding |
| Best culture | **Bone marrow** (highest yield, even after antibiotics) |
| Prevention | Safe water, **typhoid conjugate vaccine (TCV)** in Pakistan''s EPI |

**Mnemonic for blood, bone marrow, stool, urine timing**: "**BASU**" (Blood week 1, Antibodies week 2, Stool week 3, Urine week 4).

> XDR typhoid (Pakistan): azithromycin or meropenem.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0036';
UPDATE questions SET why = '**Cholera toxin** (A-B toxin, gene on a phage, **CTXφ**): the A subunit **ADP-ribosylates the Gs α-subunit**, locking it "on". **Adenylyl cyclase** stays active, **cAMP rises**, and **CFTR** pumps out **chloride**, with Na⁺ and water following: massive secretory diarrhoea. The mucosa is **not damaged**.

## Cholera
| Feature | Detail |
|---|---|
| Organism | **Comma-shaped**, **darting motility**, oxidase +; serogroups O1, O139 |
| Culture | **TCBS** (yellow colonies), alkaline peptone water enrichment |
| Infective dose | **High** (acid sensitive; achlorhydria increases risk) |
| Stools | **Rice-water**, fishy smell, up to 1 L/hour |
| Treatment | **Rehydration (ORS, IV Ringer lactate)** is the key; antibiotic (**doxycycline**, azithromycin) shortens illness |
| ORS | Glucose-sodium **co-transport (SGLT1)** still works |

## Toxins acting on G proteins
| Toxin | Target | Result |
|---|---|---|
| **Cholera**, ETEC heat-labile | **Gs activated** | cAMP ↑ |
| **Pertussis** | **Gi inhibited** | cAMP ↑ |
| ETEC heat-stable | Guanylyl cyclase | cGMP ↑ |

> Cholera toxin: Gs locked on → cAMP ↑ → chloride and water secretion.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0038';
UPDATE questions SET why = '**Helicobacter pylori** is a curved, **flagellated**, microaerophilic Gram-negative rod. Its **urease** splits urea into **ammonia and CO₂**, raising local pH so it survives in the stomach mucus. The **rapid urease (CLO) test** detects the pH rise (phenol red turns **pink**).

## H. pylori
| Feature | Detail |
|---|---|
| Diseases | **Duodenal ulcer** (~90%), **gastric ulcer** (~70%), chronic antral gastritis, **gastric adenocarcinoma**, **MALT lymphoma** |
| Virulence | **Urease**, flagella, **CagA**, VacA |
| Non-invasive tests | **Urea breath test**, **stool antigen** (stop PPI 2 weeks, antibiotics 4 weeks before) |
| Invasive | Rapid urease test, histology, culture |
| Treatment | **PPI + 2 antibiotics** (e.g. clarithromycin + amoxicillin) or bismuth quadruple therapy, 14 days |

**Other urease-positive organisms**: Proteus, Klebsiella, S. saprophyticus, Ureaplasma, Cryptococcus, Nocardia.

**MALT lymphoma** can regress after H. pylori eradication.

> H. pylori: urease → ammonia; positive rapid urease test.', wrong = '{"0": "Catalase breaks down H₂O₂; it is not what the rapid biopsy test detects.\n\n**Would be correct if** the question asked which enzyme lets organisms survive in **chronic granulomatous disease** patients.", "1": "Coagulase is a S. aureus enzyme.\n\n**Would be correct if** the question asked how to identify **Staphylococcus aureus**.", "2": "Lecithinase is the α-toxin of C. perfringens.\n\n**Would be correct if** the question asked about **gas gangrene**.", "4": "β-Lactamase causes resistance to penicillins but does not help survival in acid.\n\n**Would be correct if** the question asked why **amoxicillin alone** fails against some organisms."}', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0039';
UPDATE questions SET why = '**Brucellosis** ("**undulant fever**", Malta fever) is a zoonosis from **unpasteurised milk and cheese** or contact with **goats, sheep, cattle, camels** (farmers, vets, abattoir workers). **Brucella** are small Gram-negative **facultative intracellular** coccobacilli that live in macrophages of the reticuloendothelial system.

## Brucellosis
| Feature | Detail |
|---|---|
| Species | **B. melitensis** (goats, sheep; most severe), B. abortus (cattle), B. suis (pigs), B. canis |
| Fever | **Undulant**, drenching sweats (musty smell) |
| Complications | **Sacroiliitis, spondylitis**, orchitis, endocarditis, hepatosplenomegaly |
| Diagnosis | **Blood culture** (prolonged incubation; warn lab: hazard), **serology** (SAT ≥ 1:160), bone marrow culture |
| Treatment | **Doxycycline + rifampicin** (6 weeks) or doxycycline + streptomycin/gentamicin |

## Occupational zoonoses
| Disease | Source |
|---|---|
| Brucellosis | Raw milk, livestock |
| **Q fever** (Coxiella) | Inhaled dust from **birth products** of sheep/goats |
| **Leptospirosis** | **Rat urine** in water (farmers, sewer workers, floods) |
| Anthrax | Hides, wool |

> Shepherd + raw goat milk + undulant fever + sacroiliitis = Brucella melitensis.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0045';
UPDATE questions SET why = '**Mycoplasma pneumoniae** causes **atypical ("walking") pneumonia** in young adults (schools, barracks). It has **no cell wall** (membrane contains **sterols**), so **β-lactams cannot work**. It also does not Gram stain.

## Mycoplasma pneumoniae
| Feature | Detail |
|---|---|
| Clinical | Dry cough, headache, X-ray worse than clinical picture |
| **Cold agglutinins** (IgM anti-I) | **Cold autoimmune haemolysis** |
| Extrapulmonary | **Bullous myringitis**, **erythema multiforme / SJS**, encephalitis, Guillain-Barré |
| Culture | **Eaton agar** ("fried egg" colonies), slow |
| Diagnosis | PCR, serology |
| Treatment | **Macrolides** (azithromycin), doxycycline, fluoroquinolones |

## Atypical pneumonia organisms
Mycoplasma, **Chlamydophila pneumoniae**, **Legionella**, Coxiella. They are not covered by β-lactams; use **macrolides, tetracyclines or quinolones**.

> No cell wall → β-lactams fail; treat Mycoplasma with azithromycin.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0046';
UPDATE questions SET why = '**Bacterial vaginosis (BV)**: loss of normal **Lactobacillus** and overgrowth of anaerobes, especially **Gardnerella vaginalis**. It is not a classic STI.

## Amsel criteria (3 of 4)
1. Thin, grey-white homogeneous discharge
2. **pH > 4.5**
3. **Positive whiff test** (fishy amine smell with 10% KOH)
4. **Clue cells** (epithelial cells coated with bacteria)

## Vaginal discharge compared
| Feature | **BV** | **Candida** | **Trichomonas** |
|---|---|---|---|
| Discharge | Thin, grey, **fishy** | **Thick, white, curdy** | **Frothy, yellow-green**, smelly |
| Itch | Little | **Marked** | Itch, soreness |
| pH | **> 4.5** | **Normal (< 4.5)** | **> 4.5** |
| Microscopy | **Clue cells** | **Pseudohyphae** | **Motile flagellates**; **strawberry cervix** |
| Treatment | **Metronidazole** (or clindamycin) | **Fluconazole** / clotrimazole | **Metronidazole** (treat partner) |

BV in pregnancy increases risk of **preterm birth**.

> Fishy discharge + pH > 4.5 + clue cells = BV → metronidazole.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0050';
UPDATE questions SET why = '**Proteus mirabilis** (and other urease producers such as Klebsiella) split **urea → ammonia**, making urine **alkaline**. Magnesium, ammonium and phosphate then precipitate as **struvite (triple phosphate)** stones, which can grow into **staghorn calculi** filling the renal pelvis.

## Proteus
| Feature | Detail |
|---|---|
| Colonies | **Swarming** motility on blood agar, fishy smell |
| Biochemistry | **Urease +**, H2S +, non-lactose fermenter |
| Weil-Felix | Its antigens (OX-19, OX-2, OX-K) cross-react with rickettsiae |
| Disease | UTI, **struvite stones**, catheter infections |

## Kidney stones
| Stone | Urine pH | X-ray | Crystals |
|---|---|---|---|
| **Calcium oxalate** (commonest) | Any | **Opaque** | **Envelope** / dumbbell |
| **Struvite** | **Alkaline** | Opaque | **Coffin-lid** |
| **Uric acid** | **Acid** | **Lucent** | Rhomboid |
| **Cystine** | Acid | Faintly opaque | **Hexagonal** |

**Treatment**: remove the stone completely (percutaneous nephrolithotomy) and treat infection; bacteria live inside the stone.

> Urease-positive Proteus → alkaline urine → struvite staghorn.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0053';
UPDATE questions SET why = '**Campylobacter jejuni** is the commonest bacterial cause of gastroenteritis in many countries and the commonest infection preceding **Guillain-Barré syndrome (GBS)**. Antibodies against its **lipooligosaccharide** cross-react with **gangliosides** on peripheral nerves (**molecular mimicry**).

## Campylobacter jejuni
| Feature | Detail |
|---|---|
| Shape | **Comma or S-shaped**, "seagull wings", Gram-negative |
| Growth | **Microaerophilic**, grows at **42 °C** |
| Source | **Poultry**, unpasteurised milk, contaminated water |
| Disease | Fever, cramps, **bloody diarrhoea**; can mimic appendicitis |
| Complications | **Guillain-Barré** (esp. AMAN variant), **reactive arthritis** (HLA-B27) |
| Treatment | Usually self-limiting; **azithromycin** if severe |

## Guillain-Barré
Ascending flaccid weakness, **areflexia**, CSF **albuminocytological dissociation**; treat with **IVIG** or plasma exchange; monitor **FVC**.

> Bloody diarrhoea from chicken then GBS = Campylobacter jejuni.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0054';
UPDATE questions SET why = '**Impetigo** (honey-coloured crusts) is caused by **S. aureus** and/or **group A Streptococcus (S. pyogenes)**. **Nephritogenic** GAS strains can cause **post-streptococcal glomerulonephritis (PSGN)** after **skin** (about 3–6 weeks) or throat (1–2 weeks) infection.

## PSGN
| Feature | Detail |
|---|---|
| Mechanism | **Immune complex** (type III) deposition |
| Clinical | **Haematuria (cola urine)**, oedema, **hypertension**, oliguria (nephritic) |
| Labs | **Low C3** (returns to normal in 6–8 weeks), **raised ASO** (throat) or **anti-DNase B** (skin) |
| Biopsy | **Subepithelial humps** on EM, lumpy-bumpy IF |
| Prognosis | Children usually recover fully |

## Rheumatic fever vs PSGN
| Feature | Rheumatic fever | PSGN |
|---|---|---|
| After skin infection? | **No** | **Yes** |
| Prevented by antibiotics | Yes | **No** |

> Impetigo then cola urine and oedema = GAS → PSGN.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0059';
UPDATE questions SET why = 'This is **cryptococcal meningitis** due to **Cryptococcus neoformans**, an encapsulated yeast found in **pigeon droppings**. It affects people with **CD4 < 100**. The **polysaccharide capsule** shows as a halo on **India ink** and is detected by the **cryptococcal antigen (CrAg)** test, the most sensitive test.

## Treatment phases
| Phase | Drugs |
|---|---|
| **Induction** | **Amphotericin B (liposomal) + flucytosine**; where flucytosine is unavailable, as often in Pakistan, amphotericin B + high-dose fluconazole |
| Consolidation | High-dose fluconazole |
| Maintenance | Fluconazole until immune recovery |

- **Repeated lumbar punctures** to lower raised pressure
- Start ART after **4 to 6 weeks** (early ART raises IRIS deaths)

## Lab features
| Test | Finding |
|---|---|
| India ink | Halo around yeast |
| **Mucicarmine** | Capsule stains red |
| Culture | Urease positive, grows at 37 °C |
| **CrAg (lateral flow)** | Most sensitive |

> HIV + CD4 < 100 + chronic meningitis + India ink halo = cryptococcus: amphotericin B + flucytosine.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0081';
UPDATE questions SET why = 'This is **pityriasis (tinea) versicolor**, a superficial infection by the lipophilic yeast **Malassezia** species (M. furfur; M. globosa is the commonest isolate). It produces **azelaic acid**, which inhibits melanin production, giving **hypopigmented** patches, especially after sun exposure; hyperpigmented forms also occur.

## Key points
- **Hot, humid** weather, sweating, oily skin
- **KOH**: **spaghetti and meatballs** (short hyphae + yeasts)
- **Wood''s lamp**: yellow-green fluorescence
- Treatment: **selenium sulfide** or **ketoconazole shampoo**, topical azoles; oral itraconazole/fluconazole if extensive

Malassezia also causes **seborrhoeic dermatitis** and line sepsis in neonates on **lipid infusions**.

> Spaghetti and meatballs on KOH = pityriasis versicolor (Malassezia).', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0088';
UPDATE questions SET options = '["Fluconazole", "Amphotericin B deoxycholate", "Voriconazole", "No treatment if the patient improves after line removal", "An echinocandin such as caspofungin"]', wrong = '{"0": "Fluconazole is the **step-down** drug once the isolate is known to be susceptible and the patient is stable. In a critically ill ICU patient an echinocandin comes first, because some species (C. glabrata, C. krusei) resist fluconazole.\n\n**Would be correct if** a stable patient had fluconazole-susceptible C. albicans and had already improved on an echinocandin for 5 to 7 days.", "1": "Amphotericin B deoxycholate kills Candida but is nephrotoxic and causes infusion reactions and low potassium, so it is no longer first line for candidaemia.\n\n**Would be correct if** neither an echinocandin nor fluconazole were available, as in some district hospitals, with renal function and potassium checked daily.", "2": "Voriconazole covers Candida but is a mould-active azole with many interactions; it offers no advantage as first treatment of candidaemia.\n\n**Would be correct if** a neutropenic patient had invasive pulmonary aspergillosis with nodules and a halo sign on CT.", "3": "Candidaemia always needs systemic antifungal treatment because of the risk of metastatic infection such as endophthalmitis.\n\n**Would be correct if** the question asked about a **coagulase-negative staphylococcus** in a single culture bottle, which may be a contaminant."}', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0092';
UPDATE questions SET why = 'Aspiration of **oral anaerobes** (Prevotella, Fusobacterium, Peptostreptococcus) after loss of consciousness causes a **foul-smelling lung abscess**, often in the **dependent segments** (right lower lobe, or posterior segment of the right upper lobe when supine).

## Treatment
**Clindamycin**, or **ampicillin-sulbactam / co-amoxiclav / piperacillin-tazobactam**; metronidazole alone misses aerobic streptococci.

## Anaerobes
| Feature | Detail |
|---|---|
| Clues | **Foul smell**, gas, abscess, necrotic tissue, **no growth on aerobic culture** |
| Above the diaphragm | Mouth flora: Prevotella, Fusobacterium, Peptostreptococcus |
| Below the diaphragm | **Bacteroides fragilis** |
| Drugs | **Metronidazole**, clindamycin, carbapenems, β-lactam/inhibitor combinations, moxifloxacin |
| Ineffective | **Aminoglycosides** (need oxygen for uptake), aztreonam |

> Aspiration + foul-smelling abscess = anaerobes: clindamycin or a β-lactam/inhibitor combination.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0158';
UPDATE questions SET options = '["Recipient T cells responding to donor MHC", "Chronic vascular fibrosis from repeated injury", "Donor T cells attacking recipient tissues", "Preformed recipient antibodies against donor antigens", "Calcineurin inhibitor toxicity"]', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0165';
UPDATE questions SET options = '["A single set taken from an existing central line", "One set only, taken after the first antibiotic dose", "Culture of a urine sample instead", "Swab of the skin over the heart", "Three sets from separate venepuncture sites at separate times before antibiotics, with adequate blood volume"]', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0175';
UPDATE questions SET difficulty = 'moderate', stem = 'After cardiac arrest with 6 minutes of no circulation, a patient survives but has memory loss. Which cells are most vulnerable to brief global hypoxia?', why = 'Neurons tolerate only **3 to 5 minutes** of hypoxia. The most sensitive are **hippocampal CA1 pyramidal cells** (Sommer sector), **cerebellar Purkinje cells**, and pyramidal cells of **cortical layers 3, 5 and 6** (laminar necrosis). Hippocampal loss explains **memory impairment** after cardiac arrest.

## How long cells survive without oxygen
| Cell | Irreversible after |
|---|---|
| **Neurons** | **3–5 min** |
| Cardiac myocytes | About 20–40 min (Robbins; BRS gives 1–2 h) |
| Hepatocytes | 1–2 h |
| Skeletal muscle | Many hours |
| Fibroblasts, fat | Longest |

Global hypoxia also causes **watershed (border zone) infarcts** between the ACA, MCA and PCA territories.

> Most vulnerable to hypoxia: hippocampus CA1, Purkinje cells, cortical layers 3, 5, 6.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0002';
UPDATE questions SET why = 'Apoptosis is **programmed, energy-dependent** death of **single cells**. The cell **shrinks**, chromatin **condenses** (pyknosis) and fragments, the membrane stays **intact** and buds off **apoptotic bodies**, which neighbours eat quickly. Because contents are not spilled, there is **no inflammation**.

## Necrosis versus apoptosis
| Feature | Necrosis | Apoptosis |
|---|---|---|
| Cells | **Groups, sheets** | **Single cells** |
| Size | **Swelling** | **Shrinkage** |
| Membrane | **Ruptures** | **Intact** (blebs, phosphatidylserine flips out) |
| Inflammation | **Yes** | **No** |
| Energy, genes | Passive | **Active** (ATP, gene expression) |
| DNA on gel | **Smear** (random) | **Ladder** (180–200 bp steps) |
| Example | Infarct | Embryo digits, endometrium, **Councilman bodies** in hepatitis |

> Apoptosis: single, shrunken, no inflammation, DNA ladder.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0004';
UPDATE questions SET why = '**Dystrophic calcification** is calcium deposited in **damaged or dead tissue** while **serum calcium is normal**. Examples: **atherosclerotic plaques**, **aged or damaged heart valves** (calcific aortic stenosis), **caseous TB**, fat necrosis, dead parasites, and **psammoma bodies**.

**Metastatic calcification** occurs in **normal tissue** when serum calcium (or phosphate) is **high**: hyperparathyroidism, renal failure, vitamin D excess, bone destruction by tumour, milk-alkali syndrome, sarcoidosis.

## Compare
| Feature | Dystrophic | Metastatic |
|---|---|---|
| Tissue | **Damaged, necrotic** | **Normal** |
| Serum Ca | **Normal** | **High** (or high phosphate) |
| Sites | Plaques, valves, TB, tumours | **Lung (alveolar walls), kidney, gastric mucosa, vessels** (alkaline sites) |

Psammoma bodies (laminated calcium): **papillary thyroid carcinoma, serous ovarian tumours, meningioma, mesothelioma**.

> Normal serum Ca + damaged tissue = dystrophic.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0007';
UPDATE questions SET why = 'A **pseudomembrane** forms when a toxin kills surface epithelium and a mixture of **necrotic cells, fibrin and neutrophils** sticks to the mucosa. Removing it tears the raw surface, so it **bleeds**. Classic examples: **diphtheria** (pharynx) and **Clostridioides difficile** (pseudomembranous colitis).

## Patterns
| Pattern | Exudate | Example |
|---|---|---|
| **Serous** | Thin protein-poor fluid | **Blister** of burn, effusion |
| **Fibrinous** | Fibrin in a cavity | **Pericarditis** ("bread and butter") in uraemia, rheumatic fever, after MI |
| **Suppurative** | **Pus** (neutrophils, liquefied tissue) | Abscess (often *Staphylococcus aureus*), acute appendicitis |
| **Pseudomembranous** | Necrotic membrane on mucosa | **Diphtheria, C. difficile** |
| **Ulcer** | Loss of surface epithelium | Peptic ulcer |
| **Granulomatous** | Epithelioid macrophages | TB, sarcoidosis |

> Diphtheria, C. difficile → pseudomembrane.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0015';
UPDATE questions SET chapter = 'Immunopathology', difficulty = 'moderate', source = 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0020';
UPDATE questions SET why = '**Lines of Zahn** are alternating **pale (platelet + fibrin)** and **dark (red cell)** layers. They form only in **flowing blood**, so they prove the thrombus formed **before death**. A **postmortem clot** has no lines, is gelatinous, with a red "currant jelly" bottom and yellow "chicken fat" top, and is **not attached** to the wall.

## Thrombus versus postmortem clot
| Feature | Antemortem thrombus | Postmortem clot |
|---|---|---|
| Lines of Zahn | **Present** | Absent |
| Attachment | **Attached** to wall | Not attached |
| Texture | Firm, dry, friable | Rubbery, shiny, gelatinous |
| Shape | Fills the vessel imperfectly | Cast of vessel |

## Fates of a thrombus
**Propagation**, **embolisation**, **dissolution** (fibrinolysis), **organisation** (granulation tissue grows in) and **recanalisation** (new channels).

> Lines of Zahn = formed in flowing blood = before death.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0025';
UPDATE questions SET why = '**Fat embolism syndrome** follows **long bone fractures** (femur, tibia) or extensive soft tissue injury, typically **24 to 72 hours** later. Fat globules from marrow enter torn veins, lodge in lung and brain capillaries; free fatty acids damage endothelium; platelets stick to fat.

## Classic triad
| Feature | Why |
|---|---|
| **Respiratory distress** (hypoxaemia) | Lung capillaries blocked, ARDS-like |
| **Neurological change** (confusion, coma) | Brain microemboli |
| **Petechial rash** (chest, axillae, conjunctivae) | Capillary damage + thrombocytopenia |

Fat droplets can be seen in urine, retina, or with **Oil red O** stain at autopsy.

## Other emboli
| Embolus | Setting |
|---|---|
| **Air** | Neck vein surgery, central lines, pulmonary barotrauma in divers |
| **Gas (nitrogen)** | **Decompression sickness**: dissolved nitrogen forms bubbles on rapid ascent ("the bends", caisson disease) |
| **Amniotic fluid** | Labour: sudden dyspnoea, shock, **DIC**; fetal squames in maternal lung |
| **Tumour, septic, cholesterol** | Cancer, endocarditis, after angiography |

> Long bone fracture + 1–3 days + hypoxia + confusion + petechiae = fat embolism.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0027';
UPDATE questions SET why = '**DIC** is a **consumptive coagulopathy**. A trigger releases **tissue factor** (placenta, amniotic fluid, tumour) or damages endothelium (sepsis). Clotting starts all over the microcirculation, **using up** platelets and factors (fibrinogen, V, VIII). Fibrinolysis breaks down clots → **D-dimer** and FDPs. The patient both **clots** (microthrombi, organ damage, schistocytes) and **bleeds**.

```flow
Trigger (obstetric, sepsis, trauma, cancer, snake bite) → tissue factor / endothelial injury
→ widespread thrombin → microthrombi → schistocytes, organ ischaemia
→ platelets + factors consumed → PT ↑, aPTT ↑, fibrinogen ↓, platelets ↓ → bleeding
→ plasmin → FDPs, D-dimer ↑
```

## Compare
| Disorder | Platelets | PT/aPTT | Fibrinogen | Schistocytes |
|---|---|---|---|---|
| **DIC** | ↓ | **↑ / ↑** | **↓** | Yes |
| **TTP / HUS** | ↓ | **Normal** | Normal | Yes |
| **ITP** | ↓ | Normal | Normal | No |

Causes ("STOP Making New Thrombi"): **S**epsis, **T**rauma, **O**bstetric (abruption, amniotic fluid embolism, retained dead fetus), **P**ancreatitis, **M**alignancy (**APL, M3**; mucin-secreting adenocarcinoma), **N**ephrotic, **T**ransfusion reaction.

> DIC: low platelets + long PT/aPTT + low fibrinogen + high D-dimer.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0030';
UPDATE questions SET why = 'Both mean **more blood in a tissue**, but for opposite reasons.

## Compare
| Feature | Hyperaemia (active) | Congestion (passive) |
|---|---|---|
| Cause | **Arteriolar dilation**: more blood **in** | **Reduced venous outflow**: blood **cannot get out** |
| Colour | **Bright red** (oxygenated) | **Blue-red** (deoxygenated, **cyanosis**) |
| Examples | Exercise, **inflammation**, blushing, menopause flush | **Heart failure**, DVT, venous obstruction, cirrhosis |
| Chronic effect | None | Hypoxia, atrophy, fibrosis, haemorrhage (nutmeg liver, heart failure cells) |

> Hyperaemia = more in (red); congestion = can''t get out (blue).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0040';
UPDATE questions SET why = '**Systemic sclerosis (scleroderma)**: **endothelial injury** and immune activation (CD4 T cells, cytokines such as **TGF-β**) activate **fibroblasts**, which lay down **excess collagen**. Small arteries narrow (**Raynaud**), and organs become fibrotic.

## Forms
| Feature | Limited (CREST) | Diffuse |
|---|---|---|
| Skin | Fingers, forearms, face | Widespread, trunk |
| Course | Slow | Rapid organ involvement |
| Antibody | **Anti-centromere** | **Anti-Scl-70 (topoisomerase I)**, anti-RNA polymerase III |
| Key risk | **Pulmonary hypertension** | **Interstitial lung fibrosis**, **renal crisis** |

**CREST**: **C**alcinosis, **R**aynaud, **o**esophageal dysmotility (lower 2/3 smooth muscle → reflux, dysphagia), **S**clerodactyly, **T**elangiectasia.

**Scleroderma renal crisis**: sudden malignant hypertension; treat with **ACE inhibitors**.

> Scleroderma: fibroblasts + collagen; CREST = anti-centromere.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0049';
UPDATE questions SET why = '**SCID** = absent **T cell** and (functional) **B cell** immunity. The **most common** form is **X-linked**, from a mutation of the **common γ chain (IL-2Rγ)** shared by IL-2, 4, 7, 9, 15, 21 receptors. The second is autosomal recessive **adenosine deaminase (ADA) deficiency**: **dATP** builds up and blocks **ribonucleotide reductase**, so dividing lymphocytes cannot make DNA and die.

## SCID
| Feature | Detail |
|---|---|
| Infections | **Viral, fungal, bacterial, opportunistic** (Candida, Pneumocystis), from early infancy |
| Signs | Failure to thrive, chronic diarrhoea, **no thymic shadow** |
| Danger | **Live vaccines** (BCG, rotavirus), **non-irradiated blood** (GVHD) |
| Treatment | **Bone marrow transplant**; ADA: enzyme replacement, gene therapy |

Screening: **TREC** (T cell receptor excision circles) low in newborn blood spots.

> SCID: no T or B function; ADA deficiency → toxic dATP.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0055';
UPDATE questions SET why = '**AFP** is made by **yolk sac** elements (and fetal liver). A very high AFP means a **non-seminomatous** germ cell tumour with **yolk sac** component (Schiller-Duval bodies). **Pure seminoma never raises AFP**; if AFP is high, treat as non-seminoma.

## Germ cell tumour markers
| Tumour | AFP | hCG |
|---|---|---|
| **Seminoma** | **Normal** | Normal or mildly ↑ |
| **Yolk sac** | **↑↑** | Normal |
| **Choriocarcinoma** | Normal | **↑↑** |
| **Embryonal carcinoma** | Variable | Variable |

LDH is not specific to any type; it reflects the **bulk** of disease.

## Other markers
| Marker | Tumour |
|---|---|
| **AFP** | HCC, yolk sac |
| **CEA** | Colorectal (follow-up), others |
| **CA-125** | Ovarian (epithelial) |
| **CA 19-9** | Pancreas |
| **PSA** | Prostate |
| **Calcitonin** | Medullary thyroid |
| **β2-microglobulin** | Myeloma, lymphoma |

Markers are best for **monitoring** treatment and recurrence, not for screening (except PSA, debated).

> High AFP in testis = yolk sac element; pure seminoma never raises AFP.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0068';
UPDATE questions SET why = '**Staging** describes **how far the cancer has spread**: **TNM** (**T**umour size and local invasion, **N**odes, **M**etastasis). It is the **most important prognostic factor** for most solid tumours and guides treatment.

**Grading** describes **how differentiated** the cells look (well, moderately, poorly) and mitotic activity. It matters, but less than stage.

## Compare
| Feature | Grade | Stage |
|---|---|---|
| Measures | **How abnormal** the cells look | **How far** it has spread |
| Based on | Microscopy | Imaging, surgery, pathology |
| Prognostic weight | Less | **Greater** |

Mnemonic: **S**tage = **S**pread.

> Stage beats grade for prognosis.', wrong = '{"0": "Grade matters but usually less than stage.\n\n**Would be correct if** the question asked about prognosis in tumours where grade dominates, such as **soft tissue sarcomas** or brain gliomas.", "1": "Sex is not a major prognostic factor for most cancers.\n\n**Would be correct if** the question asked about the **incidence** of sex-specific cancers.", "2": "Mitotic count is part of grading only.\n\n**Would be correct if** the question asked about scoring **GIST** malignancy risk.", "4": "Colour reflects pigment, bleeding or necrosis; it does not predict how a tumour behaves.\n\n**Would be correct if** the factor were the **depth** of a pigmented skin lesion (Breslow thickness), which, unlike its colour, does predict outcome in melanoma."}', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0069';
UPDATE questions SET source = 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and paediatric diseases)', stem = 'An infant born to first-cousin parents develops progressive weakness, an exaggerated startle response and loses milestones. There is a cherry-red spot on the macula but no hepatosplenomegaly. Which enzyme is deficient?', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0083';
UPDATE questions SET source = 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and paediatric diseases)', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0089';
UPDATE questions SET source = 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and paediatric diseases)', why = '**Duchenne muscular dystrophy** (X-linked recessive, Xp21): **frameshift** deletions in the huge **dystrophin** gene → **no dystrophin**, which normally links actin to the sarcolemma (via the dystroglycan complex). Muscle fibres tear and die, replaced by **fat and fibrous tissue**.

## Duchenne versus Becker
| Feature | Duchenne | Becker |
|---|---|---|
| Mutation | **Frameshift** | **In-frame** |
| Dystrophin | **Absent** | Reduced, abnormal |
| Onset | **< 5 years** | Teens |
| Course | Wheelchair by ~12, death 20s–30s (**dilated cardiomyopathy**, respiratory failure) | Milder, longer survival |

Signs: **Gowers sign** (proximal weakness), **calf pseudohypertrophy** (fat), very high **CK**, waddling gait.

> Gowers + calves + very high CK in a boy = Duchenne (frameshift, no dystrophin).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0090';
UPDATE questions SET why = '**Wilms tumour** is the most common **renal** tumour of childhood (2–5 years): a large flank mass, often with haematuria or hypertension. Histology is **triphasic**: **blastema** (small blue cells), **stroma**, **epithelium** (primitive tubules).

## Syndromes with Wilms tumour
| Syndrome | Gene | Features |
|---|---|---|
| **WAGR** | **WT1** deletion (11p13) | **W**ilms, **A**niridia, **G**enitourinary anomalies, **R**etardation |
| **Denys-Drash** | WT1 mutation | Wilms, gonadal dysgenesis, early nephropathy |
| **Beckwith-Wiedemann** | 11p15 (**WT2**, imprinting) | Macroglossia, organomegaly, hemihypertrophy, omphalocele, neonatal hypoglycaemia |

## Small round blue cell tumours of childhood
Neuroblastoma, **Wilms**, **Ewing**, **rhabdomyosarcoma**, lymphoma, retinoblastoma, medulloblastoma.

## Wilms versus neuroblastoma
| Feature | Wilms | Neuroblastoma |
|---|---|---|
| Crosses midline | Rarely | Often |
| Calcification | Rare | **Common** |
| Urine catecholamines | Normal | **↑ VMA/HVA** |

> Kidney mass + aniridia + GU anomaly + ID = WAGR (WT1).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0095';
UPDATE questions SET why = '**Edwards syndrome (trisomy 18)**: the second most common autosomal trisomy at birth. Most die within the first year.

## Compare trisomies
| Feature | Trisomy 21 | **Trisomy 18** | Trisomy 13 |
|---|---|---|---|
| Hands | Single palmar crease | **Clenched fists, overlapping fingers** | **Polydactyly** |
| Feet | Sandal gap | **Rocker-bottom feet** | Rocker-bottom |
| Head and face | Flat face | **Prominent occiput, micrognathia**, low-set ears | **Cleft lip/palate**, microphthalmia, **holoprosencephaly**, cutis aplasia |
| Heart | AVSD | VSD | VSD |
| Survival | Adulthood | Usually < 1 year | Usually < 1 year |

Screening for trisomy 18: **low** AFP, hCG, oestriol (all low).

**Cri du chat (5p−)**: cat-like cry, microcephaly, VSD.

> Clenched fists with overlapping fingers + rocker-bottom feet = Edwards (18).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0099';
UPDATE questions SET why = '**Pernicious anaemia**: autoimmune destruction of **parietal cells** (body and fundus) and antibodies against **intrinsic factor** → **B12 malabsorption** in the terminal ileum.

B12 is a cofactor for two reactions:
```flow
Homocysteine → methionine (methionine synthase, needs B12 + folate) → DNA synthesis
B12 or folate lack → homocysteine ↑ → DNA synthesis slow → megaloblasts, hypersegmented neutrophils
Methylmalonyl-CoA → succinyl-CoA (mutase, needs B12 only)
B12 lack → methylmalonic acid ↑ → abnormal fatty acids in myelin → subacute combined degeneration
```

## B12 versus folate
| Feature | B12 | Folate |
|---|---|---|
| Homocysteine | ↑ | ↑ |
| **Methylmalonic acid** | **↑** | Normal |
| **Neurological signs** | **Yes** (dorsal columns, lateral corticospinal tracts, neuropathy, dementia) | No |
| Stores | **Years** | Months |
| Causes | Pernicious anaemia, gastrectomy, ileal resection or Crohn, *Diphyllobothrium*, vegan diet, metformin | Poor diet, alcohol, pregnancy, methotrexate, phenytoin |

**Never treat B12 deficiency with folate alone**: blood improves, neurological damage progresses. Pernicious anaemia raises **gastric cancer** risk.

> B12 lack → methylmalonic acid ↑ → myelin damage.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0101';
UPDATE questions SET why = '**Cold agglutinin disease**: **IgM** antibodies (often against the **I antigen**) bind red cells in **cool peripheries** (< 30 °C), cause **agglutination** (blue fingers, ears, nose) and **fix complement** (C3). Haemolysis is mainly **extravascular** in the liver (C3b-coated cells); some intravascular.

## Warm versus cold
| Feature | **Warm AIHA** | **Cold agglutinin** |
|---|---|---|
| Antibody | **IgG** | **IgM** |
| Temperature | 37 °C | Cold |
| Site of destruction | **Spleen** | Liver (C3b), some intravascular |
| Film | **Spherocytes** | **Agglutination** |
| Direct Coombs | **IgG** (± C3) | **C3 only** |
| Causes | **SLE**, **CLL**, drugs (methyldopa, penicillin), idiopathic | ***Mycoplasma*, EBV**, lymphoma (Waldenström) |
| Treatment | Steroids, rituximab, splenectomy | **Keep warm**, rituximab |

> Cold + Mycoplasma/EBV + agglutination = IgM cold agglutinin.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0105';
UPDATE questions SET why = '**ALL** is the most common cancer of **childhood** (peak 2–5 years). **TdT** (in the nucleus) marks **immature lymphoblasts**. **CD10 (CALLA)** and **CD19** mark **B lineage**. Marrow failure → anaemia, infection, bleeding; bone pain; spread to **CNS** and **testes** (sanctuary sites, need CNS prophylaxis). Down syndrome increases risk.

## Prognosis in childhood ALL
| Better | Worse |
|---|---|
| Age 1–10 | < 1 or > 10 years |
| **Hyperdiploidy**, **t(12;21)** | **t(9;22)** (Philadelphia), **MLL (11q23)** rearrangement |
| Low white count | WBC > 50,000 |

**T-ALL**: adolescent boys, **mediastinal (thymic) mass**, CD2, CD3, CD7.

## ALL versus AML
| Feature | ALL | AML |
|---|---|---|
| Age | Children | Adults (median ~65) |
| Marker | **TdT**, CD10, CD19 / CD3 | **Myeloperoxidase**, CD13, CD33, CD117 |
| Clue | | **Auer rods** |

> Child + TdT+ + CD10+ CD19+ blasts = B-ALL.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0109';
UPDATE questions SET difficulty = 'moderate', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0110';
UPDATE questions SET why = '**CML** is a **myeloproliferative neoplasm** driven by the **Philadelphia chromosome**, **t(9;22)**, which makes **BCR-ABL**, a **constitutively active tyrosine kinase**. All stages of granulocytes appear in blood, with **basophilia** and massive **splenomegaly**.

## CML versus leukaemoid reaction
| Feature | CML | Leukaemoid reaction (infection) |
|---|---|---|
| **LAP score** | **Low** | **High** |
| Basophils | **↑** | Normal |
| Toxic granulation, Döhle bodies | No | Yes |
| BCR-ABL | **Positive** | Negative |

## Phases
Chronic → accelerated → **blast crisis** (behaves like AML, or ALL in a third).

**Treatment**: **imatinib** (and other tyrosine kinase inhibitors) block the ATP site of BCR-ABL.

> CML: t(9;22), BCR-ABL, basophils, low LAP, imatinib.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0111';
UPDATE questions SET why = '**CLL** is the most common leukaemia in **older adults** in the West. Small mature **B cells** that **aberrantly express CD5** (a T cell marker) and **CD23**. **Smudge cells** are fragile cells crushed during smear preparation.

## Complications
| Problem | Mechanism |
|---|---|
| **Hypogammaglobulinaemia** | Infections (most common cause of death) |
| **Autoimmune haemolytic anaemia** (warm), ITP | Immune dysregulation |
| **Richter transformation** | To **diffuse large B cell lymphoma** |

## CD5-positive B cell neoplasms
| Feature | CLL | Mantle cell |
|---|---|---|
| **CD23** | **+** | − |
| **Cyclin D1** | − | **+** (t(11;14)) |
| Behaviour | Usually slow | More aggressive |

> Elderly + small lymphocytes + smudge cells + CD5+ CD23+ = CLL.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0112';
UPDATE questions SET why = '**Waldenström macroglobulinaemia**: a **lymphoplasmacytic lymphoma** (often **MYD88 L265P** mutation) making **monoclonal IgM**. IgM is a large **pentamer** that greatly raises **blood viscosity**.

## Hyperviscosity
| Feature | Why |
|---|---|
| **Visual blurring**, **"sausage" retinal veins**, retinal haemorrhages | Sluggish flow |
| Headache, confusion, dizziness | Brain |
| **Bleeding** (nose, gums) | IgM coats platelets and factors |

## Waldenström versus myeloma
| Feature | Waldenström | Myeloma |
|---|---|---|
| Paraprotein | **IgM** | **IgG, IgA** |
| Lytic bone lesions | **No** | **Yes** |
| Hypercalcaemia | Rare | Common |
| Nodes, spleen | Often enlarged | Rare |

**Treatment** of hyperviscosity: **plasmapheresis**, then chemotherapy (rituximab, BTK inhibitors).

> IgM spike + hyperviscosity + no bone lesions = Waldenström.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0115';
UPDATE questions SET options = '["BCR-ABL", "CALR (calreticulin) mutation", "Von Hippel-Lindau loss", "PIGA", "JAK2 V617F"]', why = '**Polycythaemia vera**: a **myeloproliferative neoplasm**; > 95% carry **JAK2 V617F**, which makes JAK2 active **without EPO**. Red cells (and often white cells and platelets) rise. **EPO is low** (feedback).

## Features
| Feature | Why |
|---|---|
| **Aquagenic pruritus** | **Basophil/mast cell histamine** |
| **Plethora**, headache, blurred vision | **Hyperviscosity** |
| **Thrombosis** (Budd-Chiari, stroke, MI) | Viscosity + platelets |
| **Gout** | High cell turnover → **urate** |
| **Erythromelalgia** | Burning red hands and feet (platelets) |
| Splenomegaly | Extramedullary haematopoiesis |

## Primary versus secondary polycythaemia
| Feature | **PV** | Secondary (hypoxia) | Secondary (tumour) |
|---|---|---|---|
| **EPO** | **↓** | **↑** | **↑** |
| SaO₂ | Normal | **↓** (COPD, altitude) | Normal |
| Example | | Smoking, COPD, cyanotic heart disease | **Renal cell carcinoma**, HCC |

**Treatment**: **venesection** (haematocrit < 45%), aspirin, hydroxyurea. Can progress to **myelofibrosis** or AML.

> High Hb + low EPO + itching after bath = PV (JAK2).', wrong = '{"0": "BCR-ABL drives CML, with high white cells and basophils.\n\n**Would be correct if** the white count were **very high** with a full myeloid range and basophilia.", "1": "CALR mutations are found in essential thrombocythaemia and primary myelofibrosis that lack JAK2, but almost never in polycythaemia vera.\n\n**Would be correct if** a patient with a platelet count over 1,000 × 10⁹/L, a normal haemoglobin and no JAK2 mutation had burning red fingers (erythromelalgia).", "2": "VHL loss can cause renal carcinoma and cerebellar haemangioblastoma with **high EPO**.\n\n**Would be correct if** the patient had **retinal angiomas** and a cerebellar tumour with polycythaemia.", "3": "PIGA mutations cause PNH with haemolysis.\n\n**Would be correct if** the patient had **dark morning urine** and thrombosis."}', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0116';
UPDATE questions SET why = '**Acute rheumatic fever** follows **group A streptococcal pharyngitis** by 2–4 weeks. Antibodies against **M protein** cross-react with heart, joint, brain and skin proteins (**molecular mimicry**, type II hypersensitivity).

**Aschoff bodies**: foci of fibrinoid change with lymphocytes, plasma cells and **Anitschkow cells** (activated macrophages with "**caterpillar**" chromatin) — **pathognomonic**. Pancarditis: **endo-, myo-, pericarditis**.

## Jones major criteria (JONES)
| Letter | Criterion |
|---|---|
| **J** | Joints: migratory polyarthritis |
| **O** | ♥ Carditis |
| **N** | **Nodules** (subcutaneous) |
| **E** | **Erythema marginatum** |
| **S** | **Sydenham chorea** |

Plus evidence of strep: **ASO titre**, anti-DNase B.

**Chronic RHD**: **mitral stenosis** (fish-mouth valve, commissural fusion), then aortic. Leading cause of mitral stenosis worldwide; still common in Pakistan. Prevention: **penicillin**.

> Aschoff bodies + Anitschkow cells = rheumatic fever.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0123';
UPDATE questions SET why = '**α1-antitrypsin (AAT)** from the liver inhibits **neutrophil elastase** in the lung. In AAT deficiency (**PiZZ**), elastase destroys alveolar walls → **panacinar** emphysema, **lower lobes**, at a young age (worse with smoking). The misfolded Z protein gets stuck in hepatocytes (**PAS-positive, diastase-resistant globules**) → **cirrhosis**.

## Types of emphysema
| Type | Pattern | Cause |
|---|---|---|
| **Centriacinar** (most common) | Respiratory bronchioles, **upper lobes** | **Smoking** |
| **Panacinar** | Whole acinus, **lower lobes** | **AAT deficiency** |
| Paraseptal | Distal acinus near pleura, upper lobes | Young adults → **spontaneous pneumothorax** |
| Irregular | Around scars | |

## COPD
| Feature | Emphysema ("pink puffer") | Chronic bronchitis ("blue bloater") |
|---|---|---|
| Lesion | Air space enlargement, wall destruction | **Productive cough ≥ 3 months in 2 years**; mucus gland hyperplasia (**Reid index > 0.4**) |
| Gas | Near normal until late | Hypoxia, hypercapnia, cor pulmonale |
| DLCO | **↓** | Normal |

> Young, lower lobe emphysema + cirrhosis = AAT deficiency (panacinar).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0131';
UPDATE questions SET why = '**Primary TB**: inhaled bacilli lodge in the **lower part of the upper lobe or upper part of the lower lobe** (subpleural). The lesion = **Ghon focus**. Bacilli drain to **hilar nodes**. **Ghon focus + hilar node = Ghon complex**. It usually heals by fibrosis and calcification (**Ranke complex**).

## Primary versus secondary TB
| Feature | Primary | Secondary (reactivation) |
|---|---|---|
| Who | Not previously infected | Previously sensitised |
| Site | Mid-lung (lower upper / upper lower lobe), hilar nodes | **Apex** of upper lobe (high O₂) |
| Lesion | Ghon complex | **Cavitation**, caseous granulomas |
| Spread | Can become **miliary** in children, immunocompromised | Bronchial spread, haemoptysis, **Rasmussen aneurysm** in cavity wall |

**Simon focus**: apical seeding from primary infection, a site of later reactivation. **Pott disease**: spinal TB.

**Pathogenesis**: macrophages present antigen → Th1 → **IFN-γ** → granulomas; **TNF** keeps them intact.

> Ghon focus + hilar node = Ghon complex (primary TB).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0136';
UPDATE questions SET why = '**Idiopathic pulmonary fibrosis** shows the **usual interstitial pneumonia (UIP)** pattern: patchy **subpleural and basal** fibrosis, **fibroblastic foci**, and **honeycombing**, with areas of different ages. Repeated **epithelial injury** (often age, smoking, genetics such as telomerase and MUC5B) → abnormal repair driven by **TGF-β**.

## Restrictive versus obstructive
| Feature | **Restrictive** | **Obstructive** |
|---|---|---|
| FEV1 | ↓ | ↓↓ |
| FVC | **↓** | ↓ or normal |
| **FEV1/FVC** | **Normal or ↑** (> 0.7) | **↓** (< 0.7) |
| TLC | **↓** | **↑** (air trapping) |
| Examples | **IPF**, sarcoid, asbestosis, chest wall, neuromuscular, obesity | **COPD**, asthma, bronchiectasis |

Causes of lung fibrosis: **drugs** (amiodarone, **bleomycin**, methotrexate, nitrofurantoin), radiation, connective tissue disease, pneumoconioses.

> Basal velcro crackles + clubbing + restrictive + low DLCO = IPF (UIP).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0140';
UPDATE questions SET why = '**Barrett oesophagus**: chronic **acid reflux** causes **metaplasia** of the lower oesophageal **squamous** epithelium to **intestinal-type columnar** epithelium with **goblet cells**. It can progress through **dysplasia** to **adenocarcinoma** (risk ~0.5% per year), so patients have surveillance endoscopy.

## Oesophageal cancers
| Feature | **Adenocarcinoma** | **Squamous cell carcinoma** |
|---|---|---|
| Site | **Lower third** | **Upper and middle** thirds |
| Risk factors | **GERD, Barrett**, obesity, smoking | **Smoking, alcohol**, hot drinks, **nitrosamines**, achalasia, Plummer-Vinson, caustic injury, HPV |
| Where common | Western countries | **Worldwide**, Asia, Iran, China |

> Barrett (metaplasia with goblet cells) → adenocarcinoma of lower oesophagus.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0141';
UPDATE questions SET why = '## Chronic gastritis
| Feature | **Autoimmune (type A)** | ***H. pylori* (type B)** |
|---|---|---|
| Site | **Body and fundus** (parietal cells) | **Antrum** (most common), can spread |
| Mechanism | T cells and **antibodies vs parietal cells and intrinsic factor** | Bacterial urease, inflammation |
| Acid | **↓ (achlorhydria)**, **gastrin ↑** (G cell hyperplasia) | Usually ↑ in antral disease |
| Results | **Pernicious anaemia**, gastric adenocarcinoma, **carcinoid** (ECL hyperplasia) | **Peptic ulcer** (duodenal 90%), **adenocarcinoma**, **MALT lymphoma** |

*H. pylori* is the **most common** cause of chronic gastritis.

Mnemonic: **A** for **A**utoimmune, **A**ntibodies, **A**naemia (pernicious); **B** for **B**acteria (*H. pylori*).

> Body + autoantibodies + B12 deficiency = autoimmune gastritis.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0142';
UPDATE questions SET why = '## Gastric adenocarcinoma (Lauren classification)
| Feature | **Intestinal** | **Diffuse** |
|---|---|---|
| Look | Glands, often a mass or ulcer, **lesser curvature** antrum | **Signet ring cells**, single infiltrating cells |
| Risk | ***H. pylori***, **nitrosamines** (smoked, salted foods), atrophic gastritis, intestinal metaplasia, blood group A | Not linked to *H. pylori*; **E-cadherin (CDH1)** loss |
| Gross | Polypoid or ulcer | **Linitis plastica** (leather bottle stomach) |

## Spread signs
| Sign | Meaning |
|---|---|
| **Virchow node** | Left supraclavicular node |
| **Sister Mary Joseph nodule** | Periumbilical |
| **Krukenberg tumour** | Bilateral **ovarian** metastases with signet ring cells |
| Blumer shelf | Pouch of Douglas deposits |
| Acanthosis nigricans | Paraneoplastic |

> Leather bottle + signet ring cells + ovarian deposits = diffuse gastric carcinoma.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0143';
UPDATE questions SET why = '**Coeliac disease**: immune reaction to **gluten** (gliadin) in genetically susceptible people (**HLA-DQ2, DQ8**). **Tissue transglutaminase (tTG)** deamidates gliadin, which binds DQ2/DQ8 strongly → **CD4 T cells** release IFN-γ; intraepithelial **CD8** lymphocytes kill enterocytes.

Damage is mainly in the **distal duodenum and proximal jejunum** → **iron, folate, calcium** malabsorption.

## Features
| Finding | Detail |
|---|---|
| Biopsy | **Villous atrophy**, **crypt hyperplasia**, ↑ **intraepithelial lymphocytes** |
| Antibodies | **IgA anti-tTG**, anti-endomysial; check total **IgA** (IgA deficiency is more common in coeliacs) |
| Skin | **Dermatitis herpetiformis** (IgA in dermal papillae) |
| Risk | **Enteropathy-associated T cell lymphoma**, small bowel adenocarcinoma |
| Associations | Type 1 diabetes, thyroiditis, Down syndrome |

> Gluten + DQ2/DQ8 + tTG → T cells → villous atrophy.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0144';
UPDATE questions SET why = '## Crohn disease versus ulcerative colitis
| Feature | **Crohn** | **Ulcerative colitis** |
|---|---|---|
| Site | **Mouth to anus**, mostly **terminal ileum** | **Rectum**, extends **continuously** proximally |
| Distribution | **Skip lesions** | Continuous |
| Depth | **Transmural** | **Mucosa and submucosa** |
| **Granulomas** | **Yes** (non-caseating) | No |
| Gross | **Cobblestone**, **creeping fat**, **string sign** (stricture) | **Pseudopolyps**, **lead-pipe** colon (loss of haustra) |
| Complications | **Fistulas**, strictures, abscess, **B12 and bile acid** malabsorption, gallstones, oxalate stones | **Toxic megacolon**, **colorectal cancer** (higher), PSC |
| Smoking | **Worsens** | **Protective** |
| Antibody | ASCA | **p-ANCA** |
| Immune | Th1, Th17 | Th2 |

> Granulomas, transmural, skip lesions, fistulas = Crohn.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0145';
UPDATE questions SET wrong = '{"0": "Councilman bodies are apoptotic hepatocytes in **viral hepatitis**.\n\n**Would be correct if** the patient had **acute viral hepatitis** with ALT higher than AST.", "1": "Ground-glass hepatocytes contain HBsAg in **chronic hepatitis B**.\n\n**Would be correct if** the patient were **HBsAg positive** with chronic infection.", "3": "PAS-positive globules are retained α1-antitrypsin.\n\n**Would be correct if** a young patient had **emphysema and cirrhosis**.", "4": "Copper granules are seen in **Wilson disease** and chronic cholestasis.\n\n**Would be correct if** a young patient had **Kayser-Fleischer rings** and low caeruloplasmin."}', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0147';
UPDATE questions SET wrong = '{"0": "ATP7B mutation causes Wilson disease (copper overload).\n\n**Would be correct if** a young patient had **Kayser-Fleischer rings**, low caeruloplasmin and movement disorder.", "1": "SERPINA1 encodes α1-antitrypsin; its Z variant is retained in hepatocytes.\n\n**Would be correct if** the patient had **emphysema** with PAS-positive liver globules.", "2": "Brain transferrin receptor changes are not the cause.\n\n**Would be correct if** the question asked about **restless legs** and brain iron deficiency.", "4": "Dietary iron alone rarely overloads a normal person because hepcidin limits absorption.\n\n**Would be correct if** the question asked about **Bantu siderosis** from iron pots plus a genetic tendency."}', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0148';
UPDATE questions SET why = '**Primary biliary cholangitis (PBC)**: autoimmune destruction of **small intrahepatic bile ducts** with lymphocytes and **granulomas** (florid duct lesion). **Middle-aged women**. **Anti-mitochondrial antibody (AMA)** against the **PDC-E2** (pyruvate dehydrogenase) is positive in > 90%.

Cholestasis → **itching** (first symptom), raised **ALP and GGT**, **hypercholesterolaemia** (xanthelasma), fat-soluble vitamin malabsorption, **osteoporosis**, then cirrhosis. Associated with **Sjögren**, thyroid disease, scleroderma. Treatment: **ursodeoxycholic acid**.

## PBC versus PSC
| Feature | **PBC** | **PSC** |
|---|---|---|
| Who | Middle-aged **women** | Young/middle-aged **men** |
| Ducts | **Small intrahepatic** | **Large** intra- and extrahepatic |
| Lesion | Granulomatous duct destruction | **Onion-skin** periductal fibrosis; **beading** on MRCP |
| Antibody | **AMA** | **p-ANCA** |
| Association | Sjögren, autoimmune | **Ulcerative colitis** |
| Cancer | HCC (with cirrhosis) | **Cholangiocarcinoma** |

> Woman + itching + ALP ↑ + AMA = PBC.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0149';
UPDATE questions SET why = '## Mallory-Weiss versus Boerhaave
| Feature | **Mallory-Weiss** | **Boerhaave** |
|---|---|---|
| Depth | **Mucosal** (partial) tear | **Full-thickness rupture** |
| Site | GOJ, lesser curvature side | Lower oesophagus, **left posterolateral** |
| Presentation | **Haematemesis** after vomiting | **Severe chest pain**, shock, **subcutaneous emphysema**, Hamman crunch |
| X-ray | Normal | Pneumomediastinum, effusion |
| Outcome | Usually stops by itself | **Emergency**, mediastinitis, high mortality |

Setting: **alcohol binges**, **bulimia**, hyperemesis.

## Oesophageal varices
**Portal hypertension** (cirrhosis) → dilated submucosal veins (left gastric → oesophageal) → **massive painless** haematemesis, high mortality.

> Vomiting then bleeding + mucosal tear = Mallory-Weiss.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0152';
UPDATE questions SET why = '**Posterior duodenal ulcers** erode the **gastroduodenal artery**, which runs behind the first part of the duodenum → massive haemorrhage. **Anterior** duodenal ulcers tend to **perforate** (free air under the diaphragm).

**Lesser curvature gastric ulcers** may erode the **left gastric artery**.

## Duodenal versus gastric ulcer
| Feature | Duodenal | Gastric |
|---|---|---|
| Cause | ***H. pylori*** (~90%), NSAIDs, **Zollinger-Ellison** | ***H. pylori*** (~70%), **NSAIDs** |
| Acid | ↑ | Normal or ↓ |
| Pain | **Better with food**, worse at night | **Worse with food** (weight loss) |
| Cancer | Not premalignant | **Biopsy** to exclude carcinoma |

## Ulcer complications
| Complication | Site |
|---|---|
| **Bleeding** (most common) | Posterior duodenal → gastroduodenal artery |
| **Perforation** | Anterior duodenal |
| Penetration | Into pancreas → pain to back |
| Obstruction | Pyloric channel |

> Posterior duodenal ulcer bleeds from the gastroduodenal artery.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0153';
UPDATE questions SET stem = 'A 16-year-old has liver disease, tremor, slurred speech and a golden-brown ring at the edge of the cornea. Serum caeruloplasmin is low. What is the defect?', options = '["ATP7B mutation impairs copper excretion into bile and loading onto caeruloplasmin", "Excess copper absorption from the gut via HFE", "Deficiency of caeruloplasmin gene expression only", "Menkes ATP7A mutation", "Zinc deficiency"]', why = '**Wilson disease** (autosomal recessive, chromosome 13): **ATP7B**, a copper-transporting ATPase in hepatocytes, fails. Copper is **not excreted into bile** and **not incorporated into caeruloplasmin** (so caeruloplasmin is low). Copper accumulates in the **liver**, then spills into the **brain** (basal ganglia, especially **putamen**: hepatolenticular degeneration), **cornea** and kidneys.

## Features
| Organ | Finding |
|---|---|
| Liver | Hepatitis, fatty change, **cirrhosis**, acute liver failure |
| Brain | **Tremor** (wing-beating), dysarthria, dystonia, **parkinsonism**, **psychiatric** change |
| Eye | **Kayser-Fleischer rings** (copper in Descemet membrane) |
| Blood | **Coombs-negative haemolysis** |
| Kidney | Fanconi syndrome |

**Labs**: **caeruloplasmin ↓**, **urinary copper ↑**, liver copper ↑. **Treatment**: **penicillamine**, trientine, **zinc** (blocks absorption), liver transplant.

**Menkes** (ATP7A): copper **deficiency**, kinky hair, infants.

> Young + liver + movement disorder + KF rings + low caeruloplasmin = Wilson (ATP7B).', wrong = '{"1": "HFE controls iron, not copper.\n\n**Would be correct if** the patient had **iron overload** with bronze diabetes.", "2": "Acaeruloplasminaemia is a different disease with iron accumulation.\n\n**Would be correct if** the patient had **iron** deposition in brain and liver with diabetes and retinal degeneration.", "3": "Menkes disease (ATP7A) causes copper **deficiency** in infants.\n\n**Would be correct if** an **infant boy** had kinky steely hair and seizures.", "4": "Zinc deficiency causes dermatitis and poor healing.\n\n**Would be correct if** the patient had **acrodermatitis enteropathica** around the mouth and anus."}', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0158';
UPDATE questions SET wrong = '{"0": "Varicella rarely invades the liver directly in healthy children.\n\n**Would be correct if** the child were **immunosuppressed** with disseminated varicella hepatitis.", "2": "Immune complexes in the liver are not the mechanism.\n\n**Would be correct if** the question asked about **serum sickness** from a drug.", "3": "Copper accumulation is Wilson disease, a chronic process.\n\n**Would be correct if** a teenager had **Kayser-Fleischer rings** and low caeruloplasmin.", "4": "Alcohol causes **macro**vesicular steatosis, in adults.\n\n**Would be correct if** an **adult drinker** had a large fatty liver with big fat droplets."}', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0160';
UPDATE questions SET why = '**IgA nephropathy** is the **most common glomerulonephritis worldwide**. **Mesangial IgA** deposits (abnormal galactose-deficient IgA1 and antibodies against it). Haematuria appears **within 1–2 days** of a mucosal infection (**synpharyngitic**), recurs, and **C3 is normal**. About 20–40% slowly progress to renal failure.

**IgA vasculitis (Henoch-Schönlein purpura)** is the systemic form: children with **palpable purpura** on buttocks and legs, arthritis, abdominal pain (intussusception risk) and IgA nephritis.

## IgA nephropathy versus PSGN
| Feature | IgA nephropathy | PSGN |
|---|---|---|
| Timing | **1–2 days** after infection | **1–3 weeks** after |
| C3 | **Normal** | **Low** |
| Deposits | **Mesangial IgA** | Subepithelial humps |
| Age | Young adults | Children |

> Haematuria 1–2 days after sore throat + normal C3 = IgA nephropathy.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0164';
UPDATE questions SET why = '**Acute tubular necrosis (ATN)** is the most common cause of **intrinsic acute kidney injury**. Tubular cells die from **ischaemia** (hypotension, shock, surgery) or **toxins** (aminoglycosides, contrast, myoglobin from rhabdomyolysis, cisplatin, ethylene glycol). Dead cells form **muddy brown granular casts** and block tubules.

**Most vulnerable segments**: **proximal straight tubule** and **thick ascending limb** (in the poorly oxygenated medulla).

## AKI types
| Feature | **Prerenal** | **ATN** | Post-renal |
|---|---|---|---|
| Urine Na | **< 20** | **> 40** | > 40 |
| **FeNa** | **< 1%** | **> 2%** | > 2% (late) |
| BUN:creatinine | **> 20** | < 15 | Variable |
| Urine osmolality | **> 500** (concentrated) | < 350 | < 350 |
| Casts | Hyaline | **Muddy brown** | — |

**Phases of ATN**: initiation → **oliguric** (hyperkalaemia, acidosis) → **polyuric** recovery (hypokalaemia risk) → recovery.

## Casts
| Cast | Meaning |
|---|---|
| **Red cell** | Glomerulonephritis |
| **White cell** | **Pyelonephritis**, interstitial nephritis |
| **Muddy brown** | **ATN** |
| **Waxy** | Chronic kidney disease |
| **Fatty (Maltese cross)** | Nephrotic |

> Muddy brown casts + FeNa > 2% = ATN.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0166';
UPDATE questions SET why = '**Autosomal dominant polycystic kidney disease (ADPKD)**: **PKD1** (chromosome 16, ~85%, more severe) or **PKD2** (chromosome 4). Polycystins on primary **cilia** sense flow; their loss lets tubule cells proliferate and secrete fluid into cysts. **Bilateral** large cystic kidneys, presenting in **adults** with pain, haematuria, hypertension, infections, stones and **renal failure** (~50% by 60).

## Extrarenal features
| Feature | Detail |
|---|---|
| **Berry aneurysms** → **subarachnoid haemorrhage** | ~10% |
| **Liver cysts** (most common extrarenal) | |
| **Mitral valve prolapse** | |
| Colonic diverticula, hernias | |

## Compare
| Feature | **ADPKD** | **ARPKD** |
|---|---|---|
| Gene | PKD1/PKD2 | **PKHD1** (fibrocystin) |
| Age | Adults | **Infants** (Potter sequence, oligohydramnios) |
| Liver | Cysts | **Congenital hepatic fibrosis**, portal hypertension |

> Big cystic kidneys + berry aneurysm = ADPKD (PKD1).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0168';
UPDATE questions SET why = '**Clear cell RCC** (most common type, ~70%) arises from **proximal tubule** cells. **Loss of VHL (3p)** stabilises **HIF**, raising **VEGF** (very vascular tumour) and **EPO** (polycythaemia). Cells are clear because of **lipid and glycogen**.

## Clues
| Feature | Detail |
|---|---|
| Classic triad (uncommon) | **Haematuria, flank pain, mass** |
| Risk factors | **Smoking**, obesity, hypertension, dialysis-related cysts, **VHL disease** |
| Spread | **Renal vein → IVC**, haematogenous to **lung** (cannonball) and **bone** |
| Paraneoplastic | **EPO** (polycythaemia), **PTHrP** (hypercalcaemia), renin, ACTH |
| Left varicocele | Left renal vein obstruction |

## Other renal tumours
| Tumour | Feature |
|---|---|
| Papillary RCC | **MET** (hereditary), trisomy 7, 17 |
| Chromophobe | Plump cells, perinuclear halo |
| **Oncocytoma** | Benign, **central scar**, mitochondria-rich |
| **Angiomyolipoma** | **Tuberous sclerosis** |

> Clear cell RCC: VHL (3p) → HIF ↑ → VEGF, EPO.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0169';
UPDATE questions SET why = '**BPH** is **hyperplasia** (not a precursor of cancer) of glands and stroma in the **transition zone** around the urethra, so it compresses the urethra early → **obstructive** (hesitancy, weak stream, dribbling) and **irritative** (frequency, nocturia, urgency) symptoms.

**Dihydrotestosterone (DHT)** made from testosterone by **5α-reductase** (type 2) in stromal cells drives growth.

## BPH versus prostate cancer
| Feature | BPH | Prostate adenocarcinoma |
|---|---|---|
| Zone | **Transition** | **Peripheral** (posterior, felt on DRE) |
| DRE | **Smooth, rubbery**, enlarged | **Hard, irregular** nodule |
| Symptoms | Early urinary | Often none until advanced |
| PSA | Mildly ↑ | Often ↑ |

**Treatment**: **α1 blockers** (tamsulosin) relax smooth muscle; **5α-reductase inhibitors** (finasteride) shrink the gland.

Complications: urinary retention, UTI, stones, bladder hypertrophy and diverticula, hydronephrosis.

> BPH: DHT, transition zone, smooth enlargement.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0172';
UPDATE questions SET why = '**Testicular torsion**: the testis twists on its cord, usually because of a **bell-clapper deformity** (testis not fixed to the scrotal wall). **Veins** are obstructed first (soft walls) → congestion → then **arterial** occlusion → **haemorrhagic infarction**. Salvage is high if untwisted within **6 hours**, poor after 24 hours. It is a **surgical emergency**: explore and fix both testes (orchidopexy).

## Acute scrotum
| Feature | **Torsion** | **Epididymitis** |
|---|---|---|
| Age | Adolescents, neonates | Sexually active men (**Chlamydia, gonorrhoea**); older men (**E. coli**) |
| Onset | **Sudden** | Gradual |
| Cremasteric reflex | **Absent** | Present |
| **Prehn sign** (elevation) | No relief | **Relief** |
| Doppler | **No flow** | Increased flow |

> Sudden pain + high horizontal testis + no cremasteric reflex = torsion; operate now.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0180';
UPDATE questions SET why = '**Primary hyperparathyroidism**: most often (~85%) a single **parathyroid adenoma** (chief cells, thin rim of normal gland), then **hyperplasia** (~10–15%, MEN 1 and 2A), rarely **carcinoma**.

PTH ↑ → bone resorption, renal calcium reabsorption ↑, **phosphate excretion ↑** (phosphate low), calcitriol ↑.

## "Stones, bones, groans, thrones and psychiatric overtones"
| Feature | Detail |
|---|---|
| **Stones** | Kidney stones, nephrocalcinosis |
| **Bones** | **Osteitis fibrosa cystica** (brown tumours, subperiosteal resorption of phalanges), osteoporosis |
| **Groans** | Abdominal pain, constipation, **peptic ulcer**, pancreatitis |
| **Thrones** | Polyuria (nephrogenic DI) |
| **Psychiatric overtones** | Depression, confusion |

Most patients are found **incidentally** on blood tests.

## Hypercalcaemia
| Condition | PTH |
|---|---|
| Primary hyperparathyroidism | **High** |
| **Malignancy** (PTHrP, bone metastases) | **Low** |
| Sarcoidosis, vitamin D | **Low** |

> High calcium + high PTH = primary hyperparathyroidism (adenoma).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0185';
UPDATE questions SET why = '**Primary adrenal insufficiency (Addison disease)**: destruction of the **adrenal cortex** → low **cortisol and aldosterone**. Low cortisol → high **ACTH** (from **POMC**, which also makes **MSH**) → **hyperpigmentation** (skin creases, mucosa, scars). Low aldosterone → **hyponatraemia, hyperkalaemia**, hypotension, salt craving.

## Causes
| Cause | Setting |
|---|---|
| **Autoimmune adrenalitis** | Most common in developed countries; APS-1, APS-2 |
| **Tuberculosis** | Important in **developing countries**; calcified adrenals |
| Metastases | Lung, breast |
| **Waterhouse-Friderichsen** | **Meningococcal** sepsis → bilateral adrenal haemorrhage |
| HIV, fungi, haemorrhage on anticoagulants | |

## Primary versus secondary
| Feature | Primary | Secondary (pituitary) |
|---|---|---|
| ACTH | **High** | **Low** |
| Pigmentation | **Yes** | No |
| Aldosterone | Low (hyperkalaemia) | Normal (RAAS intact) |

**Diagnosis**: **short Synacthen test** (no cortisol rise). **Crisis**: IV hydrocortisone + fluids.

> Pigmentation + low Na + high K + high ACTH = Addison; TB in developing countries.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0188';
UPDATE questions SET why = '**Type 1 diabetes**: **autoimmune** destruction of **β cells** by **T cells** (especially **CD8**), with **insulitis** early. Autoantibodies: **GAD65**, **insulin**, **IA-2**, **ZnT8**. Genetic link: **HLA-DR3, DR4** (DQ8). Symptoms appear when ~80–90% of β cells are gone.

## Type 1 versus type 2
| Feature | Type 1 | Type 2 |
|---|---|---|
| Mechanism | **Autoimmune β cell destruction** | **Insulin resistance** + relative β cell failure |
| Islets | **Insulitis**, β cell loss | **Amyloid (amylin/IAPP)** deposits |
| Insulin | **Absent** | Normal or high early |
| Age | Usually young | Usually adults, obesity |
| Ketoacidosis | **Common** | Rare (hyperosmolar state instead) |
| Genetics | HLA-DR3/DR4 | **Stronger family concordance** (polygenic) |

## Long-term complications
**Microvascular** (hyaline arteriolosclerosis, non-enzymatic glycation): **nephropathy, retinopathy, neuropathy**. **Macrovascular**: atherosclerosis (MI, stroke, gangrene). Sorbitol in lens (cataracts) and Schwann cells (neuropathy).

> Type 1: insulitis (T cells); type 2: islet amyloid.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0190';
UPDATE questions SET why = '**Endometriosis**: **endometrial glands and stroma outside the uterus** (ovary most common, pelvic peritoneum, pouch of Douglas, uterosacral ligaments; rarely lung, scars). The ectopic tissue **bleeds** with each cycle → inflammation, **fibrosis**, adhesions.

Theories: **retrograde menstruation** (most accepted), metaplasia of coelomic epithelium, lymphatic/vascular spread.

## Features
| Feature | Detail |
|---|---|
| **Dysmenorrhoea**, **dyspareunia**, dyschezia | Pain with cycles |
| **Infertility** | Adhesions, tubal distortion |
| **Chocolate cyst** (endometrioma) | Old blood in ovary |
| Powder-burn, gunpowder lesions | Haemosiderin |
| Haemosiderin-laden macrophages on histology | |

**Adenomyosis**: endometrium **within the myometrium** → bulky, tender uterus, heavy painful periods in older parous women.

Small risk of **endometrioid and clear cell** ovarian carcinoma.

> Brown ovarian cyst + dysmenorrhoea + infertility = endometrioma.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0191';
UPDATE questions SET why = '**Endometrial carcinoma** is the most common gynaecological cancer in many developed countries. **Postmenopausal bleeding** is the key sign.

## Two types
| Feature | **Type I (endometrioid)** | **Type II (serous, clear cell)** |
|---|---|---|
| Cause | **Unopposed oestrogen** → hyperplasia → carcinoma | Not oestrogen-driven; arises in **atrophic** endometrium |
| Patients | Perimenopausal, **obese, diabetic, hypertensive, nulliparous**, late menopause, **tamoxifen**, PCOS, granulosa cell tumour | Older, thin |
| Genes | **PTEN**, KRAS, mismatch repair (**Lynch**) | **TP53** |
| Behaviour | Well differentiated, better prognosis | Aggressive, psammoma bodies (serous) |

Obesity: **adipose tissue aromatase** converts androgens to oestrogen.

**Protective**: combined OCP, smoking (paradoxically), multiparity.

> Obese + diabetic + nulliparous + PMB + hyperplasia = type I (unopposed oestrogen).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0192';
UPDATE questions SET why = '**Leiomyomas (fibroids)** are the **most common tumour in women**. Benign smooth muscle tumours, often **multiple**, **oestrogen-sensitive** (grow in pregnancy, shrink after menopause). More common in women of **African descent**. Cut surface: firm, white-tan, **whorled**, well circumscribed.

## Sites and symptoms
| Site | Effect |
|---|---|
| **Submucosal** | **Heavy bleeding**, infertility |
| Intramural | Bulky uterus |
| Subserosal | Pressure symptoms |

Degeneration: **red (in pregnancy)**, hyaline, cystic, calcific.

## Leiomyoma versus leiomyosarcoma
| Feature | Leiomyoma | Leiomyosarcoma |
|---|---|---|
| Number | Often multiple | Usually **single** |
| Look | Whorled, circumscribed | Soft, **haemorrhagic, necrotic**, infiltrative |
| Atypia, mitoses | Low | **High**, tumour necrosis |
| Origin | De novo (not from fibroids) | De novo |
| Age | Reproductive | Postmenopausal |

> Multiple whorled firm masses in uterus = fibroids.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0193';
UPDATE questions SET why = '**Complete mole**: an **empty egg** (no maternal DNA) fertilised by one sperm that duplicates (**46,XX**, androgenetic) or two sperm. **All chorionic villi** are swollen (**hydropic**) with diffuse **trophoblast proliferation**; **no fetus**. hCG **very high** → **hyperemesis**, early **pre-eclampsia**, **hyperthyroidism** (hCG acts on TSH receptor), theca lutein cysts.

## Complete versus partial mole
| Feature | **Complete** | **Partial** |
|---|---|---|
| Karyotype | **46,XX** (paternal only) | **69,XXY** (triploid) |
| Fetal parts | **None** | Present |
| Villi | All swollen | Some |
| **p57** staining | **Negative** (maternal gene absent) | Positive |
| hCG | **Very high** | Mildly raised |
| **Choriocarcinoma risk** | **~2–3%** | Very low |

Treatment: **suction curettage**, then follow **hCG** to zero. Persistent rise → gestational trophoblastic neoplasia → **methotrexate**.

> Snowstorm + no fetus + 46,XX paternal = complete mole.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0195';
UPDATE questions SET why = '**DCIS**: malignant epithelial cells confined within ducts (**basement membrane intact**, myoepithelium present). Often found as **microcalcifications** on mammography. **Comedo** type: high-grade cells with **central necrosis** that calcifies. It is a **precursor** of invasive ductal carcinoma.

## DCIS versus LCIS
| Feature | DCIS | LCIS |
|---|---|---|
| Mammography | **Calcifications** | Usually **invisible** (incidental) |
| Cells | Cohesive | **Discohesive**, **E-cadherin negative** |
| Meaning | **Direct precursor**, same breast | **Risk marker** for invasive cancer in **either breast** (mainly lobular) |
| Treatment | Excision ± radiotherapy | Surveillance, sometimes tamoxifen |

**Paget disease of the nipple**: DCIS cells spread up ducts into nipple skin (large clear Paget cells) → eczematous nipple; almost always an underlying carcinoma.

> Ducts filled with malignant cells + intact basement membrane + necrosis calcification = comedo DCIS.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0198';
UPDATE questions SET why = '**BRCA1** (chromosome 17) and **BRCA2** (chromosome 13) are **tumour suppressor** genes for **homologous recombination repair** of **double-strand DNA breaks**. Inherited mutation (autosomal dominant inheritance of risk) → high lifetime risk of **breast (~60–70%)** and **ovarian (BRCA1 ~40%)** cancer.

## BRCA1 versus BRCA2
| Feature | BRCA1 | BRCA2 |
|---|---|---|
| Breast cancer type | Often **triple-negative**, medullary features, young | Often ER-positive |
| Ovarian risk | **Higher** | Lower |
| Other | | **Male breast**, **prostate**, **pancreas**, melanoma |

**PARP inhibitors** (olaparib) exploit the repair defect (**synthetic lethality**). Options: surveillance with MRI, risk-reducing mastectomy and salpingo-oophorectomy.

> Young triple-negative breast + family ovarian cancer = BRCA1.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0199';
UPDATE questions SET why = '**Multiple sclerosis**: autoimmune (**Th1, Th17** and B cells) attack on **CNS myelin**, producing **plaques** "**disseminated in time and space**". Typical sites: **periventricular** white matter (Dawson fingers), optic nerves, brainstem, cerebellum, spinal cord. Axons are relatively spared early; later axonal loss causes permanent disability.

## Clues
| Feature | Detail |
|---|---|
| Patients | Young **women**, northern latitudes, low vitamin D, **EBV**, HLA-DR2 |
| Symptoms | **Optic neuritis**, **internuclear ophthalmoplegia** (MLF), sensory loss, weakness, **Lhermitte sign**, **Uhthoff** (worse with heat), bladder problems |
| CSF | **Oligoclonal IgG bands**, raised IgG index |

## Other demyelinating diseases
| Disease | Feature |
|---|---|
| **PML** | **JC virus** kills oligodendrocytes in immunosuppression (HIV, natalizumab) |
| **Central pontine myelinolysis** | **Rapid correction of hyponatraemia** |
| **Guillain-Barré** | **Peripheral** demyelination |
| Leukodystrophies | Inherited (metachromatic, Krabbe, adrenoleukodystrophy) |

> Young woman + optic neuritis + periventricular plaques + oligoclonal bands = MS.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0204';
UPDATE questions SET why = '**Bacterial meningitis** gives a **neutrophilic** CSF with **high protein** and **low glucose**. **Gram-negative diplococci** + **petechial/purpuric rash** = ***Neisseria meningitidis***. Spreads in crowded settings (hostels, Hajj). Can cause **Waterhouse-Friderichsen syndrome** (adrenal haemorrhage, DIC, shock).

## CSF patterns
| Meningitis | Cells | Protein | Glucose |
|---|---|---|---|
| **Bacterial** | **Neutrophils ↑↑** | ↑ | **↓↓** |
| **Viral** | **Lymphocytes** | Normal or mildly ↑ | **Normal** |
| **TB / fungal** | Lymphocytes | **↑↑** | **↓** |

## Organisms by age
| Age | Organisms |
|---|---|
| **Newborn** | **Group B strep**, ***E. coli***, ***Listeria*** |
| Children, young adults | ***N. meningitidis***, *S. pneumoniae*, (Hib if unvaccinated) |
| **Adults** | ***S. pneumoniae*** (most common) |
| **Elderly, immunosuppressed** | *S. pneumoniae*, ***Listeria*** |

> Gram-negative diplococci + purpuric rash = meningococcus.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0206';
UPDATE questions SET why = '**Rheumatoid arthritis**: autoimmune **synovitis**. CD4 T cells, B cells, macrophages and **TNF, IL-6** cause synovial proliferation → **pannus**, which **erodes** cartilage and bone. **Citrullinated** proteins are targets (**anti-CCP**, most specific; smoking increases citrullination). **HLA-DR4**.

## RA versus osteoarthritis
| Feature | **RA** | **OA** |
|---|---|---|
| Mechanism | Autoimmune synovitis, **pannus** | **Cartilage degeneration** (wear) |
| Joints | **MCP, PIP, wrists**, symmetrical; **spares DIP** | **DIP** (Heberden), PIP (Bouchard), **knees, hips**, first CMC |
| Stiffness | **> 1 hour**, improves with use | < 30 min, worse with use |
| X-ray | **Erosions**, juxta-articular osteopenia | **Osteophytes**, joint space narrowing, subchondral **sclerosis and cysts** |
| Deformities | **Ulnar deviation, swan neck, boutonnière** | |
| Systemic | Nodules, lung fibrosis, anaemia, vasculitis, **Felty** (splenomegaly, neutropenia), amyloid | None |

> Symmetrical small joints + long morning stiffness + anti-CCP = RA (pannus).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0209';
UPDATE questions SET why = '**Gout**: **monosodium urate** crystals deposit in joints when urate is high. Crystals are **needle-shaped** and **negatively birefringent** (**yellow** when parallel to the slow axis of the red compensator, blue when perpendicular). Neutrophils engulf crystals → **NLRP3 inflammasome** → **IL-1β** → intense inflammation.

## Gout versus pseudogout
| Feature | **Gout** | **Pseudogout (CPPD)** |
|---|---|---|
| Crystal | Monosodium urate | Calcium pyrophosphate |
| Shape | **Needle** | **Rhomboid** |
| Birefringence | **Negative** (yellow parallel) | **Weakly positive** (blue parallel) |
| Joint | **Big toe** (podagra) | **Knee**, wrist |
| X-ray | Punched-out erosions with overhanging edges | **Chondrocalcinosis** |

## Hyperuricaemia
| Overproduction | Underexcretion (most) |
|---|---|
| **Lesch-Nyhan** (HGPRT), **tumour lysis**, myeloproliferative, psoriasis | **Thiazides**, loop diuretics, alcohol, renal failure, low-dose aspirin, ketoacidosis, lead |

**Tophi**: urate deposits with giant cells (ear, olecranon). Treatment: acute — NSAIDs, colchicine, steroids; long term — **allopurinol**, febuxostat.

> Gout: needle-shaped, negatively birefringent urate crystals.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0210';
UPDATE questions SET why = '**Dermatomyositis**: inflammatory myopathy with skin signs: **heliotrope rash**, **Gottron papules** (knuckles), shawl sign, mechanic''s hands. **Complement-mediated** injury to small vessels → **perifascicular atrophy**. CK raised. Antibodies: **anti-Mi-2**, anti-Jo-1 (with interstitial lung disease), anti-TIF1γ (cancer).

**Malignancy** is linked in adults (~15–25%): **ovary**, lung, stomach, colon, pancreas, lymphoma. Screen at diagnosis.

## Inflammatory myopathies
| Feature | Dermatomyositis | Polymyositis | Inclusion body myositis |
|---|---|---|---|
| Skin | **Yes** | No | No |
| Mechanism | **Complement**, CD4, perifascicular | **CD8 T cells** inside fascicles | Degenerative + inflammation |
| Muscles | Proximal | Proximal | **Finger flexors, quadriceps**, > 50 |
| Biopsy | Perifascicular atrophy | Endomysial CD8 cells | **Rimmed vacuoles** |

> Heliotrope + Gottron + proximal weakness = dermatomyositis → look for cancer.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0212';
UPDATE questions SET why = '**Melanoma** grows first **radially** (horizontally in the epidermis; low metastatic risk) then **vertically** into the dermis. **Breslow thickness** (from the granular layer to the deepest tumour cell) is the **most important prognostic factor**: deeper tumour reaches lymphatics and vessels.

## Melanoma facts
| Topic | Detail |
|---|---|
| Risk | **Intermittent intense UV** (sunburns), fair skin, many or atypical naevi, family history (**CDKN2A**), xeroderma pigmentosum |
| Mutations | **BRAF V600E** (target for vemurafenib), NRAS, KIT (acral, mucosal) |
| Markers | **S-100, HMB-45, Melan-A, SOX10** |
| Types | **Superficial spreading** (most common), nodular (vertical early), lentigo maligna (elderly face), **acral lentiginous** (palms, soles, nails; most common in darker skin) |
| Treatment | Excision; immunotherapy (anti-PD-1) |

> Melanoma prognosis = Breslow depth.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0214';
UPDATE questions SET why = '**Pemphigus vulgaris**: IgG against **desmoglein 3 (and 1)** in **desmosomes** (type II hypersensitivity) → keratinocytes separate (**acantholysis**) **above the basal layer** (suprabasal; basal cells look like "tombstones"). Blisters are **flaccid**, rupture easily, **oral mucosa** involved, **Nikolsky positive**. Potentially fatal (infection, fluid loss).

## Blistering diseases
| Feature | **Pemphigus vulgaris** | **Bullous pemphigoid** | **Dermatitis herpetiformis** |
|---|---|---|---|
| Target | **Desmoglein** (desmosome) | **BP180/BP230** (hemidesmosome) | **Epidermal transglutaminase** |
| Split | **Intraepidermal** (suprabasal) | **Subepidermal** | Subepidermal at dermal papillae |
| Blisters | **Flaccid** | **Tense** | Itchy vesicles on elbows, knees |
| Mouth | **Yes** | Rare | No |
| Nikolsky | **Positive** | Negative | — |
| IF | **Fishnet** intercellular | **Linear** along basement membrane | **Granular IgA** in papillae |
| Patient | Middle-aged | **Elderly** | **Coeliac** |

> Flaccid blisters + mouth + Nikolsky + fishnet IgG = pemphigus (desmoglein).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0215';
UPDATE questions SET why = '**Myelomeningocele** is a **neural tube defect** from failure of the **posterior neuropore** to close (week 4). Meninges and cord protrude → paralysis below the lesion, bladder and bowel dysfunction. **AFP** and acetylcholinesterase leak into amniotic fluid and maternal serum.

**Prevention**: **folic acid** (400 µg/day before conception and in early pregnancy; **5 mg** if high risk, e.g. previous affected child, valproate, diabetes, obesity).

**Arnold-Chiari type II**: cerebellar vermis and **tonsils** herniate through the foramen magnum, with **hydrocephalus** (aqueduct stenosis); nearly always with lumbosacral myelomeningocele.

## Neural tube defects
| Defect | Detail |
|---|---|
| **Spina bifida occulta** | Bone defect only, **tuft of hair**, normal AFP |
| **Meningocele** | Meninges only |
| **Myelomeningocele** | Meninges + cord |
| **Anencephaly** | Anterior neuropore fails; polyhydramnios (no swallowing) |

**Risk factors**: **valproate**, carbamazepine, diabetes, obesity, folate deficiency, low socioeconomic status.

> Folate prevents NTDs; myelomeningocele + Chiari II + hydrocephalus.', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0218';
UPDATE questions SET why = '**Creutzfeldt-Jakob disease**: **prion** disease. Normal **PrPc** (α-helical) is converted by misfolded **PrPSc** (**β-pleated sheet**) into more PrPSc, which resists proteases and accumulates. Neurons die, leaving **vacuoles** (**spongiform** change) without inflammation.

## Clues
| Feature | Detail |
|---|---|
| **Rapidly progressive dementia** (months) | |
| **Startle myoclonus** | |
| EEG | **Periodic sharp wave complexes** |
| CSF | **14-3-3 protein**, RT-QuIC |
| MRI | Cortical ribboning, basal ganglia signal |

## Forms
**Sporadic** (most), **familial** (PRNP mutations; also fatal familial insomnia, GSS), **iatrogenic** (corneal grafts, dura, pituitary growth hormone, instruments), **variant** (bovine spongiform encephalopathy; younger, psychiatric start), **kuru** (cannibalism).

Prions are **not destroyed by standard sterilisation**; need special autoclaving or sodium hydroxide.

> Rapid dementia + myoclonus + spongiform, no inflammation = CJD (PrPSc).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0220';
UPDATE questions SET stem = 'The same dose of a drug produces ten times the plasma concentration when given intravenously as when given by mouth, although absorption from the gut is known to be complete. What is the most likely explanation, and what practical consequence follows?', options = '["Poor water solubility preventing dissolution in the gut", "Extensive first-pass metabolism in the liver and gut wall; the oral dose must be far larger than the intravenous dose, and first pass is largely avoided by sublingual or rectal administration", "Rapid renal clearance of the oral formulation only", "Binding to plasma proteins, which reduces bioavailability", "Enterohepatic recycling, which lowers bioavailability"]', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0001';
UPDATE questions SET why = '## Induction versus inhibition

| Feature | Enzyme induction | Enzyme inhibition |
|---|---|---|
| Mechanism | increased enzyme synthesis | direct competition or inactivation |
| **Onset** | **slow: days to 2 weeks**, as enzyme protein accumulates | **fast: within hours to days** |
| Offset | slow, as enzyme is degraded after the inducer stops | fast |
| Effect on a substrate drug | metabolism increased, levels fall, effect lost | metabolism reduced, levels rise, toxicity |

Rifampicin is the most powerful enzyme inducer in common clinical use. Warfarin is metabolised by CYP2C9 and CYP3A4, so induction increases its clearance, the plasma concentration falls, and the INR falls over one to two weeks.

```flow
Rifampicin started
-> CYP induction builds over 1-2 weeks
-> warfarin cleared faster
-> INR FALLS -> risk of THROMBOSIS
-> warfarin dose must be increased, often substantially
Rifampicin STOPPED
-> induction wanes over 1-2 weeks
-> warfarin dose must be reduced again, or BLEEDING follows
```

> Key point: the dangerous moment is often when the inducer is **stopped**, because the patient is left on a greatly increased warfarin dose while enzyme activity returns to baseline. Both the start and the stop require a monitoring plan.

## The inducers and inhibitors worth knowing

| Inducers | Inhibitors |
|---|---|
| **R**ifampicin | **S**odium valproate |
| **C**arbamazepine | **I**soniazid |
| **P**henytoin | **C**imetidine |
| **P**henobarbitone | **K**etoconazole and other azoles |
| **G**riseofulvin | **F**luoxetine and other SSRIs |
| **S**t John''s wort | **A**miodarone |
| Chronic alcohol | **C**iprofloxacin and macrolides (not azithromycin) |
| Smoking (CYP1A2) | **E**rythromycin, **S**ulphonamides, Metronidazole |
| | Acute alcohol, grapefruit juice (intestinal CYP3A4) |

## Why this matters beyond warfarin

| Substrate affected by induction | Consequence |
|---|---|
| Combined oral contraceptive | contraceptive failure: an alternative method is required with rifampicin |
| Antiretrovirals, especially protease inhibitors | loss of viral suppression |
| Immunosuppressants: ciclosporin, tacrolimus | graft rejection |
| Corticosteroids | loss of control of the treated disease |
| Phenytoin, carbamazepine | they induce their own metabolism (autoinduction) |

## The phases of metabolism

| Phase | Reactions | Product |
|---|---|---|
| I | oxidation, reduction, hydrolysis, mainly cytochrome P450 | often still active, sometimes more active or toxic |
| II | conjugation: glucuronidation, sulphation, acetylation, methylation, glutathione | usually inactive and water soluble, ready for excretion |

The phase I caveat matters clinically: some drugs are **prodrugs** activated by metabolism (codeine to morphine by CYP2D6, clopidogrel by CYP2C19, enalapril to enalaprilat), so an inhibitor of the activating enzyme causes **loss of effect**, and a poor metaboliser genotype does the same.', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0002';
UPDATE questions SET why = '## The classification by efficacy

| Type | Intrinsic activity | Effect alone | Effect with a full agonist present |
|---|---|---|---|
| **Full agonist** | 1 | maximal response | - |
| **Partial agonist** | between 0 and 1 | **submaximal response, however high the dose** | **reduces** the response: acts as a partial antagonist |
| Antagonist | 0 | no response | blocks |
| Inverse agonist | negative | response **below** baseline, by reducing constitutive activity | blocks |

Drug B produces 40% of maximum, so it has efficacy but not full efficacy: it is a partial agonist. Because it competes for the same receptor while producing less effect per occupied receptor, adding it to a full agonist pulls the overall response down toward its own ceiling.

```flow
Full agonist alone -> 100% response
Partial agonist alone -> 40% response (a CEILING: more drug
                         does not raise it)
Both together -> partial agonist competes for receptors
             -> response falls toward 40%
=> the partial agonist behaves as an antagonist in this setting
```

> Key point: whether a partial agonist acts as an agonist or as an antagonist depends on the **background level of agonist activity**. Given alone to someone with low endogenous tone, it stimulates. Given to someone already maximally stimulated, it reduces. This is not a contradiction but the defining property.

## Clinical examples of the principle

| Drug | Behaviour |
|---|---|
| **Buprenorphine** | partial mu agonist: relieves pain and withdrawal, has a ceiling on respiratory depression (safer in overdose), but **precipitates withdrawal** if given to someone currently on full agonist opioids |
| Pindolol, acebutolol | beta blockers with intrinsic sympathomimetic activity: less bradycardia at rest |
| Aripiprazole | partial dopamine D2 agonist: dampens high dopamine activity, supports low |
| Tamoxifen | tissue-selective: antagonist in breast, partial agonist in endometrium and bone, hence the endometrial cancer risk and the bone benefit |
| Varenicline | partial nicotinic agonist: reduces craving and blocks the reward of smoking |

## The quantities to keep separate

| Term | Meaning | Reflected in |
|---|---|---|
| **Potency** | the amount needed for a given effect | EC50: a leftward curve means more potent |
| **Efficacy** | the maximum effect achievable | Emax: the height of the curve |
| Affinity | how tightly the drug binds | Kd |

Potency is a matter of dose and is usually of limited clinical importance, since the dose can simply be adjusted. **Efficacy matters clinically**, because no dose of a low-efficacy drug will achieve what a high-efficacy drug can: this is why a loop diuretic outperforms a thiazide in severe heart failure, whatever the dose used.

## Competitive versus non-competitive antagonism

| Feature | Competitive (reversible) | Non-competitive or irreversible |
|---|---|---|
| Binding site | same as agonist | same site irreversibly, or a different site |
| Dose-response curve for the agonist | **shifted right, Emax unchanged** | **Emax reduced** |
| Overcome by more agonist | yes | no |
| Example | naloxone, propranolol, atropine | phenoxybenzamine, aspirin on cyclo-oxygenase, omeprazole on the proton pump |', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0003';
UPDATE questions SET why = '## When therapeutic drug monitoring is worthwhile

Monitoring is useful only when several conditions hold together:

| Condition |
|---|
| A **narrow therapeutic index**: the toxic concentration is close to the effective one |
| The concentration correlates with effect and toxicity better than the dose does |
| There is **wide interindividual variability** in the concentration achieved from a given dose |
| The effect cannot easily be measured directly |
| A validated assay and a defined target range exist |
| The result will change management |

```flow
Dose given
-> variable absorption, metabolism, clearance
-> UNPREDICTABLE plasma concentration
-> narrow gap between effect and toxicity
=> measure the concentration rather than guess from the dose
```

| Drug | Why monitored | Note |
|---|---|---|
| **Digoxin** | narrow index; toxicity worsened by hypokalaemia, renal impairment, age | nausea, visual colour disturbance, arrhythmia |
| **Phenytoin** | **zero-order (saturable) kinetics**: a small dose rise can produce a large concentration rise | nystagmus, ataxia, gum hypertrophy |
| **Lithium** | very narrow index; renally cleared; dehydration, NSAIDs, diuretics and ACE inhibitors raise it | tremor, vomiting, ataxia, seizures |
| **Theophylline** | narrow index; metabolism affected by smoking, heart failure, enzyme interactions | arrhythmia, seizures |
| **Gentamicin, vancomycin** | nephrotoxicity and ototoxicity; concentration-dependent efficacy | trough levels guide safety |
| **Ciclosporin, tacrolimus** | rejection if low, nephrotoxicity if high | numerous interactions |
| Methotrexate (high dose) | guides rescue with folinic acid | - |

> Key point: **phenytoin** is the classic example of why the dose cannot be trusted. Its metabolism saturates within the therapeutic range, so it follows zero-order kinetics: beyond saturation, a small increase in dose produces a disproportionate rise in concentration and sudden toxicity. Phenytoin, ethanol and high-dose aspirin share this behaviour.

## First-order versus zero-order elimination

| Feature | First order | Zero order |
|---|---|---|
| Rate | proportional to concentration | constant, enzyme saturated |
| Half-life | constant | not constant: rises with concentration |
| Graph of concentration against time | exponential decay | straight line |
| Examples | most drugs | **phenytoin, ethanol, high-dose aspirin**, theophylline at high levels |

## Practical points about sampling

| Point |
|---|
| Sample at **steady state**, after 4-5 half-lives, unless toxicity is suspected |
| For most drugs sample at the **trough**, immediately before the next dose |
| Digoxin must be sampled at least 6 hours after a dose, because distribution into tissue is slow and an early sample reads falsely high |
| Record the time of the last dose and the time of sampling, or the result cannot be interpreted |
| Interpret in the light of albumin (for phenytoin), renal function, and the clinical state: **treat the patient, not the number** |', wrong = '{"0": "Paracetamol concentration is measured in **overdose**, where it guides acetylcysteine treatment against a treatment line, and salicylate in overdose likewise. Neither is monitored in routine therapeutic use, and ibuprofen is not monitored at all.\n\n**Would be correct if** the question concerned the assessment of acute overdose, where paracetamol and salicylate levels are essential.", "1": "Most antibiotics have a wide therapeutic index and are dosed by weight, indication and renal function without measurement. Only the aminoglycosides, vancomycin and occasionally others require monitoring, and that is for toxicity as much as efficacy.\n\n**Would be correct if** the drugs named were gentamicin, amikacin or vancomycin.", "2": "Blood pressure is directly and easily measurable, which is exactly why antihypertensive concentrations are never monitored: the effect itself is the measure, which is always preferable to a surrogate.\n\n**Would be correct if** the effect of the drug could **not** be measured directly, as with lithium or phenytoin; blood pressure can, so the cuff reading is the monitor and antihypertensive levels are never needed.", "3": "The logic is reversed. A wide therapeutic index means a large margin between the effective and the toxic concentration, so imprecision is tolerable and monitoring is unnecessary.\n\n**Would be correct if** the word were **narrow**: a narrow therapeutic index, as with lithium or digoxin, is what makes small dosing errors matter and monitoring useful."}', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0004';
UPDATE questions SET why = '## Why age changes drug handling and response

| Change | Consequence |
|---|---|
| **Renal function falls** with age, often with a normal-looking creatinine because muscle mass is low | renally cleared drugs accumulate: digoxin, aminoglycosides, metformin, lithium, direct oral anticoagulants |
| Hepatic mass and blood flow fall | reduced first-pass metabolism and reduced clearance of some drugs |
| **Body fat rises, lean mass and water fall** | **lipid-soluble** drugs (diazepam) have a larger Vd and a longer half-life; **water-soluble** drugs (digoxin, lithium) have a smaller Vd, so a standard dose gives a higher concentration |
| Albumin falls | higher free fraction of highly bound drugs |
| **Reduced homeostatic reserve** | baroreceptor response blunted, so postural hypotension; thermoregulation impaired; thirst reduced |
| **Increased CNS sensitivity** | greater effect of benzodiazepines, opioids, antipsychotics and anticholinergics at a given concentration |
| **Polypharmacy and multimorbidity** | interactions, prescribing cascades, poor adherence |
| Sensory and cognitive impairment | errors in taking medicines |

```flow
Start low, go slow
-> monitor for effect and for adverse effects
-> review the whole list at every contact
-> stop what is no longer needed (DEPRESCRIBE)
-> consider whether the new symptom is a drug effect
   BEFORE adding another drug
```

> Key point: the **prescribing cascade** is the characteristic harm. A drug causes a side effect, the side effect is treated as a new disease with a second drug, which causes its own side effect, and so on. An NSAID raises blood pressure, an antihypertensive is added, it causes ankle swelling, a diuretic is added, it causes incontinence, an anticholinergic is added, and the patient becomes confused and falls.

## The drugs that most often cause harm in older people

| Drug group | Harm |
|---|---|
| **Benzodiazepines and Z drugs** | falls, fractures, confusion, dependence |
| **Anticholinergics** (oxybutynin, tricyclics, some antihistamines, antipsychotics) | confusion, urinary retention, constipation, dry mouth, falls; the cumulative anticholinergic burden matters |
| **NSAIDs** | gastrointestinal bleeding, renal injury, heart failure, hypertension |
| Antipsychotics in dementia | stroke and death; used only for severe distress or risk, at the lowest dose, reviewed frequently |
| Opioids | constipation, confusion, falls |
| Antihypertensives and nitrates | postural hypotension and falls |
| Sulphonylureas and insulin | hypoglycaemia, with less warning and more harm |
| Digoxin | narrow index, accumulation |
| Warfarin and anticoagulants | bleeding, although the benefit in atrial fibrillation usually outweighs it |

Explicit criteria such as the Beers list and the STOPP/START tool exist to structure this review, and the START half is a reminder that **under-prescribing** of beneficial drugs, such as anticoagulation in atrial fibrillation or statins where indicated, is also an age-related error.

## Prescribing for children: the parallel issues

| Issue | Point |
|---|---|
| Dose | by **weight** or body surface area, not by age alone, with a maximum adult dose cap |
| Neonates have immature hepatic conjugation and low renal clearance | chloramphenicol causes grey baby syndrome; many drugs need longer intervals |
| **Tetracyclines** stain teeth and affect bone growth | avoided under 12 years |
| **Aspirin** and Reye syndrome | avoided under 16 years, except in Kawasaki disease |
| Formulation | liquid preparations, palatability, sugar-free where possible; a tablet a child cannot swallow is not a treatment |
| Carers | clear instructions on volume and frequency, with a measuring device, since household spoons vary several fold |', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0009';
UPDATE questions SET stem = 'A patient taking an SSRI is started on tramadol for back pain and within hours becomes agitated with sustained clonus, hyperreflexia, dilated pupils, diarrhoea and a temperature of 38.8 °C. Which drug is the specific antidote?', options = '["Dantrolene, which blocks calcium release from the sarcoplasmic reticulum", "Bromocriptine, a dopamine agonist", "Physostigmine, a central anticholinesterase", "Flumazenil, a benzodiazepine antagonist", "Cyproheptadine, a 5-HT2A antagonist"]', why = '## Serotonin syndrome

```flow
SSRI (reduces serotonin reuptake)
 + tramadol (also inhibits serotonin reuptake and releases serotonin)
   -> excess serotonin at 5-HT2A and 5-HT1A receptors
   -> ONSET WITHIN HOURS
      Neuromuscular: clonus (especially ocular and inducible), hyperreflexia, tremor, rigidity
      Autonomic: fever, sweating, tachycardia, dilated pupils, DIARRHOEA
      Mental state: agitation, anxiety, confusion
```

Management:

| Step | Action |
|---|---|
| 1 | stop all serotonergic drugs |
| 2 | benzodiazepines for agitation and to reduce tone |
| 3 | active cooling and fluids |
| 4 | cyproheptadine (5-HT2A antagonist) in moderate to severe cases |
| 5 | intubation, paralysis with a non-depolarising agent in severe hyperthermia; avoid suxamethonium (hyperkalaemia) |

Drug combinations that cause it:

| Combination | Risk |
|---|---|
| SSRI + MAO inhibitor | highest; a 2-week washout is required (5 weeks for fluoxetine) |
| SSRI or SNRI + tramadol, pethidine, fentanyl | common clinical trap |
| SSRI + linezolid (a weak MAO inhibitor) | often missed |
| SSRI + triptan, St John''s wort, lithium, metoclopramide | additive |

> **Key point:** Inducible or sustained CLONUS is the single most useful sign. Neuroleptic malignant syndrome gives lead-pipe rigidity without clonus, normal pupils and an onset over days.

## Antidepressant discontinuation

Stopping an SSRI abruptly, especially paroxetine or venlafaxine (short half-lives), causes dizziness, electric-shock sensations, insomnia and flu-like symptoms. Fluoxetine''s long half-life makes this least likely.', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0056';
UPDATE questions SET stem = 'A patient with asthma using a salbutamol inhaler more than three times a week is reviewed. Which step is correct?', wrong = '{"0": "Increasing the reliever masks worsening inflammation and is a recognised path to a fatal attack; rising reliever use is a signal to add or increase anti-inflammatory treatment.\n\n**Would be correct if** she were having an **acute attack** now, when repeated doses of salbutamol by spacer or nebuliser are the first treatment.", "1": "A long-acting beta agonist alone increases asthma mortality and must never be prescribed without an inhaled corticosteroid.\n\n**Would be correct if** the diagnosis had been COPD, where a long-acting bronchodilator alone is appropriate first-line treatment.", "2": "Theophylline is a late-step option with a narrow therapeutic index, many interactions and significant toxicity; it is not the next step.\n\n**Would be correct if** the patient had reached specialist care with poor control despite high-dose combination therapy.", "4": "Montelukast is an add-on, not a replacement for a reliever, and no patient with asthma should be left without a reliever inhaler.\n\n**Would be correct if** the question had asked about an add-on for exercise-induced or aspirin-sensitive asthma alongside an inhaled steroid."}', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0089';
UPDATE questions SET difficulty = 'easy', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0098';
UPDATE questions SET stem = 'A patient with malignancy has a corrected calcium of 3.6 mmol/L (14.4 mg/dL), confusion and dehydration. Which treatment sequence is correct?', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0109';
UPDATE questions SET wrong = '{"0": "Third-generation cephalosporins are precisely the drugs that extended spectrum beta-lactamases are defined by hydrolysing.\n\n**Would be correct if** the organism had been a non-ESBL Enterobacterales organism, or the diagnosis had been meningitis or gonorrhoea.", "1": "Clavulanic acid does not reliably overcome extended spectrum beta-lactamases in clinical practice, partly because of high enzyme production and co-existing resistance mechanisms.\n\n**Would be correct if** the organism had produced only a narrow-spectrum beta-lactamase, such as many Haemophilus or Moraxella isolates.", "2": "Second-generation cephalosporins are hydrolysed by extended spectrum beta-lactamases just as the third generation are.\n\n**Would be correct if** the infection had been a susceptible community-acquired organism.", "4": "Ampicillin is readily destroyed by beta-lactamases, which is why it is combined with an inhibitor or replaced.\n\n**Would be correct if** the organism had been Listeria or an ampicillin-susceptible enterococcus."}', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0121';
UPDATE questions SET options = '["Fluconazole, to prevent oesophageal candidiasis", "Co-trimoxazole, to prevent Pneumocystis jirovecii pneumonia", "Aciclovir, to prevent herpes simplex pneumonitis", "Isoniazid, to prevent reactivation of tuberculosis", "Azithromycin, to prevent atypical pneumonia"]', why = '## Prophylaxis in iatrogenic immunosuppression

```flow
High-dose corticosteroid (about 20 mg prednisolone daily for 4 weeks or more)
 + a cytotoxic or other T-cell suppressing agent
   -> impaired cell-mediated immunity
   -> PNEUMOCYSTIS JIROVECII pneumonia
      -> subacute breathlessness, dry cough, EXERTIONAL DESATURATION
      -> chest examination often normal; bilateral perihilar infiltrates
      -> raised LDH; diagnosis on induced sputum or lavage PCR
   => prophylaxis: co-trimoxazole 480 mg daily or 960 mg three times weekly
   => treatment: high-dose co-trimoxazole 21 days, plus prednisolone if the arterial oxygen is low
```

## Who needs Pneumocystis prophylaxis
- HIV with CD4 below 200 cells/µL
- Prolonged high-dose corticosteroid, especially with another immunosuppressant
- Cyclophosphamide or rituximab regimens for vasculitis or connective tissue disease
- Certain transplant and haematological regimens

| Other prophylaxis to consider | Indication |
|---|---|
| Latent TB screening and treatment | TNF inhibitors, high-dose steroid, transplantation |
| Hepatitis B screening and antiviral cover | rituximab, TNF inhibitors |
| Strongyloides screening | before steroids in those from endemic areas (hyperinfection risk) |
| Bone protection, gastroprotection, vaccination | all long-term steroid patients |

> **Key point:** Exertional desaturation with a dry cough and a near-normal examination in an immunosuppressed patient should prompt immediate consideration of Pneumocystis pneumonia; waiting for classic signs costs lives, and co-trimoxazole prophylaxis prevents it.

## Steroids in Pneumocystis

Adjunctive corticosteroids improve survival in moderate to severe disease (arterial oxygen below about 9.3 kPa, 70 mmHg), because treatment itself provokes an inflammatory response as the organisms die.', wrong = '{"0": "Fluconazole prophylaxis prevents mucosal candidiasis, which presents with oral or oesophageal symptoms rather than progressive breathlessness.\n\n**Would be correct if** the patient had had odynophagia with oral thrush.", "2": "Aciclovir prophylaxis prevents herpes simplex and varicella reactivation, which presents with mucocutaneous lesions rather than this respiratory picture.\n\n**Would be correct if** the patient had developed a dermatomal vesicular rash or severe mucosal ulceration.", "3": "Isoniazid prevents reactivation of latent tuberculosis, which would present over weeks with fever, weight loss and usually focal shadowing, not exertional desaturation with a near-normal examination.\n\n**Would be correct if** the patient had had a positive interferon gamma release assay before starting immunosuppression and now had upper-lobe cavitation.", "4": "Azithromycin prophylaxis is used in bronchiectasis and for Mycobacterium avium complex in advanced HIV, not for this situation.\n\n**Would be correct if** the patient had had frequent bronchiectasis exacerbations."}', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0145';
UPDATE questions SET why = '## Mesalazine and the kidney

```flow
Aminosalicylates (mesalazine, sulfasalazine, olsalazine, balsalazide)
   -> topical anti-inflammatory action on colonic mucosa
      (inhibit prostaglandin and leukotriene synthesis, scavenge free radicals)
   -> partial systemic absorption
   -> INTERSTITIAL NEPHRITIS (rare, idiosyncratic, can be irreversible)
   => check renal function before starting, at 3 months, then annually
   => stop at once if it deteriorates
```

| Drug for inflammatory bowel disease | Role and monitoring |
|---|---|
| Aminosalicylates | mild to moderate ulcerative colitis, maintenance; renal monitoring; poor evidence in Crohn disease |
| Corticosteroids | acute flares only, never maintenance; bone protection, glucose |
| Thiopurines (azathioprine, mercaptopurine) | steroid-sparing maintenance; TPMT before starting, blood count and liver function monitoring; allopurinol interaction; skin cancer and lymphoma risk |
| Methotrexate | Crohn disease maintenance; teratogenic |
| Anti-TNF (infliximab, adalimumab) | moderate to severe disease, fistulating Crohn; TB and hepatitis B screening |
| Vedolizumab (anti-integrin), ustekinumab (anti IL-12/23) | gut-selective or alternative biologics |
| Ciclosporin or infliximab | rescue therapy in acute severe colitis |

**Sulfasalazine extras:** reversible oligospermia, orange discolouration of urine and contact lenses, rash, haemolysis in G6PD deficiency, folate interference.

> **Key point:** Aminosalicylates maintain remission in ulcerative colitis but have little role in Crohn disease, and their characteristic monitoring requirement is renal rather than hepatic.

## Acute severe ulcerative colitis

Admit, give intravenous corticosteroid, exclude infection including C difficile, give thromboprophylaxis (the risk is high), avoid antimotility agents and opioids (toxic megacolon), assess response at day 3 using stool frequency and CRP, and involve surgeons early.', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0163';
UPDATE questions SET difficulty = 'moderate', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0170';
UPDATE questions SET why = '## Transfusional iron overload

```flow
Each unit of blood carries about 200 to 250 mg of iron
   -> the body has no mechanism to excrete iron
   -> accumulates in LIVER (cirrhosis), HEART (cardiomyopathy and arrhythmia, the leading cause of death), PANCREAS (diabetes), PITUITARY (hypogonadism, growth failure), skin, joints
=> VENESECTION IS IMPOSSIBLE: the patient is anaemic and transfusion dependent
=> CHELATION is the only option
```

| Chelator | Route | Main toxicity |
|---|---|---|
| Desferrioxamine | subcutaneous or intravenous infusion, 8 to 12 h, 5 to 7 nights a week | retinopathy, high-frequency hearing loss, growth and bone changes in children, local reactions, Yersinia infection risk |
| Deferasirox | ORAL once daily | renal impairment, raised transaminases, gastrointestinal upset and bleeding, rash; the usual first choice for adherence |
| Deferiprone | oral three times daily; best CARDIAC iron removal | AGRANULOCYTOSIS: weekly full blood count, arthropathy |

## Monitoring
- Ferritin (trend, though an imperfect marker)
- Liver iron by MRI or R2
- CARDIAC T2* MRI: the key prognostic measure
- Renal and liver function, audiometry and ophthalmology
- Endocrine review: growth, puberty, thyroid, glucose, bone density

> **Key point:** Venesection treats hereditary haemochromatosis, where the patient is not anaemic; transfusional overload in thalassaemia or sickle disease must be treated by chelation, because the patient cannot spare blood. Confusing the two is a classic examination trap.

## Other thalassaemia management

Regular transfusion to suppress ineffective erythropoiesis, folic acid, splenectomy in selected cases with vaccination and prophylaxis afterwards, hepatitis B vaccination, genetic counselling and antenatal screening, and allogeneic stem cell transplantation or gene therapy as curative options.', wrong = '{"1": "Venesection removes blood, which a transfusion-dependent anaemic patient cannot tolerate; it is the treatment for hereditary haemochromatosis.\n\n**Would be correct if** the diagnosis had been hereditary haemochromatosis with a normal haemoglobin.", "2": "Dietary restriction cannot remove the several grams of iron that regular transfusion delivers every year; chelation is essential.\n\n**Would be correct if** it were advice given **alongside** chelation: patients are told to avoid iron supplements and iron-fortified foods, but restriction alone never clears transfusional iron.", "3": "Thalassaemia major causes iron OVERLOAD, not deficiency; giving iron is actively harmful and a well-known prescribing error.\n\n**Would be correct if** proven coexisting iron deficiency had been documented, which is rare in transfused patients.", "4": "Vitamin C is sometimes given in small doses alongside desferrioxamine to improve chelation, but alone it mobilises free iron and can worsen tissue damage.\n\n**Would be correct if** the question had asked about an adjunct to desferrioxamine rather than a treatment in itself."}', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0172';
UPDATE questions SET chapter = 'General pharmacology', difficulty = 'moderate', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0195';
UPDATE questions SET stem = 'A patient with acute kidney injury has a serum K⁺ of 7.5 mmol/L. What happens to the resting membrane potential of skeletal muscle and myocardial cells?', options = '["It becomes more negative (hyperpolarised), because more K⁺ is pumped into cells", "It does not change, because the Na⁺-K⁺ pump corrects it", "It becomes less negative, because Na⁺ permeability rises", "It becomes more negative, because the Cl⁻ equilibrium potential shifts", "It becomes less negative (depolarised), because the K⁺ equilibrium potential becomes less negative"]', why = 'The resting membrane potential is close to the **K⁺ equilibrium potential**, because at rest the membrane is most permeable to K⁺. The **Nernst equation** gives:

**E(K) = −61 × log([K⁺]in / [K⁺]out)**

Raising [K⁺]out lowers the ratio, so E(K) becomes **less negative**, and the cell **depolarises**.

## Effect of plasma K⁺
| Feature | Hyperkalaemia | Hypokalaemia |
|---|---|---|
| E(K) | Less negative | More negative |
| Resting potential | **Depolarised** | Hyperpolarised |
| Early effect | More excitable | Less excitable |
| Later effect | **Na⁺ channels inactivate** → weakness, arrhythmia | Weakness, U waves |
| ECG | **Peaked T**, wide QRS, sine wave | Flat T, U wave |

```flow
High plasma K⁺
E(K) less negative
Resting potential depolarised
Sustained depolarisation closes Na⁺ inactivation gates (accommodation)
Fewer Na⁺ channels available → weakness, arrhythmia
```

> Resting potential follows K⁺. High K⁺ depolarises; very high K⁺ makes cells unexcitable.', wrong = '{"0": "High K⁺ makes E(K) less negative, not more. The cell does not hyperpolarise.\n\n**Would be correct if** the patient had **hypokalaemia**, for example from diuretics or vomiting.", "1": "The pump contributes only a few millivolts directly. It cannot stop the shift caused by a changed K⁺ gradient.\n\n**Would be correct if** the question asked about a change in plasma **Na⁺**, which barely affects the resting potential.", "2": "The depolarisation comes from the changed K⁺ gradient, not from more Na⁺ permeability. Na⁺ permeability actually falls later as inactivation gates close.\n\n**Would be correct if** the question asked about the **upstroke of an action potential**, where Na⁺ conductance rises.", "3": "Cl⁻ is near equilibrium at rest in most cells and is not changed by plasma K⁺.\n\n**Would be correct if** the question asked about opening **GABA-A** Cl⁻ channels, which can hyperpolarise neurons."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0004';
UPDATE questions SET options = '["Persistently low cAMP, which closes Na⁺ channels", "Persistently high cAMP, which opens CFTR Cl⁻ channels", "High IP3, which releases Ca²⁺ from the ER", "High cGMP, which relaxes smooth muscle", "Activation of a receptor tyrosine kinase"]', why = '**Cholera toxin** ADP-ribosylates the **α subunit of Gs**, blocking its GTPase. Gs stays switched on, **adenylyl cyclase** keeps making **cAMP**, and **PKA** opens **CFTR Cl⁻ channels**. Cl⁻ pours into the lumen, Na⁺ and water follow, giving watery diarrhoea.

```flow
Cholera toxin ADP-ribosylates Gs α
Gs cannot hydrolyse GTP (stays on)
Adenylyl cyclase → high cAMP
PKA opens CFTR Cl⁻ channels
Cl⁻, Na⁺ and water secreted into the gut
```

## G proteins and their messengers
| G protein | Enzyme | Messenger | Example receptors | Toxin |
|---|---|---|---|---|
| **Gs** | ↑ Adenylyl cyclase | ↑ **cAMP** | β1, β2, D1, H2, V2 | **Cholera** (keeps Gs on) |
| Gi | ↓ Adenylyl cyclase | ↓ cAMP | α2, M2, D2 | **Pertussis** (blocks Gi) |
| Gq | Phospholipase C | **IP3, DAG, Ca²⁺** | α1, M1, M3, H1, V1 | |

> Cholera turns Gs on; pertussis turns Gi off. Both raise cAMP.', wrong = '{"0": "Low cAMP would reduce secretion, not cause diarrhoea. Cholera toxin raises cAMP.\n\n**Would be correct if** the change asked about were the one that **reduces** secretion, as when **octreotide** acts through Gi-coupled somatostatin receptors to lower cAMP in a patient with secretory diarrhoea.", "2": "IP3 and Ca²⁺ come from **Gq** and phospholipase C, not Gs.\n\n**Would be correct if** the receptor were Gq-coupled, such as the **M3** receptor in gut glands or the α1 receptor on vessels.", "3": "cGMP is the messenger of **heat-stable E. coli toxin** (via guanylyl cyclase C), of NO and of ANP.\n\n**Would be correct if** the diarrhoea came from **heat-stable enterotoxigenic E. coli (ST)**.", "4": "Receptor tyrosine kinases (insulin, growth factors) do not use G proteins.\n\n**Would be correct if** the question asked about the signalling of **insulin** or **EGF**."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0008';
UPDATE questions SET options = '["It binds a surface G protein-coupled receptor and raises cAMP", "It binds a receptor tyrosine kinase on the surface", "It crosses the membrane, binds a cytoplasmic or nuclear receptor and changes gene transcription", "It opens a ligand-gated Ca²⁺ channel", "It activates membrane guanylyl cyclase"]', why = '**Steroid hormones** are **lipid-soluble**, so they cross the lipid bilayer by simple diffusion. Cortisol binds the **glucocorticoid receptor** in the cytoplasm; the complex moves to the **nucleus**, binds **hormone response elements** on DNA, and changes **transcription**. New proteins must be made, so the effects are **slow** and blocked by protein synthesis inhibitors.

```flow
Cortisol diffuses across the membrane
Binds glucocorticoid receptor (heat shock proteins released)
Complex enters the nucleus
Binds glucocorticoid response element on DNA
mRNA → new proteins → effect after hours
```

## Lipid-soluble vs water-soluble hormones
| Feature | Steroids, thyroid hormone | Peptides, catecholamines |
|---|---|---|
| Receptor | **Intracellular** | Cell surface |
| Carrier in blood | Binding proteins | Mostly free |
| Speed | Hours | Seconds to minutes |
| Mechanism | **Gene transcription** | Second messengers |

> Lipid-soluble hormone, slow effect, needs protein synthesis: intracellular receptor.', wrong = '{"0": "Surface G protein receptors act within seconds to minutes and do not need new protein synthesis for their first effects.\n\n**Would be correct if** the hormone were a peptide such as **ACTH** or glucagon.", "1": "Tyrosine kinase receptors are used by insulin and growth factors.\n\n**Would be correct if** the hormone were **insulin** or IGF-1.", "3": "Ligand-gated channels give effects in milliseconds.\n\n**Would be correct if** the signal were a fast transmitter such as glutamate at **NMDA** receptors, which let Ca²⁺ in.", "4": "Membrane guanylyl cyclase is the receptor for **ANP and BNP**.\n\n**Would be correct if** the hormone were **atrial natriuretic peptide**."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0015';
UPDATE questions SET options = '["K⁺ conductance is lower than at rest", "Most Na⁺ channel inactivation gates are still closed (absolute refractory period)", "The Na⁺-K⁺ pump has stopped", "The threshold has fallen below resting potential", "Ca²⁺ has accumulated inside the axon"]', why = 'During the **absolute refractory period** no stimulus can fire a second action potential, because the **Na⁺ inactivation gates are closed** and must reset at negative potentials before the channels can open again. During the **relative refractory period** a stronger than normal stimulus is needed, because some Na⁺ channels are still inactivated and **K⁺ conductance is high** (the membrane is near E(K)).

## Refractory periods
| Feature | Absolute | Relative |
|---|---|---|
| Timing | Upstroke and most of repolarisation | End of repolarisation and undershoot |
| Can it fire? | **No, never** | **Yes, with a larger stimulus** |
| Cause | **Na⁺ inactivation gates closed** | Some Na⁺ channels still inactivated + high K⁺ conductance |

Effects: refractory periods **limit firing frequency** and keep conduction **one-way** along the axon.

> Absolute refractory = inactivation gates shut; no stimulus is big enough.', wrong = '{"0": "K⁺ conductance is **higher** than at rest after an action potential, which helps explain the relative refractory period.\n\n**Would be correct if** the stem said K⁺ conductance was **higher**, and the question asked about the **relative** refractory period.", "2": "The pump is not needed for each action potential, and it has not stopped.\n\n**Would be correct if** the nerve were poisoned for a long time with **ouabain**, slowly losing its gradients.", "3": "A threshold below the resting potential would make the nerve fire spontaneously, not stop it firing.\n\n**Would be correct if** the question asked about **low extracellular Ca²⁺**, which moves threshold closer to rest and causes tetany.", "4": "Axonal Ca²⁺ does not control nerve refractoriness.\n\n**Would be correct if** the question asked what triggers **transmitter release** at the nerve terminal."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0022';
UPDATE questions SET options = '["Na⁺ channels are destroyed along the whole axon", "Current leaks out across the bare internode, so too little reaches the next node to bring it to threshold", "Myelin is needed to make the action potential at each node", "Demyelinated axons cannot carry K⁺ currents", "Demyelination increases the internal resistance of the axon"]', why = 'Myelin raises **membrane resistance** and lowers **capacitance**, so current from one node flows down the axon to the next node with little loss. Without myelin, current **leaks out** and is used to charge the larger capacitance of the bare membrane. Too little reaches the next node, so conduction slows or **blocks**. Bare internodes also have few Na⁺ channels to regenerate the impulse. Heat shortens Na⁺ channel opening, reducing the safety factor further.

```flow
Myelin lost from internode
Membrane resistance falls, capacitance rises
Local current leaks out before reaching the next node
Next node fails to reach threshold
Conduction slows or blocks → symptoms (worse with heat)
```

## Demyelinating diseases
| Feature | CNS | PNS |
|---|---|---|
| Cell lost | Oligodendrocyte myelin | Schwann cell myelin |
| Disease | **Multiple sclerosis** | **Guillain-Barré syndrome** |

> Myelin keeps the current in; without it, current leaks and the impulse fails.', wrong = '{"0": "Na⁺ channels at the nodes are not destroyed first. The main problem is current leak. Bare internodes have few Na⁺ channels to begin with.\n\n**Would be correct if** the question asked about **tetrodotoxin** poisoning, which blocks Na⁺ channels everywhere.", "2": "Myelin does not make action potentials. They are generated at the **nodes of Ranvier**, which have dense Na⁺ channels.\n\n**Would be correct if** the question asked **where** action potentials are generated in a myelinated axon.", "3": "K⁺ currents are not the problem in demyelination.\n\n**Would be correct if** the question asked about **4-aminopyridine (fampridine)**, which blocks exposed K⁺ channels and can improve conduction in MS.", "4": "Internal resistance depends on axon **diameter**, not myelin. Demyelination lowers membrane resistance.\n\n**Would be correct if** the question asked why **thin** axons conduct slowly."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0024';
UPDATE questions SET options = '["Antibodies reduce the number of nicotinic ACh receptors, so the end-plate potential is smaller", "Antibodies block presynaptic Ca²⁺ channels, so less ACh is released", "Toxin cleaves SNARE proteins, so no ACh is released", "The muscle fibres lack dystrophin", "Muscle ryanodine receptors release too little Ca²⁺"]', why = 'In **myasthenia gravis**, antibodies against the **nicotinic ACh receptor** reduce receptor numbers. ACh release is normal, but the **end-plate potential is smaller** and may not reach threshold, especially with repeated firing, so weakness **worsens with use**. **AChE inhibitors** (edrophonium for testing, **pyridostigmine** for treatment) let ACh last longer and act on the remaining receptors.

## Myasthenia gravis vs Lambert-Eaton
| Feature | **Myasthenia gravis** | Lambert-Eaton |
|---|---|---|
| Antibody target | **Postsynaptic nicotinic ACh receptor** | **Presynaptic voltage-gated Ca²⁺ channel** |
| Muscles | **Ocular first** (ptosis, diplopia), bulbar | Proximal limbs; autonomic symptoms |
| With repeated use | **Weaker** | **Stronger** (Ca²⁺ builds up) |
| Repetitive nerve stimulation | Decrement | **Increment** |
| Associations | **Thymoma**, thymic hyperplasia | **Small cell lung cancer** |
| AChE inhibitor response | **Good** | Poor |

> Ptosis worse at the end of the day + better with edrophonium = myasthenia gravis (receptor antibodies).', wrong = '{"1": "Ca²⁺ channel antibodies cause **Lambert-Eaton syndrome**, where strength **improves** with repeated effort.\n\n**Would be correct if** the patient were a smoker with **proximal weakness that improves with use** and small cell lung cancer.", "2": "SNARE cleavage is caused by **botulinum toxin**, giving descending flaccid paralysis with dilated pupils.\n\n**Would be correct if** the patient had eaten **home-canned food** and developed sudden descending paralysis.", "3": "Dystrophin loss damages the muscle fibre itself, gives progressive weakness from childhood and raised CK, and does not fluctuate or respond to edrophonium.\n\n**Would be correct if** the patient were a **young boy** with calf pseudohypertrophy and a **Gowers sign** (Duchenne dystrophy).", "4": "Ryanodine receptors act inside the muscle after the end-plate. Edrophonium would not help a ryanodine problem.\n\n**Would be correct if** the question asked about **central core disease** or excitation-contraction coupling defects."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0026';
UPDATE questions SET stem = 'In skeletal muscle, the action potential spreads down the T tubules. Which event directly opens the Ca²⁺ release channels of the sarcoplasmic reticulum?', options = '["Ca²⁺ entering through L-type channels and triggering Ca²⁺ release", "A voltage-driven change in shape of the dihydropyridine receptor, mechanically linked to the ryanodine receptor", "IP3 binding to receptors on the sarcoplasmic reticulum", "cAMP activating protein kinase A", "Ca²⁺ binding to troponin C"]', why = 'In **skeletal muscle**, T-tubule depolarisation changes the shape of the **dihydropyridine receptor (DHPR)**, a voltage sensor. It is **mechanically coupled** to the **ryanodine receptor (RyR1)** of the sarcoplasmic reticulum, which opens and releases Ca²⁺. Extracellular Ca²⁺ is **not needed**.

In **cardiac muscle**, Ca²⁺ entering through the DHPR (L-type channel) **triggers** Ca²⁺ release from RyR2: **Ca²⁺-induced Ca²⁺ release**.

```flow
Action potential down the T tubule
DHPR changes shape (voltage sensor)
RyR1 opens (mechanical link)
Ca²⁺ released from SR
Ca²⁺ binds troponin C → tropomyosin moves → cross-bridges form
SERCA pumps Ca²⁺ back → relaxation
```

## Skeletal vs cardiac coupling
| Feature | Skeletal | Cardiac |
|---|---|---|
| DHPR → RyR link | **Mechanical** | **Ca²⁺-induced Ca²⁺ release** |
| Needs extracellular Ca²⁺? | No | **Yes** |
| RyR type | RyR1 | RyR2 |

RyR1 mutation → **malignant hyperthermia** with volatile anaesthetics and succinylcholine; treat with **dantrolene**.

> Skeletal: DHPR pulls RyR open. Cardiac: Ca²⁺ opens RyR.', wrong = '{"0": "This is **Ca²⁺-induced Ca²⁺ release**, the mechanism in **cardiac** muscle.\n\n**Would be correct if** the question asked about **ventricular muscle**.", "2": "IP3 releases Ca²⁺ from the SR in **smooth muscle** (Gq pathway), not in skeletal muscle coupling.\n\n**Would be correct if** the question asked how **α1 agonists contract smooth muscle**.", "3": "cAMP and PKA modulate cardiac contractility; they do not open RyR1 in skeletal muscle.\n\n**Would be correct if** the question asked how **β1 stimulation** increases cardiac Ca²⁺ release.", "4": "Ca²⁺ binding to troponin C happens **after** Ca²⁺ is released.\n\n**Would be correct if** the question asked what lets the **cross-bridge cycle start**."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0027';
UPDATE questions SET options = '["Each action potential is larger at high frequency", "More ACh is released per impulse at high frequency", "Ca²⁺ stays high in the sarcoplasm because there is no time to pump it back between stimuli", "The refractory period of skeletal muscle is longer than the twitch", "Muscle fibres become electrically coupled at high frequency"]', why = 'One action potential releases a standard amount of Ca²⁺ and gives a **twitch**. In skeletal muscle the action potential is very short compared with the twitch, so new stimuli can arrive **before Ca²⁺ is pumped back** by SERCA. Ca²⁺ stays high, cross-bridges keep cycling, and force **summates** into **tetanus**.

## Why skeletal muscle can be tetanised but cardiac muscle cannot
| Feature | Skeletal | Cardiac |
|---|---|---|
| Action potential | ~2–5 ms | **~250 ms** (long plateau) |
| Twitch | Longer than action potential | About as long as action potential |
| Refractory period | Short | **Long** (covers most of contraction) |
| Tetanus possible? | **Yes** | **No** (heart must relax to fill) |

> High frequency keeps Ca²⁺ high: summation and tetanus.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0030';
UPDATE questions SET stem = 'Smooth muscle has no troponin. How does a rise in intracellular Ca²⁺ start contraction in smooth muscle?', options = '["Ca²⁺ binds troponin C on the thin filament", "Ca²⁺ binds tropomyosin directly and moves it", "Ca²⁺ activates myosin light chain phosphatase", "Ca²⁺-calmodulin activates myosin light chain kinase, which phosphorylates myosin", "Ca²⁺ opens ryanodine receptors that bind actin"]', why = 'In smooth muscle, Ca²⁺ binds **calmodulin**. The Ca²⁺-calmodulin complex activates **myosin light chain kinase (MLCK)**, which **phosphorylates the regulatory light chain of myosin**. Phosphorylated myosin can form cross-bridges with actin. Regulation is on the **thick filament**, not the thin filament.

```flow
Ca²⁺ enters (L-type channels) or is released (IP3 receptors)
Ca²⁺ binds calmodulin
Ca²⁺-calmodulin activates MLCK
Myosin light chain phosphorylated
Cross-bridge cycling → contraction
Myosin light chain phosphatase → relaxation
```

## Skeletal vs smooth muscle
| Feature | Skeletal | Smooth |
|---|---|---|
| Ca²⁺ binds | **Troponin C** (thin filament) | **Calmodulin** |
| Switch | Tropomyosin moves | **Myosin phosphorylated** by MLCK |
| Ca²⁺ source | SR only | SR + **extracellular** |
| Speed | Fast | Slow; **latch state** keeps tone cheaply |
| Relaxation | Ca²⁺ pumped back | Ca²⁺ falls + **MLC phosphatase** (cGMP helps) |

> Smooth muscle: Ca²⁺-calmodulin → MLCK → phosphorylated myosin.', wrong = '{"0": "Troponin C is the Ca²⁺ sensor of **skeletal and cardiac** muscle. Smooth muscle has no troponin.\n\n**Would be correct if** the question asked about **skeletal** muscle.", "1": "Ca²⁺ does not bind tropomyosin in any muscle type. In striated muscle it moves tropomyosin through troponin.\n\n**Would be correct if** the stem asked what **moves** tropomyosin in skeletal muscle (troponin C after binding Ca²⁺).", "2": "Myosin light chain phosphatase **removes** the phosphate and causes **relaxation**. It is activated by cGMP-PKG, not by Ca²⁺.\n\n**Would be correct if** the question asked how **nitric oxide** relaxes smooth muscle.", "4": "Ryanodine receptors release Ca²⁺ from stores; they do not bind actin.\n\n**Would be correct if** the question asked which channel releases Ca²⁺ from the SR in **skeletal** muscle."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0031';
UPDATE questions SET options = '["Passive tension from connective tissue stops active contraction", "Ca²⁺ release from the SR falls with stretch", "Thick and thin filaments overlap less, so fewer cross-bridges can form", "Thin filaments overlap each other and collide", "Myosin ATPase activity falls with stretch"]', wrong = '{"0": "Passive tension **adds** to total tension at long lengths. It does not stop active contraction.\n\n**Would be correct if** the question asked why **total** tension rises at long muscle lengths.", "1": "Ca²⁺ release does not fall significantly with stretch in skeletal muscle. In cardiac muscle stretch actually **raises** troponin Ca²⁺ sensitivity.\n\n**Would be correct if** the question asked about a Ca²⁺ release problem, such as **dantrolene** treatment.", "3": "Thin filaments overlap each other at **short** lengths, not long ones.\n\n**Would be correct if** the question asked why tension falls when the muscle is **very short**.", "4": "Myosin ATPase activity does not change with length; it mainly sets the **speed** of contraction.\n\n**Would be correct if** the question asked why **fast-twitch** fibres shorten faster than slow ones."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0032';
UPDATE questions SET why = 'The **size principle (Henneman)**: as drive increases, **small motor neurons** are recruited first because their small surface gives a **high input resistance**, so a given synaptic current depolarises them more. Small motor units are **slow-twitch, fatigue-resistant** and give fine control. Large, fast, fatigable units join only for strong efforts.

## Fibre types
| Feature | Type I (slow) | Type II (fast) |
|---|---|---|
| Motor unit size | Small | Large |
| Recruited | **First** | Later |
| Colour | Red (myoglobin, mitochondria) | White |
| Metabolism | Oxidative | Glycolytic |
| Fatigue | Resistant | Fatigable |
| Example | Postural muscles (soleus) | Eye muscles, sprinting |

Force is graded by **recruiting more units** and by **raising firing rate**.

> Small units first: size principle.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0034';
UPDATE questions SET wrong = '{"0": "Curare''s block is **graded** and competitive. Small doses only reduce the EPP; the safety factor may keep contraction going.\n\n**Would be correct if** the toxin were **botulinum**, which stops ACh release entirely, or the curare dose were very large.", "1": "A larger, longer EPP is caused by **AChE inhibitors**.\n\n**Would be correct if** the drug were **neostigmine** or an organophosphate.", "2": "Curare acts on the end-plate receptors, so it changes the EPP itself.\n\n**Would be correct if** the drug blocked **muscle Na⁺ channels** (e.g. tetrodotoxin applied to the muscle).", "3": "The nicotinic channel passes Na⁺ and K⁺, so its reversal potential is near 0 mV. Blocking it cannot reverse the EPP.\n\n**Would be correct if** the synapse used **Cl⁻ channels**, like an inhibitory central synapse."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0037';
UPDATE questions SET why = '**Slow, dull, burning pain** is carried by **C fibres**, which are **unmyelinated** and conduct slowly (0.5–2 m/s), so this pain arrives later. **Fast, sharp pain** is carried by **Aδ fibres** (thinly myelinated, about 5–30 m/s).

## First and second pain
| Feature | First pain | Second pain |
|---|---|---|
| Fibre | **Aδ** | **C** |
| Myelin | Thin | **None** |
| Quality | Sharp, pricking, well localised | **Dull, burning, poorly localised** |
| Transmitter | Glutamate | Glutamate + **substance P** |
| Main tract | Neospinothalamic | Paleospinothalamic |

> Sharp and fast = Aδ. Slow and burning = C.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0038';
UPDATE questions SET options = '["Antibodies against presynaptic voltage-gated Ca²⁺ channels reduce ACh release", "Antibodies against nicotinic ACh receptors on the end-plate", "Loss of anterior horn cells", "Demyelination of peripheral motor nerves", "Inhibition of acetylcholinesterase"]', why = '**Lambert-Eaton myasthenic syndrome (LEMS)** is caused by antibodies against **presynaptic P/Q-type voltage-gated Ca²⁺ channels**, often as a **paraneoplastic** effect of **small cell lung cancer**. Less Ca²⁺ enters, so **less ACh is released**. With repeated firing, Ca²⁺ **builds up** in the terminal and release improves, so strength and the compound muscle action potential **increase** briefly (facilitation). Autonomic terminals are also affected (dry mouth, constipation).

```flow
? Weakness improves or worsens with repeated effort? | Improves: Lambert-Eaton (presynaptic Ca²⁺ channels) | Worsens: myasthenia gravis (postsynaptic receptors)
```

## Features
| Feature | Lambert-Eaton |
|---|---|
| Muscles | **Proximal**, legs; eyes less involved |
| Reflexes | **Reduced or absent** (return after exercise) |
| Autonomic | Dry mouth, impotence, constipation |
| Nerve stimulation | **Increment at high frequency** |
| Association | **Small cell lung cancer** |
| Treatment | Treat cancer, **3,4-diaminopyridine** (K⁺ channel block prolongs terminal depolarisation) |

> Better with use + dry mouth + smoker = Lambert-Eaton.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0040';
UPDATE questions SET why = '**Baroreceptors** in the **carotid sinus** (afferent: **glossopharyngeal IX**) and **aortic arch** (afferent: **vagus X**) are **stretch receptors**. When pressure falls, they fire **less**. The **nucleus tractus solitarius** then lowers **parasympathetic** and raises **sympathetic** outflow: heart rate, contractility, arteriolar and venous constriction all rise, restoring pressure.

```flow
Standing → venous pooling → ↓ venous return → ↓ CO → ↓ BP
Carotid sinus stretch ↓ → fewer impulses in CN IX
Nucleus tractus solitarius
↓ Vagal outflow + ↑ sympathetic outflow
↑ HR, ↑ contractility, ↑ TPR, venoconstriction → BP restored
```

## Baroreceptors vs chemoreceptors
| Feature | Baroreceptors | Chemoreceptors |
|---|---|---|
| Site | Carotid **sinus**, aortic arch | Carotid **body**, aortic body |
| Senses | **Stretch (pressure)** | **↓ PO₂**, ↑ PCO₂, ↓ pH |
| Main role | Short-term BP control | Breathing |

Failure of this reflex causes **orthostatic hypotension** (autonomic neuropathy, diabetes, Parkinson''s, elderly).

> Low pressure → baroreceptors fire less → sympathetic up.', wrong = '{"1": "Carotid sinus firing **rises** when pressure **rises**, slowing the heart.\n\n**Would be correct if** the question asked about **carotid sinus massage** or a sudden rise in BP.", "2": "Carotid **body** chemoreceptors respond to low PO₂, not to small falls in pressure on standing.\n\n**Would be correct if** the patient were **hypoxic**, for example at high altitude.", "3": "Aortic baroreceptors fire **less** when pressure falls, and sympathetic outflow **rises**.\n\n**Would be correct if** pressure had **risen**.", "4": "Low pressure, if large, raises ADH to retain water; it does not lower it.\n\n**Would be correct if** the patient had **fluid overload**, when atrial stretch reduces ADH."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0049';
UPDATE questions SET options = '["During systole; sympathetic vasoconstriction", "During diastole; local metabolites such as adenosine and NO", "During systole; myogenic autoregulation", "During diastole; circulating adrenaline", "Evenly through the cycle; arterial PCO₂"]', why = 'In **systole**, the contracting left ventricle **compresses** intramyocardial vessels, so left coronary flow is lowest. Most flow occurs in **diastole**. Coronary flow is controlled mainly by **local metabolites**: **adenosine**, **NO**, CO₂, H⁺, K⁺ and **hypoxia**. The heart extracts most O₂ even at rest (~70–75%), so extra O₂ demand must be met by **more flow**.

## Coronary flow facts
| Feature | Detail |
|---|---|
| Peak LV flow | **Early diastole** |
| Right coronary flow | Less affected by systole (lower RV pressure) |
| O₂ extraction at rest | **High** (venous PO₂ is low) |
| Main control | **Metabolic (adenosine, NO)** |
| Tachycardia | Shortens diastole → less flow time → **angina** |

```flow
↑ Heart work → ↑ O₂ demand
Adenosine, NO, CO₂, H⁺ released
Coronary arterioles dilate → ↑ flow
```

> Left coronary flow is diastolic and metabolically controlled.', wrong = '{"0": "LV flow is lowest in systole because of compression. Sympathetic α1 effects are overridden by metabolic dilation.\n\n**Would be correct if** the question asked about **skin** or splanchnic circulation, where sympathetic control dominates.", "2": "Myogenic autoregulation helps keep flow steady but is not the main controller, and systolic flow is low.\n\n**Would be correct if** the question asked about **renal** autoregulation (myogenic + tubuloglomerular feedback).", "3": "Diastole is right, but circulating adrenaline is not the main local controller.\n\n**Would be correct if** the question asked about **skeletal muscle in exercise**, where β2 dilation adds to metabolic control.", "4": "Left coronary flow is not even: systolic compression cuts it sharply. PCO₂ is one metabolite among several, not the master control here.\n\n**Would be correct if** the question asked about **cerebral** blood flow, which is not squeezed in systole and is controlled mainly by **arterial PCO₂**."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0054';
UPDATE questions SET wrong = '{"0": "Slowing, vasodilation and low renin would make shock worse.\n\n**Would be correct if** the question asked about a **vasovagal faint** (sudden vagal bradycardia and vasodilation).", "1": "Tachycardia is right, but vessels constrict and ADH rises.\n\n**Would be correct if** the question asked about **septic shock**, with tachycardia and vasodilation.", "2": "These responses would lower pressure further. Slowing of the heart and venous dilation are not recognised responses to a volume load either.\n\n**Would be correct if** only the hormone part were asked about: after a rapid **2-litre saline infusion**, atrial stretch raises **ANP** while renin and ADH fall (the heart rate does not reliably slow; the Bainbridge reflex can speed it).", "3": "ANP falls when atria are underfilled, and aldosterone rises.\n\n**Would be correct if** the patient had **heart failure or fluid overload**, which raise ANP and BNP."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0056';
UPDATE questions SET options = '["Both have the same alveolar ventilation because minute ventilation is equal", "A''s alveolar ventilation is 4.2 L/min, B''s is 2.4 L/min, so B will retain CO₂", "B has higher alveolar ventilation because of faster breathing", "A''s alveolar ventilation is 6 L/min", "B''s alveolar ventilation is 6 L/min minus 150 mL"]', why = '**Alveolar ventilation = (VT − VD) × RR**. Each breath first fills the dead space.

- A: (500 − 150) × 12 = **4,200 mL/min**
- B: (250 − 150) × 24 = **2,400 mL/min**

Rapid shallow breathing wastes more ventilation on the dead space. Lower alveolar ventilation means **higher PaCO₂** (PaCO₂ ∝ VCO₂ / VA).

```flow
Rapid shallow breathing
Larger share of each breath stays in dead space
↓ Alveolar ventilation
↑ PaCO₂ (hypercapnia)
```

> Deep slow breaths ventilate alveoli better than fast shallow ones.', wrong = '{"0": "Equal minute ventilation does not mean equal alveolar ventilation, because dead space is subtracted from every breath.\n\n**Would be correct if** dead space were **zero**.", "2": "B breathes faster, but each breath is so small that most of it stays in the dead space.\n\n**Would be correct if** B''s tidal volume stayed the same while the rate rose.", "3": "6 L/min is A''s minute ventilation, not alveolar ventilation.\n\n**Would be correct if** the question asked for A''s **minute ventilation**.", "4": "Dead space is subtracted from **each breath**, not once per minute. B wastes 150 mL on every one of 24 breaths.\n\n**Would be correct if** 150 mL were the dead-space ventilation for the **whole minute** rather than for each breath."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0063';
UPDATE questions SET why = 'FEV1/FVC = 1.2 / 2.8 = **43%** (normal > 70%). That is **obstruction**: air cannot get out fast. Air trapping and hyperinflation raise **TLC, RV and FRC**. This fits **COPD**.

## Spirometry patterns
| Feature | Obstructive | Restrictive |
|---|---|---|
| Examples | **COPD, asthma**, bronchiectasis | **Fibrosis**, sarcoidosis, obesity, neuromuscular, kyphoscoliosis |
| FEV1 | ↓↓ | ↓ |
| FVC | ↓ or normal | ↓↓ |
| **FEV1/FVC** | **< 70%** | **Normal or ↑** |
| TLC | **↑** (hyperinflation) | **↓** |
| RV | ↑↑ | ↓ |

```flow
? FEV1/FVC < 0.7? | Yes: obstruction → check reversibility (asthma vs COPD) | No: check TLC → low TLC = restriction
```

> Low FEV1/FVC with high TLC = obstruction with air trapping.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0065';
UPDATE questions SET options = '["Both ventilation and perfusion are lower at the apex, but perfusion falls more, so V/Q is highest at the apex", "Ventilation is higher at the apex, so V/Q is lowest at the apex", "Perfusion is higher at the apex, so V/Q is lowest at the apex", "V/Q is the same everywhere because gravity affects both equally", "The apex has the lowest PAO₂ because of its low V/Q"]', why = 'Gravity affects **blood flow** much more than ventilation. At the **apex**, both are lower than at the base, but perfusion falls **far more**, so **V/Q is high (~3)**. At the **base**, both are higher but perfusion rises more, so **V/Q is low (~0.6)**. Overall average ≈ 0.8.

## Apex vs base (upright)
| Feature | Apex | Base |
|---|---|---|
| Ventilation | ↓ | ↑ |
| Perfusion | ↓↓ | ↑↑ |
| **V/Q** | **High** | **Low** |
| PAO₂ | **Highest** | Lowest |
| PACO₂ | Lowest | Highest |

Clinical link: **reactivation TB** favours the **apex** (high PO₂ suits aerobic Mycobacterium).

## V/Q extremes
| V/Q | Meaning | Example |
|---|---|---|
| **∞** | **Dead space** (ventilated, no flow) | **Pulmonary embolism** |
| **0** | **Shunt** (perfused, no air) | Airway obstruction, pneumonia, ARDS |

> Apex: high V/Q, high PO₂. Base: low V/Q.', wrong = '{"1": "Ventilation is **lower** at the apex, not higher, and the apical V/Q is the highest, not the lowest.\n\n**Would be correct if** the question asked about a person **lying on one side**, where the dependent lung gets more of both.", "2": "Perfusion is **lowest** at the apex because of gravity.\n\n**Would be correct if** the question asked about the **base** of the lung.", "3": "Gravity affects perfusion much more than ventilation, so V/Q varies.\n\n**Would be correct if** the person were in **zero gravity** (space), where V/Q is more uniform.", "4": "The apex has the **highest** PAO₂, because its V/Q is high.\n\n**Would be correct if** the question asked about the **base**, which has the lowest PAO₂."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0071';
UPDATE questions SET options = '["V/Q approaches zero; alveolar gas approaches mixed venous blood", "V/Q approaches infinity; alveolar gas approaches inspired air (high PO₂, near-zero PCO₂)", "V/Q stays normal; only PaO₂ falls", "V/Q stays about 0.8; alveolar gas matches arterial values", "V/Q approaches infinity; PACO₂ rises above 40 mmHg"]', why = 'With ventilation but **no perfusion**, the region becomes **dead space**: **V/Q → ∞**. No CO₂ is added and no O₂ is removed, so alveolar gas resembles **humidified inspired air** (PO₂ ≈ 150, PCO₂ ≈ 0 mmHg).

## V/Q extremes
| Feature | **V/Q = ∞ (dead space)** | **V/Q = 0 (shunt)** |
|---|---|---|
| Example | **Pulmonary embolism** | Airway obstruction, pneumonia, atelectasis |
| PAO₂ | → **150 mmHg** | → **40 mmHg** (mixed venous) |
| PACO₂ | → **0 mmHg** | → **46 mmHg** |
| Effect of 100% O₂ | Helps (other regions) | **Little help** |

> No blood flow = dead space = alveolar gas like inspired air.', wrong = '{"0": "V/Q of zero describes a **shunt**: blood flow with no ventilation.\n\n**Would be correct if** the airway to the lobe were **blocked** (e.g. mucus plug) while blood still flowed.", "2": "The blocked region has a very abnormal V/Q, not a normal one.\n\n**Would be correct if** the question asked about **anaemia**, where V/Q is normal but O₂ content falls.", "3": "A V/Q of about 0.8 is the normal average. Here perfusion is absent, so the ratio is far from normal.\n\n**Would be correct if** the question asked about a **normal** lung region, where PAO₂ ≈ 100 and PACO₂ ≈ 40 mmHg.", "4": "Without blood flow, no CO₂ is delivered, so PACO₂ falls towards zero.\n\n**Would be correct if** the question asked about a **shunt** region, where PACO₂ approaches mixed venous (~46 mmHg)."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0072';
UPDATE questions SET stem = 'Breathing increases when arterial PCO₂ rises from 40 to 45 mmHg. Which receptors respond most, and to what?', options = '["Carotid body receptors, responding to falling PaO₂", "Central chemoreceptors, responding directly to H⁺ in arterial blood", "Aortic baroreceptors, responding to stretch", "Pulmonary stretch receptors (Hering-Breuer reflex)", "Central chemoreceptors in the medulla, responding to H⁺ in CSF formed from CO₂"]', why = '**Central chemoreceptors** on the ventral surface of the **medulla** drive most of the response to CO₂. CO₂ crosses the **blood-brain barrier** freely (H⁺ does not), forms carbonic acid in **CSF**, and the released **H⁺** stimulates the receptors. CSF has little protein buffer, so pH changes a lot.

```flow
↑ PaCO₂
CO₂ crosses blood-brain barrier
CO₂ + H₂O → H⁺ + HCO₃⁻ in CSF
H⁺ stimulates medullary chemoreceptors
↑ Ventilation → CO₂ falls
```

## Chemoreceptors
| Feature | Central | Peripheral (carotid > aortic bodies) |
|---|---|---|
| Responds to | **↑ PCO₂ (via CSF H⁺)** | **↓ PaO₂ (< 60 mmHg)**, ↑ PCO₂, ↑ H⁺ |
| Share of CO₂ response | **~70–80%** | ~20–30%, faster |
| Afferent | | Carotid: **IX**; aortic: X |
| In chronic CO₂ retention | **Adapt** (CSF HCO₃⁻ rises) | Hypoxic drive becomes important |

> CO₂ drives breathing through CSF H⁺ at the medulla.', wrong = '{"0": "The carotid bodies sense PaO₂ mainly when it drops **below about 60 mmHg**; a small CO₂ rise works mostly centrally.\n\n**Would be correct if** the stimulus were **hypoxaemia**, for example at high altitude.", "1": "H⁺ in arterial blood does not cross the blood-brain barrier easily.\n\n**Would be correct if** the question asked about **metabolic acidosis**, which acts mainly via the **peripheral** chemoreceptors.", "2": "Aortic baroreceptors sense **blood pressure**, not CO₂.\n\n**Would be correct if** the question asked about blood pressure control via the **vagus**.", "3": "The Hering-Breuer reflex limits inspiration when lungs over-inflate, mainly in infants.\n\n**Would be correct if** the question asked what **stops inspiration** with large tidal volumes."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0075';
UPDATE questions SET options = '["Its uptake is perfusion-limited: it equilibrates quickly with blood", "Its uptake is diffusion-limited: Hb binds it so avidly that its partial pressure in blood stays near zero", "It does not bind haemoglobin at all", "It diffuses faster than CO₂", "It measures airway resistance"]', why = 'CO binds **haemoglobin** so strongly that its **partial pressure in capillary blood stays near zero**. The alveolar-capillary gradient never disappears, so the amount taken up depends only on how well it **diffuses** across the membrane: **diffusion-limited**. This makes CO ideal for testing **DLCO**.

## Diffusion- vs perfusion-limited gases
| Feature | Diffusion-limited | Perfusion-limited |
|---|---|---|
| Example | **CO**; O₂ in fibrosis, exercise, altitude | **N2O**; O₂ and CO₂ normally |
| Equilibrium along capillary | **Never reached** | Reached early |
| Uptake raised by | Better diffusion (area, thinness) | More blood flow |

## DLCO
| Low DLCO | High DLCO |
|---|---|
| **Emphysema** (↓ area), **fibrosis** (↑ thickness), anaemia, PE | Polycythaemia, alveolar haemorrhage, asthma |

> CO = diffusion-limited = perfect for measuring DLCO.', wrong = '{"0": "Perfusion-limited gases equilibrate early; uptake depends on blood flow, not membrane diffusion.\n\n**Would be correct if** the gas were **nitrous oxide**, or O₂ in normal resting lungs.", "2": "CO binds Hb very strongly; that is what makes it useful.\n\n**Would be correct if** the gas were an **inert gas** such as helium, used for lung volume measurement.", "3": "CO₂ is far more **soluble** and diffuses about 20 times faster than O₂. CO''s value is its avid Hb binding, not speed.\n\n**Would be correct if** the question asked which gas diffuses **fastest** across the alveolar membrane (CO₂).", "4": "DLCO measures gas transfer across the alveolar membrane, not airflow through the airways.\n\n**Would be correct if** the test were **body plethysmography** or the FEV1/FVC ratio, which reflect airway resistance."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0077';
UPDATE questions SET stem = 'A child has hypokalaemic metabolic alkalosis, high renin and aldosterone, normal blood pressure, and high urinary calcium. Which segment and transporter are involved?', options = '["Thick ascending limb; Na⁺-K⁺-2Cl⁻ cotransporter (NKCC2)", "Distal convoluted tubule; Na⁺-Cl⁻ cotransporter", "Collecting duct; ENaC", "Proximal tubule; Na⁺-H⁺ exchanger", "Collecting duct; aquaporin-2"]', why = 'This is **Bartter syndrome**: loss of **NKCC2** in the **thick ascending limb**, like taking **furosemide** all the time. The TAL is **impermeable to water** and reabsorbs NaCl, making the fluid dilute (the **diluting segment**) and building the medullary gradient. NKCC2 activity creates a **lumen-positive potential** that drives **Ca²⁺ and Mg²⁺** reabsorption between cells, so blocking it causes **hypercalciuria**.

## Bartter vs Gitelman
| Feature | **Bartter** | Gitelman |
|---|---|---|
| Segment | **Thick ascending limb** | Distal convoluted tubule |
| Transporter | **NKCC2** | NCC |
| Mimics | **Loop diuretic** | Thiazide |
| Urine Ca²⁺ | **High** | **Low** |
| Serum Mg²⁺ | Normal or low | Low |
| Age | Infancy, childhood | Adolescence, adults |

> Bartter = lifelong furosemide = high urine calcium.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0088';
UPDATE questions SET stem = 'A man in diabetic ketoacidosis has serum K⁺ 5.8 mmol/L, yet his total body K⁺ is low. Which treatment step is most likely to cause his serum K⁺ to fall sharply?', options = '["Giving saline, which raises aldosterone", "Correcting acidosis, which moves K⁺ out of cells", "Insulin, which drives K⁺ into cells via Na⁺-K⁺ ATPase", "β-blockade, which shifts K⁺ into cells", "Digoxin, which pumps K⁺ into cells"]', why = '**Insulin** stimulates the **Na⁺-K⁺ ATPase**, moving K⁺ **into cells**. In DKA, insulin lack, acidosis and hyperosmolarity shift K⁺ **out** of cells, so serum K⁺ is high despite body losses in urine. Once insulin is given, K⁺ moves back into cells and serum K⁺ can fall dangerously. Hence: **give K⁺ with insulin once K⁺ < 5.5 mmol/L**, and do not start insulin if K⁺ < 3.3 mmol/L.

## K⁺ shifts between ICF and ECF
| Shift INTO cells (↓ serum K⁺) | Shift OUT of cells (↑ serum K⁺) |
|---|---|
| **Insulin** | **Insulin deficiency** |
| **β2 agonists** (salbutamol) | **β-blockers** |
| **Alkalosis** | **Acidosis** (mainly non-anion-gap) |
| | **Hyperosmolarity** (glucose) |
| | **Cell lysis** (rhabdomyolysis, tumour lysis, haemolysis) |
| | Exercise, **digoxin** toxicity (blocks pump), succinylcholine |

> Insulin and β2 agonists push K⁺ in; acidosis and cell damage push it out.', wrong = '{"0": "Saline expands volume and tends to **lower** aldosterone; renal K⁺ loss continues but is not the sharp fall seen with insulin.\n\n**Would be correct if** the question asked about **hypovolaemia**, which raises aldosterone and urinary K⁺ loss.", "1": "Correcting acidosis moves K⁺ **into** cells, not out.\n\n**Would be correct if** the question asked what happens when **acidosis develops**: K⁺ leaves cells.", "3": "β-blockers move K⁺ **out** of cells; β2 agonists move it in.\n\n**Would be correct if** the drug were **salbutamol**, which lowers serum K⁺.", "4": "Digoxin **blocks** the Na⁺-K⁺ ATPase; toxicity causes **hyperkalaemia**.\n\n**Would be correct if** the question asked what drug overdose raises serum K⁺ by blocking the pump."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0091';
UPDATE questions SET stem = 'A woman has kidney stones, normal anion gap metabolic acidosis, low serum K⁺ and a urine pH of 6.5 despite the acidosis. Which defect is most likely?', options = '["The proximal tubule cannot reabsorb HCO₃⁻ (type 2 RTA)", "Aldosterone deficiency or resistance (type 4 RTA)", "Excess aldosterone from an adrenal adenoma", "Loss of HCO₃⁻ in diarrhoea", "α-intercalated cells cannot secrete H⁺ (distal, type 1 RTA)"]', why = 'In **distal (type 1) RTA**, **α-intercalated cells** fail to secrete H⁺ (H⁺ ATPase or H⁺-K⁺ ATPase defect, or back-leak). Urine **cannot be acidified below pH 5.5**, even in severe acidosis. The acidosis causes bone buffering, **hypercalciuria**, low urinary citrate and **calcium phosphate stones** and nephrocalcinosis. K⁺ is low.

## Renal tubular acidosis
| Feature | Type 1 (distal) | Type 2 (proximal) | Type 4 (hyperkalaemic) |
|---|---|---|---|
| Defect | **H⁺ secretion in α-intercalated cells** | **HCO₃⁻ reabsorption** | **Aldosterone** deficiency or resistance |
| Urine pH | **> 5.5 always** | < 5.5 once HCO₃⁻ falls | < 5.5 |
| Serum K⁺ | **Low** | Low | **High** |
| Stones | **Yes** | No | No |
| Causes | Sjögren, amphotericin B, lupus | **Fanconi**, myeloma, acetazolamide | **Diabetic nephropathy**, ACE inhibitors, spironolactone |

> Acidosis + urine pH > 5.5 + stones + low K⁺ = distal RTA.', wrong = '{"0": "In proximal RTA, urine can be acidified (< 5.5) once plasma HCO₃⁻ falls below the lowered threshold, and stones are not typical.\n\n**Would be correct if** the patient had **Fanconi syndrome** with glycosuria, phosphaturia and urine pH < 5.5 at steady state.", "1": "Type 4 RTA causes **high** K⁺ and acid urine.\n\n**Would be correct if** a diabetic patient had **hyperkalaemic** acidosis with urine pH < 5.5.", "2": "Aldosterone excess causes **alkalosis**, not acidosis.\n\n**Would be correct if** the patient had **hypertension with hypokalaemic alkalosis** (Conn syndrome).", "3": "Diarrhoea causes normal-gap acidosis but the kidney responds by **acidifying** urine and raising NH₄⁺ (negative urine anion gap).\n\n**Would be correct if** urine pH were **low** with a negative urine anion gap."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0099';
UPDATE questions SET wrong = '{"0": "Secretin and CCK mainly control pancreatic exocrine secretion and gallbladder.\n\n**Would be correct if** the question asked which hormones control **pancreatic HCO₃⁻ and enzymes**.", "1": "Glucagon raises blood glucose; somatostatin inhibits insulin.\n\n**Would be correct if** the question asked which hormones **oppose** insulin secretion or action.", "3": "Gastrin and motilin act on the stomach and gut motility.\n\n**Would be correct if** the question asked about **acid secretion** and **fasting contractions**.", "4": "Cortisol and growth hormone are counter-regulatory, raising glucose.\n\n**Would be correct if** the question asked about the **dawn phenomenon** in diabetes."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0105';
UPDATE questions SET options = '["Cholera-like secretory diarrhoea from Cl⁻ secretion", "Failure of SGLT1 to absorb glucose and galactose", "Lactase deficiency leaves lactose in the lumen, causing osmotic diarrhoea and bacterial fermentation", "Lack of pancreatic amylase", "Bile acid malabsorption"]', why = '**Lactase** (brush border) splits lactose into **glucose + galactose**, which are then absorbed by **SGLT1**. In **lactase deficiency**, lactose stays in the lumen and draws water in (**osmotic diarrhoea**, high stool osmotic gap). Colonic bacteria ferment it to **gases** (H2, CO₂) and **short-chain fatty acids** (low stool pH). Positive **hydrogen breath test**.

## Carbohydrate absorption
| Sugar | Transporter (luminal) | Mechanism |
|---|---|---|
| **Glucose, galactose** | **SGLT1** | **Secondary active** (Na⁺) |
| **Fructose** | **GLUT5** | **Facilitated diffusion** |
| All three (basolateral) | GLUT2 | Facilitated diffusion |

## Osmotic vs secretory diarrhoea
| Feature | Osmotic | Secretory |
|---|---|---|
| Stool osmotic gap | **> 125 mOsm/kg** | **< 50 mOsm/kg** |
| Fasting | **Stops** | Continues |
| Example | **Lactase deficiency**, laxatives | **Cholera**, VIPoma |

Stool osmotic gap = 290 − 2 × (stool Na⁺ + K⁺).

> Milk → bloating + osmotic diarrhoea = lactase deficiency.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0108';
UPDATE questions SET why = 'Pancreatic proteases are secreted as inactive **zymogens** to protect the pancreas. **Enterokinase (enteropeptidase)** on the **duodenal brush border** converts **trypsinogen → trypsin**. Trypsin then activates more trypsinogen, chymotrypsinogen, proelastase, procarboxypeptidase and prophospholipase A2.

```flow
Enterokinase (brush border) → trypsinogen → trypsin
Trypsin activates:
- more trypsinogen (autocatalysis)
- chymotrypsinogen → chymotrypsin
- procarboxypeptidase → carboxypeptidase
- proelastase → elastase
```

| Protection against autodigestion | Detail |
|---|---|
| Zymogens | Inactive until duodenum |
| **SPINK1** (trypsin inhibitor) | Blocks early trypsin in pancreas |
| PRSS1 gain-of-function | Hereditary pancreatitis |

Products: amino acids, di- and tripeptides (absorbed by **PepT1** with H⁺), then broken down inside cells.

> Enterokinase lights the fuse; trypsin activates the rest.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0115';
UPDATE questions SET why = 'GH is released in **pulses** (especially during deep sleep), so a single level is unreliable. **IGF-1** (made mainly in the **liver** in response to GH) is stable and is the best screen. In **acromegaly**, GH **fails to suppress** below about 1 µg/L after a **75 g oral glucose load** (normally glucose suppresses GH).

## Growth hormone
| Stimulates GH | Inhibits GH |
|---|---|
| GHRH, **ghrelin** | **Somatostatin** |
| **Hypoglycaemia**, fasting | **Hyperglycaemia** |
| Deep sleep, exercise, stress | IGF-1 (negative feedback), obesity |
| Amino acids (arginine) | Glucocorticoids (excess) |

| GH actions | Detail |
|---|---|
| Direct | **Diabetogenic** (↑ glucose, insulin resistance), **lipolysis** |
| Via IGF-1 | **Growth** of bone, cartilage, protein synthesis |

> Acromegaly: high IGF-1 and GH that does not suppress with oral glucose.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0122';
UPDATE questions SET why = 'In **primary adrenal insufficiency (Addison)**, low cortisol removes negative feedback, so the pituitary makes much more **pro-opiomelanocortin (POMC)**. POMC is cleaved into **ACTH, β-endorphin and α-MSH**. ACTH itself and MSH stimulate **melanocortin-1 receptors** on melanocytes, causing **hyperpigmentation** (creases, buccal mucosa, scars).

```flow
Adrenal destruction (autoimmune, TB in Pakistan)
↓ Cortisol, ↓ aldosterone
↑ CRH and POMC → ↑ ACTH and MSH
Hyperpigmentation
↓ Aldosterone → hyponatraemia, hyperkalaemia, hypotension, salt craving
```

## Primary vs secondary adrenal insufficiency
| Feature | Primary (Addison) | Secondary (pituitary) |
|---|---|---|
| ACTH | **↑** | ↓ |
| **Pigmentation** | **Yes** | **No** (pale) |
| Aldosterone | **↓** (hyperkalaemia) | Normal (renin-angiotensin intact) |

> Pigmented + low BP + high K⁺ = Addison; high ACTH/MSH darkens skin.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0132';
UPDATE questions SET difficulty = 'easy', why = '**Renin** from **juxtaglomerular cells** (in the afferent arteriole) cuts **angiotensinogen** (from the **liver**) to **angiotensin I**. **ACE**, mainly on **pulmonary capillary endothelium**, converts it to **angiotensin II**. ACE also breaks down **bradykinin**, which is why ACE inhibitors cause **cough** and angioedema.

```flow
↓ Renal perfusion, ↓ NaCl at macula densa, ↑ sympathetic (β1)
Juxtaglomerular cells release renin
Angiotensinogen (liver) → angiotensin I
ACE (lungs) → angiotensin II
Vasoconstriction, aldosterone, ADH, thirst, efferent constriction, ↑ proximal Na⁺ reabsorption
```

## Angiotensin II actions
| Target | Effect |
|---|---|
| Arterioles | Vasoconstriction |
| Adrenal glomerulosa | **Aldosterone** |
| Posterior pituitary, hypothalamus | **ADH**, thirst |
| Kidney | **Efferent** constriction (keeps GFR), ↑ proximal Na⁺-H⁺ exchange |
| Sympathetic nerves | ↑ Noradrenaline release |

> Renin from kidney, angiotensinogen from liver, ACE in lungs.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0136';
UPDATE questions SET difficulty = 'easy', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0143';
UPDATE questions SET why = '**Human placental lactogen (hPL, human chorionic somatomammotropin)** rises with placental mass. It is **anti-insulin**: it reduces maternal glucose uptake and promotes **lipolysis**, so more glucose and amino acids go to the fetus, while the mother uses fatty acids. **Progesterone, cortisol, prolactin** and placental **GH** add to insulin resistance. If β cells cannot raise insulin enough, **gestational diabetes** results.

```flow
Placenta grows → ↑ hPL, progesterone, cortisol, placental GH
Maternal insulin resistance (2nd-3rd trimester)
β cells must double insulin output
? Can β cells keep up? | Yes: normal glucose | No: gestational diabetes
```

| Effect of maternal hyperglycaemia | Result |
|---|---|
| Fetal hyperinsulinaemia | **Macrosomia**, shoulder dystocia |
| After birth | **Neonatal hypoglycaemia** |
| Later | Mother at high risk of type 2 diabetes |

> hPL is anti-insulin; it diverts glucose to the fetus.', wrong = '{"0": "The placenta has some insulinase activity but does not destroy all insulin.\n\n**Would be correct if** it said the placenta breaks down **some** insulin: in a woman with type 1 diabetes this placental insulinase adds a little to her rising insulin needs, though the anti-insulin hormones matter far more.", "1": "Pregnancy does not destroy β cells; it increases their mass.\n\n**Would be correct if** the patient had **type 1 diabetes**, with autoimmune β cell loss.", "2": "Oestrogen does not block glucose absorption.\n\n**Would be correct if** the question asked about **acarbose**, which slows carbohydrate digestion.", "4": "Fetal hormones do not cross into the mother in amounts that matter, and glucose crosses to the fetus, not the other way round.\n\n**Would be correct if** the question asked which hormone the **fetus** makes in response to maternal hyperglycaemia (insulin)."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0148';
UPDATE questions SET why = 'In **complete androgen insensitivity syndrome (CAIS)**, the **androgen receptor** does not work. Testes form (SRY present) and make **AMH**, so **Müllerian structures regress** (no uterus, tubes or upper vagina). Testosterone cannot act, so **Wolffian ducts regress** and external genitalia are female. The hypothalamus and pituitary also ignore testosterone, so **LH rises** and drives more **testosterone**, which is **aromatised to oestradiol**: **breast development**. Testes are removed after puberty (tumour risk).

## Primary amenorrhoea with absent uterus
| Feature | CAIS | Müllerian agenesis (MRKH) |
|---|---|---|
| Karyotype | **46,XY** | 46,XX |
| Gonads | **Testes** | Ovaries |
| Pubic hair | **Scant** | Normal |
| Testosterone | **Male range (high)** | Female range |

> CAIS: testosterone and LH high, no response; oestrogen from aromatisation gives breasts.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0159';
UPDATE questions SET why = 'The **stretch (myotatic) reflex**: stretch of **muscle spindles** (intrafusal fibres, parallel to extrafusal fibres) excites **group Ia** afferents, which synapse **directly** on **α motor neurons** of the same muscle (**monosynaptic**). Through an interneuron, they also **inhibit the antagonist** (reciprocal inhibition). **γ motor neurons** adjust spindle sensitivity so it keeps signalling as the muscle shortens.

## Spindle vs Golgi tendon organ
| Feature | Muscle spindle | Golgi tendon organ |
|---|---|---|
| Position | **Parallel** to muscle fibres | **In series**, in tendon |
| Senses | **Length** (stretch) | **Tension** |
| Afferent | **Ia** (and II) | **Ib** |
| Reflex | Stretch reflex: **contract** same muscle | Inverse myotatic: **relax** same muscle |
| Synapses | **Monosynaptic** | Disynaptic (inhibitory interneuron) |

Reflex roots: ankle **S1**, knee **L3–L4**, biceps C5–C6, triceps C7.

> Knee jerk = spindle → Ia → α motor neuron, one synapse.', wrong = '{"0": "Golgi tendon organs sense **tension** and cause the muscle to **relax** (inverse myotatic reflex).\n\n**Would be correct if** the question asked what makes a muscle **suddenly give way** under heavy load (the clasp-knife response, classically attributed to the Golgi tendon organ).", "2": "Pacinian corpuscles sense **vibration** in skin and deep tissues.\n\n**Would be correct if** the question asked about testing **vibration sense** with a tuning fork.", "3": "Free nerve endings with C fibres carry **pain** and start the **withdrawal** reflex.\n\n**Would be correct if** the question asked about pulling the foot away from a **painful stimulus**.", "4": "Group II spindle afferents signal static length and form polysynaptic connections; the tendon jerk depends on Ia.\n\n**Would be correct if** the question asked which spindle afferents come from **nuclear chain** fibres signalling **static** length."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0161';
UPDATE questions SET options = '["Heat loss mechanisms fail completely", "Pyrogens lower the set point", "Bacterial toxins block sweat glands", "The posterior hypothalamus is destroyed", "Pyrogens raise the hypothalamic set point via PGE₂, so normal body temperature is sensed as too cold"]', why = '**Exogenous pyrogens** (e.g. LPS) stimulate macrophages to release **IL-1, IL-6 and TNF-α** (endogenous pyrogens). These induce **COX-2** in the **organum vasculosum of the lamina terminalis** (OVLT) and hypothalamic endothelium to make **PGE₂**, which **raises the set point** in the **anterior hypothalamus**. The body now senses normal temperature as **too cold**: it **shivers**, **vasoconstricts** (pale, cold skin) and seeks warmth until temperature reaches the new set point. When the fever breaks (set point falls), the patient **sweats** and vasodilates.

```flow
LPS → macrophages → IL-1, IL-6, TNF-α
COX-2 → PGE₂ in hypothalamus
↑ Set point
Body feels cold → shivering, vasoconstriction → temperature rises
Antipyretics (paracetamol, NSAIDs) ↓ PGE₂ → set point falls → sweating
```

| Feature | Fever | Hyperthermia (heat stroke) |
|---|---|---|
| Set point | **Raised** | Normal |
| Cause | Pyrogens | Heat production > loss |
| Antipyretics | **Work** | **Do not work** (cool physically) |

> Fever = raised set point via PGE₂; shivering is the body chasing it.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0166';
UPDATE questions SET why = '**Rods** have **rhodopsin**, high sensitivity (many rods converge on one ganglion cell), and work in **dim light (scotopic)**, but give low acuity and no colour. **Cones** (S, M, L photopsins) give **colour** and **high acuity** (little convergence) in bright light (**photopic**). The **fovea** contains only **cones**; rods are densest around 20° from it.

| Feature | Rods | Cones |
|---|---|---|
| Light | **Dim** | **Bright** |
| Sensitivity | **High** | Low |
| Acuity | Low (convergence) | **High** |
| Colour | No | **Yes** (3 types) |
| Fovea | Absent | **Only cones** |
| Pigment | **Rhodopsin** | Photopsins |
| Dark adaptation | Slow (~30 min) | Fast |

> Rods: dim light, no colour. Cones: colour and detail, packed in the fovea.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0184';
UPDATE questions SET source = 'Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology; Dhingra Diseases of Ear, Nose and Throat', wrong = '{"0": "In sensorineural loss, Weber goes to the **good** ear and Rinne stays positive.\n\n**Would be correct if** Weber lateralised to the **left** with a positive right Rinne.", "1": "The test results point to the **right** ear: Weber goes to the right and Rinne is negative on the right. Left conductive loss would give the mirror image.\n\n**Would be correct if** Weber went to the **left** and Rinne were negative on the **left**, as in a child with wax or glue ear on that side.", "3": "Left sensorineural loss would send Weber to the right, but Rinne would be **positive** on the right.\n\n**Would be correct if** right Rinne were **positive** and the left ear had reduced hearing.", "4": "Weber should be central and Rinne positive if hearing were normal.\n\n**Would be correct if** Weber were **central** with positive Rinne on both sides."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0189';
UPDATE questions SET difficulty = 'easy', stem = 'Why does fetal haemoglobin (HbF) have a higher O₂ affinity than adult haemoglobin (HbA)?', options = '["It is made of two α and two δ chains", "Its γ chains bind 2,3-BPG poorly", "It contains Fe³⁺ instead of Fe²⁺", "It binds CO₂ more strongly", "It lacks a haem group"]', why = '**HbF** is **α₂γ₂**. The **γ chains** have serine instead of histidine at position 143, so **2,3-BPG binds weakly**. With less 2,3-BPG stabilising the low-affinity (T) state, HbF has a **higher O₂ affinity** (left-shifted curve, P50 ~19 mmHg vs ~27 for HbA). This lets the fetus take O₂ from maternal blood across the placenta.

## Haemoglobin types
| Hb | Chains | Notes |
|---|---|---|
| **HbA** | **α₂β₂** | ~97% of adult Hb |
| HbA2 | α₂δ₂ | ~2.5%; **raised in β-thalassaemia trait** |
| **HbF** | **α₂γ₂** | Main fetal Hb; ↑ by **hydroxyurea** in sickle cell |
| HbS | α₂βS₂ | Glu6Val; polymerises when deoxygenated |
| HbH | β₄ | α-thalassaemia (3 genes lost) |
| Hb Barts | γ₄ | α-thalassaemia major (hydrops) |

> HbF binds 2,3-BPG poorly → higher O₂ affinity → takes O₂ from mother.', wrong = '{"0": "α₂δ₂ is **HbA2**, a minor adult haemoglobin, not HbF.\n\n**Would be correct if** the question asked which haemoglobin is **raised in β-thalassaemia trait**.", "2": "Fe³⁺ haem is **methaemoglobin**, which cannot carry O₂.\n\n**Would be correct if** the question asked about **methaemoglobinaemia** (dapsone, nitrites).", "3": "Higher CO₂ binding would lower O₂ affinity (Bohr/Haldane).\n\n**Would be correct if** the question asked about the **Haldane effect** in adult deoxyhaemoglobin.", "4": "All haemoglobins have four haem groups.\n\n**Would be correct if** the question asked about **apoproteins** without haem (globin alone)."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0202';
UPDATE questions SET why = '**Haemophilia A** (factor VIII deficiency) is **X-linked recessive**, so it affects boys through carrier mothers (here the maternal uncle). It causes **deep bleeding**: **haemarthroses**, muscle haematomas, bleeding after surgery. **aPTT is prolonged**, PT and **bleeding time are normal** (platelets work). Haemophilia B (factor IX, Christmas disease) looks the same and needs factor assays to tell apart.

| Feature | Haemophilia A/B | von Willebrand disease | Platelet disorders |
|---|---|---|---|
| Bleeding type | **Deep (joints, muscles)** | Mucosal | **Mucosal, petechiae** |
| Platelets | Normal | Normal | Low or dysfunctional |
| Bleeding time | Normal | **↑** | **↑** |
| aPTT | **↑** | ↑ or normal | Normal |
| PT | Normal | Normal | Normal |

Treatment: **recombinant factor VIII**, **emicizumab**; **desmopressin** for mild haemophilia A (releases VIII and vWF).

> Boy + haemarthrosis + long aPTT only = haemophilia.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0206';
UPDATE questions SET why = 'Fetal Rh-positive red cells enter the mother''s circulation mainly at **delivery** (or bleeding events). She becomes **sensitised**, first making IgM, then **IgG anti-D** with memory. In the **next** Rh-positive pregnancy, **IgG crosses the placenta** (FcRn) and destroys fetal red cells: **haemolytic disease of the fetus and newborn** (anaemia, jaundice, kernicterus, **hydrops fetalis**). The first baby is usually unaffected because sensitisation happens late.

**Prevention**: **anti-D immunoglobulin** at 28 weeks and within **72 hours** after delivery or any sensitising event. It clears fetal cells before the mother''s immune system responds.

| Feature | ABO incompatibility | Rh disease |
|---|---|---|
| Mother | Usually **O** | **Rh-negative** |
| First pregnancy affected? | **Yes** (natural IgG anti-A/B in group O) | **Usually no** |
| Severity | Mild | Can be severe |

> Rh disease: IgG anti-D from earlier sensitisation crosses the placenta.', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0210';
UPDATE questions SET why = '**Albumin** (made by the **liver**) is the most abundant plasma protein and provides about **75–80%** of **plasma oncotic pressure**. When albumin falls (cirrhosis, nephrotic syndrome, malnutrition), oncotic pressure falls, so the **Starling balance** favours **filtration**, and fluid accumulates in tissues and cavities. In cirrhosis, **portal hypertension** and renal Na⁺ retention (RAAS) add to ascites.

## Plasma proteins
| Protein | Main role |
|---|---|
| **Albumin** | **Oncotic pressure**; carries bilirubin, fatty acids, Ca²⁺, drugs, hormones |
| Globulins | Immunoglobulins, transport (transferrin, TBG, caeruloplasmin) |
| **Fibrinogen** | Clotting; raises **ESR** |

> Albumin holds water in vessels; low albumin → oedema.', wrong = '{"1": "Albumin does not carry Na⁺ into cells.\n\n**Would be correct if** the question asked which transporter moves Na⁺ out of cells (Na⁺-K⁺ ATPase).", "2": "Albumin affects **oncotic**, not hydrostatic, pressure.\n\n**Would be correct if** the question asked about **heart failure**, where venous and capillary hydrostatic pressure rise.", "3": "Albumin does not block lymphatics.\n\n**Would be correct if** the question asked about **filariasis** or post-surgical lymphoedema.", "4": "Albumin does not increase permeability; inflammation does.\n\n**Would be correct if** the question asked about oedema in **burns or sepsis**."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0215';
