-- PGET Paper I and FCPS Part 1: Biochemistry, Clinical biochemistry, 20 questions (BCH-0121 to BCH-0140).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0121', 'Biochemistry', 'Clinical biochemistry', 'Liver function tests', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 60-year-old man has painless jaundice, pale stools, dark urine and itching. Liver tests show bilirubin 210 µmol/L (mostly conjugated), ALP 980 U/L, GGT 760 U/L, ALT 85 U/L. Urine urobilinogen is absent. What pattern does this show?', '["Pre-hepatic (haemolytic) jaundice", "Hepatocellular jaundice from acute viral hepatitis", "Gilbert syndrome", "Obstructive (cholestatic) jaundice", "Crigler-Najjar syndrome"]', 3, 3, '**Cholestatic (obstructive) pattern**: **ALP and GGT** are much more raised than ALT, with **conjugated** hyperbilirubinaemia. Conjugated bilirubin cannot reach the gut, so no urobilinogen forms (**absent in urine**, **pale stools**), and water-soluble conjugated bilirubin spills into urine (**dark urine**). **Painless** jaundice in an older man suggests **carcinoma of the pancreatic head** (Courvoisier: palpable gallbladder).

## Jaundice patterns
| | **Pre-hepatic** (haemolysis) | **Hepatocellular** | **Obstructive** |
|---|---|---|---|
| Bilirubin type | **Unconjugated** | Mixed | **Conjugated** |
| ALT / AST | Normal | **↑↑↑** | Mildly ↑ |
| ALP / GGT | Normal | Mildly ↑ | **↑↑↑** |
| Urine bilirubin | **Absent** (acholuric) | Present | **Present** |
| Urine urobilinogen | **↑** | ↑ or normal | **Absent** |
| Stools | Dark | Normal / pale | **Pale** |

**GGT** confirms that a raised ALP comes from the **liver** (not bone).

