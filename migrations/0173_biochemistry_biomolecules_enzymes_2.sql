-- PGET Paper I and FCPS Part 1: Biochemistry, Biomolecules, 20 questions (BCH-0141 to BCH-0160).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0141', 'Biochemistry', 'Biomolecules', 'Collagen', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 4-year-old boy has had five fractures after minor falls. He has blue sclerae and loose joints, and his father has early hearing loss and similar sclerae. Genetic testing shows a substitution of glycine in the triple-helical domain of COL1A1. Why does replacing glycine disrupt collagen?', '["Glycine is required for hydroxylation by vitamin C", "Glycine is the only amino acid small enough to fit every third position in the centre of the triple helix", "Glycine forms the disulfide bonds between procollagen chains", "Glycine is the site of glycosylation in collagen", "Glycine is the residue cross-linked by lysyl oxidase"]', 1, 1, 'Collagen chains have the repeating sequence **Gly-X-Y** (X often proline, Y often hydroxyproline). In the triple helix, every third residue faces the **crowded centre**, where only **glycine** (side chain = H) fits. A bulkier amino acid kinks the helix, and because one abnormal chain spoils the whole trimer, the effect is **dominant negative**.

## Osteogenesis imperfecta
| Feature | |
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

> Glycine every third residue; substitutions break the triple helix in OI.', '{"0": "Hydroxylation by prolyl and lysyl hydroxylase needs vitamin C and targets proline and lysine, not glycine.\n\n**Would be correct if** the question asked why **vitamin C deficiency** weakens collagen.", "2": "Disulfide bonds in procollagen form between **cysteine** residues in the C-terminal propeptides.\n\n**Would be correct if** the question asked which residues **align procollagen chains** before helix formation.", "3": "Glycosylation occurs on **hydroxylysine**, not glycine.\n\n**Would be correct if** the question asked which residue receives **galactose and glucose** in collagen.", "4": "Lysyl oxidase acts on lysine and hydroxylysine, not glycine.\n\n**Would be correct if** the question asked which enzyme, deficient in **Menkes disease**, forms collagen cross-links."}'),
  ('BCH-0142', 'Biochemistry', 'Biomolecules', 'Collagen', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 20-year-old woman has very stretchy, velvety skin that bruises easily and heals with thin, wide ''cigarette-paper'' scars. Her joints dislocate often. Which group of molecules is most likely defective?', '["Fibrillin-1", "Elastin", "Collagen (commonly type V) or collagen-processing enzymes", "Dystrophin", "Type IV collagen in basement membranes"]', 2, 2, '**Ehlers-Danlos syndrome (EDS)**: a group of disorders of **collagen synthesis or processing**. The **classical** form usually involves **type V collagen** (COL5A1/2); the **vascular** form involves **type III** collagen.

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
| | **EDS** | **Marfan** |
|---|---|---|
| Defect | Collagen | **Fibrillin-1** |
| Skin | **Hyperextensible, fragile** | Striae |
| Joints | **Hypermobile** | Hypermobile |
| Build | Normal | **Tall, long limbs** |
| Eye | — | Lens up and out |

> Stretchy fragile skin + hypermobile joints + poor scars = Ehlers-Danlos (collagen).', '{"0": "Fibrillin-1 defects cause Marfan syndrome: tall stature, lens dislocation and aortic root dilatation, not velvety hyperextensible skin.\n\n**Would be correct if** she were **tall with long fingers**, an **upwardly dislocated lens** and a dilated aortic root.", "1": "Elastin defects cause cutis laxa (loose, sagging skin that does not spring back) and supravalvular aortic stenosis.\n\n**Would be correct if** her skin were **loose and sagging** rather than stretchy, or the question asked about **Williams syndrome**.", "3": "Dystrophin defects cause Duchenne and Becker muscular dystrophy.\n\n**Would be correct if** a boy had **progressive proximal weakness and calf pseudohypertrophy**.", "4": "Type IV collagen defects cause Alport syndrome: haematuria, deafness and eye changes.\n\n**Would be correct if** a young man had **haematuria, sensorineural deafness and anterior lenticonus**."}'),
  ('BCH-0143', 'Biochemistry', 'Biomolecules', 'Protein folding', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 60-year-old man has rapidly progressive dementia over 4 months with myoclonic jerks. EEG shows periodic sharp wave complexes, and CSF 14-3-3 protein is positive. Brain biopsy would show spongiform change. What is the molecular basis of this disease?', '["A viral nucleic acid integrated into neuronal DNA", "Hyperphosphorylated tau forming neurofibrillary tangles only", "An expanded CAG repeat in a nuclear protein", "Deficiency of a lysosomal enzyme causing ganglioside storage", "A normal α-helical prion protein converted into a protease-resistant β-pleated sheet form"]', 0, 4, '**Creutzfeldt-Jakob disease (CJD)** is a **prion disease**. The normal cellular prion protein (**PrPc**, mostly **α-helical**) is converted to an abnormal, **β-pleated sheet** form (**PrPsc**) that is **protease-resistant** and acts as a template, converting more normal protein. There is **no nucleic acid**.

```flow
PrPsc (β-sheet) contacts PrPc (α-helix)
→ PrPc refolds into PrPsc
→ chain reaction → aggregates → neuronal loss + vacuoles (spongiform)
→ rapid dementia, myoclonus, ataxia
```

## Prion diseases
| Form | Cause |
|---|---|
| **Sporadic CJD** (commonest) | Spontaneous misfolding |
| Familial CJD, GSS, fatal familial insomnia | PRNP mutations |
| Iatrogenic | Corneal grafts, dura mater, pituitary growth hormone, instruments |
| **Variant CJD** | Bovine spongiform encephalopathy (beef); younger, psychiatric onset |
| Kuru | Ritual cannibalism |

Prions **resist standard sterilisation**; instruments need special decontamination or disposal.

## Other protein misfolding diseases
Amyloidosis (β-pleated sheet, **Congo red apple-green birefringence**), Alzheimer (Aβ amyloid + tau), Parkinson (α-synuclein).

> CJD: prion protein α-helix → β-sheet, protease-resistant, no nucleic acid.', '{"0": "Prions contain no nucleic acid, unlike viruses.\n\n**Would be correct if** the question were about **HIV**, whose reverse-transcribed DNA integrates into host cells, or **progressive multifocal leukoencephalopathy** (JC virus).", "1": "Neurofibrillary tangles of tau are seen in Alzheimer disease, which progresses over years, not months, without periodic EEG complexes.\n\n**Would be correct if** an older patient had **slowly progressive memory loss over years**.", "2": "CAG repeat expansion causes Huntington disease, with chorea and slow decline over years.\n\n**Would be correct if** he had **chorea and a family history** with anticipation.", "3": "Lysosomal ganglioside storage causes Tay-Sachs disease in infants.\n\n**Would be correct if** an **infant** had regression and a cherry-red spot."}'),
  ('BCH-0144', 'Biochemistry', 'Biomolecules', 'Haemoglobin', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Fetal haemoglobin (HbF, α2γ2) has a higher oxygen affinity than adult HbA (α2β2), helping the fetus take oxygen from maternal blood. What is the molecular reason?', '["γ chains contain more iron than β chains", "HbF lacks the proximal histidine", "γ chains bind 2,3-bisphosphoglycerate less strongly than β chains", "HbF exists only in the relaxed (R) state", "HbF binds carbon dioxide more strongly"]', 2, 2, '**2,3-BPG** binds in the central cavity between the two **β chains** of deoxy-HbA and stabilises the low-affinity **T (tense) state**. In γ chains, a positively charged **histidine (H143) is replaced by serine**, so **2,3-BPG binds weakly**. HbF therefore stays more in the high-affinity state: its **O2 curve is shifted left**.

## Oxygen dissociation curve
| Shift **RIGHT** (O2 released more easily, P50 ↑) | Shift **LEFT** (O2 held tighter, P50 ↓) |
|---|---|
| **↑ CO2**, ↑ H+ (**↓ pH**; Bohr effect) | ↓ CO2, ↑ pH |
| **↑ 2,3-BPG** (altitude, anaemia) | ↓ 2,3-BPG (stored blood) |
| **↑ Temperature** | ↓ Temperature |
| Exercise | **HbF**, **CO**, methaemoglobin |

Mnemonic for right shift: "**CADET face Right**": CO2, Acid, 2,3-DPG, Exercise, Temperature.

**Clinical use**: **hydroxyurea** raises HbF in **sickle cell disease**, reducing sickling.

> HbF binds 2,3-BPG poorly, so it has higher O2 affinity (left shift).', '{"0": "Each globin chain carries one haem with one iron, whatever the chain type.\n\n**Would be correct if** the question asked how many **O2 molecules one haemoglobin** binds (four, one per haem).", "1": "All functional haemoglobins have the proximal histidine (F8) bonding the haem iron.\n\n**Would be correct if** the question asked about the residue linking **haem iron to globin**.", "3": "HbF moves between T and R states like HbA; it is just less stabilised in the T state.\n\n**Would be correct if** the question asked about **myoglobin**, a monomer with a hyperbolic curve and no cooperativity.", "4": "CO2 binding (carbamino groups) is not the reason for HbF''s higher O2 affinity.\n\n**Would be correct if** the question asked how CO2 is carried as **carbaminohaemoglobin**."}'),
  ('BCH-0145', 'Biochemistry', 'Biomolecules', 'Carbohydrates', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 25-year-old man from Lahore has bloating, abdominal cramps, flatulence and watery diarrhoea within 2 hours of drinking milk-based lassi or tea with milk. Stool pH is acidic and a breath test shows a rise in hydrogen after an oral lactose load. Which bond can his intestine not digest?', '["α-1,2 glycosidic bond between glucose and fructose", "β-1,4 glycosidic bond between galactose and glucose", "α-1,4 glycosidic bond between two glucose units", "α-1,6 glycosidic bond at branch points of starch", "β-1,4 glycosidic bond between two glucose units in cellulose"]', 1, 1, '**Lactose** = **galactose-β(1→4)-glucose**. **Lactase** (a β-galactosidase on the brush border) declines after weaning in most of the world''s adults (**primary lactase non-persistence**). Undigested lactose reaches the colon, where bacteria ferment it.

```flow
Lactose not split → stays in gut lumen → osmotic diarrhoea
→ colonic bacteria ferment → H2, CO2, short-chain fatty acids
→ bloating, flatulence, acidic stools, raised breath H2
```

## Disaccharides and their bonds
| Sugar | Units | Bond | Enzyme |
|---|---|---|---|
| **Lactose** | Galactose + glucose | **β-1,4** | **Lactase** |
| **Sucrose** | Glucose + fructose | **α-1,2** | Sucrase |
| **Maltose** | Glucose + glucose | **α-1,4** | Maltase |
| Isomaltose | Glucose + glucose | α-1,6 | Isomaltase |
| Cellulose (polymer) | Glucose | **β-1,4** | **None in humans** (fibre) |

**Secondary lactase deficiency**: after gastroenteritis, coeliac disease, Crohn disease.

**Management**: reduce lactose, **yoghurt** (bacterial lactase) is often tolerated, lactase tablets, ensure calcium.

> Lactose: galactose β-1,4 glucose; lactase deficiency → osmotic diarrhoea.', '{"0": "The α-1,2 bond joins glucose and fructose in sucrose; sucrase-isomaltase deficiency causes symptoms with sugar, not milk.\n\n**Would be correct if** symptoms followed **table sugar and sweets** in congenital sucrase-isomaltase deficiency.", "2": "The α-1,4 bond between glucose units is in maltose and starch, digested by amylase and maltase.\n\n**Would be correct if** the question asked which bond **salivary and pancreatic amylase** break.", "3": "The α-1,6 branch bonds in amylopectin are split by isomaltase (α-dextrinase).\n\n**Would be correct if** the question asked how **branch points of starch** are digested.", "4": "β-1,4 bonds between glucose units form cellulose, which no human enzyme digests in anyone.\n\n**Would be correct if** the question asked why **dietary fibre** passes through undigested."}'),
  ('BCH-0146', 'Biochemistry', 'Biomolecules', 'Carbohydrates', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Glycogen and amylopectin are both branched glucose polymers. Which statement correctly describes glycogen compared with amylopectin?', '["Glycogen is linked by β-1,4 bonds", "Glycogen has no branch points", "Glycogen is stored mainly in red blood cells", "Glycogen has α-1,4 chains with α-1,6 branches more frequently, about every 8-10 residues", "Glycogen contains fructose units at its branch points"]', 3, 3, '**Glycogen** is the animal storage polysaccharide. Its glucose units are joined by **α-1,4** bonds, with **α-1,6** branches about **every 8–10 residues** (amylopectin branches every 24–30). More branches give:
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
| | Liver | Muscle |
|---|---|---|
| Amount | ~100 g | ~400 g (total) |
| Role | **Blood glucose** | Muscle''s own fuel |
| Glucose-6-phosphatase | **Yes** | **No** |

> Glycogen: α-1,4 chains, α-1,6 branches every 8–10 residues.', '{"0": "β-1,4 bonds form cellulose, which humans cannot digest.\n\n**Would be correct if** the question asked about the bonds in **cellulose**.", "1": "Glycogen is highly branched; amylose is the unbranched polymer.\n\n**Would be correct if** the question asked about **amylose**.", "2": "Red cells store essentially no glycogen; liver and muscle are the main stores.\n\n**Would be correct if** the question asked which tissues lack glycogen and depend on blood glucose (**red cells**).", "4": "Glycogen is made only of glucose; fructose is not part of it.\n\n**Would be correct if** the question asked about **sucrose**, which contains fructose."}'),
  ('BCH-0147', 'Biochemistry', 'Biomolecules', 'Lipids', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A screening test for syphilis (VDRL or RPR) uses an antigen extracted from beef heart. This phospholipid is also found almost exclusively in the inner mitochondrial membrane, where it supports the electron transport chain. What is it?', '["Sphingomyelin", "Phosphatidylinositol", "Cardiolipin", "Dipalmitoylphosphatidylcholine", "Phosphatidylserine"]', 2, 2, '**Cardiolipin** (diphosphatidylglycerol) has four fatty acid tails and is concentrated in the **inner mitochondrial membrane**, where it helps the respiratory complexes and ATP synthase function. Antibodies to cardiolipin are detected by the **non-treponemal tests** (VDRL, RPR).

## Phospholipids to know
| Phospholipid | Role / clinical link |
|---|---|
| **Cardiolipin** | **Inner mitochondrial membrane**; **VDRL/RPR antigen**; **antiphospholipid syndrome** (false-positive VDRL) |
| **DPPC** (lecithin) | **Lung surfactant**; L:S ratio > 2 = fetal lung maturity |
| **Phosphatidylinositol** | **PIP2 → IP3 + DAG** second messengers |
| **Phosphatidylserine** | Inner leaflet; flips outward in **apoptosis** ("eat me" signal) and on activated platelets |
| **Sphingomyelin** | Myelin; stored in **Niemann-Pick** |

**False-positive VDRL**: SLE, antiphospholipid syndrome, pregnancy, malaria, leprosy, viral infections. Confirm with **treponemal tests** (TPPA, FTA-ABS).

> Cardiolipin: inner mitochondrial membrane and the VDRL antigen.', '{"0": "Sphingomyelin is a sphingolipid of myelin; it accumulates in Niemann-Pick disease.\n\n**Would be correct if** the question asked which lipid is stored in **Niemann-Pick disease**.", "1": "Phosphatidylinositol is the source of PIP2 for IP3 and DAG signalling.\n\n**Would be correct if** the question asked which phospholipid **phospholipase C** cleaves.", "3": "DPPC is the main surfactant lipid in the lung.\n\n**Would be correct if** the question asked which lipid **lowers alveolar surface tension**.", "4": "Phosphatidylserine moves to the outer leaflet in apoptosis and on activated platelets.\n\n**Would be correct if** the question asked which lipid **signals macrophages to engulf apoptotic cells** (detected by annexin V)."}'),
  ('BCH-0148', 'Biochemistry', 'Biomolecules', 'Glycoproteins', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A woman''s red cells type as group O by forward grouping, but her serum strongly agglutinates group O red cells as well as A and B cells. She lacks the H antigen on her red cells. Which molecular defect explains this Bombay phenotype?', '["Absence of the A transferase only", "Absence of the B transferase only", "A defect in the Rh protein", "Absence of the fucosyltransferase that adds fucose to make the H antigen", "Absence of sialic acid on glycophorin"]', 3, 3, 'ABO antigens are **oligosaccharides** on glycoproteins and glycolipids. The **H antigen** is made first by a **fucosyltransferase** (FUT1) adding **fucose**. A and B transferases then add N-acetylgalactosamine (A) or galactose (B) **to the H antigen**.

```flow
Precursor chain → (FUT1 adds fucose) → H antigen
H → (A transferase + GalNAc) → A antigen
H → (B transferase + galactose) → B antigen
Group O: H antigen unmodified (inactive transferase)
BOMBAY (hh): no FUT1 → no H → no A or B possible
→ makes anti-A, anti-B AND anti-H → can receive only Bombay blood
```

## ABO basics
| Group | Antigens | Antibodies |
|---|---|---|
| A | A | Anti-B |
| B | B | Anti-A |
| AB | A + B | None (**universal recipient**) |
| O | H only | Anti-A + anti-B (**universal donor** of red cells) |
| **Bombay (Oh)** | **None, no H** | **Anti-A, anti-B, anti-H** |

The Bombay phenotype was first described in Mumbai and occurs in South Asia, often with consanguinity.

> Bombay: no fucosyltransferase → no H → reacts with group O cells.', '{"0": "Lacking only A transferase still leaves the H antigen (group O or B), and serum would not attack O cells.\n\n**Would be correct if** she were simply **group B or O** with a normal H antigen.", "1": "Lacking only B transferase also leaves H intact.\n\n**Would be correct if** she were simply **group A or O** with normal H.", "2": "Rh proteins are separate from ABO carbohydrates.\n\n**Would be correct if** she were **Rh D negative** and at risk of haemolytic disease in a future pregnancy.", "4": "Glycophorin sialic acid carries MN antigens and the red cell''s negative charge, not H.\n\n**Would be correct if** the question asked about the **MN blood group** or why red cells repel each other (zeta potential)."}'),
  ('BCH-0149', 'Biochemistry', 'Biomolecules', 'Proteoglycans', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Articular cartilage must resist compression. Its large proteoglycan aggregates bind huge amounts of water. Which glycosaminoglycan forms the central backbone of these aggregates and, unlike the others, is not sulfated and not attached to a core protein?', '["Chondroitin sulfate", "Hyaluronic acid", "Keratan sulfate", "Heparan sulfate", "Dermatan sulfate"]', 1, 1, '**Hyaluronic acid (hyaluronan)** is a very long, **non-sulfated** GAG made at the **cell surface** (not on a core protein). **Aggrecan** monomers (core protein + chondroitin and keratan sulfate) attach to it via **link protein**, forming huge aggregates that trap water and resist compression.

## Glycosaminoglycans
| GAG | Sulfated? | Core protein? | Where / note |
|---|---|---|---|
| **Hyaluronic acid** | **No** | **No** | **Synovial fluid**, vitreous, cartilage backbone |
| Chondroitin sulfate | Yes | Yes | **Most abundant**; cartilage, bone |
| Keratan sulfate | Yes | Yes | Cornea, cartilage |
| **Heparin** | Yes (most) | Yes | Mast cells; anticoagulant (antithrombin) |
| **Heparan sulfate** | Yes | Yes | Basement membrane, cell surface (filtration charge barrier) |
| Dermatan sulfate | Yes | Yes | Skin, vessels, heart valves |

**Mucopolysaccharidoses**: **Hurler** (α-L-iduronidase), **Hunter** (X-linked, iduronate sulfatase): dermatan + heparan sulfate in urine.

> Hyaluronic acid: no sulfate, no core protein, the backbone of cartilage aggregates.', '{"0": "Chondroitin sulfate is sulfated and attached to the aggrecan core protein.\n\n**Would be correct if** the question asked for the **most abundant GAG** in cartilage.", "2": "Keratan sulfate is sulfated and found in cartilage and cornea.\n\n**Would be correct if** the question asked which GAG keeps the **cornea transparent**.", "3": "Heparan sulfate is sulfated and found in basement membranes and on cell surfaces.\n\n**Would be correct if** the question asked which GAG gives the **glomerular basement membrane its negative charge**.", "4": "Dermatan sulfate is sulfated and found in skin and vessels; it accumulates in Hurler and Hunter syndromes.\n\n**Would be correct if** the question asked which GAG is found with heparan sulfate in **Hurler syndrome urine**."}'),
  ('BCH-0150', 'Biochemistry', 'Biomolecules', 'Proteins', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Egg white turns from clear to opaque white on boiling, and strong acids can produce a similar change. Although the protein''s amino acid sequence is unchanged, it loses its biological activity. What has happened?', '["Hydrolysis of peptide bonds into free amino acids", "Oxidation of the amino acid side chains to new amino acids", "Addition of new amino acids to the protein chain", "Conversion of L-amino acids to D-amino acids", "Denaturation: disruption of secondary, tertiary and quaternary structure without breaking peptide bonds"]', 0, 4, '**Denaturation** unfolds a protein by breaking **non-covalent bonds** (hydrogen bonds, ionic and hydrophobic interactions) and sometimes disulfide bonds. The **primary structure (peptide bonds) stays intact**, but the 3D shape and function are lost.

## Levels of protein structure
| Level | Held by | Example |
|---|---|---|
| **Primary** | **Peptide bonds** (covalent) | Amino acid sequence |
| **Secondary** | **Hydrogen bonds** in the backbone | **α-helix**, **β-pleated sheet** |
| **Tertiary** | Side-chain interactions: H-bonds, ionic, hydrophobic, **disulfide** | Overall fold of one chain |
| **Quaternary** | Same as tertiary, between chains | **Haemoglobin** (α2β2) |

## Denaturing agents
Heat, strong acid or alkali, **urea**, detergents, organic solvents, heavy metals, β-mercaptoethanol (reduces disulfides).

**Hydrolysis** (acid, enzymes) breaks peptide bonds; this is **digestion**, not denaturation.

> Denaturation: shape lost, peptide bonds kept.', '{"0": "Breaking peptide bonds is hydrolysis, done by proteases during digestion or by prolonged strong acid at high heat.\n\n**Would be correct if** the question asked what **pepsin and trypsin** do to dietary protein.", "1": "Boiling does not convert one amino acid into another.\n\n**Would be correct if** the question asked about **post-translational** oxidation, such as methionine sulfoxide formation by oxidants.", "2": "Nothing adds amino acids to a protein after boiling; chain growth happens only on ribosomes.\n\n**Would be correct if** the question asked about **translation elongation**.", "3": "Human proteins contain L-amino acids; boiling does not convert them in any meaningful way.\n\n**Would be correct if** the question asked about **bacterial cell walls**, which contain D-amino acids (D-alanine)."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0151', 'Biochemistry', 'Enzymes', 'Enzyme kinetics', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'After a carbohydrate meal, portal blood glucose rises to 15 mmol/L. Hepatocytes take up and phosphorylate this glucose rapidly, while the brain''s glucose uptake hardly changes. Which property of the liver enzyme explains this?', '["Glucokinase has a low Km and is inhibited by glucose-6-phosphate", "Hexokinase in the liver has a very high Vmax", "Glucokinase has a high Km and is not inhibited by glucose-6-phosphate", "Glucokinase is activated by glucagon", "Glucokinase is found mainly in neurons"]', 2, 2, '**Glucokinase** (hexokinase IV, in **liver and β cells**) has a **high Km (~10 mmol/L)** and a high capacity. It works in proportion to glucose across the post-meal range, so the liver soaks up excess glucose. It is **not inhibited by glucose-6-phosphate**, and **insulin induces** it.

**Hexokinase** (most tissues, brain, RBCs) has a **low Km (~0.1 mmol/L)**, so it is saturated even at low glucose: tissues get glucose first when levels fall.

## Hexokinase vs glucokinase
| Feature | **Hexokinase** | **Glucokinase** |
|---|---|---|
| Sites | Most tissues (brain, RBC, muscle) | **Liver, pancreatic β cells** |
| **Km** | **Low** (high affinity) | **High** (low affinity) |
| Vmax | Low | **High** |
| Inhibited by G6P | **Yes** | **No** (regulated by GKRP) |
| Induced by insulin | No | **Yes** |
| Role | Steady supply | **Glucose sensor**, stores excess |

**Km** = substrate level at half Vmax. **Low Km = high affinity.**

**MODY 2**: glucokinase mutation → mild, stable fasting hyperglycaemia.

> Liver glucokinase: high Km, high Vmax, not inhibited by G6P.', '{"0": "A low Km with G6P inhibition describes **hexokinase**, which saturates early and cannot handle a large glucose load.\n\n**Would be correct if** the question asked why the **brain keeps taking up glucose** even when blood glucose is low.", "1": "The liver''s main glucose-phosphorylating enzyme is glucokinase, not hexokinase.\n\n**Would be correct if** the question were about **skeletal muscle**, which uses hexokinase II.", "3": "Glucagon does not activate glucokinase; insulin induces it.\n\n**Would be correct if** the question asked about enzymes glucagon activates, such as **glycogen phosphorylase** or **FBPase-2**.", "4": "Neurons use hexokinase I; glucokinase is in liver and β cells (with small amounts in some hypothalamic neurons).\n\n**Would be correct if** the question asked which enzyme lets **β cells sense glucose**."}'),
  ('BCH-0152', 'Biochemistry', 'Enzymes', 'Enzyme classification', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Glutamine synthetase joins glutamate and ammonia to form glutamine, using energy from ATP hydrolysis. To which class of enzymes does it belong?', '["Transferases", "Hydrolases", "Lyases", "Ligases", "Isomerases"]', 3, 3, '**Ligases (synthetases)** join two molecules using energy from **ATP** (or another nucleoside triphosphate).

## The six enzyme classes (EC numbers)
| Class | Reaction | Examples |
|---|---|---|
| 1. **Oxidoreductases** | Electron transfer | Dehydrogenases, oxidases, reductases (LDH, xanthine oxidase) |
| 2. **Transferases** | Move a group | **Kinases** (phosphate), aminotransferases (ALT, AST) |
| 3. **Hydrolases** | Break bonds with water | Lipase, proteases, phosphatases, esterases |
| 4. **Lyases** | Break bonds **without** water or oxidation; add across double bonds | **Aldolase**, decarboxylases, synthases (no ATP) |
| 5. **Isomerases** | Rearrange within a molecule | Mutases, epimerases, phosphohexose isomerase |
| 6. **Ligases** | **Join with ATP** | **Synthetases**: glutamine synthetase, **DNA ligase**, carboxylases (pyruvate carboxylase) |

**Synthase vs synthetase**: synthases (lyases) do not need ATP; synthetases (ligases) do.

> ATP-driven joining = ligase (synthetase).', '{"0": "Transferases move a chemical group from one molecule to another, such as kinases and aminotransferases.\n\n**Would be correct if** the enzyme were **ALT** moving an amino group, or **hexokinase** moving a phosphate.", "1": "Hydrolases split bonds by adding water.\n\n**Would be correct if** the enzyme were **glutaminase**, which hydrolyses glutamine to glutamate and ammonia.", "2": "Lyases break bonds without water or ATP, often forming double bonds.\n\n**Would be correct if** the enzyme were **aldolase** splitting fructose-1,6-bisphosphate.", "4": "Isomerases rearrange atoms within a single molecule.\n\n**Would be correct if** the enzyme were **triose phosphate isomerase** or **methylmalonyl-CoA mutase**."}'),
  ('BCH-0153', 'Biochemistry', 'Enzymes', 'Enzyme kinetics', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'An inhibitor binds an enzyme at a site separate from the active site, with equal affinity whether or not substrate is bound. Adding more substrate does not overcome its effect. What happens to Km and Vmax?', '["Km unchanged, Vmax decreased", "Km increased, Vmax unchanged", "Km decreased, Vmax decreased", "Km increased, Vmax increased", "Km unchanged, Vmax unchanged"]', 0, 0, 'This is a **pure non-competitive inhibitor**. It binds E and ES equally at an **allosteric site**, so it removes active enzyme from the pool (**Vmax ↓**) without changing how tightly the remaining enzyme binds substrate (**Km unchanged**). More substrate cannot displace it.

## Inhibition summary
| Type | Binds | Km | Vmax | Overcome by ↑ substrate? |
|---|---|---|---|---|
| Competitive | Active site (E only) | **↑** | Same | **Yes** |
| **Non-competitive** | **Allosteric site (E and ES)** | **Same** | **↓** | **No** |
| Uncompetitive | ES only | ↓ | ↓ | No |
| Irreversible | Covalent | — | ↓ | No |

## Lineweaver-Burk (1/v vs 1/[S])
- Y-intercept = **1/Vmax**; X-intercept = **−1/Km**; slope = Km/Vmax.
- Non-competitive: lines **cross on the x-axis**.

> Non-competitive: Vmax falls, Km stays.', '{"1": "Km rising with Vmax unchanged is competitive inhibition, which more substrate can overcome.\n\n**Would be correct if** the inhibitor **resembled the substrate** and bound the active site (e.g. methotrexate).", "2": "Both Km and Vmax falling is uncompetitive inhibition (binding only to ES).\n\n**Would be correct if** the inhibitor bound **only the enzyme-substrate complex**, giving parallel Lineweaver-Burk lines.", "3": "Inhibitors do not increase Vmax.\n\n**Would be correct if** the question were about an **allosteric activator** raising activity and affinity in some enzymes.", "4": "An inhibitor that changed nothing would not be an inhibitor.\n\n**Would be correct if** the molecule were an **inactive analogue** that does not bind the enzyme at all."}'),
  ('BCH-0154', 'Biochemistry', 'Enzymes', 'Enzyme properties', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Pepsin digests protein efficiently in the stomach, but it becomes inactive when it reaches the duodenum. What is the main reason?', '["Duodenal temperature is lower than gastric temperature", "Trypsin degrades all pepsin on contact", "Pepsin needs vitamin B12 as a cofactor, which is absorbed in the stomach", "Bile salts covalently modify pepsin", "The duodenal pH is above pepsin''s optimum, which is about 2"]', 0, 4, 'Each enzyme has an **optimum pH** at which its active-site charges and shape work best. **Pepsin** is most active at **pH ~1.5–2** (stomach acid). In the duodenum, **bicarbonate** from the pancreas raises pH to about 7–8, and pepsin is **inactivated**.

## pH optima of digestive enzymes
| Enzyme | Site | Optimum pH |
|---|---|---|
| **Pepsin** | Stomach | **1.5–2** |
| Salivary amylase | Mouth | ~6.8 |
| **Trypsin**, chymotrypsin | Small intestine | **~8** |
| Pancreatic lipase | Small intestine | ~8 |
| Acid phosphatase | Lysosomes, prostate | ~5 |
| Alkaline phosphatase | Bone, liver | ~10 |

## Factors affecting enzyme rate
Substrate concentration, enzyme concentration, **temperature** (rises then falls as the enzyme denatures), **pH**, cofactors, inhibitors and activators.

**Pepsinogen** (from chief cells) is activated by **HCl** and then autocatalytically.

> Pepsin works at pH 2; duodenal bicarbonate switches it off.', '{"0": "Body temperature is the same in stomach and duodenum.\n\n**Would be correct if** the question asked why enzymes lose activity at **high fever temperatures** or why reactions slow in **hypothermia**.", "1": "Trypsin digests some protein, but the main reason pepsin stops is the pH change.\n\n**Would be correct if** the question asked which enzyme **activates other pancreatic zymogens**.", "2": "Pepsin needs no vitamin cofactor; B12 is absorbed in the ileum.\n\n**Would be correct if** the question asked where **intrinsic factor** is made (parietal cells).", "3": "Bile salts emulsify fat; they do not modify pepsin covalently.\n\n**Would be correct if** the question asked how **bile salts help lipase** digest fat."}'),
  ('BCH-0155', 'Biochemistry', 'Enzymes', 'Enzyme regulation', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'During fasting, glucagon causes hepatic glycogen phosphorylase to become more active within minutes, without any new enzyme being made. Which mechanism is responsible?', '["Induction of new enzyme synthesis by gene transcription", "Proteolytic cleavage of an inactive precursor", "Competitive displacement of an inhibitor by glycogen", "Covalent modification by phosphorylation via a cAMP-dependent kinase cascade", "Feedback activation by glucose"]', 3, 3, '**Glucagon** (and adrenaline) act through a **cAMP cascade** that **phosphorylates** enzymes, a fast, reversible **covalent modification**.

```flow
Glucagon → Gs receptor → adenylyl cyclase → cAMP ↑
→ protein kinase A
→ phosphorylase kinase (phosphorylated, active)
→ glycogen phosphorylase b → a (phosphorylated, ACTIVE)
→ glycogen breakdown
PKA also phosphorylates glycogen synthase → INACTIVE
Insulin → protein phosphatase-1 → reverses both
```

## Ways to regulate enzymes
| Mechanism | Speed | Example |
|---|---|---|
| **Allosteric** | Instant | PFK-1 (AMP, ATP, citrate) |
| **Covalent (phosphorylation)** | **Seconds–minutes** | **Glycogen phosphorylase**, glycogen synthase, PDH |
| **Proteolytic (zymogen)** | Minutes, irreversible | **Trypsinogen**, clotting factors |
| **Induction / repression** | **Hours–days** | Glucokinase (insulin), CYP450 (rifampicin) |

**Phosphorylation rule in the fed and fasting state**: in the liver, glucagon-driven phosphorylation turns **on breakdown** enzymes and **off synthesis** enzymes.

> Glucagon → cAMP → PKA → phosphorylase phosphorylated (active).', '{"0": "Induction needs new protein synthesis and takes hours to days.\n\n**Would be correct if** the question asked how **insulin increases glucokinase** levels over days of feeding.", "1": "Proteolytic activation is irreversible and used for zymogens like trypsinogen and clotting factors.\n\n**Would be correct if** the enzyme were **trypsin** activated by enteropeptidase.", "2": "Glycogen is the substrate, not an activator that displaces an inhibitor.\n\n**Would be correct if** the question asked about a **competitive** effect in which substrate outcompetes an inhibitor.", "4": "Glucose **inhibits** liver phosphorylase (it binds and promotes dephosphorylation).\n\n**Would be correct if** the question asked how **high glucose switches off** hepatic glycogen breakdown."}'),
  ('BCH-0156', 'Biochemistry', 'Enzymes', 'Clinical enzymology', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 48-year-old man who drinks heavily has jaundice, fever and tender hepatomegaly. AST is 280 U/L, ALT 110 U/L and GGT 950 U/L. Which feature of these results most supports alcoholic hepatitis rather than viral hepatitis?', '["ALT higher than AST with values above 1,000 U/L", "Isolated rise of ALP", "Normal GGT", "AST and ALT both above 3,000 U/L", "AST:ALT ratio greater than 2 with modest elevations"]', 0, 4, 'In **alcoholic hepatitis**, **AST > ALT** (ratio usually **> 2**), and both are usually **below 300–500 U/L**. Reasons: alcohol damages **mitochondria** (where much AST lives), and **pyridoxal phosphate (B6) deficiency** in drinkers lowers ALT activity more than AST. **GGT** is induced by alcohol.

## Interpreting transaminases
| Pattern | Likely cause |
|---|---|
| **AST:ALT > 2**, AST < 300–500 | **Alcoholic liver disease** |
| **ALT > AST**, often > 1,000 | **Acute viral hepatitis** |
| ALT/AST > 3,000–5,000, falls fast | **Ischaemic hepatitis**, **paracetamol** |
| ALT mildly raised, ALT > AST | NAFLD, chronic hepatitis B/C |
| AST raised alone, CK high | **Muscle** injury |

**Enzyme locations**: ALT mostly **cytoplasm** of hepatocytes (more liver-specific); AST in **cytoplasm and mitochondria** of liver, heart, muscle, kidney, RBCs.

> AST:ALT > 2 with modest rises and high GGT = alcohol.', '{"0": "ALT higher than AST with values above 1,000 is typical of acute viral hepatitis.\n\n**Would be correct if** a young patient had **hepatitis A or E** with ALT of 2,000.", "1": "An isolated ALP rise suggests cholestasis or bone disease.\n\n**Would be correct if** he had **obstructive jaundice** or **Paget disease of bone**.", "2": "Heavy alcohol use usually raises GGT; a normal GGT argues against it.\n\n**Would be correct if** the question asked for a result that makes **alcohol use less likely**.", "3": "Values above 3,000 suggest ischaemic or toxic injury (paracetamol), not alcoholic hepatitis.\n\n**Would be correct if** he had taken a **paracetamol overdose** or had **shock liver**."}'),
  ('BCH-0157', 'Biochemistry', 'Enzymes', 'Clinical enzymology', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A healthy 30-year-old man has a short operation under general anaesthesia using suxamethonium. Instead of recovering spontaneous breathing within 10 minutes, he remains paralysed and needs ventilation for 3 hours. His brother had a similar problem. Which enzyme is deficient?', '["Plasma (pseudo)cholinesterase", "Acetylcholinesterase at the neuromuscular junction", "Choline acetyltransferase", "Cytochrome P450 2D6", "N-acetyltransferase 2"]', 0, 0, '**Suxamethonium (succinylcholine)** is a depolarising neuromuscular blocker normally broken down within minutes by **plasma cholinesterase (butyrylcholinesterase, pseudocholinesterase)** made by the liver. People with an **inherited atypical or deficient** enzyme (BCHE gene, autosomal recessive) have **prolonged apnoea** ("**suxamethonium apnoea**").

## Pharmacogenetic enzyme variants
| Enzyme | Drug | Effect |
|---|---|---|
| **Plasma cholinesterase** | **Suxamethonium**, mivacurium | **Prolonged paralysis** |
| **N-acetyltransferase 2** (slow acetylators) | **Isoniazid**, hydralazine, procainamide | Neuropathy, **drug-induced lupus** |
| **CYP2D6** | Codeine, tamoxifen | Poor metabolisers: no codeine effect; ultra-rapid: morphine toxicity |
| **TPMT** | **Azathioprine**, 6-MP | **Marrow suppression** |
| **G6PD** | Primaquine, dapsone | Haemolysis |
| RYR1 | Volatile agents, suxamethonium | **Malignant hyperthermia** |

**Management**: continue ventilation and sedation until recovery; test patient and family (dibucaine number).

> Prolonged apnoea after suxamethonium = plasma cholinesterase deficiency.', '{"1": "Acetylcholinesterase at the synapse breaks down acetylcholine, not suxamethonium; its inhibition (organophosphates) causes a cholinergic crisis.\n\n**Would be correct if** a farmer had **salivation, miosis, bradycardia and fasciculations** after pesticide exposure.", "2": "Choline acetyltransferase makes acetylcholine; its deficiency causes a rare congenital myasthenic syndrome.\n\n**Would be correct if** an infant had **episodic apnoea and weakness** from birth.", "3": "CYP2D6 variants alter codeine, tamoxifen and some antidepressants, not suxamethonium.\n\n**Would be correct if** a child had **morphine toxicity after codeine** (ultra-rapid metaboliser).", "4": "N-acetyltransferase variants affect isoniazid and hydralazine.\n\n**Would be correct if** a slow acetylator developed **peripheral neuropathy on isoniazid** or **lupus on hydralazine**."}'),
  ('BCH-0158', 'Biochemistry', 'Enzymes', 'Enzyme regulation', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'In the first committed step of pyrimidine synthesis in bacteria, aspartate transcarbamoylase is inhibited by CTP, the final product of the pathway, and activated by ATP. CTP binds to regulatory subunits, not to the active site. What type of regulation is this?', '["Allosteric feedback inhibition", "Competitive product inhibition at the active site", "Irreversible covalent inhibition", "Zymogen activation", "Enzyme repression by gene silencing"]', 0, 0, '**Feedback inhibition** is when the **end product** of a pathway inhibits an **early, committed step**, preventing waste. Because CTP binds **regulatory subunits** away from the active site, this is **allosteric** regulation. Allosteric enzymes typically show **sigmoidal** kinetics (cooperativity) rather than Michaelis-Menten hyperbolas.

## Feedback inhibition in humans
| Pathway | Committed enzyme | End product inhibitor |
|---|---|---|
| **Haem** synthesis | **ALA synthase** | **Haem** |
| **Cholesterol** synthesis | **HMG-CoA reductase** | **Cholesterol** |
| **Purine** synthesis | **PRPP amidotransferase** | AMP, GMP, IMP |
| **Pyrimidine** synthesis | **CPS-II** (humans) | **UTP** (PRPP and ATP activate) |
| Catecholamines | Tyrosine hydroxylase | Noradrenaline, dopamine |
| Glycolysis | **PFK-1** | ATP, citrate |

> End product switching off an early step via a regulatory site = allosteric feedback inhibition.', '{"1": "Competitive product inhibition occurs at the active site, often by the enzyme''s own immediate product.\n\n**Would be correct if** **glucose-6-phosphate** inhibited hexokinase by binding near the active site as the direct product.", "2": "Irreversible covalent inhibition permanently inactivates an enzyme, unlike CTP binding.\n\n**Would be correct if** the inhibitor were **aspirin acetylating COX** or an **organophosphate** on acetylcholinesterase.", "3": "Zymogen activation is proteolytic cleavage of an inactive precursor.\n\n**Would be correct if** the enzyme were **trypsinogen** activated by enteropeptidase.", "4": "Repression reduces the amount of enzyme made over hours; CTP here acts on existing enzyme in seconds.\n\n**Would be correct if** the end product **reduced transcription** of the enzyme''s gene, as cholesterol does with SREBP."}'),
  ('BCH-0159', 'Biochemistry', 'Enzymes', 'Isoenzymes', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 14-year-old boy has a raised serum alkaline phosphatase of 380 U/L on a routine test. GGT, bilirubin, ALT, calcium, phosphate and vitamin D are normal. He has grown 10 cm in the last year. What is the most likely source of his ALP?', '["Bone, from osteoblast activity during the growth spurt", "Liver, from biliary obstruction", "Placenta", "Intestine, after a fatty meal", "Kidney tubules"]', 0, 0, '**Alkaline phosphatase** exists as **isoenzymes** from bone, liver, intestine and placenta. A normal **GGT** shows the ALP is **not from the liver**. In a teenager in a **growth spurt**, active **osteoblasts** release bone ALP: this is **physiological**.

## Is a raised ALP from bone or liver?
| | Bone source | Liver source |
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

> Raised ALP + normal GGT in a growing teenager = bone ALP, normal.', '{"1": "A liver source would usually raise GGT too, and bilirubin and other tests are normal.\n\n**Would be correct if** **GGT were also raised** with itching and pale stools.", "2": "Placental ALP rises in the third trimester of pregnancy.\n\n**Would be correct if** a **woman at 34 weeks** had a raised ALP with normal liver tests.", "3": "Intestinal ALP can rise mildly after a fatty meal, but not this much in a growing child with an obvious cause.\n\n**Would be correct if** a **non-fasting** adult of blood group O had a mild, transient ALP rise.", "4": "Renal tubules contain some ALP, but they are not a meaningful source of serum ALP.\n\n**Would be correct if** the question asked about **urinary enzymes** as markers of tubular injury."}'),
  ('BCH-0160', 'Biochemistry', 'Enzymes', 'Enzyme induction', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 24-year-old woman on the combined oral contraceptive pill starts rifampicin for tuberculosis. Two months later she is pregnant. Rifampicin increases the amount of a liver enzyme that metabolises ethinylestradiol. What is this process called, and how fast does it develop?', '["Allosteric activation, occurring within seconds", "Enzyme induction, increasing gene transcription over days to weeks", "Competitive inhibition, occurring immediately", "Zymogen activation by proteolysis, within minutes", "Covalent phosphorylation, within minutes"]', 1, 1, '**Enzyme induction** means **more enzyme is made**. Rifampicin activates the nuclear receptor **PXR**, which increases transcription of **CYP3A4** (and other enzymes). Because new protein must be synthesised, the effect builds over **days to 2 weeks** and wears off over a similar time after stopping.

## CYP450 inducers and inhibitors
| **Inducers** (↓ drug levels) | **Inhibitors** (↑ drug levels) |
|---|---|
| **Rifampicin** | **Macrolides** (clarithromycin, erythromycin) |
| **Carbamazepine, phenytoin**, phenobarbital | **Azoles** (ketoconazole, fluconazole) |
| **St John''s wort** | **Grapefruit juice** |
| Chronic alcohol | Acute alcohol |
| Griseofulvin, smoking (CYP1A2) | **Ritonavir**, cimetidine, isoniazid, sodium valproate, amiodarone |

**Effects of induction**: contraceptive failure, **warfarin** less effective (INR falls), transplant rejection with ciclosporin.

**Advice**: women on rifampicin should use **non-hormonal contraception** (or an IUD) during treatment and for 4 weeks after.

> Inducers make more enzyme (slow onset); inhibitors block it (fast onset).', '{"0": "Allosteric activation changes the activity of existing enzyme instantly; it does not explain a slow, drug-driven rise in enzyme amount.\n\n**Would be correct if** the question asked how **AMP activates PFK-1** within seconds.", "2": "Competitive inhibition **reduces** metabolism and would raise oestrogen levels.\n\n**Would be correct if** the drug were **clarithromycin** raising levels of a CYP3A4 substrate.", "3": "Zymogen activation cuts inactive precursors, as with digestive enzymes and clotting factors.\n\n**Would be correct if** the question asked how **trypsinogen** becomes trypsin.", "4": "Phosphorylation changes activity of existing enzymes quickly (hormone signalling), not drug-metabolising enzyme amount.\n\n**Would be correct if** the question asked how **glucagon activates glycogen phosphorylase**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Biochemistry', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BCH-0141' AND 'BCH-0160';

INSERT INTO question_counters (prefix, n) VALUES ('BCH', 160) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 160);
