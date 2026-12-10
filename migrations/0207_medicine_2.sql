-- PGET Paper II and FCPS Part 1: Medicine, Respiratory medicine, 20 questions (MED-0021 to MED-0040).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0021', 'Medicine', 'Respiratory medicine', 'Life-threatening asthma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old woman with asthma is brought in unable to complete sentences. Her peak flow is 30% of her best, SpO2 is 91% on air, and her chest is quiet on auscultation. She has had oxygen, back-to-back nebulised salbutamol, nebulised ipratropium and 40 mg prednisolone, but after 20 minutes she is no better. Arterial PaCO2 is 5.2 kPa. What is the most appropriate next drug?', '["Intravenous sodium bicarbonate", "A sedative to reduce her anxiety and work of breathing", "Inhaled long-acting beta-agonist with an inhaled steroid", "Oral montelukast", "Intravenous magnesium sulphate 2 g over 20 minutes"]', 0, 4, '## Grading an asthma attack

| Moderate | Acute severe (any one) | LIFE-THREATENING (any one) |
|---|---|---|
| PEF 50 to 75% | PEF 33 to 50% | PEF under 33% |
| Speech normal | Cannot complete sentences | Exhaustion, confusion |
| - | RR 25 or more, HR 110 or more | SpO2 under 92%, PaO2 under 8 kPa |
| - | - | SILENT chest, cyanosis, poor effort |
| - | - | Arrhythmia, hypotension |
| - | - | **''NORMAL'' PaCO2 (4.6 to 6.0 kPa)**: she is tiring |

A raised PaCO2 means near-fatal asthma: call ICU for intubation.

```flow
Oxygen to SpO2 94 to 98%
   -> nebulised SALBUTAMOL 5 mg (back-to-back if severe)
   -> nebulised IPRATROPIUM 0.5 mg (severe or poor response)
   -> STEROID: prednisolone 40 to 50 mg oral, or IV hydrocortisone 100 mg
   -> poor response / life-threatening: IV MAGNESIUM SULPHATE 1.2 to 2 g over 20 minutes
   -> still deteriorating: senior and ICU input; IV aminophylline only on senior advice
   -> rising PaCO2, exhaustion, falling consciousness -> intubation
```

