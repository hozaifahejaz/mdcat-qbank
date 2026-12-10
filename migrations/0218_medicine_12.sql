-- PGET Paper II and FCPS Part 1: Medicine, Emergencies and poisoning, 20 questions (MED-0221 to MED-0240).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0221', 'Medicine', 'Emergencies and poisoning', 'Anaphylaxis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old man is stung by a wasp. Within 10 minutes he has widespread urticaria, swollen lips, wheeze, stridor and BP 78/40 mmHg. What is the first drug and route?', '["Chlorphenamine 10 mg IV as the first drug", "Hydrocortisone 200 mg IV as the first drug", "Adrenaline 1 mg IV bolus (1 mg/10 mL) immediately", "Salbutamol nebuliser alone", "Adrenaline 500 micrograms (0.5 mL of 1 mg/mL) intramuscularly into the anterolateral thigh, repeated after 5 minutes if needed"]', 0, 4, '## Anaphylaxis

```flow
Sudden Airway and/or Breathing and/or Circulation problem
   (+/- skin/mucosal changes) after a trigger
   => call for help, lie flat (sit if breathing difficult; left lateral
      if pregnant), remove trigger
   => IM ADRENALINE (1 mg/mL): adult 500 micrograms, child 6 to 12 y:
      300 micrograms, child under 6: 150 micrograms
      ANTEROLATERAL THIGH; repeat every 5 minutes if no improvement
   => high-flow oxygen, IV FLUID bolus (500 to 1,000 mL crystalloid)
   => REFRACTORY (2 IM doses fail): adrenaline INFUSION by experts
   => antihistamine (non-sedating, oral) for skin symptoms AFTER stabilising
   => steroids NOT routine (Resus Council 2021)
   => mast cell TRYPTASE (soon after, 1 to 2 h, 24 h)
   => observe 6 to 12 h (biphasic); 2 auto-injectors; allergy clinic
```

