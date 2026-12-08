-- PGET Paper I and FCPS Part 1: Biochemistry, Protein and amino acid metabolism, 20 questions (BCH-0061 to BCH-0080).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0061', 'Biochemistry', 'Protein and amino acid metabolism', 'Aminoacidopathies', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 10-month-old boy, child of first-cousin parents, has developmental delay, seizures, eczema and a musty, mousy body odour. He is fairer than his siblings. Newborn screening was not done. Which enzyme is most likely deficient?', '["Homogentisate 1,2-dioxygenase", "Tyrosinase", "Branched-chain α-keto acid dehydrogenase", "Cystathionine β-synthase", "Phenylalanine hydroxylase"]', 0, 4, '**Phenylketonuria (PKU)**: autosomal recessive deficiency of **phenylalanine hydroxylase**. Phenylalanine cannot become tyrosine, so phenylalanine and its **phenylketones** (phenylpyruvate, phenyllactate, phenylacetate) accumulate.

```flow
Phenylalanine → (phenylalanine hydroxylase + BH4) → tyrosine
Blocked → phenylalanine ↑ → brain damage, seizures, intellectual disability
→ phenylketones in urine → MUSTY odour
Tyrosine ↓ → melanin ↓ → fair skin, hair, eyes
Tyrosine becomes ESSENTIAL
```

## Tyrosine pathway disorders
| Disorder | Enzyme | Clue |
|---|---|---|
| **PKU** | **Phenylalanine hydroxylase** | **Musty odour**, fair, intellectual disability |
| Malignant PKU | **BH4** (dihydropteridine reductase) | PKU + neurotransmitter deficit; diet alone fails |
| **Alkaptonuria** | **Homogentisate oxidase** | **Urine darkens on standing**, ochronosis, arthritis |
| **Albinism** | **Tyrosinase** | No pigment, normal intellect |
| Tyrosinaemia I | Fumarylacetoacetate hydrolase | Liver failure, cabbage odour |

**Treatment**: **low-phenylalanine diet**, **tyrosine supplements**, avoid **aspartame**. **Maternal PKU**: uncontrolled mother → baby with microcephaly, heart defects.

