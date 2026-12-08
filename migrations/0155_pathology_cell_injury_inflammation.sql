-- PGET Paper I and FCPS Part 1: Pathology, Cell injury, adaptation, inflammation and repair, 20 questions (PAT-0001 to PAT-0020).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0001', 'Pathology', 'Cell injury and adaptation', 'Hypoxic cell injury', 'moderate', 'BRS Pathology Ch. 1; Robbins Basic Pathology (cell injury, adaptation, cell death)', 'Within minutes of a coronary artery occlusion, myocytes swell. Which event is the earliest direct cause of this swelling?', '["Rupture of lysosomal membranes releasing hydrolases", "Failure of the ATP-dependent Na+-K+ pump, so sodium and water enter the cell", "Massive calcium influx through a damaged plasma membrane", "Activation of caspase-3 by cytochrome c", "Fragmentation of nuclear chromatin (karyorrhexis)"]', 1, 1, 'Hypoxia hits the **mitochondria** first: oxidative phosphorylation stops and **ATP falls**. The **Na+-K+-ATPase** fails, so **Na+ and water enter** and K+ leaks out. The result is **cellular (hydropic) swelling**, swelling of the endoplasmic reticulum, and low-amplitude mitochondrial swelling. These changes are **reversible** if blood flow returns.

```flow
Ischaemia → no O2 → mitochondria stop oxidative phosphorylation → ATP ↓
ATP ↓ → Na+-K+ pump fails → Na+ and water in → cell swelling (reversible)
ATP ↓ → anaerobic glycolysis → lactate → pH ↓ → chromatin clumping (reversible)
ATP ↓ → ribosomes detach → protein synthesis ↓ → fatty change
Prolonged → membrane damage → Ca2+ floods in → enzymes activated → necrosis (irreversible)
```

## Reversible versus irreversible injury
| Reversible | Irreversible (point of no return) |
|---|---|
| Cell and ER swelling | **Severe mitochondrial damage** (high-amplitude swelling, **calcium densities**) |
| Membrane blebs, myelin figures | **Plasma and lysosomal membrane rupture** |
| Ribosome detachment, fatty change | **Pyknosis, karyorrhexis, karyolysis** |
| Chromatin clumping | Release of enzymes (troponin, CK) into blood |

