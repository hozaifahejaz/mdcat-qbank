-- PGET Paper I and FCPS Part 1: Biochemistry, Vitamins and minerals, 20 questions (BCH-0101 to BCH-0120).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0101', 'Biochemistry', 'Vitamins and minerals', 'Water-soluble vitamins', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 62-year-old woman has tiredness, tingling in her feet and an unsteady gait that worsens in the dark. She has a smooth red tongue, loss of vibration and joint position sense in the legs, and a positive Romberg test. MCV is 112 fL. Which pair of laboratory results would confirm the most likely deficiency?', '["Normal methylmalonic acid and raised homocysteine", "Raised methylmalonic acid and low homocysteine", "Raised methylmalonic acid and raised homocysteine", "Low methylmalonic acid and normal homocysteine", "Raised orotic acid and normal homocysteine"]', 2, 2, 'This is **vitamin B12 (cobalamin) deficiency** with **subacute combined degeneration** (dorsal columns + lateral corticospinal tracts). B12 is the cofactor for **two** enzymes, so **both** metabolites rise.

```flow
B12 ↓
→ methionine synthase ↓ (homocysteine → methionine) → HOMOCYSTEINE ↑
  → methyl-THF trapped ("folate trap") → DNA synthesis ↓ → megaloblastic anaemia
→ methylmalonyl-CoA mutase ↓ → METHYLMALONIC ACID ↑
  → abnormal myelin fatty acids → SACD, neuropathy
```

## B12 vs folate deficiency
| Feature | **B12** | **Folate** |
|---|---|---|
| Megaloblastic anaemia | Yes | Yes |
| **Homocysteine** | ↑ | ↑ |
| **Methylmalonic acid** | **↑** | **Normal** |
| **Neurological signs** | **Yes** (SACD, neuropathy, dementia) | No |
| Stores | 3–5 years | ~3 months |
| Common causes | **Pernicious anaemia**, ileal disease, vegans, metformin | Poor diet, alcohol, pregnancy, methotrexate, phenytoin |

**Never give folate alone** in B12 deficiency: it corrects the anaemia but lets the neurological damage progress.

