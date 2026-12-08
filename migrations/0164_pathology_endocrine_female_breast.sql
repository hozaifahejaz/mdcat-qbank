-- PGET Paper I and FCPS Part 1: Pathology, Systemic pathology, 20 questions (PAT-0181 to PAT-0200).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0181', 'Pathology', 'Systemic pathology', 'Pituitary adenoma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 30-year-old woman has amenorrhoea and galactorrhoea, and her visual fields show bitemporal hemianopia. MRI shows a 2 cm sellar mass. What is the most likely tumour, and what is first-line treatment?', '["Somatotroph adenoma; octreotide", "Craniopharyngioma; surgery only", "Corticotroph adenoma; ketoconazole", "Non-functioning adenoma; levothyroxine", "Prolactinoma; a dopamine agonist such as cabergoline"]', 0, 4, '**Prolactinoma** is the **most common functioning pituitary adenoma**. Prolactin suppresses **GnRH** → amenorrhoea, infertility, low libido; and causes **galactorrhoea**. A **macroadenoma** (> 1 cm) presses on the **optic chiasm** from below → **bitemporal hemianopia**, headache.

**Dopamine** inhibits prolactin, so **dopamine agonists** (**cabergoline**, bromocriptine) shrink most prolactinomas: first-line, even with visual loss.

## Pituitary adenomas
| Type | Effect | Treatment |
|---|---|---|
| **Prolactinoma** | Galactorrhoea, amenorrhoea | **Cabergoline** |
| **Somatotroph (GH)** | **Acromegaly** (adults), gigantism (children); diagnosis: IGF-1, **no GH suppression after glucose** | Surgery, **octreotide**, pegvisomant |
| **Corticotroph (ACTH)** | **Cushing disease** | Surgery |
| Non-functioning | Mass effect, hypopituitarism | Surgery |

Other causes of raised prolactin: **antipsychotics** (D2 block), pregnancy, hypothyroidism (TRH), **stalk compression** (mild rise).

**Pituitary apoplexy**: sudden haemorrhage into an adenoma → headache, visual loss, collapse (Addisonian crisis).

