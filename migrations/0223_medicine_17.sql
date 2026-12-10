-- PGET Paper II and FCPS Part 1: Medicine, Endocrinology and diabetes, 20 questions (MED-0321 to MED-0340).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0321', 'Medicine', 'Endocrinology and diabetes', 'Subclinical hypothyroidism', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 48-year-old woman has a routine TSH of 7.2 mU/L with a normal free T4, confirmed on repeat 3 months later. She has no symptoms, is not pregnant or planning pregnancy, and TPO antibodies are positive. What is the best management?', '["Start full replacement levothyroxine 1.6 micrograms/kg", "Start carbimazole", "Radioiodine ablation", "No levothyroxine now; recheck TSH yearly", "Thyroid ultrasound and fine needle aspiration"]', 3, 3, '## Subclinical hypothyroidism (raised TSH, normal T4)

```flow
Repeat TSH in 3 months (exclude recovery, illness, assay issue)
 -> TSH 10 or more on two occasions -> consider LEVOTHYROXINE
 -> TSH under 10:
     under 65 with symptoms -> 6-month trial of levothyroxine
     asymptomatic -> monitor
     PREGNANT or trying to conceive -> TREAT (target TSH under 2.5)
 -> TPO positive -> progression about 4% per year -> yearly TSH
```

