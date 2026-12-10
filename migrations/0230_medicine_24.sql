-- PGET Paper II and FCPS Part 1: Medicine, Emergencies and poisoning, 20 questions (MED-0461 to MED-0480).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0461', 'Medicine', 'Emergencies and poisoning', 'Symptomatic bradycardia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 76-year-old man presents with dizziness and a near-faint. Pulse is 34/min, BP 78/46 mmHg, he is pale and clammy. ECG shows complete heart block with broad escape complexes. What is the first drug to give?', '["IV adenosine 6 mg", "IV metoprolol", "IV atropine 500 micrograms, repeated, with transcutaneous pacing ready", "IV amiodarone 300 mg", "Oral theophylline"]', 2, 2, '## Bradycardia algorithm (Resuscitation Council UK)

```flow
Bradycardia -> ADVERSE FEATURES? (shock, syncope, ischaemia, heart failure)
 YES -> ATROPINE 500 micrograms IV, repeat to max 3 mg
        -> not responding: ISOPRENALINE or ADRENALINE infusion,
           TRANSCUTANEOUS PACING
 NO -> risk of asystole? (recent asystole, Mobitz II, complete heart block
       with broad QRS, pause over 3 s)
       YES -> seek expert help, arrange TRANSVENOUS PACING
Causes to check: drugs (beta-blockers, digoxin, CCB), hyperkalaemia,
 hypothyroidism, inferior MI
```

