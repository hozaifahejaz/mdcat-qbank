-- PGET Paper I and FCPS Part 1: Physiology, Renal system and acid-base, 20 questions (PHS-0081 to PHS-0100).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0081', 'Physiology', 'Renal system and acid-base', 'Body fluid compartments', 'easy', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 70 kg man has a total body water of about 42 L. Roughly how much of this is in the extracellular fluid, and which marker measures that compartment?', '["28 L; inulin", "14 L; Evans blue", "3 L; Evans blue", "42 L; deuterium oxide", "14 L; inulin or mannitol"]', 0, 4, '**Total body water ≈ 60%** of body weight (42 L in 70 kg). **ICF ≈ ⅔** (28 L), **ECF ≈ ⅓** (14 L). ECF divides into **interstitial fluid (¾)** and **plasma (¼)**. ECF is measured with markers that cross capillaries but **not cell membranes**: **inulin, mannitol** (or sulfate).

## The 60-40-20 rule
| Compartment | Share of body weight | 70 kg man | Marker |
|---|---|---|---|
| **Total body water** | 60% | 42 L | **D2O, tritiated water, antipyrine** |
| ICF | 40% | 28 L | TBW − ECF |
| **ECF** | **20%** | **14 L** | **Inulin, mannitol, sulfate** |
| Interstitial | 15% | ~10.5 L | ECF − plasma |
| **Plasma** | 5% | ~3.5 L | **Evans blue, radioiodinated albumin** |

**Volume = amount of marker ÷ concentration** (after correcting for any excreted).

