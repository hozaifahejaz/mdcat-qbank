-- PGET Paper II and FCPS Part 1: Medicine, Gastroenterology and hepatology, 20 questions (MED-0281 to MED-0300).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0281', 'Medicine', 'Gastroenterology and hepatology', 'Glasgow-Blatchford score', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old man had a single small episode of coffee-ground vomiting after drinking alcohol. He is well, pulse 78, systolic BP 132 mmHg, haemoglobin 145 g/L, urea 5.2 mmol/L. He has no melaena, syncope, liver disease or heart failure. What is the most appropriate management?', '["Discharge with outpatient follow-up (Glasgow-Blatchford score 0)", "Emergency endoscopy within 2 hours", "Admit for IV PPI infusion and transfusion", "Start IV terlipressin", "Urgent CT angiography"]', 0, 0, '## Risk scoring in upper GI bleeding

```flow
Upper GI bleed
 -> PRE-endoscopy: GLASGOW-BLATCHFORD score (urea, Hb, systolic BP,
    pulse, melaena, syncope, liver disease, heart failure)
    score 0 (or 1 or less in some guidance) -> outpatient management
    higher -> admit, endoscopy within 24 h
 -> unstable after resuscitation -> endoscopy immediately
 -> POST-endoscopy: full ROCKALL score (rebleeding and mortality)
```

