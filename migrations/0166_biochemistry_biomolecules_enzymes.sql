-- PGET Paper I and FCPS Part 1: Biochemistry, Biomolecules, 20 questions (BCH-0001 to BCH-0020).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0001', 'Biochemistry', 'Biomolecules', 'Collagen synthesis', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A sailor with a poor diet has bleeding gums, perifollicular haemorrhages, corkscrew hairs and poorly healing wounds. Which step of collagen synthesis is impaired?', '["Glycosylation of hydroxylysine", "Hydroxylation of proline and lysine residues in the rough ER", "Cleavage of procollagen peptides outside the cell", "Cross-linking by lysyl oxidase", "Translation of pre-pro-α chains"]', 1, 1, '**Scurvy**: **vitamin C** is a cofactor for **prolyl and lysyl hydroxylases** (keeps iron in the Fe2+ state). Without hydroxylation, the **triple helix is unstable** and collagen is weak → fragile vessels, bleeding gums, poor healing.

## Steps of collagen synthesis
| Step | Where | Defect |
|---|---|---|
| Translation of pre-pro-α chains (Gly-X-Y; **glycine every third**) | RER | **Osteogenesis imperfecta** (glycine substitutions in type I) |
| **Hydroxylation** of proline, lysine (**vitamin C**) | RER | **Scurvy** |
| Glycosylation of hydroxylysine; **triple helix** forms | RER | |
| Exocytosis of procollagen | | |
| **Cleavage** of terminal propeptides (procollagen peptidases) | Outside cell | **Ehlers-Danlos** (some types) |
| **Cross-linking** by **lysyl oxidase** (copper) | Outside | **Menkes** (copper deficiency), some EDS |

## Collagen types
| Type | Where |
|---|---|
| **I** (most common) | **Bone**, skin, tendon, scar (late) |
| **II** | **Cartilage**, vitreous |
| **III** | **Reticulin**, vessels, granulation tissue, uterus |
| **IV** | **Basement membrane** (Alport, Goodpasture) |