> 60-40-20: TBW, ICF, ECF. Inulin for ECF, Evans blue for plasma.', '{"0": "28 L is the **intracellular** volume, which cannot be measured with a single marker.\n\n**Would be correct if** the question asked for the size of the **ICF** (calculated as TBW − ECF).", "1": "Evans blue binds albumin and stays in **plasma**, so it measures plasma volume, not all ECF.\n\n**Would be correct if** the question asked which marker measures **plasma** volume.", "2": "3 L is roughly **plasma** volume, measured by Evans blue.\n\n**Would be correct if** the question asked for **plasma volume** and its marker.", "3": "42 L is total body water, measured by D2O.\n\n**Would be correct if** the question asked for **total body water** and its marker."}'),
  ('PHS-0082', 'Physiology', 'Renal system and acid-base', 'Fluid shifts (Darrow-Yannet)', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient receives 2 L of isotonic (0.9%) saline. What happens to ECF volume, ICF volume and plasma osmolarity?', '["ECF ↑, ICF ↑, osmolarity ↓", "ECF ↑, ICF ↓, osmolarity ↑", "ECF ↑ by about a third of the volume, ICF ↑ by about two-thirds", "ECF ↑, ICF unchanged, osmolarity unchanged", "ECF ↓, ICF ↑, osmolarity ↓"]', 3, 3, 'Isotonic saline has the same osmolarity as ECF. NaCl stays in the **ECF**, so ECF expands but there is **no osmotic gradient** to move water into or out of cells. ICF and osmolarity stay the same. This is why isotonic saline is used to **expand ECF volume**.

## Darrow-Yannet changes
| Change | Example | ECF vol | ICF vol | Osmolarity |
|---|---|---|---|---|
| **Isosmotic gain** | **0.9% saline** | **↑** | **—** | **—** |
| Isosmotic loss | Diarrhoea, haemorrhage | ↓ | — | — |
| Hyperosmotic gain | High salt intake, 3% saline | ↑ | ↓ | ↑ |
| Hyperosmotic loss (water loss) | Sweating, diabetes insipidus | ↓ | ↓ | ↑ |
| Hyposmotic gain | **SIADH**, water intoxication | ↑ | ↑ | ↓ |
| Hyposmotic loss | **Adrenal insufficiency** | ↓ | ↑ | ↓ |

> Isotonic fluid stays in the ECF; cells are untouched.', '{"0": "Cells swell and osmolarity falls only with **hyposmotic** gain.\n\n**Would be correct if** the patient had **SIADH** or drank large amounts of water.", "1": "Cells shrink and osmolarity rises with **hyperosmotic** gain.\n\n**Would be correct if** the patient received **3% hypertonic saline** or ate a lot of salt.", "2": "Saline stays in the ECF. It does not spread into cells.\n\n**Would be correct if** the patient received **5% dextrose**: once the glucose is used, the free water spreads through total body water, about two-thirds into cells.", "4": "ECF falls with isosmotic or hyposmotic **loss**.\n\n**Would be correct if** the patient had **adrenal insufficiency** (hyposmotic volume contraction)."}'),
  ('PHS-0083', 'Physiology', 'Renal system and acid-base', 'Inulin clearance and GFR', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Plasma inulin is 1 mg/mL, urine inulin is 60 mg/mL, and urine flow is 2 mL/min. What is the GFR?', '["30 mL/min", "60 mL/min", "240 mL/min", "120 mL/min", "2 mL/min"]', 3, 3, '**Clearance = (U × V) / P** = (60 × 2) / 1 = **120 mL/min**.

**Inulin** is freely filtered and **neither reabsorbed nor secreted**, so its clearance **equals GFR**. **Creatinine** clearance slightly **overestimates** GFR because a little creatinine is secreted.

## Clearance compared with GFR
| Clearance | Meaning | Example |
|---|---|---|
| **= GFR** | Filtered only | **Inulin** |
| **< GFR** | Net **reabsorption** | Glucose (0 normally), Na+, urea |
| **> GFR** | Net **secretion** | **PAH** (≈ RPF), creatinine (slightly) |

> C = UV/P. Inulin clearance = GFR.', '{"0": "30 comes from dividing 60 by 2 instead of multiplying.\n\n**Would be correct if** urine flow were **0.5 mL/min**.", "1": "60 uses urine concentration alone, without urine flow.\n\n**Would be correct if** urine flow were **1 mL/min**.", "2": "240 would need a urine flow of 4 mL/min or a plasma concentration of 0.5 mg/mL.\n\n**Would be correct if** plasma inulin were **0.5 mg/mL**.", "4": "2 mL/min is the urine flow.\n\n**Would be correct if** the question asked for the **urine flow rate**."}'),
  ('PHS-0084', 'Physiology', 'Renal system and acid-base', 'Filtration fraction and arteriolar tone', 'hard', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Angiotensin II at moderate levels constricts the efferent arteriole more than the afferent. What happens to GFR, renal plasma flow (RPF) and filtration fraction?', '["GFR ↓, RPF ↓, filtration fraction unchanged", "GFR ↑ or maintained, RPF ↓, filtration fraction ↑", "GFR ↑, RPF ↑, filtration fraction unchanged", "GFR ↓, RPF ↑, filtration fraction ↓", "GFR unchanged, RPF unchanged, filtration fraction unchanged"]', 1, 1, 'Constricting the **efferent** arteriole raises **glomerular capillary hydrostatic pressure** (blood is held back), so **GFR rises or is kept up**. Total resistance rises, so **RPF falls**. **Filtration fraction = GFR / RPF** therefore **rises**. This is how angiotensin II protects GFR when renal perfusion is low, and why **ACE inhibitors** can drop GFR in renal artery stenosis.

## Arteriolar changes
| Change | RPF | GFR | FF |
|---|---|---|---|
| Afferent constriction (sympathetic, **NSAIDs** block PG dilation) | ↓ | ↓ | — |
| Afferent dilation (prostaglandins) | ↑ | ↑ | — |
| **Efferent constriction (angiotensin II)** | **↓** | **↑** | **↑** |
| Efferent dilation (**ACE inhibitors**, ARBs) | ↑ | ↓ | ↓ |
| ↑ Plasma protein (dehydration) | — | ↓ | ↓ |
| Ureteric obstruction (↑ Bowman''s pressure) | — | ↓ | ↓ |

> Squeeze the exit (efferent): GFR up, RPF down, FF up.', '{"0": "This pattern follows **afferent** constriction, where both RPF and GFR fall together.\n\n**Would be correct if** the cause were **afferent** constriction, such as sympathetic stimulation or NSAIDs.", "2": "GFR and RPF rise together with **afferent dilation**.\n\n**Would be correct if** the question asked about **prostaglandins** dilating the afferent arteriole.", "3": "Lower GFR with higher RPF follows **efferent dilation**.\n\n**Would be correct if** the patient started an **ACE inhibitor** or ARB.", "4": "Angiotensin II does change glomerular haemodynamics.\n\n**Would be correct if** the question asked about a substance with no arteriolar effect, such as **inulin**."}'),
  ('PHS-0085', 'Physiology', 'Renal system and acid-base', 'PAH clearance and renal plasma flow', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Para-aminohippuric acid (PAH) is used to estimate effective renal plasma flow. Why is its clearance about equal to RPF?', '["It is filtered and fully reabsorbed", "It is filtered and almost completely secreted, so nearly all PAH entering the kidney appears in urine", "It is freely filtered but neither reabsorbed nor secreted", "It is bound to plasma protein and not filtered", "It is made by the kidney"]', 1, 1, 'PAH is both **filtered** and **secreted** by the proximal tubule (organic anion transporters). At low plasma levels almost all PAH is removed in one pass (renal extraction ~90%), so the plasma cleared equals the plasma that flowed through the kidney: **C(PAH) ≈ effective RPF**.

**RBF = RPF / (1 − haematocrit)**. Normal RPF ≈ 650 mL/min; RBF ≈ 1,200 mL/min.

## Clearance markers
| Marker | Handling | Measures |
|---|---|---|
| **Inulin** | Filtered only | **GFR** |
| Creatinine | Filtered + slight secretion | ≈ GFR (overestimates) |
| **PAH** | **Filtered + secreted** | **RPF** |
| Glucose | Filtered + fully reabsorbed (below Tm) | Clearance 0 |

> PAH: filtered and secreted, so clearance ≈ RPF.', '{"0": "Complete reabsorption gives a clearance of **zero**.\n\n**Would be correct if** the substance were **glucose** at normal plasma levels.", "2": "This describes **inulin**, whose clearance equals GFR, not RPF.\n\n**Would be correct if** the question asked about measuring **GFR**.", "3": "Protein-bound substances are not filtered; PAH is filtered and secreted.\n\n**Would be correct if** the question asked why **highly protein-bound drugs** are not cleared by filtration.", "4": "PAH is an external marker infused for the test, not made by the kidney.\n\n**Would be correct if** the question asked about **ammonia (NH4+)**, which the kidney makes from glutamine."}'),
  ('PHS-0086', 'Physiology', 'Renal system and acid-base', 'Glucose titration curve', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In a pregnant woman with normal blood glucose of 150 mg/dL after meals, glucose appears in urine. In others, glycosuria starts when plasma glucose exceeds about 200 mg/dL, although the full transport maximum is reached only at about 350 mg/dL. What explains glycosuria below the Tm?', '["All nephrons saturate together at 200 mg/dL", "Glucose is secreted at high plasma levels", "Splay: nephrons differ in their Tm, and binding is not perfectly efficient", "GFR falls in pregnancy", "Insulin blocks SGLT2"]', 2, 2, 'The **renal threshold** (~200 mg/dL) is where glucose first appears in urine; the **transport maximum (Tm)** (~350 mg/dL) is where all carriers in all nephrons are saturated. The gap between them is **splay**, due to **nephron heterogeneity** (some saturate early) and **low affinity** of the carriers. In **pregnancy**, GFR rises, so more glucose is filtered and the threshold is effectively reached at lower plasma levels.

## Glucose handling
| Plasma glucose | Urine glucose |
|---|---|
| < ~200 mg/dL | None (all reabsorbed by SGLT2/SGLT1) |
| 200–350 mg/dL | **Splay**: some appears |
| > 350 mg/dL (Tm) | Excretion rises linearly |

Causes of glycosuria with normal blood glucose: **pregnancy**, **SGLT2 inhibitors**, **Fanconi syndrome**, renal glycosuria (SGLT2 mutation).

> Threshold < Tm because of splay.', '{"0": "If all nephrons saturated together, there would be no splay; threshold and Tm would be the same.\n\n**Would be correct if** every nephron had **identical** Tm and perfect binding (an idealised kidney).", "1": "Glucose is not secreted by the kidney.\n\n**Would be correct if** the substance were **PAH**, which is filtered and secreted.", "3": "GFR **rises** in pregnancy, which increases filtered glucose.\n\n**Would be correct if** the question asked about **acute kidney injury**, where GFR falls.", "4": "Insulin does not block SGLT2; gliflozin drugs do.\n\n**Would be correct if** the patient were taking **dapagliflozin** or empagliflozin."}'),
  ('PHS-0087', 'Physiology', 'Renal system and acid-base', 'Proximal tubule reabsorption', 'easy', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which statement best describes reabsorption in the proximal convoluted tubule?', '["Fluid leaving it is very dilute", "About two-thirds of filtered Na+ and water are reabsorbed isosmotically", "It is impermeable to water", "Its water permeability is controlled by ADH", "It reabsorbs most of the filtered Na+ under aldosterone control"]', 1, 1, 'The **proximal tubule** reabsorbs about **67% of filtered Na+ and water**, together, so the fluid leaving is **isosmotic** to plasma (~300 mOsm/L). It also reabsorbs nearly all **glucose and amino acids**, about **85% of HCO3-**, most phosphate, and secretes organic acids and bases (PAH, drugs). Its permeability to water is **always high** (AQP1) and is **not** controlled by ADH.

## Nephron segments
| Segment | Na+ reabsorbed | Water | Key transporter | Controlled by |
|---|---|---|---|---|
| **Proximal tubule** | **~67%** | **Yes, isosmotic** | Na+-H+ exchange, SGLT2 | **Angiotensin II**, PTH (phosphate) |
| Thick ascending limb | ~25% | **No** | NKCC2 | |
| Distal convoluted tubule | ~5% | No | NCC | PTH (Ca2+) |
| Collecting duct | ~3% | **With ADH** | ENaC | **Aldosterone, ADH** |

> Proximal tubule: two-thirds back, isosmotic, glucose all back.', '{"0": "Dilute fluid leaves the **thick ascending limb** (the diluting segment).\n\n**Would be correct if** the question asked about the **early distal tubule**, where fluid is about 100 mOsm/L.", "2": "The proximal tubule is very water-permeable.\n\n**Would be correct if** the question asked about the **thick ascending limb**.", "3": "ADH acts on the **collecting duct**, not the proximal tubule.\n\n**Would be correct if** the question asked where **ADH** inserts aquaporin-2.", "4": "Aldosterone acts on principal cells of the **late distal tubule and collecting duct**, which reabsorb only a few per cent of Na+.\n\n**Would be correct if** the question asked where **aldosterone** acts."}'),
  ('PHS-0088', 'Physiology', 'Renal system and acid-base', 'Thick ascending limb', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A child has hypokalaemic metabolic alkalosis, high renin and aldosterone, normal blood pressure, and high urinary calcium. A defect in the same transporter blocked by furosemide is suspected. Which segment and transporter are involved?', '["Thick ascending limb; Na+-K+-2Cl- cotransporter (NKCC2)", "Distal convoluted tubule; Na+-Cl- cotransporter", "Collecting duct; ENaC", "Proximal tubule; Na+-H+ exchanger", "Collecting duct; aquaporin-2"]', 0, 0, 'This is **Bartter syndrome**: loss of **NKCC2** in the **thick ascending limb**, like taking **furosemide** all the time. The TAL is **impermeable to water** and reabsorbs NaCl, making the fluid dilute (the **diluting segment**) and building the medullary gradient. NKCC2 activity creates a **lumen-positive potential** that drives **Ca2+ and Mg2+** reabsorption between cells, so blocking it causes **hypercalciuria**.

## Bartter vs Gitelman
| | **Bartter** | Gitelman |
|---|---|---|
| Segment | **Thick ascending limb** | Distal convoluted tubule |
| Transporter | **NKCC2** | NCC |
| Mimics | **Loop diuretic** | Thiazide |
| Urine Ca2+ | **High** | **Low** |
| Serum Mg2+ | Normal or low | Low |
| Age | Infancy, childhood | Adolescence, adults |

> Bartter = lifelong furosemide = high urine calcium.', '{"1": "Loss of NCC is **Gitelman syndrome**, which causes **low** urine calcium.\n\n**Would be correct if** urinary calcium were **low** with low magnesium, mimicking a **thiazide**.", "2": "ENaC overactivity (**Liddle syndrome**) causes **hypertension** with low renin and aldosterone.\n\n**Would be correct if** the child were **hypertensive** with suppressed renin and aldosterone.", "3": "Proximal tubule defects cause **Fanconi syndrome** or proximal RTA (acidosis, not alkalosis).\n\n**Would be correct if** the child had **metabolic acidosis** with glycosuria and phosphaturia.", "4": "AQP2 defects cause **nephrogenic diabetes insipidus**, with polyuria and dilute urine, not this electrolyte picture.\n\n**Would be correct if** the child had **polyuria** that did not respond to desmopressin."}'),
  ('PHS-0089', 'Physiology', 'Renal system and acid-base', 'Aldosterone actions', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient has an aldosterone-secreting adrenal adenoma (Conn syndrome). Which set of findings is expected?', '["Hypotension, hyperkalaemia, metabolic acidosis, high renin", "Hypertension, hyperkalaemia, metabolic acidosis, low renin", "Hypertension, hypokalaemia, metabolic alkalosis, high renin", "Hypertension, hypokalaemia, metabolic alkalosis, low renin", "Oedema, hyponatraemia, high renin and aldosterone"]', 3, 3, 'Aldosterone acts on the **principal cells** of the late distal tubule and collecting duct: it increases **ENaC** and **Na+-K+ ATPase**, so **Na+ is reabsorbed** and **K+ is secreted**. It also stimulates **α-intercalated cells** to secrete **H+**. Excess aldosterone therefore causes **Na+ retention (hypertension)**, **hypokalaemia** and **metabolic alkalosis**. High BP **suppresses renin**. Oedema is absent because of **aldosterone escape** (pressure natriuresis, ANP).

## Aldosterone states
| Condition | BP | K+ | pH | Renin |
|---|---|---|---|---|
| **Primary hyperaldosteronism (Conn)** | **↑** | **↓** | **Alkalosis** | **↓** |
| Secondary hyperaldosteronism (renal artery stenosis) | ↑ | ↓ | Alkalosis | **↑** |
| Addison disease | ↓ | ↑ | Acidosis | ↑ |
| Liddle syndrome (ENaC gain) | ↑ | ↓ | Alkalosis | ↓ (aldosterone ↓ too) |

Screening: **high aldosterone:renin ratio**.

> Conn: high BP, low K+, alkalosis, low renin.', '{"0": "This is **aldosterone deficiency**, as in Addison disease.\n\n**Would be correct if** the patient had **primary adrenal insufficiency**.", "1": "Aldosterone excess causes **low** K+ and **alkalosis**, not high K+ and acidosis.\n\n**Would be correct if** the patient had **Gordon syndrome** (pseudohypoaldosteronism type 2, overactive NCC), which gives hypertension, hyperkalaemia, acidosis and low renin.", "2": "Renin would be **high** in **secondary** hyperaldosteronism, not in a primary adenoma.\n\n**Would be correct if** the patient had **renal artery stenosis** or a renin-secreting tumour.", "4": "Conn syndrome does not cause oedema (aldosterone escape), and renin is suppressed, not high.\n\n**Would be correct if** the patient had **heart failure or cirrhosis**, where low effective arterial volume drives renin, aldosterone and ADH."}'),
  ('PHS-0090', 'Physiology', 'Renal system and acid-base', 'Countercurrent multiplication and urea', 'hard', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient on a very low-protein diet has a reduced maximal urine concentrating ability, even though ADH levels are normal. Why?', '["Low protein reduces the number of aquaporin-2 channels", "Low protein blocks NKCC2 in the thick ascending limb", "The vasa recta flow increases and washes out sodium", "Low protein raises GFR so too much water is filtered", "Less urea is available to recycle into the inner medulla, lowering the medullary osmotic gradient"]', 0, 4, 'The **inner medullary gradient** (up to ~1,200 mOsm/L) comes from two sources: **NaCl** pumped out by the **thick ascending limb** (countercurrent multiplication) and **urea recycling**. ADH increases urea permeability (**UT-A1**) in the inner medullary collecting duct; urea diffuses into the interstitium and adds about **half** of the inner medullary osmolarity. With little dietary protein, less urea is made, so the gradient and maximal urine concentration fall.

```flow
NKCC2 in TAL pumps NaCl into medulla (single effect)
Countercurrent flow multiplies the gradient
ADH → urea leaves inner medullary collecting duct (UT-A1)
Urea adds to inner medullary osmolarity
Vasa recta (countercurrent exchange) preserve the gradient
ADH → AQP2 → water drawn out → concentrated urine
```

| Component | Role |
|---|---|
| Loop of Henle | Countercurrent **multiplier** |
| **Vasa recta** | Countercurrent **exchanger** (preserve gradient) |
| **Urea** | ~50% of inner medullary osmolarity |
| Loop diuretics | Abolish the gradient |

> No urea, weaker medullary gradient, weaker urine concentration.', '{"0": "Dietary protein does not control AQP2; ADH does.\n\n**Would be correct if** the patient had **nephrogenic diabetes insipidus** or took lithium.", "1": "Protein intake does not block NKCC2; loop diuretics do.\n\n**Would be correct if** the patient were taking **furosemide**, which abolishes the gradient.", "2": "Faster vasa recta flow does wash out the gradient, but a low-protein diet does not cause it.\n\n**Would be correct if** the patient had **increased medullary blood flow**, as with osmotic diuresis or vasodilators.", "3": "Low protein intake tends to **lower** GFR slightly, and GFR alone does not set the concentrating gradient.\n\n**Would be correct if** the question asked about the **hyperfiltration** caused by high-protein diets."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0091', 'Physiology', 'Renal system and acid-base', 'Potassium shifts', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man in diabetic ketoacidosis has serum K+ 5.8 mmol/L, yet his total body K+ is low. Which treatment step is most likely to cause his serum K+ to fall sharply?', '["Giving saline, which raises aldosterone", "Correcting acidosis, which moves K+ out of cells", "Insulin, which drives K+ into cells via Na+-K+ ATPase", "β-blockade, which shifts K+ into cells", "Digoxin, which pumps K+ into cells"]', 2, 2, '**Insulin** stimulates the **Na+-K+ ATPase**, moving K+ **into cells**. In DKA, insulin lack, acidosis and hyperosmolarity shift K+ **out** of cells, so serum K+ is high despite body losses in urine. Once insulin is given, K+ moves back into cells and serum K+ can fall dangerously. Hence: **give K+ with insulin once K+ < 5.5 mmol/L**, and do not start insulin if K+ < 3.3 mmol/L.

## K+ shifts between ICF and ECF
| Shift INTO cells (↓ serum K+) | Shift OUT of cells (↑ serum K+) |
|---|---|
| **Insulin** | **Insulin deficiency** |
| **β2 agonists** (salbutamol) | **β-blockers** |
| **Alkalosis** | **Acidosis** (mainly non-anion-gap) |
| | **Hyperosmolarity** (glucose) |
| | **Cell lysis** (rhabdomyolysis, tumour lysis, haemolysis) |
| | Exercise, **digoxin** toxicity (blocks pump), succinylcholine |

> Insulin and β2 agonists push K+ in; acidosis and cell damage push it out.', '{"0": "Saline expands volume and tends to **lower** aldosterone; renal K+ loss continues but is not the sharp fall seen with insulin.\n\n**Would be correct if** the question asked about **hypovolaemia**, which raises aldosterone and urinary K+ loss.", "1": "Correcting acidosis moves K+ **into** cells, not out.\n\n**Would be correct if** the question asked what happens when **acidosis develops**: K+ leaves cells.", "3": "β-blockers move K+ **out** of cells; β2 agonists move it in.\n\n**Would be correct if** the drug were **salbutamol**, which lowers serum K+.", "4": "Digoxin **blocks** the Na+-K+ ATPase; toxicity causes **hyperkalaemia**.\n\n**Would be correct if** the question asked what drug overdose raises serum K+ by blocking the pump."}'),
  ('PHS-0092', 'Physiology', 'Renal system and acid-base', 'Henderson-Hasselbalch', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Arterial blood has HCO3- 24 mmol/L and PCO2 40 mmHg. Using pK 6.1 and CO2 solubility 0.03 mmol/L per mmHg, what is the pH?', '["7.10", "7.70", "6.10", "7.24", "7.40"]', 0, 4, '**pH = pK + log [HCO3-] / (0.03 × PCO2)**

= 6.1 + log (24 / (0.03 × 40))
= 6.1 + log (24 / 1.2)
= 6.1 + log 20
= 6.1 + 1.3 = **7.40**

The pH depends on the **ratio** of HCO3- to dissolved CO2 (normal 20:1), not on either value alone.

## Primary disturbances
| Disorder | pH | Primary change | Compensation |
|---|---|---|---|
| Metabolic acidosis | ↓ | ↓ HCO3- | ↓ PCO2 (hyperventilation) |
| Metabolic alkalosis | ↑ | ↑ HCO3- | ↑ PCO2 (hypoventilation) |
| Respiratory acidosis | ↓ | ↑ PCO2 | ↑ HCO3- (kidney, days) |
| Respiratory alkalosis | ↑ | ↓ PCO2 | ↓ HCO3- (kidney) |

> pH = 6.1 + log(HCO3- ÷ 0.03 PCO2); ratio 20:1 gives 7.4.', '{"0": "7.10 would need a ratio of 10:1, for example HCO3- 12 with PCO2 40.\n\n**Would be correct if** HCO3- were **12 mmol/L** with PCO2 40 mmHg.", "1": "7.70 would need a ratio of 40:1.\n\n**Would be correct if** PCO2 were **20 mmHg** with HCO3- 24 mmol/L.", "2": "6.10 is the pK, reached only when HCO3- equals dissolved CO2.\n\n**Would be correct if** HCO3- were only **1.2 mmol/L** with PCO2 40 mmHg.", "3": "7.24 would need a ratio of about 14:1.\n\n**Would be correct if** PCO2 were about **57 mmHg** with HCO3- 24 mmol/L."}'),
  ('PHS-0093', 'Physiology', 'Renal system and acid-base', 'Anion gap metabolic acidosis', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A young man with type 1 diabetes has Na+ 138, Cl- 100, HCO3- 10 mmol/L, pH 7.15 and PCO2 23 mmHg. What is the anion gap, and is respiratory compensation adequate?', '["28 mmol/L; no, he has an added respiratory acidosis", "12 mmol/L; normal anion gap acidosis", "28 mmol/L; yes, expected PCO2 is 21–25 mmHg", "38 mmol/L; yes, compensation is adequate", "28 mmol/L; no, he has an added respiratory alkalosis"]', 2, 2, '**Anion gap = Na+ − (Cl- + HCO3-)** = 138 − (100 + 10) = **28 mmol/L** (normal 8–12). A high-gap acidosis from **ketoacids** fits DKA.

**Winter''s formula**: expected PCO2 = 1.5 × HCO3- + 8 ± 2 = 1.5 × 10 + 8 = **23 ± 2 (21–25) mmHg**. His PCO2 of 23 is in range: **appropriate compensation**.

```flow
Low pH + low HCO3- → metabolic acidosis
Anion gap = Na+ − (Cl- + HCO3-)
? Gap high? | Yes: MUDPILES (ketoacids, lactate, uraemia, toxic alcohols, salicylates) | No: diarrhoea, RTA, saline (hyperchloraemic)
Check Winter''s: PCO2 = 1.5 HCO3- + 8 ± 2
```

## High anion gap causes (MUDPILES)
| Letter | Cause |
|---|---|
| M | Methanol |
| U | Uraemia |
| D | **Diabetic ketoacidosis** |
| P | Propylene glycol, paraldehyde |
| I | Iron, isoniazid |
| L | **Lactic acidosis** |
| E | Ethylene glycol |
| S | Salicylates (late) |

> Gap 28 + PCO2 within Winter''s range = compensated high-gap metabolic acidosis.', '{"0": "PCO2 above the expected range would mean a respiratory acidosis too. His 23 mmHg is inside 21–25.\n\n**Would be correct if** PCO2 were **above 25 mmHg**, for example 35, as in a tired patient or with opioid use.", "1": "12 is a normal anion gap; here it is clearly raised.\n\n**Would be correct if** Cl- were **116 mmol/L** (hyperchloraemic acidosis from diarrhoea or RTA).", "3": "38 does not follow from these numbers.\n\n**Would be correct if** Na+ were **148 mmol/L** with the same Cl- and HCO3-.", "4": "PCO2 below 21 would mean an added respiratory alkalosis. His value is within range.\n\n**Would be correct if** PCO2 were **below 21 mmHg**, as in **salicylate poisoning** (mixed metabolic acidosis + respiratory alkalosis)."}'),
  ('PHS-0094', 'Physiology', 'Renal system and acid-base', 'Vomiting and metabolic alkalosis', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A baby with pyloric stenosis has been vomiting for days. Blood shows pH 7.52, HCO3- 36, Cl- 85 and K+ 2.9 mmol/L. Why is his urine acidic despite the alkalosis?', '["Volume depletion raises aldosterone and Na+ reabsorption, so H+ and K+ are secreted in exchange", "The kidneys are excreting excess HCO3-", "He has distal renal tubular acidosis", "Hyperventilation is lowering urine pH", "Starvation ketones are the main acid in his urine"]', 0, 0, 'Vomiting loses **HCl**, raising plasma HCO3- (**generation** of alkalosis). Loss of fluid and Cl- causes **volume depletion**, which raises **angiotensin II and aldosterone**. The kidney avidly reabsorbs Na+, but with little Cl- to accompany it, it swaps Na+ for **H+ and K+** in the collecting duct and keeps reabsorbing HCO3- in the proximal tubule (**maintenance**). The result: **paradoxical aciduria** and **hypokalaemia**.

```flow
Vomiting → loss of HCl and fluid
↑ Plasma HCO3- (generation)
Volume and Cl- depletion → ↑ angiotensin II, aldosterone
↑ Proximal HCO3- reabsorption + distal H+ and K+ secretion (maintenance)
Hypokalaemic, hypochloraemic alkalosis with acidic urine
Treatment: IV saline + KCl (corrects the cause of maintenance)
```

## Metabolic alkalosis by urine Cl-
| Urine Cl- | Type | Causes |
|---|---|---|
| **Low (< 20)** | **Saline-responsive** | **Vomiting**, NG suction, previous diuretics |
| High (> 20) | Saline-resistant | Hyperaldosteronism, Bartter, Gitelman, current diuretics |

> Vomiting alkalosis is kept going by volume depletion: give saline and K+.', '{"1": "Excreting HCO3- would make the urine **alkaline**; here the kidney cannot, because volume depletion forces Na+ reabsorption.\n\n**Would be correct if** the patient''s volume were **restored**: then HCO3- is excreted and urine becomes alkaline.", "2": "Distal RTA causes **metabolic acidosis** with inappropriately **alkaline** urine.\n\n**Would be correct if** the child had **hyperchloraemic acidosis** with urine pH above 5.5 and kidney stones.", "3": "In alkalosis the body **hypoventilates** to compensate, and breathing does not directly change urine pH.\n\n**Would be correct if** the question asked about **respiratory compensation** for metabolic alkalosis (PCO2 rises).", "4": "Starvation ketosis is mild and would not explain acid urine in the face of a pH of 7.52; the driver is aldosterone-driven H+ secretion.\n\n**Would be correct if** the question asked why a fasting patient has **ketonuria** with a mild high-anion-gap acidosis."}'),
  ('PHS-0095', 'Physiology', 'Renal system and acid-base', 'Renal compensation in respiratory acidosis', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man with long-standing COPD has PaCO2 60 mmHg. Over several days, how does his kidney respond?', '["Excretes HCO3- to lower plasma HCO3-", "Reduces NH4+ excretion", "Increases ventilation", "Increases H+ excretion and new HCO3- generation, raising plasma HCO3-", "Makes no change; renal compensation is only for metabolic disorders"]', 3, 3, 'High PCO2 raises H+ in renal tubular cells. Over **3–5 days**, the kidney increases **H+ secretion**, **HCO3- reabsorption** and **NH4+ excretion**, generating **new HCO3-**. Plasma HCO3- rises and pH moves back towards normal.

## Expected compensation
| Disorder | Rule |
|---|---|
| Acute respiratory acidosis | HCO3- ↑ 1 per 10 mmHg PCO2 rise |
| **Chronic respiratory acidosis** | **HCO3- ↑ 3.5 per 10 mmHg PCO2 rise** |
| Acute respiratory alkalosis | HCO3- ↓ 2 per 10 mmHg PCO2 fall |
| Chronic respiratory alkalosis | HCO3- ↓ 4–5 per 10 mmHg PCO2 fall |
| Metabolic acidosis | PCO2 = 1.5 × HCO3- + 8 ± 2 |
| Metabolic alkalosis | PCO2 ↑ 0.7 per 1 mmol/L HCO3- rise |

His PCO2 is 20 above normal, so HCO3- ≈ 24 + 7 = **~31 mmol/L**.

> Chronic CO2 retention: kidney makes new HCO3- over days.', '{"0": "Excreting HCO3- is the compensation for **respiratory alkalosis**.\n\n**Would be correct if** the patient were **hyperventilating** at high altitude.", "1": "NH4+ excretion **rises**, not falls, because it is the main way the kidney excretes extra acid.\n\n**Would be correct if** the question asked about **chronic metabolic alkalosis**.", "2": "Increasing ventilation is a **respiratory** response, not renal; it is the compensation for metabolic acidosis.\n\n**Would be correct if** the patient had **metabolic acidosis** (Kussmaul breathing).", "4": "The kidney compensates for **respiratory** disorders; the lungs compensate for metabolic ones.\n\n**Would be correct if** the disorder were **acute** (minutes to hours), before the kidney has had time to respond."}'),
  ('PHS-0096', 'Physiology', 'Renal system and acid-base', 'Renal acid excretion: ammonium', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In chronic metabolic acidosis, which renal mechanism increases most to excrete the extra acid?', '["Ammoniagenesis from glutamine with NH4+ excretion", "Titratable acid excretion as phosphate", "Excretion of free H+ in urine", "Secretion of HCO3- by β-intercalated cells", "Increased GFR"]', 0, 0, 'The kidney excretes fixed acid in two buffered forms: **titratable acid** (mainly H2PO4-) and **ammonium (NH4+)**. Titratable acid is limited by the amount of filtered phosphate. **Ammoniagenesis** in the proximal tubule (glutamine → NH4+ + HCO3-) is **adaptive**: it rises several-fold in chronic acidosis, so it becomes the **main** route. Each NH4+ excreted adds one **new HCO3-** to blood. Free H+ accounts for a negligible amount (urine pH cannot go below about 4.5).

```flow
Glutamine in proximal tubule
→ NH4+ (into lumen) + HCO3- (into blood: new HCO3-)
NH3/NH4+ trapped in collecting duct lumen by H+ secretion
NH4+ excreted in urine
```

## Acid excretion
| Route | Adaptable? |
|---|---|
| **NH4+** | **Yes, greatly** |
| Titratable acid | Limited by phosphate |
| Free H+ | Tiny (pH floor ~4.5) |

> Chronic acidosis: NH4+ excretion is the big adaptive response.', '{"1": "Titratable acid rises a little, but phosphate supply limits it.\n\n**Would be correct if** the question asked which buffer **forms titratable acid** in urine.", "2": "Free H+ is negligible; the minimum urine pH of ~4.5 equals only tiny amounts of H+.\n\n**Would be correct if** the question asked what **sets the lower limit** of urine pH.", "3": "β-intercalated cells secrete HCO3- in **alkalosis**.\n\n**Would be correct if** the patient had **metabolic alkalosis**.", "4": "GFR does not rise to excrete acid.\n\n**Would be correct if** the question asked about **hyperfiltration** in early diabetes, which is unrelated to acid excretion."}'),
  ('PHS-0097', 'Physiology', 'Renal system and acid-base', 'Water deprivation test', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man passes 8 L of dilute urine daily. After 8 hours of water deprivation, urine osmolality stays at 150 mOsm/kg. After desmopressin it rises to 600 mOsm/kg. What is the diagnosis?', '["Nephrogenic diabetes insipidus", "Primary polydipsia", "Central (cranial) diabetes insipidus", "SIADH", "Osmotic diuresis from diabetes mellitus"]', 2, 2, 'Failure to concentrate urine with dehydration, but a **big rise after desmopressin**, means the **kidney can respond to ADH** but the **pituitary does not make enough**: **central DI**.

## Water deprivation test
| Diagnosis | After water deprivation | After desmopressin |
|---|---|---|
| Normal | **Concentrated** (> 600) | Little extra change |
| **Central DI** | **Dilute** | **Rises a lot** (> 50%) |
| Nephrogenic DI | Dilute | **Little or no rise** |
| Primary polydipsia | **Concentrates** (may be partial) | Little extra change |

```flow
Polyuria with dilute urine → water deprivation
? Urine concentrates? | Yes: primary polydipsia (or normal) | No: give desmopressin
? Urine concentrates now? | Yes: central DI | No: nephrogenic DI
```

Causes of central DI: head injury, pituitary surgery, craniopharyngioma, Langerhans histiocytosis. Nephrogenic: **lithium**, hypercalcaemia, hypokalaemia, V2 or AQP2 mutation.

> Dilute after thirst, concentrates with desmopressin = central DI.', '{"0": "In nephrogenic DI the kidney does **not** respond to desmopressin.\n\n**Would be correct if** urine osmolality stayed dilute **after desmopressin** too, as with **lithium** toxicity.", "1": "In primary polydipsia, the patient can **concentrate** urine once water is withheld.\n\n**Would be correct if** urine osmolality **rose** during water deprivation.", "3": "SIADH produces **concentrated** urine and hyponatraemia, not polyuria.\n\n**Would be correct if** the patient had **low serum Na+** with inappropriately concentrated urine.", "4": "Osmotic diuresis from glucose gives urine that is **not** dilute (often 300 mOsm/kg or more) with glycosuria.\n\n**Would be correct if** the urine contained **glucose** and the patient had high blood glucose."}'),
  ('PHS-0098', 'Physiology', 'Renal system and acid-base', 'Tubuloglomerular feedback', 'hard', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'When GFR rises in a single nephron, more NaCl reaches the macula densa and the afferent arteriole of that nephron constricts. What mediates this response?', '["Macula densa NaCl sensing via NKCC2, with adenosine (A1 receptors) constricting the afferent arteriole", "Baroreceptors in the carotid sinus", "Increased renin release constricting the afferent arteriole", "ANP from the atria", "Nitric oxide from the macula densa constricting the afferent arteriole"]', 0, 0, '**Tubuloglomerular feedback**: the **macula densa** (in the early distal tubule) senses increased NaCl through **NKCC2**. It releases **adenosine (and ATP)**, which acts on **A1 receptors** on the **afferent arteriole**, causing constriction. GFR falls back to normal. It also **lowers renin** release. Together with the **myogenic** response, it keeps GFR stable (**autoregulation**, MAP ~80–180 mmHg).

```flow
↑ GFR → ↑ NaCl delivery to macula densa
NKCC2 senses NaCl
Adenosine released → A1 receptors on afferent arteriole
Afferent constriction → GFR returns to normal
Renin release falls
```

| Autoregulation mechanism | Senses | Effect |
|---|---|---|
| **Myogenic** | Stretch of the afferent arteriole wall | Constriction when pressure rises |
| **Tubuloglomerular feedback** | **NaCl at macula densa** | **Adenosine** → afferent constriction |

> Macula densa senses NaCl; adenosine tightens the afferent arteriole.', '{"1": "Carotid baroreceptors control systemic BP, not single-nephron GFR.\n\n**Would be correct if** the question asked about whole-body **blood pressure** control.", "2": "High NaCl at the macula densa **lowers** renin. Renin rises when NaCl delivery falls.\n\n**Would be correct if** NaCl delivery to the macula densa **fell** (e.g. hypovolaemia), increasing renin.", "3": "ANP dilates the afferent arteriole and raises GFR; it is a hormone from the atria, not a local feedback signal.\n\n**Would be correct if** the question asked about **volume expansion** raising GFR and Na+ excretion.", "4": "NO is a **vasodilator** and dampens the feedback; it does not cause the constriction.\n\n**Would be correct if** the question asked what **opposes** tubuloglomerular feedback constriction."}'),
  ('PHS-0099', 'Physiology', 'Renal system and acid-base', 'Distal renal tubular acidosis', 'hard', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A woman has kidney stones, normal anion gap metabolic acidosis, low serum K+ and a urine pH of 6.5 despite the acidosis. Which defect is most likely?', '["The proximal tubule cannot reabsorb HCO3- (type 2 RTA)", "Aldosterone deficiency or resistance (type 4 RTA)", "Excess aldosterone from an adrenal adenoma", "Loss of HCO3- in diarrhoea", "α-intercalated cells cannot secrete H+ (distal, type 1 RTA)"]', 0, 4, 'In **distal (type 1) RTA**, **α-intercalated cells** fail to secrete H+ (H+ ATPase or H+-K+ ATPase defect, or back-leak). Urine **cannot be acidified below pH 5.5**, even in severe acidosis. The acidosis causes bone buffering, **hypercalciuria**, low urinary citrate and **calcium phosphate stones** and nephrocalcinosis. K+ is low.

## Renal tubular acidosis
| | Type 1 (distal) | Type 2 (proximal) | Type 4 (hyperkalaemic) |
|---|---|---|---|
| Defect | **H+ secretion in α-intercalated cells** | **HCO3- reabsorption** | **Aldosterone** deficiency or resistance |
| Urine pH | **> 5.5 always** | < 5.5 once HCO3- falls | < 5.5 |
| Serum K+ | **Low** | Low | **High** |
| Stones | **Yes** | No | No |
| Causes | Sjögren, amphotericin B, lupus | **Fanconi**, myeloma, acetazolamide | **Diabetic nephropathy**, ACE inhibitors, spironolactone |

> Acidosis + urine pH > 5.5 + stones + low K+ = distal RTA.', '{"0": "In proximal RTA, urine can be acidified (< 5.5) once plasma HCO3- falls below the lowered threshold, and stones are not typical.\n\n**Would be correct if** the patient had **Fanconi syndrome** with glycosuria, phosphaturia and urine pH < 5.5 at steady state.", "1": "Type 4 RTA causes **high** K+ and acid urine.\n\n**Would be correct if** a diabetic patient had **hyperkalaemic** acidosis with urine pH < 5.5.", "2": "Aldosterone excess causes **alkalosis**, not acidosis.\n\n**Would be correct if** the patient had **hypertension with hypokalaemic alkalosis** (Conn syndrome).", "3": "Diarrhoea causes normal-gap acidosis but the kidney responds by **acidifying** urine and raising NH4+ (negative urine anion gap).\n\n**Would be correct if** urine pH were **low** with a negative urine anion gap."}'),
  ('PHS-0100', 'Physiology', 'Renal system and acid-base', 'SIADH', 'moderate', 'BRS Physiology Ch. 5; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A smoker with small cell lung cancer has serum Na+ 122 mmol/L, plasma osmolality 255 mOsm/kg, urine osmolality 450 mOsm/kg, urine Na+ 50 mmol/L, and is clinically euvolaemic. What is the mechanism of his hyponatraemia?', '["Loss of Na+ through the kidneys from aldosterone deficiency", "Inappropriate ADH causes water retention with dilution of Na+", "Loss of Na+ and water from vomiting", "Excess water drinking with appropriately suppressed ADH", "Heart failure with oedema and low effective arterial volume"]', 1, 1, '**SIADH**: ectopic or inappropriate ADH (here from **small cell carcinoma**) makes the collecting duct reabsorb **water** despite low plasma osmolality. Water dilutes Na+. Mild volume expansion triggers **natriuresis** (ANP, low aldosterone), so urine Na+ stays high and the patient is **euvolaemic** without oedema.

## Hyponatraemia by volume status
| Volume | Urine Na+ | Causes |
|---|---|---|
| Low | < 20 | Vomiting, diarrhoea, burns |
| Low | > 20 | **Diuretics**, **Addison**, salt-wasting |
| **Normal** | **> 20** | **SIADH**, hypothyroidism, glucocorticoid deficiency |
| Normal | Low urine osm | **Primary polydipsia**, beer potomania |
| High (oedema) | < 20 | **Heart failure, cirrhosis, nephrotic** |

SIADH criteria: low plasma osmolality, **urine osmolality > 100**, urine Na+ > 30, euvolaemia, normal thyroid and adrenal function.

Treatment: **fluid restriction**; hypertonic saline if severe; **tolvaptan** (V2 antagonist). Correct slowly (< 10 mmol/L per 24 h) to avoid **osmotic demyelination**.

> Euvolaemic hyponatraemia + concentrated urine + high urine Na+ = SIADH.', '{"0": "Aldosterone deficiency (Addison) gives **hypovolaemia** and **hyperkalaemia**.\n\n**Would be correct if** the patient were **hypotensive and volume-depleted** with high K+.", "2": "Vomiting gives **hypovolaemia** with low urine Na+ (Cl- low) as the kidney conserves salt.\n\n**Would be correct if** the patient were **dehydrated** after days of vomiting.", "3": "In primary polydipsia ADH is suppressed, so urine is **maximally dilute** (< 100 mOsm/kg).\n\n**Would be correct if** urine osmolality were **below 100 mOsm/kg**.", "4": "Heart failure causes **oedema** and **low** urine Na+.\n\n**Would be correct if** the patient had **peripheral oedema**, raised JVP and urine Na+ < 20."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Renal system and acid-base'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0081' AND 'PHS-0100';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 100) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 100);