> MMA + homocysteine both up = B12. Homocysteine alone = folate.', '{"0": "Raised homocysteine with normal methylmalonic acid points to folate deficiency, which does not cause posterior column signs.\n\n**Would be correct if** an alcoholic with poor diet had **megaloblastic anaemia but no neurological signs**.", "1": "B12 deficiency raises homocysteine; it does not lower it.\n\n**Would be correct if** the question asked about a rare **isolated methylmalonyl-CoA mutase defect** with normal methionine synthase.", "3": "Low methylmalonic acid has no meaning in this setting; it would argue against B12 deficiency.\n\n**Would be correct if** the patient had a **non-megaloblastic macrocytosis**, for example from alcohol or hypothyroidism.", "4": "Raised orotic acid indicates UMP synthase or urea cycle defects, not B12 deficiency.\n\n**Would be correct if** an infant had **megaloblastic anaemia not responding to B12 or folate**."}'),
  ('BCH-0102', 'Biochemistry', 'Vitamins and minerals', 'Water-soluble vitamins', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 45-year-old man had his terminal ileum resected for Crohn disease 4 years ago. He now has macrocytic anaemia and numb feet. Why does this surgery cause his deficiency?', '["Intrinsic factor is made in the terminal ileum", "Folate is absorbed only in the terminal ileum", "The terminal ileum stores vitamin B12", "R-binder (haptocorrin) is secreted by the terminal ileum", "The B12-intrinsic factor complex is absorbed only in the terminal ileum"]', 0, 4, 'B12 absorption is a multi-step process, ending with uptake of the **B12–intrinsic factor complex** by **cubilin receptors in the terminal ileum**.

```flow
Food B12 (bound to protein) → stomach acid + pepsin release it
→ binds R-binder (haptocorrin, from saliva)
→ duodenum: pancreatic proteases digest R-binder
→ B12 binds INTRINSIC FACTOR (from gastric PARIETAL cells)
→ TERMINAL ILEUM: cubilin receptor absorbs the complex
→ transcobalamin II carries B12 in blood → liver stores (years)
```

## Causes of B12 deficiency by step
| Step | Cause |
|---|---|
| Intake | **Strict vegans** |
| Release from food | Achlorhydria, PPIs, elderly |
| **Intrinsic factor** | **Pernicious anaemia** (anti-IF and anti-parietal cell antibodies), gastrectomy |
| Pancreatic proteases | Chronic pancreatitis |
| Competition | **Diphyllobothrium latum**, bacterial overgrowth (blind loop) |
| **Terminal ileum** | **Crohn disease, ileal resection**, TB |
| Drug | **Metformin** |

Folate is absorbed in the **jejunum**; iron in the **duodenum**.

> B12–IF complex is absorbed in the terminal ileum.', '{"0": "Intrinsic factor comes from gastric parietal cells, not the ileum.\n\n**Would be correct if** the question asked why **total gastrectomy** or pernicious anaemia causes B12 deficiency.", "1": "Folate is absorbed mainly in the jejunum.\n\n**Would be correct if** the question asked where **folate** is absorbed, which is affected in coeliac disease.", "2": "B12 is stored mainly in the liver, which is why deficiency takes years to appear.\n\n**Would be correct if** the question asked where **B12 is stored**.", "3": "R-binder (haptocorrin) comes from salivary glands and protects B12 in the stomach.\n\n**Would be correct if** the question asked which protein **protects B12 from stomach acid**."}'),
  ('BCH-0103', 'Biochemistry', 'Vitamins and minerals', 'Fat-soluble vitamins', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 3-year-old child from a poor rural family has difficulty seeing at dusk. Examination shows dry conjunctivae with foamy, triangular grey patches on the bulbar conjunctiva lateral to the cornea. The child has had frequent measles-like illnesses and diarrhoea. Which vitamin is deficient?', '["Vitamin A", "Vitamin B2 (riboflavin)", "Vitamin D", "Vitamin E", "Vitamin C"]', 0, 0, '**Vitamin A (retinol)** deficiency. Retinal (11-cis-retinal) combines with opsin to form **rhodopsin** in rods, so deficiency causes **night blindness** first. Vitamin A also maintains **epithelia**, so the conjunctiva becomes dry and keratinised (**Bitot spots**).

## Vitamin A deficiency: eye signs (WHO order)
```flow
Night blindness (XN)
→ conjunctival xerosis (X1A) → Bitot spots (X1B)
→ corneal xerosis (X2)
→ keratomalacia, corneal ulcer (X3) → blindness
```

## Vitamin A
| Feature | Detail |
|---|---|
| Functions | Vision (rhodopsin), epithelial differentiation, **immunity** |
| Deficiency | Night blindness, Bitot spots, keratomalacia, **severe measles**, infections, follicular hyperkeratosis |
| **Toxicity** | Raised intracranial pressure (headache, papilloedema), hepatotoxicity, alopecia, bone pain |
| **Teratogen** | **Isotretinoin** (needs contraception) |
| Uses | **Measles** (WHO), acute promyelocytic leukaemia (**ATRA**) |

> Night blindness + Bitot spots = vitamin A.', '{"1": "Riboflavin deficiency causes angular stomatitis, cheilosis, magenta tongue and corneal vascularisation, not night blindness.\n\n**Would be correct if** the child had **cracks at the corners of the mouth and a magenta tongue**.", "2": "Vitamin D deficiency causes rickets: bowed legs, rachitic rosary and wide wrists.\n\n**Would be correct if** the child had **bowed legs, frontal bossing and widened wrists**.", "3": "Vitamin E deficiency causes haemolysis, ataxia and retinopathy, mainly with fat malabsorption.\n\n**Would be correct if** a child with **cystic fibrosis** developed ataxia and loss of proprioception.", "4": "Vitamin C deficiency causes scurvy: bleeding gums, perifollicular haemorrhage and poor wound healing.\n\n**Would be correct if** the child had **bleeding gums and painful swollen legs** from subperiosteal haemorrhage."}'),
  ('BCH-0104', 'Biochemistry', 'Vitamins and minerals', 'Fat-soluble vitamins', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 50-year-old man on haemodialysis for chronic kidney disease has bone pain, a low serum calcium, a high phosphate and a raised PTH. His serum 25-hydroxyvitamin D is normal. Which step of vitamin D activation has failed?', '["25-Hydroxylation in the liver", "Formation of cholecalciferol in the skin by UVB light", "Absorption of vitamin D in the small intestine", "1α-Hydroxylation in the proximal tubule", "24-Hydroxylation in the kidney"]', 3, 3, 'The kidney''s **1α-hydroxylase** (in the **proximal tubule**) converts 25(OH)D to the active hormone **1,25-(OH)2D (calcitriol)**. In CKD, functioning renal mass falls and **phosphate retention (via FGF23)** inhibits the enzyme, so calcitriol falls.

```flow
Skin: 7-dehydrocholesterol + UVB → cholecalciferol (D3)
Liver: 25-hydroxylase → 25(OH)D (storage form; best test of status)
Kidney: 1α-hydroxylase → 1,25(OH)2D (ACTIVE)
   ↑ by PTH, low Ca, low PO4
   ↓ by FGF23, high PO4, calcitriol itself
CKD → 1α-hydroxylase ↓ → calcitriol ↓ → gut Ca absorption ↓ → Ca ↓ → PTH ↑
→ secondary hyperparathyroidism + renal osteodystrophy
```

## Treatment in CKD
Give **active** vitamin D (**alfacalcidol** or **calcitriol**), because plain vitamin D cannot be activated. Also phosphate binders.

## Other causes of high 1,25(OH)2D
**Sarcoidosis**, TB and lymphomas: macrophages make 1α-hydroxylase → **hypercalcaemia**.

> CKD: kidney 1α-hydroxylase fails, so give alfacalcidol or calcitriol.', '{"0": "25-Hydroxylation occurs in the liver, and his normal 25(OH)D shows it is working.\n\n**Would be correct if** he had **severe liver failure** with low 25(OH)D despite adequate intake.", "1": "Skin synthesis is fine, because 25(OH)D is normal.\n\n**Would be correct if** a woman who is **fully covered and rarely outdoors** had low 25(OH)D.", "2": "Poor absorption would also lower 25(OH)D, which is normal here.\n\n**Would be correct if** a patient with **coeliac disease or pancreatic insufficiency** had low 25(OH)D.", "4": "24-Hydroxylation inactivates vitamin D; its failure would cause high, not low, active vitamin D.\n\n**Would be correct if** an infant had **hypercalcaemia** from CYP24A1 mutation (idiopathic infantile hypercalcaemia)."}'),
  ('BCH-0105', 'Biochemistry', 'Vitamins and minerals', 'Fat-soluble vitamins', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 70-year-old man on warfarin for atrial fibrillation has an INR of 7.5 and bruising. Warfarin prevents the activation of several clotting factors. Which enzyme does warfarin inhibit?', '["γ-Glutamyl carboxylase", "Antithrombin III", "Vitamin K epoxide reductase", "Thrombin directly", "Factor Xa directly"]', 2, 2, 'Vitamin K is the cofactor for **γ-glutamyl carboxylase**, which carboxylates glutamate residues on **factors II, VII, IX, X** and **proteins C and S**, letting them bind calcium. In the reaction, vitamin K is oxidised to the **epoxide**, which **vitamin K epoxide reductase (VKORC1)** must recycle. **Warfarin blocks VKORC1**.

```flow
Reduced vitamin K → (γ-glutamyl carboxylase) → carboxylated factors II, VII, IX, X, C, S
Vitamin K → vitamin K epoxide
Epoxide → (VKORC1) → reduced vitamin K  ✗ blocked by WARFARIN
→ non-functional clotting factors → INR ↑
```

## Reversal of warfarin
| Situation | Action |
|---|---|
| INR high, no bleeding | Withhold warfarin ± oral vitamin K |
| **Major bleeding** | **IV vitamin K** + **prothrombin complex concentrate** (or FFP) |

Factor VII has the **shortest half-life**, so the INR rises first. Protein C falls early too, causing early **warfarin skin necrosis** (hence heparin bridging).

> Warfarin blocks vitamin K epoxide reductase (VKORC1).', '{"0": "γ-Glutamyl carboxylase is the enzyme vitamin K serves; warfarin acts on the recycling step.\n\n**Would be correct if** the question asked which enzyme **actually carboxylates** the clotting factors.", "1": "Antithrombin III is the target that heparin **enhances**, not inhibits.\n\n**Would be correct if** the question asked how **heparin** works.", "3": "Direct thrombin inhibition is how dabigatran and argatroban act.\n\n**Would be correct if** the drug were **dabigatran**, reversed by idarucizumab.", "4": "Direct factor Xa inhibition is how rivaroxaban and apixaban act.\n\n**Would be correct if** the drug were **apixaban or rivaroxaban**, reversed by andexanet alfa."}'),
  ('BCH-0106', 'Biochemistry', 'Vitamins and minerals', 'Fat-soluble vitamins', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 16-year-old with cystic fibrosis and poor adherence to pancreatic enzymes develops an unsteady gait, absent ankle reflexes and loss of vibration and position sense. Haemoglobin is normal, MCV is normal and serum B12 is normal. Red cells show increased haemolysis with hydrogen peroxide. Which vitamin is deficient?', '["Vitamin B12", "Vitamin E", "Vitamin A", "Vitamin K", "Thiamine"]', 1, 1, '**Vitamin E (α-tocopherol)** is the main **lipid-soluble antioxidant** in membranes. Deficiency occurs almost only with **fat malabsorption** (cystic fibrosis, cholestasis, abetalipoproteinaemia) or in preterm infants.

## Vitamin E deficiency vs B12 deficiency
| Feature | **Vitamin E** | **Vitamin B12** |
|---|---|---|
| Posterior column loss, ataxia | Yes | Yes |
| Spinocerebellar tract involvement | **Prominent** | Less |
| Peripheral neuropathy | Yes | Yes |
| **Megaloblastic anaemia** | **No** | **Yes** |
| Haemolysis | **Yes** (oxidant fragility) | Mild (ineffective erythropoiesis) |
| Methylmalonic acid | Normal | ↑ |
| Retina | Pigmentary retinopathy | — |

**Preterm infants**: haemolytic anaemia. **Toxicity**: may increase bleeding by antagonising vitamin K.

> Fat malabsorption + ataxia + haemolysis, normal MCV and B12 = vitamin E.', '{"0": "B12 deficiency mimics these neurological signs but causes macrocytosis, and his B12 is normal.\n\n**Would be correct if** MCV were **raised** with high methylmalonic acid.", "2": "Vitamin A deficiency causes night blindness and dry eyes, not ataxia with haemolysis.\n\n**Would be correct if** he had **night blindness and Bitot spots**.", "3": "Vitamin K deficiency causes bleeding with a prolonged PT, not ataxia.\n\n**Would be correct if** he had **easy bruising and a raised INR**.", "4": "Thiamine deficiency causes Wernicke encephalopathy or beriberi; it is linked to alcohol and poor diet rather than fat malabsorption.\n\n**Would be correct if** a malnourished drinker had **confusion, ophthalmoplegia and ataxia**."}'),
  ('BCH-0107', 'Biochemistry', 'Vitamins and minerals', 'Water-soluble vitamins', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 25-year-old woman on a restricted diet has painful cracks at the corners of her mouth, red swollen lips, a purplish-red (magenta) tongue and red, watery eyes with new vessels growing into the cornea. Which vitamin is deficient, and which coenzymes does it form?', '["Riboflavin (B2), forming FAD and FMN", "Niacin (B3), forming NAD and NADP", "Pyridoxine (B6), forming pyridoxal phosphate", "Pantothenic acid (B5), forming coenzyme A", "Thiamine (B1), forming thiamine pyrophosphate"]', 0, 0, '**Riboflavin (B2)** deficiency (ariboflavinosis). Riboflavin forms **FAD** and **FMN**, used by dehydrogenases (succinate dehydrogenase, complex I and II, glutathione reductase).

## B vitamins at a glance
| Vitamin | Coenzyme | Deficiency |
|---|---|---|
| **B1** thiamine | **TPP** | **Beriberi**, Wernicke-Korsakoff |
| **B2** riboflavin | **FAD, FMN** | **Angular stomatitis, cheilosis, magenta tongue, corneal vascularisation** |
| **B3** niacin | **NAD, NADP** | **Pellagra**: dermatitis, diarrhoea, dementia |
| **B5** pantothenic acid | **Coenzyme A** | Burning feet, dermatitis (rare) |
| **B6** pyridoxine | **PLP** | Seizures, neuropathy, sideroblastic anaemia |
| B7 biotin | Carboxylases | Dermatitis, alopecia (raw egg whites) |
| **B9** folate | THF | Megaloblastic anaemia, neural tube defects |
| **B12** cobalamin | Methyl-/adenosyl-cobalamin | Megaloblastic anaemia, SACD |

**Glutathione reductase** activity in red cells (with and without FAD) is used to test riboflavin status.

> Mouth cracks + magenta tongue + corneal vessels = riboflavin (FAD, FMN).', '{"1": "Niacin deficiency causes pellagra: photosensitive dermatitis, diarrhoea and dementia.\n\n**Would be correct if** she had a **Casal necklace rash, diarrhoea and confusion**.", "2": "B6 deficiency causes seizures, neuropathy, glossitis and sideroblastic anaemia.\n\n**Would be correct if** she were on **isoniazid** and developed neuropathy and sideroblastic anaemia.", "3": "Pantothenic acid deficiency is very rare and causes burning feet and dermatitis.\n\n**Would be correct if** the question asked which vitamin forms **coenzyme A**.", "4": "Thiamine deficiency causes beriberi and Wernicke encephalopathy, not mouth and eye changes.\n\n**Would be correct if** she had **heart failure with oedema** or **confusion with ophthalmoplegia**."}'),
  ('BCH-0108', 'Biochemistry', 'Vitamins and minerals', 'Iron metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'In anaemia of chronic disease (for example, in rheumatoid arthritis), serum iron is low even though iron stores are full. Interleukin-6 raises a liver peptide that causes this. How does this peptide act?', '["It increases transferrin receptor expression on erythroblasts", "It binds iron in the plasma and carries it to the marrow", "It binds ferroportin and causes its degradation, blocking iron export from enterocytes and macrophages", "It reduces Fe3+ to Fe2+ on the duodenal brush border", "It stores iron inside cells in a soluble form"]', 2, 2, '**Hepcidin** (from the liver) is the master regulator of iron. It binds **ferroportin**, the only cellular iron exporter, causing its internalisation and degradation. Iron is then **trapped in enterocytes and macrophages**.

```flow
Inflammation → IL-6 → hepcidin ↑
→ ferroportin degraded
→ gut iron absorption ↓ + macrophage iron release ↓
→ serum iron ↓ (but ferritin normal or high) → anaemia of chronic disease
```

## Iron handling proteins
| Protein | Role |
|---|---|
| **Duodenal cytochrome b** | Reduces Fe3+ → Fe2+ |
| **DMT1** | Takes Fe2+ into enterocytes |
| **Ferroportin** | Exports iron from cells (blocked by hepcidin) |
| **Hephaestin**, ceruloplasmin | Oxidise Fe2+ → Fe3+ for transferrin |
| **Transferrin** | Carries iron in plasma |
| **Ferritin** | Stores iron inside cells |
| **Hepcidin** | **Lowers** iron availability |

## Iron studies
| | Iron deficiency | Anaemia of chronic disease | Haemochromatosis |
|---|---|---|---|
| Ferritin | **↓** | N / **↑** | **↑↑** |
| TIBC | **↑** | **↓** | ↓ |
| Transferrin saturation | ↓ | ↓ | **↑↑** |
| Hepcidin | ↓ | **↑** | **↓** (inappropriately) |

> Hepcidin degrades ferroportin: iron trapped, serum iron falls.', '{"0": "Higher transferrin receptor expression is a response to iron deficiency, not the action of hepcidin.\n\n**Would be correct if** the question asked why **soluble transferrin receptor rises** in true iron deficiency.", "1": "Transferrin carries iron in the plasma.\n\n**Would be correct if** the question asked which protein **transports iron in blood** (measured as TIBC).", "3": "Reduction of Fe3+ to Fe2+ is done by duodenal cytochrome b, helped by vitamin C.\n\n**Would be correct if** the question asked why **vitamin C improves iron absorption**.", "4": "Ferritin stores iron inside cells; haemosiderin is the insoluble form.\n\n**Would be correct if** the question asked which protein **stores iron** and is the best single test of iron stores."}'),
  ('BCH-0109', 'Biochemistry', 'Vitamins and minerals', 'Mineral metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 50-year-old man has diabetes, bronze skin pigmentation, hepatomegaly, erectile dysfunction and arthropathy of the second and third metacarpophalangeal joints. Transferrin saturation is 85% and ferritin is 2,400 µg/L. Which gene is most likely mutated?', '["ATP7B", "ATP7A", "SLC40A1 loss-of-function causing ferroportin disease with low saturation", "CFTR", "HFE"]', 0, 4, '**Hereditary haemochromatosis** (autosomal recessive), most often **HFE C282Y** homozygosity. Abnormal HFE leads to **inappropriately low hepcidin**, so the gut absorbs too much iron, which is deposited in organs.

## Haemochromatosis
| Organ | Effect |
|---|---|
| Liver | Hepatomegaly, **cirrhosis**, **hepatocellular carcinoma** |
| Pancreas | **Diabetes** ("bronze diabetes") |
| Skin | **Bronze** pigmentation (melanin + iron) |
| Heart | Dilated or restrictive cardiomyopathy, arrhythmia |
| Pituitary / testes | **Hypogonadism**, erectile dysfunction |
| Joints | **2nd and 3rd MCP arthropathy**, chondrocalcinosis |

**Best screening test**: **transferrin saturation** (> 45%) then ferritin; confirm with HFE genotype. Women present later (menstruation protects).

**Treatment**: **venesection** (phlebotomy); desferrioxamine if phlebotomy not possible.

> Bronze diabetes + high transferrin saturation = HFE haemochromatosis.', '{"0": "ATP7B mutations cause Wilson disease (copper overload): liver disease, Kayser-Fleischer rings and movement disorder.\n\n**Would be correct if** a **young** patient had liver disease with **Kayser-Fleischer rings** and low ceruloplasmin.", "1": "ATP7A mutations cause Menkes disease, a copper **deficiency** in infant boys with kinky hair.\n\n**Would be correct if** an infant boy had **brittle kinky hair, seizures and hypotonia**.", "2": "Classic ferroportin disease gives high ferritin with **normal or low** transferrin saturation and iron in macrophages, unlike this picture.\n\n**Would be correct if** ferritin were high but **transferrin saturation normal**, with a dominant family pattern.", "3": "CFTR mutations cause cystic fibrosis, which can cause diabetes but not iron overload or bronze skin.\n\n**Would be correct if** he had **recurrent chest infections, pancreatic insufficiency and a high sweat chloride**."}'),
  ('BCH-0110', 'Biochemistry', 'Vitamins and minerals', 'Mineral metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 17-year-old boy has tremor, drooling, clumsy speech and recent poor school performance. His ALT is raised. Slit-lamp examination shows golden-brown rings at the edge of the cornea. Serum ceruloplasmin is low and 24-hour urinary copper is high. Which process is defective?', '["Intestinal absorption of copper (ATP7A)", "Hepatocyte excretion of copper into bile and incorporation into ceruloplasmin (ATP7B)", "Hepcidin regulation of iron export", "Zinc uptake by enterocytes", "Selenium incorporation into glutathione peroxidase"]', 1, 1, '**Wilson disease** (hepatolenticular degeneration), autosomal recessive mutation of **ATP7B**. The liver cannot load copper onto **ceruloplasmin** or excrete it into **bile**, so copper accumulates in the **liver**, then the **brain (basal ganglia)**, **cornea** and kidney.

## Wilson disease
| Feature | |
|---|---|
| Liver | Hepatitis, cirrhosis, acute liver failure (with Coombs-negative haemolysis) |
| Brain | **Tremor (wing-beating)**, dysarthria, drooling, dystonia, **psychiatric change** |
| Eye | **Kayser-Fleischer rings** (Descemet membrane), sunflower cataract |
| Kidney | Fanconi syndrome |
| Tests | **Ceruloplasmin ↓**, **urinary copper ↑**, liver copper ↑ |

**Treatment**: chelators (**penicillamine**, trientine), **zinc** (blocks gut absorption), liver transplant.

## Copper disorders compared
| | **Wilson (ATP7B)** | **Menkes (ATP7A)** |
|---|---|---|
| Problem | Copper **overload** | Copper **deficiency** |
| Inheritance | AR | X-linked |
| Key features | Liver + brain + KF rings | **Kinky hair**, seizures, **lysyl oxidase ↓** (weak vessels) |

> Young + liver + movement disorder + KF rings + low ceruloplasmin = Wilson (ATP7B).', '{"0": "Defective intestinal copper absorption (ATP7A) causes Menkes disease with copper deficiency in infancy.\n\n**Would be correct if** an infant boy had **kinky hair, seizures and failure to thrive** with low serum copper.", "2": "Hepcidin defects disturb iron, not copper, causing haemochromatosis.\n\n**Would be correct if** a man had **bronze skin, diabetes and very high transferrin saturation**.", "3": "Zinc deficiency causes acrodermatitis enteropathica, poor healing and hypogonadism; zinc is actually a **treatment** for Wilson disease.\n\n**Would be correct if** an infant had **perioral and perianal dermatitis with diarrhoea and alopecia**.", "4": "Selenium deficiency causes Keshan cardiomyopathy and muscle weakness.\n\n**Would be correct if** a patient on long-term parenteral nutrition developed **cardiomyopathy and myopathy**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0111', 'Biochemistry', 'Vitamins and minerals', 'Water-soluble vitamins', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 26-year-old woman planning her first pregnancy asks about supplements. Her previous antenatal scan in a cousin''s pregnancy showed anencephaly. To best reduce the risk of neural tube defects, when should folic acid be started?', '["At the first antenatal visit at 12 weeks", "From 20 weeks after the anomaly scan", "Only in the third trimester", "Only after delivery, while breast-feeding", "Before conception, continuing through the first 12 weeks"]', 0, 4, 'The **neural tube closes by day 28 after conception** (about 6 weeks after the last menstrual period), often before a woman knows she is pregnant. Folic acid must therefore be taken **before conception** and continued until **12 weeks**.

## Folic acid doses
| Group | Dose |
|---|---|
| All women planning pregnancy | **400 µg** daily |
| **High risk**: previous NTD pregnancy, either partner with NTD, **antiepileptics** (valproate, carbamazepine), diabetes, obesity (BMI ≥ 30), sickle cell, thalassaemia | **5 mg** daily |

## Folate
| Feature | |
|---|---|
| Absorbed | **Jejunum** |
| Active form | **Tetrahydrofolate** (one-carbon transfer: purines, dTMP) |
| Stores | ~3 months (deficiency appears fast) |
| Deficiency | **Megaloblastic anaemia**, **neural tube defects**, raised homocysteine |
| Drug causes | **Methotrexate**, trimethoprim, **phenytoin**, valproate |

> Folate: start before conception, continue to 12 weeks; 5 mg if high risk.', '{"0": "By 12 weeks the neural tube has long since closed; starting then is too late to prevent NTDs.\n\n**Would be correct if** the question asked when **routine antenatal booking** usually happens.", "1": "At 20 weeks the anomaly scan detects NTDs but supplements can no longer prevent them.\n\n**Would be correct if** the question asked when the **detailed anomaly scan** is done.", "2": "Third-trimester folate helps prevent maternal megaloblastic anaemia but not NTDs.\n\n**Would be correct if** the question asked how to prevent **anaemia of late pregnancy** from rising folate demand.", "3": "Postnatal folate does nothing for the fetus.\n\n**Would be correct if** the question asked about **preparing for a future pregnancy** while breast-feeding."}'),
  ('BCH-0112', 'Biochemistry', 'Vitamins and minerals', 'Fat-soluble vitamins', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'An 18-month-old exclusively breast-fed child of a mother who wears full veiling is brought with bowed legs and delayed walking. There are widened wrists and swellings along the costochondral junctions. Which set of blood results is most likely?', '["Calcium high, phosphate high, alkaline phosphatase normal, PTH low", "Calcium normal, phosphate high, alkaline phosphatase low, PTH normal", "Calcium low, phosphate high, alkaline phosphatase normal, PTH low", "Calcium low-normal, phosphate low, alkaline phosphatase high, PTH high", "Calcium normal, phosphate normal, alkaline phosphatase normal, PTH normal"]', 3, 3, 'This is **nutritional rickets** from **vitamin D deficiency** (exclusive breast-feeding, little sunlight, deficient mother). Low vitamin D reduces calcium absorption; **PTH rises** to defend calcium, which drives **phosphate loss** in urine.

```flow
Vitamin D ↓ → gut Ca absorption ↓ → Ca tends to fall
→ PTH ↑ (secondary hyperparathyroidism)
→ bone resorption (Ca kept low-normal) + renal phosphate wasting (PO4 ↓)
→ poorly mineralised osteoid → ALP ↑ (osteoblast activity)
→ rickets (child: growth plates) / osteomalacia (adult)
```

## Bone chemistry patterns
| Condition | Ca | PO4 | ALP | PTH |
|---|---|---|---|---|
| **Vitamin D deficiency** | ↓/N | **↓** | **↑** | **↑** |
| **Hypophosphataemic rickets** (X-linked, FGF23 ↑) | N | **↓↓** | ↑ | N |
| Primary hyperparathyroidism | **↑** | ↓ | N/↑ | **↑** |
| Hypoparathyroidism | **↓** | **↑** | N | **↓** |
| CKD | ↓ | **↑** | ↑ | **↑↑** |
| Osteoporosis | N | N | N | N |

**Signs**: bowed legs, **rachitic rosary**, wide wrists, frontal bossing, craniotabes, delayed fontanelle closure, Harrison sulcus.

> Vitamin D deficiency: phosphate ↓, ALP ↑, PTH ↑, calcium low-normal.', '{"0": "High calcium with low PTH suggests vitamin D toxicity or another non-PTH cause of hypercalcaemia.\n\n**Would be correct if** a child had been given **massive doses of vitamin D** and had vomiting and polyuria.", "1": "This pattern does not fit rickets; ALP is raised in active rickets.\n\n**Would be correct if** the question were about **hypophosphatasia**, where ALP is low (though phosphate is usually normal).", "2": "Low calcium, high phosphate and low PTH is the pattern of hypoparathyroidism.\n\n**Would be correct if** a patient developed **tetany after thyroid surgery**.", "4": "All-normal chemistry fits osteoporosis, not rickets.\n\n**Would be correct if** an older woman had **low bone density and vertebral fractures** with normal bloods."}'),
  ('BCH-0113', 'Biochemistry', 'Vitamins and minerals', 'Fat-soluble vitamins', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 5-day-old breast-fed baby born at home with no medications given at birth develops bleeding from the umbilical stump and blood in the stool. Platelet count is normal, PT and APTT are prolonged, and fibrinogen is normal. What should have been given at birth to prevent this?', '["Fresh frozen plasma", "Oral iron", "Intravenous immunoglobulin", "Intramuscular vitamin K", "Vitamin C drops"]', 3, 3, '**Vitamin K deficiency bleeding (haemorrhagic disease of the newborn)**. Newborns have low vitamin K because:
- Little crosses the **placenta**.
- **Breast milk** is low in vitamin K.
- The **gut is sterile**, so bacteria do not yet make vitamin K2.
- The liver is immature.

## Forms of vitamin K deficiency bleeding
| Form | Timing | Cause |
|---|---|---|
| Early | < 24 h | Maternal drugs (**phenytoin**, warfarin, rifampicin) |
| **Classic** | **Days 2–7** | Low intake, breast-fed |
| Late | 2–12 weeks | Breast-fed, **cholestasis**, malabsorption; often **intracranial bleed** |

**Prevention**: **vitamin K 1 mg IM at birth** to all newborns.

**Labs**: PT (and APTT) prolonged, **platelets and fibrinogen normal**, corrects with vitamin K.

> Bleeding newborn, normal platelets, prolonged PT = vitamin K; prevent with IM vitamin K at birth.', '{"0": "FFP replaces clotting factors in acute severe bleeding but is not a preventive measure for all newborns.\n\n**Would be correct if** the question asked for immediate treatment of **life-threatening bleeding** while vitamin K takes effect.", "1": "Iron does not affect coagulation.\n\n**Would be correct if** the question asked what **preterm babies** need from a few weeks of age to prevent iron deficiency.", "2": "IVIG treats immune thrombocytopenia, but here the platelets are normal.\n\n**Would be correct if** a newborn had **low platelets from maternal antibodies** (neonatal alloimmune or autoimmune thrombocytopenia).", "4": "Vitamin C deficiency (scurvy) does not cause neonatal coagulopathy and does not prolong PT.\n\n**Would be correct if** an older infant on **boiled cow''s milk** had bleeding gums and painful legs."}'),
  ('BCH-0114', 'Biochemistry', 'Vitamins and minerals', 'Mineral metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 3-month-old boy has seizures, hypotonia and failure to thrive. His scalp hair is sparse, steely, twisted and brittle. Angiography shows tortuous arteries. Serum copper and ceruloplasmin are very low. Which enzyme''s reduced activity explains his fragile blood vessels and hair?', '["Lysyl oxidase", "Prolyl hydroxylase", "Tyrosine hydroxylase", "Glutathione peroxidase", "Carbonic anhydrase"]', 0, 0, '**Menkes disease** (X-linked recessive): mutation of **ATP7A**, the copper transporter that exports copper from enterocytes. Copper is trapped in the gut, so the body is **copper deficient**. Several **copper-dependent enzymes** fail.

## Copper-dependent enzymes
| Enzyme | Function | Effect of deficiency |
|---|---|---|
| **Lysyl oxidase** | **Cross-links collagen and elastin** | **Fragile, tortuous vessels**, weak bones, lax skin |
| **Cytochrome c oxidase** (complex IV) | Respiratory chain | Neurodegeneration, hypotonia |
| **Tyrosinase** | Melanin | Pale hair and skin |
| **Dopamine β-hydroxylase** | Noradrenaline | Autonomic dysfunction |
| **Superoxide dismutase** (Cu/Zn) | Antioxidant | Oxidative damage |
| Peptidylglycine α-amidating monooxygenase | Peptide hormones | |

Hair: **kinky, steely (pili torti)** from defective keratin cross-linking.

> Menkes: copper deficiency → lysyl oxidase ↓ → weak collagen; kinky hair.', '{"1": "Prolyl hydroxylase needs vitamin C and iron, not copper; its failure causes scurvy.\n\n**Would be correct if** a child had **bleeding gums and perifollicular haemorrhages** from vitamin C deficiency.", "2": "Tyrosine hydroxylase needs BH4 and iron, not copper, and makes L-DOPA.\n\n**Would be correct if** the question asked for the **rate-limiting enzyme of catecholamine synthesis**.", "3": "Glutathione peroxidase needs selenium, not copper.\n\n**Would be correct if** a patient had **Keshan cardiomyopathy** from selenium deficiency.", "4": "Carbonic anhydrase needs zinc.\n\n**Would be correct if** the question asked which enzyme **acetazolamide** inhibits, or which mineral it contains (zinc)."}'),
  ('BCH-0115', 'Biochemistry', 'Vitamins and minerals', 'Mineral metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 6-month-old infant, recently weaned from breast milk to formula, develops red, scaly, crusted plaques around the mouth, anus and on the hands and feet, together with diarrhoea, hair loss and irritability. Serum alkaline phosphatase is low. Which mineral is deficient?', '["Zinc", "Copper", "Iron", "Selenium", "Iodine"]', 0, 0, '**Acrodermatitis enteropathica**: an autosomal recessive defect of the intestinal zinc transporter **ZIP4 (SLC39A4)**. Breast milk contains a zinc-binding factor that helps absorption, so symptoms often begin at **weaning**.

## Zinc
| Feature | Detail |
|---|---|
| Functions | Cofactor for > 300 enzymes: **alkaline phosphatase**, carbonic anhydrase, alcohol dehydrogenase, superoxide dismutase; zinc-finger transcription factors |
| **Deficiency** | **Periorificial and acral dermatitis**, diarrhoea, **alopecia**, poor wound healing, **loss of taste (dysgeusia)**, **hypogonadism**, growth failure, infections |
| Causes | Acrodermatitis enteropathica, malnutrition, alcohol, Crohn disease, parenteral nutrition |
| Clue | **Low alkaline phosphatase** (zinc-dependent) |
| Treatment | Oral zinc (rapid response) |

**Zinc in diarrhoea**: WHO recommends **zinc for 10–14 days** with ORS for children with diarrhoea.

> Rash around mouth and anus + diarrhoea + alopecia after weaning = zinc (acrodermatitis enteropathica).', '{"1": "Copper deficiency causes anaemia, neutropenia and neurological signs (or Menkes in boys), not periorificial dermatitis.\n\n**Would be correct if** an infant boy had **kinky hair, seizures and tortuous arteries**.", "2": "Iron deficiency causes microcytic anaemia, pallor and pica, not crusted periorificial plaques.\n\n**Would be correct if** a toddler drinking lots of cow''s milk had **pallor and microcytic anaemia**.", "3": "Selenium deficiency causes cardiomyopathy and myopathy.\n\n**Would be correct if** a child in a low-selenium area developed **heart failure** (Keshan disease).", "4": "Iodine deficiency causes goitre and hypothyroidism.\n\n**Would be correct if** the child had **goitre, coarse features and developmental delay**."}'),
  ('BCH-0116', 'Biochemistry', 'Vitamins and minerals', 'Mineral metabolism', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'In a remote mountain valley in northern Pakistan, many adults have goitres, and some children are short with coarse features, a large tongue, deaf-mutism and severe intellectual disability. What is the most effective public health measure?', '["Fluoridation of drinking water", "Fortification of flour with iron and folic acid", "Mass vitamin A supplementation", "Distribution of zinc tablets", "Universal iodisation of salt"]', 0, 4, 'This is **iodine deficiency**: endemic goitre in adults and **endemic cretinism** in children. Iodine deficiency is the world''s leading **preventable cause of intellectual disability**. Mountain regions (Himalaya, Karakoram, Hindu Kush) have iodine-poor soil.

## Iodine deficiency disorders
| Group | Effect |
|---|---|
| Fetus | Miscarriage, stillbirth, congenital anomalies |
| Neonate | **Cretinism** (neurological: deaf-mutism, spasticity; or myxoedematous) |
| Child | Goitre, impaired cognition, growth retardation |
| Adult | **Goitre**, hypothyroidism |

## Iodine in the thyroid
```flow
Iodide trapped (Na+/I- symporter) → oxidised by thyroid PEROXIDASE
→ organification onto tyrosine (MIT, DIT) → coupling → T4, T3
```

**Prevention**: **universal salt iodisation**; iodised oil in high-risk areas. Pakistan''s salt iodisation programme has greatly reduced goitre.

> Endemic goitre + cretinism = iodine deficiency; prevent with iodised salt.', '{"0": "Fluoridation prevents dental caries; it does not affect the thyroid.\n\n**Would be correct if** the problem were **widespread dental caries** in an area with low fluoride water.", "1": "Iron and folate fortification prevents anaemia and neural tube defects.\n\n**Would be correct if** the area had high rates of **iron deficiency anaemia** and neural tube defects.", "2": "Vitamin A supplementation prevents night blindness and reduces child mortality.\n\n**Would be correct if** children had **night blindness and Bitot spots**.", "3": "Zinc helps diarrhoea and growth but does not prevent goitre.\n\n**Would be correct if** the problem were **childhood diarrhoea and stunting**."}'),
  ('BCH-0117', 'Biochemistry', 'Vitamins and minerals', 'Mineral metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 35-year-old man on long-term parenteral nutrition after massive small bowel resection develops heart failure from dilated cardiomyopathy, muscle pain and weakness, and whitening of his fingernails. Which trace element is deficient, and which antioxidant enzyme depends on it?', '["Zinc, needed by superoxide dismutase", "Selenium, needed by glutathione peroxidase", "Copper, needed by catalase", "Manganese, needed by glutathione reductase", "Chromium, needed by glucose-6-phosphate dehydrogenase"]', 1, 1, '**Selenium** is incorporated as **selenocysteine** into **glutathione peroxidase**, which removes H2O2 and lipid peroxides, and into **iodothyronine deiodinases** (T4 → T3).

## Selenium deficiency
| Feature | |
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

> Cardiomyopathy on TPN = selenium (glutathione peroxidase).', '{"0": "Zinc deficiency causes dermatitis, diarrhoea and alopecia rather than cardiomyopathy, though zinc is part of SOD.\n\n**Would be correct if** he had **periorificial dermatitis, diarrhoea and loss of taste**.", "2": "Copper deficiency causes anaemia, neutropenia and myeloneuropathy; catalase uses iron (haem), not copper.\n\n**Would be correct if** he had **anaemia, neutropenia and a B12-like myelopathy** after bariatric surgery or excess zinc.", "3": "Glutathione reductase uses FAD (from riboflavin), not manganese.\n\n**Would be correct if** the question asked which vitamin deficiency **reduces red cell glutathione reductase** activity (riboflavin).", "4": "Chromium enhances insulin action; deficiency on TPN causes glucose intolerance, not cardiomyopathy.\n\n**Would be correct if** a patient on long-term TPN developed **unexplained hyperglycaemia and neuropathy**."}'),
  ('BCH-0118', 'Biochemistry', 'Vitamins and minerals', 'Mineral metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'In villages of the Thar desert, many children have chalky white and brown mottled teeth, and some older adults have stiff backs with calcified ligaments on X-ray. The groundwater from deep wells is the main drinking source. What is the most likely cause?', '["Iodine deficiency", "Arsenic contamination of water", "Excess fluoride in drinking water", "Excess iron in drinking water", "Lead in drinking water"]', 2, 2, '**Fluorosis** from **excess fluoride** in groundwater (common in parts of Sindh, Punjab and Balochistan). Fluoride replaces hydroxyl groups in hydroxyapatite.

## Fluoride and health
| Water fluoride | Effect |
|---|---|
| < 0.5 mg/L | **Dental caries** ↑ |
| **0.5–1.0 mg/L** | **Optimal**: protects against caries |
| > 1.5 mg/L | **Dental fluorosis** (mottled enamel, brown stains, pitting) |
| > 3–4 mg/L | **Skeletal fluorosis**: osteosclerosis, ligament calcification, stiff spine, crippling |
| Very high | Genu valgum, neurological compression |

**Prevention**: alternative water sources, defluoridation (**Nalgonda technique**: alum + lime).

## Other groundwater toxins
| Toxin | Effect |
|---|---|
| **Arsenic** | Rain-drop pigmentation, **palmar keratoses**, skin, lung, bladder cancer |
| Lead | Anaemia, encephalopathy, neuropathy |

> Mottled teeth + calcified ligaments = fluorosis.', '{"0": "Iodine deficiency causes goitre and cretinism, not mottled teeth and bony changes.\n\n**Would be correct if** villagers had **goitres** and children had **cretinism**.", "1": "Arsenic causes raindrop pigmentation, palmar and plantar keratoses and cancers.\n\n**Would be correct if** villagers had **hyperkeratotic palms and soles with spotty pigmentation**.", "3": "Excess iron in water stains clothes and tastes metallic but rarely causes disease.\n\n**Would be correct if** the question asked why the **water tastes metallic and stains clothes orange**.", "4": "Lead causes anaemia with basophilic stippling, abdominal pain and neuropathy.\n\n**Would be correct if** children had **anaemia, abdominal colic and lead lines on the gums**."}'),
  ('BCH-0119', 'Biochemistry', 'Vitamins and minerals', 'Water-soluble vitamins', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A malnourished alcoholic is brought in confused and drowsy. His blood glucose is 2.8 mmol/L. Examination shows nystagmus, bilateral lateral rectus palsy and an ataxic gait. Before giving IV dextrose, what should be given, and why?', '["IV pyridoxine, because glucose causes seizures in alcoholics", "IV thiamine, because glucose metabolism uses up the remaining thiamine and can precipitate or worsen Wernicke encephalopathy", "IV vitamin B12, because glucose worsens subacute combined degeneration", "IV naloxone, because alcohol acts on opioid receptors", "IV magnesium alone, because it is the only cofactor that matters"]', 1, 1, 'This is **Wernicke encephalopathy** (thiamine deficiency): **confusion, ophthalmoplegia (nystagmus, lateral rectus palsy), ataxia**. Thiamine pyrophosphate (TPP) is the cofactor for **PDH, α-ketoglutarate dehydrogenase, transketolase and BCKDH**.

```flow
Glucose given → glycolysis → pyruvate
→ PDH and α-KG dehydrogenase need TPP
→ remaining thiamine consumed → brain energy failure
→ mamillary bodies, periaqueductal grey, thalamus damaged
→ Wernicke worsens; may progress to Korsakoff (amnesia, confabulation)
```

## Practical rule
Give **IV thiamine (Pabrinex)** **before or with** glucose to any malnourished, alcoholic or vomiting patient. Do not delay glucose in severe hypoglycaemia; give both promptly.

**Magnesium** is a cofactor for thiamine-dependent enzymes, so correct it too, but it cannot replace thiamine.

## Thiamine deficiency syndromes
| Syndrome | Features |
|---|---|
| **Wernicke** | Confusion, ophthalmoplegia, ataxia |
| **Korsakoff** | Anterograde + retrograde amnesia, confabulation |
| **Wet beriberi** | High-output heart failure, oedema |
| Dry beriberi | Symmetrical peripheral neuropathy |

> Thiamine before (or with) glucose in alcoholics.', '{"0": "Pyridoxine treats isoniazid toxicity and B6 deficiency; glucose does not cause seizures through B6.\n\n**Would be correct if** the patient had **seizures after an isoniazid overdose**.", "2": "B12 deficiency causes SACD over months; glucose does not acutely worsen it.\n\n**Would be correct if** the patient had **macrocytic anaemia with posterior column loss** of gradual onset.", "3": "Naloxone reverses opioid overdose; it is not a treatment for alcohol-related Wernicke encephalopathy.\n\n**Would be correct if** he had **pinpoint pupils and slow breathing** after opioid use.", "4": "Magnesium should be replaced, but thiamine is the essential cofactor; magnesium alone will not prevent Wernicke.\n\n**Would be correct if** the question asked why **Wernicke may not respond to thiamine** until low magnesium is corrected."}'),
  ('BCH-0120', 'Biochemistry', 'Vitamins and minerals', 'Fat-soluble vitamins', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 17-year-old girl taking high-dose oral isotretinoin for severe acne, plus an over-the-counter vitamin A supplement, develops severe daily headaches, transient visual blurring and papilloedema. CT scan is normal and lumbar puncture shows a raised opening pressure with normal CSF. What is the most likely mechanism?', '["Vitamin A deficiency causing optic neuropathy", "Bacterial meningitis from immunosuppression", "Vitamin D toxicity causing hypercalcaemia", "Hypervitaminosis A causing idiopathic intracranial hypertension", "Isotretinoin-induced cerebral venous sinus thrombosis from oestrogen"]', 3, 3, '**Excess vitamin A** (and retinoids such as **isotretinoin**, tetracyclines too) can cause **idiopathic intracranial hypertension (pseudotumour cerebri)**: raised CSF pressure with normal imaging and normal CSF composition. Combining retinoids with vitamin A supplements, or with tetracyclines, raises the risk.

## Hypervitaminosis A
| Acute | Chronic |
|---|---|
| Nausea, vomiting, headache, vertigo | **Raised intracranial pressure** |
| Blurred vision | **Hepatotoxicity**, hepatomegaly |
| (Polar bear liver poisoning) | Dry skin, cheilitis, **alopecia** |
| | Bone pain, hypercalcaemia |
| | **Teratogenic** (craniofacial, cardiac, CNS defects) |

**Isotretinoin** precautions: **pregnancy prevention programme**, avoid tetracyclines and vitamin A supplements, monitor lipids and liver function, watch mood.

> Retinoid or vitamin A excess + papilloedema + normal CT = idiopathic intracranial hypertension.', '{"0": "Vitamin A deficiency causes night blindness and xerophthalmia, not raised intracranial pressure.\n\n**Would be correct if** she had **night blindness and dry, wrinkled conjunctivae** on a poor diet.", "1": "Bacterial meningitis gives fever, neck stiffness and abnormal CSF (neutrophils, low glucose); isotretinoin is not immunosuppressive.\n\n**Would be correct if** CSF showed **neutrophils, high protein and low glucose**.", "2": "Vitamin D toxicity causes hypercalcaemia (thirst, polyuria, constipation, confusion), not papilloedema.\n\n**Would be correct if** she had **polyuria, constipation and a high calcium** after taking high-dose vitamin D.", "4": "Isotretinoin is not an oestrogen, and venous sinus thrombosis would usually show on venography.\n\n**Would be correct if** she were on the **combined pill** and CT venography showed a **filling defect in the sagittal sinus**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Biochemistry', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BCH-0101' AND 'BCH-0120';

INSERT INTO question_counters (prefix, n) VALUES ('BCH', 120) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 120);