> Key point: bradycardia with shock is treated with IV atropine, then pacing or an adrenaline/isoprenaline infusion if it fails.', '{"0": "Adenosine causes AV block and would worsen bradycardia.\n\n**Would be correct if** he had a stable regular narrow-complex tachycardia (SVT).", "1": "Beta-blockers slow the heart further and drop BP.\n\n**Would be correct if** he had fast AF with good BP and no heart failure.", "3": "Amiodarone is for tachyarrhythmias.\n\n**Would be correct if** he had stable VT or shock-refractory VF.", "4": "Theophylline is not first-line and acts too slowly here.\n\n**Would be correct if** he had bradycardia after a spinal cord injury or inferior MI where atropine had failed, under specialist advice."}'),
  ('MED-0462', 'Medicine', 'Emergencies and poisoning', 'Haemorrhagic shock in trauma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man is brought in after a motorbike crash with a pelvic fracture. He is confused, pulse 136, BP 76/40 mmHg, capillary refill 5 seconds. A pelvic binder has been applied. What is the most appropriate fluid and drug resuscitation?', '["Activate major haemorrhage protocol: red cells and plasma (with platelets) in balanced ratio, plus tranexamic acid within 3 hours", "2 litres of crystalloid before any blood", "Red cells only, no plasma", "IV noradrenaline before any fluid", "Albumin 4.5% infusion"]', 0, 0, '## Major traumatic haemorrhage

```flow
Catastrophic bleeding -> control (pressure, tourniquet, PELVIC BINDER)
 -> ACTIVATE MAJOR HAEMORRHAGE PROTOCOL
 -> BLOOD PRODUCTS early: red cells : plasma about 1:1, platelets, cryo
    (limit crystalloid: dilutes clotting, worsens acidosis, hypothermia)
 -> TRANEXAMIC ACID 1 g within 3 HOURS (CRASH-2), then 1 g over 8 h
 -> permissive hypotension until bleeding controlled (not in head injury)
 -> definitive control: surgery or interventional radiology
 -> prevent lethal triad: HYPOTHERMIA, ACIDOSIS, COAGULOPATHY
```

| Class of shock | Blood loss | Signs |
|---|---|---|
| I | Under 15% | Normal |
| II | 15 to 30% | Tachycardia, narrow pulse pressure |
| III | 30 to 40% | Hypotension, confusion |
| IV | Over 40% | Severe hypotension, lethargy |

> Key point: haemorrhagic shock needs early balanced blood products and tranexamic acid within 3 hours, not large crystalloid volumes.', '{"1": "Large volumes of crystalloid worsen coagulopathy and hypothermia.\n\n**Would be correct if** he were hypovolaemic from vomiting and diarrhoea without bleeding.", "2": "Red cells alone cause dilutional coagulopathy in massive bleeding.\n\n**Would be correct if** he had chronic symptomatic anaemia without active bleeding.", "3": "Vasopressors before volume replacement worsen tissue perfusion in hypovolaemia.\n\n**Would be correct if** he had septic shock after adequate fluid resuscitation.", "4": "Albumin carries no oxygen or clotting factors.\n\n**Would be correct if** he needed albumin after large-volume paracentesis."}'),
  ('MED-0463', 'Medicine', 'Emergencies and poisoning', 'Choking adult', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old man in a restaurant suddenly clutches his throat after eating meat. He cannot speak, cough or breathe effectively but is still conscious. What should be done first?', '["Encourage him to keep coughing only", "Start chest compressions immediately", "Blind finger sweep of the mouth", "Chest thrusts instead of abdominal thrusts", "Up to 5 back blows, then up to 5 abdominal thrusts, repeating the cycle"]', 0, 4, '## Choking algorithm

```flow
Assess severity
 -> MILD (effective cough, can speak) -> encourage COUGHING, monitor
 -> SEVERE (ineffective cough, cannot speak/breathe), CONSCIOUS
    -> up to 5 BACK BLOWS
    -> up to 5 ABDOMINAL THRUSTS (Heimlich)
    -> repeat
    (infants: back blows + CHEST thrusts, NOT abdominal thrusts)
 -> UNCONSCIOUS -> call for help, start CPR (compressions)
After abdominal thrusts, examine for internal injury.
```

> Key point: a conscious adult with severe choking gets 5 back blows then 5 abdominal thrusts, repeated.', '{"0": "Coughing alone is right only when the cough is effective.\n\n**Would be correct if** he could speak and cough forcefully (mild obstruction).", "1": "Compressions start once he becomes unconscious.\n\n**Would be correct if** he collapsed and became unresponsive.", "2": "Blind sweeps can push the object further in.\n\n**Would be correct if** the object were clearly visible in the mouth and could be removed easily.", "3": "Abdominal thrusts are the standard for a non-pregnant adult.\n\n**Would be correct if** the choking adult were heavily pregnant or too obese to encircle the abdomen."}'),
  ('MED-0464', 'Medicine', 'Emergencies and poisoning', 'Care after return of spontaneous circulation', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man has ROSC after 3 shocks for VF arrest. He remains unresponsive and is intubated. ECG shows ST elevation in V1 to V4. BP is 104/66 mmHg on noradrenaline. What is the most important next step?', '["Emergency coronary angiography with PCI, with temperature control avoiding fever", "Extubate and observe on the ward", "CT head only, then return to ICU", "Thrombolysis is contraindicated; give heparin only", "Routine prophylactic antiepileptic drugs"]', 0, 0, '## Post-ROSC care

```flow
ROSC
 -> A: secure airway, B: SpO2 94 to 98%, normal CO2
 -> C: MAP 65 or more, 12-lead ECG
    -> ST ELEVATION (or likely cardiac cause, unstable) -> EMERGENCY ANGIOGRAPHY/PCI
 -> D: TEMPERATURE CONTROL: prevent fever (over 37.7 C) for at least 72 h
    (targeted 32 to 36 C acceptable)
 -> glucose control, treat seizures
 -> prognosis assessed after 72 h (multimodal)
```

> Key point: after VF arrest with ST elevation, the priority is emergency PCI, with temperature control to prevent fever.', '{"1": "He is comatose and needs intensive care.\n\n**Would be correct if** he had a brief arrest, was fully awake and protecting his airway after a reversible cause was treated.", "2": "CT head is useful when no cardiac cause is clear, but STEMI needs PCI.\n\n**Would be correct if** the ECG were normal and an intracranial bleed was suspected.", "3": "Primary PCI is preferred; CPR is a relative contraindication to lysis, but heparin alone does not open the artery.\n\n**Would be correct if** he had a stable NSTEMI awaiting angiography (anticoagulation).", "4": "Seizure prophylaxis is not recommended after ROSC.\n\n**Would be correct if** he had clinical or EEG-confirmed seizures, which should be treated."}'),
  ('MED-0465', 'Medicine', 'Emergencies and poisoning', 'Adult epiglottitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old man has 12 hours of severe sore throat, painful swallowing, drooling and a muffled voice. He sits leaning forward and has soft inspiratory stridor. The pharynx looks almost normal. What is the best initial approach?', '["Examine the throat with a tongue depressor in the emergency room", "Lie him flat and take bloods first", "Send home with oral penicillin", "Nebulised salbutamol and discharge", "Keep him calm and upright, call senior anaesthetics and ENT, secure the airway in theatre, then IV ceftriaxone"]', 0, 4, '## Acute epiglottitis

```flow
Haemophilus influenzae type b (less since vaccination), strep, staph
 -> rapid sore throat, ODYNOPHAGIA, DROOLING, MUFFLED ("hot potato") voice,
    TRIPOD position, STRIDOR
 -> throat may look normal (pain out of proportion)
 -> DO NOT examine the throat or upset the patient (complete obstruction)
 -> senior anaesthetist + ENT: airway in theatre (fibreoptic,
    surgical airway ready)
 -> IV CEFTRIAXONE (cefotaxime), steroids sometimes
 -> lateral neck X-ray: "THUMBPRINT" sign (only if stable)
```

> Key point: suspected epiglottitis is an airway emergency; avoid throat examination and secure the airway with senior help.', '{"0": "Instrumenting the throat can trigger complete obstruction.\n\n**Would be correct if** he had simple tonsillitis without stridor or drooling.", "1": "Lying flat worsens obstruction, and distressing procedures can precipitate it.\n\n**Would be correct if** he had no airway compromise.", "2": "This is life-threatening; discharge is unsafe.\n\n**Would be correct if** he had streptococcal tonsillitis with a high Centor score and no airway signs.", "3": "Stridor here is from upper airway swelling, not bronchospasm.\n\n**Would be correct if** he had mild asthma with wheeze that resolved."}'),
  ('MED-0466', 'Medicine', 'Emergencies and poisoning', 'Beta-blocker overdose', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old woman took 40 tablets of propranolol 2 hours ago. Pulse is 38/min, BP 70/40 mmHg, glucose 3.1 mmol/L, and she has had one seizure. Atropine has had no effect. What is the most appropriate next drug?', '["IV verapamil", "IV amiodarone", "IV digoxin-specific antibody fragments", "IV glucagon (then high-dose insulin with glucose if needed)", "Oral activated charcoal only and observe"]', 3, 3, '## Beta-blocker poisoning

```flow
Bradycardia, hypotension, HYPOGLYCAEMIA, heart block
 -> PROPRANOLOL (lipophilic, sodium-channel blockade) -> SEIZURES, broad QRS
 -> atropine
 -> GLUCAGON IV (raises cAMP, bypasses beta receptor)
 -> HIGH-DOSE INSULIN + glucose (HIET), vasopressors
 -> sodium bicarbonate for broad QRS
 -> pacing; lipid emulsion or ECMO if refractory
 -> charcoal within 1 h if airway safe
```

> Key point: beta-blocker overdose resistant to atropine is treated with IV glucagon, then high-dose insulin and vasopressors.', '{"0": "Verapamil is a calcium channel blocker and would worsen bradycardia and hypotension.\n\n**Would be correct if** she had stable SVT without beta-blocker overdose.", "1": "Amiodarone slows the heart and lowers BP further.\n\n**Would be correct if** she had stable VT unrelated to poisoning.", "2": "Digoxin Fab treats digoxin toxicity.\n\n**Would be correct if** she had digoxin overdose with hyperkalaemia and bradyarrhythmia.", "4": "She is critically unwell and beyond the 1-hour window; active treatment is needed.\n\n**Would be correct if** she had taken a small dose within 1 hour and was asymptomatic."}'),
  ('MED-0467', 'Medicine', 'Emergencies and poisoning', 'Calcium channel blocker overdose', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old man took a large overdose of modified-release amlodipine 6 hours ago. BP is 72/38 mmHg with a pulse of 110, he is warm and peripherally vasodilated, glucose is 14 mmol/L and lactate 5. He has had 2 L of fluid. What specific treatment should be started?', '["IV glucagon alone", "IV flumazenil", "IV naloxone", "IV calcium and high-dose insulin euglycaemic therapy, with vasopressors", "IV physostigmine"]', 3, 3, '## Calcium channel blocker (CCB) poisoning

| | Dihydropyridine (AMLODIPINE, nifedipine) | Non-dihydropyridine (verapamil, diltiazem) |
|---|---|---|
| Main effect | VASODILATION, reflex TACHYCARDIA | BRADYCARDIA, heart block |
| Both | HYPOTENSION, HYPERGLYCAEMIA (blocked insulin release), lactic acidosis | |

```flow
Fluids -> IV CALCIUM (gluconate or chloride)
 -> HIGH-DOSE INSULIN EUGLYCAEMIC THERAPY (1 unit/kg bolus + infusion + glucose,
    watch K)
 -> VASOPRESSORS (noradrenaline)
 -> lipid emulsion, ECMO if refractory
 -> modified-release: whole bowel irrigation, delayed toxicity
```

> Key point: severe CCB overdose is treated with IV calcium, high-dose insulin with glucose and vasopressors; hyperglycaemia is a clue.', '{"0": "Glucagon is far less effective in CCB poisoning.\n\n**Would be correct if** he had beta-blocker overdose with bradycardia and hypoglycaemia.", "1": "Flumazenil reverses benzodiazepines and can cause seizures.\n\n**Would be correct if** he had iatrogenic benzodiazepine oversedation with no dependence.", "2": "Naloxone reverses opioids.\n\n**Would be correct if** he had pinpoint pupils and respiratory depression.", "4": "Physostigmine reverses anticholinergic toxicity.\n\n**Would be correct if** he had dry hot skin, dilated pupils, urinary retention and delirium (e.g. datura)."}'),
  ('MED-0468', 'Medicine', 'Emergencies and poisoning', 'Cyanide poisoning in smoke inhalation', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old man is rescued from a house fire with soot in his mouth. He is confused, hypotensive and has a lactate of 12 mmol/L despite oxygen. Carboxyhaemoglobin is 12%. What additional antidote should be given?', '["IV methylene blue", "IV hydroxocobalamin", "IV naloxone", "Oral N-acetylcysteine", "IV deferoxamine"]', 1, 1, '## Cyanide

```flow
Sources: SMOKE from burning plastics, wool, silk; industrial (electroplating);
 sodium nitroprusside; cassava, apricot kernels
 -> blocks CYTOCHROME OXIDASE -> cells cannot use O2
 -> severe LACTIC ACIDOSIS (lactate over 8 in fire victim suggests cyanide),
    seizures, collapse; venous blood bright red
 -> 100% oxygen + HYDROXOCOBALAMIN (binds cyanide -> cyanocobalamin)
 -> alternatives: sodium thiosulfate, dicobalt edetate (if certain)
```

Fire victims often have both CO and cyanide poisoning.

> Key point: a smoke-inhalation victim with severe lactic acidosis despite oxygen needs IV hydroxocobalamin for cyanide.', '{"0": "Methylene blue treats methaemoglobinaemia.\n\n**Would be correct if** he had cyanosis with chocolate-brown blood after dapsone or nitrites, with methaemoglobin over 30%.", "2": "Naloxone reverses opioids.\n\n**Would be correct if** he had pinpoint pupils and slow breathing after heroin.", "3": "NAC treats paracetamol poisoning.\n\n**Would be correct if** he had taken a paracetamol overdose above the treatment line.", "4": "Deferoxamine treats iron poisoning.\n\n**Would be correct if** a child had vomiting, GI bleeding and shock after taking iron tablets."}'),
  ('MED-0469', 'Medicine', 'Emergencies and poisoning', 'Kerosene ingestion in a child', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 2-year-old boy in a village drank kerosene from a soft-drink bottle 1 hour ago. He coughed and choked at the time and now has a mild cough, respiratory rate 40 and SpO2 95%. His mother wants him to vomit it up. What is the correct advice?', '["Routine antibiotics and steroids", "Gastric lavage immediately", "Give activated charcoal", "Give milk and discharge home now", "Do not induce vomiting or give charcoal; observe for at least 6 hours for chemical pneumonitis, with oxygen if needed"]', 0, 4, '## Hydrocarbon (kerosene) ingestion

```flow
Common in children in Pakistan (stored in drink bottles)
 -> low viscosity -> ASPIRATION -> CHEMICAL PNEUMONITIS (main danger)
 -> cough, choking, tachypnoea, fever; CNS depression
 -> DO NOT induce vomiting or lavage (more aspiration)
 -> charcoal does not bind hydrocarbons
 -> observe at least 6 h; chest X-ray (changes may lag); oxygen, support
 -> antibiotics and steroids are not routinely needed
Prevention: never store kerosene in drink bottles.
```

> Key point: never make a child vomit after kerosene ingestion; the danger is aspiration pneumonitis, so observe and support breathing.', '{"0": "Prophylactic antibiotics and steroids do not improve chemical pneumonitis.\n\n**Would be correct if** antibiotics were given because fever and new infiltrates persisted beyond 48 hours, suggesting secondary bacterial pneumonia.", "1": "Lavage increases aspiration risk with hydrocarbons.\n\n**Would be correct if** an intubated adult had a life-threatening amount of a non-hydrocarbon poison within 1 hour (rarely used).", "2": "Charcoal does not adsorb hydrocarbons and may cause vomiting.\n\n**Would be correct if** he had swallowed a toxic dose of a drug such as carbamazepine within 1 hour, with a protected airway.", "3": "He is tachypnoeic after choking and needs observation for pneumonitis.\n\n**Would be correct if** he had been observed for 6 hours with normal breathing and saturation."}'),
  ('MED-0470', 'Medicine', 'Emergencies and poisoning', 'Datura (anticholinergic) poisoning', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old man is brought in agitated and confused after eating seeds from a roadside plant. He is picking at the air, has hot dry flushed skin, dilated pupils, temperature 38.8 C, pulse 140, a palpable bladder and absent bowel sounds. What is the toxidrome?', '["Cholinergic (organophosphate) syndrome", "Opioid toxidrome", "Sympathomimetic toxidrome", "Anticholinergic syndrome", "Sedative-hypnotic toxidrome"]', 3, 3, '## Toxidromes

| Toxidrome | Pupils | Skin | Other |
|---|---|---|---|
| ANTICHOLINERGIC (datura, antihistamines, TCAs) | DILATED | HOT, DRY, flushed | Delirium, urinary RETENTION, no bowel sounds, tachycardia |
| Cholinergic (organophosphates) | PINPOINT | SWEATY | Salivation, lacrimation, diarrhoea, bradycardia, bronchorrhoea |
| Sympathomimetic (cocaine, amphetamine) | Dilated | SWEATY | Agitation, tachycardia, hypertension |
| Opioid | Pinpoint | Normal | Coma, slow breathing |
| Sedative | Normal | Normal | Coma, normal vital signs |

"Hot as a hare, dry as a bone, red as a beet, blind as a bat, mad as a hatter, full as a flask."

Treat: supportive, benzodiazepines for agitation, catheter, cooling; PHYSOSTIGMINE in selected cases (not with TCA).

> Key point: delirium with dry hot skin, dilated pupils and urinary retention = anticholinergic toxidrome, e.g. datura seeds.', '{"0": "Cholinergic poisoning causes pinpoint pupils, sweating and secretions.\n\n**Would be correct if** a farmer had drooling, pinpoint pupils and bradycardia after spraying pesticide.", "1": "Opioids cause small pupils and coma with slow breathing.\n\n**Would be correct if** he were unresponsive with pinpoint pupils and respiratory rate 6.", "2": "Sympathomimetics cause dilated pupils too, but the skin is SWEATY and bowel sounds are present.\n\n**Would be correct if** he were sweating, hypertensive and agitated after cocaine.", "4": "Sedatives cause drowsiness with normal vital signs.\n\n**Would be correct if** he were drowsy with normal pupils after a benzodiazepine overdose."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0471', 'Medicine', 'Emergencies and poisoning', 'Scorpion sting', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 10-year-old boy in rural Sindh was stung by a scorpion 3 hours ago. He has severe local pain, cold extremities, sweating, vomiting, BP 170/110 mmHg and crackles at both lung bases. What is the most appropriate drug?', '["IV atropine", "IV furosemide alone", "Oral prazosin (with scorpion antivenom where available)", "Oral nifedipine as the specific treatment", "IV calcium gluconate"]', 2, 2, '## Scorpion envenomation (South Asia: Mesobuthus tamulus)

```flow
Venom opens sodium channels -> massive CATECHOLAMINE release (autonomic storm)
 -> early cholinergic: sweating, vomiting, salivation
 -> then adrenergic: HYPERTENSION, tachycardia, cold peripheries,
    MYOCARDITIS, PULMONARY OEDEMA
 -> PRAZOSIN (alpha-1 blocker) is the key drug: reverses the alpha storm
 -> SCORPION ANTIVENOM (where available) with prazosin
 -> local pain: lidocaine infiltration
 -> AVOID atropine (worsens tachycardia and hypertension)
```

> Key point: autonomic storm after a scorpion sting is treated with prazosin, plus antivenom where available; atropine is harmful.', '{"0": "Atropine worsens the adrenergic storm and pulmonary oedema.\n\n**Would be correct if** he had organophosphate poisoning with bronchorrhoea and bradycardia.", "1": "Furosemide alone does not reverse the alpha-mediated vasoconstriction driving the oedema.\n\n**Would be correct if** he had fluid-overload pulmonary oedema from heart failure.", "3": "Nifedipine causes reflex tachycardia and is less effective than prazosin.\n\n**Would be correct if** a pregnant woman had severe hypertension in pre-eclampsia (one option among several).", "4": "Calcium is not a treatment for scorpion stings.\n\n**Would be correct if** he had hyperkalaemia with ECG changes or hypocalcaemic tetany."}'),
  ('MED-0472', 'Medicine', 'Emergencies and poisoning', 'Electrical injury', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old electrician touched a high-voltage line. He has small entry and exit burns on his hand and foot, is now alert, with ECG showing sinus rhythm. Urine is dark and CK is 25,000 U/L. What is the most important next step?', '["Dress the small burns and discharge", "Burns formula fluids based only on visible burn area", "Oral fluids at home", "Fasciotomy of all limbs immediately", "Admit for cardiac monitoring, aggressive IV fluids aiming for good urine output, and monitor for compartment syndrome"]', 0, 4, '## Electrical injury

```flow
High voltage (over 1,000 V) -> current through deep tissues
 -> small skin burns hide DEEP muscle damage ("tip of the iceberg")
 -> RHABDOMYOLYSIS -> myoglobinuria -> AKI
 -> ARRHYTHMIAS (VF with AC current, asystole with DC/lightning)
 -> COMPARTMENT SYNDROME, cataracts, neurological injury
 -> ECG + cardiac monitoring (high voltage, abnormal ECG, LOC)
 -> IV fluids titrated to urine output (over 1 to 2 mL/kg/h if myoglobinuria)
 -> fasciotomy if compartment syndrome develops
```

Burn formulas UNDERESTIMATE fluid needs in electrical injury.

> Key point: high-voltage injury causes hidden muscle damage; admit for monitoring and aggressive fluids for rhabdomyolysis.', '{"0": "Small skin wounds hide deep muscle injury and rhabdomyolysis.\n\n**Would be correct if** he had a low-voltage household shock with normal ECG, no loss of consciousness and no other injuries.", "1": "Burn formulas based on surface area underestimate needs after electrical injury.\n\n**Would be correct if** he had extensive thermal flame burns.", "2": "Oral fluids at home are unsafe with rhabdomyolysis and arrhythmia risk.\n\n**Would be correct if** he had a minor low-voltage shock and was entirely well.", "3": "Fasciotomy is done only when compartment syndrome develops.\n\n**Would be correct if** one forearm became tense with pain on passive stretch and raised compartment pressure."}'),
  ('MED-0473', 'Medicine', 'Emergencies and poisoning', 'Drowning', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 7-year-old boy is pulled from a canal after about 3 minutes under water. He is not breathing but has a slow pulse. What is the first step in resuscitation?', '["Start chest compressions without breaths", "Open the airway and give 5 rescue breaths, then reassess", "Abdominal thrusts to drain water from the lungs", "Wait for a defibrillator before any action", "Place him upside down to drain the airway"]', 1, 1, '## Drowning

```flow
Problem is HYPOXIA
 -> remove from water safely (rescuer safety first)
 -> AIRWAY + 5 RESCUE BREATHS first (prioritise oxygenation)
 -> no signs of life -> CPR (15:2 in children by healthcare providers)
 -> do NOT try to drain water (abdominal thrusts delay ventilation,
    cause vomiting and aspiration)
 -> high-flow O2, consider spinal injury only if diving/trauma
 -> hypothermia common: rewarm; prolonged resuscitation may succeed
 -> admit: risk of delayed ARDS ("secondary drowning")
```

> Key point: drowning is a hypoxic arrest; open the airway and give 5 rescue breaths first.', '{"0": "Compression-only CPR is unsuitable for hypoxic arrests such as drowning and children.\n\n**Would be correct if** an untrained bystander were helping an adult with a sudden witnessed cardiac collapse.", "2": "Abdominal thrusts delay ventilation and cause aspiration.\n\n**Would be correct if** he were choking on food while conscious.", "3": "Delaying ventilation worsens hypoxic injury; shockable rhythms are uncommon in drowning.\n\n**Would be correct if** a defibrillator were already attached and showed VF.", "4": "Hanging upside down wastes time and risks aspiration.\n\n**Would be correct if** this were an infant choking, when back blows are given head-down along the forearm."}'),
  ('MED-0474', 'Medicine', 'Emergencies and poisoning', 'High-altitude cerebral oedema', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old trekker who climbed rapidly to 4,800 m in the Karakoram has headache, vomiting, confusion and an ataxic gait. SpO2 is 74%. Weather allows descent. What is the most important treatment?', '["Rest at the same altitude for 2 days", "Immediate descent with oxygen and dexamethasone", "Acetazolamide alone and continue climbing", "Oral nifedipine alone", "Paracetamol and rest overnight"]', 1, 1, '## Altitude illness

| | AMS | HACE | HAPE |
|---|---|---|---|
| Features | Headache, nausea, fatigue, poor sleep | AMS + CONFUSION, ATAXIA, drowsiness | Breathlessness at rest, cough, crackles, cyanosis |
| Treatment | Stop ascent, analgesia, acetazolamide | DESCENT, O2, DEXAMETHASONE | DESCENT, O2, NIFEDIPINE |

```flow
Prevention: ascend slowly (over 3,000 m: about 300 to 500 m sleeping
 altitude per day, rest day every 3 to 4 days); acetazolamide prophylaxis
DESCENT is the definitive treatment for HACE and HAPE; portable
 hyperbaric (Gamow) bag if descent impossible
```

> Key point: ataxia and confusion at altitude are HACE; descend immediately with oxygen and dexamethasone.', '{"0": "Staying at altitude with HACE can be fatal.\n\n**Would be correct if** he had mild AMS (headache only) without neurological signs.", "2": "Continuing ascent with HACE is dangerous.\n\n**Would be correct if** acetazolamide were used as prophylaxis before a planned ascent.", "3": "Nifedipine treats HAPE, not cerebral oedema.\n\n**Would be correct if** he had breathlessness at rest with crackles (HAPE) and descent was delayed.", "4": "Simple analgesia is for mild AMS headache.\n\n**Would be correct if** he had a mild headache without ataxia or confusion."}'),
  ('MED-0475', 'Medicine', 'Emergencies and poisoning', 'Accidental hypothermia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'An 80-year-old woman is found on her kitchen floor in winter. Core temperature is 29 C, she is drowsy, pulse 40 and BP 90/50 mmHg. ECG shows bradycardia with J (Osborn) waves. How should she be managed?', '["Vigorous limb rubbing and walking her to warm up", "Handle gently, active external and internal rewarming with warm IV fluids, and cardiac monitoring", "Immediate atropine and pacing for the bradycardia", "Rapid immersion in a hot bath", "No treatment until temperature is above 32 C"]', 1, 1, '## Hypothermia

| Grade | Core temperature | Features |
|---|---|---|
| Mild | 32 to 35 C | Shivering, confusion |
| Moderate | 28 to 32 C | Shivering stops, drowsy, BRADYCARDIA, J WAVES |
| Severe | Under 28 C | Coma, VF risk, asystole |

```flow
GENTLE HANDLING (rough movement triggers VF)
 -> remove wet clothes, insulate
 -> ACTIVE rewarming: forced-air blankets, WARM IV FLUIDS (38 to 42 C),
    warm humidified O2
 -> severe/arrest: ECMO / cardiopulmonary bypass
 -> bradycardia is physiological: no atropine/pacing usually
 -> in arrest under 30 C: up to 3 shocks, withhold drugs;
    "not dead until warm and dead"
 -> look for cause: hypothyroidism, sepsis, stroke, fall, drugs
```

> Key point: moderate hypothermia needs gentle handling, active rewarming and monitoring; the bradycardia usually corrects with warming.', '{"0": "Rough handling can trigger VF in a cold heart.\n\n**Would be correct if** she were a mildly cold but shivering walker who could exercise safely.", "2": "Hypothermic bradycardia is physiological and corrects with rewarming; the cold heart responds poorly to atropine.\n\n**Would be correct if** she were normothermic with symptomatic complete heart block.", "3": "Sudden heat causes vasodilation and collapse (rewarming shock).\n\n**Would be correct if** a young fit person had mild hypothermia after a swim, with warm-water immersion used carefully.", "4": "Delaying rewarming risks arrhythmia and death.\n\n**Would be correct if** she were mildly cold at 35 C and only needed passive insulation."}'),
  ('MED-0476', 'Medicine', 'Emergencies and poisoning', 'Cocaine-associated chest pain', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old man has central chest pain an hour after snorting cocaine. He is agitated and sweaty, pulse 128, BP 182/108 mmHg, pupils dilated. ECG shows sinus tachycardia without ST elevation; first troponin is normal. What is the first-line drug?', '["IV benzodiazepine (e.g. diazepam or lorazepam), with aspirin and nitrates", "IV metoprolol", "IV haloperidol", "Immediate thrombolysis", "IV adrenaline"]', 0, 0, '## Cocaine toxicity

```flow
Blocks reuptake of noradrenaline, dopamine, serotonin
 -> SYMPATHOMIMETIC: agitation, hyperthermia, tachycardia, hypertension,
    dilated pupils, sweating
 -> CORONARY VASOSPASM + thrombosis -> chest pain, MI; aortic dissection;
    stroke; seizures; sodium-channel block (broad QRS)
 -> FIRST: BENZODIAZEPINES (calm, lower HR and BP)
 -> aspirin, GTN; calcium channel blocker or phentolamine for BP
 -> AVOID BETA-BLOCKERS (unopposed alpha -> worse vasospasm/hypertension)
 -> STEMI -> primary PCI
 -> broad QRS -> sodium bicarbonate
```

> Key point: cocaine chest pain is treated first with benzodiazepines, aspirin and nitrates; avoid beta-blockers.', '{"1": "Beta-blockers leave alpha effects unopposed, worsening vasospasm and BP.\n\n**Would be correct if** he had an NSTEMI unrelated to cocaine with ongoing tachycardia and no heart failure.", "2": "Haloperidol lowers the seizure threshold and impairs heat loss in stimulant toxicity.\n\n**Would be correct if** he had acute psychosis without sympathomimetic toxicity, after benzodiazepines failed.", "3": "Thrombolysis is not indicated without ST elevation and risks bleeding if hypertension or dissection.\n\n**Would be correct if** he had STEMI and PCI was not available within 120 minutes, with BP controlled.", "4": "Adrenaline worsens tachycardia and hypertension.\n\n**Would be correct if** he had anaphylaxis or cardiac arrest."}'),
  ('MED-0477', 'Medicine', 'Emergencies and poisoning', 'MDMA (ecstasy) hyponatraemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 19-year-old woman took ecstasy at a party and drank large amounts of water. Now she is confused with a headache and has a seizure. Sodium is 118 mmol/L, temperature 37.4 C. What is the immediate treatment?', '["Large volumes of 0.9% saline", "Fluid restriction alone", "IV 5% dextrose", "IV 2.7% or 3% hypertonic saline bolus (e.g. 150 mL), repeated as needed with sodium checks", "Oral tolvaptan"]', 3, 3, '## MDMA toxicity

```flow
MDMA -> serotonin + noradrenaline release
 -> HYPERTHERMIA, serotonin syndrome, rhabdomyolysis, DIC, AKI
 -> HYPONATRAEMIA: SIADH (ADH release) + drinking large volumes of water
    (women more susceptible)
 -> cerebral oedema -> seizures, coma
SEVERE SYMPTOMATIC HYPONATRAEMIA (seizures, reduced consciousness)
 -> 150 mL 3% (or 2.7%) saline over 20 min, repeat up to 2 to 3 times
 -> aim to raise Na by 4 to 6 mmol/L quickly, then limit to 10 in 24 h
Hyperthermia -> active cooling, benzodiazepines, dantrolene (selected)
```

> Key point: hyponatraemic seizures after ecstasy need prompt hypertonic saline boluses to raise sodium by 4 to 6 mmol/L.', '{"0": "Isotonic saline raises sodium too slowly in SIADH-type hyponatraemia and may worsen it.\n\n**Would be correct if** she were hypovolaemic from vomiting with mild hyponatraemia.", "1": "Restriction is too slow for seizures from cerebral oedema.\n\n**Would be correct if** she had chronic mild asymptomatic SIADH.", "2": "5% dextrose is effectively free water and lowers sodium further.\n\n**Would be correct if** she had hypernatraemia from water loss.", "4": "Tolvaptan acts slowly and is not for acute severe symptoms.\n\n**Would be correct if** she had chronic euvolaemic SIADH resistant to fluid restriction, under specialist care."}'),
  ('MED-0478', 'Medicine', 'Emergencies and poisoning', 'Isoniazid overdose', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old woman on TB treatment took 30 isoniazid tablets 1 hour ago. She has had repeated seizures not stopped by two doses of lorazepam, and has a severe high anion gap metabolic acidosis. What is the specific antidote?', '["IV thiamine", "IV phenytoin", "IV pyridoxine (vitamin B6), gram for gram of isoniazid taken", "IV naloxone", "IV flumazenil"]', 2, 2, '## Isoniazid toxicity

```flow
Isoniazid -> depletes PYRIDOXINE (B6) -> less GABA synthesis
 -> REFRACTORY SEIZURES (benzodiazepines need GABA to work),
    lactic (high anion gap) ACIDOSIS, coma
 -> IV PYRIDOXINE: 1 g per g of isoniazid (5 g if unknown)
 -> benzodiazepines work better once B6 is given
 -> phenytoin is ineffective
Chronic: peripheral neuropathy (prevent with B6 10 to 25 mg daily),
 hepatitis, drug-induced lupus
```

> Key point: seizures from isoniazid overdose that resist benzodiazepines need IV pyridoxine.', '{"0": "Thiamine treats Wernicke encephalopathy.\n\n**Would be correct if** an alcohol-dependent patient had confusion, ataxia and ophthalmoplegia.", "1": "Phenytoin does not work for isoniazid seizures.\n\n**Would be correct if** she had generalised convulsive status epilepticus from epilepsy after benzodiazepines.", "3": "Naloxone reverses opioid toxicity.\n\n**Would be correct if** she had pinpoint pupils and respiratory depression from heroin.", "4": "Flumazenil can provoke seizures and is not an antidote here.\n\n**Would be correct if** she had iatrogenic benzodiazepine over-sedation without seizure history."}'),
  ('MED-0479', 'Medicine', 'Emergencies and poisoning', 'Button battery ingestion', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 2-year-old girl was seen swallowing a coin-sized button battery 1 hour ago. She is drooling and refusing food. X-ray shows a round object with a double-ring (halo) outline in the upper oesophagus. What is the correct management?', '["Observe and repeat X-ray in 24 hours", "Give activated charcoal", "Emergency endoscopic removal as soon as possible (within 2 hours), with honey en route if over 1 year and within 12 hours", "Give a laxative to speed passage", "Discharge as it will pass naturally"]', 2, 2, '## Button battery ingestion

```flow
Battery lodged in OESOPHAGUS -> current generates HYDROXIDE at the mucosa
 -> LIQUEFACTIVE NECROSIS within 2 hours
 -> perforation, TRACHEO-OESOPHAGEAL FISTULA, AORTO-OESOPHAGEAL FISTULA (fatal)
 -> X-ray: DOUBLE-RING (halo) sign (vs coin: single edge)
 -> OESOPHAGEAL battery -> EMERGENCY ENDOSCOPIC REMOVAL
 -> HONEY (or sucralfate in hospital) every 10 min, if over 1 year and
    under 12 h, to coat the battery while awaiting removal
 -> battery in stomach and well: may pass; follow-up X-ray/symptoms
```

> Key point: a button battery stuck in the oesophagus is an emergency needing endoscopic removal within hours.', '{"0": "Waiting allows severe burns and perforation within hours.\n\n**Would be correct if** a coin (not a battery) had passed into the stomach in a well child.", "1": "Charcoal does not bind a battery; it only clouds the view at endoscopy and the burn is caused by current and alkali at the mucosa, not by absorption.\n\n**Would be correct if** the child had swallowed a toxic dose of a drug that charcoal binds (e.g. carbamazepine or theophylline) within the last hour and the airway were protected.", "3": "Laxatives do not move an oesophageal object.\n\n**Would be correct if** a battery had already passed beyond the stomach in a well older child, to aid passage.", "4": "Oesophageal batteries cause fatal injury.\n\n**Would be correct if** the object were a small smooth coin already in the stomach of a well child."}'),
  ('MED-0480', 'Medicine', 'Emergencies and poisoning', 'Local anaesthetic systemic toxicity', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'During a large-volume local anaesthetic block with bupivacaine, a patient reports perioral tingling and a metallic taste, then has a seizure, followed by broad-complex bradycardia and hypotension. What specific treatment should be given in addition to airway support and seizure control?', '["IV 20% lipid emulsion", "IV naloxone", "IV flumazenil", "IV lidocaine", "IV dantrolene"]', 0, 0, '## Local anaesthetic systemic toxicity (LAST)

```flow
Intravascular injection or overdose (BUPIVACAINE most cardiotoxic)
 -> CNS: perioral tingling, metallic taste, tinnitus, agitation -> SEIZURES -> coma
 -> CVS: bradycardia, broad QRS, arrhythmias, hypotension, arrest
 -> STOP injecting, call for help, 100% O2, airway
 -> benzodiazepine for seizures
 -> IV 20% LIPID EMULSION: bolus 1.5 mL/kg, then infusion
 -> prolonged CPR may be needed
Max doses: lidocaine 3 mg/kg (7 mg/kg with adrenaline), bupivacaine 2 mg/kg
```

> Key point: local anaesthetic toxicity causing seizures and cardiovascular collapse is treated with IV 20% lipid emulsion.', '{"1": "Naloxone reverses opioids.\n\n**Would be correct if** respiratory depression followed intrathecal or IV opioid.", "2": "Flumazenil reverses benzodiazepines and may worsen seizures.\n\n**Would be correct if** oversedation followed midazolam in a non-dependent patient.", "3": "Lidocaine is another local anaesthetic and would add to toxicity.\n\n**Would be correct if** he had stable VT without local anaesthetic toxicity (rarely used now).", "4": "Dantrolene treats malignant hyperthermia.\n\n**Would be correct if** he had rising temperature, rigidity and high CO2 after a volatile anaesthetic."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0461' AND 'MED-0480';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 480) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 480);