> Galactorrhoea + amenorrhoea + bitemporal hemianopia = prolactinoma → cabergoline.', '{"0": "GH adenomas cause acromegaly, not galactorrhoea as the main feature.\n\n**Would be correct if** the patient had **enlarged hands, jaw and tongue** and a high IGF-1.", "1": "Craniopharyngioma is a calcified cystic suprasellar tumour, mostly in children.\n\n**Would be correct if** a **child** had growth failure, visual loss and a **calcified cystic** suprasellar mass.", "2": "ACTH adenomas cause Cushing disease.\n\n**Would be correct if** the patient had **central obesity**, purple striae and high cortisol not suppressed by low-dose dexamethasone.", "3": "Non-functioning adenomas cause hypopituitarism; thyroxine only replaces deficiency.\n\n**Would be correct if** the patient had a **large adenoma with hypothyroidism** and normal prolactin."}'),
  ('PAT-0182', 'Pathology', 'Systemic pathology', 'Hashimoto thyroiditis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A middle-aged woman has a painless goitre and hypothyroidism. Anti-thyroid peroxidase antibodies are high. Histology shows dense lymphocytes with germinal centres and large pink follicular cells. What are these cells, and which tumour is she at increased risk of?', '["Clear cells; medullary carcinoma", "Psammoma bodies; papillary carcinoma only", "Hürthle cells; thyroid B cell (MALT) lymphoma", "Giant cells; anaplastic carcinoma", "Parafollicular cells; follicular carcinoma"]', 2, 2, '**Hashimoto thyroiditis** is the most common cause of **hypothyroidism** in iodine-sufficient areas. Autoimmune (**anti-TPO**, anti-thyroglobulin), linked to **HLA-DR3, DR5**. T cells and antibodies destroy follicles.

## Histology
- Dense **lymphocytic** infiltrate with **germinal centres**
- **Hürthle cells**: follicular cells with abundant pink, granular cytoplasm (**many mitochondria**)
- Atrophic follicles, fibrosis

May begin with a transient **hyperthyroid** phase (hashitoxicosis). Increased risk of **primary thyroid lymphoma** (marginal zone/MALT or DLBCL): watch for a rapidly enlarging goitre.

## Thyroiditis
| Type | Features |
|---|---|
| **Hashimoto** | Painless, hypothyroid, anti-TPO |
| **Subacute granulomatous (de Quervain)** | **Painful**, after viral illness, high ESR, low uptake, granulomas |
| **Silent (painless) / postpartum** | Painless, transient |
| **Riedel** | **Rock-hard** fibrosis, IgG4 disease |

> Hashimoto: lymphocytes + Hürthle cells; risk of thyroid lymphoma.', '{"0": "Clear cells are not the Hashimoto cell; medullary carcinoma arises from C cells.\n\n**Would be correct if** the patient had a **calcitonin**-secreting tumour with amyloid stroma.", "1": "Psammoma bodies mark papillary carcinoma, not Hashimoto itself.\n\n**Would be correct if** the biopsy showed **Orphan Annie nuclei** and nuclear grooves.", "3": "Giant cells in the thyroid suggest **de Quervain** thyroiditis or anaplastic carcinoma.\n\n**Would be correct if** the patient had a **painful** thyroid after a viral illness.", "4": "Parafollicular (C) cells give rise to **medullary** carcinoma.\n\n**Would be correct if** the question asked about the cell of origin of **medullary** carcinoma."}'),
  ('PAT-0183', 'Pathology', 'Systemic pathology', 'Graves disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A young woman has weight loss, tremor, a diffuse goitre, proptosis and thickened skin over the shins. What is the mechanism of her hyperthyroidism?', '["Antibodies that destroy thyroid peroxidase", "IgG antibodies that stimulate the TSH receptor", "A TSH-secreting pituitary adenoma", "An autonomous toxic adenoma", "Release of stored hormone from viral thyroiditis"]', 1, 1, '**Graves disease**: **thyroid-stimulating immunoglobulin (TSI)**, an IgG against the **TSH receptor**, **stimulates** it (type II hypersensitivity) → diffuse hyperplasia and **hyperthyroidism**. TSH is **suppressed**.

## Unique features
| Feature | Mechanism |
|---|---|
| **Ophthalmopathy** (proptosis, lid lag) | Antibodies activate **orbital fibroblasts** (also express TSH receptor) → **glycosaminoglycans** + T cell inflammation; extraocular muscles swell |
| **Pretibial myxoedema** (dermopathy) | GAG deposition in skin |
| Diffuse goitre with bruit | Hyperplasia, high blood flow |

Histology: tall columnar cells, **scalloped colloid**. Uptake scan: **diffuse increased** uptake.

## Hyperthyroidism causes
| Cause | Uptake |
|---|---|
| **Graves** | Diffuse ↑ |
| **Toxic multinodular goitre** | Patchy, hot nodules |
| **Toxic adenoma** | Single hot nodule |
| **Thyroiditis**, exogenous hormone | **↓** |

> Graves: TSH receptor stimulating IgG → eyes + shins + goitre.', '{"0": "Anti-TPO destruction is Hashimoto and causes **hypo**thyroidism.\n\n**Would be correct if** the woman had **weight gain**, cold intolerance and a firm goitre.", "2": "A TSH-secreting adenoma would raise TSH, and would not cause proptosis.\n\n**Would be correct if** **TSH were high** with high T4 and a pituitary mass.", "3": "A toxic adenoma is a single hot nodule without eye or skin signs.\n\n**Would be correct if** the scan showed **one hot nodule** suppressing the rest.", "4": "Viral thyroiditis releases stored hormone with a **painful** gland and low uptake.\n\n**Would be correct if** the thyroid were **tender** after a viral illness with low uptake."}'),
  ('PAT-0184', 'Pathology', 'Systemic pathology', 'Thyroid carcinoma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A thyroid nodule biopsy shows papillae lined by cells with clear, overlapping ''ground-glass'' nuclei, nuclear grooves and intranuclear inclusions. Laminated calcifications are present. What is the tumour and its usual spread?', '["Follicular carcinoma; haematogenous spread to bone", "Papillary carcinoma; lymphatic spread to cervical nodes", "Medullary carcinoma; calcitonin secretion", "Anaplastic carcinoma; rapid local invasion", "Thyroid lymphoma"]', 1, 1, '**Papillary carcinoma** is the **most common** thyroid cancer (~80%) with an **excellent prognosis**. Diagnosis rests on **nuclear features**: **Orphan Annie eye** (empty, clear) nuclei, **nuclear grooves**, **pseudo-inclusions**; plus **psammoma bodies**. Mutations: **BRAF V600E**, RET/PTC. Risk: **childhood radiation**. Spreads by **lymphatics** to neck nodes.

## Thyroid cancers
| Type | Clues | Spread |
|---|---|---|
| **Papillary** | Orphan Annie nuclei, psammoma, BRAF | **Lymph** |
| **Follicular** | Diagnosis needs **capsular or vascular invasion** (FNA cannot tell from adenoma); RAS | **Blood** (bone, lung) |
| **Medullary** | **C cells**, **calcitonin**, **amyloid** stroma; **RET**, **MEN 2A/2B** | Lymph and blood |
| **Anaplastic** | Elderly, rapid, pleomorphic, **TP53**; very poor prognosis | Local invasion |
| **Lymphoma** | Hashimoto background | |

> Orphan Annie nuclei + psammoma = papillary; spreads to nodes.', '{"0": "Follicular carcinoma lacks these nuclear features; it is defined by capsular or vascular invasion.\n\n**Would be correct if** the tumour formed **follicles** and invaded its **capsule or vessels**.", "2": "Medullary carcinoma has nests of C cells in amyloid stroma.\n\n**Would be correct if** the tumour secreted **calcitonin** and the patient had MEN 2.", "3": "Anaplastic carcinoma is undifferentiated and grows fast in the elderly.\n\n**Would be correct if** an **elderly** patient had a rapidly enlarging hard neck mass with stridor.", "4": "Lymphoma shows sheets of lymphoid cells, often in Hashimoto background.\n\n**Would be correct if** a woman with **Hashimoto** had a rapidly enlarging goitre of lymphocytes."}'),
  ('PAT-0185', 'Pathology', 'Systemic pathology', 'Primary hyperparathyroidism', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 55-year-old woman has kidney stones, bone pain, abdominal pain and depression. Calcium is 3.0 mmol/L, phosphate is low and PTH is high. What is the most common cause?', '["Parathyroid adenoma", "Parathyroid hyperplasia from chronic kidney disease", "Parathyroid carcinoma", "PTHrP from lung cancer", "Vitamin D toxicity"]', 0, 0, '**Primary hyperparathyroidism**: most often (~85%) a single **parathyroid adenoma** (chief cells, thin rim of normal gland), then **hyperplasia** (~10–15%, MEN 1 and 2A), rarely **carcinoma**.

PTH ↑ → bone resorption, renal calcium reabsorption ↑, **phosphate excretion ↑** (phosphate low), calcitriol ↑.

## "Stones, bones, groans, thrones and psychiatric overtones"
| Feature | |
|---|---|
| **Stones** | Kidney stones, nephrocalcinosis |
| **Bones** | **Osteitis fibrosa cystica** (brown tumours, subperiosteal resorption of phalanges), osteoporosis |
| **Groans** | Abdominal pain, constipation, **peptic ulcer**, pancreatitis |
| **Thrones** | Polyuria (nephrogenic DI) |
| **Psychiatric overtones** | Depression, confusion |

Most patients are found **incidentally** on blood tests.

## Hypercalcaemia
| | PTH |
|---|---|
| Primary hyperparathyroidism | **High** |
| **Malignancy** (PTHrP, bone metastases) | **Low** |
| Sarcoidosis, vitamin D | **Low** |

> High calcium + high PTH = primary hyperparathyroidism (adenoma).', '{"1": "Secondary hyperparathyroidism in CKD has **low or normal calcium** and high phosphate.\n\n**Would be correct if** a **dialysis** patient had high PTH, low calcium and high phosphate.", "2": "Parathyroid carcinoma is rare (< 1%), with very high calcium and a neck mass.\n\n**Would be correct if** calcium were **extremely high** with a palpable hard neck mass.", "3": "PTHrP causes hypercalcaemia with **low PTH**.\n\n**Would be correct if** a smoker with a **squamous lung carcinoma** had high calcium and suppressed PTH.", "4": "Vitamin D toxicity suppresses PTH.\n\n**Would be correct if** the patient had taken **high-dose vitamin D** with low PTH and high phosphate."}'),
  ('PAT-0186', 'Pathology', 'Systemic pathology', 'Multiple endocrine neoplasia', 'hard', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A young man has medullary thyroid carcinoma, a phaeochromocytoma, a marfanoid build and nodules on his lips and tongue. Which syndrome and gene?', '["MEN 1; MEN1 (menin) mutation", "MEN 2A; VHL mutation", "MEN 2B; RET mutation", "Neurofibromatosis type 1; NF1", "Von Hippel-Lindau; VHL"]', 2, 2, '## MEN syndromes (all autosomal dominant)
| Syndrome | Gene | Tumours | Extra |
|---|---|---|---|
| **MEN 1** (Wermer) | **MEN1 (menin)** | **P**ituitary, **P**arathyroid, **P**ancreas (gastrinoma, insulinoma) — "3 Ps" | |
| **MEN 2A** (Sipple) | **RET** | **Medullary thyroid carcinoma**, **phaeochromocytoma**, **parathyroid hyperplasia** | |
| **MEN 2B** | **RET** | **Medullary thyroid carcinoma**, **phaeochromocytoma** | **Mucosal neuromas** (lips, tongue), **marfanoid** habitus; no parathyroid disease |

**RET** carriers have **prophylactic thyroidectomy** in childhood (very early in MEN 2B). Always check for phaeochromocytoma before thyroid surgery.

> MTC + phaeo + mucosal neuromas + marfanoid = MEN 2B (RET).', '{"0": "MEN 1 involves pituitary, parathyroid and pancreatic tumours, not medullary carcinoma.\n\n**Would be correct if** the patient had **hypercalcaemia**, recurrent peptic ulcers (gastrinoma) and a prolactinoma.", "1": "MEN 2A is RET, not VHL, and includes parathyroid hyperplasia but not mucosal neuromas.\n\n**Would be correct if** the option said **RET** and the patient had **hyperparathyroidism** instead of neuromas.", "3": "NF1 can cause phaeochromocytoma but not medullary thyroid carcinoma.\n\n**Would be correct if** the patient had **café-au-lait spots**, neurofibromas and Lisch nodules.", "4": "VHL causes phaeochromocytoma, RCC and haemangioblastoma, not MTC.\n\n**Would be correct if** the patient had **retinal angiomas**, cerebellar haemangioblastoma and renal cancer."}'),
  ('PAT-0187', 'Pathology', 'Systemic pathology', 'Phaeochromocytoma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 40-year-old has episodes of pounding headache, sweating and palpitations with very high blood pressure. Plasma free metanephrines are high. Which statement about the tumour is correct?', '["It arises from chromaffin cells of the adrenal medulla and must be blocked with an α-blocker before a β-blocker", "It arises from the zona glomerulosa and secretes aldosterone", "It is always malignant", "It should be treated first with a β-blocker alone", "It is never familial"]', 0, 0, '**Phaeochromocytoma**: tumour of **chromaffin cells** (neural crest) of the **adrenal medulla** making **catecholamines**. Classic triad: **headache, sweating, palpitations** with **episodic hypertension**. Diagnosis: **plasma free or urine metanephrines**. Histology: nests of cells (**Zellballen**), **chromogranin** positive.

## "Rule of 10s" (older teaching; familial share now known to be higher)
~10% **bilateral**, ~10% **extra-adrenal** (paraganglioma, organ of Zuckerkandl), ~10% **malignant**, ~10% in children; **familial** in up to ~30–40%.

**Familial associations**: **MEN 2A/2B (RET)**, **VHL**, **NF1**, **SDH** mutations.

## Treatment
**α-blocker first** (phenoxybenzamine), then β-blocker if needed, then surgery. A β-blocker alone leaves α-receptors unopposed → **severe hypertensive crisis**.

> Phaeo: medulla chromaffin cells; metanephrines; α before β.', '{"1": "Zona glomerulosa tumours make aldosterone (Conn syndrome).\n\n**Would be correct if** the patient had **hypertension with hypokalaemia** and low renin.", "2": "Only a minority are malignant.\n\n**Would be correct if** the question asked about tumours with **SDHB** mutations, which are more often malignant.", "3": "β-blockade alone causes unopposed α vasoconstriction and a crisis.\n\n**Would be correct if** the question asked about **thyroid storm**, where β-blockers are first-line.", "4": "Many phaeochromocytomas are part of hereditary syndromes.\n\n**Would be correct if** the question were reversed: it is **often** familial (RET, VHL, NF1, SDH)."}'),
  ('PAT-0188', 'Pathology', 'Systemic pathology', 'Adrenal insufficiency', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A woman has weakness, weight loss, low blood pressure, hyperpigmented palmar creases, low sodium and high potassium. ACTH is high. In Pakistan and other developing countries, what is an important cause besides autoimmunity?', '["Pituitary adenoma", "Long-term steroid therapy stopped suddenly", "Adrenal adenoma", "Tuberculosis destroying both adrenal glands", "Congenital adrenal hyperplasia in adults"]', 3, 3, '**Primary adrenal insufficiency (Addison disease)**: destruction of the **adrenal cortex** → low **cortisol and aldosterone**. Low cortisol → high **ACTH** (from **POMC**, which also makes **MSH**) → **hyperpigmentation** (skin creases, mucosa, scars). Low aldosterone → **hyponatraemia, hyperkalaemia**, hypotension, salt craving.

## Causes
| Cause | Setting |
|---|---|
| **Autoimmune adrenalitis** | Most common in developed countries; APS-1, APS-2 |
| **Tuberculosis** | Important in **developing countries**; calcified adrenals |
| Metastases | Lung, breast |
| **Waterhouse-Friderichsen** | **Meningococcal** sepsis → bilateral adrenal haemorrhage |
| HIV, fungi, haemorrhage on anticoagulants | |

## Primary versus secondary
| | Primary | Secondary (pituitary) |
|---|---|---|
| ACTH | **High** | **Low** |
| Pigmentation | **Yes** | No |
| Aldosterone | Low (hyperkalaemia) | Normal (RAAS intact) |

**Diagnosis**: **short Synacthen test** (no cortisol rise). **Crisis**: IV hydrocortisone + fluids.

> Pigmentation + low Na + high K + high ACTH = Addison; TB in developing countries.', '{"0": "A pituitary adenoma causes **secondary** insufficiency with **low** ACTH and no pigmentation.\n\n**Would be correct if** ACTH were **low**, potassium normal and the skin pale.", "1": "Stopping steroids causes **secondary** (ACTH-suppressed) insufficiency, without pigmentation.\n\n**Would be correct if** the patient had **stopped long-term prednisolone** suddenly with low ACTH.", "2": "An adrenal adenoma usually **makes** hormones (Cushing or Conn), not causes deficiency.\n\n**Would be correct if** the patient had **Cushing syndrome** with low ACTH and an adrenal mass.", "4": "CAH presents in infancy or as virilisation; adult-onset forms are mild.\n\n**Would be correct if** a **newborn girl** had ambiguous genitalia and salt wasting (21-hydroxylase deficiency)."}'),
  ('PAT-0189', 'Pathology', 'Systemic pathology', 'Cushing syndrome', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A woman has central obesity, purple striae, proximal weakness and hypertension. Cortisol does not suppress with low-dose dexamethasone but does suppress with high-dose dexamethasone. ACTH is high. Where is the problem?', '["An adrenal adenoma", "Ectopic ACTH from small cell lung cancer", "A pituitary ACTH-secreting adenoma (Cushing disease)", "Long-term prednisolone therapy", "Adrenal carcinoma"]', 2, 2, '## Working out Cushing syndrome
```flow
Confirm high cortisol: 24-h urine cortisol, late-night salivary cortisol, no suppression with low-dose dexamethasone
→ Measure ACTH
   ACTH low → adrenal cause (adenoma, carcinoma, nodular hyperplasia) or exogenous steroids
   ACTH high → high-dose dexamethasone test
      Suppresses → pituitary adenoma (Cushing disease)
      No suppression → ectopic ACTH (small cell lung cancer, carcinoid)
```

## Causes
| Cause | ACTH | High-dose dex |
|---|---|---|
| **Exogenous steroids** (most common) | **Low** | — |
| **Pituitary adenoma (Cushing disease)** (most common endogenous) | **High** | **Suppresses** |
| **Ectopic ACTH** | **Very high** | **No** suppression |
| **Adrenal adenoma/carcinoma** | **Low** | No |

Pituitary adenoma: **bilateral adrenal hyperplasia**. Adrenal tumour: **contralateral atrophy**.

> High ACTH + suppresses on high-dose dex = pituitary (Cushing disease).', '{"0": "An adrenal adenoma makes cortisol independently, so ACTH is **low**.\n\n**Would be correct if** ACTH were **suppressed** and CT showed a unilateral adrenal mass.", "1": "Ectopic ACTH does **not** suppress with high-dose dexamethasone.\n\n**Would be correct if** a **smoker** had very high ACTH, hypokalaemia and no suppression.", "3": "Exogenous steroids suppress ACTH.\n\n**Would be correct if** the patient were taking **long-term prednisolone** for asthma or arthritis.", "4": "Adrenal carcinoma gives low ACTH, often with virilisation.\n\n**Would be correct if** a large adrenal mass made **cortisol and androgens** with low ACTH."}'),
  ('PAT-0190', 'Pathology', 'Systemic pathology', 'Type 1 diabetes', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 10-year-old presents with diabetic ketoacidosis. If his pancreas were examined early in the disease, what would be seen in the islets?', '["Amyloid deposition from amylin", "Hyperplasia of beta cells", "Granulomas in the islets", "Fat necrosis around the islets", "Insulitis: lymphocytic (mainly CD8 T cell) infiltration with loss of beta cells"]', 0, 4, '**Type 1 diabetes**: **autoimmune** destruction of **β cells** by **T cells** (especially **CD8**), with **insulitis** early. Autoantibodies: **GAD65**, **insulin**, **IA-2**, **ZnT8**. Genetic link: **HLA-DR3, DR4** (DQ8). Symptoms appear when ~80–90% of β cells are gone.

## Type 1 versus type 2
| | Type 1 | Type 2 |
|---|---|---|
| Mechanism | **Autoimmune β cell destruction** | **Insulin resistance** + relative β cell failure |
| Islets | **Insulitis**, β cell loss | **Amyloid (amylin/IAPP)** deposits |
| Insulin | **Absent** | Normal or high early |
| Age | Usually young | Usually adults, obesity |
| Ketoacidosis | **Common** | Rare (hyperosmolar state instead) |
| Genetics | HLA-DR3/DR4 | **Stronger family concordance** (polygenic) |

## Long-term complications
**Microvascular** (hyaline arteriolosclerosis, non-enzymatic glycation): **nephropathy, retinopathy, neuropathy**. **Macrovascular**: atherosclerosis (MI, stroke, gangrene). Sorbitol in lens (cataracts) and Schwann cells (neuropathy).

> Type 1: insulitis (T cells); type 2: islet amyloid.', '{"0": "Islet amyloid is typical of **type 2** diabetes.\n\n**Would be correct if** an obese adult with **long-standing type 2 diabetes** were examined.", "1": "β cell hyperplasia is seen in babies of diabetic mothers.\n\n**Would be correct if** a **newborn of a diabetic mother** had hypoglycaemia.", "2": "Granulomas are not part of diabetes.\n\n**Would be correct if** the question asked about pancreatic involvement in **sarcoidosis** or TB.", "3": "Fat necrosis is acute pancreatitis.\n\n**Would be correct if** the patient had **severe epigastric pain** with high lipase."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0191', 'Pathology', 'Systemic pathology', 'Endometriosis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 28-year-old woman has painful periods, painful intercourse and infertility. Laparoscopy shows ''powder-burn'' spots on the pelvic peritoneum and a cyst on the ovary full of thick brown fluid. What is the cyst?', '["Endometrioma (''chocolate cyst'')", "Mature cystic teratoma", "Serous cystadenoma", "Follicular cyst", "Corpus luteum cyst"]', 0, 0, '**Endometriosis**: **endometrial glands and stroma outside the uterus** (ovary most common, pelvic peritoneum, pouch of Douglas, uterosacral ligaments; rarely lung, scars). The ectopic tissue **bleeds** with each cycle → inflammation, **fibrosis**, adhesions.

Theories: **retrograde menstruation** (most accepted), metaplasia of coelomic epithelium, lymphatic/vascular spread.

## Features
| Feature | |
|---|---|
| **Dysmenorrhoea**, **dyspareunia**, dyschezia | Pain with cycles |
| **Infertility** | Adhesions, tubal distortion |
| **Chocolate cyst** (endometrioma) | Old blood in ovary |
| Powder-burn, gunpowder lesions | Haemosiderin |
| Haemosiderin-laden macrophages on histology | |

**Adenomyosis**: endometrium **within the myometrium** → bulky, tender uterus, heavy painful periods in older parous women.

Small risk of **endometrioid and clear cell** ovarian carcinoma.

> Brown ovarian cyst + dysmenorrhoea + infertility = endometrioma.', '{"1": "A mature teratoma (dermoid) contains hair, sebum and teeth.\n\n**Would be correct if** the cyst contained **hair, fat and a tooth**.", "2": "Serous cystadenoma contains clear watery fluid.\n\n**Would be correct if** the cyst were **thin-walled with clear fluid** lined by tubal-type epithelium.", "3": "Follicular cysts are simple functional cysts with clear fluid.\n\n**Would be correct if** a young woman had a **simple thin-walled** cyst that resolved by the next cycle.", "4": "Corpus luteum cysts may bleed but do not cause peritoneal powder-burn lesions.\n\n**Would be correct if** a woman in the **luteal phase** had a ruptured haemorrhagic cyst with acute pain."}'),
  ('PAT-0192', 'Pathology', 'Systemic pathology', 'Endometrial carcinoma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 62-year-old obese, diabetic, nulliparous woman has postmenopausal bleeding. Biopsy shows a well-differentiated gland-forming tumour arising in atypical endometrial hyperplasia. Which factor drives this type of tumour?', '["Human papillomavirus", "Loss of p53 in atrophic endometrium only", "Progesterone excess", "Herpes simplex virus", "Unopposed oestrogen"]', 0, 4, '**Endometrial carcinoma** is the most common gynaecological cancer in many developed countries. **Postmenopausal bleeding** is the key sign.

## Two types
| | **Type I (endometrioid)** | **Type II (serous, clear cell)** |
|---|---|---|
| Cause | **Unopposed oestrogen** → hyperplasia → carcinoma | Not oestrogen-driven; arises in **atrophic** endometrium |
| Patients | Perimenopausal, **obese, diabetic, hypertensive, nulliparous**, late menopause, **tamoxifen**, PCOS, granulosa cell tumour | Older, thin |
| Genes | **PTEN**, KRAS, mismatch repair (**Lynch**) | **TP53** |
| Behaviour | Well differentiated, better prognosis | Aggressive, psammoma bodies (serous) |

Obesity: **adipose tissue aromatase** converts androgens to oestrogen.

**Protective**: combined OCP, smoking (paradoxically), multiparity.

> Obese + diabetic + nulliparous + PMB + hyperplasia = type I (unopposed oestrogen).', '{"0": "HPV causes **cervical** cancer, not endometrial.\n\n**Would be correct if** the tumour were a **cervical squamous carcinoma**.", "1": "p53 loss in atrophic endometrium drives **type II** (serous) carcinoma.\n\n**Would be correct if** a **thin elderly** woman had an aggressive serous carcinoma with psammoma bodies.", "2": "Progesterone **protects** the endometrium.\n\n**Would be correct if** the question asked how **progestins** are used to treat atypical hyperplasia.", "3": "HSV causes genital ulcers, not endometrial cancer.\n\n**Would be correct if** a woman had **painful vesicles** on the vulva."}'),
  ('PAT-0193', 'Pathology', 'Systemic pathology', 'Leiomyoma', 'easy', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 40-year-old woman has heavy periods and a bulky irregular uterus. The removed uterus contains multiple well-circumscribed, firm, white whorled masses. What are they?', '["Leiomyosarcoma", "Adenomyosis", "Leiomyomas (fibroids): benign smooth muscle tumours", "Endometrial polyps", "Endometrial stromal sarcoma"]', 2, 2, '**Leiomyomas (fibroids)** are the **most common tumour in women**. Benign smooth muscle tumours, often **multiple**, **oestrogen-sensitive** (grow in pregnancy, shrink after menopause). More common in women of **African descent**. Cut surface: firm, white-tan, **whorled**, well circumscribed.

## Sites and symptoms
| Site | Effect |
|---|---|
| **Submucosal** | **Heavy bleeding**, infertility |
| Intramural | Bulky uterus |
| Subserosal | Pressure symptoms |

Degeneration: **red (in pregnancy)**, hyaline, cystic, calcific.

## Leiomyoma versus leiomyosarcoma
| | Leiomyoma | Leiomyosarcoma |
|---|---|---|
| Number | Often multiple | Usually **single** |
| Look | Whorled, circumscribed | Soft, **haemorrhagic, necrotic**, infiltrative |
| Atypia, mitoses | Low | **High**, tumour necrosis |
| Origin | De novo (not from fibroids) | De novo |
| Age | Reproductive | Postmenopausal |

> Multiple whorled firm masses in uterus = fibroids.', '{"0": "Leiomyosarcoma is usually single, soft, haemorrhagic, with atypia and necrosis.\n\n**Would be correct if** a **postmenopausal** woman had a rapidly growing single necrotic mass with many mitoses.", "1": "Adenomyosis is diffuse endometrium within myometrium, not discrete masses.\n\n**Would be correct if** the uterus were **diffusely enlarged** with endometrial glands deep in the muscle.", "3": "Endometrial polyps are soft, project into the cavity, and contain glands.\n\n**Would be correct if** hysteroscopy showed a **soft pedunculated** growth from the endometrium.", "4": "Endometrial stromal sarcoma infiltrates like worms (tongue-like) into the myometrium.\n\n**Would be correct if** the tumour had **worm-like plugs** in myometrial vessels with JAZF1 rearrangement."}'),
  ('PAT-0194', 'Pathology', 'Systemic pathology', 'Ovarian tumours', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 25-year-old woman has a unilateral ovarian cyst containing hair, sebaceous material and a tooth. Histology shows skin, cartilage and respiratory epithelium, all mature. What is it, and what is its main risk?', '["Immature teratoma; always malignant", "Dysgerminoma; very high AFP", "Granulosa cell tumour; oestrogen excess", "Krukenberg tumour; gastric primary", "Mature cystic teratoma (dermoid cyst); torsion, and rarely malignant change in one component"]', 0, 4, '**Mature cystic teratoma (dermoid)** is the most common **ovarian germ cell tumour** and one of the most common ovarian tumours in young women. Contains mature tissue from **all three germ layers**. **Benign**. Risks: **torsion** (heavy, mobile), rupture, and rarely **malignant transformation** (usually **squamous cell carcinoma**) in older women. **Struma ovarii**: mainly thyroid tissue → hyperthyroidism.

## Ovarian tumours
| Group | Tumours | Clues |
|---|---|---|
| **Surface epithelial** (most common, older women) | **Serous** (most common malignant; psammoma, **CA-125**, BRCA), mucinous (pseudomyxoma), endometrioid, clear cell, **Brenner** | |
| **Germ cell** (young) | **Mature teratoma**, **immature teratoma** (neuroepithelium), **dysgerminoma** (= seminoma, LDH, hCG), **yolk sac** (AFP, Schiller-Duval), choriocarcinoma (hCG) | |
| **Sex cord-stromal** | **Granulosa** (oestrogen, **Call-Exner bodies**, inhibin), **Sertoli-Leydig** (virilising), **fibroma** (**Meigs**: ascites + right pleural effusion) | |
| **Metastatic** | **Krukenberg** (signet ring, stomach) | |

> Hair + teeth + mature tissues = dermoid (benign; torsion risk).', '{"0": "Immature teratomas contain immature (embryonal) neural tissue and occur in young girls.\n\n**Would be correct if** histology showed **immature neuroepithelium** (rosettes).", "1": "Dysgerminoma is the ovarian seminoma; it does **not** raise AFP.\n\n**Would be correct if** a girl had a **solid** tumour of uniform clear cells with raised LDH.", "2": "Granulosa cell tumours produce oestrogen with Call-Exner bodies.\n\n**Would be correct if** a postmenopausal woman had **endometrial hyperplasia** and a solid ovarian tumour with coffee-bean nuclei.", "3": "Krukenberg tumours are bilateral metastases with signet ring cells.\n\n**Would be correct if** **bilateral** ovarian masses contained mucin-filled signet ring cells from the stomach."}'),
  ('PAT-0195', 'Pathology', 'Systemic pathology', 'Gestational trophoblastic disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A woman at 12 weeks has vaginal bleeding, a uterus larger than dates and very high hCG. Ultrasound shows a ''snowstorm'' pattern with no fetus. The karyotype is 46,XX, all paternal. What is the diagnosis?', '["Partial hydatidiform mole", "Choriocarcinoma", "Placental site trophoblastic tumour", "Complete hydatidiform mole", "Ectopic pregnancy"]', 3, 3, '**Complete mole**: an **empty egg** (no maternal DNA) fertilised by one sperm that duplicates (**46,XX**, androgenetic) or two sperm. **All chorionic villi** are swollen (**hydropic**) with diffuse **trophoblast proliferation**; **no fetus**. hCG **very high** → **hyperemesis**, early **pre-eclampsia**, **hyperthyroidism** (hCG acts on TSH receptor), theca lutein cysts.

## Complete versus partial mole
| | **Complete** | **Partial** |
|---|---|---|
| Karyotype | **46,XX** (paternal only) | **69,XXY** (triploid) |
| Fetal parts | **None** | Present |
| Villi | All swollen | Some |
| **p57** staining | **Negative** (maternal gene absent) | Positive |
| hCG | **Very high** | Mildly raised |
| **Choriocarcinoma risk** | **~2–3%** | Very low |

Treatment: **suction curettage**, then follow **hCG** to zero. Persistent rise → gestational trophoblastic neoplasia → **methotrexate**.

> Snowstorm + no fetus + 46,XX paternal = complete mole.', '{"0": "Partial moles are triploid (69,XXY) with fetal parts.\n\n**Would be correct if** the scan showed **some fetal tissue** with a triploid karyotype.", "1": "Choriocarcinoma is malignant trophoblast without villi, often spreading to lungs.\n\n**Would be correct if** a woman had **haemoptysis** and rising hCG months after a mole or pregnancy.", "2": "PSTT is rare, with low hCG and human placental lactogen.\n\n**Would be correct if** a woman had a uterine mass with **only modestly raised hCG** and hPL-positive cells.", "4": "Ectopic pregnancy has an empty uterus and adnexal mass with lower hCG.\n\n**Would be correct if** the woman had **pain**, an **adnexal mass** and an empty uterus at 7 weeks."}'),
  ('PAT-0196', 'Pathology', 'Systemic pathology', 'Benign breast disease', 'easy', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 22-year-old woman has a mobile, rubbery, painless breast lump (''breast mouse''). Histology shows proliferating stroma compressing ducts into slit-like spaces. What is the lesion?', '["Phyllodes tumour", "Fibroadenoma", "Fibrocystic change", "Fat necrosis", "Intraductal papilloma"]', 1, 1, '**Fibroadenoma** is the **most common benign breast tumour** in women **under 30**. Well circumscribed, very **mobile** ("breast mouse"), rubbery. **Biphasic**: stroma and epithelium; stroma compresses ducts (intracanalicular pattern). Oestrogen-sensitive (enlarge in pregnancy). No real cancer risk.

## Benign breast lesions
| Lesion | Clues |
|---|---|
| **Fibroadenoma** | Young, mobile, rubbery |
| **Phyllodes tumour** | Older (40s–50s), **large, fast-growing**, leaf-like projections, cellular stroma; can be malignant |
| **Fibrocystic change** | Lumpy, painful breasts varying with cycle; cysts (blue-dome), fibrosis, apocrine metaplasia |
| **Intraductal papilloma** | **Bloody nipple discharge**, under the areola |
| **Fat necrosis** | After **trauma**, hard mass, calcification (mimics cancer) |
| **Acute mastitis** | Breastfeeding, **Staph aureus** |
| Duct ectasia | Older multiparous; thick green discharge |

> Young woman + mobile rubbery lump = fibroadenoma.', '{"0": "Phyllodes tumours are larger, faster-growing, with leaf-like architecture in older women.\n\n**Would be correct if** a **45-year-old** had a rapidly growing large breast mass with leaf-like clefts.", "2": "Fibrocystic change is diffuse lumpiness with cyclical pain.\n\n**Would be correct if** the woman had **bilateral lumpy, tender** breasts before periods.", "3": "Fat necrosis follows trauma and can mimic cancer.\n\n**Would be correct if** a hard mass appeared after a **seat-belt injury**.", "4": "Intraductal papilloma causes bloody nipple discharge.\n\n**Would be correct if** the woman had **bloody discharge** from one duct and a small subareolar lesion."}'),
  ('PAT-0197', 'Pathology', 'Systemic pathology', 'Breast carcinoma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 50-year-old woman has a hard, fixed breast lump with skin dimpling and peau d''orange. Biopsy shows invasive ductal carcinoma. Which feature best predicts her prognosis?', '["Axillary lymph node status (stage)", "Size of the breast", "Presence of fibrocystic change", "Her age at menarche alone", "Left versus right breast"]', 0, 0, '**Invasive ductal carcinoma (no special type)** is the most common breast cancer (~70–80%): hard, irregular, desmoplastic ("gritty") mass. **Peau d''orange**: blocked **dermal lymphatics**. Skin dimpling: tumour pulls on **Cooper ligaments**.

## Prognostic factors
| Factor | Note |
|---|---|
| **Lymph node status** | **Most important** single factor (axillary; sentinel node biopsy) |
| Tumour size | |
| Distant metastasis | Bone, lung, liver, brain |
| Grade | |
| **ER/PR** | Positive = better, responds to **tamoxifen**, aromatase inhibitors |
| **HER2** | Amplified = aggressive, but treated with **trastuzumab** |
| Triple negative | Worst; **BRCA1**, young, Black women |

## Risk factors
Age, **BRCA1/2**, family history, **oestrogen exposure** (early menarche, late menopause, nulliparity, late first pregnancy, HRT, obesity), atypical hyperplasia, radiation.

## Special types
| Type | Clue |
|---|---|
| **Invasive lobular** | **E-cadherin loss**, single-file, bilateral, multicentric |
| **Medullary** | Lymphocytes, BRCA1 |
| Mucinous, tubular | Better prognosis |
| **Inflammatory** | Dermal lymphatic invasion, red swollen breast; poor |
| **Paget disease of nipple** | Eczema-like nipple; underlying DCIS or carcinoma |

> Breast cancer prognosis: axillary node status (stage).', '{"1": "Breast size does not predict cancer prognosis.\n\n**Would be correct if** the question asked about factors affecting **mammography** sensitivity (dense breasts).", "2": "Ordinary fibrocystic change does not affect prognosis of an established cancer.\n\n**Would be correct if** the question asked about lesions with **no increased risk** of cancer.", "3": "Age at menarche is a **risk** factor, not a prognostic factor.\n\n**Would be correct if** the question asked about **risk factors** for developing breast cancer.", "4": "Side does not matter.\n\n**Would be correct if** the question asked about the most common **quadrant** (upper outer)."}'),
  ('PAT-0198', 'Pathology', 'Systemic pathology', 'Ductal carcinoma in situ', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'Screening mammography shows clustered, branching microcalcifications. Biopsy shows malignant cells filling ducts with central necrosis, but the myoepithelial layer and basement membrane are intact. What is the lesion?', '["Invasive ductal carcinoma", "Comedo-type ductal carcinoma in situ", "Lobular carcinoma in situ", "Fibroadenoma with calcification", "Fat necrosis"]', 1, 1, '**DCIS**: malignant epithelial cells confined within ducts (**basement membrane intact**, myoepithelium present). Often found as **microcalcifications** on mammography. **Comedo** type: high-grade cells with **central necrosis** that calcifies. It is a **precursor** of invasive ductal carcinoma.

## DCIS versus LCIS
| | DCIS | LCIS |
|---|---|---|
| Mammography | **Calcifications** | Usually **invisible** (incidental) |
| Cells | Cohesive | **Discohesive**, **E-cadherin negative** |
| Meaning | **Direct precursor**, same breast | **Risk marker** for invasive cancer in **either breast** (mainly lobular) |
| Treatment | Excision ± radiotherapy | Surveillance, sometimes tamoxifen |

**Paget disease of the nipple**: DCIS cells spread up ducts into nipple skin (large clear Paget cells) → eczematous nipple; almost always an underlying carcinoma.

> Ducts filled with malignant cells + intact basement membrane + necrosis calcification = comedo DCIS.', '{"0": "Invasive carcinoma breaches the basement membrane into stroma.\n\n**Would be correct if** tumour cells were seen **in the stroma** outside the ducts.", "2": "LCIS consists of discohesive E-cadherin-negative cells in lobules and does not calcify typically.\n\n**Would be correct if** an incidental biopsy showed **lobules filled with uniform discohesive** cells.", "3": "Fibroadenomas may calcify coarsely (popcorn) but are benign.\n\n**Would be correct if** an older woman had a **coarse popcorn** calcification in a well-defined mass.", "4": "Fat necrosis calcifies but contains foamy macrophages, not malignant cells.\n\n**Would be correct if** a **trauma** history and foamy macrophages were present."}'),
  ('PAT-0199', 'Pathology', 'Systemic pathology', 'Hereditary breast and ovarian cancer', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 35-year-old woman with triple-negative breast cancer has a mother who had ovarian cancer at 48. Which gene is most likely mutated, and what is its normal function?', '["HER2; growth factor receptor signalling", "TP53; apoptosis only", "APC; β-catenin degradation", "BRCA1; repair of double-strand DNA breaks by homologous recombination", "RB; G1/S checkpoint"]', 3, 3, '**BRCA1** (chromosome 17) and **BRCA2** (chromosome 13) are **tumour suppressor** genes for **homologous recombination repair** of **double-strand DNA breaks**. Inherited mutation (autosomal dominant inheritance of risk) → high lifetime risk of **breast (~60–70%)** and **ovarian (BRCA1 ~40%)** cancer.

## BRCA1 versus BRCA2
| | BRCA1 | BRCA2 |
|---|---|---|
| Breast cancer type | Often **triple-negative**, medullary features, young | Often ER-positive |
| Ovarian risk | **Higher** | Lower |
| Other | | **Male breast**, **prostate**, **pancreas**, melanoma |

**PARP inhibitors** (olaparib) exploit the repair defect (**synthetic lethality**). Options: surveillance with MRI, risk-reducing mastectomy and salpingo-oophorectomy.

> Young triple-negative breast + family ovarian cancer = BRCA1.', '{"0": "HER2 is an oncogene that is amplified, not inherited.\n\n**Would be correct if** the tumour were **HER2-positive** and treated with trastuzumab.", "1": "TP53 germline mutation causes Li-Fraumeni (sarcomas, brain, adrenal).\n\n**Would be correct if** the family had **sarcomas** and adrenal carcinoma as well.", "2": "APC is linked to FAP.\n\n**Would be correct if** the family had **colonic polyposis**.", "4": "RB is linked to retinoblastoma.\n\n**Would be correct if** the family had **retinoblastoma** and osteosarcoma."}'),
  ('PAT-0200', 'Pathology', 'Systemic pathology', 'Cervical carcinoma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'Where in the cervix do most squamous intraepithelial lesions and carcinomas begin, and why?', '["The endocervical canal deep in the glands only", "The outer ectocervix far from the os", "The internal os", "The transformation zone, where immature metaplastic squamous cells are vulnerable to HPV", "The vaginal fornix"]', 3, 3, 'The **transformation zone** is where columnar endocervical epithelium is replaced by **squamous metaplasia**. **Immature metaplastic cells** are most susceptible to **high-risk HPV** (16, 18). This is where **CIN** and **squamous cell carcinoma** start, so Pap smears and HPV tests sample it.

## Cervical cancer
| Topic | Facts |
|---|---|
| Cause | **High-risk HPV** (16, 18 ~70%); E6 → p53, E7 → RB |
| Risk factors | Early sexual activity, many partners, **smoking**, immunosuppression (HIV), long-term OCP, multiparity |
| Types | **Squamous** (~75%), adenocarcinoma |
| Screening | Cytology (**koilocytes**: raisinoid nuclei, perinuclear halo) and HPV testing |
| Spread | Local to parametrium → ureters → **hydronephrosis, renal failure** (common cause of death) |
| Prevention | **HPV vaccine** |

> CIN and cancer start in the transformation zone (HPV targets immature metaplasia).', '{"0": "Adenocarcinoma can arise from endocervical glands, but most lesions start at the transformation zone.\n\n**Would be correct if** the question asked where **cervical adenocarcinoma** arises.", "1": "The outer ectocervix has mature squamous epithelium, less vulnerable.\n\n**Would be correct if** the question asked about **mature** squamous epithelium resistant to HPV.", "2": "The internal os is the upper end of the canal, not the usual site.\n\n**Would be correct if** the question asked about the **anatomical boundary** between cervix and uterine body.", "4": "The vaginal fornix is not the usual site of cervical neoplasia.\n\n**Would be correct if** the question asked about **clear cell adenocarcinoma of the vagina** after DES exposure."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0181' AND 'PAT-0200';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 200) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 200);