> Key point: anaphylaxis is treated first with IM adrenaline 0.5 mg into the thigh, repeated every 5 minutes; antihistamines and steroids are not first-line.', '{"0": "Antihistamines act slowly, do not treat airway or circulation, and are not first-line in anaphylaxis.\n\n**Would be correct if** he had isolated urticaria and itch after the sting with no airway, breathing or circulation problem.", "1": "Steroids do not act in time and are no longer routine in anaphylaxis.\n\n**Would be correct if** he had refractory anaphylaxis or coexisting severe asthma, as an adjunct after adrenaline.", "2": "IV bolus adrenaline 1 mg is the cardiac ARREST dose; given to a patient with a pulse it can cause fatal arrhythmias and hypertension.\n\n**Would be correct if** he had progressed to cardiac arrest, when IV/IO adrenaline 1 mg is given per ALS.", "3": "Bronchodilators treat wheeze but not the airway oedema or shock.\n\n**Would be correct if** he had an asthma attack without anaphylaxis, or as an adjunct for persistent bronchospasm after adrenaline."}'),
  ('MED-0222', 'Medicine', 'Emergencies and poisoning', 'Staggered paracetamol overdose', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old woman has taken paracetamol 1 g four times a day plus extra tablets over the last 36 hours for toothache, totalling about 10 g. She weighs 50 kg. She feels nauseated. ALT is 85 U/L and paracetamol level is 28 mg/L. What should be done?', '["Plot the level on the nomogram and treat only if above the line", "Give activated charcoal and discharge", "Discharge because the level is low", "Wait 4 hours and repeat the level before deciding", "Start IV acetylcysteine now; the treatment nomogram cannot be used for a staggered overdose"]', 0, 4, '## Paracetamol overdose

```flow
Toxic metabolite NAPQI (CYP2E1) normally conjugated with GLUTATHIONE
   -> overdose exhausts glutathione -> centrilobular (zone 3) necrosis
   SINGLE acute ingestion, known time (4 to 15 h):
      -> 4-h level on the nomogram (UK line: 100 mg/L at 4 h)
      -> above -> acetylcysteine
   TREAT IMMEDIATELY (do not wait for level) if:
      - STAGGERED overdose (over more than 1 hour)
      - time unknown
      - presents over 8 h after a significant dose (over 150 mg/kg)
      - any evidence of liver injury (raised ALT, INR)
   => ACETYLCYSTEINE (12-hour SNAP or 21-hour regimen)
      replenishes glutathione; anaphylactoid reactions -> pause,
      antihistamine, restart
   => King''s College criteria for transplant: pH under 7.3, or
      INR over 6.5 + creatinine over 300 + grade 3/4 encephalopathy
```

> Key point: staggered paracetamol overdoses cannot be judged on the nomogram; start acetylcysteine immediately.', '{"0": "The nomogram is valid only for a single acute ingestion at a known time.\n\n**Would be correct if** she had taken a single overdose at a known time and the level were drawn 4 to 15 hours afterwards.", "1": "Charcoal is useful only within about 1 hour of a large ingestion; she needs acetylcysteine.\n\n**Would be correct if** she had swallowed over 150 mg/kg as a single dose under 1 hour ago and was alert.", "2": "In staggered overdose a ''low'' level can still be dangerous; her ALT is already raised.\n\n**Would be correct if** a single small dose under 75 mg/kg had been taken with normal ALT and a 4-h level well below the line.", "3": "Delay risks liver failure; treatment is most effective early.\n\n**Would be correct if** a single acute overdose had been taken only 2 hours ago, when the 4-hour level is awaited (treat at once if over 8 hours)."}'),
  ('MED-0223', 'Medicine', 'Emergencies and poisoning', 'Organophosphate poisoning', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old farmer from southern Punjab is brought in after drinking a pesticide. He is drowsy, sweating profusely, with pinpoint pupils, drooling, bronchorrhoea with crackles, bradycardia (48/min), diarrhoea and muscle fasciculations. What is the key immediate treatment?', '["IV naloxone", "IV atropine in doubling doses until the chest is clear, heart rate over 80 and systolic BP over 80, with oxygen and airway support", "Fixed single dose of atropine 0.6 mg only", "IV flumazenil", "Gastric lavage as the first priority before atropine"]', 1, 1, '## Organophosphate poisoning (cholinergic crisis)

```flow
Organophosphate irreversibly inhibits ACETYLCHOLINESTERASE
   -> ACh excess at:
      MUSCARINIC: DUMBELS (Diarrhoea, Urination, Miosis, Bronchorrhoea/
         Bronchospasm/Bradycardia, Emesis, Lacrimation, Salivation/Sweating)
      NICOTINIC: fasciculations -> weakness -> PARALYSIS
      CNS: confusion, seizures, coma
   => ABC, oxygen, decontaminate (remove clothes, wash skin; staff PPE)
   => ATROPINE 1 to 3 mg IV, DOUBLE every 5 min until "ATROPINISED":
      clear chest on auscultation, HR over 80, SBP over 80,
      dry axillae, pupils no longer pinpoint; then infusion
      (large total doses may be needed)
   => PRALIDOXIME (oxime) early to reactivate the enzyme (variable benefit)
   => benzodiazepines for seizures; ventilation for respiratory failure
   => watch for INTERMEDIATE SYNDROME (24 to 96 h: proximal and
      respiratory weakness)
```

Atropine treats muscarinic effects only; it does not reverse nicotinic weakness.

> Key point: organophosphate poisoning is treated with IV atropine titrated in doubling doses until the chest is clear and heart rate and BP are restored, plus airway support.', '{"0": "Opioids cause pinpoint pupils but not sweating, bronchorrhoea, diarrhoea or fasciculations.\n\n**Would be correct if** he had pinpoint pupils with respiratory depression and DRY skin after heroin or methadone.", "2": "A fixed small dose is usually inadequate; doses are titrated to clinical endpoints.\n\n**Would be correct if** he had symptomatic sinus bradycardia without poisoning (atropine 500 micrograms IV per ALS bradycardia algorithm).", "3": "Flumazenil reverses benzodiazepines and can provoke seizures.\n\n**Would be correct if** a patient had iatrogenic benzodiazepine over-sedation during a procedure without seizure risk.", "4": "Atropine and airway support come first; lavage delays life-saving treatment and risks aspiration, and its benefit is unproven.\n\n**Would be correct if** he had already been atropinised and intubated and arrived within 1 hour of swallowing a large amount, when some centres consider gastric lavage."}'),
  ('MED-0224', 'Medicine', 'Emergencies and poisoning', 'Tricyclic antidepressant overdose', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old woman took 40 amitriptyline tablets 2 hours ago. She is drowsy, with dilated pupils, dry flushed skin, urinary retention and pulse 128. ECG shows QRS 140 ms and a dominant R wave in aVR. Blood gas pH is 7.30. What is the key treatment?', '["IV sodium bicarbonate 8.4% (50 to 100 mL), aiming for pH 7.45 to 7.55", "IV flumazenil", "IV physostigmine", "IV amiodarone for the broad complex tachycardia", "IV haloperidol for agitation"]', 0, 0, '## TCA overdose

```flow
TCAs block: fast SODIUM channels (QRS widening, arrhythmia),
   muscarinic (anticholinergic: dry, hot, dilated pupils, retention),
   alpha-1 (hypotension), H1 (sedation), GABA-A (seizures)
   ECG: QRS over 100 ms (seizure risk), over 160 ms (arrhythmia risk),
        R in aVR over 3 mm, prolonged QT
   => ABC, ECG monitoring; activated charcoal within 1 h if airway safe
   => SODIUM BICARBONATE 8.4%: QRS over 100, arrhythmia, hypotension,
      acidosis -> target pH 7.45 to 7.55 (sodium load + alkalinisation
      reduce drug binding to Na channels)
   => seizures: BENZODIAZEPINES (avoid phenytoin)
   => AVOID: flumazenil, physostigmine, class Ia/Ic/III antiarrhythmics
   => refractory: lipid emulsion, magnesium for torsades
```

> Key point: TCA overdose with QRS widening, arrhythmia or acidosis is treated with IV sodium bicarbonate; avoid flumazenil, physostigmine and class I/III antiarrhythmics.', '{"1": "Flumazenil can precipitate seizures in TCA overdose.\n\n**Would be correct if** a patient without seizure risk or TCA co-ingestion had iatrogenic benzodiazepine over-sedation.", "2": "Physostigmine can cause asystole in TCA overdose.\n\n**Would be correct if** he had pure anticholinergic toxicity (e.g. from an antihistamine) with a NORMAL QRS.", "3": "Amiodarone (class III) and class Ia/Ic drugs worsen sodium-channel and QT toxicity.\n\n**Would be correct if** a patient had a stable VT from ischaemic heart disease without poisoning.", "4": "Haloperidol lowers the seizure threshold and prolongs QT.\n\n**Would be correct if** a patient had agitation from acute psychosis without QT prolongation or overdose."}'),
  ('MED-0225', 'Medicine', 'Emergencies and poisoning', 'Salicylate poisoning', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old man took a large overdose of aspirin 6 hours ago. He has tinnitus, vomiting, sweating and rapid deep breathing. Blood gas shows pH 7.38, PaCO2 2.9 kPa and bicarbonate 13 mmol/L. Salicylate level is 720 mg/L. He is alert with normal kidney function. What is the most appropriate treatment?', '["Oral activated charcoal alone", "Haemodialysis, with IV sodium bicarbonate while it is arranged", "IV acetylcysteine", "Sedate and intubate immediately to control his breathing", "Observe; the pH is normal"]', 1, 1, '## Salicylate poisoning

```flow
Early: stimulates respiratory centre -> RESPIRATORY ALKALOSIS
Then: uncouples oxidative phosphorylation -> METABOLIC ACIDOSIS
   (mixed picture: near-normal pH, LOW CO2, LOW HCO3)
   Symptoms: TINNITUS, deafness, vomiting, sweating, hyperventilation,
   hyperthermia, confusion, non-cardiogenic pulmonary oedema,
   hypoglycaemia (CNS)
   => charcoal (repeated doses possible) if early
   => IV fluids, correct K+ and glucose
   => URINARY ALKALINISATION with sodium bicarbonate (level over 500 mg/L
      in adults or metabolic acidosis): target urine pH 7.5 to 8.5
   => HAEMODIALYSIS: level over 700 mg/L, renal failure, pulmonary oedema,
      seizures/coma, severe acidosis not responding
   AVOID intubation if possible: loss of compensatory hyperventilation
   -> severe acidaemia and death (if needed, hyperventilate)
```

> Key point: a salicylate level over 700 mg/L is an indication for haemodialysis; alkalinise with bicarbonate meanwhile and avoid intubation if possible.', '{"0": "Charcoal alone is inadequate at this level 6 hours after ingestion.\n\n**Would be correct if** he had taken a moderate dose within the last hour and was asymptomatic.", "2": "Acetylcysteine treats paracetamol, not aspirin, poisoning.\n\n**Would be correct if** he had also taken paracetamol (check levels in every overdose).", "3": "Intubation removes his compensatory hyperventilation, causing a sudden fall in pH, more salicylate entering the brain and death.\n\n**Would be correct if** he were comatose with an unprotected airway, using high ventilator rates to match his previous breathing.", "4": "The near-normal pH hides a mixed disturbance; his level is in the dialysis range.\n\n**Would be correct if** his level were under 300 mg/L with no symptoms."}'),
  ('MED-0226', 'Medicine', 'Emergencies and poisoning', 'Carbon monoxide poisoning', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A family of four is brought in on a winter morning with headache, nausea and dizziness after sleeping in a closed room with a gas heater. The mother is confused. Pulse oximetry reads 98% on air. What is the correct assessment and treatment?', '["Reassure: saturation of 98% excludes hypoxia", "Give 28% oxygen via a Venturi mask", "Measure carboxyhaemoglobin on a co-oximetry blood gas and give 100% oxygen via a tight-fitting non-rebreather mask", "Give IV methylene blue", "Give hydroxocobalamin as first-line"]', 2, 2, '## Carbon monoxide

```flow
CO binds Hb with 240x the affinity of O2 -> CARBOXYHAEMOGLOBIN
   + shifts the O2 dissociation curve LEFT + inhibits cytochrome oxidase
   -> HEADACHE, nausea, dizziness, confusion, seizures, coma,
      myocardial ischaemia; "cherry red" is rare and late
   PULSE OXIMETRY FALSELY NORMAL (reads COHb as oxyHb)
   -> diagnose with CO-OXIMETRY (COHb: smokers up to 10%)
   => 100% OXYGEN via non-rebreather (half-life of COHb:
      about 5 h on air -> about 1 h on 100% O2)
   => HYPERBARIC oxygen (limited evidence): consider if pregnant,
      loss of consciousness, neurological signs, very high COHb
   => look for other casualties; heater check
   Late: delayed neuropsychiatric sequelae (2 to 40 days)
```

> Key point: in CO poisoning pulse oximetry is falsely normal; measure carboxyhaemoglobin and give 100% oxygen through a non-rebreather mask.', '{"0": "Pulse oximeters cannot distinguish carboxyhaemoglobin from oxyhaemoglobin.\n\n**Would be correct if** this were a simple tension headache with no CO exposure and a normal COHb.", "1": "Controlled low-concentration oxygen is for CO2 retainers; CO needs the highest concentration possible.\n\n**Would be correct if** a COPD patient with known type 2 respiratory failure needed target saturations of 88 to 92%.", "3": "Methylene blue treats methaemoglobinaemia.\n\n**Would be correct if** a patient had cyanosis with chocolate-brown blood after dapsone or nitrites, with a high methaemoglobin level.", "4": "Hydroxocobalamin is the antidote for cyanide.\n\n**Would be correct if** a house-fire victim had severe lactic acidosis and shock suggesting cyanide poisoning from burning plastics."}'),
  ('MED-0227', 'Medicine', 'Emergencies and poisoning', 'Snake bite', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old farmer in rural Sindh was bitten on the foot by a snake 3 hours ago. The foot is swollen to the knee, and his gums and venepuncture sites are bleeding. The 20-minute whole blood clotting test shows unclotted blood. What is the definitive treatment?', '["Polyvalent anti-snake venom intravenously", "Pressure immobilisation bandage as the definitive treatment", "Neostigmine alone", "Wait for the swelling to settle; antivenom only if he becomes paralysed", "Fresh frozen plasma alone"]', 0, 0, '## Venomous snake bite in Pakistan ("big four")

| Snake | Main venom effect |
|---|---|
| Russell''s viper | HAEMOTOXIC (coagulopathy), AKI, local swelling |
| Saw-scaled viper | HAEMOTOXIC, local |
| Cobra | NEUROTOXIC (ptosis, paralysis), local necrosis |
| Krait | NEUROTOXIC, little local effect, night bites |

```flow
First aid: reassure, IMMOBILISE limb, remove rings, transport;
   NO tourniquets, cutting, sucking, ice (pressure bandages are
   not advised for local-swelling viper bites)
   -> 20-MINUTE WHOLE BLOOD CLOTTING TEST (20WBCT): unclotted = coagulopathy
   => POLYVALENT ANTIVENOM (IV) if: SYSTEMIC envenoming
      (coagulopathy, neurotoxicity, shock, AKI) or rapidly
      progressive local swelling
   => adrenaline ready for anaphylactoid reactions
   => repeat 20WBCT every 6 h; more antivenom if still unclotted
   => neurotoxic: airway, ventilation; NEOSTIGMINE + atropine trial
      (helps cobra more than krait)
   => tetanus prophylaxis; AKI: dialysis
```

> Key point: systemic envenoming (e.g. unclotted 20-minute whole blood test) is treated with IV polyvalent antivenom.', '{"1": "Pressure bandaging is a first-aid measure; it does not neutralise venom that is already causing coagulopathy, and local pressure may worsen swelling in viper bites.\n\n**Would be correct if** he had been bitten by an Australian elapid with no local swelling, where pressure immobilisation is recommended first aid during transport.", "2": "Neostigmine helps some neurotoxic (cobra) bites but not coagulopathy, and does not replace antivenom.\n\n**Would be correct if** he had ptosis and weakness after a cobra bite, as a trial alongside antivenom.", "3": "He already has systemic envenoming (coagulopathy); waiting risks fatal bleeding and AKI.\n\n**Would be correct if** he had a bite with no local swelling, normal clotting and no systemic signs after 24 hours of observation (dry bite).", "4": "FFP adds clotting factors but venom keeps consuming them; antivenom is needed to neutralise it.\n\n**Would be correct if** antivenom had already been given and he still had life-threatening bleeding."}'),
  ('MED-0228', 'Medicine', 'Emergencies and poisoning', 'Aluminium phosphide (wheat pill) poisoning', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 20-year-old man in a rural area of Pakistan swallowed a ''wheat pill'' (grain fumigant) 1 hour ago. He has vomiting, a garlic/fishy smell, BP 70/40 mmHg, cold peripheries, and metabolic acidosis. ECG shows ventricular ectopics. Which statement about management is correct?', '["Give IV atropine in doubling doses", "There is no specific antidote; management is intensive supportive care for shock, acidosis and arrhythmias, with early ICU involvement", "Give pralidoxime as the specific antidote", "IV calcium chloride alone as the specific antidote", "Give IV naloxone"]', 1, 1, '## Aluminium phosphide (wheat pill, "celphos")

```flow
AlP + water/stomach acid -> PHOSPHINE gas
   -> inhibits cytochrome c oxidase -> cellular hypoxia
   -> refractory SHOCK (myocardial depression, vasodilatation),
      severe METABOLIC ACIDOSIS, arrhythmias, ARDS, AKI
   garlic/fishy odour; mortality 40 to 80%
   => NO SPECIFIC ANTIDOTE
   => supportive: ICU, airway, IV fluids guided by CVP/echo,
      vasopressors (noradrenaline), sodium bicarbonate for acidosis,
      treat arrhythmias, correct glucose and magnesium
   => some centres: gastric lavage with oil (coconut/paraffin oil)
      or potassium permanganate to reduce phosphine release (low-quality
      evidence); avoid water-based lavage
   => staff safety: ventilate area (phosphine released)
   => ECMO in selected centres
```

Prevention: restricting access to aluminium phosphide tablets has reduced suicides in several countries.

> Key point: aluminium phosphide (wheat pill) poisoning has no specific antidote; management is aggressive ICU supportive care for shock, acidosis and arrhythmias.', '{"0": "Atropine is for organophosphate (cholinergic) poisoning, which causes secretions, miosis and bradycardia.\n\n**Would be correct if** he had drunk an organophosphate pesticide with DUMBELS features.", "2": "Pralidoxime reactivates acetylcholinesterase in organophosphate poisoning; it has no role in phosphide poisoning.\n\n**Would be correct if** he had organophosphate poisoning with nicotinic weakness.", "3": "Calcium may support a failing myocardium but is not an antidote, and phosphine toxicity needs full supportive care.\n\n**Would be correct if** he had calcium channel blocker overdose with shock and bradycardia, where IV calcium is a first-line treatment.", "4": "Naloxone reverses opioids, which cause pinpoint pupils and respiratory depression.\n\n**Would be correct if** he had taken heroin or methadone with a respiratory rate of 6."}'),
  ('MED-0229', 'Medicine', 'Emergencies and poisoning', 'Benzodiazepine overdose', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman with long-term diazepam use and epilepsy is found drowsy after taking 30 diazepam tablets with an unknown amount of amitriptyline. GCS is 11, respiratory rate 12, oxygen saturation 95% on air. What is the correct management?', '["IV flumazenil to wake her", "IV naloxone 2 mg", "IV sodium bicarbonate as a specific antidote", "Haemodialysis", "Supportive care with airway protection and monitoring; flumazenil should NOT be given"]', 0, 4, '## Benzodiazepine overdose

```flow
Alone: drowsiness, ataxia, dysarthria; usually mild
   SEVERE when combined with alcohol, opioids, other sedatives,
   or in the elderly
   => SUPPORTIVE: airway (recovery position, intubate if needed),
      breathing, glucose, ECG; charcoal only if airway safe and early
   => FLUMAZENIL (antagonist): AVOID in
      - chronic benzodiazepine users (precipitates withdrawal SEIZURES)
      - EPILEPSY
      - co-ingestion of proconvulsants (TCAs)
      - unknown mixed overdose
      Use mainly for iatrogenic over-sedation in benzo-naive patients
   => benzodiazepines are not removed by dialysis (protein-bound)
```

> Key point: benzodiazepine overdose is managed supportively; flumazenil is avoided in chronic users, epilepsy and mixed overdoses (especially TCAs) because it can cause seizures.', '{"0": "Flumazenil can trigger seizures in a chronic user with epilepsy who may have taken a TCA.\n\n**Would be correct if** a benzodiazepine-naive patient became over-sedated after IV midazolam for endoscopy.", "1": "There is no evidence of opioid ingestion (pupils and breathing are not described as opioid-like).\n\n**Would be correct if** she had pinpoint pupils and a respiratory rate of 6 after taking opioids.", "2": "Bicarbonate does not affect benzodiazepine toxicity.\n\n**Would be correct if** the TCA she may have taken caused QRS widening over 100 ms or arrhythmia; then bicarbonate is the key treatment.", "3": "Benzodiazepines are highly protein-bound and not dialysable.\n\n**Would be correct if** she had severe lithium, methanol or salicylate poisoning."}'),
  ('MED-0230', 'Medicine', 'Emergencies and poisoning', 'Digoxin toxicity', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'An 82-year-old woman on digoxin for atrial fibrillation has nausea, vomiting, confusion and yellow-tinged vision. She recently developed AKI from diarrhoea. Pulse is 38 with frequent ventricular ectopics. Potassium is 6.3 mmol/L and digoxin level is very high. What is the specific treatment?', '["IV calcium gluconate as first-line for the hyperkalaemia", "IV amiodarone", "Increase the digoxin to control the rate", "Haemodialysis to remove digoxin", "Digoxin-specific antibody fragments (DigiFab)"]', 0, 4, '## Digoxin toxicity

```flow
Digoxin inhibits Na+/K+ ATPase (+ vagal effects)
   Precipitants: AKI/CKD, HYPOkalaemia, hypomagnesaemia,
   hypercalcaemia, elderly, amiodarone/verapamil/clarithromycin
   -> GI: nausea, vomiting; CNS: confusion; VISUAL: yellow-green
      (xanthopsia), blurring
   -> ARRHYTHMIAS: bradycardia, AV block, VENTRICULAR ectopics,
      bidirectional VT, atrial tachycardia with block
   -> ACUTE overdose: HYPERkalaemia (poor prognosis)
   => stop digoxin; correct K+ and Mg
   => DIGOXIN-SPECIFIC ANTIBODY FRAGMENTS for life-threatening
      arrhythmia, K+ over 5 to 6, haemodynamic compromise, end-organ
      dysfunction
   => atropine for bradycardia while waiting
   => avoid calcium (traditional "stone heart" concern, now debated),
      avoid cardioversion if possible
   => digoxin not removed by dialysis (large volume of distribution)
```

> Key point: life-threatening digoxin toxicity (arrhythmias, hyperkalaemia) is treated with digoxin-specific antibody fragments.', '{"0": "Hyperkalaemia here is caused by digoxin blocking Na/K ATPase; antibody fragments correct both. Calcium has traditionally been avoided in digoxin toxicity.\n\n**Would be correct if** her hyperkalaemia with ECG changes were from AKI alone, without digoxin.", "1": "Amiodarone raises digoxin levels and can worsen bradycardia.\n\n**Would be correct if** she had stable ventricular tachycardia not caused by digoxin.", "2": "More digoxin worsens toxicity.\n\n**Would be correct if** her AF rate were fast with a LOW digoxin level and no toxicity.", "3": "Digoxin has a very large volume of distribution, so dialysis removes little.\n\n**Would be correct if** she had severe lithium toxicity, or refractory hyperkalaemia from AKI without digoxin."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0231', 'Medicine', 'Emergencies and poisoning', 'Shockable cardiac arrest', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 60-year-old man collapses in the emergency department. He is unresponsive, not breathing normally and pulseless. The monitor shows ventricular fibrillation. CPR is started and a first shock is delivered. When should adrenaline and amiodarone first be given?', '["After the 3rd shock: adrenaline 1 mg IV and amiodarone 300 mg IV; then adrenaline every 3 to 5 minutes", "Adrenaline 1 mg immediately before the first shock", "Lidocaine 100 mg instead of amiodarone after the 3rd shock, with no adrenaline", "Atropine 3 mg after the first shock", "No drugs; shocks only"]', 0, 0, '## Adult ALS (shockable rhythm)

```flow
VF / pulseless VT
   -> SHOCK -> immediately resume CPR 30:2 for 2 minutes
      (minimise pauses; check rhythm every 2 min)
   -> 2nd shock -> CPR
   -> 3rd shock -> CPR + ADRENALINE 1 mg IV/IO + AMIODARONE 300 mg
   -> ADRENALINE every 3 to 5 min (alternate cycles)
   -> AMIODARONE 150 mg after the 5th shock
   -> treat REVERSIBLE CAUSES (4 Hs, 4 Ts)
   -> ROSC: ABCDE, 12-lead ECG, PCI if STEMI, temperature control
NON-SHOCKABLE (PEA/asystole): ADRENALINE 1 mg AS SOON AS POSSIBLE,
   then every 3 to 5 min; no amiodarone
```

> Key point: in VF/pVT arrest, give adrenaline 1 mg and amiodarone 300 mg after the third shock; in non-shockable rhythms, give adrenaline as soon as possible.', '{"1": "In shockable rhythms the priority is early defibrillation; adrenaline is delayed until after the 3rd shock.\n\n**Would be correct if** the rhythm were asystole or PEA, when adrenaline is given as soon as IV/IO access is obtained.", "2": "Amiodarone is the first-line antiarrhythmic, and adrenaline must also be given after the 3rd shock.\n\n**Would be correct if** amiodarone were unavailable, when lidocaine 1 mg/kg is an accepted alternative, still given alongside adrenaline.", "3": "Atropine is no longer used in cardiac arrest.\n\n**Would be correct if** he had symptomatic bradycardia WITH a pulse (500 micrograms IV, up to 3 mg).", "4": "Drugs are recommended in refractory VF.\n\n**Would be correct if** the first shock achieved return of spontaneous circulation."}'),
  ('MED-0232', 'Medicine', 'Emergencies and poisoning', 'Tension pneumothorax', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old man is stabbed in the right chest. He is severely breathless, with SpO2 82%, BP 75/40 mmHg, distended neck veins, absent breath sounds and hyper-resonance on the right, and the trachea is deviated to the left. What is the immediate action?', '["Chest X-ray to confirm before treatment", "CT chest", "IV fluids and wait", "Immediate needle or finger thoracostomy (decompression), followed by a chest drain", "Pericardiocentesis"]', 3, 3, '## Tension pneumothorax

```flow
One-way valve -> air accumulates -> mediastinal shift ->
   kinked great veins -> REDUCED VENOUS RETURN -> obstructive shock
   Clinical diagnosis: respiratory distress, hypotension,
   distended neck veins, absent breath sounds, hyper-resonance,
   tracheal deviation AWAY (late)
   => DO NOT WAIT FOR X-RAY
   => NEEDLE DECOMPRESSION: 4th/5th intercostal space, mid-axillary
      line (ATLS 10th ed, adults; 2nd ICS mid-clavicular in children),
      or FINGER THORACOSTOMY in trauma
   => then CHEST DRAIN (safe triangle) in the same space
```

| Tension pneumothorax vs cardiac tamponade | |
|---|---|
| Both | Hypotension, raised JVP |
| Pneumothorax | Absent breath sounds, hyper-resonance, tracheal shift |
| Tamponade | Muffled heart sounds, normal breath sounds (Beck triad) |

> Key point: tension pneumothorax is a clinical diagnosis treated by immediate decompression, without waiting for imaging.', '{"0": "Waiting for an X-ray in tension pneumothorax can be fatal.\n\n**Would be correct if** he had a small stable pneumothorax with normal observations.", "1": "A peri-arrest patient must not go to CT.\n\n**Would be correct if** he were stable after decompression and drainage and needed assessment of other injuries.", "2": "Fluids alone do not relieve obstruction to venous return.\n\n**Would be correct if** he had haemorrhagic shock without tension physiology.", "4": "Pericardiocentesis treats tamponade, which gives normal breath sounds and muffled heart sounds.\n\n**Would be correct if** he had a precordial stab wound, Beck triad and pericardial fluid on FAST scan (thoracotomy preferred in trauma)."}'),
  ('MED-0233', 'Medicine', 'Emergencies and poisoning', 'Pulseless electrical activity', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old woman, 5 days after hip surgery, collapses on the ward. She is pulseless with an organised narrow-complex rhythm on the monitor. CPR is started and adrenaline 1 mg given. Before the arrest she was breathless and tachycardic with a swollen left calf. Which reversible cause is most likely, and what specific treatment should be considered during CPR?', '["Hyperkalaemia; give calcium gluconate", "Tension pneumothorax; needle decompression", "Massive pulmonary embolism; give thrombolysis and continue CPR for 60 to 90 minutes", "Hypothermia; active rewarming", "Hypovolaemia; give 2 units of blood"]', 2, 2, '## Reversible causes: 4 Hs and 4 Ts

| Hs | Ts |
|---|---|
| HYPOXIA | THROMBOSIS (coronary or PULMONARY) |
| HYPOVOLAEMIA | TENSION pneumothorax |
| Hypo/HYPERKALAEMIA, metabolic | TAMPONADE |
| HYPOTHERMIA | TOXINS |

```flow
PEA = organised electrical activity without a pulse
   -> CPR, adrenaline ASAP then every 3 to 5 min
   -> search for cause (point-of-care ultrasound helps)
   Post-op, immobile, swollen calf, breathless -> MASSIVE PE
   => THROMBOLYSIS (alteplase) during CPR
   => continue CPR for 60 to 90 MINUTES after thrombolysis
      (clot lysis takes time)
   => surgical/catheter embolectomy if available
```

> Key point: when PEA arrest is likely due to massive PE, give thrombolysis and continue CPR for 60 to 90 minutes.', '{"0": "Nothing suggests hyperkalaemia (no renal failure or drugs described).\n\n**Would be correct if** she had AKI on dialysis with a missed session and a high potassium on the gas.", "1": "There is no chest trauma or mechanical ventilation, and breath sounds are not described as absent.\n\n**Would be correct if** she had absent breath sounds and tracheal deviation after a central line insertion.", "3": "There is no exposure to cold.\n\n**Would be correct if** she had been found outdoors in winter with a core temperature of 28 °C.", "4": "No bleeding is described; the swollen calf and breathlessness point to PE.\n\n**Would be correct if** she had a large haematoma or GI bleed with a falling haemoglobin."}'),
  ('MED-0234', 'Medicine', 'Emergencies and poisoning', 'Heat stroke', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old labourer working outdoors in 46 °C heat in Jacobabad becomes confused and collapses. Core temperature is 42.1 °C. His skin is hot. BP is 90/50 mmHg. What is the most important treatment?', '["Oral paracetamol", "Dantrolene as first-line", "Slow cooling over 24 hours", "Rapid active cooling (cold-water immersion or evaporative cooling with ice packs), aiming for under 39 °C within 30 minutes", "IV aspirin"]', 3, 3, '## Heat illness

| | Heat exhaustion | HEAT STROKE |
|---|---|---|
| Temperature | Under 40 °C | Over 40 °C |
| Mental state | NORMAL | ALTERED (confusion, seizures, coma) |
| Treatment | Rest, shade, fluids | EMERGENCY: rapid cooling |

```flow
Exertional (young, workers, athletes) or classic (elderly, heatwave)
   -> CNS dysfunction + hyperthermia; may still sweat
   -> complications: rhabdomyolysis, AKI, DIC, liver injury, ARDS
   => "COOL FIRST, TRANSPORT SECOND"
   => COLD-WATER IMMERSION (best for exertional) or evaporative cooling
      (spray + fans), ice packs to neck/axillae/groin
      target under 39 °C quickly; stop at about 38.5 to 39
   => IV fluids, check glucose, CK, U&E, LFT, clotting
   => benzodiazepines for shivering/seizures
   ANTIPYRETICS DO NOT WORK (hypothalamic set point is normal)
```

> Key point: heat stroke (temperature over 40 °C with CNS dysfunction) needs immediate rapid cooling; antipyretics do not work.', '{"0": "Paracetamol lowers a raised hypothalamic set point (fever); in heat stroke the set point is normal.\n\n**Would be correct if** he had fever from an infection such as malaria.", "1": "Dantrolene has no proven benefit in heat stroke.\n\n**Would be correct if** this were malignant hyperthermia during anaesthesia.", "2": "Delay in cooling increases death and organ damage.\n\n**Would be correct if** he had accidental HYPOTHERMIA in a stable state, where gradual rewarming is appropriate.", "4": "Aspirin is not a cooling agent and adds bleeding risk in DIC.\n\n**Would be correct if** he had an acute coronary syndrome."}'),
  ('MED-0235', 'Medicine', 'Emergencies and poisoning', 'Head injury imaging', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old man is hit on the head in a fight. He had a brief loss of consciousness and has vomited twice. GCS is now 15. He has no anticoagulant use. According to standard head injury guidance, what should be done?', '["Discharge home with head injury advice", "CT head within 1 hour (more than one episode of vomiting)", "Observe for 4 hours and CT only if GCS falls", "CT head within 8 hours only", "MRI brain next week"]', 1, 1, '## CT head after head injury (adults, NICE)

| CT WITHIN 1 HOUR if any | |
|---|---|
| GCS under 13 at first assessment, or under 15 at 2 h | |
| Suspected open/depressed skull fracture | |
| Signs of BASAL SKULL FRACTURE (haemotympanum, panda eyes, CSF leak, Battle sign) | |
| POST-TRAUMATIC SEIZURE | |
| Focal neurological deficit | |
| MORE THAN 1 EPISODE OF VOMITING | |

| CT WITHIN 8 HOURS if LOC/amnesia and any | |
|---|---|
| Age 65 or over | |
| Bleeding/clotting disorder | |
| Dangerous mechanism | |
| Retrograde amnesia over 30 min | |

On ANTICOAGULANTS (e.g. warfarin, DOAC): CT within 8 hours even without other features.

> Key point: more than one episode of vomiting after head injury is an indication for CT head within 1 hour.', '{"0": "Repeated vomiting is a red flag for intracranial injury.\n\n**Would be correct if** he had no loss of consciousness, no vomiting, GCS 15 and no other risk factors, with a responsible adult at home.", "2": "Waiting for deterioration risks a missed bleed; repeated vomiting already meets CT criteria.\n\n**Would be correct if** he had a minor head injury with no loss of consciousness, no vomiting and no other risk factors, where observation is enough.", "3": "Vomiting more than once requires CT within 1 hour, not 8.\n\n**Would be correct if** he had lost consciousness, had no vomiting, but was 70 years old.", "4": "MRI is slower and not first-line for acute head injury.\n\n**Would be correct if** he had persistent unexplained symptoms weeks later and diffuse axonal injury was suspected."}'),
  ('MED-0236', 'Medicine', 'Emergencies and poisoning', 'Methanol poisoning', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'Several men are admitted after drinking illicit home-made liquor. One has blurred ''snowfield'' vision, abdominal pain and breathlessness 18 hours later. pH 7.05, bicarbonate 6 mmol/L, anion gap 32 and osmolar gap 35. What is the specific treatment?', '["Activated charcoal alone", "IV naloxone", "N-acetylcysteine", "Fomepizole (or IV ethanol if unavailable) plus haemodialysis, with IV bicarbonate and folinic acid", "Thiamine alone"]', 3, 3, '## Toxic alcohols

```flow
METHANOL -> (alcohol dehydrogenase) -> formaldehyde -> FORMIC ACID
   -> HIGH ANION GAP acidosis + RETINAL toxicity (blindness),
      basal ganglia (putamen) necrosis
ETHYLENE GLYCOL (antifreeze) -> glycolic and OXALIC acid
   -> acidosis + CALCIUM OXALATE crystals -> AKI, hypocalcaemia
   Early: HIGH OSMOLAR GAP (parent alcohol); later: HIGH ANION GAP
   => block alcohol dehydrogenase: FOMEPIZOLE (or ETHANOL)
   => HAEMODIALYSIS: severe acidosis, visual signs, AKI, high levels
   => IV SODIUM BICARBONATE for acidosis
   => cofactors: FOLINIC/folic acid (methanol: formate metabolism);
      thiamine + pyridoxine (ethylene glycol)
   Charcoal does not bind alcohols
```

Outbreaks from illicit liquor occur in Pakistan and South Asia; screen all who drank the same batch.

> Key point: methanol poisoning (visual loss, high anion and osmolar gap) is treated with fomepizole or ethanol plus haemodialysis, bicarbonate and folinic acid.', '{"0": "Charcoal does not bind alcohols.\n\n**Would be correct if** he had swallowed a large dose of a charcoal-binding drug (e.g. carbamazepine) within the last hour.", "1": "Naloxone reverses opioids and does not affect methanol.\n\n**Would be correct if** he had pinpoint pupils and respiratory depression from heroin.", "2": "Acetylcysteine is for paracetamol.\n\n**Would be correct if** he had also taken a paracetamol overdose above the treatment line.", "4": "Thiamine prevents Wernicke encephalopathy and is a cofactor in ethylene glycol poisoning but is not the main treatment.\n\n**Would be correct if** he were a malnourished alcoholic with ataxia and ophthalmoplegia, given alongside other care."}'),
  ('MED-0237', 'Medicine', 'Emergencies and poisoning', 'Iron overdose', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 3-year-old child swallowed many of her mother''s ferrous sulfate tablets 4 hours ago. She has vomiting, bloody diarrhoea and is drowsy, with metabolic acidosis. Serum iron is 95 micromol/L (about 530 microgram/dL). Abdominal X-ray shows radio-opaque tablets. What is the specific treatment?', '["IV desferrioxamine, with supportive care and consideration of whole bowel irrigation", "Activated charcoal", "Oral penicillamine", "Dimercaprol", "IV sodium bicarbonate alone"]', 0, 0, '## Iron poisoning

```flow
Toxic over 60 mg/kg elemental iron; severe over 120 mg/kg
STAGES:
   1. 0 to 6 h: GI corrosion: vomiting, haematemesis, bloody diarrhoea
   2. 6 to 24 h: apparent improvement (latent)
   3. 12 to 48 h: SHOCK, METABOLIC ACIDOSIS, coma
   4. 2 to 4 days: HEPATIC NECROSIS
   5. 2 to 6 weeks: GASTRIC OUTLET/pyloric stricture
   -> 4-hour serum iron; X-ray (tablets radio-opaque)
   => IV DESFERRIOXAMINE: severe symptoms, shock, acidosis, or
      iron over 90 micromol/L (500 microgram/dL)
      (urine turns "vin rosé"; watch hypotension, ARDS if prolonged)
   => WHOLE BOWEL IRRIGATION if many tablets on X-ray
   CHARCOAL DOES NOT BIND IRON
```

> Key point: severe iron poisoning is treated with IV desferrioxamine; activated charcoal does not bind iron.', '{"1": "Iron is not adsorbed by charcoal.\n\n**Would be correct if** she had swallowed a charcoal-binding drug such as a tricyclic within an hour.", "2": "Penicillamine chelates copper (Wilson disease) and lead.\n\n**Would be correct if** she had Wilson disease.", "3": "Dimercaprol is for arsenic, mercury and severe lead poisoning.\n\n**Would be correct if** she had acute arsenic poisoning.", "4": "Bicarbonate may help acidosis but does not remove iron.\n\n**Would be correct if** she had TCA overdose with QRS widening."}'),
  ('MED-0238', 'Medicine', 'Emergencies and poisoning', 'Opioid overdose', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old man who smokes heroin is found unresponsive with pinpoint pupils and a respiratory rate of 5. After bag-valve-mask ventilation and IV naloxone 400 micrograms, he wakes and wants to leave 20 minutes later. He also took methadone. What is the main risk if he leaves now?', '["Naloxone-induced hypertension lasting days", "Acute liver failure from naloxone", "Recurrent respiratory depression, because naloxone''s effect (30 to 90 minutes) is shorter than methadone''s", "Serotonin syndrome", "No risk; he is fully recovered"]', 2, 2, '## Opioid toxicity

```flow
Triad: COMA + PINPOINT PUPILS + RESPIRATORY DEPRESSION
   => airway and VENTILATION first (bag-valve-mask)
   => NALOXONE IV 400 micrograms (or 100 to 200 micrograms titrated in
      dependent users to avoid precipitated withdrawal), repeat;
      IM/intranasal if no IV
   => naloxone half-life about 60 to 90 min
      vs METHADONE (24 h+), long-acting morphine, fentanyl patches
      -> RE-NARCOTISATION as naloxone wears off
   => observe at least 6 h (longer for methadone); naloxone INFUSION
      (2/3 of the waking dose per hour) if repeated doses needed
   => complications: aspiration, non-cardiogenic pulmonary oedema,
      rhabdomyolysis, compartment syndrome, hypothermia
   => take-home naloxone, harm reduction, offer treatment
```

> Key point: naloxone wears off before long-acting opioids like methadone, so patients need prolonged observation and often an infusion.', '{"0": "Naloxone can precipitate acute withdrawal (agitation, vomiting), but not days of hypertension.\n\n**Would be correct if** the question were about acute opioid withdrawal symptoms precipitated in a dependent user.", "1": "Naloxone is not hepatotoxic.\n\n**Would be correct if** he had taken a paracetamol-containing opioid combination in overdose.", "3": "Naloxone and heroin do not cause serotonin syndrome.\n\n**Would be correct if** he had combined tramadol with an SSRI.", "4": "Methadone outlasts naloxone; he may stop breathing after leaving.\n\n**Would be correct if** he had taken only a short-acting opioid and had been observed for several hours without recurrence."}'),
  ('MED-0239', 'Medicine', 'Emergencies and poisoning', 'Hypoglycaemia in an unconscious patient', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old man with type 1 diabetes is found unconscious by paramedics. Capillary glucose is 1.6 mmol/L. He has IV access. What is the best immediate treatment?', '["Oral glucose gel into his cheek", "IM glucagon 1 mg as first choice despite IV access", "Subcutaneous insulin", "IV 10% glucose 150 to 200 mL (or 20% glucose 75 to 100 mL) over 15 minutes, then recheck", "Wait for a laboratory glucose before treating"]', 3, 3, '## Severe hypoglycaemia

```flow
Glucose under 4 mmol/L
   CONSCIOUS, able to swallow: 15 to 20 g fast-acting carbohydrate
      (glucose tablets, juice), recheck in 15 min (repeat up to 3 times)
      then long-acting carbohydrate
   UNCONSCIOUS / fitting / unable to swallow:
      IV ACCESS: 10% GLUCOSE 150 to 200 mL over 15 min
                 (or 20% 75 to 100 mL)
      NO IV ACCESS: GLUCAGON 1 mg IM (works poorly in alcohol excess,
                 liver disease, starvation, sulfonylureas)
   -> recheck; then long-acting carbohydrate or 10% glucose infusion
   -> find cause; insulin/sulfonylurea review; driving advice
   50% glucose is irritant (extravasation necrosis, thrombophlebitis):
   avoided where possible
```

> Key point: unconscious hypoglycaemia with IV access is treated with IV 10% (or 20%) glucose; use IM glucagon if there is no access.', '{"0": "Oral gel risks aspiration in an unconscious patient.\n\n**Would be correct if** he were conscious but drowsy and able to swallow.", "1": "Glucagon works more slowly and fails when glycogen stores are low; with IV access, IV glucose is preferred.\n\n**Would be correct if** there were no IV access, as IM glucagon is then the treatment of choice.", "2": "Insulin would lower glucose further.\n\n**Would be correct if** he had DKA with high glucose and ketones.", "4": "Treatment should not be delayed; capillary glucose is enough.\n\n**Would be correct if** a capillary reading of HI were obtained and a lab glucose was needed to confirm a very high level."}'),
  ('MED-0240', 'Medicine', 'Emergencies and poisoning', 'Burns fluid resuscitation', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70 kg man has partial and full thickness burns covering 30% of his body surface area from a gas cylinder explosion 2 hours ago. Using the Parkland formula, how much crystalloid should he receive in the first 8 hours from the time of the burn?', '["8,400 mL", "2,100 mL", "4,200 mL (half of 4 mL x 70 kg x 30%) of Hartmann''s solution", "4,200 mL of 5% dextrose", "No fluid until urine output falls"]', 2, 2, '## Burns

```flow
%TBSA: RULE OF NINES (adults) or Lund-Browder (children);
   palm of the patient (with fingers) = 1%
   Do not count simple erythema (superficial)
PARKLAND: 4 mL x weight (kg) x %TBSA = 24-hour crystalloid
   (Hartmann''s / Ringer''s lactate)
   HALF in the first 8 h FROM THE TIME OF BURN, half over next 16 h
   70 x 30 x 4 = 8,400 mL -> 4,200 mL in first 8 h
   (he is 2 h in: give it over the next 6 h)
   Adjust to urine output: 0.5 mL/kg/h adults, 1 mL/kg/h children
   Fluid resuscitation if over 15% (adults) or 10% (children)
=> airway (inhalation injury: early intubation), analgesia,
   cover with cling film, warm, escharotomy for circumferential burns,
   tetanus, burns centre referral
```

> Key point: Parkland = 4 mL x kg x %TBSA over 24 hours, half in the first 8 hours from the burn, titrated to urine output.', '{"0": "8,400 mL is the 24-hour total.\n\n**Would be correct if** the question asked for the total 24-hour volume.", "1": "2,100 mL is a quarter of the total, the amount for each 8-hour block in the last 16 hours.\n\n**Would be correct if** the question asked for the volume over each of the two 8-hour periods in the remaining 16 hours.", "3": "Dextrose 5% is not a resuscitation fluid; it distributes as free water.\n\n**Would be correct if** a burned child needed maintenance glucose in addition to Parkland resuscitation.", "4": "Waiting for oliguria means he is already under-resuscitated.\n\n**Would be correct if** his burns were superficial and under 15% TBSA, where oral fluids may be enough."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0221' AND 'MED-0240';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 240) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 240);
