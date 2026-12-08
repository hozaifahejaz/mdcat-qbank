-- PGET Paper I and FCPS Part 1: Pharmacology, Endocrine drugs, 20 questions (PHA-0101 to PHA-0120).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0101', 'Pharmacology', 'Endocrine drugs', 'Insulin preparations', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with type 1 diabetes on a basal bolus regimen has a fasting glucose of 4 mmol/L but wakes at 3 am sweating and confused, with a high glucose before breakfast. Which change is appropriate?', '["Increase the evening basal insulin, because the morning glucose is high", "Increase the breakfast bolus insulin to cover the morning rise", "Reduce the evening basal insulin, because nocturnal hypoglycaemia with rebound hyperglycaemia is occurring", "Change to twice-daily mixed insulin without changing the dose", "Add a sulphonylurea to improve morning control"]', 2, 2, '## Reading the pattern

A high morning glucose has two quite different causes, and treating the wrong one is dangerous.

| Pattern | Cause | 3 am glucose | Action |
|---|---|---|---|
| Somogyi effect | nocturnal hypoglycaemia with counter-regulatory hormone surge | LOW | REDUCE evening basal insulin |
| Dawn phenomenon | physiological early morning rise in growth hormone and cortisol | normal or high | increase or shift evening basal insulin |

```flow
Here: sweating and confusion at 3 am = nocturnal hypoglycaemia
   -> adrenaline, cortisol, growth hormone, glucagon released
   -> hepatic glycogenolysis and gluconeogenesis
   -> rebound morning hyperglycaemia
   => REDUCING the evening insulin fixes BOTH problems
```

| Insulin | Onset | Peak | Duration |
|---|---|---|---|
| Lispro, aspart, glulisine (rapid) | 10 to 20 min | 1 to 2 h | 3 to 5 h |
| Soluble (regular) human | 30 min | 2 to 4 h | 6 to 8 h |
| Isophane (NPH, intermediate) | 1 to 2 h | 4 to 8 h | 12 to 16 h |
| Glargine, detemir (long) | 1 to 2 h | flat | 20 to 24 h |
| Degludec (ultra-long) | - | flat | over 40 h |

> **Key point:** Always ask for an overnight glucose before increasing evening insulin for a high morning reading. Night sweats, nightmares, morning headache and a high fasting glucose together point to the Somogyi effect.

## Insulin''s other practical points