> Scurvy = no vitamin C = no hydroxylation = weak helix.', '{"0": "Glycosylation is not vitamin C-dependent.\n\n**Would be correct if** the question asked about the step right **after** hydroxylation in the RER.", "2": "Procollagen peptidase defects occur in some Ehlers-Danlos types.\n\n**Would be correct if** a patient had **hyperextensible skin** and lax joints from failed propeptide cleavage.", "3": "Lysyl oxidase needs **copper**, not vitamin C.\n\n**Would be correct if** a boy had **kinky hair** and weak vessels from Menkes disease.", "4": "Translation defects give abnormal chains, as in osteogenesis imperfecta.\n\n**Would be correct if** a child had **multiple fractures** and blue sclerae from a glycine substitution."}'),
  ('BCH-0002', 'Biochemistry', 'Biomolecules', 'Protein structure', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Which bond stabilises the α-helix and β-pleated sheet (secondary structure) of proteins?', '["Hydrogen bonds between backbone C=O and N–H groups", "Peptide bonds between amino acids", "Disulfide bonds between cysteines", "Ionic bonds between side chains only", "Glycosidic bonds"]', 0, 0, '## Levels of protein structure
| Level | Description | Bonds |
|---|---|---|
| **Primary** | Amino acid sequence | **Peptide** (covalent) bonds |
| **Secondary** | **α-helix**, **β-pleated sheet** | **Hydrogen bonds** between backbone C=O and N–H |
| **Tertiary** | 3-D folding of one chain | Hydrophobic interactions, H-bonds, ionic bonds, **disulfide** bonds |
| **Quaternary** | Several subunits (e.g. haemoglobin α2β2) | Non-covalent (and sometimes disulfide) |

**Proline** breaks α-helices (rigid ring, no N–H). **Denaturation** (heat, acid, urea) breaks secondary to quaternary structure but **not peptide bonds**.

Misfolding into **β-sheets** underlies **amyloid** and **prion** diseases.

> Secondary structure = backbone hydrogen bonds.', '{"1": "Peptide bonds form the **primary** structure.\n\n**Would be correct if** the question asked which bond links amino acids in **sequence**.", "2": "Disulfide bonds stabilise **tertiary** (and quaternary) structure.\n\n**Would be correct if** the question asked about bonds linking **cysteine** residues, as in insulin chains or antibodies.", "3": "Ionic bonds between side chains help tertiary structure.\n\n**Would be correct if** the question asked about **salt bridges** in folded proteins.", "4": "Glycosidic bonds link sugars.\n\n**Would be correct if** the question asked about bonds in **glycogen** or starch."}'),
  ('BCH-0003', 'Biochemistry', 'Biomolecules', 'Haemoglobin structure', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Why does haemoglobin bind oxygen with a sigmoid curve while myoglobin gives a hyperbolic curve?', '["Myoglobin contains no haem", "Haemoglobin binds oxygen to the globin chain rather than iron", "Haemoglobin is a tetramer showing cooperative binding between subunits; myoglobin is a single chain", "Myoglobin is affected more by 2,3-BPG", "Haemoglobin iron is in the ferric state"]', 2, 2, '**Haemoglobin** (α2β2) has **four** haem groups. Binding of the first O2 shifts the molecule from the **T (taut, low affinity)** to the **R (relaxed, high affinity)** state, making later O2 bind more easily: **cooperativity** → **sigmoid** curve. This lets Hb load O2 in the lungs and unload it in tissues.

**Myoglobin** is a **single chain** with one haem: no cooperativity, **hyperbolic** curve, **high affinity** (P50 ~1 mmHg) → stores O2 in muscle.

## Factors shifting Hb curve right (↓ affinity, more unloading)
**↑ CO2**, **↑ H+ (Bohr effect)**, **↑ 2,3-BPG**, **↑ temperature**, exercise.

Left shift: **HbF** (binds 2,3-BPG poorly), **CO**, **methaemoglobin**, alkalosis, hypothermia.

> Tetramer + cooperativity = sigmoid; monomer = hyperbolic.', '{"0": "Myoglobin does contain haem.\n\n**Would be correct if** the question asked about **apomyoglobin** (globin without haem).", "1": "O2 binds the **iron** of haem, not the globin.\n\n**Would be correct if** the question asked where **CO2** binds (carbamino on globin N-terminals).", "3": "2,3-BPG binds **haemoglobin**, not myoglobin.\n\n**Would be correct if** the question asked which molecule **2,3-BPG** stabilises in the T state.", "4": "Functional Hb iron is **ferrous** (Fe2+); ferric cannot carry O2.\n\n**Would be correct if** the question asked about **methaemoglobinaemia**."}'),
  ('BCH-0004', 'Biochemistry', 'Biomolecules', 'Amino acids', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Which amino acid is the main buffer in proteins at physiological pH because its side chain pKa is close to 7?', '["Lysine", "Glutamate", "Leucine", "Glycine", "Histidine"]', 0, 4, '**Histidine** has an **imidazole** side chain with **pKa ~6.0**, so at body pH it can both accept and donate protons → good **buffer** (important in **haemoglobin**, Bohr effect).

## Amino acid groups
| Group | Examples |
|---|---|
| **Basic** (positive) | **Arginine** (most basic), **lysine**, histidine |
| **Acidic** (negative) | **Aspartate, glutamate** |
| **Non-polar** | Glycine, alanine, valine, **leucine**, isoleucine, methionine, phenylalanine, tryptophan, proline |
| **Polar uncharged** | Serine, threonine, cysteine, tyrosine, asparagine, glutamine |

## Essential amino acids (PVT TIM HaLL)
**P**henylalanine, **V**aline, **T**ryptophan, **T**hreonine, **I**soleucine, **M**ethionine, **H**istidine, **L**eucine, **L**ysine (+ arginine conditionally in growth).

**Purely ketogenic**: leucine, lysine. **Glycine**: smallest, in collagen, inhibitory neurotransmitter.

> Histidine: imidazole pKa ~6 → physiological buffer.', '{"0": "Lysine is basic with a high pKa (~10.5), so it stays protonated at pH 7.\n\n**Would be correct if** the question asked about a **positively charged, purely ketogenic** essential amino acid.", "1": "Glutamate''s side chain pKa (~4) means it is fully negative at pH 7.\n\n**Would be correct if** the question asked about the main **excitatory neurotransmitter**.", "2": "Leucine is non-polar and cannot buffer.\n\n**Would be correct if** the question asked about a **branched-chain**, purely ketogenic amino acid (MSUD).", "3": "Glycine has no side chain to ionise.\n\n**Would be correct if** the question asked about the amino acid at **every third position** in collagen."}'),
  ('BCH-0005', 'Biochemistry', 'Biomolecules', 'Carbohydrate chemistry', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Which disaccharide is a non-reducing sugar because the anomeric carbons of both monosaccharides are joined in the glycosidic bond?', '["Lactose", "Maltose", "Isomaltose", "Cellobiose", "Sucrose"]', 0, 4, 'A **reducing sugar** has a free **anomeric carbon** (aldehyde or ketone group) that can reduce Cu2+ (Benedict test). In **sucrose** (glucose **α1→β2** fructose), both anomeric carbons are in the bond, so it is **non-reducing**.

## Disaccharides
| Sugar | Units | Bond | Reducing? | Enzyme |
|---|---|---|---|---|
| **Sucrose** | Glucose + fructose | α1→β2 | **No** | Sucrase |
| **Lactose** | Galactose + glucose | β1→4 | Yes | **Lactase** |
| **Maltose** | Glucose + glucose | α1→4 | Yes | Maltase |
| Isomaltose | Glucose + glucose | α1→6 | Yes | Isomaltase |

## Polysaccharides
| | Bonds |
|---|---|
| **Glycogen** | α1→4, **α1→6 branches every 8–10** |
| Amylose (starch) | α1→4 |
| Amylopectin | α1→4 + α1→6 (every ~25) |
| **Cellulose** | **β1→4** (humans lack the enzyme) |

> Sucrose: both anomeric carbons bonded → non-reducing.', '{"0": "Lactose has a free anomeric carbon on glucose and is reducing.\n\n**Would be correct if** the question asked about the milk sugar split by **lactase**.", "1": "Maltose is reducing.\n\n**Would be correct if** the question asked about a product of **amylase** digestion of starch.", "2": "Isomaltose is reducing and comes from branch points.\n\n**Would be correct if** the question asked about the disaccharide from **α1→6** branch points.", "3": "Cellobiose is a reducing β1→4 glucose dimer from cellulose.\n\n**Would be correct if** the question asked about the repeat unit of **cellulose**."}'),
  ('BCH-0006', 'Biochemistry', 'Biomolecules', 'Lipids', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A premature baby has respiratory distress. Which phospholipid is the main component of lung surfactant?', '["Dipalmitoyl phosphatidylcholine (lecithin)", "Sphingomyelin", "Phosphatidylinositol 4,5-bisphosphate", "Cardiolipin", "Cholesterol ester"]', 0, 0, 'Surfactant from **type II pneumocytes** is mainly **dipalmitoyl phosphatidylcholine (DPPC, lecithin)**, with phosphatidylglycerol and **surfactant proteins A–D**. It lowers **surface tension**, preventing alveolar collapse.

## Lipids to know
| Lipid | Role |
|---|---|
| **Phosphatidylcholine** | Membranes, **surfactant** |
| **Sphingomyelin** | **Myelin**; ↑ in Niemann-Pick |
| **PIP2** | Cleaved by **phospholipase C** → **IP3** + **DAG** (second messengers) |
| **Cardiolipin** | **Inner mitochondrial** membrane; antigen in **VDRL** test |
| **Gangliosides** | Neurons; GM2 in Tay-Sachs |
| **Cholesterol** | Membranes, steroid hormones, bile acids, vitamin D |

**L/S ratio > 2** in amniotic fluid = mature lungs.

> Surfactant = DPPC (lecithin) from type II pneumocytes.', '{"1": "Sphingomyelin is the comparison lipid in the L/S ratio and part of myelin.\n\n**Would be correct if** the question asked which lipid accumulates in **Niemann-Pick** disease.", "2": "PIP2 is a signalling lipid.\n\n**Would be correct if** the question asked which lipid **phospholipase C** cleaves to make IP3 and DAG.", "3": "Cardiolipin is in mitochondria and used in syphilis tests.\n\n**Would be correct if** the question asked about the antigen in the **VDRL** test.", "4": "Cholesterol esters are storage and transport forms.\n\n**Would be correct if** the question asked about lipid in the core of **LDL**."}'),
  ('BCH-0007', 'Biochemistry', 'Biomolecules', 'Nucleotides', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A man taking allopurinol for gout has a lower risk of urate stones. Which enzyme does allopurinol inhibit in purine breakdown?', '["Adenosine deaminase", "Xanthine oxidase", "HGPRT", "PRPP synthetase", "Ribonucleotide reductase"]', 1, 1, 'Purine breakdown:
```flow
AMP → IMP → inosine → hypoxanthine
GMP → guanosine → guanine → xanthine
Hypoxanthine → xanthine oxidase → xanthine → xanthine oxidase → uric acid
```

**Allopurinol** (and febuxostat) inhibit **xanthine oxidase**, lowering uric acid. Allopurinol also blocks metabolism of **azathioprine and 6-mercaptopurine** (reduce their dose).

## Enzymes of nucleotide metabolism
| Enzyme | Defect / drug |
|---|---|
| **Xanthine oxidase** | Allopurinol, febuxostat |
| **ADA** | Deficiency → **SCID** |
| **HGPRT** (purine salvage) | Deficiency → **Lesch-Nyhan**: hyperuricaemia, self-mutilation, dystonia |
| **PRPP synthetase** | Overactivity → gout |
| **Ribonucleotide reductase** | **Hydroxyurea** |
| **Thymidylate synthase** | **5-FU** |
| **Dihydrofolate reductase** | **Methotrexate**, trimethoprim |

Purines: **A, G** (two rings). Pyrimidines: **C, T, U** (one ring).

> Allopurinol blocks xanthine oxidase.', '{"0": "ADA converts adenosine to inosine; its deficiency causes SCID.\n\n**Would be correct if** the question asked about an enzyme whose loss causes **severe combined immunodeficiency**.", "2": "HGPRT salvages purines; deficiency causes Lesch-Nyhan.\n\n**Would be correct if** a boy had **self-mutilation**, dystonia and gout.", "3": "PRPP synthetase makes PRPP for nucleotide synthesis.\n\n**Would be correct if** the question asked about an **overactive** enzyme causing purine overproduction.", "4": "Ribonucleotide reductase makes deoxyribonucleotides; blocked by hydroxyurea.\n\n**Would be correct if** the question asked about the target of **hydroxyurea**."}'),
  ('BCH-0008', 'Biochemistry', 'Biomolecules', 'Membranes', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'What gives a cell membrane fluidity at low temperatures?', '["Saturated fatty acids only", "Unsaturated fatty acid chains (with cis double bonds) and cholesterol acting as a buffer", "Peripheral proteins", "Carbohydrate chains on the outside", "Peptide bonds in integral proteins"]', 1, 1, 'Membranes are a **phospholipid bilayer** with proteins and cholesterol (**fluid mosaic model**).

## Fluidity
| Factor | Effect |
|---|---|
| **Unsaturated** fatty acids (cis double bonds cause kinks) | **↑ fluidity** |
| **Saturated**, long chains | ↓ fluidity |
| **Cholesterol** | **Buffer**: reduces fluidity at high temperature, prevents stiffening at low temperature |
| Temperature | ↑ temperature → ↑ fluidity |

**Asymmetry**: **phosphatidylserine** sits on the **inner** leaflet; it flips out in **apoptosis** (signal for phagocytes) and on activated platelets.

Glycocalyx (glycoproteins, glycolipids) faces **outside**: cell recognition, blood groups.

> Unsaturated chains + cholesterol keep membranes fluid.', '{"0": "Saturated chains pack tightly and make membranes **stiffer**.\n\n**Would be correct if** the question asked what **reduces** membrane fluidity.", "2": "Peripheral proteins do not set fluidity.\n\n**Would be correct if** the question asked about proteins like **spectrin** attached to the inner surface.", "3": "Carbohydrate chains are for recognition, not fluidity.\n\n**Would be correct if** the question asked about the **glycocalyx** and ABO antigens.", "4": "Peptide bonds hold protein chains together and have no role in fluidity.\n\n**Would be correct if** the question asked about the **primary** structure of membrane proteins."}'),
  ('BCH-0009', 'Biochemistry', 'Biomolecules', 'Glycosaminoglycans', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A child has coarse facial features, corneal clouding, joint stiffness and dermatan sulfate and heparan sulfate in the urine. Which class of molecule is accumulating?', '["Glycosaminoglycans (mucopolysaccharides) in lysosomes", "Glycogen in the cytoplasm", "Sphingolipids in myelin", "Triglycerides in hepatocytes", "Cholesterol esters in macrophages"]', 0, 0, '**Glycosaminoglycans (GAGs)** are long unbranched chains of repeating **disaccharides** (an amino sugar + uronic acid), highly **negatively charged** (sulfate, carboxyl) → attract water, cushioning tissues. Attached to core proteins they form **proteoglycans**.

**Mucopolysaccharidoses**: lysosomal enzyme defects that block GAG breakdown.

| Disease | Enzyme | Inheritance | Clues |
|---|---|---|---|
| **Hurler** | **α-L-iduronidase** | AR | **Corneal clouding**, gargoyle face, hepatosplenomegaly, ID |
| **Hunter** | **Iduronate-2-sulfatase** | **X-linked** | **No corneal clouding**, aggressive behaviour |

## Main GAGs
| GAG | Where |
|---|---|
| **Hyaluronic acid** | Synovial fluid, vitreous; **not sulfated**, no core protein |
| Chondroitin sulfate | Cartilage |
| Keratan sulfate | Cornea, cartilage |
| Dermatan sulfate | Skin, vessels, heart valves |
| **Heparin** | Mast cells (anticoagulant) |
| Heparan sulfate | Basement membranes |

> Coarse face + corneal clouding + urinary dermatan/heparan sulfate = Hurler (GAGs).', '{"1": "Glycogen storage disease gives hypoglycaemia or muscle symptoms, not GAGs in urine.\n\n**Would be correct if** the child had **fasting hypoglycaemia** and a big liver (von Gierke).", "2": "Sphingolipidoses (Tay-Sachs, Gaucher) store sphingolipids.\n\n**Would be correct if** the child had a **cherry-red spot** and neurodegeneration.", "3": "Triglyceride accumulation is fatty liver.\n\n**Would be correct if** the question asked about **alcohol** or kwashiorkor.", "4": "Cholesterol esters accumulate in foam cells and Wolman disease.\n\n**Would be correct if** the question asked about **atherosclerotic** foam cells."}'),
  ('BCH-0010', 'Biochemistry', 'Biomolecules', 'Fibrous proteins: elastin', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Elastic recoil of the lungs and large arteries depends on elastin. Which feature of elastin gives it this rubber-like stretch?', '["Triple helix with glycine every third residue", "Desmosine cross-links between lysine residues of many chains, around a fibrillin scaffold", "Disulfide-rich β-sheets", "Haem groups", "High hydroxylysine glycosylation"]', 1, 1, '**Elastin**: rich in **glycine, proline, alanine, valine**; little hydroxyproline and **no hydroxylysine**. Lysine side chains of several tropoelastin molecules join into **desmosine** cross-links (made by **lysyl oxidase**), forming a rubbery network that stretches and recoils. It is laid down on a **fibrillin** microfibril scaffold.

## Diseases
| Disorder | Defect |
|---|---|
| **Marfan** | **Fibrillin-1** |
| **Emphysema** | **Elastase** excess (smoking, α1-antitrypsin deficiency) destroys elastin |
| **Williams syndrome** | Elastin gene deletion → supravalvular aortic stenosis |
| Cutis laxa | Elastin or related genes |

> Elastin: desmosine cross-links on a fibrillin scaffold.', '{"0": "Glycine every third residue in a triple helix is **collagen**.\n\n**Would be correct if** the question asked about the structure giving **tensile strength** to tendons and bone.", "2": "Disulfide-rich structures describe keratin or some other proteins.\n\n**Would be correct if** the question asked about **hair keratin**.", "3": "Haem is in haemoglobin, myoglobin and cytochromes.\n\n**Would be correct if** the question asked about **oxygen-binding** proteins.", "4": "Hydroxylysine glycosylation is a collagen feature.\n\n**Would be correct if** the question asked about a step in **collagen** synthesis."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0011', 'Biochemistry', 'Enzymes', 'Enzyme kinetics', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A drug increases the apparent Km of an enzyme but does not change Vmax. On a Lineweaver-Burk plot, the lines intersect on the y-axis. What type of inhibitor is it?', '["Competitive inhibitor", "Non-competitive inhibitor", "Uncompetitive inhibitor", "Irreversible inhibitor", "Allosteric activator"]', 0, 0, 'A **competitive inhibitor** resembles the substrate and binds the **active site**. More substrate can outcompete it, so **Vmax is unchanged** but more substrate is needed for half-maximal velocity: **Km ↑**. Lines cross on the **y-axis** (1/Vmax same).

## Inhibitors
| Type | Binds | Km | Vmax | Lineweaver-Burk |
|---|---|---|---|---|
| **Competitive** | Active site | **↑** | Same | Cross on **y-axis** |
| **Non-competitive** | Elsewhere (E or ES) | Same | **↓** | Cross on **x-axis** |
| **Uncompetitive** | ES complex only | ↓ | ↓ | **Parallel** lines |
| **Irreversible** | Covalent | — | ↓ | Like non-competitive |

**Km** = substrate concentration at half Vmax; **low Km = high affinity**.

**Examples**: methotrexate (DHFR), statins (HMG-CoA reductase), ethanol vs methanol at alcohol dehydrogenase (competitive); aspirin on COX (**irreversible**).

> Competitive: Km ↑, Vmax same, cross on y-axis.', '{"1": "Non-competitive inhibitors lower Vmax with unchanged Km, and lines cross on the x-axis.\n\n**Would be correct if** **Vmax fell** and Km stayed the same.", "2": "Uncompetitive inhibitors lower both Km and Vmax, giving parallel lines.\n\n**Would be correct if** the plot showed **parallel** lines.", "3": "Irreversible inhibitors permanently inactivate enzyme, lowering Vmax.\n\n**Would be correct if** the drug were **aspirin** acetylating COX.", "4": "An activator increases activity rather than raising Km with no other change.\n\n**Would be correct if** the question asked about **fructose-2,6-bisphosphate** stimulating PFK-1."}'),
  ('BCH-0012', 'Biochemistry', 'Enzymes', 'Enzyme regulation', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Which enzyme catalyses the rate-limiting (committed) step of glycolysis?', '["Hexokinase", "Pyruvate kinase", "Glyceraldehyde-3-phosphate dehydrogenase", "Phosphofructokinase-1", "Aldolase"]', 3, 3, '**Phosphofructokinase-1 (PFK-1)** converts fructose-6-phosphate to fructose-1,6-bisphosphate: the **committed, rate-limiting** step.

## Rate-limiting enzymes
| Pathway | Enzyme | Activated by | Inhibited by |
|---|---|---|---|
| **Glycolysis** | **PFK-1** | **AMP, fructose-2,6-BP** | **ATP, citrate** |
| Gluconeogenesis | **Fructose-1,6-bisphosphatase** | ATP | AMP, F-2,6-BP |
| TCA cycle | **Isocitrate dehydrogenase** | ADP | ATP, NADH |
| Glycogen synthesis | **Glycogen synthase** | Insulin, G6P | Glucagon, adrenaline |
| Glycogenolysis | **Glycogen phosphorylase** | Glucagon, adrenaline, AMP | Insulin, ATP |
| HMP shunt | **G6PD** | NADP+ | NADPH |
| Fatty acid synthesis | **Acetyl-CoA carboxylase** | Insulin, citrate | Glucagon, palmitoyl-CoA |
| β-oxidation | **CPT-1** | | **Malonyl-CoA** |
| Cholesterol synthesis | **HMG-CoA reductase** | Insulin | Cholesterol, glucagon, **statins** |
| Urea cycle | **CPS-I** | **N-acetylglutamate** | |
| Haem synthesis | **ALA synthase** | | Haem |
| Purine synthesis | Glutamine-PRPP amidotransferase | | AMP, GMP |

> Glycolysis: PFK-1 (AMP, F-2,6-BP up; ATP, citrate down).', '{"0": "Hexokinase traps glucose in cells but is not the committed step.\n\n**Would be correct if** the question asked which glycolytic enzyme is **inhibited by its product**, glucose-6-phosphate.", "1": "Pyruvate kinase is a regulated, irreversible step but not the committed one.\n\n**Would be correct if** the question asked which deficiency causes **haemolytic anaemia** with low ATP in red cells.", "2": "G3P dehydrogenase makes NADH and is not rate-limiting.\n\n**Would be correct if** the question asked about the glycolytic step inhibited by **arsenate** or that produces NADH.", "4": "Aldolase splits fructose-1,6-bisphosphate and is not rate-limiting.\n\n**Would be correct if** the question asked about **aldolase B** deficiency in fructose intolerance."}'),
  ('BCH-0013', 'Biochemistry', 'Enzymes', 'Coenzymes', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A malnourished alcoholic develops lactic acidosis. Pyruvate dehydrogenase, α-ketoglutarate dehydrogenase and transketolase are all impaired. Which cofactor is deficient?', '["Pyridoxal phosphate (vitamin B6)", "Biotin", "Cobalamin (vitamin B12)", "Tetrahydrofolate", "Thiamine pyrophosphate (vitamin B1)"]', 0, 4, '**Thiamine pyrophosphate (TPP)** is the cofactor for:
- **Pyruvate dehydrogenase** (pyruvate → acetyl-CoA)
- **α-Ketoglutarate dehydrogenase** (TCA cycle)
- **Branched-chain ketoacid dehydrogenase**
- **Transketolase** (HMP shunt; **red cell transketolase** activity is a test)

Lack of B1 → glucose cannot enter the TCA cycle → **lactic acidosis**, ATP ↓, especially in brain and heart. Giving **glucose before thiamine** can precipitate **Wernicke encephalopathy**.

## PDH complex cofactors ("Tender Loving Care For Nancy")
**T**hiamine (B1), **L**ipoic acid, **C**oA (B5), **F**AD (B2), **N**AD (B3). **Arsenic** inhibits lipoic acid.

## Other coenzymes
| Coenzyme | Role |
|---|---|
| **Pyridoxal phosphate (B6)** | **Transamination**, decarboxylation, ALA synthase |
| **Biotin** | **Carboxylations** (pyruvate carboxylase, acetyl-CoA carboxylase) |
| **B12** | Methionine synthase, methylmalonyl-CoA mutase |
| **THF (folate)** | One-carbon transfers |

> PDH, α-KGDH, transketolase all need thiamine.', '{"0": "B6 is needed for transamination and decarboxylation.\n\n**Would be correct if** the patient on **isoniazid** developed neuropathy and sideroblastic anaemia.", "1": "Biotin is the cofactor for carboxylases.\n\n**Would be correct if** a patient eating many **raw egg whites** (avidin) had dermatitis and alopecia.", "2": "B12 is for methionine synthase and methylmalonyl-CoA mutase.\n\n**Would be correct if** the patient had **megaloblastic anaemia** with high methylmalonic acid.", "3": "Folate carries one-carbon units for DNA synthesis.\n\n**Would be correct if** the patient had megaloblastic anaemia with **normal methylmalonic acid**."}'),
  ('BCH-0014', 'Biochemistry', 'Enzymes', 'Isoenzymes and clinical enzymology', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Which enzyme is the most specific blood marker for acute pancreatitis?', '["Amylase", "Alkaline phosphatase", "Lipase", "Creatine kinase-MB", "Gamma-glutamyl transferase"]', 2, 2, '**Lipase** is more **specific** for pancreatitis than amylase and stays raised longer. **Amylase** also rises with salivary disease, bowel ischaemia or perforation, ectopic pregnancy, renal failure and macroamylasaemia. Levels > 3× normal support the diagnosis.

## Clinical enzymes
| Enzyme | Main use |
|---|---|
| **Lipase**, amylase | **Pancreatitis** |
| **Troponin I/T** | **Myocardial injury** (most specific) |
| CK-MB | MI (re-infarction) |
| CK-MM | Skeletal muscle (rhabdomyolysis, dystrophy) |
| **ALT** | **Liver** (more specific than AST) |
| AST | Liver, heart, muscle; AST:ALT > 2 in alcohol |
| **ALP** | **Bone** (osteoblasts) and **cholestasis**; placental in pregnancy |
| **GGT** | Liver (cholestasis, **alcohol**); confirms hepatic ALP |
| **Acid phosphatase** | Prostate (old); TRAP in hairy cell |
| LDH | Haemolysis, tumour bulk |

**Isoenzymes**: same reaction, different structure and tissue (LDH1 heart, LDH5 liver/muscle; CK-MB heart).

> Pancreatitis: lipase (more specific than amylase).', '{"0": "Amylase rises in pancreatitis but also in salivary and bowel disease.\n\n**Would be correct if** the question asked about an enzyme raised in **mumps parotitis**.", "1": "ALP is a marker of bone and biliary disease.\n\n**Would be correct if** the patient had **obstructive jaundice** or Paget disease.", "3": "CK-MB marks myocardial injury.\n\n**Would be correct if** the question asked about detecting **re-infarction** a few days after an MI.", "4": "GGT marks liver disease and alcohol use.\n\n**Would be correct if** the question asked how to confirm that a high ALP comes from the **liver**."}'),
  ('BCH-0015', 'Biochemistry', 'Enzymes', 'Enzyme poisons', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A farmer is brought in with pinpoint pupils, salivation, sweating, bronchorrhoea, diarrhoea and muscle fasciculations after spraying pesticide. Which enzyme is inhibited?', '["Cytochrome c oxidase", "Monoamine oxidase", "Acetylcholinesterase (irreversible phosphorylation by organophosphate)", "Carbonic anhydrase", "Na+-K+ ATPase"]', 2, 2, '**Organophosphates** (pesticides, nerve agents) **phosphorylate** the active site serine of **acetylcholinesterase** → **irreversible** inhibition → ACh builds up at muscarinic and nicotinic synapses. A very common poisoning in rural Pakistan.

## Features
| Receptor | Signs |
|---|---|
| **Muscarinic** (DUMBELS) | **D**iarrhoea, **U**rination, **M**iosis, **B**ronchorrhoea/bradycardia, **E**mesis, **L**acrimation, **S**alivation/sweating |
| **Nicotinic** | **Fasciculations**, weakness, paralysis (respiratory failure) |
| CNS | Confusion, seizures, coma |

**Treatment**: **atropine** (muscarinic block; titrate to dry secretions) + **pralidoxime** (reactivates the enzyme if given before "**ageing**").

## Other enzyme poisons
| Poison | Target |
|---|---|
| **Cyanide, CO, azide, H2S** | **Cytochrome c oxidase** (complex IV) |
| **Arsenic** | Lipoic acid (PDH) |
| **Lead** | ALA dehydratase, ferrochelatase |
| **Fluoride** | **Enolase** |
| **Methanol** | Alcohol dehydrogenase → formic acid (blindness); fomepizole |

> SLUDGE + miosis + fasciculations = organophosphate → atropine + pralidoxime.', '{"0": "Cytochrome oxidase inhibition (cyanide) causes lactic acidosis and collapse, not cholinergic signs.\n\n**Would be correct if** a patient from a **house fire** had severe lactic acidosis and bright red venous blood.", "1": "MAO inhibition raises monoamines (hypertensive crisis with tyramine).\n\n**Would be correct if** a patient on **phenelzine** ate aged cheese and had a hypertensive crisis.", "3": "Carbonic anhydrase inhibition causes metabolic acidosis (acetazolamide).\n\n**Would be correct if** the patient took **acetazolamide** for altitude sickness and had acidosis.", "4": "Na+-K+ ATPase inhibition is digoxin''s action.\n\n**Would be correct if** the patient had **digoxin toxicity** with yellow vision and arrhythmias."}'),
  ('BCH-0016', 'Biochemistry', 'Enzymes', 'Mechanisms of catalysis', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'How do enzymes increase the rate of a reaction?', '["They make the ΔG of the reaction more negative", "They shift the equilibrium towards products", "They are consumed in the reaction", "They lower the activation energy without changing the overall free energy change (ΔG)", "They raise the activation energy"]', 3, 3, 'Enzymes **lower the activation energy** by stabilising the **transition state**, so the reaction reaches **equilibrium faster**. They do **not** change **ΔG**, the **equilibrium constant**, or the final ratio of products to substrates, and they are **not consumed**.

## Factors affecting enzyme activity
| Factor | Effect |
|---|---|
| Substrate concentration | Rate rises to **Vmax** (saturation) |
| **Temperature** | Rises to optimum, then **denaturation** |
| **pH** | Optimum (pepsin ~2, trypsin ~8) |
| Cofactors, inhibitors | |

**Thermodynamics vs kinetics**: ΔG decides **whether** a reaction can proceed (negative = spontaneous); activation energy decides **how fast**.

> Enzymes lower activation energy; ΔG and equilibrium unchanged.', '{"0": "Enzymes do not change ΔG.\n\n**Would be correct if** the question asked what **coupling** a reaction to ATP hydrolysis does to the overall ΔG.", "1": "Enzymes speed approach to equilibrium but do not shift it.\n\n**Would be correct if** the question asked what **removing products** does (Le Chatelier).", "2": "Enzymes are regenerated at the end of each cycle.\n\n**Would be correct if** the question asked about **suicide inhibitors**, which are consumed with the enzyme.", "4": "Raising activation energy would slow the reaction.\n\n**Would be correct if** the question asked what **inhibitors** effectively do to the reaction rate."}'),
  ('BCH-0017', 'Biochemistry', 'Enzymes', 'Zymogens', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Which enzyme in the duodenum activates trypsinogen, starting the activation of other pancreatic zymogens?', '["Pepsin", "Chymotrypsin", "Carboxypeptidase", "Enteropeptidase (enterokinase) from the duodenal brush border", "Amylase"]', 3, 3, 'Pancreatic proteases are secreted as inactive **zymogens** to protect the pancreas. In the duodenum, **enteropeptidase** (brush border) converts **trypsinogen → trypsin**. Trypsin then activates **chymotrypsinogen, procarboxypeptidase, proelastase, prophospholipase** and more trypsinogen.

Premature activation **inside the pancreas** (alcohol, gallstone obstruction, **PRSS1** mutation, **SPINK1** loss) causes **acute pancreatitis**: autodigestion.

## Zymogens
| Zymogen | Activator |
|---|---|
| **Pepsinogen** | **HCl** (and pepsin) |
| **Trypsinogen** | **Enteropeptidase** |
| Others in pancreatic juice | **Trypsin** |
| **Prothrombin, fibrinogen** (clotting) | Upstream factors |

> Enteropeptidase → trypsin → activates the other pancreatic zymogens.', '{"0": "Pepsin works in the stomach and is inactivated in the duodenum.\n\n**Would be correct if** the question asked which enzyme activates **pepsinogen** along with acid.", "1": "Chymotrypsin is activated by trypsin, not the other way around.\n\n**Would be correct if** the question asked about a protease that cleaves after **aromatic** amino acids.", "2": "Carboxypeptidase removes C-terminal amino acids after activation by trypsin.\n\n**Would be correct if** the question asked about a **zinc**-dependent exopeptidase.", "4": "Amylase digests starch, not proteins.\n\n**Would be correct if** the question asked about a pancreatic enzyme secreted in **active** form."}'),
  ('BCH-0018', 'Biochemistry', 'Enzymes', 'Allosteric enzymes', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'An allosteric enzyme shows a sigmoid curve of velocity against substrate concentration. Which statement explains this?', '["It follows simple Michaelis-Menten kinetics", "It has only one active site and no regulatory sites", "It has several subunits and binding at one site changes the affinity of others (cooperativity)", "Its Km cannot be changed by effectors", "It is always irreversibly inhibited by its product"]', 2, 2, '**Allosteric enzymes** are usually **multi-subunit**. Substrate binding or **effector** binding at a separate **regulatory site** changes the shape and affinity of other sites (**cooperativity**) → **sigmoid** curve (like haemoglobin). They usually catalyse **rate-limiting** steps and are controlled by **feedback**.

| | Michaelis-Menten enzyme | Allosteric enzyme |
|---|---|---|
| Curve | **Hyperbolic** | **Sigmoid** |
| Subunits | Often one | Several |
| Regulation | Mostly by substrate | **Activators and inhibitors** shift the curve |

**Examples**: **PFK-1** (ATP inhibits, AMP activates), **aspartate transcarbamoylase**, **carbamoyl phosphate synthetase I** (N-acetylglutamate activates), acetyl-CoA carboxylase (citrate activates).

**Feedback inhibition**: the final product inhibits the first committed enzyme (e.g. CTP inhibits ATCase).

> Sigmoid kinetics = allosteric, multi-subunit, cooperative.', '{"0": "Michaelis-Menten enzymes give a **hyperbolic** curve.\n\n**Would be correct if** the curve were **hyperbolic** with a single substrate site.", "1": "Allosteric enzymes have regulatory sites by definition.\n\n**Would be correct if** the question described a **simple** single-site enzyme.", "3": "Allosteric effectors do change apparent affinity (K0.5).\n\n**Would be correct if** the question asked about a **non-competitive** inhibitor, which leaves Km unchanged.", "4": "Product inhibition of allosteric enzymes is usually reversible.\n\n**Would be correct if** the question asked about **suicide** inhibition (e.g. by aspirin or allopurinol''s oxypurinol)."}'),
  ('BCH-0019', 'Biochemistry', 'Enzymes', 'Covalent modification', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'After a meal, insulin activates protein phosphatases in the liver. What happens to glycogen synthase and glycogen phosphorylase?', '["Both are phosphorylated and activated", "Synthase is phosphorylated and activated; phosphorylase is dephosphorylated and inactivated", "Both are dephosphorylated and inactivated", "Glycogen synthase is dephosphorylated and activated; phosphorylase is dephosphorylated and inactivated", "Neither is affected"]', 3, 3, '**Phosphorylation** is the main **covalent modification** controlling metabolic enzymes.

## Fed versus fasting
| State | Hormone | Kinases / phosphatases | Effect |
|---|---|---|---|
| **Fed** | **Insulin** | **Phosphatases** active (dephosphorylate) | **Glycogen synthase ON**, phosphorylase OFF, PFK-2 ON, acetyl-CoA carboxylase ON |
| **Fasting** | **Glucagon**, adrenaline | **cAMP → PKA** (phosphorylate) | **Phosphorylase ON**, synthase OFF, F-1,6-BPase ON, hormone-sensitive lipase ON |

Rule of thumb: in the **fasting (glucagon) state**, **phosphorylation** turns **catabolic** enzymes **on** and anabolic ones **off**. Exceptions exist (e.g. phosphorylated HMG-CoA reductase is inactive, fitting the rule).

```flow
Glucagon → receptor → Gs → adenylyl cyclase → cAMP → PKA
PKA → phosphorylase kinase → phosphorylase a (active) → glycogen breakdown
PKA → glycogen synthase-P (inactive)
Insulin → protein phosphatase-1 → reverses both
```

> Insulin: dephosphorylation → synthesis on, breakdown off.', '{"0": "Phosphorylation (fasting) activates phosphorylase but **inactivates** synthase.\n\n**Would be correct if** the question asked about phosphorylase in the **fasting** state only.", "1": "Phosphorylated glycogen synthase is **inactive**.\n\n**Would be correct if** the labels were reversed: synthase dephosphorylated active, phosphorylase phosphorylated active.", "2": "Dephosphorylated glycogen synthase is **active**.\n\n**Would be correct if** the question asked only about **phosphorylase** after insulin.", "4": "Insulin clearly regulates both.\n\n**Would be correct if** the question asked about **muscle** glycogen phosphorylase being activated by **AMP** independent of hormones."}'),
  ('BCH-0020', 'Biochemistry', 'Enzymes', 'Enzymes in diagnosis of genetic disease', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A newborn develops lethargy, vomiting and hyperammonaemia on day 3. Plasma citrulline is very low and urinary orotic acid is low. Which enzyme is most likely deficient?', '["Ornithine transcarbamylase", "Argininosuccinate synthetase", "Arginase", "Glutaminase", "Carbamoyl phosphate synthetase I"]', 0, 4, 'The **urea cycle** removes ammonia:
```flow
NH3 + CO2 + 2 ATP → CPS-I (needs N-acetylglutamate) → carbamoyl phosphate
Carbamoyl phosphate + ornithine → OTC → citrulline
Citrulline + aspartate → argininosuccinate synthetase → argininosuccinate
→ argininosuccinate lyase → arginine + fumarate
Arginine → arginase → urea + ornithine
```

## Telling defects apart
| Defect | Citrulline | Orotic acid | Notes |
|---|---|---|---|
| **CPS-I** | **↓** | **Normal / ↓** | AR |
| **OTC** (most common) | ↓ | **↑↑** (carbamoyl phosphate spills into pyrimidine pathway) | **X-linked** |
| ASS (citrullinaemia) | **↑↑** | Mild ↑ | |
| Arginase | | | **Spastic diplegia**, high arginine, less hyperammonaemia |

**Orotic acid ↑ + hyperammonaemia** = OTC; **orotic aciduria without hyperammonaemia** = UMP synthase deficiency (megaloblastic anaemia, responds to uridine).

Treatment: low protein, **sodium benzoate / phenylbutyrate**, arginine, haemodialysis.

> Hyperammonaemia + low citrulline + low orotic acid = CPS-I.', '{"0": "OTC deficiency gives **high orotic acid**.\n\n**Would be correct if** urinary **orotic acid were very high** in a boy with hyperammonaemia.", "1": "ASS deficiency gives **very high citrulline**.\n\n**Would be correct if** **citrulline were markedly raised** (citrullinaemia).", "2": "Arginase deficiency presents with progressive spasticity and high arginine.\n\n**Would be correct if** a child had **spastic diplegia** and high plasma arginine.", "3": "Glutaminase releases ammonia from glutamine in the kidney; its deficiency is not a classic urea cycle defect.\n\n**Would be correct if** the question asked about **renal ammoniagenesis** in acidosis."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Biochemistry', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BCH-0001' AND 'BCH-0020';

INSERT INTO question_counters (prefix, n) VALUES ('BCH', 20) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 20);