> Key point: asymptomatic subclinical hypothyroidism with TSH under 10 is usually monitored, not treated, unless pregnancy is planned.', '{"0": "Full replacement is for overt hypothyroidism; her T4 is normal and TSH under 10.\n\n**Would be correct if** her free T4 were low with TSH 40 mU/L in a young adult without heart disease.", "1": "Carbimazole treats HYPERthyroidism.\n\n**Would be correct if** she had low TSH and high free T4 from Graves disease.", "2": "Radioiodine treats hyperthyroidism and would make hypothyroidism worse.\n\n**Would be correct if** she had toxic multinodular goitre.", "4": "Nothing suggests a nodule; ultrasound and FNA are for palpable or suspicious nodules.\n\n**Would be correct if** she had a firm 2 cm thyroid nodule with normal TSH."}'),
  ('MED-0322', 'Medicine', 'Endocrinology and diabetes', 'Starting levothyroxine in heart disease', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 78-year-old man with stable angina has fatigue, weight gain and constipation. TSH is 38 mU/L and free T4 is low. How should levothyroxine be started?', '["Low dose (e.g. 25 micrograms daily), increased slowly every 4 to 6 weeks", "Full dose 1.6 micrograms/kg daily from day one", "IV liothyronine (T3)", "Withhold treatment because of angina", "Start levothyroxine with high-dose prednisolone"]', 0, 0, '## Levothyroxine dosing

```flow
Overt hypothyroidism
 -> young, healthy -> full dose about 1.6 micrograms/kg
 -> ELDERLY or ISCHAEMIC HEART DISEASE -> START LOW (12.5 to 25 micrograms)
    -> increase every 4 to 6 weeks by TSH
    (rapid replacement raises myocardial O2 demand -> angina, MI, AF)
 -> take on an empty stomach, apart from iron and calcium
 -> PREGNANCY -> increase dose by about 25 to 30% at once
```

> Key point: in older patients or those with ischaemic heart disease, start levothyroxine at a low dose and titrate slowly.', '{"1": "A sudden full dose can provoke angina, MI or arrhythmia.\n\n**Would be correct if** he were a fit 30-year-old with no heart disease.", "2": "IV T3 is reserved for myxoedema coma in some protocols, and carries high cardiac risk.\n\n**Would be correct if** he were comatose with hypothermia and bradycardia from myxoedema coma (with steroids, in ICU).", "3": "Untreated hypothyroidism worsens lipids and heart failure; it should be treated carefully.\n\n**Would be correct if** he had a sick euthyroid picture during acute illness with low T3 and normal TSH.", "4": "Steroids are given first only if adrenal insufficiency coexists.\n\n**Would be correct if** he had hypopituitarism or Addison disease with hypothyroidism, where steroids must start before thyroxine."}'),
  ('MED-0323', 'Medicine', 'Endocrinology and diabetes', 'Amiodarone-induced thyrotoxicosis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old man on amiodarone for 2 years has weight loss and worsening AF. TSH is suppressed and free T4 is high. Thyroid ultrasound shows a normal gland with low vascularity on Doppler, and radioiodine uptake is very low. TRAb is negative. What is the most likely type and treatment?', '["Type 1 (iodine-induced excess synthesis); treat with radioiodine", "Graves disease; treat with radioiodine", "Toxic adenoma; treat with surgery", "TSH-secreting pituitary adenoma; treat with surgery", "Type 2 (destructive thyroiditis); treat with prednisolone"]', 0, 4, '## Amiodarone and the thyroid

Amiodarone is 37% iodine by weight and toxic to thyroid cells.

| | Type 1 AIT | Type 2 AIT |
|---|---|---|
| Mechanism | Iodine-driven excess HORMONE SYNTHESIS in an abnormal gland | DESTRUCTIVE thyroiditis (release of stored hormone) |
| Gland | Nodular goitre or latent Graves | Normal |
| Doppler flow | Increased | LOW/absent |
| Treatment | Carbimazole (+ perchlorate) | PREDNISOLONE |

Radioiodine uptake is low in both because of the iodine load, so radioiodine cannot be used.

Amiodarone also commonly causes HYPOthyroidism (Wolff-Chaikoff effect).

> Key point: amiodarone thyrotoxicosis with a normal gland and low Doppler flow is type 2 thyroiditis, treated with steroids.', '{"0": "Type 1 shows an abnormal gland with high vascularity, and radioiodine cannot work with very low uptake.\n\n**Would be correct if** he had a nodular goitre with increased Doppler flow (type 1, treated with carbimazole).", "1": "TRAb is negative and uptake is low, which argues against Graves.\n\n**Would be correct if** he had positive TRAb, diffuse goitre with high uptake and eye signs.", "2": "Ultrasound shows a normal gland, and uptake is low.\n\n**Would be correct if** a scan showed a single hot nodule with suppression of the rest of the gland.", "3": "TSH is suppressed; a TSH-oma has a high or normal TSH with high T4.\n\n**Would be correct if** both TSH and free T4 were raised with a pituitary mass."}'),
  ('MED-0324', 'Medicine', 'Endocrinology and diabetes', 'Sick euthyroid syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old woman is in ICU with severe pneumonia. Routine thyroid tests show low free T3, low-normal free T4 and a normal TSH. She has no history of thyroid disease. What is the best management of these results?', '["Start levothyroxine", "Start liothyronine (T3)", "No thyroid treatment; repeat tests after recovery", "Start carbimazole", "MRI pituitary urgently"]', 2, 2, '## Non-thyroidal illness (sick euthyroid)

```flow
Severe illness, starvation, surgery, ICU
 -> less peripheral T4 to T3 conversion (deiodinase down)
 -> more reverse T3
 -> LOW T3 (+/- low T4), TSH normal or low
 -> no benefit from thyroid hormone
 -> recheck 6 weeks after recovery (TSH may overshoot temporarily)
```

> Key point: low T3 with normal TSH in critical illness is non-thyroidal illness and should not be treated.', '{"0": "Treating non-thyroidal illness does not improve outcomes.\n\n**Would be correct if** she had overt primary hypothyroidism with high TSH and low T4 before her illness.", "1": "T3 replacement has shown no benefit in critical illness.\n\n**Would be correct if** she had myxoedema coma in some protocols.", "3": "Carbimazole treats hyperthyroidism; her hormones are low.\n\n**Would be correct if** she had high T4 with suppressed TSH from Graves disease.", "4": "A normal TSH with low hormones in critical illness is expected; pituitary imaging is not needed.\n\n**Would be correct if** she had low T4 and low TSH after recovery with headaches and visual field loss."}'),
  ('MED-0325', 'Medicine', 'Endocrinology and diabetes', 'Levothyroxine in pregnancy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman with Hashimoto hypothyroidism, well controlled on levothyroxine 100 micrograms daily, has a positive pregnancy test at 5 weeks. What is the best immediate step?', '["Stop levothyroxine during the first trimester", "Keep the same dose until the 20-week scan", "Increase levothyroxine by about 25 to 30% now and check TSH every 4 weeks", "Switch to liothyronine", "Switch to propylthiouracil"]', 2, 2, '## Hypothyroidism in pregnancy

```flow
Pregnancy -> hCG, high TBG, placental deiodinase, larger volume
 -> needs about 30 to 50% more thyroxine
 -> as soon as pregnancy confirmed: increase dose by 25 to 30%
    (e.g. 2 extra tablets a week, or 25 micrograms more daily)
 -> TSH target trimester-specific (about under 2.5)
 -> check every 4 weeks until 20 weeks
 -> after delivery: return to pre-pregnancy dose
```

The fetal thyroid does not work until about 12 weeks; maternal T4 is vital for brain development.

> Key point: women on levothyroxine should increase their dose by about 25 to 30% as soon as pregnancy is confirmed.', '{"0": "Stopping thyroxine harms fetal brain development.\n\n**Would be correct if** she had been wrongly started on levothyroxine for an isolated low T3 with no thyroid disease.", "1": "Requirements rise early; waiting risks fetal neurodevelopmental harm.\n\n**Would be correct if** she were not pregnant and stable on her dose.", "3": "T3 does not cross the placenta well and gives unstable levels.\n\n**Would be correct if** she had myxoedema coma under specialist care.", "4": "PTU treats hyperthyroidism in the first trimester.\n\n**Would be correct if** she had Graves disease diagnosed in the first trimester."}'),
  ('MED-0326', 'Medicine', 'Endocrinology and diabetes', 'Diagnosing Addison disease', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old woman with vitiligo has 6 months of fatigue, weight loss, salt craving and dizziness on standing. Her skin creases and buccal mucosa are pigmented. Sodium is 129 mmol/L and potassium 5.6 mmol/L. She is stable. Which test confirms the diagnosis?', '["Short Synacthen (ACTH stimulation) test", "Dexamethasone suppression test", "Random cortisol at midnight", "Insulin tolerance test as first-line", "MRI pituitary"]', 0, 0, '## Primary adrenal insufficiency (Addison)

```flow
Autoimmune (commonest in UK), TB (commonest worldwide, Pakistan), metastases,
 haemorrhage (Waterhouse-Friderichsen), HIV
 -> low cortisol AND low aldosterone
 -> fatigue, weight loss, postural hypotension, LOW Na, HIGH K, hypoglycaemia
 -> high ACTH -> PIGMENTATION (POMC/MSH)
 -> 9 am cortisol: low supports, high excludes
 -> SHORT SYNACTHEN: cortisol fails to rise (under about 450 nmol/L at 30 min)
 -> ACTH high, renin high; adrenal antibodies (21-hydroxylase)
 -> hydrocortisone + fludrocortisone, sick-day rules
```

> Key point: the short Synacthen test confirms adrenal insufficiency; a high ACTH with pigmentation means primary disease.', '{"1": "Dexamethasone suppression tests for cortisol EXCESS (Cushing).\n\n**Would be correct if** she had weight gain, striae, proximal myopathy and hypertension.", "2": "Midnight cortisol (or salivary) screens for Cushing syndrome, not deficiency.\n\n**Would be correct if** Cushing syndrome were suspected.", "3": "The insulin tolerance test is the gold standard for secondary (pituitary) insufficiency, but is risky and not first-line.\n\n**Would be correct if** pituitary ACTH deficiency were suspected and Synacthen results were equivocal, in a patient without heart disease or epilepsy.", "4": "Pigmentation and high potassium point to primary adrenal failure, not pituitary.\n\n**Would be correct if** she had low ACTH, normal potassium, pale skin and visual field loss."}'),
  ('MED-0327', 'Medicine', 'Endocrinology and diabetes', 'Congenital adrenal hyperplasia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 10-day-old baby with ambiguous genitalia (enlarged clitoris and fused labia) is vomiting and dehydrated. Sodium is 124 mmol/L, potassium 7.1 mmol/L and glucose low. Karyotype is 46,XX. Which hormone will be markedly raised?', '["Aldosterone", "17-hydroxyprogesterone", "Cortisol", "11-deoxycorticosterone", "Testosterone from the testes"]', 1, 1, '## 21-hydroxylase deficiency (95% of CAH)

```flow
Cholesterol -> pregnenolone -> progesterone -> X (21-OH) -> aldosterone
                            -> 17-OH progesterone -> X (21-OH) -> cortisol
 -> no cortisol -> high ACTH -> adrenal hyperplasia
 -> precursors shunted to ANDROGENS
 -> girls: VIRILISED genitalia; boys: normal genitalia, present with salt wasting
 -> salt-wasting crisis day 7 to 14: low Na, high K, hypoglycaemia, shock
 -> 17-OH PROGESTERONE markedly raised
 -> hydrocortisone + fludrocortisone + salt
```

| Enzyme | BP | Potassium |
|---|---|---|
| 21-hydroxylase | Low | High |
| 11-beta-hydroxylase | HIGH (DOC excess) | Low |
| 17-alpha-hydroxylase | HIGH | Low; sex hormones low |

> Key point: virilised 46,XX baby with salt wasting = 21-hydroxylase deficiency with high 17-hydroxyprogesterone.', '{"0": "Aldosterone is low in salt-wasting 21-hydroxylase deficiency.\n\n**Would be correct if** an adult had hypertension and hypokalaemia from Conn syndrome.", "2": "Cortisol is low because its synthesis is blocked.\n\n**Would be correct if** the question were about Cushing syndrome.", "3": "Deoxycorticosterone is raised in 11-beta-hydroxylase deficiency, causing hypertension.\n\n**Would be correct if** the baby were virilised but HYPERtensive with low potassium.", "4": "A 46,XX baby has ovaries, not testes; androgens come from the adrenals.\n\n**Would be correct if** a 46,XY baby with normal testes were being assessed."}'),
  ('MED-0328', 'Medicine', 'Endocrinology and diabetes', 'Steroid sick-day rules', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 52-year-old man with Addison disease takes hydrocortisone 10 mg, 5 mg, 5 mg daily and fludrocortisone. He develops a flu-like illness with fever 38.5 C but is eating and drinking. What should he do?', '["Double his hydrocortisone doses until he recovers", "Stop hydrocortisone until the fever settles", "Stop fludrocortisone and continue hydrocortisone unchanged", "Keep the same doses", "Take a one-off dose of dexamethasone"]', 0, 0, '## Sick-day rules for steroid dependence

```flow
Fever over 37.5, illness needing bed rest, antibiotics
 -> DOUBLE oral hydrocortisone (sick-day rule 1) until well
Vomiting / unable to take tablets / severe illness / collapse
 -> IM HYDROCORTISONE 100 mg (emergency kit) and go to hospital
    (sick-day rule 2)
Surgery -> IV hydrocortisone cover
Fludrocortisone: usually no change
```

Carry a steroid emergency card and wear medical ID.

> Key point: patients on replacement steroids double their hydrocortisone during febrile illness and use IM hydrocortisone if vomiting.', '{"1": "Stopping steroids in illness can precipitate adrenal crisis.\n\n**Would be correct if** he had been on a short 5-day course of prednisolone for asthma (no taper needed).", "2": "Fludrocortisone is not stopped, and hydrocortisone must be increased.\n\n**Would be correct if** he had developed hypertension and oedema from excess fludrocortisone while well.", "3": "Illness raises cortisol needs; the same dose risks crisis.\n\n**Would be correct if** he had a mild cold without fever.", "4": "A single dexamethasone dose is not standard sick-day cover and lacks mineralocorticoid activity.\n\n**Would be correct if** he were being given dexamethasone for cerebral oedema or as part of chemotherapy, under a doctor."}'),
  ('MED-0329', 'Medicine', 'Endocrinology and diabetes', 'Adrenal incidentaloma', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old woman has a 2.8 cm left adrenal mass found on CT done for renal colic. It has smooth margins and density of 5 Hounsfield units on the unenhanced scan. BP is 138/84 mmHg. What hormonal work-up is needed?', '["No tests because the mass is under 4 cm", "Immediate adrenalectomy", "Adrenal biopsy", "1 mg overnight dexamethasone suppression test and plasma metanephrines (plus aldosterone:renin if hypertensive or low K)", "Serum testosterone only"]', 3, 3, '## Adrenal incidentaloma

```flow
Imaging: under 10 HU, smooth, homogeneous, under 4 cm -> benign adenoma
 -> large, over 20 HU, irregular, growing -> possible carcinoma -> surgery
Hormonal screen for ALL:
 -> 1 mg overnight DEXAMETHASONE suppression (autonomous cortisol)
 -> PLASMA METANEPHRINES (phaeochromocytoma)
 -> ALDOSTERONE:RENIN if hypertensive or hypokalaemic
 -> androgens if virilisation or suspected carcinoma
```

Do NOT biopsy before excluding phaeochromocytoma (risk of crisis).

> Key point: every adrenal incidentaloma needs screening for cortisol excess and phaeochromocytoma, even if it looks benign.', '{"0": "Even small benign-looking adenomas may secrete cortisol or catecholamines.\n\n**Would be correct if** hormonal tests had been done and were normal and imaging was clearly benign.", "1": "Surgery is for functional or suspicious masses; this looks like a lipid-rich adenoma.\n\n**Would be correct if** it were 7 cm, heterogeneous with HU over 20 and growing.", "2": "Biopsy rarely helps adrenal lesions and risks a crisis if it is a phaeochromocytoma.\n\n**Would be correct if** she had known lung cancer and the result would change staging, after metanephrines were normal.", "4": "Testosterone is tested only with signs of virilisation.\n\n**Would be correct if** she had hirsutism, deep voice and clitoromegaly."}'),
  ('MED-0330', 'Medicine', 'Endocrinology and diabetes', 'Sheehan syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old woman had a massive postpartum haemorrhage needing 8 units of blood 6 months ago. Since then she has been unable to breastfeed, has had no periods, and feels tired and cold. What is the most likely diagnosis?', '["Asherman syndrome", "Postpartum pituitary infarction (Sheehan syndrome)", "Polycystic ovary syndrome", "Postpartum thyroiditis alone", "Premature ovarian insufficiency"]', 1, 1, '## Sheehan syndrome

```flow
Pituitary enlarges in pregnancy (lactotroph hyperplasia), poor blood supply
 -> severe POSTPARTUM HAEMORRHAGE + hypotension
 -> pituitary INFARCTION -> hypopituitarism
 -> first sign: FAILURE OF LACTATION (low prolactin)
 -> amenorrhoea (low LH/FSH), hypothyroid (low TSH),
    adrenal insufficiency (low ACTH), loss of axillary/pubic hair
 -> replace: HYDROCORTISONE FIRST, then thyroxine, then sex hormones
```

> Key point: failure to lactate and amenorrhoea after massive postpartum haemorrhage = Sheehan syndrome; replace cortisol before thyroxine.', '{"0": "Asherman syndrome (intrauterine adhesions after curettage) causes amenorrhoea but not failed lactation or hypothyroid symptoms.\n\n**Would be correct if** she had amenorrhoea after uterine curettage with normal hormones.", "2": "PCOS causes irregular periods with hirsutism, not failed lactation after haemorrhage.\n\n**Would be correct if** she had oligomenorrhoea, acne and polycystic ovaries from adolescence.", "3": "Postpartum thyroiditis does not stop lactation or menstruation.\n\n**Would be correct if** she had transient thyrotoxicosis then hypothyroidism after delivery with positive TPO antibodies.", "4": "Ovarian insufficiency has high FSH and does not affect lactation.\n\n**Would be correct if** she had amenorrhoea with FSH over 25 IU/L twice under the age of 40."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0331', 'Medicine', 'Endocrinology and diabetes', 'Basal-bolus insulin in type 1 diabetes', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old man with new type 1 diabetes is stable and eating normally. He is not in DKA. Which insulin regimen is recommended first-line?', '["Twice-daily premixed insulin", "Once-daily long-acting insulin only", "Multiple daily injections: long-acting basal insulin plus rapid-acting insulin with meals", "Metformin with no insulin", "Sliding-scale rapid-acting insulin only when glucose is high"]', 2, 2, '## Type 1 diabetes insulin

```flow
Basal-bolus (MDI) = first-line
 -> BASAL: detemir twice daily (NICE) or glargine/degludec once daily
 -> BOLUS: rapid-acting analogue (aspart, lispro) with meals,
    dose by carbohydrate counting (DAFNE course)
 -> targets: HbA1c 48 mmol/mol or lower, fasting 5 to 7 mmol/L
 -> recurrent hypos / poor control -> insulin pump, CGM
```

Patients with type 1 diabetes must never stop basal insulin, even when not eating (risk of DKA).

> Key point: basal-bolus insulin with carbohydrate counting is first-line for type 1 diabetes.', '{"0": "Premixed insulin gives less flexibility and more hypoglycaemia for an active young adult.\n\n**Would be correct if** he could not manage multiple injections, e.g. an older adult with type 2 diabetes needing insulin.", "1": "Basal alone does not cover mealtime glucose in type 1 diabetes.\n\n**Would be correct if** he had type 2 diabetes starting insulin on top of metformin.", "3": "Type 1 diabetes is insulin deficiency; metformin alone cannot replace it.\n\n**Would be correct if** he had newly diagnosed type 2 diabetes without severe hyperglycaemia.", "4": "Reactive sliding scales cause swings and do not provide basal insulin, risking DKA.\n\n**Would be correct if** the question were about a variable-rate IV insulin infusion during surgery when he cannot eat."}'),
  ('MED-0332', 'Medicine', 'Endocrinology and diabetes', 'Hypoglycaemia unawareness', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old woman with type 1 diabetes for 20 years has had two episodes of being found confused with glucose 1.9 mmol/L, without any warning symptoms. HbA1c is 46 mmol/mol. What is the most effective first step?', '["Tighten control further to HbA1c 40", "Add a beta-blocker", "Stop basal insulin", "Advise her to keep driving as usual", "Strictly avoid hypoglycaemia for 2 to 3 weeks by relaxing targets, with CGM"]', 0, 4, '## Impaired awareness of hypoglycaemia

```flow
Repeated hypos -> glucose threshold for adrenaline response falls
 -> no warning (sweating, tremor) -> neuroglycopenia first
 -> STRICT AVOIDANCE of hypoglycaemia for 2 to 3 weeks restores awareness
 -> relax targets, review insulin doses, structured education (DAFNE)
 -> CGM with alarms / pump / closed loop
 -> glucagon kit for family
 -> DRIVING: must inform DVLA, stop driving (UK/Group 1 rules)
```

> Key point: hypoglycaemia unawareness is reversed by scrupulous avoidance of hypos for a few weeks, helped by CGM and relaxed targets.', '{"0": "Tighter control causes more hypos and worsens unawareness.\n\n**Would be correct if** she had poor control (HbA1c 85) with no hypoglycaemia.", "1": "Beta-blockers mask adrenergic warning symptoms of hypoglycaemia.\n\n**Would be correct if** she had post-MI cardioprotection needs, using a cardioselective agent with caution.", "2": "Stopping basal insulin in type 1 diabetes causes DKA.\n\n**Would be correct if** the question were about a person with type 2 diabetes on a sulfonylurea causing hypos (stop the sulfonylurea).", "3": "Driving with unawareness and severe hypos is unsafe and must be stopped and reported.\n\n**Would be correct if** she had full awareness and no severe hypoglycaemia in the last year."}'),
  ('MED-0333', 'Medicine', 'Endocrinology and diabetes', 'Diabetic foot osteomyelitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old man with type 2 diabetes and neuropathy has a painless ulcer under the first metatarsal head for 6 weeks. A sterile metal probe touches bone. Foot pulses are present. X-ray shows cortical erosion. What is the most likely diagnosis?', '["Charcot neuroarthropathy", "Cellulitis only", "Gout", "Osteomyelitis of the first metatarsal head", "Critical limb ischaemia"]', 3, 3, '## Diabetic foot

```flow
Neuropathy + pressure -> painless plantar ulcer
 -> PROBE-TO-BONE positive -> high likelihood of OSTEOMYELITIS
 -> X-ray (erosion, may lag 2 weeks), MRI best, bone biopsy for culture
 -> prolonged antibiotics (about 6 weeks), offloading, debridement,
    surgical resection if needed
 -> check vascular supply: pulses, ABPI (may be falsely high), toe pressures
```

| Charcot foot | Osteomyelitis |
|---|---|
| Hot, swollen, red foot, often no ulcer | Ulcer probing to bone |
| Midfoot collapse, rocker-bottom | Forefoot under ulcer |
| Treat: immobilisation in cast | Treat: antibiotics, surgery |

> Key point: a diabetic foot ulcer that probes to bone has underlying osteomyelitis until proven otherwise.', '{"0": "Charcot foot is a hot swollen midfoot, often without an ulcer, from neuropathic joint destruction.\n\n**Would be correct if** he had a warm, swollen, red midfoot with normal skin and a 2 C temperature difference.", "1": "Cellulitis does not explain a bone erosion and probe-to-bone.\n\n**Would be correct if** he had spreading redness around a superficial ulcer with a normal X-ray and no bone contact.", "2": "Gout is acutely painful and affects the joint, without a chronic plantar ulcer probing to bone.\n\n**Would be correct if** he had sudden severe pain, redness and swelling of the first MTP joint.", "4": "His pulses are present; ischaemic ulcers are painful, on the toes and heel.\n\n**Would be correct if** he had rest pain, absent pulses and gangrene of the toes."}'),
  ('MED-0334', 'Medicine', 'Endocrinology and diabetes', 'Gestational diabetes', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old woman, BMI 33, whose mother has type 2 diabetes, has a 75 g OGTT at 26 weeks: fasting 5.9 mmol/L and 2-hour 8.6 mmol/L. After 2 weeks of diet and exercise, her fasting glucose remains 6.2 mmol/L. What is the next step?', '["Continue diet only until delivery", "Start metformin", "Start gliclazide", "Start an SGLT2 inhibitor", "Induce labour at 28 weeks"]', 1, 1, '## Gestational diabetes (NICE)

```flow
Diagnose: fasting 5.6 or more OR 2-hour 7.8 or more (75 g OGTT, 24 to 28 weeks)
 -> diet + exercise for 1 to 2 weeks
 -> targets not met -> METFORMIN
 -> still not met / contraindicated -> add or switch to INSULIN
 -> fasting 7.0 or more at diagnosis -> INSULIN straight away
 -> deliver by 40+6 weeks
 -> after birth: stop treatment, fasting glucose/HbA1c at 6 to 13 weeks,
    yearly HbA1c (high lifetime risk of type 2 diabetes)
```

> Key point: if diet and exercise fail in gestational diabetes, metformin is the first drug, then insulin.', '{"0": "Persistently high fasting glucose increases macrosomia and stillbirth risk.\n\n**Would be correct if** her values reached target on diet and exercise.", "2": "Sulfonylureas are second-line (glibenclamide) only if metformin and insulin are not acceptable, and cross the placenta.\n\n**Would be correct if** she declined insulin and could not tolerate metformin.", "3": "SGLT2 inhibitors are not used in pregnancy.\n\n**Would be correct if** she were a non-pregnant woman with type 2 diabetes and heart failure.", "4": "Very preterm delivery is not indicated for treatable GDM.\n\n**Would be correct if** there were a separate obstetric emergency, such as severe pre-eclampsia with organ damage."}'),
  ('MED-0335', 'Medicine', 'Endocrinology and diabetes', 'Maturity-onset diabetes of the young', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 21-year-old slim woman has diabetes found on screening (HbA1c 62 mmol/mol). GAD and IA-2 antibodies are negative, C-peptide is preserved and she has no ketones. Her mother and maternal grandfather developed diabetes in their twenties. Genetic testing shows an HNF1A mutation. What is the best treatment?', '["Low-dose sulfonylurea (e.g. gliclazide)", "Basal-bolus insulin", "Metformin as first-line", "Diet only, no drugs", "GLP-1 agonist for weight loss"]', 0, 0, '## MODY

| Type | Gene | Features | Treatment |
|---|---|---|---|
| MODY 3 (commonest) | HNF1A | Progressive, glycosuria at low glucose | Very SENSITIVE to SULFONYLUREAS |
| MODY 2 | GCK (glucokinase) | Mild stable fasting hyperglycaemia | Usually NO treatment |
| MODY 1 | HNF4A | Neonatal macrosomia, hypoglycaemia | Sulfonylureas |
| MODY 5 | HNF1B | Renal cysts, genital tract malformations | Insulin often |

Autosomal DOMINANT: diabetes in 3 generations, young onset, antibody negative, C-peptide preserved.

> Key point: HNF1A MODY responds very well to low-dose sulfonylureas, often allowing insulin to be avoided.', '{"1": "Insulin is unnecessary; she makes insulin and responds well to sulfonylureas.\n\n**Would be correct if** she had type 1 diabetes with positive antibodies and low C-peptide.", "2": "Metformin works less well than sulfonylureas in HNF1A MODY.\n\n**Would be correct if** she had type 2 diabetes with obesity and insulin resistance.", "3": "HNF1A MODY progresses and needs treatment.\n\n**Would be correct if** she had GCK MODY with stable mild fasting hyperglycaemia.", "4": "She is slim and her diabetes is from a beta-cell transcription defect, not obesity.\n\n**Would be correct if** she had obese type 2 diabetes needing weight loss and CV benefit."}'),
  ('MED-0336', 'Medicine', 'Endocrinology and diabetes', 'Osteoporosis treatment', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old woman fell from standing height and fractured her wrist. DEXA shows a hip T-score of -2.8. Calcium, vitamin D, kidney function and thyroid tests are normal. She has no swallowing problems. What is the first-line treatment?', '["Teriparatide daily injections first-line", "Hormone replacement therapy first-line", "Calcitonin nasal spray", "Calcium alone", "Oral alendronic acid weekly with calcium and vitamin D"]', 0, 4, '## Osteoporosis

| T-score | Meaning |
|---|---|
| -1 or above | Normal |
| -1 to -2.5 | Osteopenia |
| -2.5 or below | OSTEOPOROSIS |
| -2.5 or below + fragility fracture | Established (severe) osteoporosis |

```flow
Fragility fracture or high FRAX -> DEXA
 -> exclude secondary causes (vit D, Ca, PTH, TFT, myeloma, coeliac, testosterone)
 -> first-line: ORAL BISPHOSPHONATE (alendronate weekly)
    take fasting, upright 30 min, full glass of water
 -> intolerant: IV zoledronate, denosumab
 -> very high risk / vertebral fractures: teriparatide, romosozumab
 -> ensure Ca + vitamin D replete; falls prevention
```

> Key point: postmenopausal osteoporosis with a fragility fracture is treated first with an oral bisphosphonate plus calcium and vitamin D.', '{"0": "Teriparatide (anabolic) is reserved for very severe or multiple vertebral fractures.\n\n**Would be correct if** she had multiple vertebral fractures and a T-score of -4.0 despite bisphosphonates.", "1": "HRT is not first-line for osteoporosis at 68 because of breast cancer and stroke risk.\n\n**Would be correct if** she were 48 with premature menopause and vasomotor symptoms.", "2": "Calcitonin is weak and linked to cancer risk with long use.\n\n**Would be correct if** she had acute pain from a vertebral fracture (short-term use only, where available).", "3": "Calcium alone does not reduce fracture risk enough in established osteoporosis.\n\n**Would be correct if** she had normal bone density with low dietary calcium intake."}'),
  ('MED-0337', 'Medicine', 'Endocrinology and diabetes', 'Osteomalacia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old woman who wears full covering and rarely goes outdoors has bone pain, proximal muscle weakness and a waddling gait. Calcium 2.05 mmol/L, phosphate low, ALP 380 U/L, PTH raised, 25-hydroxyvitamin D 12 nmol/L. X-ray shows Looser zones in the femoral necks. What is the diagnosis and treatment?', '["Primary hyperparathyroidism; parathyroidectomy", "Osteomalacia from vitamin D deficiency; high-dose colecalciferol loading then maintenance", "Osteoporosis; alendronate", "Paget disease; zoledronate", "Hypoparathyroidism; alfacalcidol"]', 1, 1, '## Bone biochemistry

| Condition | Calcium | Phosphate | ALP | PTH |
|---|---|---|---|---|
| OSTEOMALACIA (low vit D) | Low/normal | LOW | HIGH | HIGH (secondary) |
| Primary hyperparathyroidism | HIGH | Low | Normal/high | High |
| Osteoporosis | Normal | Normal | Normal | Normal |
| Paget | Normal | Normal | VERY HIGH | Normal |
| Hypoparathyroidism | LOW | HIGH | Normal | LOW |

```flow
Osteomalacia: little sun, dark skin, covering, malabsorption, CKD, anticonvulsants
 -> bone pain, proximal myopathy, Looser zones (pseudofractures)
 -> colecalciferol loading (e.g. 300,000 IU over 6 to 10 weeks), then maintenance
 -> check calcium after loading
```

> Key point: low vitamin D with low phosphate, high ALP, high PTH and Looser zones = osteomalacia; replace vitamin D.', '{"0": "Primary hyperparathyroidism has HIGH calcium; her PTH is raised in response to low vitamin D.\n\n**Would be correct if** calcium were 2.9 mmol/L with raised PTH and normal vitamin D.", "2": "Osteoporosis has normal bone biochemistry; bisphosphonates before vitamin D repletion can cause severe hypocalcaemia.\n\n**Would be correct if** her bloods were normal with a T-score of -2.8 after a fragility fracture.", "3": "Paget disease has normal calcium and phosphate, with very high ALP in an older patient.\n\n**Would be correct if** a 70-year-old had a bowed tibia, enlarging skull and isolated high ALP.", "4": "Hypoparathyroidism has LOW PTH and HIGH phosphate.\n\n**Would be correct if** she had low calcium, high phosphate and low PTH after neck surgery."}'),
  ('MED-0338', 'Medicine', 'Endocrinology and diabetes', 'Hypocalcaemia after thyroidectomy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A day after total thyroidectomy, a 45-year-old woman has perioral tingling and carpopedal spasm. Chvostek sign is positive. Corrected calcium is 1.72 mmol/L, and ECG shows a prolonged QT interval. What is the immediate treatment?', '["Oral calcium carbonate only", "IV magnesium only", "Oral vitamin D (colecalciferol) only", "IV calcium chloride rapid bolus via a peripheral vein", "IV calcium gluconate 10% (10 to 20 mL) slowly, with cardiac monitoring"]', 0, 4, '## Acute hypocalcaemia

```flow
Post-thyroidectomy (parathyroid damage/devascularisation),
 hungry bone, low Mg, pancreatitis
 -> tingling, tetany, Chvostek, Trousseau, seizures, long QT, laryngospasm
 -> SYMPTOMATIC or Ca under 1.9 mmol/L
    -> IV CALCIUM GLUCONATE 10% 10 to 20 mL over 10 min (ECG monitoring)
    -> then calcium gluconate infusion
 -> check and correct MAGNESIUM
 -> long term: oral calcium + ALFACALCIDOL/calcitriol (active vitamin D,
    because no PTH to activate colecalciferol)
```

> Key point: symptomatic hypocalcaemia with long QT needs slow IV calcium gluconate under ECG monitoring.', '{"0": "Oral calcium is too slow for tetany and a prolonged QT.\n\n**Would be correct if** she had mild asymptomatic hypocalcaemia (e.g. 2.0 mmol/L).", "1": "Magnesium should be checked and replaced if low, but calcium is the urgent treatment.\n\n**Would be correct if** her calcium failed to rise because of hypomagnesaemia.", "2": "Colecalciferol needs PTH-dependent renal activation and works slowly; alfacalcidol is needed after parathyroid loss.\n\n**Would be correct if** she had chronic mild vitamin D deficiency with normal parathyroids.", "3": "Calcium chloride is irritant and causes tissue necrosis if given peripherally; it is used in cardiac arrest via a central line.\n\n**Would be correct if** she were in cardiac arrest from hyperkalaemia, given through a central line."}'),
  ('MED-0339', 'Medicine', 'Endocrinology and diabetes', 'Klinefelter syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old tall man is investigated for infertility. He has small firm testes, gynaecomastia and sparse body hair. Semen analysis shows azoospermia. FSH and LH are high and testosterone is low. What is the most likely karyotype?', '["45,X", "46,XY with Y microdeletion", "47,XXY", "47,XYY", "46,XX"]', 2, 2, '## Male hypogonadism

| Type | LH/FSH | Testosterone | Examples |
|---|---|---|---|
| PRIMARY (testicular) | HIGH | Low | KLINEFELTER, mumps orchitis, chemo/radiotherapy |
| SECONDARY (hypothalamic/pituitary) | LOW/normal | Low | Kallmann, pituitary tumour, high prolactin |

```flow
Klinefelter 47,XXY (commonest chromosomal cause of male hypogonadism)
 -> tall, long legs, small FIRM testes, gynaecomastia, azoospermia
 -> high FSH/LH, low testosterone
 -> risks: breast cancer, osteoporosis, type 2 diabetes, learning issues
 -> testosterone replacement; fertility by micro-TESE + ICSI
```

> Key point: small firm testes, azoospermia and high gonadotrophins in a tall man = Klinefelter (47,XXY).', '{"0": "45,X is Turner syndrome in phenotypic females.\n\n**Would be correct if** a short girl had primary amenorrhoea, webbed neck and coarctation.", "1": "Y microdeletions cause azoospermia but without gynaecomastia or the tall eunuchoid build, and testosterone is usually normal.\n\n**Would be correct if** an otherwise normally virilised man had azoospermia with normal testosterone.", "3": "47,XYY men are tall but usually fertile with normal testes and hormones.\n\n**Would be correct if** a tall man with acne and normal fertility had an incidental karyotype.", "4": "46,XX males are shorter than average (SRY translocation) and rarer.\n\n**Would be correct if** he were of short stature with small testes and an SRY gene on an X chromosome."}'),
  ('MED-0340', 'Medicine', 'Endocrinology and diabetes', 'Kallmann syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 17-year-old boy has not entered puberty. He has small testes and a micropenis, and he cannot smell coffee or perfume. LH, FSH and testosterone are all low. MRI of the pituitary is normal. What is the cause?', '["Primary testicular failure", "Prolactinoma", "Androgen insensitivity", "Failure of GnRH neurons to migrate from the olfactory placode to the hypothalamus", "Constitutional delay of growth and puberty only"]', 3, 3, '## Kallmann syndrome

```flow
KAL1 (ANOS1) and other genes
 -> GnRH neurons arise in the OLFACTORY placode and migrate with olfactory axons
 -> migration fails -> no GnRH + absent olfactory bulbs
 -> HYPOGONADOTROPHIC HYPOGONADISM (low LH/FSH, low testosterone)
 -> ANOSMIA, delayed puberty, cleft lip/palate, renal agenesis
 -> testosterone for puberty; pulsatile GnRH or hCG/FSH for fertility
```

> Key point: delayed puberty with anosmia and low gonadotrophins = Kallmann syndrome.', '{"0": "Primary testicular failure has HIGH LH and FSH.\n\n**Would be correct if** he had small testes with high FSH and LH after mumps orchitis or with Klinefelter.", "1": "The pituitary MRI is normal, and prolactinomas do not cause anosmia.\n\n**Would be correct if** he had headaches, galactorrhoea, high prolactin and a pituitary mass.", "2": "Androgen insensitivity gives a female phenotype in 46,XY with HIGH testosterone and LH.\n\n**Would be correct if** a phenotypic girl had primary amenorrhoea, absent uterus and testes in the groin.", "4": "Constitutional delay is common but does not cause anosmia or micropenis.\n\n**Would be correct if** he had a family history of late bloomers, a delayed bone age and normal smell."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0321' AND 'MED-0340';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 340) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 340);