Rotate injection sites to prevent lipohypertrophy, which causes erratic absorption. Exercise and a hot bath accelerate absorption. Beta blockers mask warning symptoms. Hypoglycaemia is treated with 15 to 20 g of fast carbohydrate, then a longer-acting carbohydrate, or with intramuscular glucagon or intravenous glucose if the patient is unable to swallow.', '{"0": "Increasing the evening insulin would deepen the nocturnal hypoglycaemia and could cause a seizure or death; the high morning reading is a rebound, not under-treatment.\n\n**Would be correct if** the 3 am glucose had been normal or high, indicating the dawn phenomenon rather than rebound.", "1": "The breakfast bolus covers the meal, not the overnight period, and raising it does nothing about the 3 am hypoglycaemia.\n\n**Would be correct if** the glucose had been normal before breakfast but high two hours afterwards.", "3": "Changing the regimen without addressing the excessive overnight insulin does not solve the problem, and mixed insulins give less flexibility in type 1 diabetes.\n\n**Would be correct if** the patient had needed a simpler regimen for practical reasons, and even then the overnight dose would still need reducing.", "4": "Sulphonylureas act on pancreatic beta cells, which are destroyed in type 1 diabetes, so they have no effect, and they would add hypoglycaemia risk if any residual function existed.\n\n**Would be correct if** the patient had had type 2 diabetes with residual beta cell function."}'),
  ('PHA-0102', 'Pharmacology', 'Endocrine drugs', 'Thyroid drugs', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A woman at 10 weeks of pregnancy has Graves disease needing antithyroid treatment. Which drug is preferred in the first trimester, and what is the most serious adverse effect of this class?', '["Carbimazole throughout pregnancy, with agranulocytosis the main risk", "Radioiodine, which is safe in pregnancy", "Propylthiouracil throughout pregnancy, because it has no hepatic risk", "No treatment, because hyperthyroidism is harmless in pregnancy", "Propylthiouracil in the first trimester, switching to carbimazole later; agranulocytosis is the most serious class effect"]', 0, 4, '## Choosing between the thionamides

| Drug | First trimester risk | Later risk |
|---|---|---|
| Carbimazole (methimazole) | aplasia cutis, choanal and oesophageal atresia ("methimazole embryopathy") | - |
| Propylthiouracil | lower teratogenic risk | severe hepatotoxicity, including fatal hepatic failure |

```flow
Pregnancy with Graves disease
   1st trimester  -> PROPYLTHIOURACIL (avoid carbimazole embryopathy)
   2nd trimester onwards -> switch to CARBIMAZOLE (avoid PTU hepatotoxicity)
   lowest dose that keeps free T4 at the upper end of normal
   block-and-replace is AVOIDED in pregnancy (the blocking drug crosses, thyroxine less so)
```

| Mechanism | Detail |
|---|---|
| Both | inhibit thyroid peroxidase, blocking iodination and coupling |
| Propylthiouracil additionally | inhibits peripheral conversion of T4 to T3 (useful in thyroid storm) |
| Onset | weeks, because stored hormone must be used up |

| Adverse effect | Note |
|---|---|
| AGRANULOCYTOSIS | the critical one: any sore throat, mouth ulcer or fever needs an urgent full blood count and the drug stopped |
| Rash and urticaria | common, often mild |
| Hepatotoxicity | propylthiouracil especially |
| ANCA-associated vasculitis | propylthiouracil |

> **Key point:** Every patient starting a thionamide must be told to stop the drug and seek an urgent blood count if they develop a sore throat, fever or mouth ulcers. This single piece of counselling is the most examined point about these drugs.

## Thyroid storm

Treatment combines propylthiouracil (which also blocks peripheral conversion), a beta blocker (propranolol), iodine given at least an hour AFTER the thionamide (the Wolff-Chaikoff effect), corticosteroids, cooling and treatment of the precipitant.', '{"0": "Carbimazole in the first trimester risks aplasia cutis and choanal atresia, so propylthiouracil is used for that period.\n\n**Would be correct if** the patient had been in the second or third trimester, where carbimazole is preferred.", "1": "Radioiodine is absolutely contraindicated in pregnancy and breastfeeding because it crosses the placenta and ablates the fetal thyroid; pregnancy must also be avoided for about six months after treatment.\n\n**Would be correct if** the patient had not been pregnant and had wanted definitive treatment for Graves disease.", "2": "Propylthiouracil carries a real risk of severe and occasionally fatal hepatotoxicity, which is precisely why it is used only for the first trimester and then changed.\n\n**Would be correct if** the question had asked which drug also blocks peripheral T4 to T3 conversion, where propylthiouracil is the answer.", "3": "Untreated hyperthyroidism in pregnancy causes miscarriage, preterm birth, growth restriction, pre-eclampsia, heart failure and thyroid storm; treatment is essential.\n\n**Would be correct if** the patient had had transient gestational thyrotoxicosis from hCG stimulation, which is self-limiting and needs no thionamide."}'),
  ('PHA-0103', 'Pharmacology', 'Endocrine drugs', 'Oral hypoglycaemic agents', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with type 2 diabetes, established cardiovascular disease and chronic kidney disease is reviewed on metformin alone with an HbA1c of 68 mmol/mol. Which second agent gives the greatest benefit beyond glucose lowering?', '["An SGLT2 inhibitor, which reduces cardiovascular events, heart failure hospitalisation and progression of kidney disease", "A sulphonylurea, which has the strongest evidence for cardiovascular protection", "Pioglitazone, because it reduces heart failure admissions", "A DPP-4 inhibitor, which reduces cardiovascular mortality", "Insulin, which is the only option with proven cardiovascular benefit"]', 0, 0, '## Choosing by comorbidity, not by HbA1c alone

```flow
SGLT2 inhibitor (dapagliflozin, empagliflozin)
   -> blocks sodium-glucose cotransporter 2 in the proximal tubule
   -> glycosuria and natriuresis
   -> weight loss, blood pressure fall
   -> reduced intraglomerular pressure (tubuloglomerular feedback)
   -> fewer cardiovascular events
   -> fewer heart failure admissions
   -> slower progression of chronic kidney disease
   (benefits occur even in patients without diabetes)
```

| Agent | Weight | Hypoglycaemia | Cardiovascular or renal benefit |
|---|---|---|---|
| Metformin | neutral or loss | no | modest cardiovascular benefit |
| SGLT2 inhibitor | loss | no | strong: heart failure and kidney |
| GLP-1 agonist | marked loss | no | strong: atherosclerotic events |
| DPP-4 inhibitor | neutral | no | neutral |
| Sulphonylurea | gain | YES | neutral |
| Pioglitazone | gain | no | reduces stroke and infarction but WORSENS heart failure |
| Insulin | gain | YES | neutral |

> **Key point:** SGLT2 inhibitors and GLP-1 receptor agonists are now chosen for their organ protection rather than for their glucose lowering. SGLT2 inhibitors are favoured where heart failure or kidney disease dominates; GLP-1 agonists where atherosclerotic disease and obesity dominate.

## SGLT2 inhibitor cautions

Genital and urinary tract infection, including the rare but serious Fournier gangrene; euglycaemic diabetic ketoacidosis (hold during acute illness, fasting and before surgery); volume depletion, so the diuretic dose may need reducing; and an initial small dip in eGFR that is expected and not a reason to stop.', '{"1": "Sulphonylureas lower glucose effectively but cause weight gain and hypoglycaemia and have no proven cardiovascular benefit.\n\n**Would be correct if** cost had been the overriding consideration and no cardiovascular or renal indication existed.", "2": "Pioglitazone causes fluid retention and is contraindicated in heart failure; it increases rather than reduces heart failure admissions.\n\n**Would be correct if** the patient had had severe insulin resistance or non-alcoholic fatty liver disease with no heart failure.", "3": "DPP-4 inhibitors are weight neutral and well tolerated but cardiovascular neutral, and saxagliptin was associated with more heart failure admissions.\n\n**Would be correct if** the priority had been a well-tolerated agent with no hypoglycaemia and no renal dose adjustment, where linagliptin is a good choice.", "4": "Insulin is effective but causes weight gain and hypoglycaemia and has not been shown to reduce cardiovascular events; it is used when other agents fail or glucose is very high.\n\n**Would be correct if** the patient had been markedly hyperglycaemic with ketosis or weight loss suggesting insulin deficiency."}'),
  ('PHA-0104', 'Pharmacology', 'Endocrine drugs', 'Corticosteroid replacement', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with Addison disease is established on hydrocortisone and fludrocortisone. Which drug provides mineralocorticoid activity, and how is its adequacy judged?', '["Hydrocortisone, judged by the morning cortisol level", "Dexamethasone, judged by the ACTH level", "Prednisolone, judged by the random glucose", "Fludrocortisone, judged by blood pressure (including postural change), serum sodium, potassium and plasma renin", "Fludrocortisone, judged only by the patient''s weight"]', 3, 3, '## Replacing both axes

| Hormone | Drug | Monitoring |
|---|---|---|
| Glucocorticoid | hydrocortisone 15 to 25 mg daily in divided doses, largest on waking | clinical: weight, energy, appetite, blood pressure, absence of cushingoid features (no routine cortisol level) |
| Mineralocorticoid | fludrocortisone 50 to 200 micrograms daily | blood pressure lying and standing, sodium, potassium, plasma renin activity |
| Androgen (some women) | DHEA, selectively | clinical |

```flow
Fludrocortisone UNDER-replacement
   -> postural hypotension, salt craving, dizziness
   -> LOW sodium, HIGH potassium, HIGH renin
Fludrocortisone OVER-replacement
   -> hypertension, oedema
   -> HIGH sodium, LOW potassium, suppressed renin
```

| Relative potency | Glucocorticoid | Mineralocorticoid |
|---|---|---|
| Hydrocortisone | 1 | 1 |
| Prednisolone | 4 | 0.8 |
| Methylprednisolone | 5 | minimal |
| Dexamethasone | 25 to 30 | none |
| Fludrocortisone | 10 | 125 |

> **Key point:** Dexamethasone has no mineralocorticoid activity at all, which is why it is used when fluid retention must be avoided (cerebral oedema, croup) and why it cannot be used alone to replace adrenal function in Addison disease.

## Sick day rules and emergencies

Double the hydrocortisone during febrile illness; use intramuscular hydrocortisone if vomiting; carry an emergency injection kit and a steroid card. In secondary adrenal insufficiency (pituitary disease) the renin-aldosterone axis is intact, so fludrocortisone is not needed.', '{"0": "Hydrocortisone provides glucocorticoid replacement with only weak mineralocorticoid effect, and routine cortisol levels are not used to titrate replacement because they reflect the timing of the last dose.\n\n**Would be correct if** the question had asked which drug replaces glucocorticoid activity.", "1": "Dexamethasone has no mineralocorticoid activity, and ACTH levels are not used to titrate replacement.\n\n**Would be correct if** the question had asked which steroid is used where fluid retention must be avoided, such as in cerebral oedema.", "2": "Prednisolone has weak mineralocorticoid activity and is not standard replacement in Addison disease, and random glucose is not a monitoring parameter for mineralocorticoid adequacy.\n\n**Would be correct if** the question had asked about a once-daily alternative where hydrocortisone was impractical.", "4": "Fludrocortisone is correctly identified, but weight alone is insufficient: postural blood pressure, electrolytes and renin are the parameters used.\n\n**Would be correct if** the question had asked for one crude indicator of over-replacement, where weight gain and oedema do contribute."}'),
  ('PHA-0105', 'Pharmacology', 'Endocrine drugs', 'Drugs affecting the pituitary', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with a prolactinoma causing visual field loss is managed medically rather than surgically. Which drug is used, and what is the mechanism?', '["Octreotide, a somatostatin analogue, because somatostatin inhibits prolactin", "Metoclopramide, a dopamine antagonist, which lowers prolactin", "Cabergoline, a dopamine D2 agonist, because dopamine is the physiological inhibitor of prolactin release", "Levothyroxine, which suppresses prolactin by negative feedback", "Spironolactone, which blocks prolactin receptors"]', 2, 2, '## Prolactin is unique among pituitary hormones

```flow
Hypothalamus releases DOPAMINE via the portal system
   -> acts on D2 receptors on lactotrophs
   -> TONICALLY INHIBITS prolactin release
   (prolactin is the only anterior pituitary hormone under
    predominantly INHIBITORY hypothalamic control)

Dopamine AGONIST (cabergoline, bromocriptine)
   -> prolactin falls
   -> TUMOUR SHRINKS (unusual: medical treatment reduces tumour size)
   -> visual fields recover
   => medical treatment is first line even for a macroprolactinoma
```

| Consequence | Explanation |
|---|---|
| Cutting the pituitary stalk raises prolactin | dopamine can no longer reach the lactotrophs |
| Dopamine antagonists raise prolactin | antipsychotics, metoclopramide, domperidone |
| Dopamine agonists lower prolactin | used also to suppress lactation |

| Drug | Notes |
|---|---|
| Cabergoline | once or twice weekly, better tolerated, more effective; cardiac valve fibrosis at high doses |
| Bromocriptine | more nausea and postural hypotension; preferred in pregnancy (longest safety record) |

> **Key point:** Prolactinoma is one of the few tumours treated primarily with a drug. Surgery is reserved for intolerance, resistance, or acute visual compromise that does not respond. This contrasts with a growth hormone secreting adenoma, where surgery is first line and somatostatin analogues are adjuncts.

## Other causes of raised prolactin

Pregnancy and breastfeeding, stress and venepuncture, hypothyroidism (raised TRH stimulates prolactin), chronic kidney disease, chest wall stimulation, stalk compression by any sellar mass, and drugs (antipsychotics, metoclopramide, methyldopa, opioids, oestrogens).', '{"0": "Somatostatin analogues are used for growth hormone secreting adenomas (acromegaly) and some neuroendocrine tumours, not for prolactinoma.\n\n**Would be correct if** the tumour had secreted growth hormone and surgery had failed or been unsuitable.", "1": "Metoclopramide is a dopamine ANTAGONIST and raises prolactin; it is a recognised cause of hyperprolactinaemia and galactorrhoea.\n\n**Would be correct if** the question had asked which drug causes a raised prolactin level.", "3": "Levothyroxine lowers prolactin only in the specific case of hypothyroidism, where raised TRH is stimulating prolactin release; it has no role in a prolactinoma.\n\n**Would be correct if** the raised prolactin had been secondary to untreated primary hypothyroidism.", "4": "Spironolactone does not block prolactin receptors; it blocks mineralocorticoid and, non-selectively, androgen receptors, which is why it causes gynaecomastia.\n\n**Would be correct if** the question had asked which drug causes gynaecomastia through androgen receptor blockade."}'),
  ('PHA-0106', 'Pharmacology', 'Endocrine drugs', 'Oral contraceptives', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 36-year-old woman who smokes 15 cigarettes a day and has migraine with aura requests the combined oral contraceptive pill. Which advice is correct?', '["The combined pill is safe as long as the oestrogen dose is low", "The combined pill is contraindicated; a progestogen-only method or a non-hormonal method should be offered", "The combined pill is safe because she is under 40", "The combined pill may be used if she reduces smoking to under 10 a day", "The combined pill is preferred precisely because it reduces migraine frequency"]', 1, 1, '## Absolute contraindications to combined hormonal contraception

```flow
Oestrogen raises hepatic synthesis of clotting factors
   -> increased venous thromboembolism risk (3 to 5 fold)
   -> and arterial risk where other factors are present
Migraine WITH AURA
   -> independently raises ischaemic stroke risk
   -> oestrogen multiplies it
   => ABSOLUTE contraindication at any age
Smoking over 15 a day AND age 35 or over
   => ABSOLUTE contraindication
```

| Absolute contraindication (UKMEC 4) |
|---|
| Migraine with aura, any age |
| Age 35 or over and smoking 15 or more a day |
| Previous or current venous thromboembolism, or known thrombophilia |
| Ischaemic heart disease, stroke, or severe hypertension (160/100 or more) |
| Breast cancer, current |
| Major surgery with prolonged immobility |
| Complicated valvular or congenital heart disease, atrial fibrillation |
| Active liver disease or liver tumour |
| Less than 6 weeks postpartum and breastfeeding |
| Positive antiphospholipid antibodies |

| Alternative | Why it is acceptable |
|---|---|
| Progestogen-only pill, implant, injection, intrauterine system | no oestrogen, so no added arterial or venous risk from oestrogen |
| Copper intrauterine device | non-hormonal |

> **Key point:** Migraine WITH aura bars combined hormonal contraception at any age and whatever the dose; migraine without aura does not, although it becomes a caution if it starts or worsens on the pill. This distinction is examined repeatedly.

## Benefits worth knowing

The combined pill reduces ovarian and endometrial cancer risk, menorrhagia, dysmenorrhoea, acne and functional ovarian cysts. It slightly increases breast and cervical cancer risk while being taken, and that excess falls away after stopping.', '{"0": "A lower oestrogen dose reduces but does not remove the risk, and migraine with aura is an absolute bar regardless of dose.\n\n**Would be correct if** the only concern had been a minor relative risk factor where dose choice genuinely matters.", "2": "The age 35 threshold combined with heavy smoking already applies, and the migraine with aura is an absolute contraindication at any age.\n\n**Would be correct if** she had been under 35, a non-smoker and had migraine WITHOUT aura.", "3": "Reducing smoking does not remove the migraine with aura contraindication, which stands on its own.\n\n**Would be correct if** smoking had been the only risk factor and she had stopped completely.", "4": "The combined pill often worsens migraine with aura and raises stroke risk; it does not reduce it.\n\n**Would be correct if** the question had concerned menstrual migraine without aura, where continuous or extended regimens are sometimes used after specialist assessment."}'),
  ('PHA-0107', 'Pharmacology', 'Endocrine drugs', 'Hormone replacement therapy', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 52-year-old woman with an intact uterus has disabling vasomotor symptoms. Why must a progestogen be added to oestrogen, and which route of oestrogen carries the lowest venous thromboembolism risk?', '["Unopposed oestrogen causes endometrial hyperplasia and carcinoma; transdermal oestrogen avoids hepatic first pass and carries the lowest thrombotic risk", "The progestogen is added to improve vasomotor control; oral oestrogen is the safest route", "The progestogen prevents breast cancer; the route makes no difference to thrombosis", "Unopposed oestrogen causes ovarian cancer; vaginal oestrogen is used systemically", "No progestogen is needed if the woman is over 50; all routes carry equal risk"]', 0, 0, '## Two separate principles

```flow
1. ENDOMETRIAL PROTECTION
   Oestrogen alone -> endometrial proliferation
      -> hyperplasia -> atypia -> endometrial carcinoma
   Add a progestogen (cyclical or continuous, or a levonorgestrel IUS)
      -> endometrium shed or kept atrophic
   Hysterectomy -> oestrogen ALONE is correct (no progestogen needed)

2. ROUTE AND THROMBOSIS
   ORAL oestrogen -> hepatic first pass
      -> increased clotting factor synthesis -> VTE risk roughly doubled
   TRANSDERMAL (patch or gel) -> bypasses the liver
      -> no significant increase in VTE risk
```

| Situation | Regimen |
|---|---|
| Uterus present, still having periods or within 12 months of last | sequential (cyclical) combined |
| Uterus present, over 12 months since last period | continuous combined ("no bleed") |
| Hysterectomy | oestrogen only |
| VTE risk, migraine, obesity, hypertension | transdermal oestrogen |
| Urogenital symptoms alone | vaginal oestrogen: minimal absorption, no progestogen needed |

> **Key point:** Transdermal oestrogen is preferred in anyone with thrombotic risk, migraine, obesity, hypertension or gallbladder disease, because it avoids the hepatic first pass that drives clotting factor synthesis.

## Balancing the risks

Started within 10 years of the menopause and before age 60, HRT relieves symptoms, protects bone, and has a favourable overall profile. Combined HRT slightly raises breast cancer risk with duration of use; oestrogen alone after hysterectomy does not appear to. Vasomotor symptom relief and bone protection are the accepted indications; HRT is not prescribed solely for cardiovascular prevention.', '{"1": "The progestogen''s purpose is endometrial protection, not symptom control, and oral oestrogen carries a higher venous thromboembolism risk than transdermal.\n\n**Would be correct if** the progestogen had been chosen for an additional benefit such as contraception from a levonorgestrel intrauterine system, which is a secondary advantage.", "2": "Progestogens do not prevent breast cancer; combined preparations are associated with a small increase in risk. Route certainly does affect thrombotic risk.\n\n**Would be correct if** the question had asked which component is associated with the small breast cancer excess, where the progestogen contributes.", "3": "Unopposed oestrogen causes endometrial, not ovarian, carcinoma, and vaginal oestrogen is a local treatment with minimal systemic absorption.\n\n**Would be correct if** the question had concerned local treatment of vaginal atrophy, where vaginal oestrogen is correct and needs no progestogen.", "4": "Age does not remove the need for endometrial protection in a woman with a uterus, and routes differ substantially in thrombotic risk.\n\n**Would be correct if** the woman had had a hysterectomy, where oestrogen alone is appropriate."}'),
  ('PHA-0108', 'Pharmacology', 'Endocrine drugs', 'Androgens and antiandrogens', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A man with metastatic prostate cancer is started on a GnRH agonist such as goserelin. Why is an antiandrogen given for the first few weeks?', '["To increase the potency of the GnRH agonist", "To prevent gynaecomastia, which is the main early hazard", "To prevent the testosterone flare caused by initial pituitary stimulation, which can worsen bone pain or cause cord compression", "To protect the bone marrow from the GnRH agonist", "Because GnRH agonists do not lower testosterone at all without an antiandrogen"]', 2, 2, '## The flare phenomenon

```flow
GnRH is normally released in PULSES -> stimulates LH and FSH
A GnRH AGONIST given continuously
   -> first days to weeks: receptors stimulated
      -> LH surge -> TESTOSTERONE SURGE ("flare")
      -> tumour growth, worse bone pain, spinal cord compression,
         urinary obstruction
   -> after 2 to 4 weeks: receptor DOWNREGULATION
      -> LH and testosterone fall to castrate levels (the therapeutic aim)
=> an antiandrogen (bicalutamide, cyproterone) is given from before the first
   injection and continued for 2 to 4 weeks to block the flare
```

| Approach | Flare risk |
|---|---|
| GnRH agonist (goserelin, leuprorelin) | yes: antiandrogen cover needed |
| GnRH antagonist (degarelix) | NO flare: immediate suppression, useful in cord compression risk |
| Bilateral orchidectomy | no flare |

| Consequence of androgen deprivation | Management |
|---|---|
| Hot flushes, loss of libido, erectile dysfunction | counselling |
| Osteoporosis | calcium, vitamin D, bone density, bisphosphonate or denosumab |
| Metabolic syndrome, diabetes, cardiovascular risk | monitoring |
| Gynaecomastia | more with antiandrogen monotherapy |
| Fatigue, anaemia, muscle loss | - |

> **Key point:** The same paradox explains why GnRH agonists are also used to suppress the axis in endometriosis, fibroids, precocious puberty and as part of in vitro fertilisation protocols: continuous stimulation ultimately downregulates the receptor.

## Later-line agents

Abiraterone (blocks CYP17, so a corticosteroid must be co-prescribed to prevent mineralocorticoid excess) and enzalutamide (androgen receptor blocker) are used in castration-resistant disease.', '{"0": "The antiandrogen does not potentiate the agonist; it blocks the receptor during the transient testosterone surge.\n\n**Would be correct if** the question had concerned combined androgen blockade used for a different purpose in selected patients.", "1": "Gynaecomastia is a longer-term effect, and antiandrogen monotherapy actually causes more of it; it is not the reason for short-term cover.\n\n**Would be correct if** the question had asked about adverse effects of bicalutamide monotherapy, where breast pain and gynaecomastia are prominent.", "3": "GnRH agonists are not myelosuppressive, and antiandrogens do not protect the marrow.\n\n**Would be correct if** the treatment had been cytotoxic chemotherapy such as docetaxel.", "4": "GnRH agonists do lower testosterone to castrate levels after the initial surge; that is their entire purpose.\n\n**Would be correct if** the question had asked about the first two weeks alone, when testosterone is transiently raised rather than suppressed."}'),
  ('PHA-0109', 'Pharmacology', 'Endocrine drugs', 'Drugs affecting calcium', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with malignancy has a corrected calcium of 3.6 mmol/L, confusion and dehydration. Which treatment sequence is correct?', '["An intravenous bisphosphonate first, with fluids only if the patient remains symptomatic", "A loop diuretic alone to promote calcium excretion", "Oral calcitriol to suppress parathyroid hormone", "Thiazide diuretic plus oral calcium restriction", "Intravenous normal saline rehydration first, then an intravenous bisphosphonate such as zoledronate"]', 0, 4, '## Order matters

```flow
Hypercalcaemia causes
   -> nephrogenic diabetes insipidus (calcium blocks ADH action)
   -> polyuria -> DEHYDRATION
   -> reduced GFR -> less calcium excreted -> calcium rises further (vicious cycle)

Step 1: INTRAVENOUS NORMAL SALINE (often 3 to 4 litres in 24 h)
   -> restores GFR
   -> saline diuresis promotes calciuresis
   -> calcium falls by about 0.5 mmol/L on fluids alone
Step 2: BISPHOSPHONATE (zoledronate or pamidronate)
   -> inhibits osteoclast-mediated resorption, which is the cause in malignancy
   -> takes 2 to 4 days to act, nadir at about 1 week
   -> needs adequate hydration first (nephrotoxic in dehydration)
Step 3 (if refractory): denosumab, calcitonin (rapid but brief), dialysis
   Steroids only for myeloma, lymphoma or vitamin D excess
```

| Cause of hypercalcaemia | Mechanism |
|---|---|
| Bone metastases, myeloma | local osteolysis |
| Squamous cancers (lung, head and neck), renal cancer | PTH-related peptide |
| Lymphoma, sarcoidosis | 1-alpha hydroxylase activity, raised calcitriol |
| Primary hyperparathyroidism | the commonest cause overall in outpatients |

> **Key point:** Loop diuretics are no longer recommended as routine treatment; they were historically used but worsen dehydration and electrolyte disturbance. Fluids come first, always, and a thiazide is actively harmful because it RETAINS calcium.

## Symptoms to recognise

"Stones, bones, abdominal groans and psychic moans": renal stones, bone pain, constipation, nausea, abdominal pain, confusion and depression, with a short QT interval on the electrocardiogram.', '{"0": "A bisphosphonate given to a dehydrated patient risks acute kidney injury and works far more slowly than fluids; rehydration must come first.\n\n**Would be correct if** the patient had already been fully rehydrated and the calcium had remained high.", "1": "Loop diuretics worsen dehydration and electrolyte loss and are not recommended as monotherapy; they have a limited role only once the patient is volume replete and fluid overload threatens.\n\n**Would be correct if** the patient had become fluid overloaded during aggressive saline rehydration, particularly with heart failure or renal impairment.", "2": "Calcitriol is active vitamin D and would RAISE calcium further; it is used in hypocalcaemia and renal bone disease.\n\n**Would be correct if** the patient had been hypocalcaemic, for instance after thyroidectomy or in chronic kidney disease.", "3": "Thiazides reduce urinary calcium excretion and raise serum calcium; they are a recognised cause of hypercalcaemia and must be stopped, not started.\n\n**Would be correct if** the question had asked which drug reduces urinary calcium in recurrent calcium stone disease, where a thiazide is used deliberately."}'),
  ('PHA-0110', 'Pharmacology', 'Endocrine drugs', 'Drugs in diabetic emergencies', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with diabetic ketoacidosis has a glucose of 28 mmol/L, pH 7.08, bicarbonate 7 mmol/L and potassium 5.2 mmol/L. Which statement about management is correct?', '["Give intravenous sodium bicarbonate as the primary treatment for the acidosis", "Give intravenous fluids and a fixed-rate insulin infusion, start potassium replacement once the potassium falls below 5.5, and add glucose to the fluids when the glucose falls below about 14", "Withhold insulin until the potassium is below 4.0 mmol/L", "Stop the insulin as soon as the glucose normalises, even if ketones remain high", "Give a subcutaneous long-acting insulin only, with no infusion"]', 1, 1, '## The three jobs

```flow
1. FLUID: normal saline, generously; most of the deficit is water and sodium
2. INSULIN: FIXED RATE infusion (about 0.1 units/kg/h)
   -> switches off ketogenesis and lipolysis (the actual problem)
   -> continued until the KETONES clear and the acidosis resolves,
      NOT until the glucose normalises
   -> add 10% glucose alongside when glucose falls below about 14 mmol/L
      so the insulin can continue safely
3. POTASSIUM: total body potassium is always DEPLETED even when the
   serum level is high, because acidosis and insulin deficiency shift it out
   -> insulin drives potassium INTO cells
   -> add 40 mmol/L KCl once the potassium is below 5.5
   -> never give potassium if below 3.5 without specialist input
```

| Pitfall | Why it matters |
|---|---|
| Stopping insulin when glucose normalises | ketosis continues; the acidosis persists |
| Giving no potassium | life-threatening hypokalaemia within hours |
| Routine bicarbonate | worsens intracellular acidosis and hypokalaemia; no outcome benefit |
| Over-rapid fluids in a young person | cerebral oedema, the leading cause of death in children |
| Omitting the long-acting insulin | basal insulin is continued throughout in type 1 diabetes |

> **Key point:** Diabetic ketoacidosis resolves when the KETONES clear, not when the glucose falls. Glucose is added to the fluid specifically so that the insulin infusion can continue at a rate high enough to suppress ketogenesis.

## Finding the precipitant

Infection, missed insulin, myocardial infarction, pancreatitis, steroids, and SGLT2 inhibitors (which cause euglycaemic ketoacidosis, so the glucose may be near normal and the diagnosis is easily missed).', '{"0": "Bicarbonate is not recommended: it worsens intracellular acidosis, deepens hypokalaemia and shows no outcome benefit; insulin and fluids correct the acidosis.\n\n**Would be correct if** the question had asked which treatment is specifically NOT recommended.", "2": "Insulin must not be delayed: it is the only treatment that stops ketogenesis. Potassium is given alongside it, guided by the level.\n\n**Would be correct if** the potassium had been below 3.5, where replacement is urgent and insulin needs specialist caution, but even then insulin is not simply withheld.", "3": "Stopping insulin when the glucose normalises allows ketosis to continue; this is why glucose is added to the fluids instead.\n\n**Would be correct if** the ketones had cleared and the acidosis had resolved, when the patient is converted to subcutaneous insulin.", "4": "Subcutaneous long-acting insulin alone cannot suppress ketogenesis quickly enough in established ketoacidosis; an infusion is needed, although the basal insulin is continued alongside.\n\n**Would be correct if** the patient had had a mild hyperglycaemic illness without ketoacidosis."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0111', 'Pharmacology', 'Endocrine drugs', 'Glucocorticoid pharmacology', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A child with acute croup and stridor at rest is given a single dose of dexamethasone. Why is dexamethasone preferred over hydrocortisone in this setting?', '["It has strong mineralocorticoid activity, which reduces airway oedema", "It acts within seconds, unlike hydrocortisone", "It is the only corticosteroid that can be given orally", "It has no anti-inflammatory activity but reduces secretions", "It has high glucocorticoid potency with a long duration and no mineralocorticoid activity, so a single dose covers the illness"]', 0, 4, '## Choosing a steroid by its profile

| Steroid | Glucocorticoid potency | Mineralocorticoid | Biological half-life |
|---|---|---|---|
| Hydrocortisone | 1 | 1 | 8 to 12 h |
| Prednisolone | 4 | 0.8 | 12 to 36 h |
| Methylprednisolone | 5 | minimal | 12 to 36 h |
| Dexamethasone | 25 to 30 | NONE | 36 to 72 h |
| Fludrocortisone | 10 | 125 | - |

```flow
Croup = subglottic inflammatory oedema
   -> dexamethasone 0.15 mg/kg single oral dose
   -> potent anti-inflammatory effect
   -> long half-life covers the 48 h of worst symptoms with ONE dose
   -> no sodium retention
   (nebulised adrenaline added for severe stridor: rapid but short lived)
```

> **Key point:** The choice of steroid follows the job. Dexamethasone where potency, duration and the absence of fluid retention matter (croup, cerebral oedema, nerve or cord compression, antenatal lung maturation, dexamethasone suppression testing). Hydrocortisone where mineralocorticoid activity is needed (Addison disease, adrenal crisis). Prednisolone for most oral courses (asthma, inflammatory disease).

## Severity assessment in croup

Stridor at rest, chest wall recession, agitation or drowsiness and cyanosis indicate severe disease. Children should not be distressed by unnecessary examination, and the throat is not examined if epiglottitis is a possibility.', '{"0": "Dexamethasone has no mineralocorticoid activity at all, and mineralocorticoid effects would cause sodium and water retention rather than reduce oedema.\n\n**Would be correct if** the drug had been fludrocortisone, which is a potent mineralocorticoid used in Addison disease.", "1": "No corticosteroid works within seconds; genomic effects take hours. This is why nebulised adrenaline is added when immediate relief is required.\n\n**Would be correct if** the drug had been nebulised adrenaline, which acts within minutes but wears off within 2 hours.", "2": "Prednisolone, hydrocortisone and many other steroids are given orally; dexamethasone is not unique in that respect.\n\n**Would be correct if** the question had asked which steroid has the greatest potency per milligram.", "3": "Dexamethasone is among the most potent anti-inflammatory steroids available, which is exactly why it is chosen.\n\n**Would be correct if** the drug had been an antimuscarinic agent, which reduces secretions without anti-inflammatory action."}'),
  ('PHA-0112', 'Pharmacology', 'Endocrine drugs', 'Drugs in obesity and metabolic disease', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with obesity and type 2 diabetes is started on a GLP-1 receptor agonist. Which mechanism and which serious adverse effect should be discussed?', '["It blocks intestinal fat absorption; the main concern is steatorrhoea", "It increases insulin sensitivity in adipose tissue; the main concern is heart failure", "It blocks renal glucose reabsorption; the main concern is ketoacidosis", "It enhances glucose-dependent insulin release, suppresses glucagon, slows gastric emptying and reduces appetite; pancreatitis is the serious concern", "It stimulates beta cells independently of glucose; the main concern is hypoglycaemia"]', 3, 3, '## The incretin effect harnessed

```flow
Food in the gut -> L cells release GLP-1
   -> glucose-DEPENDENT insulin secretion (so little hypoglycaemia alone)
   -> glucagon suppression
   -> delayed gastric emptying -> early satiety
   -> central appetite suppression in the hypothalamus
   -> substantial weight loss
   -> reduced atherosclerotic cardiovascular events
GLP-1 is normally degraded by DPP-4 within minutes
   -> agonists are modified to resist it (semaglutide weekly)
   -> DPP-4 inhibitors raise endogenous GLP-1 instead (weaker effect)
```

| Adverse effect | Note |
|---|---|
| Nausea, vomiting, early satiety | very common; dose titration reduces it |
| PANCREATITIS | rare but serious: stop the drug for persistent severe abdominal pain |
| Gallstones | from rapid weight loss and reduced gallbladder motility |
| Delayed gastric emptying | relevant before anaesthesia (aspiration risk) |
| Diabetic retinopathy progression | with very rapid glucose improvement |
| Contraindications | personal or family history of medullary thyroid carcinoma or MEN 2 |

> **Key point:** Because GLP-1 agonists stimulate insulin only when glucose is raised, they cause little hypoglycaemia by themselves. Hypoglycaemia occurs when they are combined with a sulphonylurea or insulin, whose doses must be reduced when a GLP-1 agonist is started.

## The other weight-loss agents

Orlistat (pancreatic lipase inhibitor; steatorrhoea, fat-soluble vitamin malabsorption) and the GLP-1 agonists liraglutide and semaglutide licensed for weight management; tirzepatide additionally acts at the GIP receptor.', '{"0": "That describes orlistat, a pancreatic lipase inhibitor, which is a quite different drug.\n\n**Would be correct if** the drug had been orlistat, where fatty stools, faecal urgency and fat-soluble vitamin deficiency are the issues.", "1": "Insulin sensitisation in adipose tissue with a heart failure risk describes pioglitazone, a thiazolidinedione.\n\n**Would be correct if** the drug had been pioglitazone, which is contraindicated in heart failure.", "2": "Blocking renal glucose reabsorption describes SGLT2 inhibitors, where euglycaemic ketoacidosis is the characteristic hazard.\n\n**Would be correct if** the drug had been dapagliflozin or empagliflozin.", "4": "Glucose-independent beta cell stimulation describes sulphonylureas, which is precisely why they cause hypoglycaemia and weight gain; GLP-1 agonists act only when glucose is raised.\n\n**Would be correct if** the drug had been gliclazide or glibenclamide."}'),
  ('PHA-0113', 'Pharmacology', 'Endocrine drugs', 'Thyroid hormone replacement', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'An elderly patient with hypothyroidism and ischaemic heart disease is to start levothyroxine. Which approach is correct, and what interferes with absorption?', '["Start at a full replacement dose immediately, since delay risks myxoedema coma", "Start liothyronine (T3), which is safer in cardiac disease", "Start levothyroxine with breakfast, as food aids absorption", "Start at 25 micrograms daily and titrate slowly with TSH every 6 to 8 weeks; iron, calcium, antacids and proton pump inhibitors reduce absorption", "Monitor by free T4 alone, since TSH is unreliable in all patients"]', 3, 3, '## Starting dose and monitoring

```flow
Levothyroxine raises metabolic rate and myocardial oxygen demand
   -> too fast in ischaemic heart disease
      -> angina, infarction, arrhythmia
   => start 25 micrograms daily (elderly or cardiac disease)
   => increase by 25 micrograms every 4 to 6 weeks
   => recheck TSH 6 to 8 weeks after each change (steady state takes that long)
   => usual replacement about 1.6 micrograms/kg/day
```

| Absorption interference | Advice |
|---|---|
| Iron, calcium, antacids, proton pump inhibitors | separate by at least 4 hours |
| Food, especially soya, coffee and high fibre | take 30 to 60 min before breakfast, or at bedtime 3 h after eating |
| Malabsorption, coeliac disease | may need higher doses |
| Enzyme inducers (rifampicin, phenytoin, carbamazepine) | increase requirement |
| Pregnancy | requirement rises 25 to 50% from early pregnancy; check TSH each trimester |

| Over-replacement | Under-replacement |
|---|---|
| Atrial fibrillation, osteoporosis, anxiety, weight loss, tremor | fatigue, weight gain, constipation, cold intolerance, raised cholesterol |

> **Key point:** TSH is the monitoring test of choice in primary hypothyroidism and takes 6 to 8 weeks to reflect a dose change, so levels checked earlier are misleading. In secondary (pituitary) hypothyroidism TSH is useless and free T4 is used instead.

## Myxoedema coma

Hypothermia, bradycardia, hyponatraemia and reduced consciousness, treated with intravenous levothyroxine or liothyronine plus intravenous hydrocortisone (because coexisting adrenal insufficiency must be covered) and supportive care.', '{"0": "Full replacement in an elderly cardiac patient risks angina, infarction and arrhythmia; this patient has stable hypothyroidism, not myxoedema coma.\n\n**Would be correct if** the patient had presented with myxoedema coma, where urgent intravenous treatment with steroid cover is given in critical care.", "1": "Liothyronine has a rapid onset and short half-life, producing peaks that are more dangerous in cardiac disease; levothyroxine''s smooth profile is safer.\n\n**Would be correct if** the setting had been myxoedema coma in a critical care unit, where liothyronine is sometimes used.", "2": "Food, coffee and soya all reduce levothyroxine absorption; it is taken on an empty stomach well before food.\n\n**Would be correct if** the drug had been one requiring food for absorption, such as itraconazole capsules or ritonavir.", "4": "TSH is the most sensitive monitoring test in primary hypothyroidism; free T4 is reserved for pituitary disease and for the early stages of pregnancy monitoring.\n\n**Would be correct if** the hypothyroidism had been secondary to pituitary disease, where TSH cannot be interpreted."}'),
  ('PHA-0114', 'Pharmacology', 'Endocrine drugs', 'Drugs affecting water balance', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with SIADH resistant to fluid restriction needs treatment. Which drug acts by blocking the vasopressin V2 receptor in the collecting duct, and what must be monitored?', '["Tolvaptan, with the sodium monitored closely because over-rapid correction risks osmotic demyelination", "Desmopressin, with urine output monitored", "Demeclocycline, which blocks the V1 receptor in vessels", "Furosemide alone, with potassium monitored", "Hypertonic saline given as a continuous infusion, with no monitoring needed"]', 0, 0, '## Blocking vasopressin''s renal action

```flow
Tolvaptan blocks V2 receptors on collecting duct principal cells
   -> aquaporin 2 not inserted into the apical membrane
   -> free water is excreted WITHOUT sodium ("aquaresis")
   -> serum sodium rises
   RISK: correction that is too fast
      -> osmotic demyelination (central pontine myelinolysis)
      -> dysarthria, dysphagia, quadriparesis, locked-in syndrome, days later
   => limit correction to 8 to 10 mmol/L in 24 h (less in high-risk patients)
   => start in hospital, measure sodium every 6 to 8 h initially
   => fluid restriction is LIFTED while tolvaptan is given, and patients drink to thirst
```

| Vasopressin receptor | Site | Effect |
|---|---|---|
| V1 | vascular smooth muscle | vasoconstriction (terlipressin in varices, vasopressin in shock) |
| V2 | renal collecting duct | water reabsorption via aquaporin 2 |

| Treatment of SIADH | Note |
|---|---|
| Fluid restriction | first line in chronic SIADH |
| Treat the cause | stop the offending drug, treat the tumour or infection |
| Oral sodium chloride plus a loop diuretic | second line |
| Tolvaptan | resistant cases; expensive; hepatotoxicity with long use |
| Demeclocycline | induces a nephrogenic diabetes insipidus; now rarely used |
| Hypertonic saline | only for seizures or severe symptoms, in boluses with close monitoring |

> **Key point:** Patients at highest risk of osmotic demyelination are those with chronic hyponatraemia, alcohol dependence, malnutrition, hypokalaemia or liver disease. In those patients the correction limit is lower still, around 4 to 6 mmol/L in 24 hours.

## The opposite problem

In central diabetes insipidus, desmopressin is a V2 AGONIST and is the treatment; the monitoring concern there is hyponatraemia from excessive water retention.', '{"1": "Desmopressin is a V2 agonist that causes water retention and would worsen the hyponatraemia severely.\n\n**Would be correct if** the patient had had central diabetes insipidus with polyuria and a rising sodium.", "2": "Demeclocycline does induce a nephrogenic diabetes insipidus and has been used for SIADH, but it acts by interfering with V2 signalling downstream rather than blocking the V1 receptor in vessels.\n\n**Would be correct if** the question had asked which tetracycline has been used for SIADH, where demeclocycline is correct but the stated mechanism is wrong.", "3": "A loop diuretic alone loses sodium along with water and does not reliably correct hyponatraemia; it is used with oral sodium chloride as a second-line measure.\n\n**Would be correct if** the question had asked about a second-line combination, which pairs a loop diuretic with sodium chloride.", "4": "Hypertonic saline is reserved for severe symptoms and demands the most intensive monitoring of any treatment here; giving it as an unmonitored infusion risks osmotic demyelination.\n\n**Would be correct if** the patient had been fitting, where a bolus of hypertonic saline is given with sodium checked hourly."}'),
  ('PHA-0115', 'Pharmacology', 'Endocrine drugs', 'Endocrine effects of non-endocrine drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A man on long-term spironolactone for heart failure develops painful gynaecomastia. Which alternative retains the mortality benefit while avoiding this effect?', '["Eplerenone, a selective mineralocorticoid receptor antagonist", "Amiloride, which has the same mortality benefit", "Furosemide at a higher dose", "Bendroflumethiazide, which blocks the mineralocorticoid receptor", "Stopping all diuretics and accepting a higher mortality"]', 0, 0, '## Selectivity solves the problem

```flow
Spironolactone blocks the mineralocorticoid receptor
   -> therapeutic effect in heart failure (anti-fibrotic, antiarrhythmic)
   -> but it is NON-SELECTIVE
      -> also blocks androgen receptors -> gynaecomastia, breast pain,
         erectile dysfunction, reduced libido
      -> also has progestogenic activity -> menstrual irregularity in women
Eplerenone is SELECTIVE for the mineralocorticoid receptor
   -> same mortality benefit in heart failure
   -> far less gynaecomastia (around 1% versus up to 10%)
```

| Drug | Mechanism | Mortality benefit in HFrEF |
|---|---|---|
| Spironolactone | non-selective MRA | yes |
| Eplerenone | selective MRA | yes |
| Amiloride | blocks the epithelial sodium channel, not the receptor | no |
| Loop diuretic | symptom relief | no |
| Thiazide | symptom relief, hypertension | no |

| Other drug causes of gynaecomastia | Mechanism |
|---|---|
| Spironolactone, cimetidine, cyproterone, bicalutamide | androgen receptor blockade |
| Digoxin | oestrogen-like effect |
| Ketoconazole, metronidazole | reduced testosterone synthesis |
| Oestrogens, anabolic steroid misuse, hCG | hormonal |
| Antipsychotics, metoclopramide, opioids | hyperprolactinaemia |

> **Key point:** Both mineralocorticoid receptor antagonists carry a real risk of hyperkalaemia, especially with an ACE inhibitor or ARB or in renal impairment, so potassium and renal function are checked before starting, at one and four weeks, and regularly thereafter.

## Causes to exclude

Puberty, obesity, cirrhosis, hyperthyroidism, hypogonadism, chronic kidney disease, and testicular or adrenal tumours should be considered before attributing gynaecomastia to a drug.', '{"1": "Amiloride blocks the epithelial sodium channel rather than the mineralocorticoid receptor and has no proven mortality benefit in heart failure.\n\n**Would be correct if** the aim had been simply to spare potassium, for example in lithium-induced nephrogenic diabetes insipidus.", "2": "Loop diuretics relieve congestion but confer no mortality benefit and cannot substitute for a mineralocorticoid receptor antagonist.\n\n**Would be correct if** the problem had been persistent fluid overload rather than replacing the aldosterone antagonist.", "3": "Thiazides act on the distal convoluted tubule sodium-chloride cotransporter and do not block the mineralocorticoid receptor.\n\n**Would be correct if** the question had concerned hypertension or recurrent calcium stones.", "4": "Stopping treatment is unnecessary when a selective alternative exists with the same benefit.\n\n**Would be correct if** the patient had developed severe hyperkalaemia unresponsive to dose reduction, where the class may genuinely have to be stopped."}'),
  ('PHA-0116', 'Pharmacology', 'Endocrine drugs', 'Drugs in pregnancy and lactation', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A woman with epilepsy, hypothyroidism and a previous venous thromboembolism is planning pregnancy. Which pre-pregnancy medication review point is correct?', '["Continue warfarin, since it does not cross the placenta", "Stop levothyroxine during pregnancy, since maternal thyroxine is not needed", "Stop the antiepileptic drug immediately on confirming pregnancy", "Give folic acid 400 micrograms daily, which is adequate for a woman on antiepileptics", "Switch warfarin to low molecular weight heparin, continue levothyroxine with an increased dose and TSH monitoring, and review the antiepileptic, with folic acid 5 mg daily"]', 0, 4, '## Pre-pregnancy planning, drug by drug

```flow
WARFARIN -> crosses the placenta
   1st trimester  -> warfarin embryopathy (nasal hypoplasia, stippled epiphyses)
   later          -> fetal intracranial haemorrhage
   => switch to LOW MOLECULAR WEIGHT HEPARIN
      (large molecule, does not cross the placenta; safe in breastfeeding)

LEVOTHYROXINE -> requirement RISES 25 to 50% early in pregnancy
   (oestrogen raises thyroxine binding globulin; hCG stimulates the thyroid;
    the fetus depends on maternal thyroxine in the first trimester)
   => increase the dose, check TSH each trimester
   => untreated hypothyroidism impairs fetal neurodevelopment

ANTIEPILEPTIC -> aim for monotherapy at the lowest effective dose
   -> avoid valproate; prefer lamotrigine or levetiracetam
   -> NEVER stop abruptly: seizures risk maternal and fetal death
   -> FOLIC ACID 5 mg daily (not 400 micrograms) before conception
```

| Drug class | Pregnancy |
|---|---|
| ACE inhibitors, ARBs | contraindicated |
| Warfarin, DOACs | avoid; use low molecular weight heparin |
| Sodium valproate, isotretinoin, methotrexate, thalidomide | contraindicated |
| Tetracyclines, trimethoprim (1st trimester), fluoroquinolones | avoid |
| Lithium | Ebstein anomaly; specialist decision |
| Penicillins, cephalosporins, paracetamol, levothyroxine, insulin, labetalol, methyldopa, hydroxychloroquine | acceptable |

> **Key point:** The most dangerous decision in any of these conditions is abrupt withdrawal of effective treatment on discovering pregnancy. Review happens BEFORE conception wherever possible, and no antiepileptic is stopped without specialist advice.

## Breastfeeding

Most drugs appear in milk in small amounts. Particular caution applies to lithium, amiodarone, cytotoxics, retinoids and codeine (ultrarapid metabolisers can produce dangerous amounts of morphine).', '{"0": "Warfarin crosses the placenta readily and causes embryopathy and fetal haemorrhage; heparins are the large molecules that do not cross.\n\n**Would be correct if** the question had been about breastfeeding, where warfarin is in fact acceptable because it does not pass into milk in significant amounts.", "1": "Maternal thyroxine is essential for fetal brain development in the first trimester, before the fetal thyroid functions; requirements rise rather than disappear.\n\n**Would be correct if** the woman had been thyrotoxic, where antithyroid treatment is reduced to the minimum effective dose.", "2": "Abrupt withdrawal risks status epilepticus, which carries a far greater risk to mother and fetus than any antiepileptic.\n\n**Would be correct if** the drug had been one with no therapeutic purpose and clear teratogenicity, such as isotretinoin, which is stopped at once with pregnancy prevention in place.", "3": "Women on antiepileptics, with a previous neural tube defect, with diabetes, obesity or sickle cell disease need 5 mg daily, not 400 micrograms.\n\n**Would be correct if** the woman had had no risk factors, where 400 micrograms daily is the standard recommendation."}'),
  ('PHA-0117', 'Pharmacology', 'Endocrine drugs', 'Antidiuretic and diabetes insipidus drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A child with primary nocturnal enuresis unresponsive to an enuresis alarm is given desmopressin. Which instruction is essential to avoid harm?', '["Encourage extra fluids with the dose to prevent dehydration", "Restrict fluid intake from an hour before the dose until 8 hours afterwards, because water retention can cause hyponatraemic seizures", "Give the dose in the morning for an overnight effect", "Continue the drug indefinitely without review, since tolerance does not occur", "Combine it with a thiazide diuretic to enhance the effect"]', 1, 1, '## The hazard of a V2 agonist

```flow
Desmopressin (DDAVP) is a synthetic vasopressin analogue
   -> V2 selective (so antidiuretic without vasoconstriction)
   -> aquaporin 2 inserted in the collecting duct
   -> water reabsorbed, urine concentrated, urine volume falls
IF the child drinks freely after the dose
   -> water cannot be excreted
   -> dilutional HYPONATRAEMIA
   -> headache, vomiting, confusion, SEIZURES
   => fluid restriction from 1 h before until 8 h after the dose
   => omit the dose during vomiting, diarrhoea or any illness with fluid loss
```

| Use of desmopressin | Route and note |
|---|---|
| Central (cranial) diabetes insipidus | nasal, oral or subcutaneous; nephrogenic forms do not respond |
| Primary nocturnal enuresis | oral at bedtime, after an alarm has been tried; review every 3 months |
| Mild haemophilia A and von Willebrand disease | releases stored factor VIII and von Willebrand factor from endothelium |
| Uraemic platelet dysfunction | improves haemostasis |

> **Key point:** Hyponatraemia is the dangerous adverse effect of desmopressin and is entirely preventable by fluid restriction around the dose. Melt (sublingual) preparations are preferred over nasal sprays in children because absorption is more predictable.

## Enuresis management order

Reassurance and explanation, fluid and toileting advice, avoiding caffeine, a reward system, then an enuresis alarm (the most effective long-term option), and desmopressin where a rapid or short-term result is needed, such as for a school trip.', '{"0": "Extra fluid is exactly what causes hyponatraemic seizures with desmopressin; the drug prevents water excretion.\n\n**Would be correct if** the drug had been a diuretic or if the child had been at risk of dehydration from another cause, when desmopressin should instead be omitted.", "2": "Desmopressin for enuresis is given at bedtime so that its antidiuretic effect covers the night; a morning dose would act during the day.\n\n**Would be correct if** the indication had been central diabetes insipidus, where doses are spread through the day to control polyuria.", "3": "Treatment is reviewed regularly, usually every three months with a short withdrawal period to see whether it is still needed, since many children outgrow enuresis.\n\n**Would be correct if** the condition had been permanent central diabetes insipidus, which does need lifelong treatment but still with monitoring.", "4": "A thiazide is used in NEPHROGENIC diabetes insipidus, where desmopressin does not work; combining them here would add hyponatraemia risk without benefit.\n\n**Would be correct if** the diagnosis had been nephrogenic diabetes insipidus, where a thiazide paradoxically reduces urine volume."}'),
  ('PHA-0118', 'Pharmacology', 'Endocrine drugs', 'Drugs and bone metabolism', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with chronic kidney disease stage 5 has a raised phosphate, a low calcium and a markedly raised parathyroid hormone. Which treatment sequence addresses the underlying problem?', '["Plain colecalciferol alone, since the kidney converts it normally", "Calcium supplements alone, with no attention to phosphate", "Dietary phosphate restriction and a phosphate binder, then active vitamin D (alfacalcidol or calcitriol), with cinacalcet if hyperparathyroidism persists", "A bisphosphonate as first-line treatment", "Dietary calcium restriction to lower parathyroid hormone"]', 2, 2, '## The pathophysiology drives the treatment

```flow
Failing kidney
   -> phosphate excretion falls -> HYPERPHOSPHATAEMIA
   -> 1-alpha hydroxylase activity falls -> less CALCITRIOL
   -> less gut calcium absorption -> HYPOCALCAEMIA
   -> phosphate also binds calcium, lowering it further
   -> parathyroid glands stimulated -> SECONDARY HYPERPARATHYROIDISM
   -> bone resorption (renal osteodystrophy), vascular calcification
   -> untreated and prolonged -> autonomous glands = TERTIARY hyperparathyroidism
```

| Step | Treatment | Why |
|---|---|---|
| 1 | dietary phosphate restriction and a phosphate binder with meals (sevelamer, calcium acetate, lanthanum) | phosphate drives the whole process |
| 2 | ACTIVE vitamin D: alfacalcidol (1-alpha hydroxylated) or calcitriol | the failing kidney cannot hydroxylate colecalciferol |
| 3 | cinacalcet (calcimimetic, raises the sensitivity of the calcium-sensing receptor) | lowers PTH when vitamin D is insufficient |
| 4 | parathyroidectomy | tertiary disease or refractory symptoms |

> **Key point:** Ordinary colecalciferol requires 1-alpha hydroxylation in the kidney, which is exactly what is lost in renal failure, so an already-hydroxylated preparation (alfacalcidol or calcitriol) must be used. This is a frequently examined distinction.

## Comparing the hyperparathyroid states

| Type | Calcium | Phosphate | PTH |
|---|---|---|---|
| Primary (adenoma) | high | low | high |
| Secondary (renal failure) | low or normal | HIGH | high |
| Tertiary (autonomous after long secondary) | HIGH | high | very high |', '{"0": "Colecalciferol needs renal 1-alpha hydroxylation, which is lost in stage 5 kidney disease, so it cannot correct the calcitriol deficiency.\n\n**Would be correct if** the patient had had simple nutritional vitamin D deficiency with normal renal function.", "1": "Giving calcium while the phosphate remains high promotes vascular and soft tissue calcification; phosphate control comes first.\n\n**Would be correct if** the patient had had isolated hypocalcaemia with a normal phosphate, for example after thyroidectomy.", "3": "Bisphosphonates suppress bone turnover and are generally avoided at low eGFR; they risk adynamic bone disease and are not treatment for secondary hyperparathyroidism.\n\n**Would be correct if** the patient had had postmenopausal osteoporosis with adequate renal function.", "4": "Restricting calcium would worsen the hypocalcaemia and raise parathyroid hormone further; it is phosphate, not calcium, that is restricted.\n\n**Would be correct if** the patient had had hypercalcaemia from excessive calcium-based binders or vitamin D over-treatment."}'),
  ('PHA-0119', 'Pharmacology', 'Endocrine drugs', 'Drug-induced endocrine disease', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on long-term carbamazepine has a serum sodium of 126 mmol/L, a low serum osmolality and a urine osmolality of 480 mosmol/kg. Which mechanism is responsible?', '["Carbamazepine inhibits antidiuretic hormone, producing diabetes insipidus", "Carbamazepine potentiates the renal action of antidiuretic hormone and increases its release, producing SIADH", "Carbamazepine causes salt wasting by blocking aldosterone", "Carbamazepine causes pseudohyponatraemia by raising plasma lipids", "Carbamazepine causes hyponatraemia through excessive sweating"]', 1, 1, '## Drug-induced SIADH

```flow
Carbamazepine (and oxcarbazepine, more strongly)
   -> increases hypothalamic ADH release
   -> AND potentiates ADH''s action on the collecting duct
   -> water retained
   -> dilutional hyponatraemia with CONCENTRATED urine
      (serum osmolality low, urine osmolality inappropriately high)
```

| Diagnostic criteria for SIADH | This patient |
|---|---|
| Hypotonic hyponatraemia | yes |
| Urine osmolality above 100 mosmol/kg | 480 |
| Clinical euvolaemia | assumed |
| Urine sodium above 30 mmol/L | typically |
| Normal thyroid and adrenal function | must be excluded |

| Common drug causes | Class |
|---|---|
| Carbamazepine, oxcarbazepine | antiepileptic |
| SSRIs, venlafaxine, tricyclics | antidepressant |
| Thiazides | diuretic (though usually a hypovolaemic pattern) |
| Vincristine, cyclophosphamide, cisplatin | cytotoxic |
| Haloperidol, phenothiazines | antipsychotic |
| Opioids, NSAIDs, proton pump inhibitors, desmopressin | miscellaneous |

> **Key point:** Carbamazepine''s hyponatraemia is dose-related and commoner in older patients and those also on a thiazide or an SSRI. Management is dose reduction or a change of drug, with fluid restriction, and correction no faster than 8 to 10 mmol/L in 24 hours.

## Carbamazepine''s other effects

It is a potent enzyme inducer (reducing the effect of the combined pill, warfarin, lamotrigine and many other drugs) and induces its own metabolism, so levels fall over the first weeks. It also causes rash including Stevens-Johnson syndrome (HLA-B*1502), agranulocytosis, aplastic anaemia and diplopia and ataxia at toxic levels.', '{"0": "Diabetes insipidus produces dilute urine and a rising sodium; the urine here is concentrated and the sodium is low, which is the opposite pattern.\n\n**Would be correct if** the drug had been lithium or demeclocycline, which cause nephrogenic diabetes insipidus.", "2": "Carbamazepine does not block aldosterone, and salt wasting would give a hypovolaemic picture with clinical dehydration.\n\n**Would be correct if** the drug had been spironolactone, or the diagnosis cerebral salt wasting, where the patient is hypovolaemic.", "3": "Pseudohyponatraemia from hyperlipidaemia or paraproteinaemia shows a NORMAL serum osmolality; here the osmolality is genuinely low.\n\n**Would be correct if** the measured osmolality had been around 285 mosmol/kg despite the low sodium.", "4": "Sweat losses cause hypovolaemic hyponatraemia with a low urine sodium and clinical dehydration, not this euvolaemic concentrated-urine pattern.\n\n**Would be correct if** the patient had been an endurance athlete who drank large volumes of water while losing sodium in sweat."}'),
  ('PHA-0120', 'Pharmacology', 'Endocrine drugs', 'Steroid potency and local preparations', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A child with eczema on the face needs a topical corticosteroid. Which principle governs the choice, and what is the main risk of using a potent preparation here?', '["Use the most potent preparation available, since faster clearance means less total exposure", "Potency makes no difference on the face, because facial skin is thick", "Topical steroids are never absorbed systemically at any potency", "Use the mildest effective preparation on the face; potent steroids cause skin atrophy, telangiectasia, striae and periorificial dermatitis, with greater systemic absorption through thin skin", "Occlusive dressings should be used on the face to improve penetration"]', 3, 3, '## Site determines potency

```flow
Absorption varies enormously with skin thickness:
   forearm        1 (reference)
   palm           0.1
   scalp          4
   forehead       6
   cheeks/eyelids 10 or more
   scrotum        40
=> the SAME preparation is far more potent on the face and flexures
=> use the mildest effective steroid at these sites, for the shortest time
```

| Potency class | Example |
|---|---|
| Mild | hydrocortisone 1% |
| Moderate | clobetasone butyrate, betamethasone valerate 0.025% |
| Potent | betamethasone valerate 0.1%, mometasone |
| Very potent | clobetasol propionate |

| Local adverse effect | Note |
|---|---|
| Skin atrophy and telangiectasia | irreversible with prolonged use |
| Striae | flexures especially |
| Periorificial (perioral) dermatitis | classically from facial steroid use |
| Acne and rosacea aggravation | - |
| Masking or spreading of infection | tinea incognito, untreated herpes |
| Hypopigmentation, hair growth | - |

| Systemic effect | When |
|---|---|
| Adrenal suppression, growth suppression in children, cushingoid features | large areas, high potency, occlusion, prolonged use, thin or broken skin |

> **Key point:** Quantity matters as much as potency: the fingertip unit (about 0.5 g) is used to teach how much to apply, and emollients remain the foundation of eczema treatment, used generously alongside intermittent steroid courses.

## Steroid-sparing options for the face

Topical calcineurin inhibitors (tacrolimus, pimecrolimus) are specifically useful on the face and eyelids because they do not cause skin atrophy.', '{"0": "Greater potency means greater local and systemic effect, not less total exposure, and the face is the site most vulnerable to atrophy.\n\n**Would be correct if** the site had been the palms or soles, where thick skin genuinely requires a more potent preparation.", "1": "Facial skin, especially on the eyelids and cheeks, is among the thinnest on the body and absorbs many times more than forearm skin.\n\n**Would be correct if** the site had been the palm, where absorption is around a tenth of the forearm.", "2": "Systemic absorption does occur, particularly with potent preparations applied to large areas, under occlusion, or on thin or inflamed skin, and can suppress the adrenal axis and growth in children.\n\n**Would be correct if** the question had asked about a single small application of a mild steroid, where systemic effect is negligible.", "4": "Occlusion multiplies absorption and local adverse effects and is specifically avoided on the face.\n\n**Would be correct if** the lesion had been thick chronic plaque psoriasis on a limb, where occlusion is sometimes used deliberately under supervision."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pharmacology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHA-0101' AND 'PHA-0120';

INSERT INTO question_counters (prefix, n) VALUES ('PHA', 120) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 120);