> Key point: a Glasgow-Blatchford score of 0 identifies a low-risk upper GI bleed that can be managed as an outpatient.', '{"1": "Immediate endoscopy is for unstable patients; he is stable with a score of 0.\n\n**Would be correct if** he were still shocked after resuscitation with ongoing haematemesis.", "2": "Pre-endoscopy PPI is not routinely recommended, and transfusion is not needed with Hb 145 g/L.\n\n**Would be correct if** he had a high score, Hb under 70 g/L and active bleeding awaiting endoscopy.", "3": "Terlipressin is for suspected variceal bleeding in liver disease.\n\n**Would be correct if** he had cirrhosis with haematemesis and suspected varices.", "4": "CT angiography locates active bleeding when endoscopy fails or for lower GI bleeding.\n\n**Would be correct if** he had haemodynamically significant bleeding with no source found at endoscopy."}'),
  ('MED-0282', 'Medicine', 'Gastroenterology and hepatology', 'Bleeding peptic ulcer', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old woman on ibuprofen has melaena and Hb 82 g/L. After resuscitation, endoscopy within 24 hours shows a duodenal ulcer with a visible vessel, which is treated with adrenaline injection plus clips. What should be given next?', '["High-dose PPI after endoscopy, stop the NSAID and test for H. pylori", "No PPI because the bleeding has been treated", "Tranexamic acid infusion for 5 days", "IV terlipressin for 5 days", "Restart ibuprofen with a PPI the next day"]', 0, 0, '## Non-variceal upper GI bleed

```flow
Resuscitate -> endoscopy within 24 h
 -> high-risk stigmata (active bleed, visible vessel, adherent clot)
    -> DUAL endoscopic therapy (adrenaline + clips or thermal)
    -> THEN high-dose PPI (e.g. 72 h IV) to stabilise clot
 -> stop NSAIDs; test and treat H. pylori
 -> rebleed -> repeat endoscopy -> interventional radiology -> surgery
```

Tranexamic acid does not reduce death in GI bleeding (HALT-IT) and raises VTE risk.

> Key point: after endoscopic haemostasis of a high-risk ulcer, give high-dose PPI, stop NSAIDs and eradicate H. pylori.', '{"1": "PPI after endoscopic therapy reduces rebleeding in high-risk ulcers.\n\n**Would be correct if** endoscopy had found a clean-based ulcer, where oral PPI and early discharge are fine.", "2": "Tranexamic acid did not reduce mortality in GI bleeding and increased thrombosis.\n\n**Would be correct if** she had major trauma bleeding within 3 hours of injury.", "3": "Terlipressin is for variceal bleeding.\n\n**Would be correct if** endoscopy had shown bleeding oesophageal varices.", "4": "NSAIDs caused the ulcer and should be avoided.\n\n**Would be correct if** she had severe inflammatory arthritis with no alternative, after healing, using a COX-2 inhibitor plus PPI."}'),
  ('MED-0283', 'Medicine', 'Gastroenterology and hepatology', 'Zollinger-Ellison syndrome', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 42-year-old man has recurrent duodenal and jejunal ulcers despite H. pylori eradication, with chronic diarrhoea. His brother had a parathyroid adenoma. Fasting gastrin is very high while off PPI, and gastric pH is 1.5. What is the most likely diagnosis?', '["Pernicious anaemia", "Chronic PPI use", "Medullary thyroid carcinoma", "Gastrinoma as part of MEN1", "Carcinoid syndrome"]', 3, 3, '## Hypergastrinaemia: high acid or low acid?

| Cause | Gastric pH |
|---|---|
| GASTRINOMA (Zollinger-Ellison) | LOW (acidic) |
| Atrophic gastritis / pernicious anaemia | HIGH (achlorhydria) |
| PPI use | HIGH |

```flow
Gastrinoma (duodenum or pancreas) -> excess acid
 -> multiple, distal (jejunal) ulcers, diarrhoea (acid inactivates lipase)
 -> 25% MEN1 (parathyroid, pituitary, pancreas; MENIN gene)
 -> secretin test: gastrin RISES
 -> high-dose PPI, localise (somatostatin receptor PET), resect
```

> Key point: high gastrin with acidic gastric pH and multiple distal ulcers is Zollinger-Ellison syndrome; look for MEN1.', '{"0": "Pernicious anaemia raises gastrin through achlorhydria, so gastric pH would be high and ulcers absent.\n\n**Would be correct if** he had B12 deficiency, intrinsic factor antibodies and a high gastric pH.", "1": "PPIs raise gastrin by lowering acid; he was tested off PPI with very acidic stomach contents.\n\n**Would be correct if** gastrin was raised while taking a PPI with a high gastric pH and no ulcers.", "2": "Medullary thyroid cancer belongs to MEN2 and produces calcitonin, not gastrin.\n\n**Would be correct if** he had a thyroid nodule, high calcitonin and a family history of phaeochromocytoma.", "4": "Carcinoid syndrome causes flushing and diarrhoea via serotonin, not peptic ulcers.\n\n**Would be correct if** he had flushing, wheeze, right heart valve disease and raised urinary 5-HIAA."}'),
  ('MED-0284', 'Medicine', 'Gastroenterology and hepatology', 'Eosinophilic oesophagitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old man with asthma and hay fever has had intermittent solid-food dysphagia for 2 years and once needed endoscopy for a food bolus. Endoscopy shows concentric rings and longitudinal furrows; biopsies show over 15 eosinophils per high-power field. What is the first-line treatment?', '["Laparoscopic Heller myotomy", "High-dose PPI or swallowed topical steroid (budesonide)", "Oesophagectomy", "Pneumatic balloon dilatation as first therapy", "Oral antifungal treatment"]', 1, 1, '## Eosinophilic oesophagitis (EoE)

```flow
Young man, atopy (asthma, eczema, rhinitis)
 -> solid-food dysphagia, FOOD BOLUS impaction
 -> endoscopy: rings ("trachealisation"), furrows, white exudates
 -> biopsy: 15 or more eosinophils/hpf
 -> treat: PPI, swallowed topical steroid (budesonide orodispersible),
    elimination diet; dilatation for strictures; dupilumab if refractory
```

> Key point: EoE in an atopic young man with food bolus is treated first with PPI or swallowed topical steroids.', '{"0": "Myotomy treats achalasia, which shows a dilated oesophagus and failure of LOS relaxation on manometry.\n\n**Would be correct if** manometry showed absent peristalsis and a non-relaxing lower oesophageal sphincter.", "2": "EoE is benign; surgery is not used.\n\n**Would be correct if** biopsy had shown resectable oesophageal adenocarcinoma.", "3": "Dilatation treats a fixed stricture but does not treat the inflammation; drugs come first.\n\n**Would be correct if** he had a tight stricture persisting despite medical therapy.", "4": "Candida oesophagitis shows white plaques with fungal hyphae, not eosinophils.\n\n**Would be correct if** an immunosuppressed patient had odynophagia and plaques with yeast on biopsy."}'),
  ('MED-0285', 'Medicine', 'Gastroenterology and hepatology', 'Dysphagia red flags', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old man has 6 weeks of progressive dysphagia, first to solids and now to soft foods, with 7 kg weight loss. He has long-standing heartburn and smokes. What is the most appropriate first investigation?', '["Barium swallow first, endoscopy only if abnormal", "Urgent upper GI endoscopy with biopsy", "Oesophageal manometry", "8-week trial of PPI then review", "24-hour pH monitoring"]', 1, 1, '## Dysphagia

```flow
Progressive dysphagia SOLIDS then LIQUIDS + weight loss, older age
 -> MECHANICAL obstruction: suspect CANCER
 -> URGENT ENDOSCOPY + biopsy (2-week wait)
 -> CT chest/abdomen +/- PET, endoscopic ultrasound for staging

Dysphagia to solids AND liquids from the start -> motility (achalasia)
 -> endoscopy first, then manometry
```

| Oesophageal cancer | Risk factors | Site |
|---|---|---|
| Adenocarcinoma | GORD, Barrett, obesity | Lower third |
| Squamous | Smoking, alcohol, hot drinks, achalasia | Upper/middle |

> Key point: progressive dysphagia with weight loss needs urgent endoscopy and biopsy.', '{"0": "Endoscopy gives a tissue diagnosis directly; barium alone delays diagnosis.\n\n**Would be correct if** he had suspected high pharyngeal pouch, where blind endoscopy risks perforation.", "2": "Manometry is for motility disorders after a structural cause is excluded.\n\n**Would be correct if** endoscopy were normal and he had dysphagia to solids and liquids from the start.", "3": "A PPI trial delays diagnosis of a probable cancer; alarm features need endoscopy.\n\n**Would be correct if** he were under 55 with uncomplicated reflux and no alarm features.", "4": "pH monitoring confirms reflux when the diagnosis is uncertain, not obstruction.\n\n**Would be correct if** he had PPI-refractory heartburn with a normal endoscopy before anti-reflux surgery."}'),
  ('MED-0286', 'Medicine', 'Gastroenterology and hepatology', 'Alcoholic hepatitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 44-year-old man who drinks heavily has 2 weeks of jaundice, fever 37.9 C and tender hepatomegaly. Bilirubin is 260 micromol/L, AST 180 U/L, ALT 70 U/L, prothrombin time prolonged, and Maddrey discriminant function is 48. Blood, urine and ascitic cultures are negative. What treatment improves short-term survival?', '["Abstinence and nutrition only, no specific drug", "Oral prednisolone 40 mg daily for 28 days", "Empirical IV antibiotics for 6 weeks", "Urgent liver transplant listing now", "N-acetylcysteine as sole treatment"]', 1, 1, '## Severe alcoholic hepatitis

```flow
Heavy drinking -> jaundice, fever, tender liver, AST:ALT over 2
 -> severity: MADDREY DF = 4.6 x (PT prolongation) + bilirubin (mg/dL)
    DF 32 or more (or Glasgow score 9 or more) = SEVERE
 -> exclude infection and GI bleeding
 -> PREDNISOLONE 40 mg for 28 days (improves 28-day survival, STOPAH)
 -> LILLE score at day 7: non-responders stop steroids
 -> abstinence, nutrition, thiamine
```

> Key point: severe alcoholic hepatitis (Maddrey 32 or more) without infection is treated with prednisolone; stop if Lille shows no response.', '{"0": "Supportive care alone is right for mild disease, but his Maddrey score of 48 marks severe disease that benefits from steroids.\n\n**Would be correct if** his Maddrey discriminant function were under 32 (non-severe alcoholic hepatitis).", "2": "Cultures are negative; prolonged antibiotics are not treatment for alcoholic hepatitis.\n\n**Would be correct if** he had culture-proven spontaneous bacterial peritonitis or another infection.", "3": "Transplant usually requires a period of abstinence and is reserved for selected non-responders.\n\n**Would be correct if** he had failed steroids, had a first presentation, strong social support and met a specialist selection programme.", "4": "NAC alone is not proven; it has been tried only alongside steroids.\n\n**Would be correct if** the liver injury were from paracetamol overdose."}'),
  ('MED-0287', 'Medicine', 'Gastroenterology and hepatology', 'NAFLD fibrosis assessment', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 52-year-old woman with type 2 diabetes and BMI 34 has an ALT of 68 U/L and fatty liver on ultrasound. Viral, autoimmune and iron tests are negative and she drinks no alcohol. Her FIB-4 score is 2.1. What is the next step?', '["Transient elastography (FibroScan) or ELF test to assess fibrosis", "Reassure and repeat ALT in 3 years", "Liver biopsy in all patients", "Start ursodeoxycholic acid", "Refer for liver transplant assessment"]', 0, 0, '## Metabolic dysfunction-associated steatotic liver disease (MASLD/NAFLD)

```flow
Fatty liver + metabolic risk, other causes excluded
 -> FIB-4 (age, AST, ALT, platelets)
    under 1.3 -> low risk -> primary care, repeat in 3 years
    1.3 to 2.67 -> INDETERMINATE -> ELASTOGRAPHY or ELF
    over 2.67 -> high risk -> hepatology
 -> treatment: weight loss 7 to 10%, exercise, manage diabetes
    (GLP-1 agonist, pioglitazone), statins safe
```

> Key point: an indeterminate FIB-4 (1.3 to 2.67) needs elastography or ELF to look for advanced fibrosis.', '{"1": "Her FIB-4 is indeterminate, so further testing is needed before reassurance.\n\n**Would be correct if** her FIB-4 were under 1.3.", "2": "Biopsy is invasive and kept for uncertain cases after non-invasive tests.\n\n**Would be correct if** non-invasive tests were discordant or another liver disease was suspected.", "3": "Ursodeoxycholic acid treats primary biliary cholangitis, not fatty liver.\n\n**Would be correct if** she had cholestatic LFTs with positive antimitochondrial antibodies.", "4": "There is no evidence of decompensated cirrhosis.\n\n**Would be correct if** she had cirrhosis with ascites, encephalopathy or a MELD score high enough for listing."}'),
  ('MED-0288', 'Medicine', 'Gastroenterology and hepatology', 'Hepatorenal syndrome', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man with alcohol-related cirrhosis and tense ascites has a rise in creatinine from 90 to 230 micromol/L over 4 days. Urine sodium is under 10 mmol/L, urine sediment is bland and kidney ultrasound is normal. Diuretics were stopped and IV albumin given for 2 days without improvement. He is not shocked and has had no nephrotoxins. What is the best treatment?', '["IV furosemide infusion", "IV normal saline 3 L over 24 hours", "Terlipressin plus IV albumin", "Start ramipril for renal protection", "Ibuprofen for abdominal discomfort"]', 2, 2, '## Hepatorenal syndrome (HRS-AKI)

```flow
Cirrhosis + ascites -> splanchnic vasodilatation
 -> low effective arterial volume -> intense RENAL VASOCONSTRICTION
 -> AKI with: low urine Na, bland sediment, normal ultrasound
 -> criteria: no response after 48 h of diuretic withdrawal + albumin
    (1 g/kg), no shock, no nephrotoxins, no structural kidney disease
 -> treat: TERLIPRESSIN (splanchnic vasoconstrictor) + ALBUMIN
    (noradrenaline in ICU if terlipressin unavailable)
 -> definitive: liver transplant
```

> Key point: HRS-AKI that does not respond to albumin is treated with terlipressin plus albumin.', '{"0": "Diuretics worsen renal hypoperfusion in HRS.\n\n**Would be correct if** he had fluid overload with normal renal function and pulmonary oedema.", "1": "Saline worsens ascites and oedema and does not reverse renal vasoconstriction.\n\n**Would be correct if** his AKI were pre-renal from vomiting and diarrhoea without cirrhosis.", "3": "ACE inhibitors drop BP and worsen kidney function in decompensated cirrhosis.\n\n**Would be correct if** he had diabetic nephropathy with proteinuria and no cirrhosis.", "4": "NSAIDs precipitate renal failure in cirrhosis and are contraindicated.\n\n**Would be correct if** he had musculoskeletal pain with normal kidneys and no liver disease."}'),
  ('MED-0289', 'Medicine', 'Gastroenterology and hepatology', 'Ascites management', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 60-year-old woman with cirrhosis has tense ascites causing breathlessness. Sodium is 134 mmol/L, creatinine normal. Diagnostic tap shows a serum-ascites albumin gradient of 18 g/L and neutrophils 90 cells/mm3. 8 litres are drained by large-volume paracentesis. What should be given?', '["No fluid, because albumin is not needed", "IV normal saline 3 litres", "Prophylactic ciprofloxacin for 2 weeks", "IV furosemide during the drain", "IV human albumin solution, about 8 g per litre drained"]', 0, 4, '## Ascites in cirrhosis

```flow
SAAG 11 g/L or more -> portal hypertension (cirrhosis, heart failure, Budd-Chiari)
SAAG under 11 -> peritoneal cause (TB, cancer, pancreatitis, nephrotic)

Management
 -> salt restriction, SPIRONOLACTONE (+ furosemide)
 -> tense -> LARGE-VOLUME PARACENTESIS
    over 5 L removed -> give 8 g ALBUMIN per litre drained
    (prevents post-paracentesis circulatory dysfunction and AKI)
 -> refractory -> TIPS or transplant
 -> SBP if neutrophils 250 or more/mm3
```

> Key point: after draining more than 5 litres of ascites, give about 8 g of albumin per litre removed.', '{"0": "Without albumin after large-volume drains, circulatory dysfunction and renal failure become more likely.\n\n**Would be correct if** less than 5 litres had been drained.", "1": "Saline is less effective than albumin and adds salt to a salt-overloaded patient.\n\n**Would be correct if** she were hypovolaemic from GI losses and had no ascites.", "2": "Ascitic neutrophils are under 250/mm3, so there is no SBP; routine prophylaxis is not indicated here.\n\n**Would be correct if** she had a previous episode of SBP (long-term secondary prophylaxis) or a variceal bleed.", "3": "IV furosemide during paracentesis worsens circulatory dysfunction.\n\n**Would be correct if** she had acute pulmonary oedema with normal kidneys."}'),
  ('MED-0290', 'Medicine', 'Gastroenterology and hepatology', 'Budd-Chiari syndrome', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman develops right upper quadrant pain, rapidly growing ascites and tender hepatomegaly over 3 weeks. She takes the combined oral contraceptive pill. Doppler ultrasound shows absent flow in the hepatic veins. Blood count shows Hb 175 g/L and platelets 620 x10^9/L. Which test most likely reveals the underlying cause?', '["Antimitochondrial antibody", "Serum ferritin", "Hepatitis B surface antigen", "JAK2 V617F mutation", "Serum caeruloplasmin"]', 3, 3, '## Budd-Chiari syndrome

```flow
Hepatic venous outflow obstruction
 -> triad: ABDOMINAL PAIN + ASCITES + HEPATOMEGALY
 -> caudate lobe hypertrophy (drains directly to IVC)
 -> causes: MYELOPROLIFERATIVE neoplasm (JAK2, often latent),
    PNH, antiphospholipid, factor V Leiden, pregnancy, COCP
 -> Doppler / CT / MRI
 -> anticoagulate, treat cause -> angioplasty/stent -> TIPS -> transplant
```

> Key point: Budd-Chiari with high haemoglobin and platelets suggests a myeloproliferative neoplasm; test for JAK2.', '{"0": "AMA is for primary biliary cholangitis, a slow cholestatic disease of middle-aged women.\n\n**Would be correct if** she had itch, raised ALP and fatigue with normal hepatic veins.", "1": "Ferritin screens for haemochromatosis, which does not cause hepatic vein thrombosis.\n\n**Would be correct if** she had diabetes, bronze skin and raised transferrin saturation.", "2": "Hepatitis B causes hepatitis and cirrhosis, not acute hepatic vein occlusion.\n\n**Would be correct if** she had raised ALT in the thousands after unsafe injections.", "4": "Caeruloplasmin is for Wilson disease, not thrombosis.\n\n**Would be correct if** a young person had liver disease with Kayser-Fleischer rings and tremor."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0291', 'Medicine', 'Gastroenterology and hepatology', 'Chronic pancreatitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old man with 20 years of heavy drinking has recurrent epigastric pain radiating to the back, pale, oily, foul-smelling stools and weight loss. He has recently been diagnosed with diabetes. CT shows pancreatic calcification. Faecal elastase is low. Which treatment best improves his steatorrhoea?', '["Strict low-fat diet with no enzymes", "Octreotide injections", "Oral metronidazole", "Gluten-free diet", "Pancreatic enzyme replacement taken with meals"]', 0, 4, '## Chronic pancreatitis

```flow
Alcohol (commonest), smoking, genetics, autoimmune, hypercalcaemia
 -> recurrent pain, then exocrine and endocrine failure
 -> EXOCRINE: steatorrhoea, low faecal elastase, fat-soluble vitamin deficiency
 -> ENDOCRINE: type 3c diabetes
 -> imaging: CALCIFICATION, duct dilatation
 -> treat: stop alcohol and smoking, analgesia,
    PANCREATIC ENZYME REPLACEMENT (Creon) with meals + PPI,
    vitamins A D E K, insulin
```

> Key point: steatorrhoea in chronic pancreatitis is treated with pancreatic enzymes taken with meals.', '{"0": "Very low-fat diets worsen nutrition; enzymes allow a normal diet.\n\n**Would be correct if** enzymes were already optimised and some fat reduction was advised by a dietitian.", "1": "Octreotide reduces secretions and may worsen malabsorption.\n\n**Would be correct if** he had a pancreatic fistula or a neuroendocrine tumour causing diarrhoea.", "2": "Metronidazole treats bacterial overgrowth or Giardia, not pancreatic insufficiency.\n\n**Would be correct if** he had small bowel bacterial overgrowth confirmed by breath test.", "3": "A gluten-free diet treats coeliac disease.\n\n**Would be correct if** he had positive tissue transglutaminase antibodies and villous atrophy."}'),
  ('MED-0292', 'Medicine', 'Gastroenterology and hepatology', 'Irritable bowel syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old woman has 8 months of abdominal pain relieved by defecation, bloating and alternating loose and hard stools. There is no weight loss, bleeding or nocturnal symptoms, and no family history of bowel cancer or IBD. Examination is normal. Which tests are recommended before making a positive diagnosis of IBS?', '["Colonoscopy with biopsies", "Full blood count, CRP, coeliac serology and faecal calprotectin", "CT abdomen and pelvis", "No tests at all", "Hydrogen breath test and thyroid ultrasound"]', 1, 1, '## Irritable bowel syndrome

```flow
Abdominal pain/discomfort for 6 months + 2 of:
  related to defecation, change in frequency, change in form
 -> check RED FLAGS: age over 60 with change, rectal bleeding, weight loss,
    anaemia, mass, nocturnal symptoms, family history of CRC/IBD
 -> basic tests: FBC, ESR/CRP, COELIAC serology (tTG),
    FAECAL CALPROTECTIN (IBD), CA-125 in women with suggestive symptoms
 -> normal -> positive diagnosis of IBS
 -> diet (low FODMAP), antispasmodics, laxatives or loperamide,
    low-dose tricyclic
```

> Key point: IBS is diagnosed positively once red flags are absent and FBC, CRP, coeliac serology and calprotectin are normal.', '{"0": "Colonoscopy is not routinely needed without red flags.\n\n**Would be correct if** she had rectal bleeding, anaemia or a raised calprotectin.", "2": "CT is not indicated for typical IBS symptoms without alarm features.\n\n**Would be correct if** she had weight loss and a palpable mass.", "3": "A few simple tests are recommended to exclude coeliac disease and IBD, which mimic IBS.\n\n**Would be correct if** coeliac serology and calprotectin had already been done and were normal recently.", "4": "These are not first-line tests for IBS.\n\n**Would be correct if** she had bloating and diarrhoea only after milk products, where a hydrogen breath test could confirm lactose intolerance."}'),
  ('MED-0293', 'Medicine', 'Gastroenterology and hepatology', 'Clostridioides difficile infection', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 75-year-old woman develops 7 watery stools a day, 5 days after a course of co-amoxiclav. Temperature 38.1 C, WCC 13 x10^9/L, creatinine normal. Stool is positive for C. difficile toxin. What is the first-line treatment?', '["IV vancomycin", "Loperamide to reduce stool frequency", "Oral vancomycin for 10 days", "Continue co-amoxiclav and add probiotics", "Oral ciprofloxacin"]', 2, 2, '## C. difficile infection (CDI)

```flow
Antibiotics (clindamycin, co-amoxiclav, cephalosporins, quinolones), PPIs
 -> toxin A/B -> colitis, pseudomembranes
 -> stop the causative antibiotic, isolate, hand washing (spores, not alcohol gel)
 -> first episode: ORAL VANCOMYCIN 125 mg qds 10 days
    (or fidaxomicin)
 -> recurrence within 12 weeks: fidaxomicin
 -> multiple recurrences: faecal microbiota transplant
 -> life-threatening: oral vanc + IV metronidazole, surgery review
```

Severe markers: WCC over 15, creatinine rising, temperature over 38.5, colitis on imaging.

> Key point: first-episode C. difficile infection is treated with oral vancomycin (or fidaxomicin), and the culprit antibiotic is stopped.', '{"0": "IV vancomycin does not reach the colon lumen.\n\n**Would be correct if** she had MRSA bacteraemia.", "1": "Antimotility drugs can precipitate toxic megacolon in CDI.\n\n**Would be correct if** she had simple acute non-infective diarrhoea in a well adult.", "3": "The culprit antibiotic should be stopped, and probiotics do not treat CDI.\n\n**Would be correct if** she still had a serious infection needing antibiotics, where the narrowest agent would be continued.", "4": "Quinolones are a cause of CDI and do not treat it.\n\n**Would be correct if** she had travellers'' diarrhoea with a sensitive organism."}'),
  ('MED-0294', 'Medicine', 'Gastroenterology and hepatology', 'Microscopic colitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 64-year-old woman taking lansoprazole and sertraline has 3 months of watery, non-bloody diarrhoea, including at night. Faecal calprotectin is mildly raised. Colonoscopy looks normal, but biopsies show a thickened subepithelial collagen band. What is the most effective treatment?', '["IV ciclosporin", "Mesalazine enemas", "Oral budesonide, and review lansoprazole and sertraline", "Total colectomy", "Oral vancomycin"]', 2, 2, '## Microscopic colitis (collagenous and lymphocytic)

```flow
Older woman, chronic WATERY diarrhoea, often nocturnal
 -> colonoscopy looks NORMAL -> random biopsies essential
    collagenous: subepithelial collagen band over 10 micrometres
    lymphocytic: intraepithelial lymphocytes over 20 per 100 cells
 -> drug triggers: PPIs, NSAIDs, SSRIs, statins
 -> associations: coeliac, thyroid disease
 -> treat: stop culprit drugs, ORAL BUDESONIDE (most effective)
```

> Key point: microscopic colitis is diagnosed on biopsy of normal-looking colon and treated with budesonide plus stopping culprit drugs.', '{"0": "Ciclosporin is rescue therapy for acute severe ulcerative colitis.\n\n**Would be correct if** she had acute severe UC that failed IV steroids for 3 days.", "1": "Topical mesalazine treats distal ulcerative colitis, not microscopic colitis.\n\n**Would be correct if** she had mild proctitis with bloody diarrhoea.", "3": "Microscopic colitis responds to medical treatment; surgery is not used.\n\n**Would be correct if** she had toxic megacolon or perforation from ulcerative colitis.", "4": "Oral vancomycin treats C. difficile infection.\n\n**Would be correct if** stool had been positive for C. difficile toxin."}'),
  ('MED-0295', 'Medicine', 'Gastroenterology and hepatology', 'Lynch syndrome', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 38-year-old man has a right-sided colon cancer. His mother had endometrial cancer at 46, and his uncle had colon cancer at 45. Tumour immunohistochemistry shows loss of MLH1 and PMS2 staining, and BRAF is not mutated. What is the underlying defect?', '["APC gene mutation", "STK11 mutation", "Germline DNA mismatch repair gene mutation", "BRCA1 mutation", "MUTYH biallelic mutation"]', 2, 2, '## Hereditary colorectal cancer syndromes

| Syndrome | Gene | Clues |
|---|---|---|
| LYNCH (HNPCC) | Mismatch repair (MLH1, MSH2, MSH6, PMS2), autosomal dominant | Right-sided CRC, few polyps, endometrial, ovarian, urinary tract cancers |
| FAP | APC | Hundreds to thousands of polyps, prophylactic colectomy |
| MAP | MUTYH (recessive) | Tens to hundreds of polyps |
| Peutz-Jeghers | STK11 | Hamartomas, lip pigmentation |

```flow
Colorectal cancer -> test all for MMR deficiency (IHC or MSI)
 -> MLH1 loss -> BRAF or MLH1 promoter methylation testing
    (positive = sporadic; negative = probable LYNCH)
 -> germline testing; colonoscopy every 2 years for carriers
```

Amsterdam rule 3-2-1: 3 relatives, 2 generations, 1 under 50.

> Key point: young right-sided colon cancer with endometrial cancer in the family and MMR protein loss = Lynch syndrome.', '{"0": "APC mutations cause FAP, with hundreds of polyps from the teens.\n\n**Would be correct if** colonoscopy showed carpeting of the colon with adenomatous polyps.", "1": "STK11 causes Peutz-Jeghers syndrome.\n\n**Would be correct if** he had hamartomatous small-bowel polyps with intussusception and mucocutaneous pigmentation.", "3": "BRCA1 is linked to breast and ovarian cancer.\n\n**Would be correct if** his relatives had early breast and ovarian cancer.", "4": "MUTYH-associated polyposis is recessive and causes multiple adenomas.\n\n**Would be correct if** he had 50 adenomas and siblings, not parents, were affected."}'),
  ('MED-0296', 'Medicine', 'Gastroenterology and hepatology', 'Acute mesenteric ischaemia', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 76-year-old woman with atrial fibrillation, not anticoagulated, has sudden severe central abdominal pain for 4 hours. She is distressed but the abdomen is soft with only mild tenderness. Lactate is 5.8 mmol/L and WCC 19 x10^9/L. What is the most appropriate investigation?', '["Erect chest X-ray only", "Abdominal ultrasound", "Colonoscopy", "Serum amylase and observe", "CT angiography of the abdomen"]', 0, 4, '## Acute mesenteric ischaemia

```flow
Embolus (AF) or thrombosis (atherosclerosis) of SMA
 -> PAIN OUT OF PROPORTION to examination (early)
 -> raised lactate, leucocytosis, metabolic acidosis
 -> CT ANGIOGRAPHY (diagnostic test of choice)
 -> resuscitate, heparin, broad antibiotics
 -> revascularise (embolectomy/endovascular) + laparotomy to resect
    dead bowel, second-look surgery
```

| Contrast | Ischaemic colitis |
|---|---|
| Small bowel, SMA, severe pain, high mortality | Left colon watershed (splenic flexure), bloody diarrhoea, usually settles |

> Key point: severe pain with a soft abdomen, AF and high lactate is mesenteric ischaemia until CT angiography shows otherwise.', '{"0": "An erect chest X-ray detects perforation but cannot show vessel occlusion.\n\n**Would be correct if** she had peritonitis with suspected perforated ulcer.", "1": "Ultrasound is poor for mesenteric vessels with overlying gas.\n\n**Would be correct if** she had right upper quadrant pain and suspected gallstones.", "2": "Colonoscopy is unsafe and does not assess the small bowel or SMA.\n\n**Would be correct if** she had suspected ischaemic colitis with bloody diarrhoea and was stable.", "3": "Amylase may be mildly raised in ischaemia, and waiting delays surgery while bowel dies.\n\n**Would be correct if** she had suspected acute pancreatitis with epigastric pain radiating to the back."}'),
  ('MED-0297', 'Medicine', 'Gastroenterology and hepatology', 'Uncomplicated diverticulitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man has 2 days of left iliac fossa pain and tenderness, temperature 37.6 C, and CRP 70 mg/L. He is eating, not vomiting, and well enough to be at home. He is not immunosuppressed. CT shows sigmoid diverticulitis with no abscess or perforation. What is the best management?', '["Admit for IV antibiotics and emergency Hartmann procedure", "Colonoscopy this week", "Regular NSAIDs and opioids", "Analgesia (paracetamol), clear fluids and safety-netting; antibiotics only if systemically unwell or high risk", "CT-guided drainage"]', 3, 3, '## Acute diverticulitis

```flow
LIF pain, fever, raised CRP; CT confirms
 -> UNCOMPLICATED, well, immunocompetent
    -> analgesia (paracetamol), fluids; antibiotics not always needed
       (NICE: consider "no antibiotic" if systemically well)
    -> review in 48 h
 -> unwell, comorbid, immunosuppressed -> oral co-amoxiclav
 -> ABSCESS over 3 cm -> CT-guided drainage + IV antibiotics
 -> PERFORATION / faecal peritonitis -> Hartmann procedure
 -> colonoscopy/CT colonography 6 weeks later to exclude cancer
```

Avoid NSAIDs and opioids where possible: both raise the risk of perforation.

> Key point: well patients with uncomplicated diverticulitis can be managed at home with analgesia, often without antibiotics.', '{"0": "Surgery is for perforation with generalised peritonitis.\n\n**Would be correct if** CT showed free air and faecal peritonitis.", "1": "Early colonoscopy during acute inflammation risks perforation; do it after 6 weeks.\n\n**Would be correct if** 6 weeks had passed and the colon had not been assessed recently.", "2": "NSAIDs and opioids are linked to perforation in diverticular disease.\n\n**Would be correct if** he had renal colic, where NSAIDs are first-line analgesia.", "4": "There is no collection to drain.\n\n**Would be correct if** CT showed a pericolic abscess larger than 3 cm."}'),
  ('MED-0298', 'Medicine', 'Gastroenterology and hepatology', 'Carcinoid syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old woman has episodes of facial flushing, watery diarrhoea and wheeze for 6 months. There is a new murmur of tricuspid regurgitation. CT shows multiple liver lesions and a small-bowel mass. Which test best supports the diagnosis?', '["Serum gastrin", "Urinary metanephrines", "Serum calcitonin", "24-hour urinary 5-hydroxyindoleacetic acid (5-HIAA)", "Serum alpha-fetoprotein"]', 3, 3, '## Carcinoid (neuroendocrine) tumour

```flow
Midgut (ileal) neuroendocrine tumour secretes serotonin
 -> liver metabolises it -> no symptoms
 -> LIVER METASTASES release serotonin into the systemic circulation
 -> CARCINOID SYNDROME: flushing, diarrhoea, bronchospasm,
    RIGHT-sided valve fibrosis (tricuspid regurgitation, pulmonary stenosis)
 -> urinary 5-HIAA, chromogranin A, somatostatin receptor PET
 -> octreotide/lanreotide; niacin deficiency (pellagra) possible
```

> Key point: carcinoid syndrome means liver metastases; confirm with raised urinary 5-HIAA.', '{"0": "Gastrin is raised in Zollinger-Ellison syndrome, causing ulcers, not flushing.\n\n**Would be correct if** she had multiple refractory peptic ulcers with diarrhoea.", "1": "Metanephrines diagnose phaeochromocytoma, with paroxysmal hypertension, headache and sweating.\n\n**Would be correct if** her episodes involved pounding headache, palpitations and very high BP.", "2": "Calcitonin is the marker for medullary thyroid cancer.\n\n**Would be correct if** she had a thyroid nodule with diarrhoea and a MEN2 family history.", "4": "AFP is a marker for hepatocellular carcinoma and germ cell tumours.\n\n**Would be correct if** she had cirrhosis with a single new liver mass."}'),
  ('MED-0299', 'Medicine', 'Gastroenterology and hepatology', 'Whipple disease', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old man has 1 year of weight loss, diarrhoea, migratory arthralgia and recently memory problems. Duodenal biopsy shows foamy macrophages in the lamina propria that stain with periodic acid-Schiff (PAS). What is the treatment?', '["Gluten-free diet", "Oral prednisolone", "Anti-TNF therapy", "Pancreatic enzyme replacement", "IV ceftriaxone for 2 weeks, then oral co-trimoxazole for 12 months"]', 0, 4, '## Whipple disease

```flow
Tropheryma whipplei (Gram-positive actinomycete)
 -> middle-aged men
 -> malabsorption (diarrhoea, weight loss), ARTHRALGIA (often first),
    lymphadenopathy, fever, CNS (dementia, oculomasticatory myorhythmia),
    endocarditis (culture-negative)
 -> small bowel biopsy: PAS-positive FOAMY MACROPHAGES, PCR
 -> ceftriaxone (or penicillin) 2 weeks, then CO-TRIMOXAZOLE 1 year
```

> Key point: PAS-positive macrophages in the small bowel = Whipple disease; treat with prolonged antibiotics.', '{"0": "A gluten-free diet treats coeliac disease, which shows villous atrophy and intraepithelial lymphocytes, not PAS-positive macrophages.\n\n**Would be correct if** biopsy showed villous atrophy with positive tTG antibodies.", "1": "Steroids can worsen this infection.\n\n**Would be correct if** he had autoimmune enteropathy or Crohn disease flare.", "2": "Anti-TNF drugs treat inflammatory arthritis and IBD, and would worsen infection; Whipple is sometimes unmasked by them.\n\n**Would be correct if** he had active rheumatoid arthritis failing methotrexate.", "3": "Pancreatic enzymes treat exocrine pancreatic failure.\n\n**Would be correct if** he had low faecal elastase and pancreatic calcification."}'),
  ('MED-0300', 'Medicine', 'Gastroenterology and hepatology', 'Drug-induced cholestasis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old man develops jaundice and itching 3 weeks after finishing a course of co-amoxiclav for a chest infection. ALP is 520 U/L, ALT 90 U/L, bilirubin 110 micromol/L. Ultrasound shows a normal biliary tree with no stones. What is the most likely cause?', '["Co-amoxiclav cholestatic hepatitis", "Choledocholithiasis", "Acute hepatitis A", "Gilbert syndrome", "Haemolysis"]', 0, 0, '## Drug-induced liver injury (DILI)

| Pattern | Drug examples |
|---|---|
| Cholestatic (ALP high) | CO-AMOXICLAV (commonest), flucloxacillin, chlorpromazine, anabolic steroids, COCP |
| Hepatocellular (ALT high) | Paracetamol, isoniazid, rifampicin, valproate, statins |
| Mixed | Phenytoin, carbamazepine |

```flow
Jaundice + cholestatic LFTs + normal ducts on ultrasound
 -> drug history (onset can be weeks AFTER stopping co-amoxiclav)
 -> stop the drug, supportive care, itch relief (cholestyramine)
 -> usually resolves over weeks to months
```

> Key point: co-amoxiclav is the commonest cause of drug-induced cholestasis, and it may appear weeks after the course ends.', '{"1": "A stone in the duct would usually dilate the bile ducts on ultrasound and cause pain.\n\n**Would be correct if** ultrasound showed a dilated common bile duct with colicky pain and fever.", "2": "Hepatitis A causes a hepatocellular pattern with ALT in the hundreds to thousands.\n\n**Would be correct if** ALT were 1,800 U/L after eating street food, with a positive IgM anti-HAV.", "3": "Gilbert causes mild unconjugated hyperbilirubinaemia with normal ALP and no itch.\n\n**Would be correct if** a young man had mild jaundice during fasting with otherwise normal LFTs.", "4": "Haemolysis gives unconjugated bilirubin with normal ALP.\n\n**Would be correct if** he had anaemia, raised LDH, low haptoglobin and reticulocytosis."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0281' AND 'MED-0300';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 300) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 300);