> Earliest event: ATP ↓ → pump fails → swelling. Hallmark of irreversibility: membrane damage + nuclear changes.', '{"0": "Lysosomal rupture happens **late**, once injury is already irreversible.\n\n**Would be correct if** the question asked about the event that **digests the dead cell** after the point of no return.", "2": "Massive Ca2+ influx marks **irreversible** injury, after membranes are damaged.\n\n**Would be correct if** the question asked about the event that marks the **point of no return** in hypoxic injury.", "3": "Caspase activation by cytochrome c is the **intrinsic pathway of apoptosis**, not ischaemic swelling.\n\n**Would be correct if** the question asked how cells die after **growth factor withdrawal** or DNA damage (bcl-2 lost, cytochrome c released).", "4": "Karyorrhexis is a nuclear sign of **necrosis**, which comes later.\n\n**Would be correct if** the question asked for a **morphological hallmark of irreversible injury** seen on light microscopy."}'),
  ('PAT-0002', 'Pathology', 'Cell injury and adaptation', 'Vulnerability of cells to hypoxia', 'easy', 'BRS Pathology Ch. 1; Robbins Basic Pathology (cell injury, adaptation, cell death)', 'After cardiac arrest with 6 minutes of no circulation, a patient survives but has memory loss. Which neurons are most vulnerable to brief global hypoxia?', '["Pyramidal neurons of the hippocampus (CA1) and cerebellar Purkinje cells", "Motor neurons of the anterior horn", "Neurons of the dorsal root ganglia", "Cells of the anterior pituitary", "Schwann cells of peripheral nerves"]', 0, 0, 'Neurons tolerate only **3 to 5 minutes** of hypoxia. The most sensitive are **hippocampal CA1 pyramidal cells** (Sommer sector), **cerebellar Purkinje cells**, and pyramidal cells of **cortical layers 3, 5 and 6** (laminar necrosis). Hippocampal loss explains **memory impairment** after cardiac arrest.

## How long cells survive without oxygen
| Cell | Irreversible after |
|---|---|
| **Neurons** | **3–5 min** |
| Myocytes, hepatocytes | 1–2 h (myocyte necrosis starts at ~20–30 min) |
| Skeletal muscle | Many hours |
| Fibroblasts, fat | Longest |

Global hypoxia also causes **watershed (border zone) infarcts** between the ACA, MCA and PCA territories.

> Most vulnerable to hypoxia: hippocampus CA1, Purkinje cells, cortical layers 3, 5, 6.', '{"1": "Anterior horn cells are relatively resistant to brief global ischaemia.\n\n**Would be correct if** the question asked about neurons lost in **poliomyelitis** or ALS.", "2": "Dorsal root ganglion cells are not the classic hypoxia-sensitive group.\n\n**Would be correct if** the question asked about neurons latent with **herpes zoster** (varicella-zoster virus).", "3": "Anterior pituitary is vulnerable to ischaemia only in specific settings.\n\n**Would be correct if** the patient had **postpartum haemorrhage** with hypotension (Sheehan syndrome).", "4": "Schwann cells are peripheral glia and not affected first.\n\n**Would be correct if** the question asked about cells damaged in **Guillain-Barré syndrome** (demyelination of peripheral nerves)."}'),
  ('PAT-0003', 'Pathology', 'Cell injury and adaptation', 'Types of necrosis', 'easy', 'BRS Pathology Ch. 1; Robbins Basic Pathology (cell injury, adaptation, cell death)', 'A man dies 10 days after an ischaemic stroke in the middle cerebral artery territory. The infarct is soft and cystic. Which type of necrosis is this?', '["Coagulative necrosis", "Caseous necrosis", "Liquefactive necrosis", "Fat necrosis", "Fibrinoid necrosis"]', 2, 2, 'Ischaemia in most organs gives **coagulative necrosis**, but the **brain is the exception**: it has little structural protein and lots of lipid and enzymes, so dead tissue is digested into a **liquid**, then a **cyst**. Microglia (macrophages) clear it and **astrocytes** form the wall (gliosis).

## Types of necrosis
| Type | Typical setting | Look |
|---|---|---|
| **Coagulative** | Ischaemia of **heart, kidney, spleen** (not brain) | Outline of cells kept, nuclei lost, eosinophilic |
| **Liquefactive** | **Brain infarct**, **abscess** (bacteria + neutrophils) | Soft, liquid, pus |
| **Caseous** | **Tuberculosis**, histoplasmosis | Cheesy, amorphous pink, inside granuloma |
| **Fat** | **Acute pancreatitis**, breast trauma | Chalky white **calcium soaps** (saponification) |
| **Fibrinoid** | **Vasculitis**, **malignant hypertension** | Smudgy pink vessel wall |
| **Gangrenous** | Limb, bowel ischaemia | Dry = coagulative; wet = + infection |

> Ischaemia → coagulative, except brain → liquefactive.', '{"0": "Coagulative necrosis is typical of ischaemia in solid organs, but not the brain.\n\n**Would be correct if** the infarct were in the **heart, kidney or spleen**.", "1": "Caseous necrosis is the cheesy necrosis of granulomas.\n\n**Would be correct if** the lesion were a **tuberculous** granuloma in lung or lymph node.", "3": "Fat necrosis involves fat cells and calcium soaps.\n\n**Would be correct if** the patient had **acute pancreatitis** or a **breast injury**.", "4": "Fibrinoid necrosis affects vessel walls.\n\n**Would be correct if** the question asked about arterioles in **malignant hypertension** or **polyarteritis nodosa**."}'),
  ('PAT-0004', 'Pathology', 'Cell injury and adaptation', 'Apoptosis versus necrosis', 'moderate', 'BRS Pathology Ch. 1; Robbins Basic Pathology (cell injury, adaptation, cell death)', 'Which feature favours apoptosis rather than necrosis in a tissue section?', '["Sheets of swollen cells with a neutrophil infiltrate", "DNA fragments giving a smear on gel electrophoresis", "Release of lysosomal enzymes into the extracellular space", "Loss of membrane integrity with influx of calcium", "Single shrunken cells with condensed chromatin and no surrounding inflammation"]', 0, 4, 'Apoptosis is **programmed, energy-dependent** death of **single cells**. The cell **shrinks**, chromatin **condenses** (pyknosis) and fragments, the membrane stays **intact** and buds off **apoptotic bodies**, which neighbours eat quickly. Because contents are not spilled, there is **no inflammation**.

## Necrosis versus apoptosis
| | Necrosis | Apoptosis |
|---|---|---|
| Cells | **Groups, sheets** | **Single cells** |
| Size | **Swelling** | **Shrinkage** |
| Membrane | **Ruptures** | **Intact** (blebs, phosphatidylserine flips out) |
| Inflammation | **Yes** | **No** |
| Energy, genes | Passive | **Active** (ATP, gene expression) |
| DNA on gel | **Smear** (random) | **Ladder** (180–200 bp steps) |
| Example | Infarct | Embryo digits, endometrium, **Councilman bodies** in hepatitis |

> Apoptosis: single, shrunken, no inflammation, DNA ladder.', '{"0": "Swollen cells in sheets with neutrophils is **necrosis**.\n\n**Would be correct if** the question asked about an **infarct** 1 to 2 days old.", "1": "A smear is random DNA breakdown in **necrosis**; apoptosis gives a **ladder**.\n\n**Would be correct if** the question asked which DNA pattern is typical of **necrotic** cells.", "2": "Spilled enzymes cause inflammation and mean **necrosis**.\n\n**Would be correct if** the question asked why necrosis causes a **rise in serum enzymes** such as troponin or ALT.", "3": "Membrane rupture with calcium influx is **irreversible injury leading to necrosis**.\n\n**Would be correct if** the question asked what marks the **point of no return** in ischaemic injury."}'),
  ('PAT-0005', 'Pathology', 'Cell injury and adaptation', 'Apoptosis pathways', 'hard', 'BRS Pathology Ch. 1; Robbins Basic Pathology (cell injury, adaptation, cell death)', 'A lymphoma cell over-expresses BCL-2 because of a t(14;18) translocation. How does this protein let the cell escape death?', '["It blocks the Fas receptor on the cell surface", "It inhibits perforin from cytotoxic T cells", "It directly activates caspase-8", "It increases p53 transcription", "It keeps the mitochondrial membrane closed, preventing cytochrome c release"]', 0, 4, '**BCL-2** sits on the **outer mitochondrial membrane** and holds back **BAX and BAK**. While BCL-2 is present, the membrane stays sealed and **cytochrome c** stays inside. When survival signals are lost, BCL-2 falls, BAX/BAK form pores, cytochrome c joins **Apaf-1** to activate **caspase-9**, and the executioner **caspase-3** kills the cell. Too much BCL-2 means cells **fail to die**, which is the basis of **follicular lymphoma**.

```flow
Intrinsic: growth factor loss / DNA damage → p53 → BAX, BAK ↑, BCL-2 ↓ → cytochrome c out → Apaf-1 → caspase-9 → caspase-3 → death
Extrinsic: Fas ligand or TNF → Fas (CD95) → FADD → caspase-8 → caspase-3 → death
Cytotoxic T cell: perforin pore → granzyme B → caspases → death
```

## Key regulators
| Molecule | Effect |
|---|---|
| **BCL-2, BCL-XL** | **Anti-apoptotic** |
| **BAX, BAK, BIM** | **Pro-apoptotic** |
| **p53** | Pro-apoptotic (↑ BAX, ↓ BCL-2) |
| **Caspases** | Cysteine proteases that execute death |

> BCL-2 seals mitochondria. t(14;18) → follicular lymphoma.', '{"0": "BCL-2 does not act at the Fas receptor.\n\n**Would be correct if** the question asked about a **FAS mutation** causing autoimmune lymphoproliferative syndrome (lymphocytes cannot be deleted).", "1": "Perforin inhibition is not BCL-2''s role.\n\n**Would be correct if** the question asked about **familial haemophagocytic lymphohistiocytosis** (perforin gene defect).", "2": "Caspase-8 is the initiator of the **extrinsic** pathway, and BCL-2 is anti-apoptotic.\n\n**Would be correct if** the question asked which caspase is activated by **Fas ligand** binding.", "3": "BCL-2 does not increase p53; p53 actually lowers BCL-2.\n\n**Would be correct if** the question asked how **DNA damage** pushes a cell towards apoptosis."}'),
  ('PAT-0006', 'Pathology', 'Cell injury and adaptation', 'Fatty change', 'moderate', 'BRS Pathology Ch. 1; Robbins Basic Pathology (cell injury, adaptation, cell death)', 'A chronic alcoholic has an enlarged, yellow, greasy liver. Hepatocytes contain large clear vacuoles that push the nucleus aside. Which mechanism contributes most to this change?', '["Increased NADH from alcohol metabolism, which favours fatty acid synthesis and blocks fatty acid oxidation", "Excess glycogen storage due to enzyme deficiency", "Deposition of amyloid between hepatocytes", "Accumulation of haemosiderin in Kupffer cells", "Copper deposition in hepatocytes"]', 0, 0, '**Fatty change (steatosis)** is the accumulation of **triglyceride** in parenchymal cells (liver most often, also heart and kidney). In alcohol: metabolism by alcohol and aldehyde dehydrogenases makes excess **NADH**. A high NADH/NAD+ ratio **blocks fatty acid oxidation**, pushes **glycerol-3-phosphate** synthesis and favours triglyceride formation. Alcohol also impairs **apoprotein** synthesis and lipoprotein export.

## Causes of fatty liver
| Mechanism | Example |
|---|---|
| More fatty acids delivered | Starvation, diabetes, obesity, steroids |
| Less oxidation, more synthesis | **Alcohol** (NADH ↑) |
| Less apoprotein made | **Kwashiorkor** (protein lack), **CCl4** (ribosomes detach) |
| Impaired export | Hypoxia |

Fatty change is **reversible** if the cause stops. Stains for fat: **Oil red O, Sudan black** on frozen sections (routine processing dissolves fat, leaving clear spaces).

> Alcohol: NADH ↑ → fat made, not burned → steatosis (reversible).', '{"1": "Glycogen gives pale cytoplasm but is not alcohol''s effect.\n\n**Would be correct if** the patient had **von Gierke disease** (glucose-6-phosphatase deficiency).", "2": "Amyloid is extracellular pink protein, not intracellular fat vacuoles.\n\n**Would be correct if** the patient had **chronic inflammation** with secondary (AA) amyloidosis.", "3": "Haemosiderin is brown pigment that stains with Prussian blue.\n\n**Would be correct if** the patient had **haemochromatosis** or many transfusions.", "4": "Copper accumulation causes liver damage in a different disease.\n\n**Would be correct if** the patient were young with **Kayser-Fleischer rings** (Wilson disease)."}'),
  ('PAT-0007', 'Pathology', 'Cell injury and adaptation', 'Pathologic calcification', 'moderate', 'BRS Pathology Ch. 1; Robbins Basic Pathology (cell injury, adaptation, cell death)', 'A 70-year-old man has a stiff aortic valve with nodular calcium deposits. His serum calcium and phosphate are normal. Which type of calcification is this?', '["Metastatic calcification", "Dystrophic calcification", "Psammoma body formation", "Ossification", "Calciphylaxis from renal failure"]', 1, 1, '**Dystrophic calcification** is calcium deposited in **damaged or dead tissue** while **serum calcium is normal**. Examples: **atherosclerotic plaques**, **aged or damaged heart valves** (calcific aortic stenosis), **caseous TB**, fat necrosis, dead parasites, and **psammoma bodies**.

**Metastatic calcification** occurs in **normal tissue** when serum calcium (or phosphate) is **high**: hyperparathyroidism, renal failure, vitamin D excess, bone destruction by tumour, milk-alkali syndrome, sarcoidosis.

## Compare
| | Dystrophic | Metastatic |
|---|---|---|
| Tissue | **Damaged, necrotic** | **Normal** |
| Serum Ca | **Normal** | **High** (or high phosphate) |
| Sites | Plaques, valves, TB, tumours | **Lung (alveolar walls), kidney, gastric mucosa, vessels** (alkaline sites) |

Psammoma bodies (laminated calcium): **papillary thyroid carcinoma, serous ovarian tumours, meningioma, mesothelioma**.

> Normal serum Ca + damaged tissue = dystrophic.', '{"0": "Metastatic calcification needs **raised serum calcium or phosphate**.\n\n**Would be correct if** the patient had **primary hyperparathyroidism** or chronic renal failure with calcium in lung and gastric mucosa.", "2": "Psammoma bodies are laminated microscopic calcifications in certain tumours.\n\n**Would be correct if** the lesion were a **papillary thyroid carcinoma** or meningioma.", "3": "Ossification is true bone formation (with marrow), not simple calcium salts.\n\n**Would be correct if** the question asked about **myositis ossificans** after muscle trauma.", "4": "Calciphylaxis is vascular calcification with skin necrosis in renal failure.\n\n**Would be correct if** the patient were on **long-term dialysis** with painful necrotic skin ulcers."}'),
  ('PAT-0008', 'Pathology', 'Cell injury and adaptation', 'Cellular adaptations', 'easy', 'BRS Pathology Ch. 1; Robbins Basic Pathology (cell injury, adaptation, cell death)', 'A long-term smoker''s bronchial biopsy shows the normal ciliated columnar epithelium replaced by stratified squamous epithelium. What is this change called, and what is its significance?', '["Hyperplasia; it is always permanent", "Metaplasia; it is reversible but may progress to dysplasia and carcinoma", "Dysplasia; it is invasive cancer", "Hypertrophy; it improves mucus clearance", "Atrophy; it is caused by loss of nerve supply"]', 1, 1, '**Metaplasia** is **replacement of one adult cell type by another** better able to withstand stress. Squamous cells resist smoke better, but lose cilia and mucus, so clearance falls. It is **reversible** if the stimulus stops, but persistent irritation can lead to **dysplasia** then **squamous cell carcinoma**.

## Cell adaptations
| Change | Meaning | Example |
|---|---|---|
| **Hypertrophy** | ↑ cell **size** | Heart in hypertension, uterus in pregnancy |
| **Hyperplasia** | ↑ cell **number** | Endometrium (oestrogen), BPH |
| **Atrophy** | ↓ size/number | Denervation, disuse, ageing brain |
| **Metaplasia** | One adult type → another | **Smoker''s bronchus**, **Barrett oesophagus** (squamous → columnar), bladder in schistosomiasis |
| **Dysplasia** | Disordered growth, atypia | Cervix CIN; pre-cancer |

```flow
Chronic irritation → metaplasia (reversible) → dysplasia → carcinoma in situ → invasive carcinoma
```

> Metaplasia: reversible swap of cell type; can lead to cancer.', '{"0": "Hyperplasia is more cells of the same type, and it is often reversible.\n\n**Would be correct if** the biopsy showed **more** ciliated columnar cells and goblet cells (as in chronic bronchitis glands).", "2": "Dysplasia shows atypia and disordered maturation; invasive cancer breaks the basement membrane.\n\n**Would be correct if** the biopsy showed **pleomorphic, hyperchromatic** cells with loss of polarity.", "3": "Hypertrophy is bigger cells; and squamous cells reduce, not improve, clearance.\n\n**Would be correct if** the question asked about the **left ventricle** in long-standing hypertension.", "4": "Atrophy is shrinkage, not a change in cell type.\n\n**Would be correct if** the question asked about **muscle** after a nerve injury."}'),
  ('PAT-0009', 'Pathology', 'Cell injury and adaptation', 'Intracellular pigments', 'moderate', 'BRS Pathology Ch. 1; Robbins Basic Pathology (cell injury, adaptation, cell death)', 'An elderly man''s heart at autopsy is small and brown. Microscopy shows yellow-brown granules around the nuclei of myocytes. The granules do not stain with Prussian blue. What are they?', '["Lipofuscin, a wear-and-tear pigment from lipid peroxidation", "Haemosiderin from iron overload", "Melanin from melanocytes", "Bilirubin from haemolysis", "Anthracotic carbon pigment"]', 0, 0, '**Lipofuscin** is the **wear-and-tear pigment**: indigestible remnants of **lipid peroxidation** of membranes inside lysosomes. It is **yellow-brown, perinuclear**, increases with **age and atrophy**, and is **harmless** in itself. A small, brown, atrophic heart is **brown atrophy**.

## Pigments
| Pigment | Colour / stain | Where |
|---|---|---|
| **Lipofuscin** | Yellow-brown, **Prussian blue negative** | Heart, liver, neurons in ageing |
| **Haemosiderin** | Golden-brown, **Prussian blue positive** | Bruises, iron overload, heart failure cells |
| **Melanin** | Brown-black, **Fontana-Masson** | Skin, melanoma |
| **Bilirubin** | Yellow-green | Jaundice, cholestasis |
| **Carbon** | Black | Lungs, hilar nodes (anthracosis) |

> Brown, perinuclear, Prussian blue negative, elderly = lipofuscin.', '{"1": "Haemosiderin would stain **blue** with Prussian blue.\n\n**Would be correct if** the granules were **Prussian blue positive**, as in haemochromatosis or haemosiderosis.", "2": "Melanin is made by melanocytes, not myocytes.\n\n**Would be correct if** the brown pigment were in a **skin lesion** or the substantia nigra.", "3": "Bilirubin stains tissues yellow-green diffusely in jaundice.\n\n**Would be correct if** the patient had **obstructive jaundice** and the liver showed bile plugs.", "4": "Carbon pigment is black and in the lung.\n\n**Would be correct if** the specimen were **lung or hilar lymph nodes** of a city dweller or smoker."}'),
  ('PAT-0010', 'Pathology', 'Cell injury and adaptation', 'Free radical injury', 'moderate', 'BRS Pathology Ch. 1; Robbins Basic Pathology (cell injury, adaptation, cell death)', 'A man who took an overdose of paracetamol develops liver failure. Which mechanism best explains hepatocyte injury?', '["Direct inhibition of the Na+-K+ pump by the parent drug", "A toxic metabolite (NAPQI) made by cytochrome P450 depletes glutathione and damages proteins and membranes", "Immune complexes deposited in the portal tracts", "Copper accumulation in hepatocytes", "Iron deposition causing fibrosis"]', 1, 1, 'Paracetamol is normally conjugated (glucuronide, sulphate). In overdose, more goes through **cytochrome P450 (CYP2E1)** to **NAPQI**, a reactive metabolite. NAPQI is detoxified by **glutathione**; once glutathione is used up, NAPQI binds proteins and causes **oxidative (free radical) injury**, with **centrilobular (zone 3) necrosis**. **N-acetylcysteine** restores glutathione.

## Free radicals
| Topic | Facts |
|---|---|
| Sources | Normal respiration, **radiation**, drugs (paracetamol, CCl4), **reperfusion**, neutrophils |
| Damage | **Lipid peroxidation** of membranes, protein cross-linking, DNA breaks |
| Defence | **Superoxide dismutase**, **catalase**, **glutathione peroxidase**; vitamins **A, C, E**, selenium |

**CCl4** works the same way: P450 → CCl3· free radical → lipid peroxidation → fatty change and necrosis.

> Paracetamol: NAPQI + glutathione gone → zone 3 necrosis. Antidote NAC.', '{"0": "Paracetamol does not directly poison the sodium pump.\n\n**Would be correct if** the question asked about **digoxin** toxicity.", "2": "Immune complex injury is not the mechanism of paracetamol overdose.\n\n**Would be correct if** the question asked about liver disease in **hepatitis B** with polyarteritis or vasculitis.", "3": "Copper accumulation is a genetic disease.\n\n**Would be correct if** the patient had **Wilson disease** (ATP7B mutation).", "4": "Iron overload damages the liver slowly, causing cirrhosis.\n\n**Would be correct if** the patient had **hereditary haemochromatosis** (HFE mutation)."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0011', 'Pathology', 'Inflammation and repair', 'Acute inflammation: vascular changes', 'easy', 'BRS Pathology Ch. 2; Robbins Basic Pathology (inflammation and repair)', 'Seconds after a bee sting, the skin becomes red and swollen. Which mediator, released from mast cells, is mainly responsible for the immediate increase in vascular permeability?', '["Histamine", "Interleukin-1", "Leukotriene B4", "Bradykinin made in the liver", "Interferon-gamma"]', 0, 0, '**Histamine** is **preformed** in mast cell granules and released within seconds (IgE, trauma, cold, C3a/C5a). It acts on **H1 receptors** to **dilate arterioles** and **contract endothelial cells of postcapillary venules**, opening gaps. This is the **immediate transient response**.

## Vascular events in acute inflammation
```flow
Brief arteriolar constriction → arteriolar dilation (rubor, calor)
→ ↑ permeability of venules (histamine, bradykinin, LTC4/D4/E4) → exudate (tumor)
→ slowing of flow (stasis) → leukocytes marginate
```

## Main mediators
| Mediator | Main actions |
|---|---|
| **Histamine, serotonin** | Vasodilation, **↑ permeability** (immediate) |
| **Bradykinin** | ↑ permeability, **pain** |
| **PGE2, PGI2** | Vasodilation, **pain, fever** |
| **LTC4, D4, E4** | Vasoconstriction, bronchospasm, ↑ permeability |
| **LTB4, C5a, IL-8** | **Neutrophil chemotaxis** |
| **IL-1, TNF, IL-6** | Fever, acute-phase proteins, endothelial activation |

> Immediate permeability: histamine (preformed in mast cells).', '{"1": "IL-1 acts over hours, causing fever and endothelial activation.\n\n**Would be correct if** the question asked which cytokine causes **fever** and acute-phase response.", "2": "LTB4 mainly attracts neutrophils.\n\n**Would be correct if** the question asked about the main lipid **chemotactic** agent for neutrophils.", "3": "Bradykinin increases permeability and pain but is made from kininogen in plasma, not released from mast cells.\n\n**Would be correct if** the patient had **hereditary angioedema** (C1 inhibitor deficiency) or ACE-inhibitor angioedema.", "4": "Interferon-gamma activates macrophages in chronic inflammation.\n\n**Would be correct if** the question asked about **granuloma** formation in tuberculosis."}'),
  ('PAT-0012', 'Pathology', 'Inflammation and repair', 'Leukocyte recruitment', 'moderate', 'BRS Pathology Ch. 2; Robbins Basic Pathology (inflammation and repair)', 'A child has recurrent skin infections without pus, delayed separation of the umbilical cord and very high blood neutrophil counts. Which step of neutrophil recruitment is defective?', '["Rolling, due to lack of sialyl-Lewis X", "Phagolysosome formation, due to a LYST mutation", "Respiratory burst, due to NADPH oxidase deficiency", "Firm adhesion, due to lack of integrin CD18 (LFA-1, Mac-1)", "Chemotaxis towards C5a"]', 3, 3, 'This is **leukocyte adhesion deficiency type 1 (LAD-1)**: no **β2 integrin (CD18)**. Neutrophils roll but cannot **stick firmly** to ICAM-1 on endothelium, so they cannot leave vessels. Result: **neutrophilia**, infections **without pus**, **delayed cord separation** (> 30 days), poor wound healing.

## Steps of neutrophil recruitment
| Step | Molecules | Defect |
|---|---|---|
| **Margination, rolling** | **Selectins** (E-, P-, L-) bind **sialyl-Lewis X** | **LAD-2** (no sialyl-Lewis X) |
| **Firm adhesion** | **Integrins** (LFA-1, Mac-1 = CD11/**CD18**) bind **ICAM-1**, VCAM | **LAD-1** |
| **Transmigration** (diapedesis) | **PECAM-1 (CD31)** | |
| **Chemotaxis** | C5a, **LTB4, IL-8**, bacterial peptides | |
| **Phagocytosis, killing** | Opsonins (IgG, C3b), **NADPH oxidase**, myeloperoxidase | **CGD**, Chédiak-Higashi |

> LAD-1: no CD18 → no firm adhesion → neutrophilia, no pus, late cord separation.', '{"0": "Absent sialyl-Lewis X affects rolling: that is **LAD-2**, which also causes the Bombay blood group and intellectual disability.\n\n**Would be correct if** the child also had the **Bombay phenotype** (no H antigen).", "1": "LYST mutation is **Chédiak-Higashi syndrome**: giant granules, albinism, neuropathy.\n\n**Would be correct if** the child had **partial albinism**, giant granules in neutrophils and recurrent pyogenic infections.", "2": "NADPH oxidase deficiency is **chronic granulomatous disease**.\n\n**Would be correct if** the child had infections with **catalase-positive** organisms (Staph aureus, Aspergillus) and an abnormal **nitroblue tetrazolium** or DHR test.", "4": "Chemotaxis defects exist but do not fit the classic triad of no pus, neutrophilia and late cord separation.\n\n**Would be correct if** the question asked about neutrophils that cannot move towards **bacterial products**, as in some cases of diabetes or Job syndrome."}'),
  ('PAT-0013', 'Pathology', 'Inflammation and repair', 'Microbial killing', 'moderate', 'BRS Pathology Ch. 2; Robbins Basic Pathology (inflammation and repair)', 'A boy has recurrent abscesses with Staphylococcus aureus and Aspergillus. The dihydrorhodamine (DHR) test is abnormal. Which enzyme is deficient?', '["Myeloperoxidase", "Superoxide dismutase", "Glucose-6-phosphatase", "Lysozyme", "NADPH oxidase"]', 0, 4, '**Chronic granulomatous disease (CGD)**: **NADPH oxidase** is absent (often X-linked, gp91phox), so there is **no respiratory burst**: no superoxide → no H2O2 → no HOCl.

**Catalase-positive** organisms (**Staph aureus, Aspergillus, Serratia, Nocardia, Burkholderia cepacia**) break down the little H2O2 they make, so the phagocyte cannot borrow it. Catalase-negative organisms (strep) supply H2O2 that the cell can use.

```flow
O2 → NADPH oxidase → superoxide (O2−) [respiratory burst]
O2− → superoxide dismutase → H2O2
H2O2 + Cl− → myeloperoxidase → HOCl (bleach) → kills bacteria
```

**Tests**: **DHR flow cytometry** (modern) or **nitroblue tetrazolium** (stays yellow; normal turns blue).

## Compare
| Deficiency | Effect |
|---|---|
| **NADPH oxidase** | **CGD**, catalase-positive infections |
| **Myeloperoxidase** | Usually **mild**, Candida infections |

> CGD: no NADPH oxidase → catalase-positive organisms; DHR/NBT abnormal.', '{"0": "Myeloperoxidase deficiency is usually mild, and the **respiratory burst is intact** (NBT test normal; note that DHR can read falsely low in MPO deficiency).\n\n**Would be correct if** the patient were usually well but had recurrent **Candida** infections.", "1": "Superoxide dismutase protects cells; its loss is not the cause of CGD.\n\n**Would be correct if** the question asked about mutant **SOD1** in some familial cases of **ALS**.", "2": "Glucose-6-phosphatase deficiency is a glycogen storage disease.\n\n**Would be correct if** the child had **hypoglycaemia**, lactic acidosis and a large liver (von Gierke).", "3": "Lysozyme is an oxygen-independent antibacterial protein, and its absence is not a recognised syndrome.\n\n**Would be correct if** the question asked about an enzyme in **tears and saliva** that breaks bacterial peptidoglycan."}'),
  ('PAT-0014', 'Pathology', 'Inflammation and repair', 'Chronic and granulomatous inflammation', 'moderate', 'BRS Pathology Ch. 2; Robbins Basic Pathology (inflammation and repair)', 'A lymph node biopsy shows collections of epithelioid macrophages and multinucleated giant cells with central caseation. Which cytokine from CD4 T helper cells is essential for forming this lesion?', '["Interleukin-4", "Interleukin-5", "Interferon-gamma", "Interleukin-10", "Histamine"]', 2, 2, 'A **granuloma** is a collection of **activated macrophages (epithelioid cells)**, often with **giant cells** and a rim of lymphocytes. It forms when a stimulus cannot be cleared.

```flow
Macrophage presents antigen → IL-12 → CD4 Th1 cell
Th1 → interferon-gamma → activates macrophages → epithelioid cells, giant cells
Macrophage → TNF → keeps granuloma intact (anti-TNF drugs reactivate TB)
```

## Granulomas
| Type | Examples |
|---|---|
| **Caseating** | **Tuberculosis**, histoplasmosis |
| **Non-caseating** | **Sarcoidosis**, **Crohn disease**, berylliosis, cat-scratch (stellate), foreign body, leprosy (tuberculoid) |

Giant cells: **Langhans** (horseshoe nuclei, TB), **foreign body** (scattered nuclei), Touton (xanthomas), Reed-Sternberg is not a giant cell of inflammation.

> Granuloma: Th1 → IFN-γ → macrophages; TNF keeps it walled off.', '{"0": "IL-4 drives **Th2** responses and IgE.\n\n**Would be correct if** the question asked about **allergic** (type I) reactions and IgE class switching.", "1": "IL-5 recruits and activates **eosinophils**.\n\n**Would be correct if** the question asked about eosinophils in **asthma** or helminth infection.", "3": "IL-10 is anti-inflammatory and suppresses Th1.\n\n**Would be correct if** the question asked about a cytokine made by **regulatory T cells** to dampen inflammation.", "4": "Histamine is a mast cell mediator in acute inflammation.\n\n**Would be correct if** the question asked about the **immediate** wheal of an insect sting."}'),
  ('PAT-0015', 'Pathology', 'Inflammation and repair', 'Morphologic patterns of inflammation', 'easy', 'BRS Pathology Ch. 2; Robbins Basic Pathology (inflammation and repair)', 'A child with diphtheria has a grey membrane on the pharynx that bleeds when removed. Which pattern of inflammation is this?', '["Serous inflammation", "Fibrinous inflammation of a body cavity", "Pseudomembranous inflammation", "Suppurative (purulent) inflammation", "Granulomatous inflammation"]', 2, 2, 'A **pseudomembrane** forms when a toxin kills surface epithelium and a mixture of **necrotic cells, fibrin and neutrophils** sticks to the mucosa. Removing it tears the raw surface, so it **bleeds**. Classic examples: **diphtheria** (pharynx) and **Clostridioides difficile** (pseudomembranous colitis).

## Patterns
| Pattern | Exudate | Example |
|---|---|---|
| **Serous** | Thin protein-poor fluid | **Blister** of burn, effusion |
| **Fibrinous** | Fibrin in a cavity | **Pericarditis** ("bread and butter") in uraemia, rheumatic fever, after MI |
| **Suppurative** | **Pus** (neutrophils, liquefied tissue) | Abscess, acute appendicitis (Staph aureus) |
| **Pseudomembranous** | Necrotic membrane on mucosa | **Diphtheria, C. difficile** |
| **Ulcer** | Loss of surface epithelium | Peptic ulcer |
| **Granulomatous** | Epithelioid macrophages | TB, sarcoidosis |

> Diphtheria, C. difficile → pseudomembrane.', '{"0": "Serous inflammation is thin watery fluid, as in a blister.\n\n**Would be correct if** the lesion were a **burn blister** or a viral skin vesicle.", "1": "Fibrinous inflammation coats body cavities.\n\n**Would be correct if** the patient had a **pericardial friction rub** after an MI or in uraemia.", "3": "Suppurative inflammation forms pus and abscesses.\n\n**Would be correct if** the child had a **Staphylococcus aureus abscess** or acute appendicitis.", "4": "Granulomas are macrophage collections in chronic inflammation.\n\n**Would be correct if** the lesion were **tuberculous** or sarcoid."}'),
  ('PAT-0016', 'Pathology', 'Inflammation and repair', 'Systemic effects of inflammation', 'moderate', 'BRS Pathology Ch. 2; Robbins Basic Pathology (inflammation and repair)', 'A patient with pneumonia has fever, raised CRP and high ESR. Which cytokine mainly drives the liver to make acute-phase proteins such as CRP and fibrinogen?', '["Interleukin-2", "Interleukin-4", "Interleukin-12", "Interleukin-6", "Transforming growth factor-beta"]', 3, 3, '**IL-6** (with IL-1 and TNF) stimulates **hepatocytes** to make **acute-phase proteins**: **CRP**, **fibrinogen**, **serum amyloid A**, **hepcidin**, ferritin. **Fibrinogen** makes red cells stack (**rouleaux**), so the **ESR rises**.

## Systemic effects
| Effect | Driven by |
|---|---|
| **Fever** | **IL-1, TNF** → **PGE2** in hypothalamus (aspirin, paracetamol block) |
| **Acute-phase proteins** | **IL-6** |
| **Leukocytosis** | IL-1, TNF → marrow release; left shift (band cells) |
| **Anaemia of chronic disease** | **Hepcidin** (IL-6) traps iron |
| **Sepsis, shock** | **TNF** |
| **Cachexia** | **TNF** |

Proteins that **fall**: albumin, transferrin (negative acute-phase).

> IL-6 → liver → CRP, fibrinogen, hepcidin.', '{"0": "IL-2 makes T cells proliferate.\n\n**Would be correct if** the question asked about the cytokine blocked by **ciclosporin and tacrolimus** (calcineurin inhibitors).", "1": "IL-4 drives Th2 and IgE.\n\n**Would be correct if** the question asked about **class switching to IgE** in allergy.", "2": "IL-12 from macrophages drives Th1 differentiation.\n\n**Would be correct if** the question asked which cytokine **induces Th1 cells** before granuloma formation.", "4": "TGF-β promotes fibrosis and is anti-inflammatory.\n\n**Would be correct if** the question asked about **scar formation** and collagen synthesis in repair."}'),
  ('PAT-0017', 'Pathology', 'Inflammation and repair', 'Arachidonic acid metabolites', 'moderate', 'BRS Pathology Ch. 2; Robbins Basic Pathology (inflammation and repair)', 'A patient with asthma develops severe bronchospasm and nasal polyps after taking aspirin. What is the mechanism?', '["Aspirin directly stimulates histamine release by IgE", "Aspirin blocks phospholipase A2", "Aspirin increases prostacyclin, which constricts bronchi", "Blocking cyclooxygenase shifts arachidonic acid to the lipoxygenase pathway, increasing cysteinyl leukotrienes", "Aspirin causes complement activation"]', 3, 3, '**Aspirin-exacerbated respiratory disease** (Samter triad: **asthma, nasal polyps, aspirin sensitivity**). Aspirin irreversibly blocks **COX**, so more arachidonic acid goes down the **5-lipoxygenase** path, giving more **LTC4, LTD4, LTE4** (bronchoconstriction, mucus). Less **PGE2** (which normally restrains leukotriene production).

```flow
Membrane phospholipid → phospholipase A2 (blocked by steroids) → arachidonic acid
Arachidonic acid → COX-1/2 (blocked by NSAIDs) → PGH2 → PGE2, PGI2, TXA2
Arachidonic acid → 5-lipoxygenase (blocked by zileuton) → LTB4 (chemotaxis), LTC4/D4/E4 (bronchospasm)
```

## Products
| Product | Action |
|---|---|
| **PGI2** | Vasodilation, **inhibits platelets** |
| **TXA2** | Vasoconstriction, **aggregates platelets** |
| **PGE2** | Fever, pain, vasodilation |
| **LTB4** | Neutrophil chemotaxis |
| **LTC4/D4/E4** | **Bronchospasm**, permeability (montelukast blocks receptor) |

> Aspirin + asthma → leukotriene shunt → bronchospasm.', '{"0": "This is not an IgE-mediated allergy; it is a pharmacological shunt.\n\n**Would be correct if** the patient had true **penicillin anaphylaxis** with specific IgE.", "1": "Phospholipase A2 is blocked by **corticosteroids**, not aspirin.\n\n**Would be correct if** the question asked how **glucocorticoids** reduce both prostaglandins and leukotrienes.", "2": "Prostacyclin relaxes smooth muscle and is reduced, not increased, by aspirin.\n\n**Would be correct if** the question asked about a mediator that **inhibits platelet aggregation** and dilates vessels.", "4": "Aspirin does not activate complement.\n\n**Would be correct if** the question asked about angioedema from **C1 inhibitor deficiency**."}'),
  ('PAT-0018', 'Pathology', 'Inflammation and repair', 'Tissue repair', 'moderate', 'BRS Pathology Ch. 2; Robbins Basic Pathology (inflammation and repair)', 'A surgical wound is examined 5 days after closure. Which tissue fills the wound, and what is its typical appearance?', '["Dense type I collagen scar with few cells", "Caseating granulomas", "Granulation tissue: new capillaries, fibroblasts and loose matrix with inflammatory cells", "Fibrinoid necrosis of small vessels", "Hyaline cartilage"]', 2, 2, '**Granulation tissue** is the hallmark of healing, seen from about **day 3 to 5**: **new capillaries** (angiogenesis, driven by **VEGF**), proliferating **fibroblasts**, loose **type III collagen**, and macrophages. It looks red, granular and bleeds easily.

## Wound healing timeline (primary intention)
| Time | Event |
|---|---|
| 24 h | Clot, **neutrophils** at margins |
| 24–48 h | Epithelium covers surface |
| **Day 3** | **Macrophages** replace neutrophils, granulation tissue starts |
| **Day 5** | Granulation tissue fills the wound, collagen bridges it |
| Week 2 | Collagen builds, blanching |
| 1 month+ | **Type III → type I** collagen, scar remodels; tensile strength reaches ~**70–80%** at 3 months |

**Growth factors**: VEGF (vessels), **TGF-β** (fibrosis), PDGF, FGF. **Vitamin C** (hydroxylates proline, lysine) and **zinc** (collagenases) are needed.

> Day 3–5: granulation tissue (vessels + fibroblasts + type III collagen).', '{"0": "A dense, acellular type I collagen scar takes weeks to months.\n\n**Would be correct if** the wound were examined **2 to 3 months** after surgery.", "1": "Caseating granulomas mean tuberculosis, not normal healing.\n\n**Would be correct if** the wound were infected with **Mycobacterium tuberculosis**.", "3": "Fibrinoid necrosis is vessel wall damage in vasculitis or malignant hypertension.\n\n**Would be correct if** the biopsy were from a patient with **malignant hypertension**.", "4": "Cartilage does not fill skin wounds.\n\n**Would be correct if** the question asked about tissue forming in a **fracture callus** (soft callus) early in healing."}'),
  ('PAT-0019', 'Pathology', 'Inflammation and repair', 'Abnormal repair', 'moderate', 'BRS Pathology Ch. 2; Robbins Basic Pathology (inflammation and repair)', 'A young woman develops a raised scar that spreads beyond the edges of her ear-piercing wound and keeps growing. What is it, and which collagen is in excess?', '["Hypertrophic scar; type II collagen within the wound", "Contracture; excess elastin", "Dehiscence; lack of collagen", "Keloid; excess disorganised type I and III collagen extending beyond the wound", "Exuberant granulation tissue (proud flesh)"]', 3, 3, 'A **keloid** is excess collagen (**types I and III**) laid down in thick, disorganised bundles that grow **beyond the original wound borders**. Common in people with **darker skin**, on the **earlobes**, chest, shoulders; it often **recurs** after excision.

## Abnormal healing
| Problem | Feature |
|---|---|
| **Keloid** | **Beyond** wound edge, does not regress, recurs |
| **Hypertrophic scar** | Raised but **within** wound edge, may regress |
| **Proud flesh** | Too much **granulation tissue**, blocks epithelialisation |
| **Contracture** | Myofibroblasts pull scar tight (burns, palms) |
| **Dehiscence** | Wound opens (infection, steroids, poor nutrition, raised pressure) |

## Factors that delay healing
**Infection** (most common), **diabetes**, poor blood supply, **steroids**, **vitamin C or zinc deficiency**, foreign bodies, movement.

> Keloid: beyond the wound, I and III collagen, recurs.', '{"0": "Hypertrophic scars stay inside the wound, and type II collagen is cartilage collagen.\n\n**Would be correct if** the scar were raised but **confined to the wound** and slowly flattening.", "1": "Contracture is scar shortening by myofibroblasts, not elastin excess.\n\n**Would be correct if** the patient had a **burn across a joint** that later limited movement.", "2": "Dehiscence is wound breakdown, the opposite problem.\n\n**Would be correct if** an abdominal wound **opened** on day 7 after surgery with coughing and infection.", "4": "Proud flesh is excess granulation tissue, not a scar.\n\n**Would be correct if** the wound had **red, bleeding** tissue rising above the surface that stopped skin from covering it."}'),
  ('PAT-0020', 'Pathology', 'Inflammation and repair', 'Amyloidosis', 'hard', 'BRS Pathology Ch. 2; Robbins Basic Pathology (inflammation and repair)', 'A man with longstanding rheumatoid arthritis develops nephrotic syndrome. Kidney biopsy shows pink amorphous material that gives apple-green birefringence under polarised light after Congo red staining. What is the protein?', '["AL amyloid from immunoglobulin light chains", "Transthyretin", "β2-microglobulin", "Amyloid β (Aβ)", "Amyloid A (AA), derived from serum amyloid A, an acute-phase protein"]', 0, 4, '**Amyloid** is misfolded protein in **β-pleated sheets**. With **Congo red** it shows **apple-green birefringence** under polarised light. In **chronic inflammation** (rheumatoid arthritis, TB, bronchiectasis, osteomyelitis, **familial Mediterranean fever**), the liver makes lots of **serum amyloid A** (IL-6), which deposits as **AA amyloid**. The **kidney** is most often affected → **nephrotic syndrome**.

## Types of amyloid
| Protein | Setting |
|---|---|
| **AL** (light chain) | **Multiple myeloma**, plasma cell dyscrasia (primary) |
| **AA** | **Chronic inflammation** (secondary) |
| **ATTR** (transthyretin) | Senile cardiac (wild type); familial neuropathy (mutant) |
| **Aβ2-microglobulin** | **Long-term dialysis** (carpal tunnel) |
| **Aβ** | **Alzheimer disease** plaques, amyloid angiopathy |
| **Calcitonin** | **Medullary thyroid carcinoma** |
| **Amylin (IAPP)** | Islets in **type 2 diabetes** |
| **ANP** | Isolated atrial amyloid |

> Chronic inflammation → AA amyloid → kidney → nephrotic.', '{"0": "AL amyloid comes from plasma cell disorders.\n\n**Would be correct if** the patient had **multiple myeloma** with Bence Jones proteinuria and macroglossia.", "1": "Transthyretin amyloid affects the heart in the elderly and nerves in familial cases.\n\n**Would be correct if** an **elderly man** had restrictive cardiomyopathy without inflammation.", "2": "β2-microglobulin amyloid occurs in long-term dialysis.\n\n**Would be correct if** the patient had been on **haemodialysis for many years** with carpal tunnel syndrome.", "3": "Aβ forms plaques in the brain.\n\n**Would be correct if** the patient had **Alzheimer disease** or lobar haemorrhages from amyloid angiopathy."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0001' AND 'PAT-0020';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 20) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 20);
