-- PGET Paper I and FCPS Part 1: Physiology, Endocrine system, 20 questions (PHS-0121 to PHS-0140).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0121', 'Physiology', 'Endocrine system', 'Pituitary stalk section', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'After a head injury, a man''s pituitary stalk is severed. Which anterior pituitary hormone rises while the others fall?', '["Growth hormone, because somatostatin is cut off", "ACTH, because CRH is cut off", "TSH, because TRH is cut off", "Prolactin, because hypothalamic dopamine no longer reaches the lactotrophs", "FSH, because GnRH is cut off"]', 3, 3, 'Hypothalamic hormones reach the **anterior pituitary** through the **hypophyseal portal veins** in the stalk. Most of them **stimulate** (TRH, CRH, GnRH, GHRH), so cutting the stalk lowers those hormones. **Prolactin** is mainly under **tonic inhibition by dopamine** (prolactin-inhibiting factor), so it **rises** when dopamine can no longer reach the lactotrophs. Posterior pituitary ADH also falls, often causing **diabetes insipidus**.

## Hypothalamic control of the anterior pituitary
| Hypothalamic hormone | Pituitary hormone | Effect |
|---|---|---|
| TRH | TSH (and prolactin) | Stimulates |
| CRH | ACTH | Stimulates |
| GnRH (pulsatile) | LH, FSH | Stimulates |
| GHRH | GH | Stimulates |
| Somatostatin | GH, TSH | **Inhibits** |
| **Dopamine** | **Prolactin** | **Inhibits** |

Other causes of high prolactin by losing dopamine: **antipsychotics** (D2 block), metoclopramide, a **non-functioning adenoma compressing the stalk**.

