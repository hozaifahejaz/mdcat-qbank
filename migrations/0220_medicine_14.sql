-- PGET Paper II and FCPS Part 1: Medicine, Respiratory medicine, 20 questions (MED-0261 to MED-0280).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0261', 'Medicine', 'Respiratory medicine', 'Stepping up chronic asthma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 27-year-old woman with asthma uses her salbutamol inhaler 4 times a week and wakes with cough twice a week. She takes low-dose inhaled budesonide twice daily with good technique and adherence. Following current GINA guidance, what is the best next step?', '["Add oral montelukast and keep salbutamol as reliever", "Start a 2-week course of oral prednisolone", "Add long-acting tiotropium alone", "Switch to low-dose budesonide-formoterol as both maintenance and reliever (MART)", "Refer for anti-IgE biologic therapy (omalizumab)"]', 3, 3, '## Adult asthma steps (GINA track 1)

```flow
Steps 1 to 2: as-needed low-dose ICS-formoterol
Step 3: LOW-dose ICS-formoterol MAINTENANCE + RELIEVER (MART)
Step 4: MEDIUM-dose ICS-formoterol MART
Step 5: add LAMA, check phenotype (eosinophils, IgE)
        -> biologic (anti-IL5, anti-IgE, anti-IL4R), specialist care
Before any step up: check technique, adherence, triggers, comorbidity
```

Uncontrolled = daytime symptoms more than twice a week, any night waking, reliever more than twice a week, or activity limitation.