> Musty odour + fair + intellectual disability = PKU.', '{"0": "Homogentisate oxidase deficiency (alkaptonuria) is usually benign in childhood; urine turns black on standing.\n\n**Would be correct if** **nappies turned black** on exposure to air, or an adult had **dark ear cartilage and back arthritis**.", "1": "Tyrosinase deficiency (albinism) causes absent pigment but normal development, with no odour or seizures.\n\n**Would be correct if** the child had **white hair, pink skin, nystagmus and normal intelligence**.", "2": "Branched-chain α-keto acid dehydrogenase deficiency (MSUD) gives a **sweet, burnt-sugar** odour in the first week of life.\n\n**Would be correct if** a **newborn** had poor feeding, encephalopathy and **maple-syrup-smelling urine**.", "3": "Cystathionine β-synthase deficiency (homocystinuria) causes lens dislocation, marfanoid habitus and thrombosis.\n\n**Would be correct if** the child had **downward lens dislocation, tall thin build and a stroke**."}'),
  ('BCH-0062', 'Biochemistry', 'Protein and amino acid metabolism', 'Aminoacidopathies', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 45-year-old man has chronic low back pain and stiff knees. Examination shows bluish-black discolouration of his ear cartilage and sclerae. His mother remembers his nappies turned black when left out. X-ray shows calcified intervertebral discs. Which compound accumulates?', '["Phenylpyruvate", "Homogentisic acid", "Uric acid", "Homocysteine", "Porphobilinogen"]', 1, 1, '**Alkaptonuria**: autosomal recessive deficiency of **homogentisate 1,2-dioxygenase** in tyrosine breakdown. **Homogentisic acid** accumulates, oxidises to a black pigment and binds collagen in connective tissue (**ochronosis**).

## Alkaptonuria
| Feature | Explanation |
|---|---|
| **Urine darkens on standing** (alkaline, air) | Homogentisate oxidises to benzoquinone acetic acid polymers |
| **Ochronosis** | Blue-black pigment in **ear cartilage, sclera**, skin |
| **Ochronotic arthropathy** | Spine (calcified discs), knees, hips; onset 30s–40s |
| Heart | Aortic valve calcification |
| Kidney | Pigmented stones |

**Treatment**: **nitisinone** (blocks an earlier step), low-protein diet. Usually normal life span.

> Black urine on standing + dark ears + early spinal arthritis = alkaptonuria.', '{"0": "Phenylpyruvate accumulates in PKU, which causes intellectual disability and a musty odour, not pigmented cartilage.\n\n**Would be correct if** a child had **musty odour, fair skin and intellectual disability**.", "2": "Uric acid causes gout with tophi and acute monoarthritis, not black ear cartilage.\n\n**Would be correct if** he had **sudden painful first toe swelling** with needle-shaped negatively birefringent crystals.", "3": "Homocysteine accumulates in homocystinuria: lens dislocation, thrombosis and osteoporosis.\n\n**Would be correct if** he had a **marfanoid build, dislocated lenses and recurrent thromboses**.", "4": "Porphobilinogen accumulates in acute intermittent porphyria; urine darkens on standing, but with abdominal pain and neuropsychiatric attacks, not ochronosis.\n\n**Would be correct if** a woman had **severe abdominal pain, neuropathy and port-wine urine** after taking a drug that induces ALA synthase."}'),
  ('BCH-0063', 'Biochemistry', 'Protein and amino acid metabolism', 'Aminoacidopathies', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 5-day-old neonate is well for the first 3 days, then becomes poorly feeding, lethargic and has abnormal movements. Her urine and ear wax smell like burnt sugar. Blood shows raised leucine, isoleucine, valine and alloisoleucine. Which enzyme complex is deficient?', '["Phenylalanine hydroxylase", "Branched-chain α-keto acid dehydrogenase", "Ornithine transcarbamylase", "Propionyl-CoA carboxylase", "Glycine cleavage enzyme"]', 1, 1, '**Maple syrup urine disease (MSUD)**: autosomal recessive deficiency of **branched-chain α-keto acid dehydrogenase (BCKDH)**. The branched-chain amino acids **leucine, isoleucine and valine** (and their α-keto acids) accumulate. **Leucine** is the most neurotoxic.

## BCKDH needs the same cofactors as PDH and α-KG dehydrogenase
**TPP (B1)**, lipoic acid, CoA (B5), FAD (B2), NAD+ (B3). Some patients respond to **thiamine**.

## Neonatal metabolic odours
| Odour | Disorder |
|---|---|
| **Maple syrup / burnt sugar** | **MSUD** |
| **Musty, mousy** | **PKU** |
| **Sweaty feet** | Isovaleric acidaemia, glutaric aciduria II |
| **Cabbage** | Tyrosinaemia I |
| **Fishy** | Trimethylaminuria |
| Cat urine | Multiple carboxylase deficiency |

**Treatment**: restrict branched-chain amino acids, thiamine trial, dialysis in crisis.

> Burnt-sugar smell + encephalopathy in the first week = MSUD (BCKDH, leucine).', '{"0": "PKU does not cause acute neonatal encephalopathy; it causes slowly developing intellectual disability and a musty odour.\n\n**Would be correct if** an **older infant** had developmental delay, eczema and a **musty** smell.", "2": "OTC deficiency causes neonatal hyperammonaemia with orotic aciduria but no maple syrup odour or raised branched-chain amino acids.\n\n**Would be correct if** a newborn boy had **very high ammonia, low BUN and orotic aciduria**.", "3": "Propionyl-CoA carboxylase deficiency (propionic acidaemia) causes neonatal ketoacidosis and hyperammonaemia; the branched-chain amino acids are not all raised.\n\n**Would be correct if** urine showed **propionic acid and methylcitrate** with high anion gap acidosis.", "4": "Glycine cleavage defects cause non-ketotic hyperglycinaemia: neonatal seizures, apnoea and hiccups with high CSF glycine.\n\n**Would be correct if** a newborn had **intractable seizures and hiccups** with a raised **CSF:plasma glycine** ratio."}'),
  ('BCH-0064', 'Biochemistry', 'Protein and amino acid metabolism', 'Aminoacidopathies', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A tall, thin 14-year-old girl with long fingers and mild learning difficulty has bilateral lens dislocation, downward and inward. She has osteoporosis and recently had a deep vein thrombosis. Her aortic root is normal. Plasma methionine and homocysteine are raised. Which enzyme is most likely deficient?', '["Methionine synthase", "Methylene tetrahydrofolate reductase", "Cystathionine β-synthase", "Fibrillin-1", "Homogentisate oxidase"]', 2, 2, '**Classic homocystinuria**: autosomal recessive deficiency of **cystathionine β-synthase (CBS)**, which needs **vitamin B6 (PLP)**. Homocysteine cannot be converted to cystathionine, so homocysteine and **methionine both rise**, and **cysteine becomes essential**.

```flow
Methionine → SAM → homocysteine
Homocysteine → (CBS + B6) → cystathionine → cysteine
Homocysteine → (methionine synthase + B12 + folate) → back to methionine
CBS blocked → homocysteine ↑ + methionine ↑
```

## Homocystinuria vs Marfan syndrome
| Feature | **Homocystinuria** | **Marfan** |
|---|---|---|
| Inheritance | AR | AD |
| Lens dislocation | **Down and in** | **Up and out** |
| Intellect | Often reduced | Normal |
| **Thrombosis** | **Yes** | No |
| Aorta | Normal | **Root dilatation, dissection** |
| Osteoporosis | Yes | No |

**Treatment**: **vitamin B6** (half respond), low-methionine diet, **betaine**, folate, B12, cysteine.

> Lens down + thrombosis + marfanoid + methionine ↑ = CBS deficiency.', '{"0": "Methionine synthase defects (or B12 deficiency) raise homocysteine but **lower** methionine, and cause megaloblastic anaemia.\n\n**Would be correct if** homocysteine were high with **low methionine** and megaloblastic anaemia.", "1": "MTHFR deficiency raises homocysteine with **low** methionine; mild variants are common and largely benign.\n\n**Would be correct if** homocysteine was high with **low methionine** and the child had developmental delay without lens dislocation.", "3": "Fibrillin-1 mutations cause Marfan syndrome: lens up and out, aortic root dilatation, normal intellect and no thrombosis.\n\n**Would be correct if** she had **upward lens dislocation and aortic root dilatation** with normal homocysteine.", "4": "Homogentisate oxidase deficiency (alkaptonuria) causes ochronosis and arthritis, not lens dislocation.\n\n**Would be correct if** she had **dark urine on standing and blue-black ear cartilage**."}'),
  ('BCH-0065', 'Biochemistry', 'Protein and amino acid metabolism', 'Urea cycle', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 3-day-old boy becomes lethargic, vomits and develops respiratory alkalosis and then coma. Plasma ammonia is 650 µmol/L, blood urea is low, and urine orotic acid is markedly raised. Plasma citrulline is low. Which enzyme is deficient?', '["Carbamoyl phosphate synthetase I", "Argininosuccinate synthetase", "Arginase", "Uridine monophosphate synthase", "Ornithine transcarbamylase"]', 0, 4, '**Ornithine transcarbamylase (OTC) deficiency** is the **commonest urea cycle disorder** and is **X-linked** (boys severely affected). Carbamoyl phosphate cannot combine with ornithine, so it spills into the **cytosol** and drives **pyrimidine synthesis** → **orotic acid**.

```flow
NH3 + CO2 → (CPS-I, mitochondria) → carbamoyl phosphate
→ (OTC) + ornithine → citrulline  ✗ blocked
Carbamoyl phosphate leaks to cytosol → pyrimidine pathway → OROTIC ACID ↑
NH3 ↑ → brain oedema, coma; hyperventilation → respiratory alkalosis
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

> Hyperammonaemia + low citrulline + HIGH orotic acid = OTC deficiency.', '{"0": "CPS-I deficiency also gives hyperammonaemia with low citrulline, but orotic acid is **not** raised, because no carbamoyl phosphate is formed.\n\n**Would be correct if** urine orotic acid were **normal or low**.", "1": "Argininosuccinate synthetase deficiency (citrullinaemia) causes a **very high** citrulline.\n\n**Would be correct if** plasma **citrulline were markedly raised**.", "2": "Arginase deficiency presents later with progressive spastic diplegia; ammonia is only mildly raised.\n\n**Would be correct if** a child had **progressive spasticity of the legs** with high plasma arginine.", "3": "UMP synthase deficiency (hereditary orotic aciduria) raises orotic acid **without hyperammonaemia** and causes megaloblastic anaemia.\n\n**Would be correct if** a child had **megaloblastic anaemia not responding to B12 or folate** with normal ammonia."}'),
  ('BCH-0066', 'Biochemistry', 'Protein and amino acid metabolism', 'Ammonia metabolism', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A patient with decompensated cirrhosis becomes confused and drowsy after a gastrointestinal bleed. Ammonia is raised. Which biochemical mechanism contributes most directly to ammonia''s toxicity in brain astrocytes?', '["Ammonia inhibits haem synthesis in neurons", "Ammonia is oxidised to nitric oxide, causing vasodilation", "Ammonia blocks the Na+/K+ ATPase directly in red cells", "Ammonia is converted to glutamine, which accumulates and causes astrocyte swelling, while α-ketoglutarate is depleted", "Ammonia is converted to urea inside the brain, causing osmotic shrinkage"]', 3, 3, 'The brain has no urea cycle. Astrocytes detoxify ammonia with **glutamine synthetase**.

```flow
NH3 + α-ketoglutarate → (glutamate dehydrogenase) → glutamate
Glutamate + NH3 → (glutamine synthetase, ATP) → GLUTAMINE
Glutamine accumulates in astrocytes → osmotic swelling → cerebral oedema
α-KG drained from TCA cycle → ATP ↓
Glutamate ↓ → GABA ↓ and excitatory/inhibitory imbalance
```

## Hepatic encephalopathy: precipitants and treatment
| Precipitants | Treatment |
|---|---|
| **GI bleed** (protein load in gut) | **Lactulose**: acidifies colon, traps NH4+, laxative |
| Infection, SBP | **Rifaximin**: reduces ammonia-producing bacteria |
| Constipation | Treat cause |
| Hypokalaemia, diuretics, alkalosis | Correct K+ (hypokalaemia ↑ renal NH3 production) |
| Sedatives | Avoid |

Inherited hyperammonaemia is also treated with **sodium benzoate** (glycine → hippurate) and **phenylbutyrate** (glutamine → phenylacetylglutamine).

> Brain detoxifies NH3 into glutamine: swelling + α-KG depletion.', '{"0": "Lead, not ammonia, inhibits haem synthesis (ALA dehydratase and ferrochelatase).\n\n**Would be correct if** a child had **microcytic anaemia with basophilic stippling and encephalopathy** from lead.", "1": "Nitric oxide comes from arginine via NOS, not from ammonia oxidation.\n\n**Would be correct if** the question asked about **hyperdynamic circulation in cirrhosis** driven by NO.", "2": "Ammonia does not directly block red cell Na+/K+ ATPase; digoxin does inhibit this pump.\n\n**Would be correct if** the question asked how **digoxin** acts on cardiac myocytes.", "4": "The brain lacks the urea cycle; urea is made only in the liver.\n\n**Would be correct if** the question asked about **dialysis disequilibrium**, where rapid urea removal causes brain swelling."}'),
  ('BCH-0067', 'Biochemistry', 'Protein and amino acid metabolism', 'Amino acid transport', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 22-year-old man has recurrent kidney stones since adolescence. The stones are radiolucent-to-faintly opaque, and urine microscopy shows flat hexagonal crystals. Urinary cyanide-nitroprusside test is positive. Which amino acids are lost in his urine?', '["Phenylalanine and tyrosine", "Neutral amino acids including tryptophan", "Leucine, isoleucine and valine", "Glycine, proline and hydroxyproline only", "Cystine, ornithine, lysine and arginine"]', 0, 4, '**Cystinuria** (autosomal recessive): defect of the dibasic amino acid transporter in the **proximal tubule and gut**, so **Cystine, Ornithine, Lysine and Arginine (COLA)** are lost in urine. **Cystine is poorly soluble** and forms stones; the others are harmless.

## Cystinuria
| Feature | |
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

> Hexagonal crystals + COLA in urine = cystinuria.', '{"0": "Phenylalanine and tyrosine are not handled by this transporter; their metabolism is affected in PKU.\n\n**Would be correct if** the question asked which amino acids are raised in **PKU or tyrosinaemia**.", "1": "Loss of neutral amino acids including tryptophan is Hartnup disease, which causes a pellagra-like rash, not stones.\n\n**Would be correct if** he had a **photosensitive rash, ataxia and diarrhoea** improved by niacin.", "2": "The branched-chain amino acids accumulate in maple syrup urine disease, not cystinuria.\n\n**Would be correct if** a newborn had **sweet-smelling urine and encephalopathy**.", "3": "Glycine, proline and hydroxyproline are lost in iminoglycinuria, a benign condition without stones.\n\n**Would be correct if** an **otherwise healthy person** had these amino acids found by chance in the urine."}'),
  ('BCH-0068', 'Biochemistry', 'Protein and amino acid metabolism', 'Amino acid transport', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 10-year-old boy has intermittent episodes of a red, scaly rash on sun-exposed skin, unsteady gait and diarrhoea. His diet is adequate, and plasma tryptophan is low while urine contains large amounts of neutral amino acids. Symptoms improve with oral nicotinamide. What is the underlying defect?', '["Deficiency of tryptophan hydroxylase", "Defective dibasic amino acid transporter", "Excess tryptophan diversion to serotonin by a tumour", "Defective neutral amino acid transporter in the kidney and intestine", "Deficiency of kynureninase from isoniazid"]', 3, 3, '**Hartnup disease** (autosomal recessive): defect of the **neutral amino acid transporter (SLC6A19)** in the **proximal tubule and small intestine**. **Tryptophan** is poorly absorbed and lost in urine, so less is available to make **niacin (NAD+)**.

```flow
Tryptophan → kynurenine pathway (needs B6, B2) → niacin → NAD+/NADP+
Hartnup: tryptophan absorption ↓ + urinary loss → niacin ↓ → PELLAGRA-like disease
```

## Causes of pellagra (niacin deficiency)
| Cause | Mechanism |
|---|---|
| Diet based on **maize** | Niacin bound, low tryptophan |
| **Hartnup disease** | Tryptophan transport defect |
| **Carcinoid syndrome** | Tryptophan diverted to **serotonin** |
| **Isoniazid** | Causes **B6** deficiency (B6 needed to make niacin) |
| Alcoholism | Poor diet |

**Pellagra: the 3 Ds**: **Dermatitis** (photosensitive, Casal necklace), **Diarrhoea**, **Dementia** (and Death).

> Pellagra + neutral aminoaciduria = Hartnup (tryptophan lost).', '{"0": "Tryptophan hydroxylase makes serotonin; its deficiency does not cause neutral aminoaciduria.\n\n**Would be correct if** the question asked for the **rate-limiting enzyme of serotonin synthesis**.", "1": "The dibasic amino acid transporter defect is cystinuria (COLA), which causes stones, not pellagra.\n\n**Would be correct if** he had **recurrent kidney stones with hexagonal crystals**.", "2": "Carcinoid tumours divert tryptophan to serotonin and can cause pellagra, but without neutral aminoaciduria, and they are rare in children.\n\n**Would be correct if** an adult had **flushing, diarrhoea and right heart valve disease** with raised urinary 5-HIAA.", "4": "Isoniazid causes B6 deficiency and so reduces niacin synthesis, but he takes no drugs and has aminoaciduria.\n\n**Would be correct if** a patient on **anti-tuberculosis treatment** without pyridoxine developed pellagra and neuropathy."}'),
  ('BCH-0069', 'Biochemistry', 'Protein and amino acid metabolism', 'Aminoacidopathies', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'An infant diagnosed with phenylketonuria on newborn screening has been strictly kept on a low-phenylalanine diet with good blood phenylalanine control. Despite this, she develops progressive neurological deterioration with hypotonia and seizures. What is the most likely explanation?', '["Excess dietary tyrosine", "Deficiency of homogentisate oxidase", "Poor compliance with the diet", "Deficiency of tetrahydrobiopterin (BH4) synthesis or recycling", "Coexisting tyrosinase deficiency"]', 3, 3, '**Phenylalanine hydroxylase** needs the cofactor **tetrahydrobiopterin (BH4)**. BH4 is **also** needed by **tyrosine hydroxylase** (dopamine, noradrenaline) and **tryptophan hydroxylase** (serotonin). A defect in BH4 synthesis or recycling (**dihydropteridine reductase**) is called **"malignant" PKU**.

```flow
BH4 deficiency
→ phenylalanine hydroxylase ↓ → phenylalanine ↑ (controlled by diet)
→ tyrosine hydroxylase ↓ → dopamine, noradrenaline ↓
→ tryptophan hydroxylase ↓ → serotonin ↓
→ neurological deterioration DESPITE diet
```

## Classic vs BH4-related PKU
| Feature | Classic PKU | **BH4 deficiency** |
|---|---|---|
| Defect | Phenylalanine hydroxylase | **BH4 synthesis / DHPR** |
| Neurotransmitters | Normal | **Low** |
| Low-Phe diet alone | **Effective** | **Not enough** |
| Treatment | Diet | Diet + **BH4 (sapropterin)** + **L-dopa, 5-hydroxytryptophan** + folinic acid |

All babies with high phenylalanine on screening should be tested for BH4 defects.

> PKU worsening despite good diet = BH4 deficiency (neurotransmitters also fail).', '{"0": "Tyrosine is **supplemented** in PKU because it becomes essential; it does not cause neurological decline.\n\n**Would be correct if** the question asked which amino acid becomes **essential** in PKU.", "1": "Homogentisate oxidase deficiency (alkaptonuria) is benign in infancy and causes no neurological decline.\n\n**Would be correct if** an infant''s **nappies turned black** on standing.", "2": "Her phenylalanine is well controlled, which rules out poor compliance.\n\n**Would be correct if** blood **phenylalanine levels were persistently high**.", "4": "Tyrosinase deficiency (albinism) affects pigment, not neurological function.\n\n**Would be correct if** she had **absent pigment and nystagmus** with normal neurology."}'),
  ('BCH-0070', 'Biochemistry', 'Protein and amino acid metabolism', 'Nitrogen transport', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'During prolonged exercise and fasting, muscle breaks down amino acids and must send the nitrogen safely to the liver for urea synthesis. Which amino acid carries nitrogen from muscle to the liver and also delivers a carbon skeleton for gluconeogenesis?', '["Leucine", "Lysine", "Alanine", "Tryptophan", "Aspartate"]', 2, 2, 'In muscle, amino groups are transferred to **pyruvate** to form **alanine** (by alanine aminotransferase). Alanine travels to the liver, where it is transaminated back to **pyruvate** (for **gluconeogenesis**) and the nitrogen enters the **urea cycle**. This is the **glucose-alanine cycle**.

```flow
Muscle: amino acids → NH2 → glutamate → (ALT) + pyruvate → ALANINE
→ blood → liver
Liver: alanine → (ALT) → pyruvate → glucose → back to muscle
          NH2 → glutamate → NH3 → urea cycle
```

## Nitrogen carriers in blood
| Carrier | From | Notes |
|---|---|---|
| **Alanine** | **Muscle** | Glucose-alanine cycle, gluconeogenic |
| **Glutamine** | Most tissues, brain | Non-toxic NH3 carrier; kidney uses it for **NH4+ excretion** in acidosis |

## Transamination
All aminotransferases need **pyridoxal phosphate (B6)**. **ALT** (alanine ↔ pyruvate) is more liver-specific than **AST** (aspartate ↔ oxaloacetate).

> Alanine carries muscle nitrogen to the liver and becomes glucose.', '{"0": "Leucine is purely ketogenic; it cannot carry nitrogen to the liver as a gluconeogenic carbon skeleton.\n\n**Would be correct if** the question asked which amino acid is **purely ketogenic** and stimulates muscle protein synthesis.", "1": "Lysine is also purely ketogenic and is not a nitrogen shuttle.\n\n**Would be correct if** the question asked for an **essential, purely ketogenic** amino acid used in a ketogenic diet.", "3": "Tryptophan is the precursor of serotonin, melatonin and niacin, not a nitrogen shuttle.\n\n**Would be correct if** the question asked which amino acid is the precursor of **niacin and serotonin**.", "4": "Aspartate donates the **second nitrogen of urea** inside the liver; it is not the main carrier from muscle.\n\n**Would be correct if** the question asked which amino acid **supplies the second nitrogen atom of urea**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0071', 'Biochemistry', 'Protein and amino acid metabolism', 'Amino acid derivatives', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Adrenaline is made mainly in the adrenal medulla because one enzyme there is induced by the high concentration of cortisol flowing from the adrenal cortex through the intra-adrenal portal circulation. Which enzyme is this?', '["Phenylethanolamine N-methyltransferase (PNMT)", "Tyrosine hydroxylase", "DOPA decarboxylase", "Dopamine β-hydroxylase", "Catechol-O-methyltransferase"]', 0, 0, '**PNMT** converts **noradrenaline → adrenaline** by adding a methyl group from **S-adenosylmethionine (SAM)**. Its expression is **induced by cortisol**, which reaches the medulla in very high concentration via the cortico-medullary portal blood.

```flow
Tyrosine → (tyrosine hydroxylase, BH4; RATE-LIMITING) → L-DOPA
→ (DOPA decarboxylase, B6) → dopamine
→ (dopamine β-hydroxylase, vitamin C, Cu) → noradrenaline
→ (PNMT, SAM; induced by CORTISOL) → adrenaline
```

## Breakdown
| Enzyme | Product | Urine test |
|---|---|---|
| **MAO** and **COMT** | **Metanephrines**, **VMA** | Phaeochromocytoma screening |
| | **HVA** (from dopamine) | Neuroblastoma |

**Clinical link**: phaeochromocytomas **outside the adrenal** (paragangliomas) make mainly **noradrenaline**, because they lack cortisol-induced PNMT.

> Cortisol induces PNMT: noradrenaline → adrenaline in the medulla.', '{"1": "Tyrosine hydroxylase is the rate-limiting enzyme of catecholamine synthesis but is not the cortisol-induced step.\n\n**Would be correct if** the question asked for the **rate-limiting** enzyme, the target of **metyrosine**.", "2": "DOPA decarboxylase makes dopamine and needs vitamin B6; carbidopa inhibits it peripherally.\n\n**Would be correct if** the question asked which enzyme **carbidopa** blocks to raise brain L-DOPA.", "3": "Dopamine β-hydroxylase makes noradrenaline and needs vitamin C and copper.\n\n**Would be correct if** the question asked which step needs **ascorbic acid and copper**.", "4": "COMT breaks catecholamines down to metanephrines; it does not make adrenaline.\n\n**Would be correct if** the question asked which enzyme **entacapone** blocks in Parkinson disease."}'),
  ('BCH-0072', 'Biochemistry', 'Protein and amino acid metabolism', 'Amino acid derivatives', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'The first step of haem synthesis occurs in mitochondria and is the rate-limiting step. Which amino acid condenses with succinyl-CoA in this reaction?', '["Glutamate", "Glycine", "Histidine", "Serine", "Aspartate"]', 1, 1, '**ALA synthase** condenses **glycine + succinyl-CoA** to form **δ-aminolaevulinic acid (ALA)**. It needs **vitamin B6 (PLP)** and is inhibited by haem.

## Amino acids and their important products
| Amino acid | Products |
|---|---|
| **Glycine** | **Haem** (with succinyl-CoA), **creatine**, glutathione, purines, bile salt conjugates (glycocholate) |
| **Glutamate** | **GABA** (B6), glutathione |
| **Tryptophan** | **Serotonin**, **melatonin**, **niacin** |
| **Tyrosine** | **Catecholamines**, **thyroid hormones**, **melanin** |
| **Histidine** | **Histamine** |
| **Arginine** | **Nitric oxide**, creatine, urea |
| Methionine | **SAM** (methyl donor), cysteine |

**B6 deficiency** (e.g. isoniazid) → ALA ↓ → **sideroblastic anaemia**.

> Haem: glycine + succinyl-CoA via ALA synthase (B6).', '{"0": "Glutamate is the precursor of GABA and part of glutathione, not haem.\n\n**Would be correct if** the question asked for the precursor of the inhibitory neurotransmitter **GABA**.", "2": "Histidine is decarboxylated to histamine.\n\n**Would be correct if** the question asked for the precursor of **histamine**.", "3": "Serine donates one-carbon units (to folate) and makes sphingolipids and phospholipids, not ALA.\n\n**Would be correct if** the question asked for the amino acid that, with palmitoyl-CoA, starts **sphingolipid** synthesis.", "4": "Aspartate supplies a nitrogen of urea and atoms of pyrimidines and purines.\n\n**Would be correct if** the question asked which amino acid provides the **second nitrogen of urea**."}'),
  ('BCH-0073', 'Biochemistry', 'Protein and amino acid metabolism', 'Amino acid derivatives', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Endothelial cells respond to shear stress and acetylcholine by producing a gaseous vasodilator that activates guanylyl cyclase in smooth muscle. From which amino acid is it made?', '["Citrulline", "Ornithine", "Arginine", "Glutamine", "Lysine"]', 2, 2, '**Nitric oxide synthase (NOS)** converts **L-arginine → NO + citrulline**, using NADPH, O2 and BH4.

```flow
Arginine → (eNOS; NADPH, BH4, Ca2+-calmodulin) → NO + citrulline
NO → smooth muscle → guanylyl cyclase → cGMP ↑ → relaxation (vasodilation)
```

## NOS types
| Isoform | Site | Role |
|---|---|---|
| **eNOS** | Endothelium | Vasodilation, inhibits platelets |
| **nNOS** | Neurons | Neurotransmission, penile erection |
| **iNOS** | Macrophages (induced by cytokines) | Killing microbes; **septic shock** hypotension |

**Drugs**: nitrates release NO; **sildenafil** blocks PDE-5 (prolongs cGMP), so it must **not** be combined with nitrates.

> NO comes from arginine (citrulline is the by-product).', '{"0": "Citrulline is the by-product of NO synthesis, not the substrate.\n\n**Would be correct if** the question asked which amino acid is **formed alongside NO**.", "1": "Ornithine is a urea cycle intermediate formed when arginase splits arginine into urea; it does not make NO.\n\n**Would be correct if** the question asked what **arginase** produces besides urea.", "3": "Glutamine carries nitrogen and ammonia, not a vasodilator precursor.\n\n**Would be correct if** the question asked for the main **non-toxic carrier of ammonia** in blood.", "4": "Lysine is a purely ketogenic essential amino acid and part of collagen cross-links (hydroxylysine).\n\n**Would be correct if** the question asked which residue is **hydroxylated** in collagen for cross-linking, along with proline."}'),
  ('BCH-0074', 'Biochemistry', 'Protein and amino acid metabolism', 'Essential amino acids', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A dietitian designs a vegetarian diet for a growing child and must ensure enough essential amino acids. Which group consists only of essential amino acids for adults?', '["Alanine, glycine, serine and glutamate", "Tyrosine, cysteine, arginine and glutamine", "Aspartate, asparagine, proline and alanine", "Leucine, lysine, methionine and tryptophan", "Glycine, histidine, glutamine and serine"]', 3, 3, 'Essential amino acids cannot be made by the body and must come from the diet. Mnemonic: **PVT TIM HaLL**.

## Essential amino acids
| P | V | T | T | I | M | H | L | L |
|---|---|---|---|---|---|---|---|---|
| Phenylalanine | Valine | Threonine | Tryptophan | Isoleucine | Methionine | Histidine | Leucine | Lysine |

## Glucogenic or ketogenic
| Type | Amino acids |
|---|---|
| **Purely ketogenic** | **Leucine, lysine** |
| Both | Phenylalanine, tyrosine, tryptophan, isoleucine, threonine |
| Glucogenic | All others (e.g. methionine, valine, histidine) |

**Conditionally essential**: **arginine** (growth), **tyrosine** (in PKU), **cysteine** (in homocystinuria, preterm infants).

**Limiting amino acids**: cereals lack **lysine**, pulses lack **methionine**; combining them (**dal-roti**) gives complete protein.

> PVT TIM HaLL; cereals short of lysine, pulses short of methionine.', '{"0": "All four are non-essential: the body makes them from glycolytic and TCA intermediates.\n\n**Would be correct if** the question asked for amino acids made directly from **pyruvate, 3-phosphoglycerate or α-ketoglutarate**.", "1": "Tyrosine and cysteine are conditionally essential, while arginine and glutamine are made in the body.\n\n**Would be correct if** the question asked which amino acids become **conditionally essential** in certain diseases or growth.", "2": "These are non-essential amino acids.\n\n**Would be correct if** the question asked for amino acids made from **oxaloacetate, glutamate and pyruvate** in the body.", "4": "Only histidine here is essential; glycine, glutamine and serine are made in the body.\n\n**Would be correct if** the question asked which amino acid is essential mainly for **infants** (histidine)."}'),
  ('BCH-0075', 'Biochemistry', 'Protein and amino acid metabolism', 'Nitrogen balance', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'In which of the following situations is a person most likely to be in positive nitrogen balance?', '["A patient with 40% body surface area burns", "A patient with untreated type 1 diabetes", "A healthy adult on a diet lacking lysine", "A patient on high-dose prednisolone for 3 months", "A woman in the third trimester of pregnancy"]', 0, 4, '**Nitrogen balance** = nitrogen intake (dietary protein) − nitrogen loss (urine urea, faeces, skin).

| Balance | Meaning | Examples |
|---|---|---|
| **Positive** (intake > loss) | **Net protein synthesis** | **Growth**, **pregnancy**, lactation, recovery from illness, anabolic steroids, insulin, GH |
| Zero | Equilibrium | Healthy adult on adequate diet |
| **Negative** (loss > intake) | **Net protein breakdown** | **Starvation**, **burns**, trauma, sepsis, surgery, **uncontrolled diabetes**, **excess cortisol**, cancer cachexia, **lack of one essential amino acid** |

A diet missing even **one essential amino acid** causes negative balance, because protein synthesis stops and the other amino acids are deaminated.

> Positive N balance = growth or pregnancy; catabolic states are negative.', '{"0": "Severe burns are highly catabolic: muscle protein breaks down for gluconeogenesis and healing, causing negative balance.\n\n**Would be correct if** the patient were in the **recovery phase** after burns with good nutrition and wound healing.", "1": "Insulin deficiency increases protein breakdown and gluconeogenesis, giving negative balance.\n\n**Would be correct if** the patient had **just started insulin** and was regaining weight.", "2": "Lack of a single essential amino acid halts protein synthesis, so balance becomes negative.\n\n**Would be correct if** the diet were **complete** and the adult were still growing.", "3": "Long-term glucocorticoids break down muscle protein (proximal myopathy), giving negative balance.\n\n**Would be correct if** the drug were an **anabolic steroid** such as nandrolone."}'),
  ('BCH-0076', 'Biochemistry', 'Protein and amino acid metabolism', 'Amino acid derivatives', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 30-year-old man starting treatment for pulmonary tuberculosis is not given pyridoxine. After an accidental overdose of isoniazid he has repeated seizures. Reduced synthesis of which neurotransmitter, and from which amino acid, best explains the seizures?', '["GABA, from glutamate", "Serotonin, from tryptophan", "Dopamine, from tyrosine", "Histamine, from histidine", "Glycine, from serine"]', 0, 0, '**Glutamate decarboxylase (GAD)** converts **glutamate → GABA**, the main **inhibitory** neurotransmitter. GAD needs **pyridoxal phosphate (vitamin B6)**. Isoniazid binds and depletes pyridoxine and inhibits pyridoxine kinase, so **GABA falls** while excitatory glutamate stays high: **seizures**.

```flow
Isoniazid → B6 (PLP) depleted
→ glutamate decarboxylase ↓ → GABA ↓
→ loss of inhibition → refractory seizures
Treatment: IV PYRIDOXINE (gram for gram of isoniazid) + benzodiazepines
```

## Isoniazid and B6
| Effect | Mechanism |
|---|---|
| **Seizures** (overdose) | **GABA ↓** |
| **Peripheral neuropathy** | B6 deficiency |
| **Sideroblastic anaemia** | ALA synthase ↓ |
| Pellagra | Niacin synthesis from tryptophan ↓ |

Seizures from isoniazid often do not respond to benzodiazepines alone, because GABA itself is lacking.

> Isoniazid → B6 ↓ → GABA ↓ → seizures. Give pyridoxine.', '{"1": "Serotonin synthesis uses B6 too (aromatic decarboxylase), but low serotonin causes mood change, not acute seizures.\n\n**Would be correct if** the question asked which neurotransmitter is targeted by **SSRIs** for depression.", "2": "Dopamine also needs B6 for DOPA decarboxylase, but reduced dopamine causes parkinsonism, not seizures.\n\n**Would be correct if** a patient developed **rigidity and bradykinesia** after a dopamine-depleting drug.", "3": "Histamine synthesis needs B6, but low histamine does not cause seizures.\n\n**Would be correct if** the question asked which amine mediates **allergic wheal and flare**.", "4": "Glycine is an inhibitory transmitter in the spinal cord made from serine, but its loss is not the mechanism of isoniazid seizures.\n\n**Would be correct if** the question asked about **strychnine**, which blocks glycine receptors."}'),
  ('BCH-0077', 'Biochemistry', 'Protein and amino acid metabolism', 'Amino acid derivatives', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Creatinine is used to estimate kidney function because it is produced from muscle creatine at a steady rate. Which three amino acids are needed to synthesise creatine?', '["Glycine, glutamate and cysteine", "Glycine, arginine and methionine", "Lysine, proline and glycine", "Tyrosine, tryptophan and phenylalanine", "Aspartate, glutamine and glycine"]', 1, 1, 'Creatine synthesis needs **glycine**, **arginine** (donates the amidino group) and **methionine** (as **SAM**, donates a methyl group).

```flow
Kidney: arginine + glycine → (arginine:glycine amidinotransferase) → guanidinoacetate
Liver: guanidinoacetate + SAM (from methionine) → creatine
Muscle: creatine + ATP ⇌ creatine phosphate (creatine kinase)
Creatine / creatine phosphate → spontaneous, non-enzymatic → CREATININE → urine
```

## Why creatinine reflects GFR
| Feature | |
|---|---|
| Made at a near-constant rate | Proportional to **muscle mass** |
| Freely filtered | Small, not protein-bound |
| Slight tubular secretion | Overestimates GFR a little (trimethoprim, cimetidine block it) |
| Low in | Elderly, amputees, cachexia (GFR overestimated) |

## Common tripeptide confusion
**Glutathione** = **glutamate, cysteine, glycine**.

> Creatine: glycine + arginine + methionine (SAM). Glutathione: glutamate + cysteine + glycine.', '{"0": "Glycine, glutamate and cysteine make glutathione, the main intracellular antioxidant.\n\n**Would be correct if** the question asked for the components of **glutathione**.", "2": "Lysine, proline and glycine are the key amino acids of collagen.\n\n**Would be correct if** the question asked which amino acids are **abundant in collagen** (glycine every third residue).", "3": "These are the aromatic amino acids, precursors of catecholamines, serotonin and thyroid hormone.\n\n**Would be correct if** the question asked for the **aromatic amino acids**.", "4": "Aspartate, glutamine and glycine contribute atoms to **purine** rings.\n\n**Would be correct if** the question asked which amino acids give atoms to the **purine ring**."}'),
  ('BCH-0078', 'Biochemistry', 'Protein and amino acid metabolism', 'Protein turnover', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A patient with multiple myeloma is treated with bortezomib. Myeloma cells produce huge amounts of immunoglobulin, and many misfolded proteins must be cleared. Which process does bortezomib block?', '["Autophagy of organelles by lysosomes", "Folding of proteins by chaperones in the endoplasmic reticulum", "Degradation of ubiquitin-tagged proteins by the 26S proteasome", "Glycosylation of proteins in the Golgi apparatus", "Translation of mRNA on ribosomes"]', 2, 2, 'Cells remove damaged, misfolded and short-lived proteins through the **ubiquitin-proteasome pathway**. **Bortezomib** inhibits the **26S proteasome**. Misfolded proteins build up, causing ER stress and apoptosis, which myeloma cells (with their huge protein output) cannot tolerate.

```flow
Misfolded protein
→ ubiquitin attached (E1 activating, E2 conjugating, E3 ligase)
→ polyubiquitin chain = "destroy" tag
→ 26S proteasome unfolds and cuts it into peptides (ATP-dependent)
Bortezomib blocks proteasome → proteins pile up → ER stress → apoptosis
```

## Two protein disposal systems
| System | Handles | Clinical link |
|---|---|---|
| **Ubiquitin-proteasome** | Cytosolic and nuclear proteins, misfolded proteins | **Bortezomib**; defective in some neurodegeneration |
| **Lysosome (autophagy)** | Long-lived proteins, organelles, endocytosed material | **Lysosomal storage diseases** |

> Bortezomib blocks the proteasome that destroys ubiquitin-tagged proteins.', '{"0": "Lysosomal autophagy digests organelles and long-lived proteins; bortezomib does not target it.\n\n**Would be correct if** the question asked about drugs like **hydroxychloroquine** that impair lysosomal function.", "1": "Chaperones (such as heat shock proteins) help proteins fold; bortezomib does not block them.\n\n**Would be correct if** the question asked which proteins **assist folding** and are induced by cell stress (HSP70).", "3": "Golgi glycosylation adds sugars and mannose-6-phosphate tags.\n\n**Would be correct if** the question were about **I-cell disease**, where failure to add mannose-6-phosphate misroutes lysosomal enzymes.", "4": "Translation is blocked by antibiotics such as tetracyclines and by toxins like diphtheria toxin.\n\n**Would be correct if** the drug were **diphtheria toxin**, which inactivates eukaryotic elongation factor 2."}'),
  ('BCH-0079', 'Biochemistry', 'Protein and amino acid metabolism', 'Aminoacidopathies', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 3-month-old infant has failure to thrive, vomiting, an enlarged liver with coagulopathy, renal Fanconi syndrome and rickets. The urine smells like boiled cabbage, and succinylacetone is raised in blood and urine. Which treatment specifically targets the underlying pathway?', '["Nitisinone, which blocks 4-hydroxyphenylpyruvate dioxygenase", "Sapropterin (tetrahydrobiopterin)", "Pyridoxine (vitamin B6)", "Sodium benzoate", "Betaine"]', 0, 0, '**Tyrosinaemia type I** (hepatorenal): deficiency of **fumarylacetoacetate hydrolase**, the last enzyme of tyrosine breakdown. Toxic **fumarylacetoacetate** and **succinylacetone** damage liver and kidney.

```flow
Tyrosine → 4-hydroxyphenylpyruvate
→ (4-HPPD, BLOCKED BY NITISINONE) → homogentisate
→ maleylacetoacetate → fumarylacetoacetate
→ (FAH, deficient) → fumarate + acetoacetate
FAH ↓ → fumarylacetoacetate + SUCCINYLACETONE → liver failure, Fanconi syndrome, porphyria-like crises
```

## Tyrosinaemia type I
| Feature | |
|---|---|
| Liver | Failure, coagulopathy, **high risk of hepatocellular carcinoma** |
| Kidney | **Fanconi syndrome**, hypophosphataemic rickets |
| Nerves | Porphyria-like crises (succinylacetone inhibits ALA dehydratase) |
| Odour | Cabbage |
| Treatment | **Nitisinone** + low tyrosine and phenylalanine diet; liver transplant if needed |

Nitisinone stops toxic products forming upstream; it is also used in **alkaptonuria**.

> Succinylacetone = tyrosinaemia I; treat with nitisinone.', '{"1": "Sapropterin (BH4) treats BH4-responsive PKU and BH4 deficiency.\n\n**Would be correct if** the infant had **raised phenylalanine** that fell with a BH4 loading test.", "2": "Pyridoxine treats B6-responsive homocystinuria and isoniazid toxicity.\n\n**Would be correct if** the child had **homocystinuria** with lens dislocation and thrombosis.", "3": "Sodium benzoate removes nitrogen in urea cycle disorders.\n\n**Would be correct if** the infant had **hyperammonaemic encephalopathy** from a urea cycle defect.", "4": "Betaine remethylates homocysteine to methionine in homocystinuria.\n\n**Would be correct if** the child had **homocystinuria not responding to pyridoxine**."}'),
  ('BCH-0080', 'Biochemistry', 'Protein and amino acid metabolism', 'Organic acidaemias', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 2-week-old infant has vomiting, lethargy and a severe high anion gap metabolic acidosis with ketosis and hyperammonaemia. Urine shows large amounts of methylmalonic acid. Serum vitamin B12 is normal. Which enzyme is most likely deficient?', '["Methylmalonyl-CoA mutase", "Propionyl-CoA carboxylase", "Branched-chain α-keto acid dehydrogenase", "Ornithine transcarbamylase", "Medium-chain acyl-CoA dehydrogenase"]', 0, 0, '**Methylmalonic acidaemia**: deficiency of **methylmalonyl-CoA mutase**, which needs **adenosylcobalamin (B12)**. It converts **methylmalonyl-CoA → succinyl-CoA**.

```flow
Valine, Odd-chain fatty acids, Methionine, Isoleucine, Threonine ("VOMIT")
→ propionyl-CoA
→ (propionyl-CoA carboxylase, BIOTIN) → methylmalonyl-CoA
→ (methylmalonyl-CoA mutase, B12) → succinyl-CoA → TCA cycle
Mutase ↓ → methylmalonic acid ↑ → acidosis, ketosis, hyperammonaemia
```

## Organic acidaemias
| Disorder | Enzyme | Cofactor | Marker |
|---|---|---|---|
| **Propionic acidaemia** | Propionyl-CoA carboxylase | **Biotin** | Propionic acid, methylcitrate |
| **Methylmalonic acidaemia** | **Methylmalonyl-CoA mutase** | **B12** | **Methylmalonic acid** |

Hyperammonaemia occurs because propionyl-CoA inhibits N-acetylglutamate synthase.

**B12 deficiency** raises **both methylmalonic acid and homocysteine**; **folate deficiency** raises only homocysteine.

**Treatment**: restrict VOMIT precursors, **hydroxocobalamin** trial, carnitine, avoid fasting.

> Methylmalonic acid ↑ with normal B12 = methylmalonyl-CoA mutase deficiency.', '{"1": "Propionyl-CoA carboxylase deficiency (propionic acidaemia) gives a similar crisis but raises propionic acid and methylcitrate, not methylmalonic acid.\n\n**Would be correct if** urine showed **propionic acid and methylcitrate** without methylmalonic acid.", "2": "BCKDH deficiency (MSUD) causes a maple syrup odour and raised leucine.\n\n**Would be correct if** the infant''s urine smelled of **burnt sugar** with raised branched-chain amino acids.", "3": "OTC deficiency causes hyperammonaemia **without** acidosis (often respiratory alkalosis) and raises orotic acid.\n\n**Would be correct if** the infant had **very high ammonia with respiratory alkalosis and orotic aciduria**.", "4": "MCAD deficiency causes **hypoketotic** hypoglycaemia, usually after the newborn period during fasting.\n\n**Would be correct if** a toddler had **hypoglycaemia without ketones** after fasting with raised C8 acylcarnitine."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Biochemistry', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BCH-0061' AND 'BCH-0080';

INSERT INTO question_counters (prefix, n) VALUES ('BCH', 80) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 80);