> Cut the stalk: prolactin up (no dopamine), everything else down.', '{"0": "Somatostatin inhibits GH, but GH depends more on GHRH; stalk section lowers GH overall.\n\n**Would be correct if** the question asked which hypothalamic hormone **inhibits** GH release.", "1": "ACTH depends on CRH and **falls** after stalk section.\n\n**Would be correct if** the question asked which hormone falls, risking **adrenal crisis**.", "2": "TSH depends on TRH and **falls**.\n\n**Would be correct if** the question asked about **secondary hypothyroidism** (low TSH, low T4).", "4": "FSH depends on pulsatile GnRH and **falls**.\n\n**Would be correct if** the question asked why patients develop **hypogonadism** after stalk injury."}'),
  ('PHS-0122', 'Physiology', 'Endocrine system', 'Growth hormone and IGF-1', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 45-year-old man has enlarging hands, coarse facial features and impaired glucose tolerance. Which test confirms excess growth hormone?', '["A single random GH level", "GH rise after insulin-induced hypoglycaemia", "Low IGF-1 with high GH", "Failure of GH to suppress after an oral glucose load, with raised IGF-1", "High prolactin after TRH"]', 3, 3, 'GH is released in **pulses** (especially during deep sleep), so a single level is unreliable. **IGF-1** (made mainly in the **liver** in response to GH) is stable and is the best screen. In **acromegaly**, GH **fails to suppress** below about 1 µg/L after a **75 g oral glucose load** (normally glucose suppresses GH).

## Growth hormone
| Stimulates GH | Inhibits GH |
|---|---|
| GHRH, **ghrelin** | **Somatostatin** |
| **Hypoglycaemia**, fasting | **Hyperglycaemia** |
| Deep sleep, exercise, stress | IGF-1 (negative feedback), obesity |
| Amino acids (arginine) | Glucocorticoids (excess) |

| GH actions | |
|---|---|
| Direct | **Diabetogenic** (↑ glucose, insulin resistance), **lipolysis** |
| Via IGF-1 | **Growth** of bone, cartilage, protein synthesis |

> Acromegaly: high IGF-1 and GH that does not suppress with oral glucose.', '{"0": "GH is pulsatile; a single level can be high in healthy people.\n\n**Would be correct if** the question asked why **random GH** is a **poor** test.", "1": "Insulin-induced hypoglycaemia tests for GH **deficiency** (stimulation test).\n\n**Would be correct if** the patient were a child with **short stature** suspected of GH deficiency.", "2": "Low IGF-1 with high GH means **GH resistance**.\n\n**Would be correct if** the patient had **Laron syndrome** (GH receptor defect) or malnutrition.", "4": "TRH stimulates prolactin; this does not test GH excess.\n\n**Would be correct if** the question asked about testing **prolactin** dynamics."}'),
  ('PHS-0123', 'Physiology', 'Endocrine system', 'ADH regulation', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which stimulus is the most sensitive regulator of ADH secretion under normal conditions?', '["A 1–2% fall in blood volume", "A 1–2% rise in plasma osmolality sensed by hypothalamic osmoreceptors", "Low plasma K+", "High plasma glucose", "Low PaCO2"]', 1, 1, '**Osmoreceptors** in the **anterior hypothalamus** (OVLT) are very sensitive: a rise in plasma osmolality of only **1–2%** increases ADH release from the **supraoptic and paraventricular nuclei** (stored in the posterior pituitary). **Volume** receptors need a larger fall (about **10%**) but, when large, override osmolality.

## ADH
| Increases ADH | Decreases ADH |
|---|---|
| **↑ Osmolality** (most sensitive) | ↓ Osmolality |
| **↓ Volume or BP** (> 10%, most powerful) | ↑ Volume (atrial stretch) |
| Nausea, pain, stress | **Alcohol** |
| Angiotensin II | ANP |
| Nicotine, morphine, carbamazepine | **Lithium** blocks its renal action |

> Osmolality is the sensitive trigger; big volume loss is the powerful one.', '{"0": "Volume receptors need about a **10%** fall before they change ADH much.\n\n**Would be correct if** the question asked which stimulus is **most powerful** when large, such as haemorrhage.", "2": "Plasma K+ does not directly control ADH.\n\n**Would be correct if** the question asked about **aldosterone**, which is directly stimulated by high K+.", "3": "Glucose is not a regulator of ADH; very high glucose raises osmolality only modestly.\n\n**Would be correct if** the question asked what stimulates **insulin** release.", "4": "PaCO2 controls breathing, not ADH.\n\n**Would be correct if** the question asked about the **central chemoreceptors**."}'),
  ('PHS-0124', 'Physiology', 'Endocrine system', 'Thyroid hormone synthesis', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which enzyme oxidises iodide, iodinates tyrosine residues on thyroglobulin, and couples them to form T3 and T4, and which drug blocks it?', '["5''-deiodinase; amiodarone", "Na+-I- symporter; perchlorate", "Thyroid peroxidase; propylthiouracil and carbimazole", "Pendrin; thiocyanate", "Proteases; lithium"]', 2, 2, '**Thyroid peroxidase (TPO)** in the follicular cell''s apical membrane does three steps: **oxidation** of iodide, **organification** (iodinating tyrosines to MIT and DIT), and **coupling** (MIT + DIT = T3; DIT + DIT = T4). **Thionamides** (carbimazole, methimazole, PTU) inhibit TPO. **PTU** also blocks **peripheral 5''-deiodinase** (T4 → T3).

```flow
Iodide trapped by Na+-I- symporter (NIS) ← blocked by perchlorate, pertechnetate
Pendrin moves I- into colloid
TPO: oxidation → organification → coupling ← blocked by PTU, carbimazole
Thyroglobulin stored in colloid
Endocytosis + proteolysis → T4, T3 released ← blocked by lithium, high iodide
Peripheral deiodinase: T4 → T3 (active) ← blocked by PTU, propranolol, steroids, amiodarone
```

| Antibody | Disease |
|---|---|
| Anti-TPO | **Hashimoto** (also in Graves) |
| TSH receptor stimulating | **Graves** |

> TPO does oxidation, organification and coupling; thionamides block it.', '{"0": "5''-deiodinase converts T4 to active T3 in tissues; it does not make hormone in the gland.\n\n**Would be correct if** the question asked which enzyme makes **T3 from T4** in the periphery.", "1": "The Na+-I- symporter **traps** iodide; perchlorate blocks it.\n\n**Would be correct if** the question asked about the **first step**, iodide uptake.", "3": "Pendrin carries iodide into the colloid; its defect causes **Pendred syndrome** (goitre + deafness).\n\n**Would be correct if** the patient had **congenital deafness with goitre**.", "4": "Proteases release T4 and T3 from thyroglobulin; lithium inhibits this release.\n\n**Would be correct if** the question asked how **lithium** causes hypothyroidism."}'),
  ('PHS-0125', 'Physiology', 'Endocrine system', 'Thyroid binding globulin', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A pregnant woman has a raised total T4 but normal free T4 and normal TSH. She feels well. Why?', '["She has subclinical hyperthyroidism", "Her T4 is converted to reverse T3", "hCG suppresses TSH", "Her deiodinase activity is blocked", "Oestrogen increases thyroxine-binding globulin, raising bound (total) T4"]', 0, 4, '**Oestrogen** (pregnancy, oral contraceptives) increases the liver''s production of **thyroxine-binding globulin (TBG)**. More T4 is bound, so **total T4 rises**. The gland makes extra hormone until **free T4** (the active form) is normal again, so TSH is normal and she is **euthyroid**.

## TBG changes
| ↑ TBG (↑ total T4, free normal) | ↓ TBG (↓ total T4, free normal) |
|---|---|
| **Pregnancy, OCP, oestrogen** | **Nephrotic syndrome** |
| Hepatitis | Androgens, glucocorticoids |
| Inherited TBG excess | Liver failure |

Only **free** hormone is active and controls TSH. Always check **free T4 and TSH**.

Note: **hCG** shares an α subunit with TSH and can weakly stimulate the thyroid in early pregnancy, sometimes lowering TSH slightly.

> Pregnancy: TBG up, total T4 up, free T4 normal.', '{"0": "Subclinical hyperthyroidism has **low TSH** with normal free T4.\n\n**Would be correct if** her TSH were **suppressed**.", "1": "Reverse T3 rises in **sick euthyroid** states, not in normal pregnancy.\n\n**Would be correct if** she were **critically ill** with low T3 and high reverse T3.", "2": "hCG can mildly lower TSH in the first trimester, but her TSH is normal, and this does not explain the high total T4.\n\n**Would be correct if** she had **hyperemesis gravidarum** with low TSH and high free T4.", "3": "Blocked deiodinase would lower T3, not explain raised total T4 with normal free T4.\n\n**Would be correct if** she were taking **amiodarone** or high-dose propranolol."}'),
  ('PHS-0126', 'Physiology', 'Endocrine system', 'Dexamethasone suppression test', 'hard', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A woman has Cushing syndrome with high ACTH. Cortisol does not suppress on low-dose dexamethasone but falls by more than 50% on high-dose dexamethasone. What is the most likely cause?', '["Ectopic ACTH from small cell lung cancer", "Cortisol-secreting adrenal adenoma", "Exogenous glucocorticoid use", "ACTH-secreting pituitary adenoma (Cushing disease)", "Adrenal carcinoma"]', 3, 3, 'A **pituitary adenoma** still has some glucocorticoid feedback, but its set point is high: **low-dose** dexamethasone fails to suppress, but **high-dose** dexamethasone does. **Ectopic ACTH** tumours ignore feedback entirely. **Adrenal** tumours make cortisol on their own, so **ACTH is low**.

## Cushing syndrome workup
| Cause | ACTH | Low-dose dex | High-dose dex |
|---|---|---|---|
| Normal | Normal | **Suppresses** | Suppresses |
| **Pituitary adenoma (Cushing disease)** | **↑** | No | **Suppresses** |
| Ectopic ACTH (small cell lung, carcinoid) | **↑↑** | No | **No** |
| Adrenal adenoma or carcinoma | **↓** | No | No |
| Exogenous steroids | ↓ | (cortisol low or drug detected) | |

```flow
Confirm hypercortisolism (24 h urine cortisol, late-night salivary cortisol, low-dose dex)
Measure ACTH
? ACTH high or low? | Low: adrenal tumour → CT adrenals | High: high-dose dex or CRH test
? Suppresses with high-dose dex? | Yes: pituitary → MRI, IPSS | No: ectopic → CT chest
```

> High ACTH + suppression on high-dose dexamethasone = pituitary Cushing disease.', '{"0": "Ectopic ACTH does **not** suppress on high-dose dexamethasone.\n\n**Would be correct if** cortisol **failed to suppress** even on high-dose dexamethasone, with very high ACTH and hypokalaemia.", "1": "An adrenal adenoma suppresses ACTH, which would be **low**.\n\n**Would be correct if** ACTH were **low** with an adrenal mass on CT.", "2": "Exogenous steroids suppress ACTH and the patient''s own cortisol.\n\n**Would be correct if** ACTH were **low** and a prescribed steroid were found.", "4": "Adrenal carcinoma gives **low** ACTH and often virilisation.\n\n**Would be correct if** ACTH were low with a large adrenal mass and high androgens."}'),
  ('PHS-0127', 'Physiology', 'Endocrine system', 'Adrenal cortex zones and 21-hydroxylase', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A newborn girl has ambiguous genitalia. On day 10 she develops vomiting, hyponatraemia and hyperkalaemia. 17-hydroxyprogesterone is very high. Which enzyme is deficient?', '["11β-hydroxylase", "17α-hydroxylase", "3β-hydroxysteroid dehydrogenase", "Aromatase", "21-hydroxylase"]', 0, 4, '**21-hydroxylase deficiency** (commonest congenital adrenal hyperplasia) blocks production of **cortisol** and **aldosterone**. Low cortisol raises ACTH, causing **adrenal hyperplasia** and shunting precursors into **androgens**: **virilisation** of girls. Lack of aldosterone causes **salt wasting**: hyponatraemia, hyperkalaemia, hypovolaemia. **17-hydroxyprogesterone** accumulates (screening test).

## Congenital adrenal hyperplasia
| Enzyme | Mineralocorticoids | Cortisol | Androgens | BP | K+ |
|---|---|---|---|---|---|
| **21-hydroxylase** | **↓** | ↓ | **↑** | **↓ (salt wasting)** | **↑** |
| 11β-hydroxylase | ↓ aldosterone, **↑ 11-deoxycorticosterone** | ↓ | ↑ | **↑** | ↓ |
| 17α-hydroxylase | **↑** | ↓ | **↓** | ↑ | ↓ |

## Adrenal zones ("salt, sugar, sex": GFR)
| Zone | Hormone | Control |
|---|---|---|
| Glomerulosa | Aldosterone | **Angiotensin II, K+** |
| Fasciculata | Cortisol | ACTH |
| Reticularis | Androgens | ACTH |

> Virilised girl + salt wasting + high 17-OH progesterone = 21-hydroxylase deficiency.', '{"0": "11β-hydroxylase deficiency causes virilisation with **hypertension** (excess 11-deoxycorticosterone), not salt wasting.\n\n**Would be correct if** the baby were **hypertensive with low K+** and virilised.", "1": "17α-hydroxylase deficiency **lowers androgens**, so girls are not virilised; it causes hypertension and hypokalaemia.\n\n**Would be correct if** an adolescent had **hypertension with absent puberty** (or XY with female genitalia).", "2": "3β-HSD deficiency causes salt wasting but **mild** virilisation of girls and **under-virilisation** of boys; DHEA is high, not mainly 17-OH progesterone.\n\n**Would be correct if** a baby boy had **ambiguous genitalia** with salt wasting and high DHEA.", "3": "Aromatase deficiency causes maternal and fetal virilisation, but no salt wasting.\n\n**Would be correct if** the **mother** became virilised in pregnancy and the baby had normal electrolytes."}'),
  ('PHS-0128', 'Physiology', 'Endocrine system', 'Insulin secretion', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Glibenclamide stimulates insulin release from β cells. Which step of normal glucose-stimulated insulin secretion does it act on?', '["Opens ATP-sensitive K+ channels", "Increases glucose entry via GLUT4", "Closes ATP-sensitive K+ channels, depolarising the cell", "Blocks voltage-gated Ca2+ channels", "Activates glucokinase directly"]', 2, 2, 'Glucose enters β cells via **GLUT2** and is phosphorylated by **glucokinase** (the glucose sensor). Its metabolism raises **ATP**, which **closes ATP-sensitive K+ channels (KATP: Kir6.2 + SUR1)**. The cell **depolarises**, **voltage-gated Ca2+ channels** open, and Ca2+ entry triggers **insulin exocytosis**. **Sulfonylureas** bind SUR1 and close KATP channels directly.

```flow
Glucose enters via GLUT2
Glucokinase → glycolysis → ↑ ATP/ADP
KATP channels close ← sulfonylureas close them; diazoxide opens them
Depolarisation
Voltage-gated Ca2+ channels open → Ca2+ in
Insulin granules released
```

| Drug | Effect on KATP |
|---|---|
| **Sulfonylureas** (glibenclamide, gliclazide) | **Close** → ↑ insulin (risk of hypoglycaemia) |
| **Diazoxide** | Open → ↓ insulin (used for insulinoma) |

Mutations: **glucokinase** loss → MODY 2 (mild); KATP activating mutations → neonatal diabetes (treated with sulfonylureas).

> Glucose → ATP → KATP closes → depolarise → Ca2+ → insulin.', '{"0": "Opening KATP channels **hyperpolarises** β cells and **stops** insulin release.\n\n**Would be correct if** the drug were **diazoxide**, used to treat insulinoma.", "1": "β cells use **GLUT2**, not insulin-dependent GLUT4.\n\n**Would be correct if** the question asked how insulin increases glucose uptake in **muscle and fat**.", "3": "Blocking Ca2+ channels would **reduce** insulin release.\n\n**Would be correct if** the question asked how **verapamil** can impair insulin secretion slightly.", "4": "Glucokinase activators exist experimentally, but sulfonylureas act on the KATP channel.\n\n**Would be correct if** the question asked which enzyme is the β cell''s **glucose sensor** (glucokinase, MODY 2)."}'),
  ('PHS-0129', 'Physiology', 'Endocrine system', 'Insulin deficiency and ketogenesis', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In untreated type 1 diabetes, why do ketone bodies accumulate?', '["Ketones are made from glucose when glucose is high", "Without insulin, lipolysis increases and the liver turns excess fatty acids into ketones (glucagon-driven)", "The kidneys make ketones when insulin is low", "Insulin normally stimulates ketone breakdown in the brain only", "Muscle protein breakdown directly forms acetoacetate in muscle"]', 1, 1, '**Insulin** normally **inhibits hormone-sensitive lipase** in adipose tissue. Without insulin (and with high **glucagon**), **lipolysis** releases large amounts of **free fatty acids**. In the liver, glucagon lowers **malonyl-CoA**, which disinhibits **CPT-1**, so fatty acids enter mitochondria for **β-oxidation**. Excess **acetyl-CoA** forms **ketone bodies** (acetoacetate, β-hydroxybutyrate).

```flow
No insulin + high glucagon
Hormone-sensitive lipase active → free fatty acids flood liver
↓ Malonyl-CoA → CPT-1 active → β-oxidation
Excess acetyl-CoA → HMG-CoA → acetoacetate, β-hydroxybutyrate
Ketoacidosis (high anion gap)
```

## Insulin vs glucagon
| Process | Insulin | Glucagon |
|---|---|---|
| Glycogen synthesis | ↑ | ↓ |
| Gluconeogenesis | ↓ | ↑ |
| **Lipolysis** | **↓** | ↑ |
| **Ketogenesis** | **↓** | **↑** |
| K+ into cells | ↑ | |

Type 2 diabetes rarely causes DKA because a little insulin is enough to block lipolysis.

> No insulin → unchecked lipolysis → ketones.', '{"0": "Ketones come from **fatty acids**, not directly from glucose.\n\n**Would be correct if** the question asked how glucose excess drives **fatty acid synthesis** when insulin is present.", "2": "Ketones are made mainly in the **liver**, not the kidney.\n\n**Would be correct if** the question asked which organ performs some **gluconeogenesis** in prolonged fasting.", "3": "Insulin does not mainly act by breaking down ketones in the brain; it prevents their production.\n\n**Would be correct if** the question asked which organ **uses ketones** heavily in prolonged starvation (the brain).", "4": "Ketogenic amino acids (leucine, lysine) contribute a little, but in the liver, not muscle, and not as the main source.\n\n**Would be correct if** the question asked which amino acids are **purely ketogenic**."}'),
  ('PHS-0130', 'Physiology', 'Endocrine system', 'PTH actions', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which set of actions does parathyroid hormone have on the kidney?', '["↑ Ca2+ reabsorption in the distal tubule, ↓ phosphate reabsorption in the proximal tubule, ↑ 1α-hydroxylase", "↓ Ca2+ reabsorption, ↑ phosphate reabsorption, ↓ 1α-hydroxylase", "↑ Ca2+ and ↑ phosphate reabsorption in the proximal tubule", "↑ HCO3- reabsorption and ↑ Ca2+ excretion", "No renal action; PTH acts only on bone"]', 0, 0, '**PTH** raises plasma Ca2+ and lowers phosphate:
- **Distal convoluted tubule**: ↑ **Ca2+ reabsorption**
- **Proximal tubule**: ↓ **phosphate reabsorption** (inhibits NaPi-IIa) → **phosphaturia**; also ↓ HCO3- reabsorption (mild acidosis)
- **Proximal tubule**: ↑ **1α-hydroxylase** → calcitriol → gut Ca2+ and phosphate absorption
- **Bone**: via **RANKL** on osteoblasts → osteoclast activation → resorption

```flow
↓ Plasma Ca2+ → CaSR on parathyroid → ↑ PTH
Bone: RANKL → osteoclasts → Ca2+ and phosphate released
Kidney DCT: ↑ Ca2+ reabsorption
Kidney PCT: ↓ phosphate reabsorption, ↑ 1α-hydroxylase
Gut (via calcitriol): ↑ Ca2+ absorption
→ Plasma Ca2+ rises, phosphate falls
```

| Disorder | Ca2+ | Phosphate | PTH |
|---|---|---|---|
| Primary hyperparathyroidism | ↑ | ↓ | ↑ |
| Hypoparathyroidism | ↓ | ↑ | ↓ |
| **Pseudohypoparathyroidism** (Gs defect) | ↓ | ↑ | **↑** |
| Vitamin D deficiency | ↓ | ↓ | ↑ |
| CKD (secondary hyperPTH) | ↓ | ↑ | ↑ |

> PTH: keep Ca2+, dump phosphate, make calcitriol.', '{"1": "These are the opposite of PTH''s actions.\n\n**Would be correct if** the question asked what happens when PTH is **absent** (hypoparathyroidism).", "2": "PTH **reduces** phosphate reabsorption in the proximal tubule.\n\n**Would be correct if** the question asked about **calcitriol''s** gut actions (↑ Ca2+ and ↑ phosphate absorption).", "3": "PTH **reduces** HCO3- reabsorption (mild proximal acidosis) and **reduces** Ca2+ excretion.\n\n**Would be correct if** the question asked about **loop diuretics** with volume contraction (↑ Ca2+ excretion and ↑ HCO3- reabsorption, contraction alkalosis).", "4": "PTH acts strongly on both kidney and bone.\n\n**Would be correct if** the question asked about **calcitonin**, which acts mainly on bone (osteoclast inhibition)."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0131', 'Physiology', 'Endocrine system', 'Pseudohypoparathyroidism', 'hard', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A short girl with a round face and short fourth and fifth metacarpals has low Ca2+, high phosphate and HIGH PTH. Giving PTH does not raise urinary cAMP. What is the defect?', '["Autoimmune destruction of the parathyroid glands", "Activating mutation of the calcium-sensing receptor", "Vitamin D deficiency", "Defective Gsα coupling of the PTH receptor (end-organ resistance)", "PTH-secreting parathyroid adenoma"]', 3, 3, '**Pseudohypoparathyroidism type 1a** is caused by a loss-of-function mutation of **GNAS** (Gsα). The PTH receptor cannot raise **cAMP**, so the kidney and bone ignore PTH: Ca2+ falls, phosphate rises, and **PTH is high**. The lack of a urinary cAMP response to PTH confirms **receptor-level resistance**. **Albright hereditary osteodystrophy**: short stature, round face, **short 4th and 5th metacarpals**, obesity. Other Gs hormones (TSH, gonadotrophins) may also show resistance.

## Low calcium with...
| Condition | PTH | Phosphate | Response to PTH |
|---|---|---|---|
| Hypoparathyroidism | **↓** | ↑ | Normal |
| **Pseudohypoparathyroidism** | **↑** | **↑** | **Absent** |
| Pseudopseudohypoparathyroidism | Normal | Normal | Normal (AHO body type only; paternal GNAS) |
| Vitamin D deficiency | ↑ | **↓** | Normal |

> Low Ca2+, high phosphate, high PTH = PTH resistance (Gsα).', '{"0": "Autoimmune hypoparathyroidism gives **low** PTH.\n\n**Would be correct if** PTH were **low** (for example in APS-1 with candidiasis and Addison).", "1": "An activating CaSR mutation lowers PTH and causes hypocalcaemia with **hypercalciuria**.\n\n**Would be correct if** PTH were **low-normal** with high urine calcium (autosomal dominant hypocalcaemia).", "2": "Vitamin D deficiency gives **low** phosphate, not high.\n\n**Would be correct if** phosphate were **low** with high PTH and high alkaline phosphatase (rickets, osteomalacia).", "4": "A parathyroid adenoma causes **high** Ca2+.\n\n**Would be correct if** the patient had **hypercalcaemia**, low phosphate and kidney stones."}'),
  ('PHS-0132', 'Physiology', 'Endocrine system', 'Addison disease hyperpigmentation', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A woman with fatigue, low blood pressure and salt craving has dark pigmentation of her palmar creases and gums. Why is she pigmented?', '["Low cortisol raises ACTH, and its precursor POMC also yields MSH", "High oestrogen stimulates melanocytes", "Cortisol directly darkens skin", "High renin stimulates melanin synthesis", "Loss of adrenal androgens darkens skin"]', 0, 0, 'In **primary adrenal insufficiency (Addison)**, low cortisol removes negative feedback, so the pituitary makes much more **pro-opiomelanocortin (POMC)**. POMC is cleaved into **ACTH, β-endorphin and α-MSH**. ACTH itself and MSH stimulate **melanocortin-1 receptors** on melanocytes, causing **hyperpigmentation** (creases, buccal mucosa, scars).

```flow
Adrenal destruction (autoimmune, TB in Pakistan)
↓ Cortisol, ↓ aldosterone
↑ CRH and POMC → ↑ ACTH and MSH
Hyperpigmentation
↓ Aldosterone → hyponatraemia, hyperkalaemia, hypotension, salt craving
```

## Primary vs secondary adrenal insufficiency
| | Primary (Addison) | Secondary (pituitary) |
|---|---|---|
| ACTH | **↑** | ↓ |
| **Pigmentation** | **Yes** | **No** (pale) |
| Aldosterone | **↓** (hyperkalaemia) | Normal (renin-angiotensin intact) |

> Pigmented + low BP + high K+ = Addison; high ACTH/MSH darkens skin.', '{"1": "Oestrogen is not raised in Addison, and the pigment pattern (creases, gums, scars) points to ACTH and MSH.\n\n**Would be correct if** the patient were **pregnant** or on the pill with facial **melasma**.", "2": "Cortisol is **low** and does not darken skin.\n\n**Would be correct if** the question asked about **Cushing disease**, where pigmentation comes from high **ACTH**, not cortisol.", "3": "Renin is high in Addison but has no effect on skin pigment.\n\n**Would be correct if** the question asked why **renin** is high (low aldosterone and volume).", "4": "Loss of adrenal androgens reduces body hair in women; it does not darken skin.\n\n**Would be correct if** the question asked why women with Addison lose **axillary and pubic hair**."}'),
  ('PHS-0133', 'Physiology', 'Endocrine system', 'Glucagon', 'easy', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A diabetic patient is found unconscious with blood glucose of 1.8 mmol/L. A family member gives intramuscular glucagon and he wakes. How does glucagon raise blood glucose?', '["It increases glucose absorption from the gut", "It stimulates muscle glycogenolysis to release glucose into blood", "It inhibits insulin action on the brain", "It increases renal glucose reabsorption", "Gs-cAMP in hepatocytes increases glycogenolysis and gluconeogenesis"]', 0, 4, '**Glucagon** (from pancreatic **α cells**) acts on **hepatocyte** receptors coupled to **Gs → cAMP → PKA**. This increases **glycogenolysis** (glycogen phosphorylase) and **gluconeogenesis** and inhibits glycogen synthesis and glycolysis. The liver releases glucose. Glucagon needs **liver glycogen** to work quickly; it is less effective in alcoholics or prolonged starvation.

## Hypoglycaemia counter-regulation (order)
| Order | Hormone |
|---|---|
| 1 | ↓ **Insulin** |
| 2 | ↑ **Glucagon** (main defence) |
| 3 | ↑ **Adrenaline** (key if glucagon fails, as in long-standing type 1 diabetes) |
| Later | ↑ Cortisol, ↑ growth hormone |

**Muscle lacks glucose-6-phosphatase**, so muscle glycogen cannot be released as free glucose into blood.

> Glucagon: cAMP in liver → glycogenolysis + gluconeogenesis.', '{"0": "Glucagon does not increase gut glucose absorption.\n\n**Would be correct if** the patient were given **oral glucose**, which is absorbed by SGLT1.", "1": "Muscle cannot release glucose into blood because it lacks **glucose-6-phosphatase**; muscle also has few glucagon receptors.\n\n**Would be correct if** the question asked which organ, besides liver, contributes glucose via **gluconeogenesis** (the kidney).", "2": "Glucagon does not work by blocking insulin action in the brain.\n\n**Would be correct if** the question asked about **counter-regulatory hormones** in general opposing insulin''s peripheral effects.", "3": "Glucagon has no important effect on renal glucose reabsorption.\n\n**Would be correct if** the question asked about drugs affecting renal glucose handling, such as **SGLT2 inhibitors** (which lower it)."}'),
  ('PHS-0134', 'Physiology', 'Endocrine system', 'Catecholamine synthesis and phaeochromocytoma', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Why does the adrenal medulla make mostly adrenaline, while sympathetic nerves make noradrenaline?', '["The adrenal medulla lacks dopamine β-hydroxylase", "Sympathetic nerves lack tyrosine hydroxylase", "Adrenaline is made from serotonin in the medulla", "Chromaffin cells take up adrenaline from the blood", "High local cortisol from the adrenal cortex induces PNMT, which methylates noradrenaline to adrenaline"]', 0, 4, 'Catecholamines are made from **tyrosine**: tyrosine → (tyrosine hydroxylase, rate-limiting) → **L-DOPA** → **dopamine** → (dopamine β-hydroxylase) → **noradrenaline** → (**PNMT**) → **adrenaline**. **Cortisol** reaching the medulla in high concentration through the **intra-adrenal portal blood** from the cortex **induces PNMT**. So the medulla makes ~80% adrenaline.

```flow
Tyrosine
→ L-DOPA (tyrosine hydroxylase, rate-limiting)
→ dopamine (DOPA decarboxylase)
→ noradrenaline (dopamine β-hydroxylase, in vesicles)
→ adrenaline (PNMT, induced by cortisol)
Breakdown: MAO and COMT → metanephrines, VMA
```

**Phaeochromocytoma**: episodic **headache, sweating, palpitations** and hypertension. Diagnose with **plasma free or urinary metanephrines**. Treat with **α-blockade first (phenoxybenzamine)**, then β-blockade.

> Cortisol from the cortex switches on PNMT, so the medulla makes adrenaline.', '{"0": "The medulla has dopamine β-hydroxylase; it makes noradrenaline first, then adrenaline.\n\n**Would be correct if** the question asked about **dopamine β-hydroxylase deficiency**, which causes severe orthostatic hypotension.", "1": "Sympathetic nerves have tyrosine hydroxylase; it is the rate-limiting enzyme in both.\n\n**Would be correct if** the question asked which enzyme is **rate-limiting** (and blocked by metyrosine).", "2": "Serotonin comes from **tryptophan**, not the catecholamine pathway.\n\n**Would be correct if** the question asked about **carcinoid tumours**, which make serotonin.", "3": "Chromaffin cells make adrenaline themselves from tyrosine; they do not collect it from blood.\n\n**Would be correct if** the question asked how sympathetic nerve terminals **recapture noradrenaline** (uptake-1, blocked by cocaine and tricyclics)."}'),
  ('PHS-0135', 'Physiology', 'Endocrine system', 'Thyroid function tests', 'easy', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A woman has weight gain, cold intolerance and constipation. TSH is high and free T4 is low. Anti-TPO antibodies are positive. What is the diagnosis?', '["Primary hypothyroidism (Hashimoto thyroiditis)", "Secondary (pituitary) hypothyroidism", "Graves disease", "Subclinical hypothyroidism", "Sick euthyroid syndrome"]', 0, 0, '**High TSH + low free T4** = **primary hypothyroidism**: the gland fails and the pituitary responds by raising TSH. Positive **anti-TPO** antibodies point to **Hashimoto thyroiditis**, the commonest cause where iodine intake is adequate (iodine deficiency is still common in parts of northern Pakistan).

## Thyroid function patterns
| TSH | Free T4 | Interpretation |
|---|---|---|
| **↑** | **↓** | **Primary hypothyroidism** |
| ↑ | Normal | Subclinical hypothyroidism |
| ↓ or normal | ↓ | **Secondary** (pituitary/hypothalamic) hypothyroidism, or sick euthyroid |
| ↓ | ↑ | **Primary hyperthyroidism** (Graves, toxic nodule) |
| ↑ | ↑ | TSH-secreting adenoma, thyroid hormone resistance |

> High TSH, low T4 = primary hypothyroidism.', '{"1": "Secondary hypothyroidism has **low or inappropriately normal** TSH.\n\n**Would be correct if** TSH were **low** with low free T4, as after pituitary surgery or Sheehan syndrome.", "2": "Graves disease gives **low** TSH and **high** T4.\n\n**Would be correct if** the patient had **weight loss, heat intolerance, exophthalmos** and low TSH.", "3": "Subclinical hypothyroidism has a high TSH with **normal** free T4.\n\n**Would be correct if** free T4 were **normal**.", "4": "Sick euthyroid occurs in serious illness with low T3, normal or low T4, and usually normal or low TSH.\n\n**Would be correct if** the patient were **critically ill in ICU** with low T3."}'),
  ('PHS-0136', 'Physiology', 'Endocrine system', 'Renin-angiotensin-aldosterone system', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Where is angiotensin I mainly converted to angiotensin II, and which enzyme does this?', '["Liver; renin", "Pulmonary capillary endothelium; angiotensin-converting enzyme", "Kidney juxtaglomerular cells; ACE", "Adrenal cortex; aldosterone synthase", "Plasma; angiotensinogen"]', 1, 1, '**Renin** from **juxtaglomerular cells** (in the afferent arteriole) cuts **angiotensinogen** (from the **liver**) to **angiotensin I**. **ACE**, mainly on **pulmonary capillary endothelium**, converts it to **angiotensin II**. ACE also breaks down **bradykinin**, which is why ACE inhibitors cause **cough** and angioedema.

```flow
↓ Renal perfusion, ↓ NaCl at macula densa, ↑ sympathetic (β1)
Juxtaglomerular cells release renin
Angiotensinogen (liver) → angiotensin I
ACE (lungs) → angiotensin II
Vasoconstriction, aldosterone, ADH, thirst, efferent constriction, ↑ proximal Na+ reabsorption
```

## Angiotensin II actions
| Target | Effect |
|---|---|
| Arterioles | Vasoconstriction |
| Adrenal glomerulosa | **Aldosterone** |
| Posterior pituitary, hypothalamus | **ADH**, thirst |
| Kidney | **Efferent** constriction (keeps GFR), ↑ proximal Na+-H+ exchange |
| Sympathetic nerves | ↑ Noradrenaline release |

> Renin from kidney, angiotensinogen from liver, ACE in lungs.', '{"0": "The liver makes **angiotensinogen**; renin comes from the kidney.\n\n**Would be correct if** the question asked where **angiotensinogen** is made.", "2": "JG cells make **renin**, not ACE.\n\n**Would be correct if** the question asked which cells **release renin**.", "3": "Aldosterone synthase makes aldosterone in the glomerulosa; it does not convert angiotensin.\n\n**Would be correct if** the question asked which enzyme is **stimulated by angiotensin II** in the adrenal.", "4": "Angiotensinogen is the substrate, not the converting enzyme.\n\n**Would be correct if** the question asked what **renin acts on**."}'),
  ('PHS-0137', 'Physiology', 'Endocrine system', 'Atrial natriuretic peptide', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'After a large saline infusion, atrial stretch rises. Which hormone is released, and what does it do?', '["ANP; dilates afferent arterioles, increases GFR and Na+ excretion, inhibits renin and aldosterone", "ADH; increases water reabsorption", "Aldosterone; increases Na+ reabsorption", "Renin; increases angiotensin II", "Cortisol; increases Na+ retention"]', 0, 0, '**Atrial natriuretic peptide (ANP)** is released from **atrial myocytes** when they are **stretched** by volume expansion. Through membrane **guanylyl cyclase (cGMP)** it:
- **dilates afferent** (and constricts efferent) arterioles → ↑ GFR
- **inhibits Na+ reabsorption** in the collecting duct
- **inhibits renin, aldosterone and ADH**
- relaxes vascular smooth muscle

Result: **natriuresis, diuresis, lower BP**. **BNP** (ventricles) acts similarly and is a marker of **heart failure**. Neprilysin breaks them down (**sacubitril** blocks neprilysin).

| Volume expansion | Volume depletion |
|---|---|
| ↑ **ANP, BNP** | ↑ Renin, angiotensin II, aldosterone, ADH |
| ↓ Renin, aldosterone, ADH | ↓ ANP |

> Stretched atria → ANP → lose salt and water.', '{"1": "Volume expansion **lowers** ADH.\n\n**Would be correct if** the patient were **volume-depleted** or hyperosmolar.", "2": "Aldosterone **falls** with volume expansion.\n\n**Would be correct if** the patient had **haemorrhage** or hyperkalaemia.", "3": "Renin **falls** with volume expansion.\n\n**Would be correct if** renal perfusion were **low**, as in dehydration or renal artery stenosis.", "4": "Cortisol is not the volume-sensing hormone and does not respond to stretch.\n\n**Would be correct if** the question asked about the **stress** response, where cortisol also has weak mineralocorticoid effects."}'),
  ('PHS-0138', 'Physiology', 'Endocrine system', 'Vitamin D deficiency', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 2-year-old child who rarely goes outdoors has bowed legs and a rachitic rosary. Which blood results are expected?', '["High Ca2+, high phosphate, low PTH", "Low Ca2+, high phosphate, low PTH", "Low or normal Ca2+, low phosphate, high PTH, high alkaline phosphatase, low 25-(OH) vitamin D", "Normal Ca2+, normal phosphate, normal alkaline phosphatase", "High Ca2+, low phosphate, high PTH, normal vitamin D"]', 2, 2, '**Vitamin D deficiency** reduces gut Ca2+ and phosphate absorption. Ca2+ falls, so **PTH rises** (secondary hyperparathyroidism), which brings Ca2+ back towards normal but **wastes phosphate** in urine. Low Ca × phosphate product causes poor mineralisation of growth plates (**rickets**) or bone matrix (**osteomalacia**). Osteoblast activity raises **alkaline phosphatase**. **25-(OH) D** (the storage form) is the best test.

```flow
↓ Vitamin D (no sunlight, poor diet, malabsorption)
↓ Gut Ca2+ and phosphate absorption
↓ Ca2+ → ↑ PTH → Ca2+ restored towards normal, phosphate lost in urine
↓ Ca × PO4 → poor mineralisation
Rickets (children): bowing, rosary, widened wrists; osteomalacia (adults)
```

| Lab | Vitamin D deficiency |
|---|---|
| Ca2+ | Low or normal |
| **Phosphate** | **Low** |
| PTH | **High** |
| ALP | **High** |
| 25-(OH) D | **Low** |

> Rickets: low phosphate, high PTH, high ALP, low 25-OH D.', '{"0": "High Ca2+ and phosphate with low PTH suggest **vitamin D excess**.\n\n**Would be correct if** the child had **vitamin D toxicity** from supplements.", "1": "High phosphate with low PTH and low Ca2+ fits **hypoparathyroidism**.\n\n**Would be correct if** the child had **DiGeorge syndrome** with hypoparathyroidism.", "3": "Normal results do not fit clinical rickets.\n\n**Would be correct if** the child had **physiological bowing** (normal under 2 years) without rickets.", "4": "High Ca2+ with high PTH is **primary hyperparathyroidism**.\n\n**Would be correct if** the patient were an adult with **kidney stones, bone pain** and high Ca2+."}'),
  ('PHS-0139', 'Physiology', 'Endocrine system', 'Prolactin', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 30-year-old woman taking risperidone has stopped menstruating and has milk discharge from both breasts. Why?', '["Risperidone directly stimulates oestrogen receptors", "Dopamine D2 blockade removes inhibition of prolactin; high prolactin suppresses GnRH", "Risperidone increases oxytocin release", "High prolactin increases LH pulsatility", "Risperidone lowers TRH"]', 1, 1, 'Prolactin is under **tonic inhibition by dopamine** acting on **D2 receptors** on lactotrophs. **Antipsychotics** (risperidone, haloperidol), **metoclopramide** and **domperidone** block D2 receptors, raising prolactin. **Hyperprolactinaemia** causes **galactorrhoea** and suppresses **GnRH** pulsatility, lowering LH and FSH: **amenorrhoea**, infertility, low libido (and erectile dysfunction in men).

## Causes of high prolactin
| Group | Examples |
|---|---|
| **Drugs (D2 block)** | **Antipsychotics**, metoclopramide, domperidone, methyldopa |
| Physiological | **Pregnancy**, breastfeeding, stress, sleep |
| Pituitary | **Prolactinoma**, stalk compression |
| Other | **Primary hypothyroidism** (↑ TRH), CKD |

Treatment of prolactinoma: **cabergoline** or bromocriptine (D2 agonists).

> D2 block → prolactin up → GnRH down → amenorrhoea + galactorrhoea.', '{"0": "Risperidone does not act on oestrogen receptors.\n\n**Would be correct if** the drug were **clomiphene** or tamoxifen (oestrogen receptor modulators).", "2": "Oxytocin causes **milk ejection**, not milk production, and risperidone does not raise it.\n\n**Would be correct if** the question asked which hormone triggers the **let-down reflex** during suckling.", "3": "High prolactin **suppresses** GnRH and LH pulsatility.\n\n**Would be correct if** the question asked about **PCOS**, where LH pulsatility is increased.", "4": "Risperidone does not lower TRH; high TRH (in hypothyroidism) actually raises prolactin.\n\n**Would be correct if** the question asked why **primary hypothyroidism** can cause galactorrhoea (high TRH)."}'),
  ('PHS-0140', 'Physiology', 'Endocrine system', 'Hormone receptor second messengers', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which hormone acts through a receptor that raises intracellular cAMP?', '["Insulin", "Oxytocin", "ACTH", "Cortisol", "Growth hormone"]', 2, 2, '**ACTH** binds the **MC2 receptor** on the adrenal cortex, which couples to **Gs → adenylyl cyclase → cAMP → PKA**, increasing **steroidogenesis** (StAR protein moves cholesterol into mitochondria).

## Hormone mechanisms
| Messenger | Hormones |
|---|---|
| **cAMP (Gs)** | **ACTH, TSH, LH, FSH**, PTH, glucagon, calcitonin, CRH, GHRH, **ADH (V2)**, hCG, β1/β2 |
| IP3/Ca2+ (Gq) | **GnRH, TRH, oxytocin**, ADH (V1), angiotensin II, α1 |
| Receptor tyrosine kinase | **Insulin, IGF-1** |
| JAK-STAT | **GH, prolactin**, EPO, cytokines |
| cGMP | ANP, BNP, NO |
| Nuclear receptor | **Cortisol**, aldosterone, sex steroids, **T3**, vitamin D |

> FLAT ChAMP: FSH, LH, ACTH, TSH, CRH, hCG, ADH (V2), MSH, PTH all use cAMP.', '{"0": "Insulin uses a **receptor tyrosine kinase**.\n\n**Would be correct if** the question asked which hormone uses **IRS and PI3K** signalling.", "1": "Oxytocin uses **Gq → IP3/Ca2+**.\n\n**Would be correct if** the question asked which hormone acts through **IP3** to contract the uterus.", "3": "Cortisol acts through an **intracellular receptor** changing gene transcription.\n\n**Would be correct if** the question asked which hormone needs **new protein synthesis** for its effects.", "4": "Growth hormone uses **JAK-STAT**.\n\n**Would be correct if** the question asked which hormone signals through **JAK2**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Endocrine system'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0121' AND 'PHS-0140';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 140) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 140);
