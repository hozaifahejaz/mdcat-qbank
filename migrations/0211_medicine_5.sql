-- PGET Paper II and FCPS Part 1: Medicine, Endocrinology and diabetes, 20 questions (MED-0081 to MED-0100).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0081', 'Medicine', 'Endocrinology and diabetes', 'Diabetic ketoacidosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 19-year-old woman with type 1 diabetes has vomiting and abdominal pain. Glucose is 28 mmol/L, blood ketones 5.2 mmol/L, pH 7.08, bicarbonate 8 mmol/L and potassium 4.1 mmol/L. She weighs 60 kg. After the first litre of 0.9% saline, which insulin regimen should be started?', '["A 20-unit IV bolus of insulin followed by subcutaneous rapid-acting insulin", "Variable-rate (sliding scale) IV insulin adjusted to the hourly glucose", "Withhold insulin until the potassium is above 5.5 mmol/L", "Fixed-rate IV insulin at 0.5 units/kg/hour to clear ketones faster", "Fixed-rate IV insulin at 0.1 units/kg/hour (6 units/hour), continuing her long-acting basal insulin"]', 0, 4, '## DKA: fluids, insulin, potassium

```flow
Diagnosis: ketones 3+ (or urine 2+), glucose over 11 (or known DM),
           pH under 7.3 or HCO3 under 15
   -> FLUIDS: 0.9% saline 1 L over 1 h, then 1 L over 2 h, 2 h, 4 h ...
   -> FIXED-RATE IV INSULIN 0.1 unit/kg/h (no bolus)
      + CONTINUE long-acting basal insulin (prevents rebound)
   -> POTASSIUM in fluids:
        K over 5.5: none | 3.5 to 5.5: 40 mmol/L | under 3.5: senior review
   -> glucose falls under 14: add 10% glucose, keep insulin going
      (insulin is for KETONES, not glucose)
   -> targets: ketones fall 0.5/h, HCO3 rises 3/h, glucose falls 3/h
   -> resolved: pH over 7.3 + ketones under 0.6 -> subcutaneous insulin
      with a meal, stop IV 30 to 60 min later
```

| Danger | Prevention |
|---|---|
| Hypokalaemia | Add K+ to fluids from the second bag |
| Cerebral oedema (young) | Avoid over-rapid fluids/osmolality falls |
| Hypoglycaemia | Add 10% glucose under 14 mmol/L |