> ALP + GGT ≫ ALT, conjugated bilirubin, no urobilinogen = obstruction.', '{"0": "Haemolysis gives unconjugated bilirubin with normal ALP and **raised** urine urobilinogen, and no bilirubin in urine.\n\n**Would be correct if** he had **anaemia, high reticulocytes and LDH, low haptoglobin** with acholuric jaundice.", "1": "Hepatocellular injury gives ALT/AST in the thousands with only a mild ALP rise.\n\n**Would be correct if** **ALT were 2,500 U/L** with a modest ALP rise after a hepatitis A exposure.", "2": "Gilbert syndrome causes mild unconjugated hyperbilirubinaemia with normal liver enzymes.\n\n**Would be correct if** a young man had **mild jaundice during fasting or illness** with otherwise normal tests.", "4": "Crigler-Najjar causes severe **unconjugated** hyperbilirubinaemia from birth.\n\n**Would be correct if** a **newborn** had very high unconjugated bilirubin with kernicterus risk."}'),
  ('BCH-0122', 'Biochemistry', 'Clinical biochemistry', 'Bilirubin metabolism', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 22-year-old medical student notices yellow eyes during Ramadan fasting and after a bout of flu. Bilirubin is 52 µmol/L, almost all unconjugated. Haemoglobin, reticulocytes, ALT, ALP and blood film are normal. What is the most likely diagnosis?', '["Crigler-Najjar syndrome type I", "Dubin-Johnson syndrome", "Hereditary spherocytosis", "Gilbert syndrome", "Rotor syndrome"]', 3, 3, '**Gilbert syndrome**: very common (about 5% of people), benign, caused by **reduced UDP-glucuronosyltransferase (UGT1A1)** activity from a promoter variant. Mild **unconjugated** hyperbilirubinaemia appears with **fasting, illness, stress or exercise**.

## Inherited hyperbilirubinaemias
| Condition | Bilirubin | Defect | Features |
|---|---|---|---|
| **Gilbert** | Unconjugated, mild | **UGT1A1 ↓** (mild) | **Fasting, stress**; benign |
| **Crigler-Najjar I** | Unconjugated, severe | **UGT1A1 absent** | **Kernicterus**; liver transplant |
| Crigler-Najjar II | Unconjugated, moderate | UGT1A1 ↓↓ | Responds to **phenobarbital** |
| **Dubin-Johnson** | **Conjugated** | **MRP2** (canalicular export) | **Black liver**; benign |
| Rotor | Conjugated | Hepatic storage (OATP1B) | Normal liver colour; benign |

Gilbert matters for drugs: **irinotecan** toxicity is greater.

> Mild unconjugated jaundice with fasting or illness, all else normal = Gilbert.', '{"0": "Crigler-Najjar type I causes severe unconjugated jaundice from birth with kernicterus.\n\n**Would be correct if** a **neonate** had bilirubin over 340 µmol/L that did not respond to phenobarbital.", "1": "Dubin-Johnson gives a **conjugated** hyperbilirubinaemia with a black liver.\n\n**Would be correct if** bilirubin were **mainly conjugated** and liver biopsy showed **dark pigment**.", "2": "Hereditary spherocytosis would show anaemia, reticulocytosis and spherocytes on the film.\n\n**Would be correct if** the film showed **spherocytes** with splenomegaly and a raised reticulocyte count.", "4": "Rotor syndrome is a benign **conjugated** hyperbilirubinaemia.\n\n**Would be correct if** bilirubin were **mainly conjugated** with a normal-coloured liver."}'),
  ('BCH-0123', 'Biochemistry', 'Clinical biochemistry', 'Porphyrias', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 25-year-old woman has severe colicky abdominal pain with a soft, non-tender abdomen, vomiting, tachycardia, hyponatraemia, weakness of her arms and anxiety. Symptoms began after she started a new anticonvulsant and a crash diet. Her urine darkens to a port-wine colour on standing. There is no skin rash. Which enzyme is deficient?', '["Uroporphyrinogen decarboxylase", "Porphobilinogen deaminase (hydroxymethylbilane synthase)", "ALA synthase", "Ferrochelatase", "ALA dehydratase"]', 1, 1, '**Acute intermittent porphyria (AIP)**: autosomal dominant deficiency of **porphobilinogen (PBG) deaminase**. Attacks occur when **ALA synthase is induced**, so ALA and PBG (neurotoxic) accumulate.

```flow
Trigger: drugs inducing CYP450 (barbiturates, phenytoin, carbamazepine, sulfonamides), alcohol,
fasting/low carbohydrate, progesterone (luteal phase, OCP), infection
→ ALA synthase ↑ → ALA + PBG ↑ (block at PBG deaminase)
→ autonomic + peripheral neuropathy + neuropsychiatric attack
```

## The 5 Ps of AIP
**P**ainful abdomen, **P**ort-wine urine, **P**olyneuropathy (motor), **P**sychological disturbance, **P**recipitated by drugs. **No photosensitivity** (no porphyrins accumulate).

## Treatment
**IV haem (haem arginate)** and **glucose** (both suppress ALA synthase), analgesia (opioids are safe), stop trigger drugs. Givosiran (siRNA against ALA synthase) for recurrent attacks.

## Porphyrias compared
| Porphyria | Enzyme | Skin | Neuro |
|---|---|---|---|
| **AIP** | **PBG deaminase** | No | **Yes** |
| **Porphyria cutanea tarda** | **UROD** | **Blisters** | No |
| Variegate | Protoporphyrinogen oxidase | Yes | Yes |
| Erythropoietic protoporphyria | **Ferrochelatase** | Painful photosensitivity | No |
| **Lead poisoning** | **ALA dehydratase + ferrochelatase** | No | Yes |

> Abdominal pain + neuropathy + dark urine, no rash, after a CYP inducer = AIP.', '{"0": "UROD deficiency causes porphyria cutanea tarda: blistering of sun-exposed skin, no acute attacks.\n\n**Would be correct if** she had **fragile skin and blisters on the backs of her hands** after sun exposure.", "2": "ALA synthase is the rate-limiting enzyme that is **induced** in attacks; its deficiency (X-linked) causes sideroblastic anaemia.\n\n**Would be correct if** a man had **sideroblastic anaemia responding to pyridoxine**.", "3": "Ferrochelatase deficiency causes erythropoietic protoporphyria: immediate painful photosensitivity in childhood.\n\n**Would be correct if** a child had **burning skin pain within minutes of sun exposure**.", "4": "ALA dehydratase deficiency is very rare; this enzyme is chiefly inhibited in **lead poisoning**.\n\n**Would be correct if** a child had **microcytic anaemia with basophilic stippling** and high blood lead."}'),
  ('BCH-0124', 'Biochemistry', 'Clinical biochemistry', 'Porphyrias', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 50-year-old man with hepatitis C who drinks heavily has fragile skin on the backs of his hands, with blisters, erosions and milia after sun exposure, and increased facial hair. His urine is pink-red and fluoresces under Wood''s lamp. Iron studies show raised ferritin. Which enzyme activity is reduced?', '["Porphobilinogen deaminase", "Ferrochelatase", "Uroporphyrinogen decarboxylase", "ALA synthase", "Coproporphyrinogen oxidase"]', 2, 2, '**Porphyria cutanea tarda (PCT)** is the **commonest porphyria**. Reduced **uroporphyrinogen decarboxylase (UROD)** activity in the liver lets **uroporphyrins** accumulate. Porphyrins in skin absorb light and generate reactive oxygen species.

## PCT
| Feature | |
|---|---|
| Skin | **Blistering, fragility, erosions, milia** on hands and face; **hypertrichosis**, hyperpigmentation |
| Urine | **Tea- or cola-coloured**, uroporphyrin ↑, fluoresces |
| Triggers | **Alcohol, hepatitis C, HIV**, **iron overload** (HFE), oestrogens, smoking |
| Acute attacks | **None** |
| Treatment | **Venesection** (reduce iron), **low-dose hydroxychloroquine**, sun protection, treat hepatitis C, stop alcohol |

> Blisters on sun-exposed hands + alcohol/hep C/iron = porphyria cutanea tarda (UROD).', '{"0": "PBG deaminase deficiency causes acute intermittent porphyria with attacks and no skin signs.\n\n**Would be correct if** he had **acute abdominal pain and neuropathy** without skin changes.", "1": "Ferrochelatase deficiency causes immediate painful photosensitivity from childhood, usually without blisters.\n\n**Would be correct if** a child **screamed with burning pain** within minutes of sunlight with few visible changes.", "3": "ALA synthase deficiency (X-linked) causes sideroblastic anaemia.\n\n**Would be correct if** he had **microcytic anaemia with ring sideroblasts** in the marrow.", "4": "Coproporphyrinogen oxidase deficiency causes hereditary coproporphyria, which combines acute attacks with skin lesions.\n\n**Would be correct if** he had **both acute neurovisceral attacks and blistering**."}'),
  ('BCH-0125', 'Biochemistry', 'Clinical biochemistry', 'Cardiac markers', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 58-year-old man had an acute ST-elevation myocardial infarction 4 days ago. Today he has new chest pain and fresh ST elevation. Troponin is still raised from the first event. Which marker is most useful to confirm reinfarction, and why?', '["Troponin I, because it stays raised for 7-10 days", "AST, because it is specific to the heart", "LDH, because it rises within 1 hour", "Myoglobin, because it is highly specific to cardiac muscle", "CK-MB, because it returns to normal within 2-3 days"]', 0, 4, '**Troponin** is the most sensitive and specific marker for myocardial injury, but it stays raised for **7–10 days (troponin I)** or up to 14 days (troponin T), so a new event is hard to detect. **CK-MB** falls back to normal within **48–72 hours**, so a fresh rise on day 4 signals **reinfarction**.

## Cardiac markers
| Marker | Rises | Peaks | Back to normal | Note |
|---|---|---|---|---|
| Myoglobin | **1–2 h** | 6–8 h | 24 h | Earliest, **not specific** |
| **Troponin I / T** | 3–4 h | 24–48 h | **7–14 days** | **Most specific and sensitive** |
| **CK-MB** | 3–6 h | 24 h | **48–72 h** | **Detects reinfarction** |
| LDH (LDH1 > LDH2 "flip") | 24 h | 3–6 days | ~14 days | Historical; late presentation |
| AST | 6–8 h | 24–48 h | 3–5 days | Not specific (liver, muscle) |

High-sensitivity troponin can also detect reinfarction as a **≥ 20% rise** from a stable or falling level.

> Reinfarction a few days after MI: use CK-MB (or a fresh troponin rise ≥ 20%).', '{"0": "Troponin I is still raised from the first MI, so one high value cannot separate old from new damage.\n\n**Would be correct if** the question asked for the **most specific marker** to diagnose a first MI.", "1": "AST is found in liver and skeletal muscle; it is not heart-specific.\n\n**Would be correct if** the question asked which enzyme also rises in **hepatitis and muscle injury**.", "2": "LDH rises late (24 h) and is not specific.\n\n**Would be correct if** the question asked which marker stays raised in a patient presenting **1–2 weeks** after an MI (historically).", "3": "Myoglobin rises earliest but is not specific to the heart.\n\n**Would be correct if** the question asked for the **earliest** marker to rise after MI."}'),
  ('BCH-0126', 'Biochemistry', 'Clinical biochemistry', 'Acid-base', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 30-year-old man is brought in drowsy after drinking an unknown liquid. Blood gas: pH 7.12, HCO3- 8 mmol/L, PaCO2 2.8 kPa (21 mmHg). Na+ 140, Cl- 102 mmol/L. Measured osmolality is 330 mOsm/kg; calculated osmolality is 290 mOsm/kg. Urine shows calcium oxalate crystals. What is the most likely cause?', '["Diarrhoea from cholera", "Proximal renal tubular acidosis", "Salicylate poisoning alone", "Ethylene glycol poisoning", "Vomiting from pyloric stenosis"]', 3, 3, '**Anion gap** = Na+ − (Cl- + HCO3-) = 140 − (102 + 8) = **30** (normal about 8–12): a **high anion gap metabolic acidosis**. The **osmolal gap** = 330 − 290 = **40** (normal < 10) points to an **unmeasured osmole**: a toxic alcohol. **Oxalate crystals** point to **ethylene glycol** (antifreeze).

```flow
Ethylene glycol → (alcohol dehydrogenase) → glycolaldehyde → glycolic acid (acidosis)
→ oxalic acid → calcium oxalate crystals → acute kidney injury, hypocalcaemia
Methanol → formaldehyde → formic acid → optic nerve damage (blindness)
Treatment: FOMEPIZOLE (or ethanol) blocks alcohol dehydrogenase; haemodialysis
```

## High anion gap causes (MUDPILES)
**M**ethanol, **U**raemia, **D**KA, **P**aracetamol (5-oxoproline), **I**ron / isoniazid, **L**actic acidosis, **E**thylene glycol, **S**alicylates.

## Normal anion gap (hyperchloraemic) causes
**Diarrhoea**, renal tubular acidosis, acetazolamide, ureterosigmoidostomy, saline excess.

**Compensation check** (Winter''s formula): expected PaCO2 = 1.5 × HCO3- + 8 = 20 mmHg (± 2). Measured 21: appropriate.

> High anion gap + high osmolal gap + oxalate crystals = ethylene glycol.', '{"0": "Diarrhoea causes a **normal** anion gap (hyperchloraemic) acidosis, with no osmolal gap.\n\n**Would be correct if** chloride were **high** and the anion gap normal after profuse watery diarrhoea.", "1": "Proximal RTA causes a normal anion gap acidosis with bicarbonate wasting.\n\n**Would be correct if** the patient had a **normal anion gap acidosis with Fanconi features** (glycosuria, phosphaturia).", "2": "Salicylates cause a high anion gap acidosis (often with respiratory alkalosis) but no large osmolal gap or oxalate crystals.\n\n**Would be correct if** he had **tinnitus, hyperventilation and a mixed respiratory alkalosis + metabolic acidosis**.", "4": "Vomiting causes a **metabolic alkalosis** with low chloride and potassium.\n\n**Would be correct if** pH were **high** with a raised bicarbonate after repeated vomiting."}'),
  ('BCH-0127', 'Biochemistry', 'Clinical biochemistry', 'Electrolytes', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 65-year-old smoker with a central lung mass is confused. He is clinically euvolaemic. Serum Na+ is 118 mmol/L, serum osmolality 250 mOsm/kg, urine osmolality 520 mOsm/kg and urine Na+ 55 mmol/L. Thyroid and adrenal function are normal. What is the diagnosis?', '["Primary polydipsia", "Hypovolaemic hyponatraemia from diuretics", "Central diabetes insipidus", "Pseudohyponatraemia from hyperlipidaemia", "Syndrome of inappropriate antidiuretic hormone secretion"]', 0, 4, '**SIADH**: ADH secretion is not suppressed despite low plasma osmolality. Water is retained, diluting sodium, while **urine is inappropriately concentrated**. **Small cell lung cancer** is a classic cause (ectopic ADH).

## SIADH criteria
| Criterion | Here |
|---|---|
| **Low serum osmolality** (< 275) | 250 |
| **Urine osmolality > 100** (inappropriately concentrated) | 520 |
| **Urine Na+ > 30** mmol/L | 55 |
| **Euvolaemia** | Yes |
| Normal thyroid, adrenal, renal function; no diuretics | Yes |

## Hyponatraemia by volume status
| Volume | Urine Na+ | Causes |
|---|---|---|
| Hypovolaemic | < 20 (extrarenal) / > 20 (renal) | Vomiting, diarrhoea / **diuretics**, Addison |
| **Euvolaemic** | **> 30** | **SIADH**, hypothyroidism, cortisol deficiency, polydipsia (urine dilute) |
| Hypervolaemic | < 20 | Heart failure, cirrhosis, nephrotic syndrome |

**Treatment**: fluid restriction, treat cause, tolvaptan; **hypertonic saline** if severe symptoms. Correct **no faster than ~8–10 mmol/L per 24 h** to avoid **osmotic demyelination**.

> Euvolaemic, low serum osmolality, concentrated urine, high urine Na = SIADH.', '{"0": "Primary polydipsia produces **maximally dilute** urine (osmolality < 100).\n\n**Would be correct if** urine osmolality were **below 100 mOsm/kg** in a patient drinking huge amounts.", "1": "Hypovolaemia from diuretics would show signs of dehydration and history of diuretic use.\n\n**Would be correct if** he were **dry, postural and on thiazides**.", "2": "Diabetes insipidus causes **hypernatraemia** with dilute urine.\n\n**Would be correct if** he had **polyuria, high sodium and dilute urine** after head injury.", "3": "Pseudohyponatraemia occurs with **normal** serum osmolality, because lipids or proteins displace water in the sample.\n\n**Would be correct if** serum osmolality were **normal** with very high triglycerides or paraprotein."}'),
  ('BCH-0128', 'Biochemistry', 'Clinical biochemistry', 'Tumour markers', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 55-year-old man with hepatitis B cirrhosis has a new 4 cm liver lesion on ultrasound. Which serum tumour marker is most useful for surveillance and diagnosis of this lesion?', '["Carcinoembryonic antigen", "CA-125", "α-Fetoprotein", "CA 19-9", "Prostate-specific antigen"]', 2, 2, '**α-Fetoprotein (AFP)** is raised in many **hepatocellular carcinomas** and is used with **6-monthly ultrasound** for surveillance of cirrhotic and chronic hepatitis B patients.

## Tumour markers
| Marker | Main tumour | Other causes of rise |
|---|---|---|
| **AFP** | **Hepatocellular carcinoma**, **yolk sac tumour** (non-seminomatous germ cell) | Pregnancy, **neural tube defects** (maternal), hepatitis |
| **β-hCG** | **Choriocarcinoma**, molar pregnancy, germ cell tumours | Pregnancy |
| **CEA** | **Colorectal** (follow-up, recurrence) | Smoking, IBD, pancreatitis |
| **CA-125** | **Ovarian** epithelial | Endometriosis, menstruation, PID, ascites |
| **CA 19-9** | **Pancreatic**, biliary | Cholestasis |
| **PSA** | **Prostate** | BPH, prostatitis, catheterisation |
| CA 15-3 | Breast | |
| Calcitonin | Medullary thyroid | |

Tumour markers are best for **monitoring** treatment and recurrence; most are not good screening tests alone.

> AFP: HCC and yolk sac tumour.', '{"0": "CEA is used mainly to monitor colorectal cancer.\n\n**Would be correct if** the question asked which marker to follow after **resection of colon cancer**.", "1": "CA-125 is used for ovarian cancer.\n\n**Would be correct if** a postmenopausal woman had an **adnexal mass and ascites**.", "3": "CA 19-9 is raised in pancreatic and biliary cancers.\n\n**Would be correct if** he had **painless obstructive jaundice and a pancreatic head mass**.", "4": "PSA is used for prostate cancer.\n\n**Would be correct if** an older man had a **hard, irregular prostate** on rectal examination."}'),
  ('BCH-0129', 'Biochemistry', 'Clinical biochemistry', 'Pancreatic enzymes', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 45-year-old woman with gallstones has severe epigastric pain radiating to the back and vomiting. Which blood test best supports a diagnosis of acute pancreatitis?', '["Serum amylase level that rises in proportion to severity", "Serum lipase more than three times the upper limit of normal", "Serum ALT above 1,000 U/L", "Serum troponin", "Serum alkaline phosphatase"]', 1, 1, '**Serum lipase** (or amylase) **> 3 × the upper limit of normal** is one of the diagnostic criteria. **Lipase** is more **specific** and stays raised **longer** than amylase.

## Diagnosis of acute pancreatitis (2 of 3)
1. Typical **epigastric pain** radiating to the back
2. **Lipase or amylase > 3 × ULN**
3. Characteristic imaging (CT, MRI, ultrasound)

## Amylase vs lipase
| | Amylase | **Lipase** |
|---|---|---|
| Rises | 6–12 h | 4–8 h |
| Returns to normal | **3–5 days** | **8–14 days** |
| Specificity | Lower (salivary glands, bowel perforation, ectopic pregnancy, DKA, macroamylasaemia) | **Higher** |

**Enzyme level does not predict severity**. Severity uses **Glasgow (Imrie)**, Ranson, APACHE II, CRP > 150 at 48 h.

**Causes** ("I GET SMASHED"): Idiopathic, **Gallstones**, **Ethanol**, Trauma, Steroids, Mumps, Autoimmune, Scorpion, Hypertriglyceridaemia / hypercalcaemia, ERCP, Drugs.

> Lipase > 3 × ULN is more specific; levels do not show severity.', '{"0": "Amylase does not rise in proportion to severity; severity needs scoring systems.\n\n**Would be correct if** the question asked which enzyme **falls back to normal within 3–5 days**.", "2": "ALT above 1,000 suggests hepatitis or ischaemic liver; a modest ALT rise (> 3 × ULN) only suggests a **gallstone** cause.\n\n**Would be correct if** she had **acute viral or ischaemic hepatitis**.", "3": "Troponin checks for myocardial infarction, which can mimic epigastric pain but is not pancreatitis.\n\n**Would be correct if** the question asked how to **exclude an inferior MI** presenting with epigastric pain.", "4": "ALP rises with biliary obstruction but does not diagnose pancreatitis.\n\n**Would be correct if** she had **cholestatic jaundice** from a stone in the common bile duct."}'),
  ('BCH-0130', 'Biochemistry', 'Clinical biochemistry', 'Diabetes tests', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 45-year-old woman''s HbA1c is 4.8% (29 mmol/mol), but her fasting glucose readings are repeatedly 8–9 mmol/L and her home glucose readings are high. Her haemoglobin is 9.5 g/dL with a raised reticulocyte count from autoimmune haemolysis. Why is her HbA1c misleadingly low?', '["Shortened red cell survival gives less time for glucose to glycate haemoglobin", "Haemolysis releases glucose from red cells, lowering blood glucose", "Autoantibodies bind glucose in the sample", "Reticulocytes contain more HbA1c than older cells", "Anaemia increases the rate of glycation"]', 0, 0, '**HbA1c** reflects average glucose over the **life span of red cells (~120 days, mainly the last 2–3 months)**. Glucose binds haemoglobin non-enzymatically (glycation). If red cells are **young** (haemolysis, bleeding, recent transfusion, pregnancy), they have had **less time** to be glycated, so HbA1c is **falsely low**.

## Factors affecting HbA1c
| Falsely **LOW** | Falsely **HIGH** |
|---|---|
| **Haemolysis**, blood loss | **Iron, B12, folate deficiency** (older red cells) |
| Recent **transfusion** | Splenectomy |
| **Pregnancy** | Chronic kidney disease (carbamylation in some assays) |
| Treatment of iron deficiency (new cells) | Alcohol, high triglycerides (some assays) |
| Some haemoglobin variants (HbS, HbC) | Some haemoglobin variants |

**Alternatives**: **fructosamine** (~2–3 weeks), continuous glucose monitoring.

## Diagnosis of diabetes (WHO)
| Test | Diabetes |
|---|---|
| Fasting glucose | **≥ 7.0 mmol/L** |
| 2-h OGTT glucose | **≥ 11.1** |
| Random glucose + symptoms | ≥ 11.1 |
| HbA1c | **≥ 48 mmol/mol (6.5%)** |

> Haemolysis = younger red cells = falsely low HbA1c; use glucose or fructosamine.', '{"1": "Red cell glucose is not released in amounts that change blood glucose; her glucose is high anyway.\n\n**Would be correct if** the question asked why a **delayed, unspun sample** gives a falsely low glucose (red cells keep using glucose).", "2": "Autoantibodies to red cells do not bind glucose in blood samples.\n\n**Would be correct if** the question asked about **insulin autoantibodies** causing unexpected hypoglycaemia.", "3": "Reticulocytes are young and contain **less** HbA1c, not more.\n\n**Would be correct if** the question were reversed: why **older red cells** (e.g. iron deficiency) raise HbA1c.", "4": "Anaemia itself does not speed up glycation; iron deficiency raises HbA1c by making cells live longer.\n\n**Would be correct if** she had **iron deficiency anaemia**, which tends to **raise** HbA1c."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0131', 'Biochemistry', 'Clinical biochemistry', 'Electrolytes', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A well 40-year-old woman has routine bloods. Potassium is 7.4 mmol/L and calcium is 0.6 mmol/L, with normal renal function. Her ECG is normal and she has no symptoms. The sample was drawn through a tight tourniquet and the lab notes no visible haemolysis. What is the most likely explanation?', '["True hyperkalaemia from acute kidney injury", "Hyperkalaemia from Addison disease", "Hypoparathyroidism with hyperkalaemia", "Contamination of the sample with K-EDTA from a full blood count tube", "Tumour lysis syndrome"]', 3, 3, 'A very high potassium with a **very low calcium** in a well patient with a normal ECG suggests **K-EDTA contamination** (from the purple-top FBC tube, or wrong order of draw). EDTA is the **potassium salt** and **chelates calcium**.

## Pseudohyperkalaemia: causes
| Cause | Clue |
|---|---|
| **K-EDTA contamination** | **K ↑ + Ca ↓↓**, low ALP, Mg ↓ |
| **Haemolysis** (difficult draw, small needle, shaking) | Lab flags haemolysis index |
| **Delayed processing** / refrigeration | K leaks from cells |
| Prolonged **tourniquet**, fist clenching | Modest K rise |
| **Very high platelets or white cells** | Serum K high, plasma K normal |

## True hyperkalaemia: ECG
Tall **peaked T waves** → flattened P → wide QRS → sine wave → VF.

**Action**: repeat the sample correctly (right order of draw) before treating, unless the ECG is abnormal.

> Huge K with tiny Ca in a well patient = EDTA contamination.', '{"0": "Her renal function is normal and she is well with a normal ECG, so true AKI hyperkalaemia is unlikely.\n\n**Would be correct if** creatinine were **rising sharply** and the ECG showed **peaked T waves**.", "1": "Addison disease causes hyperkalaemia with **hyponatraemia**, hypotension and pigmentation, not a very low calcium.\n\n**Would be correct if** she had **low sodium, postural hypotension and buccal pigmentation**.", "2": "Hypoparathyroidism lowers calcium but does not raise potassium, and calcium this low would cause tetany.\n\n**Would be correct if** she had **perioral tingling, positive Chvostek and Trousseau signs** after thyroidectomy, with normal potassium.", "4": "Tumour lysis causes high K, phosphate and urate with low Ca after chemotherapy, often with renal failure.\n\n**Would be correct if** she had **just started chemotherapy for lymphoma** with rising urate and phosphate."}'),
  ('BCH-0132', 'Biochemistry', 'Clinical biochemistry', 'Acid-base', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 6-week-old boy has projectile non-bilious vomiting after every feed for a week. He is dehydrated. Which set of blood results is most likely?', '["Hypochloraemic, hypokalaemic metabolic alkalosis", "Hyperchloraemic metabolic acidosis with hyperkalaemia", "High anion gap metabolic acidosis with hyponatraemia", "Respiratory alkalosis with normal chloride", "Metabolic acidosis with hypokalaemia from bicarbonate loss"]', 0, 0, '**Pyloric stenosis**: vomiting of **gastric HCl** causes a **metabolic alkalosis** with **low chloride**. Volume loss and alkalosis then cause renal **potassium loss**.

```flow
Vomiting → H+ and Cl- lost → HCO3- ↑ (metabolic alkalosis), Cl- ↓
Volume depletion → aldosterone ↑ → Na+ kept, K+ and H+ excreted
→ hypokalaemia + "paradoxical aciduria" (acid urine despite alkalosis)
Low Cl- keeps the kidney from excreting HCO3- → alkalosis maintained
```

## Metabolic alkalosis: chloride-responsive or not
| Urine Cl- | Group | Causes |
|---|---|---|
| **< 20** mmol/L | **Chloride-responsive** (saline fixes it) | **Vomiting, NG suction**, previous diuretics |
| > 20 | Chloride-resistant | **Hyperaldosteronism**, Cushing, Bartter, Gitelman, current diuretics |

**Management**: correct fluids and electrolytes (0.45% saline + 5% dextrose + KCl) **before** pyloromyotomy.

> Vomiting = hypochloraemic hypokalaemic metabolic alkalosis.', '{"1": "Hyperchloraemic acidosis comes from bicarbonate loss (diarrhoea, RTA), not vomiting.\n\n**Would be correct if** the infant had **profuse diarrhoea** rather than vomiting.", "2": "High anion gap acidosis comes from added acids (DKA, lactate, toxins).\n\n**Would be correct if** the infant were **shocked with lactic acidosis** or had an inborn error with organic acids.", "3": "Respiratory alkalosis comes from hyperventilation, with low PaCO2, not vomiting.\n\n**Would be correct if** the child were **hyperventilating** from pain, fever or early salicylate poisoning.", "4": "Metabolic acidosis with hypokalaemia occurs in diarrhoea and distal or proximal RTA, not vomiting.\n\n**Would be correct if** the child had **diarrhoea** or **type 1 RTA** with nephrocalcinosis."}'),
  ('BCH-0133', 'Biochemistry', 'Clinical biochemistry', 'Calcium disorders', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 68-year-old smoker with a squamous cell lung carcinoma is confused, constipated and polyuric. Serum calcium is 3.6 mmol/L, phosphate low, PTH suppressed (low) and 1,25-dihydroxyvitamin D normal-low. What is the most likely mechanism of his hypercalcaemia?', '["Primary hyperparathyroidism", "Ectopic production of 1,25-dihydroxyvitamin D by the tumour", "Vitamin D toxicity", "Familial hypocalciuric hypercalcaemia", "Tumour secretion of PTH-related peptide"]', 0, 4, '**Humoral hypercalcaemia of malignancy**: **PTH-related peptide (PTHrP)** acts on PTH receptors in bone and kidney, raising calcium and lowering phosphate. **Real PTH is suppressed** by the high calcium. Typical with **squamous cell** cancers (lung, head and neck, oesophagus), renal and breast cancer.

## Hypercalcaemia: reading PTH first
| PTH | Cause | Other clues |
|---|---|---|
| **High / inappropriately normal** | **Primary hyperparathyroidism**, tertiary, lithium, FHH | FHH: **low urine calcium** |
| **Low** | **Malignancy** | **PTHrP ↑** (squamous); **bone metastases** (breast, myeloma) |
| Low | **High 1,25(OH)2D**: sarcoidosis, TB, lymphoma | |
| Low | Vitamin D toxicity, milk-alkali, thyrotoxicosis, immobilisation, thiazides | |

## Treatment of severe hypercalcaemia
**IV 0.9% saline** first, then **IV bisphosphonate** (zoledronate); calcitonin for rapid short effect; denosumab if refractory; steroids for vitamin D-mediated causes.

Symptoms: "**bones, stones, groans and psychiatric moans**".

> Hypercalcaemia + low PTH + squamous lung cancer = PTHrP.', '{"0": "Primary hyperparathyroidism gives a **high or inappropriately normal** PTH.\n\n**Would be correct if** PTH were **raised** with hypercalcaemia in an otherwise well postmenopausal woman.", "1": "Ectopic 1,25(OH)2D production occurs in **lymphomas** and granulomas; here 1,25(OH)2D is not raised.\n\n**Would be correct if** a patient with **Hodgkin lymphoma or sarcoidosis** had high 1,25(OH)2D.", "2": "Vitamin D toxicity raises 25(OH)D and calcium after high-dose supplements.\n\n**Would be correct if** he had taken **massive vitamin D supplements** with very high 25(OH)D.", "3": "FHH causes mild lifelong hypercalcaemia with normal or high PTH and **low urinary calcium**.\n\n**Would be correct if** an asymptomatic person had **mild hypercalcaemia since youth** with a low calcium:creatinine clearance ratio."}'),
  ('BCH-0134', 'Biochemistry', 'Clinical biochemistry', 'Plasma proteins', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 66-year-old man has back pain, anaemia, raised creatinine and a calcium of 3.0 mmol/L. Total protein is high with a low albumin. What will serum protein electrophoresis most likely show?', '["A broad, diffuse increase across the γ region", "A raised α2 band with low albumin and γ", "An absent α1 band", "Raised β band from high transferrin", "A narrow, dense band (M-spike) in the γ region"]', 0, 4, 'This is **multiple myeloma**: a clone of plasma cells makes one immunoglobulin, giving a **narrow monoclonal band (M-spike / paraprotein)**, usually in the **γ** region.

## Serum electrophoresis patterns
| Pattern | Cause |
|---|---|
| **Narrow M-band** (γ, sometimes β) | **Myeloma**, MGUS, Waldenström, plasmacytoma |
| **Broad polyclonal γ ↑** | **Chronic inflammation**, **cirrhosis** (β-γ bridging), HIV, autoimmune disease |
| **α2 ↑**, albumin ↓, γ ↓ | **Nephrotic syndrome** (large α2-macroglobulin retained) |
| α1 band low or absent | **α1-antitrypsin deficiency** |
| β ↑ | Iron deficiency (transferrin) |
| α1, α2 ↑ (acute phase) | Acute inflammation |

## Myeloma workup
Serum electrophoresis + immunofixation, **serum free light chains**, **urine Bence Jones protein**, bone marrow (> 10% clonal plasma cells), skeletal survey or low-dose CT/MRI.

**CRAB**: hyper**C**alcaemia, **R**enal impairment, **A**naemia, **B**one lesions.

> Myeloma = narrow monoclonal M-band in γ region.', '{"0": "A broad polyclonal γ rise reflects many plasma cell clones, as in chronic inflammation or cirrhosis.\n\n**Would be correct if** he had **chronic liver disease or long-standing infection** with high globulins.", "1": "Raised α2 with low albumin and γ is the nephrotic pattern.\n\n**Would be correct if** he had **heavy proteinuria, oedema and hyperlipidaemia**.", "2": "A missing α1 band suggests α1-antitrypsin deficiency.\n\n**Would be correct if** a young non-smoker had **basal emphysema and liver disease**.", "3": "A raised β band from transferrin suggests iron deficiency.\n\n**Would be correct if** he had **iron deficiency anaemia** with high transferrin."}'),
  ('BCH-0135', 'Biochemistry', 'Clinical biochemistry', 'Cardiac markers', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 72-year-old woman has breathlessness on exertion and ankle swelling. Her GP wants a blood test that, if normal, makes heart failure unlikely before arranging echocardiography. Which test should be ordered?', '["N-terminal pro-B-type natriuretic peptide (NT-proBNP)", "Troponin T", "D-dimer", "CK-MB", "Serum albumin"]', 0, 0, '**BNP / NT-proBNP** is released by **ventricular myocytes** when they are **stretched** by volume or pressure overload. A **normal level makes heart failure unlikely** (high negative predictive value). A raised level needs **echocardiography**.

## Natriuretic peptides
| Feature | |
|---|---|
| Source | **Ventricles** (BNP); atria (ANP) |
| Stimulus | **Wall stretch** |
| Actions | Natriuresis, diuresis, vasodilation, inhibits renin, aldosterone and ADH |
| Raised also in | **Renal failure**, age, AF, PE, sepsis, LVH |
| Falsely low | **Obesity**, treatment with diuretics, ACE inhibitors |
| **Sacubitril** | Inhibits neprilysin, which breaks down natriuretic peptides (BNP rises, NT-proBNP does not) |

## Other tests here
| Test | Use |
|---|---|
| Troponin | Myocardial injury (MI, myocarditis) |
| **D-dimer** | Rule out VTE in low-risk patients |

> NT-proBNP: normal level rules out heart failure; high level → echo.', '{"1": "Troponin detects myocardial injury, not chronic heart failure.\n\n**Would be correct if** she had **acute chest pain** and an MI was suspected.", "2": "D-dimer helps exclude venous thromboembolism.\n\n**Would be correct if** she had sudden breathlessness with a **low clinical probability of pulmonary embolism**.", "3": "CK-MB is a marker of myocardial necrosis, mainly for reinfarction.\n\n**Would be correct if** the question asked how to detect **reinfarction a few days after an MI**.", "4": "Low albumin can cause oedema but does not diagnose heart failure.\n\n**Would be correct if** she had **heavy proteinuria or liver disease** causing oedema."}'),
  ('BCH-0136', 'Biochemistry', 'Clinical biochemistry', 'Haem synthesis', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 3-year-old child from an old house with peeling paint has abdominal colic, constipation, irritability and anaemia. The blood film shows microcytic cells with coarse basophilic stippling. Which two enzymes of haem synthesis does the toxin inhibit?', '["ALA synthase and PBG deaminase", "ALA dehydratase and ferrochelatase", "Uroporphyrinogen decarboxylase and coproporphyrinogen oxidase", "Glucose-6-phosphate dehydrogenase and pyruvate kinase", "Pyrimidine 5''-nucleotidase only"]', 1, 1, '**Lead poisoning** inhibits **ALA dehydratase** (ALA accumulates) and **ferrochelatase** (iron cannot be put into protoporphyrin, so **zinc protoporphyrin** rises). It also inhibits **pyrimidine 5''-nucleotidase**, so RNA remnants persist as **basophilic stippling**.

```flow
Succinyl-CoA + glycine → (ALA synthase, B6) → ALA
→ (ALA DEHYDRATASE ✗ lead) → porphobilinogen
→ ... → protoporphyrin IX
→ (FERROCHELATASE ✗ lead) + Fe2+ → HAEM
```

## Lead poisoning
| System | Effect |
|---|---|
| Blood | **Microcytic anaemia**, **basophilic stippling**, ring sideroblasts |
| Gut | **Colic**, constipation |
| Brain (children) | **Encephalopathy**, learning difficulty |
| Nerves (adults) | **Wrist and foot drop** |
| Other | **Lead lines** on gums and metaphyses, nephropathy, gout |

**Treatment**: remove source; chelation: **succimer** (DMSA), **EDTA**, dimercaprol.

> Lead blocks ALA dehydratase and ferrochelatase; stippling from 5''-nucleotidase loss.', '{"0": "ALA synthase is not inhibited by lead, and PBG deaminase deficiency causes acute intermittent porphyria.\n\n**Would be correct if** a woman had **acute abdominal pain, neuropathy and dark urine** after a CYP-inducing drug.", "2": "UROD and coproporphyrinogen oxidase defects cause porphyria cutanea tarda and hereditary coproporphyria.\n\n**Would be correct if** an adult had **blistering skin lesions on sun-exposed hands**.", "3": "G6PD and pyruvate kinase are red cell enzymes whose defects cause haemolytic anaemia, not haem synthesis defects.\n\n**Would be correct if** the child had **haemolysis with Heinz bodies** (G6PD) or **chronic haemolysis with echinocytes** (PK).", "4": "Lead does inhibit pyrimidine 5''-nucleotidase (causing stippling), but that is not a haem synthesis enzyme.\n\n**Would be correct if** the question asked only why lead causes **basophilic stippling**."}'),
  ('BCH-0137', 'Biochemistry', 'Clinical biochemistry', 'Thyroid function tests', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 45-year-old woman who had severe postpartum haemorrhage 2 years ago has tiredness, cold intolerance, weight gain and failure to resume menstruation. Free T4 is low and TSH is low-normal. What type of thyroid dysfunction is this?', '["Secondary (central) hypothyroidism", "Primary hypothyroidism", "Subclinical hypothyroidism", "Primary hyperthyroidism", "Sick euthyroid syndrome after an acute illness"]', 0, 0, '**Low free T4** with a **low or inappropriately normal TSH** means the pituitary is not responding: **secondary (central) hypothyroidism**. Here the cause is **Sheehan syndrome**, pituitary necrosis after postpartum haemorrhage (failure to lactate, amenorrhoea, hypothyroidism, adrenal insufficiency).

## Thyroid function patterns
| TSH | Free T4 | Interpretation |
|---|---|---|
| **↑** | **↓** | **Primary hypothyroidism** (Hashimoto, iodine deficiency) |
| ↑ | Normal | **Subclinical hypothyroidism** |
| **↓** | **↑** | **Primary hyperthyroidism** (Graves, toxic nodule) |
| ↓ | Normal | Subclinical hyperthyroidism |
| **↓ / normal** | **↓** | **Secondary hypothyroidism** (pituitary) or sick euthyroid |
| ↑ / normal | ↑ | TSH-oma, thyroid hormone resistance |

**Important**: in central hypothyroidism, **check and replace cortisol before thyroxine**, or an adrenal crisis may follow. TSH cannot be used to monitor treatment; use free T4.

> Low T4 + low/normal TSH = central hypothyroidism; replace steroids first.', '{"1": "Primary hypothyroidism gives a **high** TSH as the pituitary responds to low T4.\n\n**Would be correct if** TSH were **raised** with positive anti-TPO antibodies.", "2": "Subclinical hypothyroidism has a high TSH with **normal** T4.\n\n**Would be correct if** **TSH were mildly raised** and free T4 normal.", "3": "Primary hyperthyroidism gives a **high** T4 with suppressed TSH.\n\n**Would be correct if** she had **weight loss, tremor and heat intolerance** with high free T4.", "4": "Sick euthyroid can give this pattern during severe illness, but she has a clear pituitary history and chronic symptoms.\n\n**Would be correct if** the tests were done in **ICU during sepsis** and normalised on recovery."}'),
  ('BCH-0138', 'Biochemistry', 'Clinical biochemistry', 'Adrenal function tests', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 38-year-old woman has central obesity, purple striae, proximal myopathy and hypertension. Late-night salivary cortisol is raised and cortisol is not suppressed by a 1 mg overnight dexamethasone test. ACTH is raised. In a high-dose (8 mg) dexamethasone test, cortisol falls by more than 50%. What is the most likely source?', '["An ectopic ACTH-secreting small cell lung carcinoma", "An adrenal adenoma", "A pituitary ACTH-secreting adenoma (Cushing disease)", "Exogenous glucocorticoid use", "An adrenal carcinoma"]', 2, 2, 'Steps in suspected Cushing syndrome:

```flow
1. Confirm cortisol excess: 1 mg overnight dexamethasone test, late-night salivary cortisol, 24-h urine free cortisol
2. Measure ACTH
   ACTH LOW → adrenal source (adenoma, carcinoma) or exogenous steroids
   ACTH HIGH → pituitary or ectopic
3. High-dose dexamethasone / CRH test / pituitary MRI / inferior petrosal sinus sampling
   Suppresses (> 50%) → PITUITARY (Cushing disease)
   No suppression → ECTOPIC ACTH
```

## Cushing syndrome: telling the source apart
| Source | ACTH | High-dose dex | Clues |
|---|---|---|---|
| **Pituitary adenoma** | ↑ (moderate) | **Suppresses** | Commonest endogenous cause; women |
| **Ectopic ACTH** (small cell lung, carcinoid) | **↑↑** | **No suppression** | **Hypokalaemia**, pigmentation, rapid onset, weight loss |
| **Adrenal adenoma / carcinoma** | **↓** | No suppression | Carcinoma: virilisation |
| **Exogenous steroids** | ↓ | — | **Commonest overall** |

The pituitary adenoma keeps some feedback sensitivity, so a high dose of dexamethasone partly suppresses it.

> High ACTH + suppression on high-dose dex = pituitary Cushing disease.', '{"0": "Ectopic ACTH usually does **not** suppress with high-dose dexamethasone and gives very high ACTH with hypokalaemia.\n\n**Would be correct if** a **smoker** had rapid-onset weakness, **hypokalaemia**, pigmentation and no suppression.", "1": "Adrenal adenomas make cortisol on their own and **suppress ACTH**.\n\n**Would be correct if** **ACTH were low** and CT showed a unilateral adrenal mass.", "3": "Exogenous steroids suppress ACTH and endogenous cortisol.\n\n**Would be correct if** she used **skin-lightening creams or inhalers containing steroids** with **low ACTH**.", "4": "Adrenal carcinoma suppresses ACTH and often causes virilisation from androgen excess.\n\n**Would be correct if** **ACTH were low** with a large adrenal mass and **hirsutism and deepening voice**."}'),
  ('BCH-0139', 'Biochemistry', 'Clinical biochemistry', 'Acid-base', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 68-year-old man with long-standing severe COPD is stable at home. His arterial blood gas on air shows pH 7.37, PaCO2 8.0 kPa (60 mmHg), HCO3- 34 mmol/L and PaO2 7.5 kPa. How should this result be interpreted?', '["Acute respiratory acidosis without compensation", "Chronic respiratory acidosis with renal (metabolic) compensation", "Primary metabolic alkalosis with respiratory compensation", "Mixed metabolic and respiratory acidosis", "Respiratory alkalosis with renal compensation"]', 1, 1, '**High PaCO2** is the primary problem (hypoventilation in COPD) → **respiratory acidosis**. Over days, the kidneys **retain bicarbonate**, bringing pH back to near normal: **chronic, compensated** respiratory acidosis.

## Step-by-step blood gas
```flow
1. pH 7.37: normal-low (acidaemia tendency)
2. PaCO2 ↑ → respiratory acidosis (primary)
3. HCO3- ↑ → metabolic compensation
4. Expected HCO3- rise:
   acute: +1 per 10 mmHg PaCO2 → ~26
   chronic: +3.5-4 per 10 mmHg → 24 + 7 to 8 = 31-32
   Measured 34 → chronic compensation (slight extra alkalosis possible)
```

## Compensation rules
| Primary disorder | Compensation |
|---|---|
| Metabolic acidosis | PaCO2 = 1.5 × HCO3- + 8 (Winter) |
| Metabolic alkalosis | PaCO2 ↑ ~0.7 per 1 HCO3- |
| **Acute** respiratory acidosis | HCO3- ↑ 1 per 10 mmHg |
| **Chronic** respiratory acidosis | HCO3- ↑ **3.5–4** per 10 mmHg |

Compensation **never overcorrects** pH past normal.

**Clinical point**: in CO2 retainers, give **controlled oxygen** (target SpO2 88–92%).

> High CO2 + high HCO3- + near-normal pH = chronic compensated respiratory acidosis.', '{"0": "Acute respiratory acidosis would have a clearly **low pH** with only a small bicarbonate rise.\n\n**Would be correct if** pH were **7.20** with HCO3- around 26 during an acute exacerbation or opioid overdose.", "2": "In primary metabolic alkalosis pH would be **high**, and CO2 rises only modestly.\n\n**Would be correct if** pH were **above 7.45** after prolonged vomiting with a raised HCO3-.", "3": "A mixed acidosis would show high CO2 with a **low or normal** bicarbonate and a low pH.\n\n**Would be correct if** a patient in **cardiac arrest** had high CO2 and lactic acidosis.", "4": "Respiratory alkalosis would show a **low** PaCO2.\n\n**Would be correct if** the patient had **hyperventilation at altitude** with a low PaCO2 and low bicarbonate."}'),
  ('BCH-0140', 'Biochemistry', 'Clinical biochemistry', 'Body fluid analysis', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 20-year-old student has fever, headache, neck stiffness and a petechial rash. Lumbar puncture shows turbid CSF. Which set of CSF results is most typical of his likely diagnosis?', '["High lymphocytes, normal protein, normal glucose", "High lymphocytes, very high protein, low glucose, with a fibrin web", "High neutrophils, high protein, low glucose (CSF:blood ratio below 0.4)", "Normal cells, very high protein (albuminocytological dissociation)", "Normal cells, normal protein, normal glucose with a high opening pressure"]', 2, 2, 'Fever, meningism and a **petechial rash** suggest **meningococcal (bacterial) meningitis**. Bacteria and neutrophils consume glucose, and inflammation breaks the blood-brain barrier, raising protein.

## CSF patterns
| | Cells | Protein | Glucose (CSF:blood) |
|---|---|---|---|
| **Normal** | < 5 lymphocytes | 0.15–0.45 g/L | > 0.6 |
| **Bacterial** | **Neutrophils ↑↑** | **↑** | **↓↓** (< 0.4) |
| **Viral** | **Lymphocytes ↑** | Normal / mildly ↑ | **Normal** |
| **Tuberculous** | **Lymphocytes ↑** | **↑↑** (fibrin web) | **↓** |
| Fungal (cryptococcal) | Lymphocytes | ↑ | ↓; India ink, antigen |
| **Guillain-Barré** | **Normal** | **↑↑** | Normal |
| Idiopathic intracranial hypertension | Normal | Normal / low | Normal; **high opening pressure** |

**Do not delay antibiotics** (IV ceftriaxone) for the LP when meningococcal disease is suspected.

> Bacterial meningitis: neutrophils, high protein, low glucose.', '{"0": "Lymphocytes with normal glucose is the viral meningitis pattern.\n\n**Would be correct if** he had **milder headache and fever without a rash**, typical of enteroviral meningitis.", "1": "Lymphocytes, very high protein and low glucose with a fibrin web suggest tuberculous meningitis.\n\n**Would be correct if** he had **weeks of fever, weight loss and cranial nerve palsies**.", "3": "Albuminocytological dissociation is typical of Guillain-Barré syndrome.\n\n**Would be correct if** he had **ascending weakness and areflexia** after a diarrhoeal illness.", "4": "Normal CSF with a high opening pressure fits idiopathic intracranial hypertension.\n\n**Would be correct if** an **obese young woman** had headaches and papilloedema with normal imaging."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Biochemistry', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BCH-0121' AND 'BCH-0140';

INSERT INTO question_counters (prefix, n) VALUES ('BCH', 140) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 140);