> Key point: uncontrolled asthma on low-dose ICS with good adherence steps up to ICS-formoterol maintenance and reliever therapy.', '{"0": "Montelukast is a less effective add-on than a LABA and carries neuropsychiatric warnings.\n\n**Would be correct if** she could not use inhalers well, or had aspirin-exacerbated respiratory disease with nasal polyps where a leukotriene antagonist helps.", "1": "Oral steroids treat exacerbations; she is uncontrolled, not acutely unwell.\n\n**Would be correct if** she had a moderate acute exacerbation with PEF 50 to 75% of best.", "2": "A LAMA is added only at step 5 on top of ICS-LABA, never alone in asthma.\n\n**Would be correct if** she remained uncontrolled on medium-dose ICS-formoterol MART.", "4": "Biologics are for severe asthma that stays uncontrolled at step 5 despite optimised inhaled therapy; she is only at step 2.\n\n**Would be correct if** she had severe allergic asthma with raised IgE, uncontrolled on high-dose ICS-LABA plus LAMA with good adherence."}'),
  ('MED-0262', 'Medicine', 'Respiratory medicine', 'COPD maintenance inhalers', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old ex-smoker with COPD (FEV1 48% predicted) has had two exacerbations needing oral steroids in the past year despite a LAMA plus LABA inhaler. Blood eosinophils are 0.35 x10^9/L. He has no history of asthma or pneumonia. What is the best change?', '["Start long-term oral prednisolone 10 mg daily", "Stop the LAMA and use LABA + ICS", "Add theophylline as first-line add-on", "Step up to LAMA + LABA + inhaled corticosteroid (triple therapy)", "Start long-term oxygen therapy"]', 3, 3, '## Stable COPD: adding an inhaled steroid

```flow
COPD with exacerbations on LAMA + LABA
 -> blood EOSINOPHILS
    300 or more (0.3 x10^9/L) -> add ICS (triple therapy)
    100 to 299 -> consider ICS if frequent exacerbations
    under 100 -> ICS unlikely to help; consider roflumilast (FEV1 under 50%,
                 chronic bronchitis) or azithromycin (ex-smoker)
```

ICS raises pneumonia risk, so it should be targeted to those with eosinophilia or asthmatic features.

> Key point: COPD patients who still exacerbate on LAMA+LABA with eosinophils 300 or more benefit from adding an inhaled steroid.', '{"0": "Long-term oral steroids cause osteoporosis, diabetes and myopathy without improving COPD outcomes.\n\n**Would be correct if** he had an acute exacerbation needing a 5-day course of prednisolone 30 to 40 mg.", "1": "Removing the LAMA loses bronchodilator benefit; LABA+ICS alone is inferior in COPD.\n\n**Would be correct if** he had asthma-COPD overlap and had never needed a LAMA.", "2": "Theophylline has a narrow therapeutic window and many interactions; it is a late option.\n\n**Would be correct if** he remained symptomatic on triple therapy and could not use inhalers well.", "4": "Oxygen is for chronic hypoxaemia (PaO2 7.3 kPa or less), not for frequent exacerbations.\n\n**Would be correct if** two stable ABGs 3 weeks apart showed PaO2 under 7.3 kPa."}'),
  ('MED-0263', 'Medicine', 'Respiratory medicine', 'Long-term oxygen therapy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old man with severe COPD has been stable for 2 months. Two arterial blood gases on air, 3 weeks apart, show PaO2 7.8 kPa and 7.7 kPa. He has ankle oedema and a raised JVP; haematocrit is 0.56. He stopped smoking a year ago. What is the best advice?', '["No oxygen because PaO2 is above 7.3 kPa", "Long-term oxygen therapy for at least 15 hours a day", "Ambulatory oxygen only during exercise", "Short-burst oxygen for breathlessness at home", "Nocturnal CPAP"]', 1, 1, '## Criteria for LTOT in COPD

```flow
Stable COPD (non-smoker), ABGs on air at least 3 weeks apart
 -> PaO2 under 7.3 kPa -> LTOT
 -> PaO2 7.3 to 8.0 kPa + ONE of:
      secondary polycythaemia
      peripheral oedema / cor pulmonale
      pulmonary hypertension
      nocturnal hypoxaemia
    -> LTOT
 LTOT = at least 15 h/day; improves SURVIVAL
 Smoking is a contraindication (fire risk)
```

> Key point: LTOT is given for PaO2 under 7.3 kPa, or 7.3 to 8 kPa with polycythaemia, oedema or pulmonary hypertension.', '{"0": "The 7.3 kPa cut-off applies only without complications; he has cor pulmonale and polycythaemia.\n\n**Would be correct if** his PaO2 were 7.8 kPa with no oedema, polycythaemia or pulmonary hypertension.", "2": "Ambulatory oxygen alone does not give the 15 hours a day that improves survival.\n\n**Would be correct if** he were already on LTOT and wanted to stay mobile outside the home, or had exercise desaturation alone.", "3": "Short-burst oxygen has no survival benefit and is no longer recommended.\n\n**Would be correct if** the question were about a palliative patient with breathlessness where oxygen gave subjective relief (with a fan tried first).", "4": "CPAP treats obstructive sleep apnoea, not daytime hypoxaemia from COPD.\n\n**Would be correct if** he had an overlap syndrome with loud snoring, daytime sleepiness and apnoeas on a sleep study."}'),
  ('MED-0264', 'Medicine', 'Respiratory medicine', 'Light''s criteria', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man has a unilateral pleural effusion. Pleural fluid protein is 32 g/L (serum 64 g/L) and pleural LDH is 260 U/L (serum 300 U/L; upper limit of normal 240 U/L). How should the fluid be classified?', '["Transudate, because pleural protein is under 35 g/L", "Transudate, because the protein ratio is exactly 0.5", "Exudate only if the glucose is low", "It cannot be classified without a pleural biopsy", "Exudate, because the pleural/serum LDH ratio is over 0.6"]', 0, 4, '## Light''s criteria

An effusion is an EXUDATE if ANY one is met:

| Criterion | This patient |
|---|---|
| Pleural/serum protein over 0.5 | 32/64 = 0.5 (not over) |
| Pleural/serum LDH over 0.6 | 260/300 = 0.87 (met) |
| Pleural LDH over two-thirds the upper limit of serum normal | 260 over 160 (met) |

```flow
Protein 25 to 35 g/L (borderline) -> apply Light''s criteria
 Transudate: heart failure, cirrhosis, nephrotic syndrome, hypothyroidism
 Exudate: infection, malignancy, TB, PE, rheumatoid, pancreatitis
```

> Key point: one positive Light''s criterion makes an effusion an exudate.', '{"0": "A protein below 35 g/L is only borderline; Light''s criteria must be applied, and the LDH criteria are met.\n\n**Would be correct if** the pleural protein were 18 g/L in a patient with known heart failure and none of Light''s criteria were met.", "1": "The protein ratio is not OVER 0.5, but only one criterion needs to be met, and both LDH criteria are.\n\n**Would be correct if** the LDH ratio were under 0.6 and pleural LDH under two-thirds the upper limit of normal.", "2": "Glucose helps find the cause of an exudate (low in empyema, rheumatoid, TB, malignancy) but is not used to classify it.\n\n**Would be correct if** the question asked which exudates typically have very low glucose, such as rheumatoid effusion.", "3": "Biochemistry classifies the fluid; biopsy is for finding the cause of an undiagnosed exudate.\n\n**Would be correct if** cytology had been negative twice in a suspected malignant or tuberculous effusion."}'),
  ('MED-0265', 'Medicine', 'Respiratory medicine', 'Complicated parapneumonic effusion', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old man treated for 5 days for right lower lobe pneumonia still has fever. Chest X-ray shows a moderate right pleural effusion. Ultrasound-guided aspiration yields cloudy fluid with pH 7.05 and glucose 1.8 mmol/L; Gram stain is negative. What is the next step?', '["Continue antibiotics alone and repeat X-ray in 1 week", "Repeated therapeutic aspirations each day", "Insert a chest drain and continue antibiotics", "Immediate thoracotomy and decortication", "Switch to oral antibiotics and discharge"]', 2, 2, '## Parapneumonic effusion

```flow
Effusion with pneumonia -> diagnostic tap (ultrasound-guided)
 -> FRANK PUS or positive Gram stain/culture -> EMPYEMA -> drain
 -> pH under 7.2 (or glucose under 3.3 mmol/L) -> COMPLICATED -> DRAIN
 -> pH 7.2 or more, clear -> simple -> antibiotics alone
Poor drainage / loculated -> intrapleural tPA + DNase (MIST-2)
 -> still failing -> VATS decortication
```

Antibiotics for 2 to 6 weeks, covering anaerobes (e.g. co-amoxiclav).

> Key point: a parapneumonic effusion with pH under 7.2 needs a chest drain even if the Gram stain is negative.', '{"0": "A pleural pH under 7.2 predicts failure of antibiotics alone; the fluid must be drained.\n\n**Would be correct if** the effusion were small with clear fluid and pH 7.4 (simple parapneumonic effusion).", "1": "Daily aspirations are less effective than a drain for infected fluid.\n\n**Would be correct if** this were a recurrent malignant effusion in a patient not fit for a drain, aspirated for symptom relief.", "3": "Surgery comes after failed drainage with intrapleural enzymes.\n\n**Would be correct if** he still had sepsis and a loculated collection despite a drain and tPA-DNase for several days.", "4": "He has ongoing sepsis from undrained infected fluid; discharge is unsafe.\n\n**Would be correct if** the effusion had resolved, fever had settled and CRP was falling after drainage."}'),
  ('MED-0266', 'Medicine', 'Respiratory medicine', 'Hypersensitivity pneumonitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old man who keeps pigeons on his roof in Lahore has had fever, cough and breathlessness 4 to 6 hours after cleaning the lofts, settling in 2 days, for several months. Crackles are heard at both bases. HRCT shows centrilobular ground-glass nodules and mosaic attenuation in the upper and mid zones. What is the most important step in management?', '["Avoid exposure to the birds and their droppings", "Start inhaled corticosteroids and continue bird keeping", "Start pirfenidone", "Long-term azithromycin", "Desensitisation injections to bird proteins"]', 0, 0, '## Hypersensitivity pneumonitis (extrinsic allergic alveolitis)

| Antigen | Disease |
|---|---|
| Bird droppings/feathers | Bird fancier''s lung |
| Mouldy hay (thermophilic actinomycetes) | Farmer''s lung |
| Mouldy sugar cane (bagasse) | Bagassosis |
| Mushroom compost | Mushroom worker''s lung |

```flow
Inhaled organic antigen -> type III (acute) + type IV (chronic) reaction
 -> acute: fever, cough, crackles 4 to 8 h after exposure
 -> HRCT: centrilobular nodules, ground glass, air trapping
 -> BAL lymphocytosis; serum precipitins support exposure
 -> treat: ANTIGEN AVOIDANCE (key), oral steroids if severe
 -> continued exposure -> fibrosis (upper zone)
```

> Key point: the cornerstone of hypersensitivity pneumonitis treatment is removal from the antigen.', '{"1": "Inhaled steroids do not reach the alveolar inflammation, and ongoing exposure leads to fibrosis.\n\n**Would be correct if** he had asthma triggered by allergens, with wheeze and reversible airflow obstruction.", "2": "Pirfenidone is an antifibrotic for idiopathic pulmonary fibrosis.\n\n**Would be correct if** HRCT showed basal subpleural honeycombing (UIP pattern) with no exposure history.", "3": "Macrolides are for frequent exacerbations of bronchiectasis or COPD.\n\n**Would be correct if** he had non-CF bronchiectasis with three or more exacerbations a year.", "4": "Desensitisation has no role in hypersensitivity pneumonitis.\n\n**Would be correct if** he had severe allergic rhinitis or venom allergy suitable for immunotherapy."}'),
  ('MED-0267', 'Medicine', 'Respiratory medicine', 'Mesothelioma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old retired shipyard worker has chest wall pain and breathlessness. CT shows a unilateral pleural effusion with nodular, circumferential pleural thickening extending onto the mediastinal pleura. Pleural fluid cytology is inconclusive. What is the best way to confirm the diagnosis?', '["Repeat pleural fluid cytology", "Thoracoscopic (or CT-guided) pleural biopsy", "Serum CEA", "Sputum cytology", "Bronchoscopy with lavage"]', 1, 1, '## Asbestos and the pleura

| Exposure | Result |
|---|---|
| Pleural plaques | Benign, calcified, commonest, no treatment |
| Diffuse pleural thickening | Restrictive defect |
| Asbestosis | Lower-zone fibrosis |
| Lung cancer | Risk multiplied by smoking |
| MESOTHELIOMA | Malignant; latency 30 to 40 years; crocidolite (blue) worst |

```flow
Suspected mesothelioma (effusion + nodular/mediastinal pleural thickening)
 -> cytology often negative
 -> HISTOLOGY needed: thoracoscopic or CT-guided pleural biopsy
 -> poor prognosis (about 1 year); chemo/immunotherapy, talc pleurodesis
 -> compensation: industrial injury claim
```

> Key point: mesothelioma needs a pleural biopsy for diagnosis; cytology is often non-diagnostic.', '{"0": "Repeat cytology has a low yield in mesothelioma; histology is needed.\n\n**Would be correct if** the suspected cause were metastatic adenocarcinoma, where a second cytology sample raises the yield.", "2": "CEA is a non-specific tumour marker and cannot diagnose mesothelioma.\n\n**Would be correct if** the question were about follow-up of treated colorectal cancer.", "3": "Mesothelioma is a pleural tumour and does not shed cells into sputum.\n\n**Would be correct if** he had a central squamous cell lung cancer with haemoptysis and could not have bronchoscopy.", "4": "Bronchoscopy samples the airways, not the pleura.\n\n**Would be correct if** CT showed a central endobronchial mass or a suspected airway tumour."}'),
  ('MED-0268', 'Medicine', 'Respiratory medicine', 'Pneumocystis pneumonia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old man with newly diagnosed HIV (CD4 count 80 cells/mm3) has 3 weeks of dry cough and exertional breathlessness. SpO2 is 94% at rest and falls to 84% on walking. Chest X-ray shows bilateral perihilar ground-glass shadowing. PaO2 on air is 8.2 kPa. What is the best treatment?', '["Co-trimoxazole alone, no steroids", "IV ceftriaxone and azithromycin", "Start antiretroviral therapy today and give no antimicrobial", "Oral fluconazole", "High-dose co-trimoxazole with oral prednisolone"]', 0, 4, '## Pneumocystis jirovecii pneumonia (PCP)

```flow
HIV with CD4 under 200 -> subacute dry cough, exertional DESATURATION
 -> X-ray: bilateral perihilar ground glass (may be normal)
 -> induced sputum / BAL: silver stain or PCR
 -> treat: high-dose CO-TRIMOXAZOLE for 21 days
    + PREDNISOLONE if PaO2 under 9.3 kPa (or A-a gradient 4.7 kPa or more)
 -> then secondary prophylaxis until CD4 over 200
 -> start ART within 2 weeks
```

Pneumothorax is a recognised complication.

> Key point: PCP with PaO2 under 9.3 kPa needs steroids alongside co-trimoxazole to reduce mortality.', '{"0": "His PaO2 is under 9.3 kPa, so adding steroids reduces death and need for ventilation.\n\n**Would be correct if** he had mild PCP with PaO2 over 9.3 kPa on air.", "1": "This treats community-acquired pneumonia, which has a shorter, febrile course and lobar shadowing.\n\n**Would be correct if** he had acute fever, purulent sputum and lobar consolidation.", "2": "ART alone does not treat an active opportunistic infection and may cause IRIS if started without treating it.\n\n**Would be correct if** he had no opportunistic infection and had just been diagnosed with HIV.", "3": "Pneumocystis is a fungus but lacks ergosterol, so azoles do not work.\n\n**Would be correct if** he had oesophageal candidiasis or cryptococcal meningitis consolidation therapy."}'),
  ('MED-0269', 'Medicine', 'Respiratory medicine', 'Legionella pneumonia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old man returns from a hotel stay with fever 39.5 C, dry cough, confusion, diarrhoea and right lower lobe consolidation. Sodium is 126 mmol/L and ALT is raised. Which test most quickly supports the likely diagnosis?', '["Sputum Ziehl-Neelsen stain", "Cold agglutinins", "Urinary antigen test", "Blood film for parasites", "Serum antistreptolysin O titre"]', 2, 2, '## Legionnaires'' disease

```flow
Legionella pneumophila in water systems (air conditioning, hotels, spas)
 -> inhaled aerosol (no person-to-person spread)
 -> high fever, dry cough, CONFUSION, DIARRHOEA
 -> HYPONATRAEMIA, raised LFTs, lymphopenia
 -> URINARY ANTIGEN (serogroup 1) = rapid diagnosis
 -> culture on buffered charcoal yeast extract
 -> treat: macrolide (clarithromycin) or fluoroquinolone
```

> Key point: pneumonia with hyponatraemia, confusion, diarrhoea and a travel/water source suggests Legionella; confirm with urinary antigen.', '{"0": "Ziehl-Neelsen detects acid-fast bacilli; Legionella is a Gram-negative rod that stains poorly.\n\n**Would be correct if** he had weeks of cough, night sweats, weight loss and upper-lobe cavitation (TB).", "1": "Cold agglutinins point to Mycoplasma, usually in young adults, with haemolysis and milder illness.\n\n**Would be correct if** a student had atypical pneumonia, haemolytic anaemia and erythema multiforme.", "3": "A blood film suits malaria in a febrile traveller, but lobar pneumonia with hyponatraemia fits Legionella.\n\n**Would be correct if** he had returned from a malaria-endemic area with fever and no focal source.", "4": "ASO titre supports recent streptococcal throat infection (rheumatic fever, glomerulonephritis), not pneumonia.\n\n**Would be correct if** a child had haematuria 2 weeks after a sore throat."}'),
  ('MED-0270', 'Medicine', 'Respiratory medicine', 'Silicosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old stone crusher from a quarry has progressive breathlessness. Chest X-ray shows multiple small upper-zone nodules and eggshell calcification of the hilar lymph nodes. Which complication is he at particularly high risk of?', '["Mesothelioma", "Pulmonary tuberculosis", "Pneumocystis pneumonia", "Pulmonary embolism", "Allergic bronchopulmonary aspergillosis"]', 1, 1, '## Silicosis

```flow
Inhaled crystalline silica (quarrying, stone cutting, sandblasting, mining)
 -> macrophages ingest silica -> die -> fibrosis
 -> UPPER-ZONE nodules, EGGSHELL calcification of hilar nodes
 -> progressive massive fibrosis
 -> silica impairs macrophage killing -> TUBERCULOSIS risk up (about 3x)
    + lung cancer, autoimmune disease (Caplan with RA)
```

| Upper-zone fibrosis | Lower-zone fibrosis |
|---|---|
| Silicosis, coal workers'', TB, sarcoid, ankylosing spondylitis, EAA, ABPA | IPF, asbestosis, connective tissue disease, drugs (methotrexate, amiodarone) |

> Key point: silicosis strongly predisposes to TB; screen and treat latent TB.', '{"0": "Mesothelioma is caused by asbestos, not silica.\n\n**Would be correct if** he had worked with asbestos insulation and had pleural plaques.", "2": "PCP occurs in severe immunosuppression such as HIV with low CD4, not silicosis.\n\n**Would be correct if** he had HIV with a CD4 count under 200.", "3": "Silicosis is not a recognised cause of venous thromboembolism.\n\n**Would be correct if** he had recent surgery, immobility or active cancer.", "4": "ABPA complicates asthma and cystic fibrosis.\n\n**Would be correct if** he had poorly controlled asthma, eosinophilia, high IgE and central bronchiectasis."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0271', 'Medicine', 'Respiratory medicine', 'Cystic fibrosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 19-year-old with cystic fibrosis has had Pseudomonas aeruginosa grown from sputum on three occasions in the past year. He is F508del homozygous. Which long-term treatment most directly targets the underlying defect?', '["Nebulised tobramycin", "Pancreatic enzyme replacement", "Nebulised dornase alfa", "Long-term oral prednisolone", "Elexacaftor-tezacaftor-ivacaftor (CFTR modulator)"]', 0, 4, '## Cystic fibrosis

```flow
CFTR gene (chromosome 7), autosomal recessive; F508del commonest
 -> misfolded chloride channel -> thick secretions
 -> lungs: infection (S aureus early, PSEUDOMONAS later, B cepacia), bronchiectasis
 -> pancreas: malabsorption, CF diabetes
 -> gut: meconium ileus, DIOS; liver: cirrhosis; male infertility (absent vas)
 -> diagnosis: sweat chloride 60 mmol/L or more, genotype
```

| Treatment | Target |
|---|---|
| CFTR modulators (elexacaftor-tezacaftor-ivacaftor) | The defective protein itself |
| Dornase alfa, hypertonic saline | Mucus |
| Nebulised tobramycin/colistin | Chronic Pseudomonas |
| Creon, fat-soluble vitamins (A, D, E, K) | Pancreatic insufficiency |

> Key point: CFTR modulators correct the defective channel and transform outcomes in F508del cystic fibrosis.', '{"0": "Nebulised tobramycin suppresses chronic Pseudomonas but does not correct the CFTR defect.\n\n**Would be correct if** the question asked for treatment of chronic Pseudomonas colonisation in CF.", "1": "Pancreatic enzymes treat malabsorption, a consequence of CF, not its cause.\n\n**Would be correct if** he had steatorrhoea and low faecal elastase.", "2": "Dornase alfa breaks down DNA in sputum to thin secretions; it is supportive.\n\n**Would be correct if** the question asked how to reduce sputum viscosity and improve clearance.", "3": "Long-term oral steroids cause growth and bone problems and are not standard CF treatment.\n\n**Would be correct if** he developed allergic bronchopulmonary aspergillosis complicating his CF."}'),
  ('MED-0272', 'Medicine', 'Respiratory medicine', 'Granulomatosis with polyangiitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 46-year-old man has 2 months of bloody nasal crusting, sinusitis and haemoptysis. Urine dipstick shows blood 3+ and protein 2+, and creatinine has risen to 260 micromol/L. CT chest shows multiple cavitating nodules. Which antibody is most likely positive?', '["c-ANCA against proteinase 3 (PR3)", "p-ANCA against myeloperoxidase (MPO)", "Anti-glomerular basement membrane antibody", "Anti-double-stranded DNA", "Anti-cyclic citrullinated peptide"]', 0, 0, '## Pulmonary-renal syndromes

| Disease | Upper airway | Lung | Antibody |
|---|---|---|---|
| GPA (Wegener''s) | YES: sinusitis, epistaxis, saddle nose | Cavitating nodules | c-ANCA (PR3) |
| Microscopic polyangiitis | No | Alveolar haemorrhage | p-ANCA (MPO) |
| EGPA (Churg-Strauss) | Polyps, asthma | Infiltrates, eosinophilia | p-ANCA (MPO) in 40% |
| Goodpasture (anti-GBM) | No | Alveolar haemorrhage | Anti-GBM, linear IgG |

```flow
GPA with organ threat (renal failure)
 -> induction: steroids + RITUXIMAB or cyclophosphamide
    (plasma exchange considered if severe)
 -> maintenance: rituximab or azathioprine
```

> Key point: upper airway disease, cavitating lung nodules and glomerulonephritis = GPA with PR3 c-ANCA.', '{"1": "MPO p-ANCA fits microscopic polyangiitis, which lacks upper airway disease and cavitating nodules.\n\n**Would be correct if** he had alveolar haemorrhage and glomerulonephritis without sinus or nasal involvement.", "2": "Anti-GBM disease causes lung haemorrhage and nephritis but not sinusitis or cavitating nodules.\n\n**Would be correct if** a young male smoker had haemoptysis and rapidly progressive GN with linear IgG on biopsy.", "3": "Anti-dsDNA fits SLE, which rarely causes cavitating nodules or destructive sinus disease.\n\n**Would be correct if** a young woman had rash, arthritis, low complement and lupus nephritis.", "4": "Anti-CCP is specific for rheumatoid arthritis.\n\n**Would be correct if** she had symmetrical small-joint polyarthritis with rheumatoid nodules in the lungs."}'),
  ('MED-0273', 'Medicine', 'Respiratory medicine', 'Superior vena cava obstruction', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old smoker has 2 weeks of facial swelling, headache worse on bending and distended non-pulsatile neck veins with dilated veins over the upper chest. He is mildly breathless but has no stridor. CT shows a right paratracheal mass compressing the superior vena cava. No tissue diagnosis has been made. What is the most appropriate next step?', '["Immediate radiotherapy before any biopsy", "Start IV heparin as the definitive treatment", "Urgent median sternotomy", "Furosemide and discharge", "Obtain a tissue diagnosis promptly, with SVC stenting for severe symptoms"]', 0, 4, '## SVC obstruction

```flow
Cause: lung cancer (small cell, squamous), lymphoma, thrombus (lines)
 -> facial/arm swelling, headache, distended neck and chest veins,
    Pemberton sign (raising arms -> facial plethora)
 -> CT with contrast
 -> STRIDOR / laryngeal oedema -> emergency STENT
 -> otherwise: urgent TISSUE DIAGNOSIS first
       small cell / lymphoma -> chemotherapy (very responsive)
       NSCLC -> stent + radiotherapy
 -> dexamethasone often given; anticoagulate if thrombus
```

Radiotherapy before biopsy can spoil the histology, especially in lymphoma.

> Key point: in SVCO without stridor, get a tissue diagnosis first; stenting gives fastest symptom relief.', '{"0": "Radiotherapy before biopsy may make histology unreadable, especially lymphoma, and stenting relieves symptoms faster.\n\n**Would be correct if** histology already showed non-small cell lung cancer and stenting was unavailable.", "1": "Anticoagulation alone does not relieve extrinsic tumour compression.\n\n**Would be correct if** SVCO were due to thrombus around a central venous catheter.", "2": "Open surgery is rarely used for malignant SVCO.\n\n**Would be correct if** he had a benign cause such as a resectable thymoma or fibrosing mediastinitis not suitable for stenting.", "3": "Diuretics do not relieve the obstruction, and discharge without diagnosis is unsafe.\n\n**Would be correct if** the swelling were from right heart failure with fluid overload."}'),
  ('MED-0274', 'Medicine', 'Respiratory medicine', 'Pancoast tumour', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old smoker has 4 months of severe right shoulder pain radiating down the inner arm to the little finger, with wasting of the small hand muscles. On the same side there is a small pupil, ptosis and reduced sweating of the face. What is the most likely cause?', '["Cervical rib", "C6 radiculopathy from disc prolapse", "Apical lung tumour invading the lower brachial plexus and sympathetic chain", "Carpal tunnel syndrome", "Lateral medullary syndrome"]', 2, 2, '## Pancoast (superior sulcus) tumour

```flow
Apical NSCLC (often squamous)
 -> invades LOWER BRACHIAL PLEXUS (C8, T1)
     -> shoulder/arm pain along ulnar side, small hand muscle wasting
 -> invades SYMPATHETIC CHAIN / stellate ganglion
     -> HORNER: miosis, partial ptosis, anhidrosis (same side)
 -> may erode ribs and vertebrae
 -> MRI for plexus; treat: chemoradiotherapy then surgery
```

> Key point: shoulder pain, C8/T1 weakness and Horner syndrome in a smoker = Pancoast tumour.', '{"0": "A cervical rib can compress the lower plexus but does not cause Horner syndrome.\n\n**Would be correct if** a young woman had C8/T1 symptoms and vascular changes in the hand on raising the arm, with no Horner syndrome.", "1": "C6 root lesions affect the thumb side and biceps/brachioradialis, not small hand muscles or the sympathetic chain.\n\n**Would be correct if** he had neck pain with numbness of the thumb and a reduced biceps reflex.", "3": "Carpal tunnel causes median nerve symptoms in the hand, sparing the little finger.\n\n**Would be correct if** she had night-time tingling of the thumb, index and middle fingers with thenar wasting.", "4": "Lateral medullary syndrome causes Horner with vertigo, ataxia and crossed sensory loss, not arm pain and hand wasting.\n\n**Would be correct if** he had sudden vertigo, dysphagia, ipsilateral facial and contralateral body pain-temperature loss."}'),
  ('MED-0275', 'Medicine', 'Respiratory medicine', 'Small cell lung cancer and SIADH', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 64-year-old heavy smoker has confusion. He is clinically euvolaemic. Sodium is 121 mmol/L, serum osmolality 254 mOsm/kg, urine osmolality 480 mOsm/kg and urine sodium 45 mmol/L. Thyroid and cortisol tests are normal. Chest X-ray shows a hilar mass. Which lung cancer type is most likely?', '["Squamous cell carcinoma", "Adenocarcinoma", "Small cell carcinoma", "Carcinoid tumour", "Large cell carcinoma"]', 2, 2, '## Paraneoplastic syndromes of lung cancer

| Syndrome | Cancer type |
|---|---|
| SIADH, ectopic ACTH (Cushing), Lambert-Eaton | SMALL CELL |
| Hypercalcaemia (PTHrP) | SQUAMOUS |
| Hypertrophic pulmonary osteoarthropathy, gynaecomastia | Adenocarcinoma |
| Carcinoid syndrome (with liver metastases) | Carcinoid |

```flow
Hyponatraemia, euvolaemic, urine osm over 100, urine Na over 30,
normal thyroid + cortisol -> SIADH
 -> fluid restriction first; tolvaptan or demeclocycline if needed
 -> treat the cause (chemotherapy for small cell)
 -> correct no faster than 10 mmol/L in 24 h (osmotic demyelination)
```

> Key point: SIADH from a central hilar mass in a smoker points to small cell lung cancer.', '{"0": "Squamous cell carcinoma causes hypercalcaemia via PTHrP, not usually SIADH.\n\n**Would be correct if** he had a central cavitating mass with high calcium and low PTH.", "1": "Adenocarcinoma is peripheral and linked to HPOA, not typically SIADH.\n\n**Would be correct if** a non-smoking woman had a peripheral mass with clubbing and wrist pain.", "3": "Bronchial carcinoids cause wheeze and haemoptysis in younger people; SIADH is rare.\n\n**Would be correct if** a young adult had a slow-growing endobronchial mass with recurrent pneumonia.", "4": "Large cell carcinoma is linked to gynaecomastia (beta-hCG) rather than SIADH.\n\n**Would be correct if** a smoker had a large peripheral mass and gynaecomastia."}'),
  ('MED-0276', 'Medicine', 'Respiratory medicine', 'Latent TB in a household contact', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old woman lives with her brother, who has smear-positive drug-sensitive pulmonary TB. She is well, with a normal chest X-ray and no symptoms, but her interferon-gamma release assay is positive. Liver tests are normal. What is the best management?', '["Full 6-month four-drug TB treatment", "No treatment, repeat chest X-ray in a year", "BCG vaccination", "Preventive therapy, e.g. 3 months of isoniazid plus rifampicin (or 6 months isoniazid)", "Isoniazid plus rifampicin only if sputum is positive"]', 3, 3, '## Latent TB infection (LTBI)

```flow
Contact of infectious TB
 -> SYMPTOMS + CHEST X-RAY to exclude active disease
    active -> full treatment (2HRZE + 4HR)
    no active disease -> test (IGRA or tuberculin skin test)
       positive -> PREVENTIVE THERAPY:
          3HR (isoniazid + rifampicin, 3 months)
          6H or 9H (isoniazid, with pyridoxine)
          3HP (weekly rifapentine + isoniazid) where available
          4R (rifampicin alone)
```

Children under 5 and people with HIV who are contacts get preventive therapy even without a test.

> Key point: a positive IGRA with a normal chest X-ray and no symptoms is latent TB and is treated with preventive therapy, not full treatment.', '{"0": "Four-drug therapy is for ACTIVE TB; she has no symptoms and a normal X-ray.\n\n**Would be correct if** she had cough, fever, weight loss or an abnormal chest X-ray with positive sputum.", "1": "Untreated LTBI in a recent contact has the highest risk of progressing to active disease in the first 2 years.\n\n**Would be correct if** she were over the local age cut-off with significant liver disease and chose monitoring after discussion.", "2": "BCG does not treat existing infection and adds little in adults who are already infected.\n\n**Would be correct if** she were an unvaccinated IGRA-negative newborn or health worker at high risk of exposure.", "4": "Sputum testing is for symptomatic people; she is asymptomatic with a normal X-ray, and LTBI is treated regardless of sputum.\n\n**Would be correct if** she had symptoms, where sputum would guide diagnosis of active TB."}'),
  ('MED-0277', 'Medicine', 'Respiratory medicine', 'Massive haemoptysis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 42-year-old man with old cavitating TB in the left upper lobe coughs up about 300 mL of fresh blood over an hour. SpO2 is 91% on oxygen, BP 104/70 mmHg. He is protecting his airway. While resuscitation is under way, how should he be positioned and what is the definitive treatment most likely to be?', '["Lie on the right side; bronchial artery embolisation", "Lie on the left side; bronchial artery embolisation", "Lie flat on the back; IV vitamin K", "Sit upright; nebulised salbutamol", "Lie on the left side; restart anti-TB therapy alone"]', 1, 1, '## Massive haemoptysis

```flow
More than 100 to 600 mL in 24 h, or any amount threatening the airway
 -> ABC, high-flow O2, large-bore access, crossmatch, correct clotting
 -> lie with the BLEEDING SIDE DOWN (protects the good lung)
 -> IV tranexamic acid often given
 -> CT angiography to locate the source
 -> BRONCHIAL ARTERY EMBOLISATION (source: systemic bronchial arteries)
 -> failing: rigid bronchoscopy, selective intubation of the good lung,
    surgical resection
```

Common causes: TB and its cavities (Rasmussen aneurysm, aspergilloma), bronchiectasis, lung cancer.

> Key point: in massive haemoptysis lie the patient bleeding-side down and control the bronchial artery by embolisation.', '{"0": "Lying right side down lets blood from the left lung spill into the healthy right lung.\n\n**Would be correct if** the bleeding source were in the RIGHT lung.", "2": "Supine positioning lets blood spread to both lungs; vitamin K does not stop bronchial artery bleeding.\n\n**Would be correct if** he had warfarin over-anticoagulation with minor bleeding.", "3": "Bronchodilators do not stop bleeding, and sitting upright does not protect the good lung.\n\n**Would be correct if** he had acute bronchospasm from asthma.", "4": "Old TB cavities bleed from eroded vessels; anti-TB drugs do not stop acute bleeding, and the TB may not be active.\n\n**Would be correct if** sputum showed active TB and the haemoptysis were minor streaking."}'),
  ('MED-0278', 'Medicine', 'Respiratory medicine', 'Lung abscess', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 48-year-old man with alcohol dependence and poor dentition was found intoxicated a week ago. He now has fever, foul-smelling purulent sputum and a cavity with an air-fluid level in the posterior segment of the right upper lobe. What is the best treatment?', '["Prolonged antibiotics covering anaerobes, e.g. co-amoxiclav", "Anti-TB four-drug therapy without further tests", "Immediate lobectomy", "Oral amoxicillin for 5 days", "IV fluconazole"]', 0, 0, '## Aspiration lung abscess

```flow
Reduced consciousness (alcohol, seizure, stroke) + poor dentition
 -> aspiration of oral anaerobes (Bacteroides, Fusobacterium, Peptostreptococcus)
 -> dependent segments:
      lying supine -> POSTERIOR upper lobe / APICAL lower lobe (RIGHT more)
      upright -> right lower lobe basal segments
 -> cavity with AIR-FLUID LEVEL, foul sputum
 -> treat: 4 to 6 weeks of anaerobe-covering antibiotics
    (co-amoxiclav, or clindamycin), postural drainage
 -> surgery or drainage only if failing
```

Always send sputum for AFB to exclude TB, and consider bronchoscopy if an obstructing tumour is possible.

> Key point: aspiration lung abscess is treated with several weeks of antibiotics that cover oral anaerobes; surgery is rarely needed.', '{"1": "Foul sputum and an air-fluid level after aspiration suggest an anaerobic abscess; TB should be tested for, not treated blindly.\n\n**Would be correct if** sputum smear showed acid-fast bacilli or he had weeks of night sweats and weight loss with an upper-lobe cavity.", "2": "Most lung abscesses respond to antibiotics; surgery is for failure, massive haemoptysis or suspected cancer.\n\n**Would be correct if** the cavity were enlarging despite 6 weeks of appropriate antibiotics.", "3": "Five days of amoxicillin is too short and misses beta-lactamase-producing anaerobes.\n\n**Would be correct if** he had mild community-acquired pneumonia (CURB-65 of 0) without a cavity.", "4": "Fungal abscesses occur in severe immunosuppression; this is classic anaerobic aspiration.\n\n**Would be correct if** he were neutropenic with candidaemia and lung lesions."}'),
  ('MED-0279', 'Medicine', 'Respiratory medicine', 'Solitary pulmonary nodule', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 63-year-old smoker has an incidental 18 mm solid, spiculated nodule in the left upper lobe on CT. There are no enlarged nodes or other lesions. He is fit, with good lung function. What is the most appropriate next step?', '["PET-CT, then biopsy or resection depending on the result", "Repeat CT in 12 months", "No follow-up because he is asymptomatic", "Sputum cytology and discharge if negative", "Start empirical anti-TB treatment"]', 0, 0, '## Solid pulmonary nodule (BTS approach)

```flow
Solid nodule
 -> under 5 mm (or under 80 mm3) -> discharge
 -> 5 to 8 mm -> CT surveillance (volume doubling time)
 -> 8 mm or more (or 300 mm3) -> risk score (Brock)
     Brock 10% or more -> PET-CT -> Herder score
        high risk -> biopsy or SURGICAL RESECTION
        low risk -> CT surveillance
```

| Features raising malignancy risk |
|---|
| Size over 8 mm, SPICULATION, upper lobe |
| Older age, smoking, emphysema, female, family history |

> Key point: a large spiculated upper-lobe nodule in a smoker is high risk and needs PET-CT and tissue or resection, not watchful waiting.', '{"1": "Waiting a year risks progression of a probable lung cancer.\n\n**Would be correct if** the nodule were 6 mm and smooth in a low-risk patient.", "2": "Most early lung cancers are asymptomatic; a high-risk nodule needs work-up.\n\n**Would be correct if** the nodule were under 5 mm, or showed benign calcification such as popcorn (hamartoma).", "3": "Sputum cytology has very low sensitivity for peripheral nodules.\n\n**Would be correct if** he had a central endobronchial lesion and was too unfit for bronchoscopy.", "4": "Empirical TB treatment without microbiology risks missing cancer.\n\n**Would be correct if** biopsy showed caseating granulomas with acid-fast bacilli."}'),
  ('MED-0280', 'Medicine', 'Respiratory medicine', 'Occupational asthma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old baker, who started work in a new flour mill 8 months ago, has wheeze and chest tightness that are worse during the working week and improve on weekends and holidays. Spirometry shows reversible airflow obstruction. What is the most useful investigation to confirm the cause?', '["Chest X-ray", "High-resolution CT chest", "Sweat chloride test", "Serial peak flow recordings at and away from work", "Arterial blood gas"]', 3, 3, '## Occupational asthma

```flow
New or worse asthma in adult working life
 -> symptoms better on days off / holidays
 -> SERIAL PEF (at least 4 times daily for 3 to 4 weeks, at work and off work)
    -> analysed (e.g. OASYS) for work-related pattern
 -> specific IgE / skin prick to the agent; specific inhalation challenge in specialist centres
 -> remove from exposure EARLY (best chance of cure)
```

| Common agents |
|---|
| Isocyanates (paint spraying) - commonest |
| Flour, grain (bakers) |
| Latex, glutaraldehyde (health workers) |
| Colophony (soldering), wood dust, laboratory animals |

> Key point: serial peak flow comparing work and rest days is the key test for occupational asthma.', '{"0": "Chest X-ray is usually normal in asthma and cannot link symptoms to work.\n\n**Would be correct if** he had fever and focal crackles suggesting pneumonia.", "1": "HRCT detects interstitial disease and bronchiectasis, not variable airflow obstruction.\n\n**Would be correct if** he had crackles and restrictive spirometry suggesting hypersensitivity pneumonitis.", "2": "Sweat chloride diagnoses cystic fibrosis.\n\n**Would be correct if** a young adult had bronchiectasis, chronic Pseudomonas and male infertility.", "4": "ABG assesses severity in acute attacks, not the cause.\n\n**Would be correct if** he presented with life-threatening acute asthma and a falling PEF."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0261' AND 'MED-0280';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 280) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 280);