> Key point: DKA is treated with fluids, a fixed-rate insulin infusion of 0.1 units/kg/hour with basal insulin continued, and careful potassium replacement.', '{"0": "Boluses are not needed with an adequate fixed-rate infusion, and subcutaneous absorption is unreliable in a dehydrated, acidotic patient.\n\n**Would be correct if** an adult with MILD, uncomplicated DKA were managed under ADA guidance, which accepts hourly subcutaneous rapid-acting insulin instead of an infusion (an optional IV bolus is allowed there too).", "1": "A sliding scale chases glucose; once glucose falls the rate drops and ketones keep rising.\n\n**Would be correct if** the patient were an ill, non-eating diabetic WITHOUT ketoacidosis, such as perioperatively, where a variable-rate infusion is standard.", "2": "Insulin is withheld only when potassium is BELOW 3.5, because insulin drives potassium into cells. A level of 4.1 is safe to start.\n\n**Would be correct if** her potassium were 3.0 mmol/L, when potassium must be replaced first before insulin is started.", "3": "Higher rates do not clear ketones faster and greatly raise the risk of hypoglycaemia and hypokalaemia.\n\n**Would be correct if** after several hours ketones were not falling at 0.5 mmol/L/h despite correct fluids and checks, when the rate is increased by 1 unit/hour steps."}'),
  ('MED-0082', 'Medicine', 'Endocrinology and diabetes', 'Hyperosmolar hyperglycaemic state', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 78-year-old woman with type 2 diabetes is drowsy after a week of a chest infection. Glucose is 52 mmol/L, sodium 150 mmol/L, urea 22 mmol/L, ketones 0.8 mmol/L and pH 7.36. Calculated serum osmolality is 362 mOsm/kg. What is the first step in management?', '["Fixed-rate IV insulin at 0.1 units/kg/hour started immediately", "IV 0.45% saline 2 litres over 1 hour to correct the hypernatraemia", "IV sodium bicarbonate", "IV 0.9% saline, aiming for a gradual fall in osmolality", "Subcutaneous metformin and gliclazide"]', 3, 3, '## HHS versus DKA

| | HHS | DKA |
|---|---|---|
| Who | Older, type 2 | Younger, type 1 |
| Onset | Days | Hours |
| Glucose | Usually over 30 | Over 11 |
| Ketones/pH | Under 3, pH over 7.3 | Over 3, pH under 7.3 |
| Osmolality | Over 320 | Variable |
| Fluid deficit | 100 to 220 mL/kg | Around 100 mL/kg |
| Main risk | Thrombosis, osmotic shifts | Cerebral oedema, hypokalaemia |

```flow
HHS
   -> 0.9% SALINE first (glucose often falls with fluid alone)
   -> aim: osmolality falls 3 to 8 mOsm/kg/h, glucose under 5 mmol/L/h
   -> INSULIN only once glucose stops falling with fluids
      (or ketones over 1): low dose 0.05 units/kg/h
   -> sodium may RISE at first as glucose falls: acceptable if
      osmolality is falling
   -> LMWH prophylaxis; check feet; find trigger (infection, MI)
```

> Key point: HHS is treated first with 0.9% saline; insulin is added at a low dose only when fluids stop lowering the glucose, because rapid osmolar shifts are dangerous.', '{"0": "Early insulin moves glucose and water into cells, causing a sudden fall in osmolality and circulatory collapse in a severely dehydrated patient.\n\n**Would be correct if** she had significant ketonaemia (over 3 mmol/L) with acidosis, i.e. a mixed DKA/HHS picture.", "1": "Hypotonic fluid can drop osmolality too quickly, risking cerebral oedema and central pontine myelinolysis.\n\n**Would be correct if** osmolality had stopped falling despite adequate 0.9% saline and positive fluid balance, when 0.45% saline is then considered.", "2": "Her pH is 7.36; there is no significant acidosis.\n\n**Would be correct if** this were severe metabolic acidosis with pH under 6.9 in DKA, where a few guidelines (ADA) allow bicarbonate.", "4": "Oral agents cannot treat a drowsy, dehydrated patient, and metformin is not given subcutaneously.\n\n**Would be correct if** after full recovery she were eating and drinking, when her usual oral agents can be restarted (metformin once renal function is stable)."}'),
  ('MED-0083', 'Medicine', 'Endocrinology and diabetes', 'Sulfonylurea hypoglycaemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 74-year-old man with type 2 diabetes and eGFR 30 is found confused and sweaty. Capillary glucose is 1.9 mmol/L. He takes glibenclamide. He improves after IV glucose but becomes confused again 3 hours later with glucose 2.4 mmol/L. What is the best plan?', '["Discharge once he eats a meal", "Give glucagon IM and discharge", "Switch glibenclamide to gliclazide and discharge", "Admit for a 10% glucose infusion with frequent monitoring, consider octreotide, and stop glibenclamide", "Give hydrocortisone 100 mg IV"]', 3, 3, '## Hypoglycaemia from sulfonylureas

```flow
Sulfonylurea closes K-ATP channels -> insulin release regardless of glucose
   + long half-life (glibenclamide) + renal impairment + elderly
   -> PROLONGED, RECURRENT hypoglycaemia (24 to 72 h)
   => treat: oral glucose if able; else IV 10% glucose 150 to 200 mL
   => ADMIT, glucose infusion + 1 to 2 hourly checks
   => refractory: OCTREOTIDE (blocks further insulin release)
   => stop and review the drug
```

| Agent | Hypoglycaemia risk |
|---|---|
| Glibenclamide | Highest (long-acting, renal metabolites) |
| Gliclazide | Lower |
| Metformin, SGLT2i, DPP-4i, GLP-1 RA | Very low alone |

Glucagon works poorly here: it also stimulates insulin release in sulfonylurea toxicity and depends on liver glycogen.

> Key point: sulfonylurea hypoglycaemia recurs for many hours; admit for glucose infusion, consider octreotide and stop the drug.', '{"0": "The effect of glibenclamide lasts 24 hours or more, especially in CKD; he has already relapsed once.\n\n**Would be correct if** a patient on insulin alone had a single hypoglycaemic episode with a clear cause (missed meal), recovered fully and could eat, with someone at home.", "1": "Glucagon is short-acting and may provoke further insulin release; it does not prevent recurrence.\n\n**Would be correct if** a type 1 diabetic on insulin was found unconscious at home by a relative, as first aid before paramedics arrive.", "2": "He needs admission now; changing drugs is done later and a safer non-sulfonylurea option is preferable in an elderly man with CKD.\n\n**Would be correct if** after admission and recovery the team decided to keep a sulfonylurea at all; gliclazide is preferred over glibenclamide in the elderly.", "4": "Hydrocortisone treats hypoglycaemia from adrenal insufficiency, not drug-induced insulin excess.\n\n**Would be correct if** he had Addisonian crisis with hypotension, hyponatraemia and hyperkalaemia along with low glucose."}'),
  ('MED-0084', 'Medicine', 'Endocrinology and diabetes', 'Type 2 diabetes drug choice', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 60-year-old man with type 2 diabetes and heart failure with reduced ejection fraction (EF 32%) has an HbA1c of 8.1% on metformin 1 g twice daily. eGFR is 62. Which is the best drug to add?', '["Pioglitazone", "Empagliflozin", "Saxagliptin", "Glimepiride", "Insulin glargine"]', 1, 1, '## Second-line choice in type 2 diabetes is driven by comorbidity

| Comorbidity | Preferred add-on | Evidence |
|---|---|---|
| Heart failure | SGLT2 inhibitor | EMPEROR-Reduced, DAPA-HF: fewer HF admissions and deaths |
| CKD | SGLT2 inhibitor | CREDENCE, DAPA-CKD |
| Atherosclerotic CVD | GLP-1 RA or SGLT2i | LEADER, SUSTAIN-6, EMPA-REG |
| Obesity | GLP-1 RA, tirzepatide | Weight loss |
| Cost-limited, no comorbidity | Sulfonylurea, DPP-4i, pioglitazone | |

| Avoid in heart failure | Why |
|---|---|
| Pioglitazone | Fluid retention |
| Saxagliptin | More HF admissions (SAVOR-TIMI) |

> Key point: in type 2 diabetes with heart failure, add an SGLT2 inhibitor; it lowers HF admissions and death regardless of glucose.', '{"0": "Thiazolidinediones cause sodium and water retention and are contraindicated in heart failure.\n\n**Would be correct if** he had no heart failure, had insulin resistance with fatty liver (MASH) and needed a cheap add-on with low hypoglycaemia risk.", "2": "Saxagliptin increased hospital admission for heart failure.\n\n**Would be correct if** he had no heart failure and was frail and elderly, needing a well-tolerated add-on with little hypoglycaemia; sitagliptin or linagliptin are the usual DPP-4 choices.", "3": "Sulfonylureas lower glucose but offer no heart failure benefit and cause hypoglycaemia and weight gain.\n\n**Would be correct if** cost were the main constraint in a patient without heart failure or CKD and with symptomatic hyperglycaemia.", "4": "Insulin is effective but causes weight gain and hypoglycaemia and gives no heart failure benefit; it is not the first add-on at HbA1c 8.1%.\n\n**Would be correct if** he had symptomatic hyperglycaemia with weight loss or HbA1c over 10%, or ketosis, suggesting insulin deficiency."}'),
  ('MED-0085', 'Medicine', 'Endocrinology and diabetes', 'Diagnosis of diabetes', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old asymptomatic overweight woman has a routine HbA1c of 6.7% (50 mmol/mol). She is not pregnant and has no anaemia or haemoglobinopathy. What should be done next to confirm the diagnosis of diabetes?', '["Diagnose diabetes now based on the single result", "Repeat the HbA1c (or another diagnostic test) on a separate day", "Perform a 75 g oral glucose tolerance test as the only valid test", "Check C-peptide and GAD antibodies", "Reassure: HbA1c under 7% is normal"]', 1, 1, '## Diagnosing diabetes (WHO/ADA)

| Test | Diabetes | Prediabetes |
|---|---|---|
| HbA1c | 6.5% (48 mmol/mol) or more | 5.7 to 6.4% (ADA) / 6.0 to 6.4% (WHO/NICE) |
| Fasting glucose | 7.0 mmol/L or more | 5.6 (ADA) / 6.1 (WHO) to 6.9 |
| 2-h OGTT | 11.1 or more | 7.8 to 11.0 |
| Random glucose | 11.1 or more WITH symptoms | |

```flow
ASYMPTOMATIC + one abnormal result
   -> repeat (same or different test) on another day
SYMPTOMATIC (thirst, polyuria, weight loss) + one abnormal result
   -> diagnosis made
HbA1c unreliable: pregnancy, haemoglobinopathy, haemolysis, recent
   transfusion, iron deficiency, CKD, children, suspected type 1
```

> Key point: in an asymptomatic person one diabetic-range result must be confirmed with a second test on another day.', '{"0": "A single result is enough only when the person has typical symptoms.\n\n**Would be correct if** she had thirst, polyuria and weight loss with this HbA1c or a random glucose of 11.1 or more.", "2": "HbA1c is valid in this woman; OGTT is not obligatory.\n\n**Would be correct if** she were pregnant (gestational diabetes screening at 24 to 28 weeks) or had a condition making HbA1c unreliable.", "3": "Antibodies and C-peptide help classify the type of diabetes, not confirm diabetes itself.\n\n**Would be correct if** a lean young adult had diabetes with weight loss or ketosis and type 1 or LADA was suspected.", "4": "The diagnostic threshold is 6.5%; 6.7% is in the diabetic range, not normal.\n\n**Would be correct if** the question were about a treatment TARGET in a known diabetic, where an HbA1c around 7% is often acceptable."}'),
  ('MED-0086', 'Medicine', 'Endocrinology and diabetes', 'Graves disease in pregnancy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 27-year-old woman is 8 weeks pregnant. She has palpitations, weight loss, a diffuse goitre with a bruit and proptosis. Free T4 is high, TSH is suppressed and TSH-receptor antibodies are positive. Which treatment is most appropriate now?', '["Carbimazole", "Radioactive iodine", "Propylthiouracil at the lowest effective dose", "Total thyroidectomy this week", "No treatment until after delivery"]', 2, 2, '## Hyperthyroidism in pregnancy

| | Propylthiouracil | Carbimazole / methimazole |
|---|---|---|
| First trimester | PREFERRED | Avoid: embryopathy (aplasia cutis, choanal/oesophageal atresia) |
| Second/third trimester | Switch away | Preferred (PTU liver toxicity) |
| Major risk | Severe hepatotoxicity | Agranulocytosis (both) |

```flow
Graves in pregnancy
   -> 1st trimester: PTU, lowest dose, keep FT4 at upper-normal
      (both drugs cross the placenta: over-treatment -> fetal hypothyroidism)
   -> 2nd trimester: switch to carbimazole
   -> TRAb high in late pregnancy -> monitor fetus for thyrotoxicosis
   NEVER radioiodine (destroys fetal thyroid after 10 to 12 weeks)
   Surgery: 2nd trimester only if drugs fail or are not tolerated
```

Warn every patient: sore throat or fever -> stop the drug and check a full blood count (agranulocytosis).

> Key point: in the first trimester Graves disease is treated with propylthiouracil; switch to carbimazole from the second trimester.', '{"0": "Carbimazole in the first trimester carries a risk of embryopathy.\n\n**Would be correct if** she were not pregnant, or were in the second or third trimester.", "1": "Radioiodine is absolutely contraindicated in pregnancy and breastfeeding.\n\n**Would be correct if** a non-pregnant woman with relapsed Graves after a course of antithyroid drugs chose definitive treatment, avoiding pregnancy for 6 months.", "3": "Surgery is avoided in the first trimester and used only when drugs fail.\n\n**Would be correct if** she were in the second trimester with a large goitre and a serious reaction to both antithyroid drugs.", "4": "Untreated thyrotoxicosis raises the risk of miscarriage, pre-eclampsia, preterm birth and thyroid storm.\n\n**Would be correct if** this were gestational transient thyrotoxicosis from hCG (hyperemesis, no goitre, TRAb negative), which settles by 16 to 20 weeks."}'),
  ('MED-0087', 'Medicine', 'Endocrinology and diabetes', 'Thyroid storm', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old woman with poorly controlled Graves disease has an emergency appendicectomy. Twelve hours later she has temperature 40.1 °C, heart rate 160 in atrial fibrillation, agitation and diarrhoea. Which sequence of drug treatment is correct?', '["Lugol''s iodine first, then PTU an hour later", "Propranolol and PTU first, then Lugol''s iodine at least one hour after the PTU, plus hydrocortisone", "Aspirin to reduce the fever, then carbimazole", "Radioactive iodine as soon as she is stable", "Levothyroxine to stop the thyroid gland producing hormone"]', 1, 1, '## Thyroid storm: block each step

```flow
Trigger: surgery, infection, iodine load, stopping drugs, childbirth
   -> fever, tachyarrhythmia, heart failure, agitation/delirium, GI upset
   => supportive: ICU, cooling, fluids, PARACETAMOL (not aspirin)
   => BETA-BLOCKER: propranolol (also blocks T4 -> T3 conversion)
   => THIONAMIDE: PTU (blocks synthesis + T4 -> T3) or carbimazole
   => then, 1 hour AFTER thionamide: IODINE (Lugol''s / potassium iodide)
      blocks hormone RELEASE (Wolff-Chaikoff)
      (given first, iodine would fuel MORE hormone synthesis)
   => HYDROCORTISONE: blocks conversion + treats relative adrenal insufficiency
   => treat the trigger; cholestyramine reduces enterohepatic recycling
```

Burch-Wartofsky score of 45 or more suggests storm.

> Key point: in thyroid storm give a beta-blocker and thionamide first, iodine at least an hour after the thionamide, plus steroids; use paracetamol, not aspirin, for fever.', '{"0": "Iodine before a thionamide provides substrate for new hormone synthesis and can worsen the storm.\n\n**Would be correct if** she were being prepared for elective thyroidectomy while already euthyroid on carbimazole, when Lugol''s iodine is given for 10 days before surgery to reduce gland vascularity.", "2": "Aspirin displaces T4 from thyroxine-binding globulin, increasing free hormone.\n\n**Would be correct if** the fever were from an unrelated condition with no thyroid disease, such as rheumatic fever where high-dose aspirin was historically used.", "3": "Radioiodine takes weeks to act and causes radiation thyroiditis that can release more hormone; it is not for storm.\n\n**Would be correct if** after full recovery and euthyroidism she chose definitive treatment for relapsing Graves disease.", "4": "Levothyroxine adds more thyroid hormone and would worsen the storm.\n\n**Would be correct if** she had myxoedema coma, the opposite emergency, where IV levothyroxine/liothyronine is given with hydrocortisone."}'),
  ('MED-0088', 'Medicine', 'Endocrinology and diabetes', 'Subacute (de Quervain) thyroiditis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 38-year-old woman has a painful, tender neck and palpitations two weeks after a flu-like illness. ESR is 85 mm/h, free T4 is high and TSH suppressed. Technetium uptake scan shows very low uptake. TSH-receptor antibodies are negative. What is the most appropriate treatment?', '["NSAIDs (or prednisolone if severe) and a beta-blocker for symptoms", "Carbimazole", "Radioactive iodine", "Thyroidectomy", "Intravenous antibiotics"]', 0, 0, '## Thyrotoxicosis with LOW uptake: thyroiditis

| Cause | Uptake | Pain | Clue |
|---|---|---|---|
| Graves | HIGH, diffuse | No | TRAb, eye signs |
| Toxic nodule/MNG | High, focal | No | Hot nodule(s) |
| SUBACUTE (de Quervain) | LOW | YES, tender | After viral illness, high ESR |
| Silent/postpartum | Low | No | Within 1 year of delivery, TPO Ab |
| Amiodarone, iodine | Low (type 2) | No | Drug history |
| Factitious T4 | Low | No | LOW thyroglobulin |

```flow
Viral -> granulomatous inflammation -> follicles break
   -> PRE-FORMED hormone leaks out (NOT increased synthesis)
   -> thyrotoxic phase (weeks) -> hypothyroid phase -> recovery (90%)
   => NSAIDs; prednisolone if severe pain
   => beta-blocker for palpitations
   => antithyroid drugs USELESS (no new synthesis)
```

> Key point: a painful thyroid with high ESR and low uptake after a viral illness is subacute thyroiditis; treat with NSAIDs or steroids and a beta-blocker, not antithyroid drugs.', '{"1": "Carbimazole blocks new synthesis; here hormone is leaking from damaged follicles, so it does not help.\n\n**Would be correct if** this were Graves disease with high uptake and positive TRAb.", "2": "The gland is not taking up iodine (low uptake), and the condition is self-limiting.\n\n**Would be correct if** she had a toxic multinodular goitre or toxic adenoma with high focal uptake.", "3": "Surgery is not needed for a self-limiting condition.\n\n**Would be correct if** she had a large toxic multinodular goitre causing tracheal compression, or a suspicious nodule.", "4": "Antibiotics treat acute suppurative thyroiditis, which is rare and presents with fever, a fluctuant mass and normal thyroid function.\n\n**Would be correct if** a child with a pyriform sinus fistula had fever, a red fluctuant thyroid mass and leucocytosis."}'),
  ('MED-0089', 'Medicine', 'Endocrinology and diabetes', 'Thyroid nodule', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old woman has a 2.5 cm painless solitary thyroid nodule. TSH is normal. Ultrasound shows a solid, hypoechoic nodule with microcalcifications and irregular margins. What is the next step?', '["Radioisotope uptake scan", "Total thyroidectomy without cytology", "Repeat ultrasound in 2 years", "Ultrasound-guided fine-needle aspiration cytology", "Start levothyroxine suppression therapy"]', 3, 3, '## Thyroid nodule work-up

```flow
Thyroid nodule
   -> TSH
      LOW -> uptake scan: hot nodule = rarely malignant -> treat hyperthyroidism
      NORMAL/HIGH -> ULTRASOUND
         suspicious (solid, hypoechoic, microcalcification,
         irregular margin, taller than wide) or size thresholds (BTA U3-U5,
         TI-RADS) -> FNA cytology
   -> FNA reported by Bethesda (I to VI) / Thy 1 to 5
      Bethesda VI (malignant) -> surgery
      Bethesda III/IV (indeterminate) -> molecular tests or diagnostic lobectomy
```

| Cancer | Clue |
|---|---|
| Papillary (80%) | Microcalcifications (psammoma), orphan Annie nuclei, lymph nodes; excellent prognosis |
| Follicular | Capsular/vascular invasion; cannot be diagnosed on FNA; haematogenous spread |
| Medullary | Calcitonin, MEN2, RET |
| Anaplastic | Elderly, rapidly growing |

> Key point: with a normal TSH and a suspicious ultrasound, the next step for a thyroid nodule is ultrasound-guided FNA.', '{"0": "Uptake scans are used when TSH is LOW, to look for a hot nodule.\n\n**Would be correct if** her TSH were suppressed, raising the possibility of an autonomously functioning nodule.", "1": "Surgery without cytology risks unnecessary or inadequate operations; FNA guides the extent of surgery.\n\n**Would be correct if** the nodule were causing compressive symptoms, or FNA had already shown Bethesda VI papillary carcinoma.", "2": "Suspicious features need tissue diagnosis now; delay could miss a cancer.\n\n**Would be correct if** the nodule were purely cystic or spongiform (benign ultrasound features), or a benign FNA had been obtained.", "4": "TSH suppression for benign nodules is no longer recommended and causes AF and bone loss.\n\n**Would be correct if** she had already had a thyroidectomy for high-risk differentiated thyroid cancer, where TSH suppression lowers recurrence."}'),
  ('MED-0090', 'Medicine', 'Endocrinology and diabetes', 'Myxoedema coma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'An 80-year-old woman is brought in drowsy in winter. Temperature is 33.5 °C, pulse 44, sodium 122 mmol/L, glucose 3.4 mmol/L and PaCO2 is raised. She has dry skin, periorbital puffiness and slow-relaxing reflexes. TSH is 85 mU/L and free T4 very low. Which treatment is given FIRST alongside supportive care?', '["Oral levothyroxine 25 micrograms daily alone", "Active rapid external rewarming with a hot-air blanket to normal temperature in 1 hour", "Hypertonic saline to correct sodium to 135 mmol/L within 12 hours", "Thyroid hormone alone, adding hydrocortisone only if hypotension persists after 24 hours", "Intravenous hydrocortisone, together with intravenous thyroid hormone"]', 0, 4, '## Myxoedema coma

```flow
Long-standing hypothyroidism + trigger (cold, infection, sedatives, MI)
   -> hypothermia, bradycardia, hypoventilation (high CO2),
      hyponatraemia, hypoglycaemia, reduced consciousness
   => ICU, ventilation if needed, PASSIVE rewarming (blankets)
   => HYDROCORTISONE 100 mg IV FIRST/TOGETHER
      (coexisting adrenal insufficiency; thyroid hormone raises
       cortisol clearance -> precipitates adrenal crisis)
   => IV LEVOTHYROXINE (200 to 400 microgram load) +/- liothyronine
      lower doses if elderly or ischaemic heart disease
   => treat trigger; glucose; cautious sodium correction
```

> Key point: myxoedema coma needs IV hydrocortisone with IV thyroid hormone, passive rewarming and support; giving thyroid hormone without steroid cover can precipitate adrenal crisis.', '{"0": "Oral absorption is unreliable in myxoedema coma (gut oedema, ileus), and a small oral dose is far too slow.\n\n**Would be correct if** she had ordinary symptomatic hypothyroidism as an elderly outpatient, where levothyroxine is started at 25 micrograms and titrated.", "1": "Active rapid rewarming causes peripheral vasodilatation and collapse in myxoedema coma; passive rewarming is used.\n\n**Would be correct if** this were accidental hypothermia in a young person after cold-water immersion with no hypothyroidism and a stable circulation.", "2": "Her hyponatraemia is chronic; rapid correction risks osmotic demyelination.\n\n**Would be correct if** she were seizing from acute severe hyponatraemia, when 150 mL boluses of 3% saline raise sodium by only 4 to 6 mmol/L.", "3": "Delaying hydrocortisone risks adrenal crisis because thyroid hormone increases cortisol metabolism.\n\n**Would be correct if** adrenal insufficiency had been confidently excluded by a normal random cortisol before treatment, though most guidelines still give empirical cover."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0091', 'Medicine', 'Endocrinology and diabetes', 'Adrenal crisis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman with known Addison disease has had vomiting and diarrhoea for two days and could not keep her tablets down. She is confused, blood pressure 74/40 mmHg, sodium 124 mmol/L, potassium 6.1 mmol/L and glucose 3.1 mmol/L. What is the immediate treatment?', '["Fludrocortisone 100 micrograms orally", "Dexamethasone after a short Synacthen test is completed", "Hydrocortisone 100 mg IV or IM, then IV 0.9% saline and glucose", "IV calcium gluconate and insulin-glucose as the first priority", "Oral hydrocortisone at double her usual dose"]', 2, 2, '## Adrenal crisis

```flow
Known adrenal insufficiency + vomiting/infection/surgery
 OR unexplained shock with low Na, high K, low glucose
   => HYDROCORTISONE 100 mg IV/IM IMMEDIATELY (do not wait for tests;
      take a cortisol sample first if possible)
   => 0.9% saline 1 L over 1 hour, then guided by response
   => glucose (10% dextrose) for hypoglycaemia
   => hydrocortisone 50 mg 6-hourly or 200 mg/24 h infusion
   => at 100 mg/day+ hydrocortisone gives enough mineralocorticoid effect:
      fludrocortisone not needed acutely
   => find trigger; sick day rules + IM emergency kit on discharge
```

| Sick day rules | |
|---|---|
| Fever/illness | Double the hydrocortisone dose |
| Vomiting, cannot take tablets | IM hydrocortisone 100 mg and go to hospital |

> Key point: suspected adrenal crisis is treated immediately with 100 mg hydrocortisone plus saline; never delay steroids for tests.', '{"0": "Fludrocortisone is oral, slow, and adds nothing acute when high-dose hydrocortisone is given.\n\n**Would be correct if** she were stable on long-term replacement with postural hypotension and a raised renin, showing under-replacement of mineralocorticoid.", "1": "Waiting for a Synacthen test delays life-saving treatment in a shocked patient with a known diagnosis.\n\n**Would be correct if** a stable patient had suspected but UNPROVEN adrenal insufficiency; dexamethasone does not interfere with the cortisol assay, so it can cover a patient while a Synacthen test is done.", "3": "Her potassium of 6.1 with no stated ECG change will correct with hydrocortisone and fluids; the shock is the priority.\n\n**Would be correct if** she had hyperkalaemia of 7.5 with a broad QRS, when calcium protects the heart alongside hydrocortisone.", "4": "She is vomiting and shocked; oral absorption is unreliable and too slow.\n\n**Would be correct if** she had a fever with a cold but was eating and drinking normally (sick day rule 1)."}'),
  ('MED-0092', 'Medicine', 'Endocrinology and diabetes', 'Cushing syndrome work-up', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old woman has central obesity, purple striae, proximal myopathy, easy bruising and new hypertension. She takes no steroid medicines. What is the best first-line screening test?', '["Random morning serum cortisol", "MRI of the pituitary", "Plasma ACTH", "High-dose (8 mg) dexamethasone suppression test", "Overnight 1 mg dexamethasone suppression test"]', 0, 4, '## Cushing syndrome: confirm, then localise

```flow
Exclude exogenous steroids (commonest cause)
1. CONFIRM hypercortisolism (any 1 to 2):
   - overnight 1 mg dexamethasone suppression: 9 am cortisol over 50 nmol/L
   - 24-h urinary free cortisol
   - late-night salivary cortisol (loss of diurnal rhythm)
2. ACTH:
   LOW  -> ADRENAL (adenoma, carcinoma) -> CT adrenals
   HIGH -> pituitary (Cushing DISEASE, 70%) or ectopic (small-cell lung, carcinoid)
          -> high-dose dex suppression / CRH test, pituitary MRI,
             INFERIOR PETROSAL SINUS SAMPLING if equivocal
```

| Pseudo-Cushing (false positives) | |
|---|---|
| Alcohol, depression, obesity, pregnancy | |
| Oral oestrogen (raises CBG -> false high cortisol) | |

> Key point: first confirm cortisol excess with an overnight dexamethasone suppression test (or urinary/salivary cortisol), then measure ACTH to localise.', '{"0": "A random cortisol varies with time and stress and cannot confirm or exclude Cushing syndrome.\n\n**Would be correct if** the question were about ADRENAL INSUFFICIENCY, where a very low 9 am cortisol is suggestive and a high one effectively excludes it.", "1": "Imaging before biochemical confirmation finds incidental pituitary adenomas in about 10% of normal people.\n\n**Would be correct if** hypercortisolism had been confirmed and ACTH was high and suppressed with high-dose dexamethasone, pointing to Cushing disease.", "2": "ACTH is the second step, used to localise once cortisol excess is proven.\n\n**Would be correct if** her 1 mg overnight suppression test had already failed and 24-h urinary cortisol was high.", "3": "High-dose suppression helps separate pituitary from ectopic ACTH, after confirmation and an ACTH level.\n\n**Would be correct if** ACTH-dependent Cushing syndrome had been established and the source was unclear."}'),
  ('MED-0093', 'Medicine', 'Endocrinology and diabetes', 'Primary hyperaldosteronism', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 42-year-old man has blood pressure 168/102 mmHg despite amlodipine, ramipril and indapamide. Potassium is 3.1 mmol/L off diuretics, sodium 144 mmol/L. What is the most appropriate screening test?', '["24-hour urinary metanephrines", "Renal artery Doppler ultrasound", "Plasma aldosterone-to-renin ratio", "Overnight dexamethasone suppression test", "Adrenal vein sampling"]', 2, 2, '## Primary hyperaldosteronism (Conn)

```flow
Resistant hypertension, hypokalaemia, adrenal incidentaloma,
young-onset HTN, or HTN + AF/sleep apnoea
   -> SCREEN: aldosterone-to-renin ratio (ARR)
      (correct K+ first; stop MRAs/diuretics if possible;
       ACEi/ARB raise renin -> false negatives; beta-blockers -> false positives)
   -> CONFIRM: saline infusion or captopril/fludrocortisone suppression
   -> CT adrenals
   -> ADRENAL VEIN SAMPLING to lateralise before surgery
      unilateral adenoma -> laparoscopic adrenalectomy
      bilateral hyperplasia (commonest) -> SPIRONOLACTONE / eplerenone
```

| | Primary hyperaldosteronism | Secondary (renal artery stenosis) |
|---|---|---|
| Aldosterone | High | High |
| Renin | SUPPRESSED | HIGH |

> Key point: resistant hypertension with hypokalaemia should be screened for primary hyperaldosteronism with the aldosterone-to-renin ratio.', '{"0": "Metanephrines screen for phaeochromocytoma, which causes paroxysmal symptoms and does not cause hypokalaemia typically.\n\n**Would be correct if** he had episodes of headache, sweating and palpitations with labile hypertension.", "1": "Renal artery stenosis causes high renin and is suggested by flash pulmonary oedema, vascular disease or a creatinine rise on ACEi.\n\n**Would be correct if** he were an older arteriopath whose creatinine rose sharply after starting ramipril.", "3": "This screens for Cushing syndrome, which would show striae, myopathy and central obesity.\n\n**Would be correct if** he also had purple striae, proximal myopathy and easy bruising.", "4": "AVS is a later step, after biochemical confirmation and CT, to decide whether surgery will cure it.\n\n**Would be correct if** primary hyperaldosteronism had been confirmed and he wanted surgery, with a CT showing an adrenal nodule."}'),
  ('MED-0094', 'Medicine', 'Endocrinology and diabetes', 'Phaeochromocytoma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old woman has episodic headaches, sweating and palpitations with blood pressure up to 220/120 mmHg during attacks. Plasma free metanephrines are four times the upper limit and CT shows a 4 cm right adrenal mass. Surgery is planned. What preoperative drug treatment is correct?', '["Phenoxybenzamine (alpha-blockade) for 1 to 2 weeks, then a beta-blocker once alpha-blocked", "Propranolol alone", "Propranolol first, then phenoxybenzamine", "No medication; proceed directly to surgery", "Furosemide and fluid restriction to lower blood pressure"]', 0, 0, '## Phaeochromocytoma

```flow
Catecholamine-secreting chromaffin tumour ("rule of 10s" outdated:
up to 40% hereditary: MEN2, VHL, NF1, SDH)
   -> diagnose: plasma free or urinary METANEPHRINES
   -> localise: CT/MRI; MIBG or Ga-DOTATATE PET if needed
   -> PREPARE (10 to 14 days):
      1. ALPHA-blocker first: phenoxybenzamine (or doxazosin)
      2. liberal salt and fluid (re-expand contracted volume)
      3. BETA-blocker only AFTER alpha-blockade, for tachycardia
   -> laparoscopic adrenalectomy
   -> watch for hypotension and hypoglycaemia after removal
```

Why not beta first? Blocking beta-2 vasodilatation leaves alpha-1 vasoconstriction unopposed: hypertensive crisis.

> Key point: phaeochromocytoma is prepared for surgery with alpha-blockade first, volume expansion, and a beta-blocker only afterwards.', '{"1": "Unopposed alpha stimulation after beta-blockade can cause a hypertensive crisis and pulmonary oedema.\n\n**Would be correct if** the question were about rate control in thyrotoxicosis, where propranolol alone is appropriate.", "2": "The order matters: beta before alpha is dangerous.\n\n**Would be correct if** the patient had essential hypertension with angina, where a beta-blocker comes first and an alpha-blocker (doxazosin) can be added later for resistant blood pressure.", "3": "Unprepared surgery risks severe intraoperative hypertensive crises and arrhythmias as the tumour is handled.\n\n**Would be correct if** the adrenal mass were a non-functioning incidentaloma with normal metanephrines, cortisol and aldosterone that met criteria for removal.", "4": "Patients are volume-contracted from chronic vasoconstriction; diuretics worsen this and postoperative hypotension.\n\n**Would be correct if** a patient had hypertensive heart failure with fluid overload from another cause."}'),
  ('MED-0095', 'Medicine', 'Endocrinology and diabetes', 'Prolactinoma', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old woman has amenorrhoea for 8 months and galactorrhoea. Pregnancy test is negative and she takes no medications. Prolactin is 4,800 mU/L (about 225 ng/mL). MRI shows a 7 mm pituitary adenoma. Visual fields are normal. What is the first-line treatment?', '["Transsphenoidal surgery", "Pituitary radiotherapy", "Combined oral contraceptive pill alone", "Cabergoline", "Octreotide"]', 3, 3, '## Hyperprolactinaemia

| Causes | Clue |
|---|---|
| Pregnancy, breastfeeding | Always exclude first |
| Drugs (dopamine antagonists) | Antipsychotics (risperidone), metoclopramide, domperidone |
| Primary hypothyroidism | High TRH stimulates prolactin |
| Stalk compression ("disconnection") | Non-functioning macroadenoma: prolactin usually under 2,000 mU/L |
| Prolactinoma | Level roughly matches tumour size |

```flow
Prolactinoma (micro under 10 mm / macro 10 mm+)
   -> DOPAMINE AGONIST first-line: CABERGOLINE (better tolerated,
      twice weekly) or bromocriptine (preferred if trying to conceive)
      -> lowers prolactin, shrinks tumour, restores fertility
   -> surgery: intolerance, resistance, apoplexy
   -> echo if high doses long-term (valvulopathy)
```

Dopamine from the hypothalamus normally INHIBITS prolactin: that is why agonists work and antagonist drugs cause galactorrhoea.

> Key point: prolactinomas, even large ones, are treated first with a dopamine agonist such as cabergoline.', '{"0": "Surgery is second-line for prolactinomas because dopamine agonists are highly effective.\n\n**Would be correct if** she could not tolerate dopamine agonists, the tumour was resistant, or this were a growth-hormone or ACTH-secreting adenoma, where surgery is first-line.", "1": "Radiotherapy is reserved for aggressive tumours failing drugs and surgery; it causes hypopituitarism.\n\n**Would be correct if** a large aggressive adenoma regrew after surgery and failed dopamine agonists.", "2": "The pill restores oestrogen and periods but leaves the tumour and fertility untreated.\n\n**Would be correct if** she had a microprolactinoma, did not want fertility and could not tolerate dopamine agonists, needing only bone protection.", "4": "Somatostatin analogues are for acromegaly, carcinoid and TSH-omas.\n\n**Would be correct if** she had acromegaly with high IGF-1 and failure of GH suppression on OGTT after unsuccessful surgery."}'),
  ('MED-0096', 'Medicine', 'Endocrinology and diabetes', 'Acromegaly', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 46-year-old man notices his rings and shoes no longer fit. He has coarse facial features, a large tongue, sweating, carpal tunnel syndrome and new hypertension. IGF-1 is three times the upper limit. Which test confirms the diagnosis?', '["Oral glucose tolerance test with growth hormone measurement", "A single random growth hormone level", "Insulin tolerance test", "Overnight 1 mg dexamethasone suppression test", "Plasma prolactin"]', 0, 0, '## Acromegaly

```flow
GH-secreting pituitary adenoma (usually macroadenoma)
   -> high GH -> high IGF-1 (liver)
   SCREEN: IGF-1 (stable, integrates GH over the day)
   CONFIRM: 75 g OGTT -> GH FAILS to suppress (normal: under 1 microgram/L)
   -> pituitary MRI, visual fields, other pituitary hormones
   => transsphenoidal SURGERY first-line
   => then somatostatin analogue (octreotide, lanreotide),
      pegvisomant (GH receptor antagonist), cabergoline, radiotherapy
```

| Complications (cause of death) | |
|---|---|
| Cardiomyopathy, hypertension | |
| Diabetes / impaired glucose tolerance | |
| Sleep apnoea | |
| Colonic polyps and cancer (colonoscopy) | |

> Key point: acromegaly is screened with IGF-1 and confirmed by failure of GH to suppress during an oral glucose tolerance test.', '{"1": "GH is pulsatile; a single random level can be high in normal people and normal in acromegaly.\n\n**Would be correct if** a very low random GH were used to argue strongly against a GH-secreting tumour together with a normal IGF-1.", "2": "Insulin-induced hypoglycaemia tests for GH or ACTH DEFICIENCY.\n\n**Would be correct if** an adult with a treated pituitary tumour had fatigue and suspected GH or cortisol deficiency (contraindicated with ischaemic heart disease or epilepsy).", "3": "This screens for Cushing syndrome.\n\n**Would be correct if** he had central obesity, purple striae and proximal myopathy.", "4": "Prolactin is checked because some tumours co-secrete it, but it does not diagnose acromegaly.\n\n**Would be correct if** he had galactorrhoea, erectile dysfunction and low libido suggesting a prolactinoma."}'),
  ('MED-0097', 'Medicine', 'Endocrinology and diabetes', 'Primary hyperparathyroidism', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old woman has a corrected calcium of 2.95 mmol/L found on routine bloods. PTH is 12.5 pmol/L (raised), phosphate low and 24-hour urine calcium is high. eGFR is 55 and DEXA shows a forearm T-score of -2.7. Which is the most appropriate management?', '["Observe with annual calcium only", "Start a thiazide diuretic", "Refer for parathyroidectomy after localisation (sestamibi and ultrasound)", "High-dose vitamin D", "Long-term IV bisphosphonate infusions alone"]', 2, 2, '## Primary hyperparathyroidism

| PTH with HIGH calcium | Diagnosis |
|---|---|
| High / inappropriately normal + high urine Ca | Primary hyperparathyroidism (adenoma 85%) |
| High + VERY LOW urine Ca (Ca:Cr clearance under 0.01) | Familial hypocalciuric hypercalcaemia (no surgery) |
| SUPPRESSED | Malignancy (PTHrP, bone mets), vitamin D excess, sarcoid, myeloma |

| Surgery is indicated if (any) | |
|---|---|
| Symptoms ("stones, bones, groans, moans") | |
| Calcium over 0.25 mmol/L (1 mg/dL) above upper limit | |
| eGFR under 60, kidney stones/nephrocalcinosis, high urine Ca | |
| Osteoporosis (T-score -2.5 or below) or vertebral fracture | |
| Age under 50 | |

```flow
Confirm biochemistry -> exclude FHH (urine calcium)
   -> meets criteria -> LOCALISE (sestamibi + ultrasound)
   -> parathyroidectomy (curative in over 95%)
   -> not fit/declines -> cinacalcet (lowers Ca), bisphosphonate (bones)
```

> Key point: primary hyperparathyroidism with osteoporosis, reduced eGFR or significant hypercalcaemia should be treated with parathyroidectomy.', '{"0": "She meets several surgical criteria (osteoporosis, eGFR under 60, calcium well above normal).\n\n**Would be correct if** she were over 50, asymptomatic, with calcium only slightly raised, normal bones and kidneys.", "1": "Thiazides REDUCE urinary calcium and can raise serum calcium further.\n\n**Would be correct if** she had idiopathic hypercalciuria with recurrent calcium stones and normal serum calcium.", "3": "Extra vitamin D in an already hypercalcaemic patient can worsen hypercalcaemia.\n\n**Would be correct if** she had SECONDARY hyperparathyroidism from vitamin D deficiency with LOW or normal calcium.", "4": "Bisphosphonates protect bone but do not cure the adenoma; surgery is the definitive treatment.\n\n**Would be correct if** she were unfit for surgery or declined it, when bisphosphonates (for bone) and cinacalcet (for calcium) are used."}'),
  ('MED-0098', 'Medicine', 'Endocrinology and diabetes', 'Hypercalcaemia of malignancy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old man with squamous cell lung cancer is confused, constipated and thirsty. Corrected calcium is 3.6 mmol/L, PTH is suppressed and creatinine is 150 micromol/L (baseline 90). What is the first treatment?', '["Intravenous 0.9% saline rehydration, followed by an IV bisphosphonate", "Intravenous zoledronic acid alone without fluids", "Furosemide 80 mg IV as the first step", "Oral prednisolone", "Urgent parathyroidectomy"]', 0, 0, '## Severe hypercalcaemia

```flow
Calcium over 3.5 or symptoms
   -> IV 0.9% SALINE 3 to 4 L in the first 24 h (corrects the dehydration
      caused by hypercalcaemic nephrogenic DI; increases Ca excretion)
   -> IV BISPHOSPHONATE (zoledronic acid or pamidronate)
      after rehydration; onset 2 to 4 days; dose-adjust for kidney
   -> calcitonin: rapid but short-lived (tachyphylaxis in 48 h)
   -> denosumab: if bisphosphonate-refractory or severe CKD
   -> steroids: if vitamin D-mediated (lymphoma, sarcoid, myeloma)
   -> loop diuretic ONLY if fluid overloaded after rehydration
```

| Malignant mechanism | Example |
|---|---|
| PTHrP (humoral) | Squamous cell lung, renal, breast |
| Bone metastases (osteolysis) | Breast, myeloma |
| Calcitriol | Lymphoma |

> Key point: severe hypercalcaemia is treated with IV saline first, then an IV bisphosphonate.', '{"1": "A bisphosphonate in a dehydrated patient with AKI risks further kidney injury, and it takes days to act.\n\n**Would be correct if** he were already fully rehydrated with stable kidney function and calcium still high.", "2": "Loop diuretics before rehydration worsen dehydration and hypercalcaemia.\n\n**Would be correct if** after vigorous rehydration he developed fluid overload or heart failure.", "3": "Steroids work in calcitriol-driven hypercalcaemia, not in PTHrP-mediated squamous cell cancer.\n\n**Would be correct if** hypercalcaemia were due to sarcoidosis, lymphoma or vitamin D toxicity.", "4": "PTH is suppressed; the parathyroids are not the cause.\n\n**Would be correct if** PTH were high with hypercalcaemia from a parathyroid adenoma, or calcium were dangerously high from parathyroid carcinoma."}'),
  ('MED-0099', 'Medicine', 'Endocrinology and diabetes', 'Diabetes insipidus', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man has polyuria of 7 litres a day after a head injury three weeks ago. Sodium is 147 mmol/L. During a water deprivation test, urine osmolality stays at 180 mOsm/kg. After desmopressin, urine osmolality rises to 650 mOsm/kg. What is the diagnosis?', '["Nephrogenic diabetes insipidus", "Primary polydipsia", "SIADH", "Uncontrolled diabetes mellitus (osmotic diuresis)", "Cranial diabetes insipidus"]', 0, 4, '## Water deprivation test

| | After water deprivation | After desmopressin |
|---|---|---|
| Normal / primary polydipsia | Concentrates (over 600) | - |
| CRANIAL DI | Stays dilute (under 300) | CONCENTRATES (over 600, rise over 50%) |
| NEPHROGENIC DI | Stays dilute | Stays dilute (kidney resistant) |
| Partial DI | 300 to 600 | Intermediate |

```flow
Polyuria over 3 L/day -> exclude glucose, calcium, potassium causes
   -> serum Na high-normal/high -> DI more likely
   -> serum Na low-normal -> primary polydipsia more likely
   -> water deprivation (or hypertonic saline + copeptin)
CRANIAL causes: head injury, pituitary surgery, tumours (craniopharyngioma),
   sarcoid, histiocytosis -> treat with DESMOPRESSIN
NEPHROGENIC causes: LITHIUM, hypercalcaemia, hypokalaemia, genetic (AVPR2)
   -> treat cause; thiazide, low-salt diet, NSAIDs
```

> Key point: dilute urine after water deprivation that concentrates after desmopressin is cranial diabetes insipidus.', '{"0": "In nephrogenic DI the kidney does not respond to desmopressin, so urine stays dilute.\n\n**Would be correct if** a patient on long-term lithium had dilute urine both after deprivation and after desmopressin.", "1": "In primary polydipsia the kidney concentrates urine normally once water is withheld, and sodium is usually low-normal.\n\n**Would be correct if** a patient with psychiatric illness drank 8 L/day, had sodium 134 and concentrated urine to 700 during deprivation.", "2": "SIADH causes concentrated urine and LOW sodium, the opposite of this picture.\n\n**Would be correct if** after head injury he had hyponatraemia with urine osmolality over 100 and euvolaemia.", "3": "Diabetes mellitus causes polyuria through glucose in the urine, not dilute urine responsive to desmopressin.\n\n**Would be correct if** he had glycosuria with high blood glucose and urine osmolality near or above plasma."}'),
  ('MED-0100', 'Medicine', 'Endocrinology and diabetes', 'Multiple endocrine neoplasia type 2', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman has a thyroid nodule. FNA shows medullary thyroid carcinoma and serum calcitonin is high. Her father had a ''blood pressure tumour'' removed from his adrenal gland. Before thyroid surgery, which test must be done?', '["Serum gastrin", "Plasma or urinary metanephrines to exclude phaeochromocytoma", "Pituitary MRI", "Anti-TPO antibodies", "Radioiodine uptake scan"]', 1, 1, '## MEN syndromes

| | MEN1 (MEN1 gene, menin) | MEN2A (RET) | MEN2B (RET) |
|---|---|---|---|
| Main tumours | PARATHYROID, PANCREAS (gastrinoma, insulinoma), PITUITARY ("3 Ps") | MEDULLARY thyroid, PHAEO, parathyroid | MEDULLARY thyroid, PHAEO, mucosal neuromas, marfanoid |

```flow
Medullary thyroid carcinoma (parafollicular C cells, calcitonin, CEA)
   -> test for RET mutation (about 25% hereditary)
   -> EXCLUDE PHAEOCHROMOCYTOMA before any surgery
      (unrecognised phaeo -> fatal intraoperative crisis)
   -> if phaeo present: alpha-block and REMOVE PHAEO FIRST,
      then total thyroidectomy + central neck dissection
   -> screen relatives for RET: prophylactic thyroidectomy in carriers
```

Medullary carcinoma does not take up iodine: radioiodine has no role.

> Key point: before operating on medullary thyroid carcinoma, exclude phaeochromocytoma (MEN2); if present it is removed first.', '{"0": "Gastrin is raised in gastrinomas (MEN1), not part of MEN2.\n\n**Would be correct if** she had recurrent peptic ulcers, diarrhoea and hypercalcaemia, suggesting MEN1 with a gastrinoma.", "2": "Pituitary tumours belong to MEN1.\n\n**Would be correct if** she had hypercalcaemia from parathyroid hyperplasia plus galactorrhoea, suggesting MEN1.", "3": "Anti-TPO antibodies indicate autoimmune thyroid disease and do not change management of medullary carcinoma.\n\n**Would be correct if** she had a diffuse goitre with hypothyroidism suggesting Hashimoto thyroiditis.", "4": "C cells do not concentrate iodine.\n\n**Would be correct if** she had a nodule with LOW TSH, to look for an autonomous hot nodule, or after surgery for papillary/follicular cancer."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0081' AND 'MED-0100';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 100) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 100);