> Key point: a ''normal'' PaCO2 in a breathless asthmatic is a danger sign. After nebulisers and steroids, the next drug is IV magnesium.', '{"0": "Her acidosis, if present, is respiratory and from tiring. Bicarbonate does not open the airways and can raise CO2 further.\n\n**Would be correct if** she had severe metabolic acidosis from a cause such as tricyclic overdose with a broad QRS, or hyperkalaemic cardiac arrest.", "1": "Sedation in acute asthma removes the respiratory drive she is relying on and can lead to respiratory arrest. It is contraindicated outside intubation.\n\n**Would be correct if** she was being intubated by an anaesthetist in ICU, where sedation is part of controlled ventilation.", "2": "Long-acting inhaler combinations are maintenance treatment. They are not rescue therapy for a life-threatening attack.\n\n**Would be correct if** this were outpatient step-up of poorly controlled chronic asthma, or treatment started at discharge after the attack.", "3": "Montelukast is an oral add-on for chronic asthma. It acts too slowly and too weakly for an acute life-threatening attack.\n\n**Would be correct if** this were chronic asthma still uncontrolled on inhaled steroid plus LABA, or exercise-induced or aspirin-sensitive asthma."}'),
  ('MED-0022', 'Medicine', 'Respiratory medicine', 'COPD exacerbation with hypercapnia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old ex-smoker with COPD has had three days of worsening breathlessness and purulent sputum. After one hour of nebulised bronchodilators, prednisolone, antibiotics and controlled oxygen at SpO2 88 to 92%, his arterial gas shows pH 7.28, PaCO2 9.1 kPa and PaO2 8.0 kPa. He is alert and cooperative. What is the most appropriate next step?', '["Increase oxygen to 15 L/min through a non-rebreather mask", "Non-invasive ventilation (bilevel positive airway pressure)", "Intravenous doxapram as first-line treatment", "Continuous positive airway pressure (CPAP)", "Immediate intubation and invasive ventilation"]', 1, 1, '## When to start NIV in COPD

```flow
COPD exacerbation -> maximal medical therapy for about an hour
   -> arterial gas:
        pH 7.25 to 7.35 AND PaCO2 above 6.5 kPa (RESPIRATORY ACIDOSIS persisting)
        -> start NIV (BiPAP): IPAP supports ventilation and blows off CO2,
           EPAP splints the airways open
        -> recheck the gas after 1 to 2 hours
   -> pH below 7.25 -> NIV still possible but in HDU/ICU with a low threshold to intubate
   -> intubate if: respiratory arrest, falling consciousness, cannot protect airway,
      haemodynamic instability, NIV failing
   => decide the ceiling of treatment BEFORE starting NIV
```

| NIV contraindications | |
|---|---|
| Undrained pneumothorax | Facial trauma or burns |
| Vomiting, upper GI bleeding, cannot protect airway | Copious secretions |
| Fixed upper airway obstruction | Recent upper GI surgery |

> Key point: COPD + respiratory acidosis (pH under 7.35, PaCO2 over 6.5) despite an hour of medical treatment = NIV.', '{"0": "Uncontrolled high-flow oxygen in a CO2 retainer worsens hypercapnia (V/Q mismatch and the Haldane effect) and can cause CO2 narcosis.\n\n**Would be correct if** he were critically hypoxic during resuscitation (for example in cardiac arrest), or had no risk of CO2 retention.", "2": "Doxapram, a respiratory stimulant, is far less effective than NIV and is used only when NIV is unavailable or not tolerated.\n\n**Would be correct if** NIV was unavailable or refused and the patient was not a candidate for intubation.", "3": "CPAP gives one constant pressure. It improves oxygenation but does not add the inspiratory support needed to wash out CO2.\n\n**Would be correct if** the problem were hypoxic failure from cardiogenic pulmonary oedema or obstructive sleep apnoea.", "4": "He is alert and cooperative, and his pH is above 7.25, so NIV is the right step first. Intubating straight away carries more risk.\n\n**Would be correct if** he were drowsy and unable to protect his airway, had a respiratory arrest, had a pH far lower, or was failing on NIV."}'),
  ('MED-0023', 'Medicine', 'Respiratory medicine', 'Massive pulmonary embolism', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'Four days after a hip replacement, a 70-year-old woman suddenly becomes breathless and collapses. Her blood pressure is 76/48 mmHg despite a 500 mL fluid bolus, her heart rate is 128, and her JVP is raised. Bedside echocardiography shows a dilated, poorly moving right ventricle. She has no history of bleeding or stroke. What is the most appropriate treatment?', '["Subcutaneous LMWH alone", "Systemic thrombolysis with alteplase", "Insertion of an inferior vena cava filter alone", "Oral rivaroxaban", "Wait for CT pulmonary angiography before any treatment"]', 1, 1, '## Risk-stratifying pulmonary embolism

```flow
Suspected PE -> HAEMODYNAMICALLY UNSTABLE? (SBP under 90 for 15 minutes, needing pressors, arrest)
   YES = HIGH-RISK (MASSIVE) PE
        -> bedside ECHO: RV dilatation supports the diagnosis if CT is unsafe
        -> unfractionated heparin bolus
        -> SYSTEMIC THROMBOLYSIS (alteplase 100 mg over 2 hours, or 50 mg bolus in arrest)
        -> contraindicated or failed -> surgical embolectomy or catheter-directed therapy
   NO -> CTPA to confirm -> anticoagulate (DOAC or LMWH)
        -> intermediate-high risk (RV strain + raised troponin): monitor, rescue thrombolysis if collapse
```

Recent surgery (4 days) is a RELATIVE contraindication to thrombolysis. In a patient in shock who will otherwise die, the balance favours treatment.

> Key point: PE with shock = thrombolyse. Stable PE = anticoagulate.', '{"0": "LMWH prevents the clot from growing but does not dissolve it quickly enough to unload a failing right ventricle in shock.\n\n**Would be correct if** she had a confirmed PE with a normal blood pressure, i.e. low or intermediate risk.", "2": "A filter stops future emboli but does nothing for the clot already obstructing her pulmonary arteries.\n\n**Would be correct if** she had an acute DVT or PE and an absolute contraindication to anticoagulation (such as active bleeding), and was haemodynamically stable.", "3": "Oral anticoagulation is for stable PE, and it acts too slowly to reverse shock. Absorption is also unreliable in a shocked patient.\n\n**Would be correct if** this were a haemodynamically stable PE confirmed on CTPA with no contraindication to DOACs.", "4": "Transferring an unstable patient to CT risks arrest on the table. Bedside echo showing RV dysfunction in this setting is enough to justify thrombolysis.\n\n**Would be correct if** she were haemodynamically stable, when CTPA should confirm PE before treatment beyond interim anticoagulation."}'),
  ('MED-0024', 'Medicine', 'Respiratory medicine', 'Suspected PE: interim anticoagulation', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old woman on the combined oral contraceptive pill has had pleuritic chest pain and breathlessness for a day. Her heart rate is 108, her blood pressure is 124/80 mmHg and her SpO2 is 94% on air. Her Wells score is 6. CT pulmonary angiography is not available until the next morning. Her renal function is normal and she has no bleeding risk. What should be done now?', '["Check a D-dimer and give anticoagulation only if it is raised", "Start anticoagulation (LMWH or a DOAC) while waiting for the scan", "Wait for the CTPA before giving any anticoagulant", "Give thrombolysis", "Discharge with analgesia and return for the scan"]', 1, 1, '## Using the Wells score

```flow
Suspected PE -> two-level Wells score
   PE LIKELY (more than 4)
        -> CTPA straight away (NO D-dimer needed)
        -> scan delayed? -> INTERIM ANTICOAGULATION (DOAC such as apixaban or rivaroxaban, or LMWH)
   PE UNLIKELY (4 or less)
        -> D-DIMER
        -> negative: PE effectively excluded
        -> positive: CTPA (interim anticoagulation if delayed)
   => positive CTPA, stable -> DOAC for at least 3 months
      (provoked by the pill: stop the pill, 3 months; unprovoked: consider long term)
```

| Wells criteria | Points |
|---|---|
| Clinical signs of DVT | 3 |
| PE the most likely diagnosis | 3 |
| Heart rate above 100 | 1.5 |
| Immobilisation or surgery in previous 4 weeks | 1.5 |
| Previous DVT/PE | 1.5 |
| Haemoptysis | 1 |
| Cancer | 1 |

> Key point: PE likely and the scan delayed = anticoagulate now. A D-dimer is used only when PE is unlikely.', '{"0": "A D-dimer helps only to rule OUT PE in low-probability patients. With a Wells score above 4, a negative D-dimer would not exclude PE, so it does not change management.\n\n**Would be correct if** her Wells score were 4 or less (PE unlikely).", "2": "Leaving likely PE untreated overnight risks further, possibly fatal, emboli. The bleeding risk of short-term anticoagulation is small in comparison.\n\n**Would be correct if** CTPA could be done straight away, or she had a high bleeding risk that made interim treatment unsafe.", "3": "Thrombolysis is for haemodynamically unstable (high-risk) PE. She is normotensive, so the bleeding risk outweighs any benefit.\n\n**Would be correct if** she were hypotensive (systolic below 90 mmHg) with signs of RV failure.", "4": "Sending home an untreated patient with likely PE is unsafe. Ambulatory care is acceptable only after PE is confirmed and treated, or when it is low risk and anticoagulated.\n\n**Would be correct if** she had confirmed low-risk PE (low PESI or Hestia criteria met), was already on anticoagulation, and had good follow-up."}'),
  ('MED-0025', 'Medicine', 'Respiratory medicine', 'Tension pneumothorax', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old man is brought in after a motorbike crash. He is in severe respiratory distress, his blood pressure is 80/50 mmHg, his trachea is deviated to the left, his neck veins are distended, and there are no breath sounds over the right chest, which is hyper-resonant. What should be done first?', '["Urgent chest X-ray to confirm the diagnosis", "Intercostal chest drain on the left side", "Intubation and positive-pressure ventilation first", "Pericardiocentesis", "Immediate needle or finger decompression of the right chest, before any imaging"]', 0, 4, '## A clinical diagnosis, treated before X-ray

```flow
One-way valve in the lung or chest wall -> air enters the pleura but cannot leave
   -> rising intrapleural pressure -> lung collapses
   -> MEDIASTINUM SHIFTS AWAY from the affected side (trachea deviates away)
   -> great veins kinked -> venous return falls
   -> HYPOTENSION + DISTENDED NECK VEINS + absent breath sounds + HYPER-RESONANCE
   => IMMEDIATE DECOMPRESSION:
        needle: 4th/5th intercostal space mid-axillary line (ATLS 10th ed adults)
                or 2nd intercostal space mid-clavicular line
        or finger thoracostomy (trauma)
   => then a formal CHEST DRAIN (5th ICS, safe triangle, mid-axillary line)
```

| | Tension pneumothorax | Massive haemothorax | Tamponade |
|---|---|---|---|
| Trachea | Away from the side | Away (if huge) | Central |
| Percussion | HYPER-resonant | DULL | Normal |
| Neck veins | Distended | Flat (blood loss) | Distended |
| Breath sounds | Absent on that side | Absent on that side | Normal |

> Key point: tension pneumothorax is diagnosed clinically. Decompress first. Waiting for a chest X-ray can kill.', '{"0": "Delaying decompression for imaging can let the patient arrest. The signs alone are enough to act.\n\n**Would be correct if** he had a SIMPLE pneumothorax with normal blood pressure, no tracheal deviation and no distended neck veins.", "1": "The tension is on the RIGHT: the trachea is pushed to the left, and breath sounds are absent on the right. Draining the left chest would collapse his only working lung.\n\n**Would be correct if** the findings were mirrored: no breath sounds on the left and the trachea deviated to the right.", "2": "Positive-pressure ventilation forces more air through the leak, enlarges the tension pneumothorax and can cause immediate cardiac arrest.\n\n**Would be correct if** the chest had already been decompressed and the patient still needed airway control.", "3": "Tamponade also gives hypotension and distended neck veins, but breath sounds are normal, the trachea is central and there is no hyper-resonance.\n\n**Would be correct if** he had a penetrating chest wound, muffled heart sounds, pulsus paradoxus and normal breath sounds on both sides."}'),
  ('MED-0026', 'Medicine', 'Respiratory medicine', 'Tuberculous pleural effusion', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old man from Multan has had fever, night sweats and right-sided pleuritic pain for six weeks. Chest X-ray shows a moderate right pleural effusion. Pleural fluid: protein 52 g/L (serum 70), LDH 420 U/L (serum upper limit 250), glucose 3.2 mmol/L, white cells 2,400 per mm3 with 90% lymphocytes, adenosine deaminase (ADA) 78 U/L, and a negative Gram stain and AFB smear. What is the most likely diagnosis?', '["Tuberculous pleural effusion", "Parapneumonic effusion from bacterial pneumonia", "Transudate from heart failure", "Malignant mesothelioma", "Rheumatoid pleural effusion"]', 0, 0, '## First: transudate or exudate? (Light''s criteria)

An EXUDATE has ANY of:

| Criterion | His value |
|---|---|
| Pleural/serum protein above 0.5 | 52/70 = 0.74, YES |
| Pleural/serum LDH above 0.6 | High, YES |
| Pleural LDH above two-thirds of the serum upper limit | 420 vs 167, YES |

## Then: what kind of exudate?

```flow
Exudate
   -> NEUTROPHIL predominant: parapneumonic, empyema, PE, pancreatitis
   -> LYMPHOCYTE predominant (over 50%): TUBERCULOSIS, malignancy, lymphoma,
      rheumatoid, sarcoid, post-CABG
        -> ADA above 40 U/L in a high-prevalence country -> TB very likely
           (fluid AFB smear positive in under 10%, culture in about 30%)
        -> confirm: pleural BIOPSY (granulomas, culture) is the most sensitive test
   => treat as pulmonary TB: 2HRZE / 4HR
```

| Very low glucose (under 1.6 mmol/L) | Empyema, RHEUMATOID, advanced TB or malignancy |
|---|---|
| Very high amylase | Pancreatitis, oesophageal rupture |
| Milky, triglycerides above 1.24 mmol/L | Chylothorax (thoracic duct damage, lymphoma) |

> Key point: lymphocytic exudate + ADA above 40 in a young man from Pakistan = TB pleurisy until proven otherwise. A negative AFB smear does not rule it out.', '{"1": "Parapneumonic effusions are NEUTROPHILIC. Pneumonia gives a shorter, more acute illness, not six weeks of night sweats.\n\n**Would be correct if** the fluid had a neutrophil predominance after a few days of productive cough and fever with lobar consolidation (a pH below 7.2 would mean it needs draining).", "2": "Heart failure produces a TRANSUDATE. His protein and LDH ratios clearly meet Light''s criteria for an exudate.\n\n**Would be correct if** the fluid protein ratio were under 0.5 and the LDH low, in a patient with bilateral effusions and a raised JVP.", "3": "Mesothelioma also gives a lymphocytic exudate, but it affects older people with asbestos exposure, usually with chest wall pain and pleural thickening. A very high ADA is typical of TB.\n\n**Would be correct if** a 65-year-old former shipyard or construction worker had a unilateral effusion, nodular pleural thickening, weight loss and an ADA under 40.", "4": "Rheumatoid effusions occur in known seropositive rheumatoid arthritis, mostly in middle-aged men. They have VERY low glucose, low pH and high LDH.\n\n**Would be correct if** he had established rheumatoid arthritis with nodules, and the fluid glucose was below 1.6 mmol/L."}'),
  ('MED-0027', 'Medicine', 'Respiratory medicine', 'Lofgren syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 29-year-old woman has had painful red nodules on both shins, swollen painful ankles and low-grade fever for three weeks. Chest X-ray shows bilateral hilar lymphadenopathy with clear lung fields. Serum ACE is raised, her calcium is normal, and her eye examination and spirometry are normal. What is the most appropriate management?', '["High-dose oral prednisolone for 12 months", "NSAIDs for symptoms and observation, without systemic steroids", "Methotrexate as first-line treatment", "Antituberculous therapy", "Mediastinoscopy and lymph node excision"]', 1, 1, '## Lofgren: the good-prognosis sarcoid

```flow
Non-caseating granulomas (sarcoidosis), often in young adults
   -> LOFGREN SYNDROME = acute presentation:
        ERYTHEMA NODOSUM + BILATERAL HILAR LYMPHADENOPATHY
        + ankle arthritis/periarthritis + fever
   -> self-limiting: over 80 to 90% resolve within 1 to 2 years
   => SYMPTOMATIC treatment only: NSAIDs, rest
   => monitor: chest X-ray, spirometry with TLCO, calcium, ECG, eyes

Steroids ARE indicated for:
   lung involvement that is progressive or affects function,
   hypercalcaemia, eye disease (uveitis not responding to drops),
   cardiac or neurological sarcoid
```

| Chest X-ray stage | Finding | Spontaneous resolution |
|---|---|---|
| I | BHL alone | About 60 to 90% |
| II | BHL + lung infiltrates | About 40 to 70% |
| III | Infiltrates alone | 10 to 20% |
| IV | Fibrosis | Does not resolve |

> Key point: erythema nodosum + bilateral hilar nodes + ankle pain in a young adult = Lofgren syndrome. It resolves by itself, so treat symptoms only.', '{"0": "Steroids do not improve the long-term outcome of Lofgren syndrome. They carry significant side effects and may raise the relapse rate.\n\n**Would be correct if** she had progressive pulmonary sarcoid with falling lung function, hypercalcaemia, or cardiac, neurological or ocular disease.", "2": "Methotrexate is a steroid-sparing second-line drug for chronic or steroid-dependent sarcoid. It has no role in self-limiting acute disease.\n\n**Would be correct if** she had chronic sarcoid needing long-term steroids at unacceptable doses.", "3": "Erythema nodosum and hilar nodes can occur in primary TB, but bilateral SYMMETRICAL hilar nodes with clear lungs and a raised ACE favour sarcoid. TB therapy without proof exposes her to toxic drugs.\n\n**Would be correct if** there were unilateral hilar nodes, a strongly positive IGRA, caseating granulomas on biopsy, or AFB in sputum or tissue.", "4": "Lofgren syndrome is a clinical diagnosis. Invasive tissue sampling is not needed when the presentation is this typical.\n\n**Would be correct if** the picture were atypical (unilateral nodes, very large nodes, older patient, weight loss), raising concern about lymphoma or TB, ideally via EBUS-guided needle aspiration first."}'),
  ('MED-0028', 'Medicine', 'Respiratory medicine', 'CURB-65 in pneumonia', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 78-year-old man has a productive cough and fever for three days. He is confused about time and place (new). His respiratory rate is 32 per minute, his blood pressure is 96/58 mmHg and his blood urea is 9.4 mmol/L. Chest X-ray shows right lower lobe consolidation. What is his CURB-65 score and the most appropriate setting of care?', '["2; treat at home with oral amoxicillin", "3; treat at home with oral co-amoxiclav and a review in 48 hours", "1; treat at home with oral doxycycline", "4; hospital admission to a general ward with oral amoxicillin alone", "5; hospital admission with assessment for high dependency or intensive care"]', 0, 4, '## Counting CURB-65

| Letter | Criterion | Him |
|---|---|---|
| C | New CONFUSION (AMT 8 or less) | 1 |
| U | UREA above 7 mmol/L | 1 |
| R | RESPIRATORY RATE 30 or more | 1 |
| B | BP systolic under 90 OR diastolic 60 or less | 1 (diastolic 58) |
| 65 | AGE 65 or more | 1 |
| | **Total** | **5** |

```flow
CURB-65 (30-day mortality)
   0 to 1 -> LOW (under 3%) -> home: amoxicillin (or doxycycline / clarithromycin)
   2 -> MODERATE (about 9%) -> short admission: amoxicillin + clarithromycin
   3 to 5 -> HIGH (15 to 40%) -> admit, consider HDU/ICU (especially 4 to 5)
        -> IV co-amoxiclav + clarithromycin (or local severe-CAP regimen)
   => also: oxygen, fluids, blood and sputum cultures, urinary pneumococcal and Legionella antigens
```

> Key point: diastolic BP of 60 or less counts as the ''B''. A CURB-65 of 3 or more is severe pneumonia, needing admission and senior review for critical care.', '{"0": "The score is miscounted (it is 5, not 2), and a score of 2 would mean hospital assessment anyway, not home.\n\n**Would be correct if** he had only two features (for example age and urea), and even then a short hospital stay or close review is advised.", "1": "The score is 5, not 3, and a score of 3 is severe pneumonia needing ADMISSION and IV antibiotics, not home care.\n\n**Would be correct if** the score were 0 or 1 (for example a well 66-year-old with no other criterion), when oral treatment at home with review is appropriate.", "2": "Four criteria have been missed. Home treatment with doxycycline is only for low-risk pneumonia.\n\n**Would be correct if** a 70-year-old man were clinically well, with only the age criterion and no other risk factor.", "3": "The score is 5, and oral amoxicillin alone is inadequate for severe pneumonia. Atypical cover (a macrolide) and IV beta-lactam therapy are needed.\n\n**Would be correct if** he had low-severity pneumonia admitted for a social reason, with no severity criteria."}'),
  ('MED-0029', 'Medicine', 'Respiratory medicine', 'Lung cancer with hypercalcaemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old heavy smoker has had haemoptysis, weight loss, thirst and confusion for a month. His corrected calcium is 3.4 mmol/L, PTH is suppressed and phosphate is low. Chest X-ray shows a central, thick-walled cavitating mass in the right hilum. Bone scan is normal. Which lung cancer type is most likely?', '["Squamous cell carcinoma", "Small cell carcinoma", "Adenocarcinoma", "Carcinoid tumour", "Large cell carcinoma"]', 0, 0, '## Matching the lung cancer to its clues

```flow
Squamous cell carcinoma
   -> CENTRAL, strongly linked to SMOKING
   -> often CAVITATES
   -> secretes PTH-related peptide (PTHrP)
   -> HUMORAL HYPERCALCAEMIA: high calcium, SUPPRESSED PTH, low phosphate
      (no bone metastases needed)
   => treat hypercalcaemia: IV saline, then a bisphosphonate (zoledronic acid)
```

| Type | Location | Paraneoplastic and other clues |
|---|---|---|
| SQUAMOUS | Central, cavitating | PTHrP hypercalcaemia, finger clubbing, HPOA |
| SMALL CELL | Central, early spread | SIADH (hyponatraemia), ectopic ACTH, Lambert-Eaton, SVC obstruction |
| ADENOCARCINOMA | PERIPHERAL | Commonest overall, in non-smokers and women; EGFR/ALK mutations; HPOA |
| Large cell | Peripheral | Poorly differentiated; gynaecomastia (beta-hCG) |
| Carcinoid | Central, endobronchial | Young, non-smoker, wheeze, haemoptysis; carcinoid syndrome rare |

> Key point: central cavitating lung mass + high calcium with low PTH in a smoker = squamous cell carcinoma producing PTHrP.', '{"1": "Small cell cancer is central and smoking-related, but its typical paraneoplastic syndromes are SIADH and ectopic ACTH. It rarely cavitates.\n\n**Would be correct if** he had hyponatraemia with concentrated urine (SIADH), Cushingoid features with low potassium, or proximal weakness improving with use (Lambert-Eaton).", "2": "Adenocarcinoma is usually PERIPHERAL. It is not the classic cause of PTHrP hypercalcaemia.\n\n**Would be correct if** a non-smoking woman had a peripheral lung mass and a malignant effusion, or the tumour had an EGFR mutation.", "3": "Carcinoids are slow-growing tumours in younger, often non-smoking patients. They do not cause PTHrP hypercalcaemia.\n\n**Would be correct if** a 35-year-old non-smoker had recurrent pneumonia in one lobe with an endobronchial mass on bronchoscopy.", "4": "Large cell carcinoma is peripheral and undifferentiated, and occasionally makes beta-hCG. It is not the classic PTHrP producer.\n\n**Would be correct if** biopsy showed sheets of large undifferentiated cells without squamous or glandular features, sometimes with gynaecomastia."}'),
  ('MED-0030', 'Medicine', 'Respiratory medicine', 'Obstructive sleep apnoea', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 48-year-old obese lorry driver (BMI 36) falls asleep easily during the day and has nearly crashed twice. His wife says he snores loudly and stops breathing at night. His Epworth Sleepiness Score is 17 and a sleep study shows an apnoea-hypopnoea index of 38 events per hour. Besides weight loss and advising him about driving, what is the most appropriate treatment?', '["A benzodiazepine at night to improve sleep quality", "Long-term oxygen therapy at night", "Continuous positive airway pressure (CPAP) at night", "Uvulopalatopharyngoplasty as first-line treatment", "Modafinil alone"]', 2, 2, '## Splinting the airway open

```flow
Obesity, large neck, retrognathia, enlarged tonsils, alcohol, sedatives
   -> pharyngeal collapse during sleep -> APNOEAS and hypopnoeas
   -> repeated arousals -> unrefreshing sleep -> DAYTIME SLEEPINESS
   -> sympathetic surges -> hypertension, AF, stroke, heart failure
   -> diagnosis: sleep study, APNOEA-HYPOPNOEA INDEX (AHI)
        5 to 14 mild | 15 to 30 moderate | above 30 SEVERE
   => CPAP: first-line for moderate to severe OSA or sleepiness
   => mild OSA: mandibular advancement device, positional therapy
   => everyone: weight loss, avoid alcohol and sedatives
   => DRIVING: report to the licensing authority; stop driving until treated
```

> Key point: severe OSA with sleepiness, especially in a professional driver, needs CPAP. Sedatives make it worse.', '{"0": "Benzodiazepines relax the pharyngeal muscles and blunt arousal, which lengthens apnoeas and worsens hypoxia. They are dangerous in OSA.\n\n**Would be correct if** the question asked for short-term treatment of an anxiety disorder in a patient without sleep-disordered breathing.", "1": "Oxygen alone does not stop the airway collapsing, the arousals or the sleepiness, and it may lengthen apnoeas.\n\n**Would be correct if** he had COPD with chronic hypoxaemia (PaO2 under 7.3 kPa) meeting long-term oxygen criteria.", "3": "Upper airway surgery has variable, often disappointing results in adult OSA. It is not first-line, especially in obesity.\n\n**Would be correct if** a CHILD had OSA from enlarged tonsils and adenoids, where adenotonsillectomy is first-line.", "4": "Modafinil treats residual sleepiness in patients already using CPAP. It does not treat the apnoeas or their cardiovascular risks.\n\n**Would be correct if** he stayed sleepy despite good CPAP use and other causes of sleepiness had been excluded."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0031', 'Medicine', 'Respiratory medicine', 'Bronchiectasis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old woman who had measles with severe pneumonia as a child has coughed up large volumes of purulent sputum every day for years, with several chest infections a year and occasional haemoptysis. She has coarse crackles at both bases and finger clubbing. Which investigation confirms the diagnosis?', '["Plain chest X-ray", "Spirometry with reversibility testing", "Bronchography with contrast", "High-resolution CT of the chest", "Sputum culture"]', 3, 3, '## Permanently dilated airways

```flow
Insult to the airway wall: severe childhood infection (measles, pertussis, TB),
   cystic fibrosis, primary ciliary dyskinesia, immunodeficiency, ABPA, obstruction
   -> vicious cycle: infection -> inflammation -> wall damage -> poor clearance -> infection
   -> IRREVERSIBLE BRONCHIAL DILATATION
   -> chronic PRODUCTIVE cough with copious purulent sputum,
      haemoptysis, coarse crackles, clubbing
   => DIAGNOSIS: HIGH-RESOLUTION CT
        bronchus wider than its artery: ''SIGNET RING'' sign
        no tapering towards the periphery, thickened walls, tram lines
   => then look for the cause: immunoglobulins, Aspergillus IgE (ABPA), sweat test / CF genetics
   => treat: airway clearance (physiotherapy), antibiotics for exacerbations (14 days),
      Pseudomonas eradication, long-term macrolide if frequent exacerbations
```

> Key point: HRCT is the gold standard for bronchiectasis. Bronchography is historical.', '{"0": "A plain chest X-ray may show tram lines and ring shadows, but it is often normal or non-specific and cannot confirm or map the disease.\n\n**Would be correct if** the question asked for the first investigation in a patient with chronic cough, to look for other causes.", "1": "Spirometry often shows obstruction in bronchiectasis, but it cannot show dilated airways and does not make the diagnosis.\n\n**Would be correct if** the question asked how to diagnose asthma or COPD, or to assess lung function once bronchiectasis is confirmed.", "2": "Contrast bronchography was the old gold standard. It is invasive and uncomfortable and has been replaced by HRCT.\n\n**Would be correct if** the question asked about the historical method used before CT was available.", "4": "Culture identifies the colonising organism (Haemophilus, Pseudomonas, Staphylococcus) and guides antibiotics, but it does not diagnose airway dilatation.\n\n**Would be correct if** the question asked how to choose antibiotics or detect Pseudomonas colonisation in known bronchiectasis."}'),
  ('MED-0032', 'Medicine', 'Respiratory medicine', 'Idiopathic pulmonary fibrosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old retired man has had a dry cough and slowly worsening breathlessness for 18 months. He has finger clubbing and fine ''Velcro'' crackles at both lung bases. Spirometry shows FEV1/FVC 0.86 with a reduced FVC, and gas transfer is low. HRCT shows a basal, subpleural reticular pattern with honeycombing and traction bronchiectasis. Autoimmune screen and occupational and drug history are negative. Which treatment slows disease progression?', '["High-dose oral prednisolone", "Prednisolone, azathioprine and N-acetylcysteine together", "An antifibrotic drug, pirfenidone or nintedanib", "Inhaled corticosteroid with a long-acting beta-agonist", "Long-term azithromycin"]', 2, 2, '## The usual interstitial pneumonia pattern

```flow
Older man, often ex-smoker
   -> repeated alveolar epithelial injury -> fibroblast activation
   -> progressive FIBROSIS: basal, SUBPLEURAL, HONEYCOMBING, traction bronchiectasis
      (USUAL INTERSTITIAL PNEUMONIA pattern on HRCT)
   -> dry cough, exertional breathlessness, CLUBBING, fine end-inspiratory crackles
   -> RESTRICTIVE spirometry (FEV1/FVC normal or HIGH, FVC low), LOW TLCO
   -> exclude causes: connective tissue disease, asbestos, hypersensitivity pneumonitis,
      drugs (amiodarone, methotrexate, nitrofurantoin, bleomycin)
   => ANTIFIBROTICS: PIRFENIDONE or NINTEDANIB slow the fall in FVC
   => pulmonary rehabilitation, oxygen when needed, lung TRANSPLANT referral if suitable
   => median survival about 3 to 5 years without treatment
```

> Key point: IPF is not an inflammatory disease. Steroids and immunosuppressants harm. Antifibrotics are the only drugs that slow it.', '{"0": "Steroids do not slow IPF. They add side effects and, with immunosuppressants, have been linked to worse outcomes.\n\n**Would be correct if** the diagnosis were an inflammatory interstitial disease such as organising pneumonia, hypersensitivity pneumonitis or sarcoid lung disease.", "1": "The PANTHER-IPF trial stopped this triple combination early because it INCREASED death and hospital admission.\n\n**Would be correct if** the question asked what was standard IPF treatment BEFORE the PANTHER-IPF trial (2012) showed it was harmful.", "3": "Inhaled steroid and LABA treat airway (obstructive) disease. IPF is a restrictive parenchymal disease that does not respond to them.\n\n**Would be correct if** he had COPD or asthma with frequent exacerbations and obstruction on spirometry.", "4": "Long-term macrolides reduce exacerbations in bronchiectasis and COPD. They have no antifibrotic effect.\n\n**Would be correct if** he had bronchiectasis or COPD with three or more exacerbations a year."}'),
  ('MED-0033', 'Medicine', 'Respiratory medicine', 'Drug-sensitive pulmonary TB', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old woman from Lahore has had cough for two months, evening fever and weight loss. Sputum Xpert MTB/RIF detects Mycobacterium tuberculosis with no rifampicin resistance. She is HIV-negative, not pregnant and has normal liver function. Which regimen should be started?', '["Isoniazid and rifampicin for 6 months", "Isoniazid, rifampicin, pyrazinamide and ethambutol for 9 months", "Isoniazid, rifampicin, pyrazinamide and ethambutol for 2 months, then isoniazid and rifampicin for 4 months", "Streptomycin plus isoniazid for 12 months", "Rifampicin alone for 4 months"]', 2, 2, '## The standard 6-month regimen: 2HRZE / 4HR

```flow
New drug-sensitive pulmonary TB
   -> INTENSIVE phase, 2 months: H + R + Z + E
        kills rapidly dividing bacilli, prevents resistance
   -> CONTINUATION phase, 4 months: H + R
        sterilises persisters
   -> pyridoxine with isoniazid (especially in malnutrition, diabetes, pregnancy, HIV)
   -> directly observed or supported treatment, sputum check at 2, 5 and 6 months
   => TB meningitis or spinal TB: 12 months (2HRZE/10HR) plus steroids in meningitis
```

| Drug | Key toxicity |
|---|---|
| Isoniazid (H) | Peripheral neuropathy (B6), hepatitis |
| Rifampicin (R) | Orange secretions, hepatitis, ENZYME INDUCTION (pill failure, warfarin) |
| Pyrazinamide (Z) | Hepatitis, HYPERURICAEMIA, gout |
| Ethambutol (E) | OPTIC NEURITIS (red-green colour loss): check vision |

She is on the pill or may be: rifampicin makes oral contraception fail. Advise a copper IUD or depot injection.

> Key point: drug-sensitive TB = 2HRZE/4HR. Never treat TB with one or two drugs from the start.', '{"0": "Without pyrazinamide in the first 2 months, treatment must last 9 months, and dropping ethambutol risks resistance if there is undetected isoniazid resistance.\n\n**Would be correct if** the question asked about the CONTINUATION phase only (the last 4 months).", "1": "Four drugs throughout for 9 months adds pyrazinamide and ethambutol toxicity with no extra benefit.\n\n**Would be correct if** pyrazinamide could not be used (for example severe gout or liver disease), when treatment is extended to 9 months without it (2HRE then 7HR).", "3": "Streptomycin is an injectable with ototoxicity and nephrotoxicity. It is no longer part of first-line treatment.\n\n**Would be correct if** this were the older retreatment (Category II) regimen, which WHO has since withdrawn.", "4": "Single-drug therapy for active TB rapidly selects resistant mutants. Rifampicin alone for 4 months treats only latent infection.\n\n**Would be correct if** she had LATENT TB infection (positive IGRA, normal chest X-ray, no symptoms) needing preventive therapy."}'),
  ('MED-0034', 'Medicine', 'Respiratory medicine', 'Rifampicin-resistant TB', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old man from Karachi has finished a full course of first-line TB treatment a year ago. He now has cough and haemoptysis again. Sputum Xpert MTB/RIF detects M. tuberculosis WITH rifampicin resistance. What is the most appropriate step?', '["Restart the same first-line regimen for 6 months", "Add streptomycin to the first-line regimen", "Add levofloxacin alone to his previous regimen", "Refer to the programmatic MDR-TB unit for an MDR/RR-TB regimen guided by drug susceptibility testing", "Treat with isoniazid alone, since only rifampicin is resistant"]', 3, 3, '## Why you never add one drug to a failing regimen

```flow
Rifampicin resistance on Xpert (rpoB mutation)
   -> treat as MDR/RR-TB (most also resist isoniazid)
   -> send for full DRUG SUSCEPTIBILITY TESTING (line probe assay, culture, sequencing)
   -> start an all-oral WHO-recommended regimen at an MDR-TB centre:
        e.g. BPaLM: BEDAQUILINE + PRETOMANID + LINEZOLID + MOXIFLOXACIN for 6 months
        (or longer individualised regimens if fluoroquinolone-resistant or BPaLM unsuitable)
   -> monthly cultures, ECG (QT: bedaquiline, moxifloxacin), blood count and neuropathy (linezolid)
   => NEVER add a single new drug to a failing regimen:
      the bacilli become resistant to that drug too (''amplification'')
```

| Term | Resistant to |
|---|---|
| RR-TB | Rifampicin |
| MDR-TB | Isoniazid + rifampicin |
| Pre-XDR | MDR + a fluoroquinolone |
| XDR | Pre-XDR + bedaquiline or linezolid |

> Key point: rifampicin resistance = MDR regimen at a specialist programme. Adding one drug creates further resistance. Pakistan has one of the world''s largest MDR-TB burdens.', '{"0": "Repeating a rifampicin-based regimen against rifampicin-resistant bacilli means treating him with drugs that do not work. It fails and breeds more resistance.\n\n**Would be correct if** Xpert showed NO rifampicin resistance in a patient who relapsed after good adherence (then retreat with first-line drugs and test sensitivity).", "1": "Adding one drug to a failing regimen (amplification) quickly produces streptomycin resistance too. Streptomycin is no longer favoured anyway.\n\n**Would be correct if** the question asked about the old WHO Category II retreatment regimen (2HRZES/1HRZE/5HRE), used before it was withdrawn.", "2": "Adding a fluoroquinolone alone to drugs he is already resistant to effectively makes it monotherapy. He would soon develop pre-XDR TB.\n\n**Would be correct if** the fluoroquinolone were PART of a full, new multi-drug MDR regimen designed from susceptibility results.", "4": "Isoniazid monotherapy for active disease guarantees failure and resistance. Most rifampicin-resistant strains are isoniazid-resistant too.\n\n**Would be correct if** this were LATENT TB infection in a contact of a drug-sensitive case (isoniazid preventive therapy)."}'),
  ('MED-0035', 'Medicine', 'Respiratory medicine', 'ARDS ventilation', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman with severe falciparum malaria develops bilateral infiltrates on chest X-ray within a day, with a normal echocardiogram. She is intubated, and on PEEP 10 cmH2O her PaO2/FiO2 ratio is 110 mmHg. Which ventilation strategy improves survival?', '["Tidal volume of 12 mL/kg actual body weight to recruit the lungs", "Zero PEEP to reduce barotrauma", "Tidal volume of 6 mL/kg predicted body weight, plateau pressure under 30 cmH2O, and prone positioning", "Routine high-frequency oscillatory ventilation", "Aggressive IV fluids to keep CVP above 15 mmHg"]', 2, 2, '## ARDS: the Berlin definition

```flow
Within 1 WEEK of an insult (sepsis, pneumonia, aspiration, trauma, pancreatitis, malaria, transfusion)
   + BILATERAL opacities not explained by effusion, collapse or nodules
   + respiratory failure NOT fully explained by heart failure or fluid overload
   + PaO2/FiO2 on PEEP 5 or more:
        200 to 300 mild | 100 to 200 MODERATE | 100 or under SEVERE
   => LUNG-PROTECTIVE VENTILATION:
        tidal volume 4 to 8 (usually 6) mL/kg PREDICTED body weight
        plateau pressure under 30 cmH2O, driving pressure about 15 or less
        moderate to high PEEP, permissive hypercapnia
   => PRONE POSITIONING for at least 12 to 16 hours a day if P/F under 150
   => conservative fluids once shock resolves; ECMO in refractory cases
   => treat the cause (here: IV artesunate)
```

> Key point: low tidal volume ventilation and prone positioning both reduce death in ARDS. High volumes injure the lung (volutrauma).', '{"0": "Large tidal volumes over-stretch the small remaining ''baby lung'', causing volutrauma and inflammation. This was shown to raise mortality in the ARDSNet trial.\n\n**Would be correct if** the question asked what tidal volumes were standard before the ARDSNet trial (2000) changed practice.", "1": "Without PEEP, the alveoli collapse at the end of each breath and reopen with every breath (atelectrauma), and oxygenation worsens.\n\n**Would be correct if** she had a large bronchopleural fistula with a massive air leak, where PEEP is kept as low as possible until it is controlled.", "3": "Trials of high-frequency oscillation (OSCAR, OSCILLATE) showed no benefit or higher mortality when it was used routinely.\n\n**Would be correct if** it were used as a rescue in a specialist centre for refractory hypoxaemia, after conventional strategies had failed.", "4": "Positive fluid balance worsens lung water and oxygenation in ARDS. A conservative fluid strategy shortens ventilation.\n\n**Would be correct if** she were in septic SHOCK needing initial resuscitation (then de-escalate fluids once perfusion is restored)."}'),
  ('MED-0036', 'Medicine', 'Respiratory medicine', 'Interpreting lung function', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old woman has progressive breathlessness. Spirometry: FEV1 58% predicted, FVC 56% predicted, FEV1/FVC 0.84. Total lung capacity is 62% predicted, and the gas transfer factor (TLCO) and transfer coefficient (KCO) are both reduced. Which condition best fits this pattern?', '["Interstitial lung disease", "Chronic obstructive pulmonary disease", "Asthma between attacks", "Respiratory muscle weakness from myasthenia gravis", "Severe obesity"]', 0, 0, '## Reading the pattern in three steps

```flow
1. FEV1/FVC
   under 0.7 -> OBSTRUCTIVE (COPD, asthma, bronchiectasis)
   0.7 or more with low FVC -> possibly RESTRICTIVE -> confirm with LOW TLC
2. If restrictive: is the problem INSIDE the lung or OUTSIDE it?
   -> look at gas transfer (TLCO) and KCO
3. Gas transfer
   INTRINSIC (parenchymal) restriction: TLCO LOW, KCO LOW
        -> interstitial lung disease, fibrosis
   EXTRINSIC restriction (lung itself normal, just small):
        TLCO low, KCO NORMAL or HIGH
        -> obesity, kyphoscoliosis, pleural disease, neuromuscular weakness
```

| Pattern | FEV1/FVC | TLC | TLCO | KCO |
|---|---|---|---|---|
| COPD/emphysema | Low | Normal/high | Low | Low |
| Asthma | Low (reversible) | Normal/high | Normal or high | Normal or high |
| **Interstitial lung disease** | **Normal/high** | **Low** | **Low** | **Low** |
| Neuromuscular / obesity / chest wall | Normal/high | Low | Low | **Normal/HIGH** |
| Pulmonary vascular disease, anaemia | Normal | Normal | Low | Low |
| Pulmonary haemorrhage, polycythaemia | Normal | Normal | HIGH | HIGH |

> Key point: restriction with LOW KCO means the alveolar membrane itself is damaged, i.e. interstitial lung disease.', '{"1": "COPD is obstructive: FEV1/FVC under 0.7 with a normal or raised TLC (air trapping). Here the ratio is high and TLC is low.\n\n**Would be correct if** FEV1/FVC were below 0.7 with a high residual volume and a low TLCO in a long-term smoker.", "2": "Asthma is obstructive with reversibility, and gas transfer is normal or high. Between attacks spirometry may even be normal.\n\n**Would be correct if** FEV1/FVC were below 0.7 and improved by at least 12% and 200 mL after a bronchodilator.", "3": "Neuromuscular weakness does give restriction, but the lungs themselves are healthy, so KCO is normal or HIGH (the same blood in smaller lungs).\n\n**Would be correct if** TLC was low with a normal or raised KCO, a low maximal inspiratory pressure and a large fall in FVC on lying flat.", "4": "Obesity is an EXTRINSIC restriction. The lung tissue is normal, so KCO is preserved or raised.\n\n**Would be correct if** the pattern showed low lung volumes with a normal or high KCO in a patient with a very high BMI."}'),
  ('MED-0037', 'Medicine', 'Respiratory medicine', 'Alpha-1 antitrypsin deficiency', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 38-year-old man who has never smoked has progressive breathlessness. CT shows panacinar emphysema mainly in the LOWER lobes. His liver enzymes are mildly raised, and his brother had cirrhosis at 30. Which test will confirm the likely diagnosis?', '["Sweat chloride test", "Serum ceruloplasmin", "Serum ferritin and transferrin saturation", "Aspergillus-specific IgE", "Serum alpha-1 antitrypsin level and phenotyping (PiZZ)"]', 0, 4, '## A protease that goes unchecked

```flow
Mutation in SERPINA1 (Z allele, PiZZ homozygote), autosomal co-dominant
   -> abnormal alpha-1 antitrypsin folds wrongly
   -> TRAPPED inside hepatocytes -> LIVER damage: neonatal hepatitis, cirrhosis, HCC
      (liver biopsy: PAS-positive, diastase-resistant globules)
   -> LOW serum levels -> neutrophil ELASTASE unopposed in the lung
   -> PANACINAR emphysema, LOWER lobes, at a YOUNG age
      (smoking accelerates it dramatically)
   => diagnosis: low serum AAT level + phenotype/genotype
   => treat: STOP SMOKING (most important), standard COPD treatment,
      IV AAT augmentation in selected patients, liver or lung transplantation
```

| Emphysema type | Distribution | Typical cause |
|---|---|---|
| Centriacinar | UPPER lobes | Smoking |
| PANACINAR | LOWER lobes | Alpha-1 antitrypsin deficiency |
| Paraseptal | Subpleural, next to septa | Bullae, spontaneous pneumothorax in the young |

> Key point: emphysema in a young non-smoker + basal panacinar pattern + liver disease = alpha-1 antitrypsin deficiency.', '{"0": "Cystic fibrosis causes BRONCHIECTASIS (mainly upper lobe) and pancreatic insufficiency, not panacinar emphysema.\n\n**Would be correct if** a young adult had recurrent chest infections with Pseudomonas, bronchiectasis, malabsorption and male infertility.", "1": "Wilson disease causes liver disease and neuropsychiatric problems with low ceruloplasmin and Kayser-Fleischer rings. It does not cause emphysema.\n\n**Would be correct if** a young patient had liver disease with a tremor, dystonia or psychiatric symptoms and copper rings in the cornea.", "2": "Haemochromatosis causes cirrhosis, diabetes, skin pigmentation and arthropathy. It does not damage the lung.\n\n**Would be correct if** a middle-aged man had liver disease with bronze skin, diabetes and pain in the 2nd and 3rd MCP joints.", "3": "Aspergillus IgE is used to diagnose allergic bronchopulmonary aspergillosis, which gives central bronchiectasis in asthmatics, not panacinar emphysema.\n\n**Would be correct if** an asthmatic had worsening wheeze, fleeting infiltrates, eosinophilia and central bronchiectasis."}'),
  ('MED-0038', 'Medicine', 'Respiratory medicine', 'Allergic bronchopulmonary aspergillosis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old woman with long-standing asthma has had worsening wheeze and coughing up brown mucus plugs for months. Her blood eosinophils are 1.4 x 10^9/L, total IgE is 2,800 IU/mL, and Aspergillus fumigatus-specific IgE is raised. CT shows central (proximal) bronchiectasis and fleeting infiltrates. What is the most appropriate treatment?', '["Intravenous amphotericin B", "Surgical resection of the affected lobes", "Long-term azithromycin alone", "Oral prednisolone, with itraconazole as a steroid-sparing antifungal", "Increase the inhaled steroid dose alone"]', 3, 3, '## An allergy, not an invasion

```flow
Asthma or cystic fibrosis + inhaled Aspergillus spores
   -> fungus colonises the mucus, does NOT invade tissue
   -> HYPERSENSITIVITY (type I IgE + type III immune complex)
   -> brown MUCUS PLUGS, wheeze, fleeting infiltrates
   -> CENTRAL (proximal) BRONCHIECTASIS
   -> very high total IgE, Aspergillus-specific IgE/IgG, EOSINOPHILIA
   => SYSTEMIC STEROIDS (oral prednisolone) to suppress the reaction
   => ITRACONAZOLE (or voriconazole) lowers the fungal load and steroid needs
   => biologic (omalizumab) in steroid-dependent disease
   => follow total IgE to monitor response
```

| Aspergillus disease | Host | Main treatment |
|---|---|---|
| ABPA | Asthma, cystic fibrosis | Steroids + itraconazole |
| Aspergilloma (fungal ball) | Old cavity (TB) | Observe; surgery or embolisation if haemoptysis |
| Chronic pulmonary aspergillosis | Structural lung disease | Long-term oral azole |
| Invasive aspergillosis | Neutropenia, transplant | IV VORICONAZOLE |

> Key point: asthmatic + brown plugs + very high IgE + eosinophilia + central bronchiectasis = ABPA. Treat with oral steroids plus itraconazole.', '{"0": "IV amphotericin is for INVASIVE fungal infection in immunocompromised patients. ABPA is a hypersensitivity reaction without tissue invasion.\n\n**Would be correct if** a neutropenic or diabetic patient had mucormycosis, or invasive aspergillosis where voriconazole could not be used.", "1": "ABPA affects airways widely and responds to medical treatment. Lobectomy is not a treatment for it.\n\n**Would be correct if** she had an ASPERGILLOMA in an old TB cavity with life-threatening haemoptysis, or localised bronchiectasis not controlled medically.", "2": "Macrolides reduce exacerbations in bronchiectasis but do nothing to the allergic response to Aspergillus.\n\n**Would be correct if** she had non-ABPA bronchiectasis with three or more exacerbations a year despite airway clearance.", "4": "Inhaled steroids do not control the systemic hypersensitivity of an active ABPA flare. Systemic treatment is needed.\n\n**Would be correct if** she had uncontrolled asthma without ABPA (normal IgE and Aspergillus serology)."}'),
  ('MED-0039', 'Medicine', 'Respiratory medicine', 'Controlled oxygen in COPD', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 71-year-old man with severe COPD and a previous episode of hypercapnic respiratory failure arrives by ambulance with an exacerbation. His SpO2 is 84% on air. What is the appropriate initial oxygen prescription?', '["15 L/min through a non-rebreather mask, aiming for SpO2 98 to 100%", "No oxygen, because it will suppress his breathing", "Nasal cannula at 6 L/min, aiming for SpO2 94 to 98%", "Controlled oxygen through a 28% Venturi mask (or 24%), aiming for SpO2 88 to 92%, and check arterial gases", "High-flow nasal oxygen at 60 L/min and FiO2 1.0"]', 3, 3, '## Target saturations (BTS)

```flow
Patient at risk of HYPERCAPNIC respiratory failure?
   (COPD, previous hypercapnia, severe obesity, neuromuscular disease, chest wall deformity, CF)
   YES -> TARGET SpO2 88 to 92%
        -> 24% or 28% VENTURI mask (fixed, predictable FiO2)
        -> arterial or capillary gas within 30 to 60 minutes and after any change
   NO  -> TARGET SpO2 94 to 98%
   => critically ill (arrest, shock, major trauma): high-flow oxygen first, then titrate
```

Why too much oxygen raises CO2 in COPD:

| Mechanism | Effect |
|---|---|
| Loss of hypoxic pulmonary VASOCONSTRICTION | Perfusion returns to poorly ventilated units: more dead space |
| HALDANE effect | Oxygenated haemoglobin carries less CO2, releasing it into the blood |
| Reduced hypoxic drive (minor contributor) | Lower ventilation |

> Key point: COPD with CO2 retention gets controlled oxygen to 88 to 92%. Never withhold oxygen from a hypoxic patient.', '{"0": "Saturations of 98 to 100% in a known CO2 retainer risk worsening hypercapnia and acidosis (CO2 narcosis).\n\n**Would be correct if** he were in cardiac arrest, shock or major trauma, or had no risk of hypercapnia (and even then target 94 to 98% after stabilising).", "1": "Withholding oxygen at 84% causes dangerous tissue hypoxia. Hypoxia kills faster than hypercapnia.\n\n**Would be correct if** his SpO2 were already within his target range (88 to 92%) on air, when supplemental oxygen is not needed.", "2": "Nasal cannulae give an unpredictable FiO2, and 94 to 98% is the target for patients NOT at risk of CO2 retention.\n\n**Would be correct if** he had no risk factors for hypercapnia, for example pneumonia in a previously healthy adult.", "4": "100% high-flow oxygen without careful titration would over-oxygenate a CO2 retainer.\n\n**Would be correct if** he had severe hypoxaemic (type 1) respiratory failure without CO2 retention, with FiO2 titrated down to target."}'),
  ('MED-0040', 'Medicine', 'Respiratory medicine', 'Primary spontaneous pneumothorax', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A tall, thin 21-year-old man who smokes has had sudden left-sided chest pain and is breathless when walking. He is otherwise healthy, his SpO2 is 96% and his blood pressure is normal. Chest X-ray shows a left pneumothorax with a 3 cm rim at the hilum. He has no underlying lung disease. What is the most appropriate first intervention?', '["Needle aspiration, or an ambulatory drainage device", "Immediate large-bore surgical chest drain with suction", "Video-assisted thoracoscopic surgery with pleurodesis straight away", "High-flow oxygen and discharge without follow-up", "Needle decompression in the 2nd intercostal space as for tension"]', 0, 0, '## Primary vs secondary, symptoms vs size

```flow
Spontaneous pneumothorax
   PRIMARY (no lung disease; tall, thin young men, smoking)
     -> minimal symptoms -> CONSERVATIVE, outpatient follow-up (any size)
     -> SYMPTOMATIC (breathless, pain) and stable
         -> NEEDLE ASPIRATION or AMBULATORY device (BTS 2023)
         -> fails -> small-bore chest drain
   SECONDARY (COPD, CF, ILD; age over 50 smoker)
     -> usually ADMIT; small-bore drain if more than 2 cm or breathless
   TENSION or unstable -> immediate decompression
   => surgery (VATS bullectomy + pleurodesis):
      second episode, persistent air leak over 3 to 5 days, bilateral,
      high-risk jobs (pilots, divers)
   => advice: STOP SMOKING (main recurrence risk); NO flying until resolved; NO diving ever
```

> Key point: a stable but symptomatic primary pneumothorax is first treated with needle aspiration or an ambulatory device, not a large surgical drain.', '{"1": "Large surgical drains with suction are more painful and invasive, and are not needed for first-line drainage. Suction can cause re-expansion pulmonary oedema.\n\n**Would be correct if** this were a large haemothorax or haemopneumothorax after trauma, needing a large-bore drain.", "2": "Surgery is not first-line for a first primary pneumothorax, because most will not recur after one episode.\n\n**Would be correct if** this were a SECOND (recurrent) pneumothorax, there was a persistent air leak beyond 3 to 5 days, or he was a pilot or diver.", "3": "Oxygen speeds reabsorption of the air, but he is breathless and symptomatic, so he needs active intervention and follow-up.\n\n**Would be correct if** he had a small primary pneumothorax with minimal symptoms (conservative care, oxygen if admitted, outpatient review).", "4": "He is haemodynamically stable with normal saturations, so there is no tension.\n\n**Would be correct if** he had hypotension, tachycardia, tracheal deviation and rising distress, indicating tension."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0021' AND 'MED-0040';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 40) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 40);
