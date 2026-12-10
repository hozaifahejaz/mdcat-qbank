-- PGET Paper II and FCPS Part 1: Medicine, Cardiology, 20 questions (MED-0241 to MED-0260).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0241', 'Medicine', 'Cardiology', 'Unstable atrial fibrillation', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old man presents with palpitations that started 6 hours ago. He is pale and clammy with chest pain, BP 76/44 mmHg and an irregularly irregular narrow-complex tachycardia at 168/min. What is the immediate treatment?', '["Oral bisoprolol and review in 2 hours", "IV digoxin loading", "Start apixaban and arrange elective cardioversion in 3 weeks", "Synchronised DC cardioversion under sedation or anaesthesia", "Carotid sinus massage"]', 3, 3, '## Tachyarrhythmia with adverse features

```flow
Tachycardia with a pulse -> ADVERSE FEATURES?
   SHOCK (hypotension, pale, clammy), SYNCOPE, MYOCARDIAL ISCHAEMIA,
   severe HEART FAILURE
   YES -> SYNCHRONISED DC SHOCK (up to 3 attempts), sedation/anaesthesia
          -> amiodarone 300 mg IV over 10 to 20 min, repeat shock
   NO  -> AF: RATE control (beta-blocker or diltiazem; digoxin if HF/
          sedentary) or RHYTHM control if onset under 48 h
          (anticoagulate first, or TOE, if over 48 h or unknown)
```

Heparin is given at the time of cardioversion, but anticoagulation must not delay an emergency shock.

> Key point: atrial fibrillation with shock, ischaemia, syncope or heart failure needs immediate synchronised DC cardioversion.', '{"0": "Oral beta-blockers act slowly and lower BP further in a shocked patient.\n\n**Would be correct if** he were haemodynamically stable with fast AF and no heart failure.", "1": "Digoxin acts slowly (hours) and does not restore sinus rhythm.\n\n**Would be correct if** he were stable, sedentary, with fast AF and heart failure where beta-blockers were poorly tolerated.", "2": "He is unstable now; waiting 3 weeks is unsafe.\n\n**Would be correct if** he were stable with AF of unknown or over 48 hours duration and rhythm control was planned.", "4": "Vagal manoeuvres help re-entrant SVT, not AF, and he is shocked.\n\n**Would be correct if** he had a stable regular narrow-complex SVT."}'),
  ('MED-0242', 'Medicine', 'Cardiology', 'Acute pulmonary oedema', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 74-year-old woman is acutely breathless, sitting upright, with frothy sputum and bilateral crackles to the mid-zones. SpO2 is 85% on air, BP 168/96 mmHg, pulse 112 in sinus rhythm. ECG shows no ST elevation. After sitting her up and giving oxygen, what is the next step?', '["IV fluids 500 mL bolus", "IV morphine as the main treatment", "IV furosemide, with IV nitrate infusion given her raised BP, and CPAP if she stays hypoxic", "Start bisoprolol 10 mg immediately", "Oral furosemide and review tomorrow"]', 2, 2, '## Acute heart failure with pulmonary oedema

```flow
Sit up, OXYGEN (target 94 to 98%)
   -> IV LOOP DIURETIC (furosemide 40 mg or more; higher if on
      oral diuretic)
   -> SBP over 90 to 110: IV NITRATE (venodilator, lowers preload)
   -> persistent hypoxia/acidosis: CPAP / non-invasive ventilation
   -> SBP under 85 / shock: inotropes, vasopressors, mechanical support
   -> find cause: ACS (ECG, troponin), arrhythmia, valve, hypertension,
      infection, non-adherence
   -> do NOT start or up-titrate beta-blockers in acute decompensation
      (continue if already on them unless shocked)
   -> routine MORPHINE: not recommended (more ventilation, deaths)
```

> Key point: acute pulmonary oedema is treated with oxygen, IV loop diuretic and, if BP allows, IV nitrates, with CPAP for persistent hypoxia.', '{"0": "Fluids worsen pulmonary oedema.\n\n**Would be correct if** she had hypovolaemic shock from bleeding or dehydration with clear lungs.", "1": "Routine morphine is no longer recommended in acute heart failure; it can depress breathing and is linked with worse outcomes.\n\n**Would be correct if** she had severe distress or chest pain from an MI, given in small titrated doses with caution.", "3": "Starting a beta-blocker during acute decompensation can worsen failure.\n\n**Would be correct if** she were stable and euvolaemic after recovery, when beta-blockers are started at low dose for HFrEF.", "4": "She is hypoxic with pulmonary oedema; oral diuretic is too slow.\n\n**Would be correct if** she had mild ankle oedema from chronic heart failure as an outpatient."}'),
  ('MED-0243', 'Medicine', 'Cardiology', 'Hypertension first-line drug', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old Pakistani man without diabetes has clinic BP 156/98 mmHg confirmed by ambulatory monitoring (daytime average 152/94). He has no kidney disease or heart failure. Lifestyle advice has been given. Which drug is first-line according to NICE guidance?', '["A thiazide-like diuretic as first-line", "Doxazosin", "Atenolol", "Spironolactone", "An ACE inhibitor (e.g. ramipril) or ARB"]', 0, 4, '## NICE hypertension (stage 1 with risk, or stage 2)

```flow
Under 55 and NOT of Black African/Caribbean origin
   (South Asian patients are treated like this group)
   -> STEP 1: ACE INHIBITOR or ARB
55 or over, OR Black African/Caribbean origin (any age)
   -> STEP 1: CALCIUM CHANNEL BLOCKER (amlodipine)
   (diabetes at any age: ACEi/ARB first)
STEP 2: ACEi/ARB + CCB (or + thiazide-like diuretic)
STEP 3: ACEi/ARB + CCB + THIAZIDE-LIKE diuretic (indapamide)
STEP 4 (resistant): check adherence, postural BP;
   K+ 4.5 or less: SPIRONOLACTONE; over 4.5: alpha- or beta-blocker
Target: clinic under 140/90 (under 80: under 150/90)
```

Diagnosis needs ABPM or home monitoring: average 135/85 or more.

> Key point: for hypertension under 55 (non-Black, including South Asian), start an ACE inhibitor or ARB.', '{"0": "Thiazide-like diuretics are step 1 only if a CCB is unsuitable (e.g. oedema, heart failure risk) in the CCB group, otherwise step 2 or 3.\n\n**Would be correct if** he were over 55 with ankle oedema on amlodipine, or had heart failure.", "1": "Alpha-blockers are step 4 options.\n\n**Would be correct if** he had resistant hypertension with potassium over 4.5, or prostatic symptoms with resistant BP.", "2": "Beta-blockers are not first-line for uncomplicated hypertension (less stroke protection).\n\n**Would be correct if** he also had angina, post-MI or heart failure, or needed rate control.", "3": "Spironolactone is a step 4 drug for resistant hypertension.\n\n**Would be correct if** his BP stayed high on ACEi, CCB and thiazide-like diuretic with potassium 4.5 or less."}'),
  ('MED-0244', 'Medicine', 'Cardiology', 'Stable angina', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 60-year-old man has exertional central chest tightness relieved by rest within 5 minutes for 2 months. CT coronary angiography shows moderate single-vessel disease. He takes aspirin and atorvastatin. Resting heart rate is 84 and BP 138/84 mmHg. What is the best first-line anti-anginal treatment?', '["Ivabradine as first-line", "A beta-blocker (or rate-limiting CCB), with sublingual GTN for attacks", "Urgent coronary artery bypass grafting", "Long-acting nitrate alone without GTN", "Warfarin"]', 1, 1, '## Stable angina

```flow
Diagnosis: CT CORONARY ANGIOGRAPHY first-line test (NICE)
   -> ALL: SUBLINGUAL GTN for attacks (repeat after 5 min; 999 if
      pain persists 5 min after 2nd dose), aspirin 75 mg, statin,
      BP control, ACEi if diabetic
   -> 1st line ANTI-ANGINAL: BETA-BLOCKER or RATE-LIMITING CCB
      (verapamil/diltiazem) -> combine beta-blocker + DIHYDROPYRIDINE
      CCB (amlodipine) if needed (never beta-blocker + verapamil:
      heart block)
   -> 3rd agent: long-acting nitrate, ivabradine, nicorandil, ranolazine
   -> REVASCULARISATION (PCI/CABG): symptoms despite 2 drugs, or
      left main / multivessel disease with LV dysfunction
```

> Key point: stable angina is treated with GTN for attacks plus a beta-blocker or rate-limiting calcium channel blocker as first-line prevention.', '{"0": "Ivabradine is a third-line add-on in sinus rhythm when others are not tolerated.\n\n**Would be correct if** he could not take beta-blockers or CCBs and had a resting heart rate over 70 in sinus rhythm.", "2": "CABG is for left main or multivessel disease, or failure of medical therapy, not single-vessel stable disease at first presentation.\n\n**Would be correct if** angiography showed significant left main stem stenosis or three-vessel disease with diabetes.", "3": "Every patient should have GTN for attacks; long-acting nitrates are add-ons with tolerance issues.\n\n**Would be correct if** he remained symptomatic on a beta-blocker and CCB, as a third drug.", "4": "Warfarin is not an anti-anginal.\n\n**Would be correct if** he also had atrial fibrillation needing anticoagulation (a DOAC would usually be preferred)."}'),
  ('MED-0245', 'Medicine', 'Cardiology', 'Atrial flutter', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man has palpitations for a week. He is stable. ECG shows a regular narrow-complex tachycardia at exactly 150/min with sawtooth baseline waves in leads II, III and aVF. CHA2DS2-VASc score is 2. Which is the best long-term definitive treatment?', '["Catheter ablation of the cavotricuspid isthmus, with anticoagulation as for atrial fibrillation", "Adenosine as long-term therapy", "Lifelong digoxin alone", "No anticoagulation is needed for flutter", "Implantable cardioverter-defibrillator"]', 0, 0, '## Atrial flutter

```flow
Macro re-entry circuit in the RIGHT ATRIUM around the tricuspid annulus
   atrial rate about 300 -> usually 2:1 block -> ventricular rate 150
   ECG: SAWTOOTH flutter waves (II, III, aVF)
   Regular tachycardia at 150: think flutter
   => adenosine: transiently increases block, reveals flutter waves
      (diagnostic, not curative)
   => rate control is harder than in AF
   => cardioversion (DC very effective)
   => ANTICOAGULATE using the same CHA2DS2-VASc rules as AF
   => CAVOTRICUSPID ISTHMUS ABLATION: cure rate over 90% (first-line
      for recurrent typical flutter)
```

> Key point: typical atrial flutter (sawtooth waves, rate 150) is cured by cavotricuspid isthmus ablation, and is anticoagulated as for AF.', '{"1": "Adenosine has a seconds-long effect: it can unmask flutter waves but does not treat it long term.\n\n**Would be correct if** the aim were to DIAGNOSE the rhythm by briefly increasing AV block, or to terminate an AVNRT.", "2": "Digoxin rarely controls flutter rate well and does not cure it.\n\n**Would be correct if** he were elderly with permanent AF, sedentary, and had heart failure.", "3": "Flutter carries a stroke risk similar to AF.\n\n**Would be correct if** his CHA2DS2-VASc score were 0.", "4": "ICDs prevent sudden death from ventricular arrhythmias.\n\n**Would be correct if** he had survived a VF arrest or had LVEF 35% or less on optimal therapy."}'),
  ('MED-0246', 'Medicine', 'Cardiology', 'Secondary prevention after MI', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old man is being discharged 4 days after primary PCI with a drug-eluting stent for an anterior STEMI. Echo shows LVEF 38%. He has no diabetes. Which combination is standard secondary prevention?', '["Aspirin alone", "Aspirin plus ticagrelor (or prasugrel) for 12 months, high-intensity statin, ACE inhibitor, beta-blocker and an MRA such as eplerenone", "Warfarin plus aspirin", "Aspirin plus clopidogrel for 1 month, then aspirin alone", "Statin only"]', 1, 1, '## After an MI: the drugs

| Drug | Why |
|---|---|
| ASPIRIN lifelong | Antiplatelet |
| 2nd ANTIPLATELET (ticagrelor/prasugrel; clopidogrel if high bleed risk) 12 months | Stent thrombosis, recurrent MI |
| HIGH-INTENSITY STATIN (atorvastatin 80) | LDL lowering; add ezetimibe/PCSK9 inhibitor if not at target |
| ACE INHIBITOR (ARB if intolerant) | Remodelling, mortality |
| BETA-BLOCKER | Especially LVEF reduced |
| MRA (eplerenone) | LVEF 40% or less with HF or diabetes |
| SGLT2 inhibitor | If HFrEF |

```flow
+ cardiac REHABILITATION, stop SMOKING, Mediterranean diet,
  exercise, BP and diabetes control
+ DRIVING: no driving for 1 week after successful PCI (UK, car)
+ sex after 4 weeks; avoid PDE5 inhibitors with nitrates
```

> Key point: after MI with stenting, give dual antiplatelet therapy for 12 months plus a high-intensity statin, ACE inhibitor and beta-blocker, adding an MRA when LVEF is reduced.', '{"0": "Aspirin alone after a recent stent risks stent thrombosis.\n\n**Would be correct if** he were over 12 months after the MI and stent, as long-term single antiplatelet therapy.", "2": "Warfarin is not routine after MI and adds bleeding.\n\n**Would be correct if** he also had AF or LV thrombus, where an anticoagulant plus a P2Y12 inhibitor is used.", "3": "One month of dual antiplatelet therapy is too short after ACS with a stent; 12 months is standard.\n\n**Would be correct if** he had a high bleeding risk and an ELECTIVE stent for stable angina, where a short course of dual therapy followed by single antiplatelet therapy is acceptable.", "4": "Statin alone leaves out drugs that cut death and re-infarction.\n\n**Would be correct if** the question were about primary prevention in someone with raised QRISK and no heart disease."}'),
  ('MED-0247', 'Medicine', 'Cardiology', 'Papillary muscle rupture', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old woman 4 days after an inferior STEMI (not reperfused) suddenly develops severe breathlessness and pulmonary oedema with BP 82/50 mmHg. There is a new loud pansystolic murmur at the apex radiating to the axilla, without a thrill. What is the most likely cause?', '["Acute mitral regurgitation from papillary muscle rupture", "Ventricular septal rupture", "Left ventricular free wall rupture", "Dressler syndrome", "Left ventricular aneurysm"]', 0, 0, '## Mechanical complications of MI (days 2 to 7)

| | Murmur | Key features |
|---|---|---|
| PAPILLARY MUSCLE RUPTURE | Apical PANSYSTOLIC to axilla (may be soft) | Sudden pulmonary oedema; INFERIOR MI (posteromedial muscle: single blood supply) |
| VSD (septal rupture) | Harsh pansystolic at LEFT STERNAL edge + THRILL | O2 step-up RA to RV on catheter |
| Free wall rupture | None | TAMPONADE, PEA, sudden death |
| LV aneurysm (weeks) | - | Persistent ST elevation, HF, thrombus, VT |
| Dressler (weeks) | Pericardial rub | Fever, pleuritic pain, high ESR |

```flow
Suspect -> urgent ECHO
   => stabilise: vasodilators (nitroprusside) if BP allows, diuretics,
      INTRA-AORTIC BALLOON PUMP / mechanical support
   => EMERGENCY SURGERY (mitral repair/replacement)
```

> Key point: sudden pulmonary oedema with a new apical pansystolic murmur a few days after inferior MI suggests papillary muscle rupture; it needs urgent echo and surgery.', '{"1": "Septal rupture gives a harsh pansystolic murmur at the left sternal edge, often with a thrill, and right heart failure.\n\n**Would be correct if** the murmur were loudest at the left sternal border with a palpable thrill and an oxygen step-up in the right ventricle.", "2": "Free wall rupture causes tamponade and sudden PEA arrest, not a new murmur.\n\n**Would be correct if** she suddenly lost output with distended neck veins and electrical activity but no pulse.", "3": "Dressler syndrome appears weeks later with fever and a pericardial rub.\n\n**Would be correct if** 3 weeks after MI she had fever, pleuritic pain, a rub and a raised ESR.", "4": "Aneurysm develops over weeks with persistent ST elevation.\n\n**Would be correct if** 6 weeks after an anterior MI she had persistent ST elevation and a dyskinetic segment on echo."}'),
  ('MED-0248', 'Medicine', 'Cardiology', 'Native valve infective endocarditis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old man with known rheumatic mitral regurgitation has 3 weeks of fever, night sweats and weight loss. He has splinter haemorrhages and a new aortic regurgitant murmur. Three sets of blood cultures have been taken. He is stable. What is the appropriate empirical antibiotic regimen while cultures are awaited (native valve, community-acquired)?', '["IV amoxicillin (or benzylpenicillin) with gentamicin, adding cover such as flucloxacillin/vancomycin per local guidance", "Oral ciprofloxacin", "IV vancomycin plus rifampicin plus gentamicin as standard native valve cover", "No antibiotics until cultures are positive, even if he becomes unstable", "Oral doxycycline for 2 weeks"]', 0, 0, '## Infective endocarditis

```flow
MODIFIED DUKE criteria
   MAJOR: positive blood cultures (typical organism, 2 separate sets)
          + evidence of endocardial involvement (vegetation on ECHO,
          new regurgitation)
   MINOR: predisposition, fever over 38, vascular (emboli, Janeway),
          immunological (Osler, Roth, GN), atypical culture
   Definite: 2 major, or 1 major + 3 minor, or 5 minor
   => 3 SETS of blood cultures BEFORE antibiotics
   => TTE then TOE
   => empirical (native valve, stable): AMOXICILLIN + GENTAMICIN
      (+ flucloxacillin / vancomycin per local guidance and risk)
   => targeted: viridans strep -> benzylpenicillin 4 weeks;
      S. aureus -> flucloxacillin 4 to 6 weeks
   => SURGERY: heart failure, uncontrolled infection/abscess,
      large vegetations with emboli
```

| Organism | Context |
|---|---|
| S. aureus | Commonest overall, IVDU, acute |
| Viridans streptococci | Dental, subacute, damaged native valves |
| S. bovis/gallolyticus | Colorectal cancer: colonoscopy |
| Coagulase-negative staph | Prosthetic valves (early) |

> Key point: after 3 sets of blood cultures, empirical native valve endocarditis treatment is IV amoxicillin with gentamicin (plus staphylococcal cover as locally advised).', '{"1": "Oral ciprofloxacin is inadequate for endocarditis, which needs prolonged high-dose IV bactericidal therapy.\n\n**Would be correct if** he had a simple uncomplicated pyelonephritis with a sensitive Gram-negative organism.", "2": "Rifampicin-containing triple therapy is for PROSTHETIC valve endocarditis or suspected MRSA, not routine native valve cover.\n\n**Would be correct if** he had a prosthetic valve inserted within the last year (coagulase-negative staphylococci, MRSA risk).", "3": "He has a high clinical suspicion; once cultures are taken, treatment starts (or immediately if unstable).\n\n**Would be correct if** he were completely stable with SUBACUTE features and the team chose to wait 24 to 48 h for culture results, as some guidelines allow.", "4": "Doxycycline treats Q fever or Bartonella endocarditis only in combination and for months, not empirically.\n\n**Would be correct if** culture-negative endocarditis were proven to be Q fever (doxycycline + hydroxychloroquine for 18 months)."}'),
  ('MED-0249', 'Medicine', 'Cardiology', 'Chronic aortic regurgitation', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old man with Marfan syndrome has an early diastolic murmur at the left sternal edge, heard best sitting forward in expiration. Pulse is collapsing, BP 156/42 mmHg, and there is visible head nodding. Echo shows severe AR with LV end-systolic diameter 52 mm and LVEF 48%. He has mild breathlessness. What is the next step?', '["Observe with yearly echo", "Start a beta-blocker alone and avoid surgery", "Balloon valvuloplasty", "Start warfarin", "Aortic valve (and aortic root) surgery"]', 0, 4, '## Aortic regurgitation

| Signs of severe chronic AR | |
|---|---|
| EARLY DIASTOLIC murmur, left sternal edge, sitting forward, expiration | |
| COLLAPSING (water-hammer) pulse, WIDE pulse pressure | |
| De Musset (head nodding), Quincke (nail bed), Corrigan (neck), Traube, Duroziez | |
| Austin Flint mid-diastolic murmur | |
| Displaced, heaving apex | |

```flow
Causes: valve (rheumatic, endocarditis, bicuspid), ROOT dilatation
   (MARFAN, aortic dissection, syphilis, ankylosing spondylitis,
    hypertension)
   => SURGERY (AVR +/- root replacement) if severe AR and:
      SYMPTOMS, or LVEF 50% or less, or LV end-systolic diameter over
      50 mm (over 25 mm/m2)
   => Marfan: root replacement at 50 mm (or 45 with risk factors)
   => vasodilators (ACEi/ARB, dihydropyridine) for BP if not operating
ACUTE AR (dissection, endocarditis): pulmonary oedema, shock -> urgent surgery
```

> Key point: severe aortic regurgitation with symptoms, LVEF 50% or less, or LV end-systolic diameter over 50 mm needs valve surgery.', '{"0": "He already meets surgical criteria (symptoms, LVEF under 50%, LVESD over 50 mm); waiting risks irreversible LV dysfunction.\n\n**Would be correct if** he had severe AR with no symptoms, normal LVEF and LVESD under 50 mm.", "1": "Medical therapy does not correct the valve lesion once surgical criteria are met.\n\n**Would be correct if** he had Marfan syndrome with a mildly dilated root and no significant AR (beta-blocker/ARB slows root growth).", "2": "Balloon valvuloplasty treats stenosis, not regurgitation.\n\n**Would be correct if** a young patient had congenital aortic STENOSIS or rheumatic mitral STENOSIS with pliable valves.", "3": "Native AR does not need anticoagulation.\n\n**Would be correct if** he had a mechanical aortic valve after replacement."}'),
  ('MED-0250', 'Medicine', 'Cardiology', 'Dressler syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 60-year-old man had a large anterior STEMI 3 weeks ago. He now has fever, pleuritic chest pain that eases sitting forward, and a pericardial rub. ESR is 72 mm/h. ECG shows widespread saddle-shaped ST elevation. Echo shows a small pericardial effusion without tamponade. What is the most appropriate treatment?', '["Emergency primary PCI", "Thrombolysis", "Pericardiectomy", "IV antibiotics for purulent pericarditis", "High-dose aspirin with colchicine"]', 0, 4, '## Pericarditis after MI

| | Early (peri-infarct) | DRESSLER (post-cardiac injury) |
|---|---|---|
| Timing | Days 1 to 3 | 2 to 6 WEEKS |
| Mechanism | Transmural inflammation | AUTOIMMUNE |
| Features | Rub, pain | Fever, pleuritic pain, rub, effusion, high ESR |

```flow
=> HIGH-DOSE ASPIRIN (preferred after MI over other NSAIDs,
   which impair scar healing) + COLCHICINE (reduces recurrence)
=> avoid steroids early (risk of rupture/aneurysm, recurrence)
=> echo for effusion/tamponade
=> stop or reduce anticoagulation if large effusion
Same autoimmune picture can follow cardiac surgery
(post-pericardiotomy syndrome)
```

> Key point: Dressler syndrome (fever, pericarditis weeks after MI) is treated with high-dose aspirin and colchicine.', '{"0": "The widespread saddle-shaped ST change is pericarditis, not a new infarct.\n\n**Would be correct if** he had new regional convex ST elevation with reciprocal depression and rising troponin.", "1": "Thrombolysis can cause haemorrhagic tamponade in pericarditis.\n\n**Would be correct if** he had a STEMI with no access to PCI within 120 minutes and no pericarditis.", "2": "Pericardiectomy is for chronic constrictive pericarditis.\n\n**Would be correct if** he had constriction with a thick calcified pericardium and Kussmaul sign months later.", "3": "There is no evidence of bacterial infection; this is autoimmune.\n\n**Would be correct if** pericardial aspirate showed pus with bacteria in a septic patient."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0251', 'Medicine', 'Cardiology', 'Stable ventricular tachycardia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 61-year-old man with a previous anterior MI has palpitations for 2 hours. He is alert, BP 124/78 mmHg, no chest pain or breathlessness. ECG shows a regular broad-complex tachycardia at 170/min with AV dissociation. What is the most appropriate first treatment?', '["IV adenosine 6 mg rapid bolus", "IV verapamil 5 mg", "Unsynchronised defibrillation at 200 J", "IV amiodarone 300 mg over 20 to 60 minutes", "Oral bisoprolol and outpatient Holter"]', 3, 3, '## Broad-complex tachycardia: is it stable?

```flow
Broad QRS tachycardia (QRS 120 ms or more), pulse present
 -> ADVERSE FEATURES? (shock, syncope, ischaemia, heart failure)
    YES -> synchronised DC cardioversion
    NO  -> REGULAR? -> assume VT (especially after MI)
              -> IV AMIODARONE 300 mg over 20 to 60 min, then 900 mg/24 h
           IRREGULAR -> AF with BBB / pre-excited AF / torsades
 Pulseless VT -> cardiac arrest algorithm (unsynchronised shock)
```

| Clue favouring VT over SVT with aberrancy |
|---|
| Previous MI or structural heart disease (strongest clue) |
| AV dissociation, capture or fusion beats |
| Very broad QRS (over 140 ms), concordance across chest leads |

> Key point: a regular broad-complex tachycardia after MI is VT until proved otherwise; if stable, give IV amiodarone.', '{"0": "Adenosine does little for VT and delays treatment; it is only for a regular broad tachycardia known to be SVT with bundle branch block.\n\n**Would be correct if** the tachycardia were a regular broad-complex rhythm in a young patient with known bundle branch block and no heart disease, previously proven to be SVT.", "1": "Verapamil given to VT can cause profound hypotension and cardiac arrest.\n\n**Would be correct if** this were a stable regular NARROW-complex SVT in a patient with asthma who could not have adenosine.", "2": "Unsynchronised shocks are for pulseless VT or VF; he has a pulse and is stable.\n\n**Would be correct if** he became pulseless during the VT.", "4": "Sustained VT needs treatment now, not outpatient monitoring.\n\n**Would be correct if** he had only occasional ventricular ectopics on a routine ECG with a normal heart."}'),
  ('MED-0252', 'Medicine', 'Cardiology', 'Torsades de pointes', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 48-year-old woman on haloperidol and erythromycin collapses briefly, then recovers. Monitoring shows runs of polymorphic broad-complex tachycardia with a twisting QRS axis. Between runs the QTc is 590 ms. Potassium is 3.4 mmol/L. What is the most appropriate immediate drug?', '["IV amiodarone 300 mg", "IV magnesium sulphate 2 g over 10 minutes", "IV sotalol", "IV flecainide", "Oral procainamide"]', 1, 1, '## Torsades de pointes

```flow
Long QT (drugs, low K, low Mg, low Ca, congenital)
 -> early afterdepolarisations -> polymorphic VT, twisting axis
 -> treat: IV MAGNESIUM 2 g (even if Mg normal)
           + stop QT-prolonging drugs + correct K to 4.5 to 5
           + if recurrent: isoprenaline or temporary overdrive pacing
 -> pulseless -> defibrillate
```

| Common QT-prolonging drugs |
|---|
| Antipsychotics (haloperidol), macrolides, quinolones |
| Class Ia and III antiarrhythmics (sotalol, amiodarone) |
| Methadone, ondansetron, tricyclics |

> Key point: torsades is treated with IV magnesium and removal of the QT-prolonging cause; class III drugs make it worse.', '{"0": "Amiodarone prolongs the QT further and can perpetuate torsades.\n\n**Would be correct if** she had stable monomorphic VT with a normal QT interval.", "2": "Sotalol is a class III drug that lengthens the QT and is itself a common cause of torsades.\n\n**Would be correct if** the question were about long-term rhythm control of paroxysmal AF in a patient with a normal QT and normal renal function.", "3": "Flecainide is a class Ic drug that is pro-arrhythmic in structural heart disease and is not used for torsades.\n\n**Would be correct if** she had recent-onset AF with a structurally normal heart (pill-in-the-pocket).", "4": "Procainamide (class Ia) prolongs the QT and would worsen torsades.\n\n**Would be correct if** this were stable pre-excited AF in Wolff-Parkinson-White syndrome, where procainamide is an accepted drug."}'),
  ('MED-0253', 'Medicine', 'Cardiology', 'Brugada syndrome', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old man had a syncopal episode at night with fever. His brother died suddenly in his sleep aged 30. ECG shows coved ST elevation of 2 mm in V1 and V2 with T-wave inversion; echocardiography is normal. What is the most appropriate long-term management?', '["Long-term oral amiodarone", "Beta-blocker alone", "Flecainide to unmask the pattern, then reassure", "Implantable cardioverter-defibrillator (ICD)", "Catheter ablation of the AV node"]', 3, 3, '## Brugada syndrome

| Feature | Detail |
|---|---|
| Genetics | Often SCN5A (sodium channel) loss of function, autosomal dominant |
| ECG | Type 1: coved ST elevation of 2 mm or more in V1 to V2 + inverted T |
| Triggers | Fever, sleep (vagal), sodium-channel blockers, alcohol, cocaine |
| Risk | Polymorphic VT / VF, sudden death, especially young men from Asia |

```flow
Type 1 Brugada pattern
 -> syncope from arrhythmia OR aborted sudden death -> ICD
 -> asymptomatic -> avoid triggers, treat fever early, no ICD routinely
 -> quinidine if frequent ICD shocks or ICD refused
```

> Key point: Brugada with arrhythmic syncope needs an ICD; treat fever promptly and avoid sodium-channel blockers.', '{"0": "Amiodarone does not prevent sudden death in Brugada syndrome.\n\n**Would be correct if** he had recurrent monomorphic VT with ischaemic cardiomyopathy and already had an ICD, needing fewer shocks.", "1": "Beta-blockers do not protect against Brugada arrhythmias and may worsen them, as events occur at slow heart rates.\n\n**Would be correct if** he had congenital long QT syndrome type 1, where beta-blockers are first-line.", "2": "Flecainide is used diagnostically only when the pattern is not spontaneous; his type 1 pattern is already present and he is symptomatic.\n\n**Would be correct if** he had a suspicious but non-diagnostic (type 2) ECG and a family history, needing a provocation test in hospital.", "4": "AV node ablation treats rate control in AF; it does nothing for ventricular fibrillation.\n\n**Would be correct if** he had permanent AF with uncontrollable rates despite drugs, combined with a pacemaker."}'),
  ('MED-0254', 'Medicine', 'Cardiology', 'Acute viral myocarditis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old man has chest pain and breathlessness 10 days after a flu-like illness. Troponin is raised, ECG shows diffuse T-wave inversion, coronary angiography is normal and echocardiography shows global hypokinesia with an ejection fraction of 40%. Cardiac MRI shows patchy subepicardial late gadolinium enhancement. What is the best advice?', '["Heart failure treatment and avoid competitive sport for 3 to 6 months", "High-dose steroids for 6 weeks", "Start dual antiplatelet therapy for 12 months", "Return to full training once chest pain settles", "High-dose ibuprofen as the main treatment"]', 0, 0, '## Myocarditis

```flow
Viral prodrome (Coxsackie B, parvovirus B19, influenza, SARS-CoV-2)
 -> chest pain, raised troponin, ECG changes, normal coronaries
 -> MRI: oedema + SUBEPICARDIAL / mid-wall late enhancement
    (infarction = SUBENDOCARDIAL / transmural, coronary territory)
 -> supportive: ACEi/ARB, beta-blocker, diuretics if HF
 -> NO competitive sport 3 to 6 months (risk of VT / sudden death)
 -> biopsy if fulminant or giant cell myocarditis suspected
```

> Key point: myocarditis is treated supportively, and exercise is restricted for 3 to 6 months because of arrhythmic death.', '{"1": "Steroids are not given for routine viral myocarditis.\n\n**Would be correct if** biopsy showed giant cell or eosinophilic myocarditis, or cardiac sarcoidosis.", "2": "His coronaries are normal; antiplatelets do not treat myocarditis.\n\n**Would be correct if** angiography had shown a culprit coronary lesion treated with a stent (acute coronary syndrome).", "3": "Exercise during active myocarditis increases the risk of ventricular arrhythmia and sudden death.\n\n**Would be correct if** 3 to 6 months had passed and repeat echo, Holter and exercise testing were normal.", "4": "NSAIDs are the treatment for pericarditis but may harm the inflamed myocardium and worsen heart failure.\n\n**Would be correct if** he had acute pericarditis with normal troponin and normal ventricular function."}'),
  ('MED-0255', 'Medicine', 'Cardiology', 'Peripartum cardiomyopathy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 29-year-old woman, 3 weeks after delivering her second child, has orthopnoea and ankle swelling. She has no previous heart disease. Echocardiography shows a dilated left ventricle with ejection fraction 30%. She is breastfeeding. Which drug combination is most appropriate?', '["Digoxin alone", "Sacubitril-valsartan and spironolactone while breastfeeding", "Atenolol alone", "Diltiazem and furosemide", "Enalapril, metoprolol and furosemide, with anticoagulation considered"]', 0, 4, '## Peripartum cardiomyopathy (PPCM)

| Feature | Detail |
|---|---|
| Timing | Last month of pregnancy to 5 months after delivery |
| Definition | LVEF under 45%, no other cause |
| Risk | Older age, multiparity, twins, pre-eclampsia, African descent |
| Mechanism | Cleaved prolactin (16 kDa) is toxic to vessels |

```flow
PPCM
 -> standard HF treatment
    AFTER delivery: ACE inhibitor (enalapril / captopril safe in breastfeeding)
    + beta-blocker (metoprolol) + diuretic
    DURING pregnancy: hydralazine + nitrate instead of ACEi
 -> anticoagulate if EF very low (thrombus risk)
 -> bromocriptine may be considered (with anticoagulation)
 -> future pregnancy risky if EF does not recover
```

> Key point: after delivery, PPCM is treated like HFrEF with breastfeeding-safe drugs such as enalapril and metoprolol.', '{"0": "Digoxin alone does not improve survival in HFrEF, and ACE inhibitors are safe after delivery.\n\n**Would be correct if** digoxin were being added for rate control in a patient with HFrEF who also had fast AF despite a beta-blocker.", "1": "Sacubitril-valsartan and spironolactone lack breastfeeding safety data and are avoided while nursing.\n\n**Would be correct if** she had stopped breastfeeding and remained symptomatic with EF 35% or less on an ACE inhibitor and beta-blocker.", "2": "Atenolol is not a heart failure beta-blocker and passes into breast milk; a single drug is not enough.\n\n**Would be correct if** the question were about a beta-blocker for hypertension in someone without heart failure (although other drugs are now preferred).", "3": "Non-dihydropyridine calcium channel blockers are negatively inotropic and worsen HFrEF.\n\n**Would be correct if** she had AF with a normal ejection fraction needing rate control and could not take beta-blockers."}'),
  ('MED-0256', 'Medicine', 'Cardiology', 'Atrial septal defect', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old woman has exertional breathlessness. There is an ejection systolic murmur in the left second intercostal space and the second heart sound is widely split and does not vary with respiration. ECG shows incomplete right bundle branch block with right axis deviation. What is the most likely diagnosis?', '["Ventricular septal defect", "Patent ductus arteriosus", "Ostium secundum atrial septal defect", "Pulmonary stenosis", "Right bundle branch block alone"]', 2, 2, '## Atrial septal defect

```flow
Left-to-right shunt at atrial level
 -> extra flow through RA, RV and pulmonary valve
 -> flow murmur at pulmonary area (ejection systolic, NOT from the defect)
 -> RV takes longer to empty and inspiration effect equalised
 -> FIXED, WIDE SPLIT S2
 -> late: pulmonary hypertension -> Eisenmenger (shunt reverses)
```

| Type | ECG |
|---|---|
| Secundum (commonest, 75%) | RBBB + RIGHT axis deviation |
| Primum (AV canal, Down syndrome) | RBBB + LEFT axis deviation, may have mitral regurgitation |

Closure: percutaneous device for most secundum defects with RV overload.

> Key point: fixed wide splitting of S2 with a pulmonary flow murmur and RBBB is ASD; right axis = secundum, left axis = primum.', '{"0": "VSD gives a harsh pansystolic murmur at the lower left sternal edge, and S2 splitting is normal.\n\n**Would be correct if** the murmur were loud and pansystolic at the left lower sternal border with a thrill.", "1": "PDA gives a continuous machinery murmur below the left clavicle, with bounding pulses.\n\n**Would be correct if** she had a continuous murmur and a wide pulse pressure, especially with a history of prematurity or maternal rubella.", "3": "Pulmonary stenosis gives a wide split S2 that still varies with breathing and an ejection click; P2 is soft.\n\n**Would be correct if** she had an ejection click, a soft P2 and right ventricular hypertrophy on ECG, as in Noonan syndrome.", "4": "Isolated RBBB widens the split but it still moves with respiration, and it does not cause a murmur or breathlessness.\n\n**Would be correct if** an asymptomatic person had RBBB on a routine ECG with a normal echo."}'),
  ('MED-0257', 'Medicine', 'Cardiology', 'Coarctation of the aorta', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 19-year-old man has BP 172/94 mmHg in the right arm and 110/70 mmHg in the leg. Femoral pulses are weak and delayed compared with the radial. There is a systolic murmur over the back. Chest X-ray shows notching of the inferior borders of the ribs. Which condition is most associated?', '["Marfan syndrome", "Down syndrome", "Bicuspid aortic valve", "Tetralogy of Fallot", "Ebstein anomaly"]', 2, 2, '## Coarctation of the aorta

```flow
Narrowing near the ductus (distal to left subclavian)
 -> high BP in arms, low BP in legs
 -> RADIO-FEMORAL DELAY, weak femorals
 -> collateral flow via INTERCOSTAL arteries
    -> RIB NOTCHING (3rd to 8th ribs), "3 sign" on X-ray
 -> murmur over the back (interscapular)
```

| Associations |
|---|
| BICUSPID AORTIC VALVE (up to 50 to 85%) |
| Turner syndrome (45,X) |
| Berry aneurysms (subarachnoid haemorrhage) |

Treatment: balloon angioplasty with stenting or surgery. Hypertension often persists and needs lifelong follow-up.

> Key point: coarctation = arm hypertension, radio-femoral delay and rib notching; it most often coexists with a bicuspid aortic valve.', '{"0": "Marfan syndrome causes aortic root dilatation and dissection, not coarctation.\n\n**Would be correct if** a tall man with arachnodactyly and lens dislocation had aortic root dilatation and aortic regurgitation.", "1": "Down syndrome is linked to atrioventricular septal defects, not coarctation.\n\n**Would be correct if** the defect were an AV septal (endocardial cushion) defect.", "3": "Tetralogy of Fallot is cyanotic, with pulmonary stenosis and a boot-shaped heart, not rib notching.\n\n**Would be correct if** a child had cyanotic spells relieved by squatting and a boot-shaped heart on X-ray.", "4": "Ebstein anomaly (apically displaced tricuspid valve) is linked to maternal lithium and WPW syndrome.\n\n**Would be correct if** the mother had taken lithium in pregnancy and the baby had tricuspid regurgitation with a huge right atrium."}'),
  ('MED-0258', 'Medicine', 'Cardiology', 'Pulmonary arterial hypertension', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman has progressive exertional breathlessness and exertional syncope. There is a loud P2 and a parasternal heave. Echo shows a dilated right ventricle with estimated PA systolic pressure 70 mmHg; left heart, lungs and V/Q scan are normal. Right heart catheter shows mean PA pressure 45 mmHg, wedge pressure 9 mmHg, and a negative vasoreactivity test. What is the best initial treatment?', '["High-dose nifedipine", "Ambrisentan plus tadalafil", "Long-term warfarin alone", "Bisoprolol", "Pulmonary endarterectomy"]', 1, 1, '## Idiopathic pulmonary arterial hypertension (group 1)

```flow
Mean PA pressure over 20 mmHg + wedge 15 or less + PVR over 2 WU
 -> exclude left heart (group 2), lung (group 3), CTEPH (group 4, V/Q)
 -> VASOREACTIVITY TEST (nitric oxide)
    POSITIVE (minority) -> high-dose CALCIUM CHANNEL BLOCKER
    NEGATIVE -> combination therapy:
       endothelin antagonist (ambrisentan, bosentan, macitentan)
       + PDE5 inhibitor (sildenafil, tadalafil)
    high risk -> add IV prostacyclin (epoprostenol)
 -> refractory -> lung transplant
```

> Key point: vasoreactivity-negative PAH is treated with an endothelin receptor antagonist plus a PDE5 inhibitor.', '{"0": "Calcium channel blockers help only vasoreactive patients; in non-responders they cause hypotension and right heart failure.\n\n**Would be correct if** her vasoreactivity test had been positive.", "2": "Routine anticoagulation is no longer recommended for idiopathic PAH, and it does not lower pulmonary pressure.\n\n**Would be correct if** the V/Q scan had shown mismatched defects from chronic thromboembolic pulmonary hypertension (lifelong anticoagulation).", "3": "Beta-blockers lower cardiac output in a failing right ventricle and are not a PAH treatment.\n\n**Would be correct if** she had HFrEF from left ventricular systolic dysfunction.", "4": "Endarterectomy removes organised clots in CTEPH; her V/Q scan is normal.\n\n**Would be correct if** she had chronic thromboembolic pulmonary hypertension with surgically accessible proximal clots."}'),
  ('MED-0259', 'Medicine', 'Cardiology', 'Takotsubo cardiomyopathy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old woman develops chest pain an hour after her husband''s funeral. ECG shows anterior ST elevation and troponin is mildly raised. Emergency angiography shows unobstructed coronary arteries; the left ventriculogram shows apical ballooning with a hyperkinetic base. What is the expected course?', '["Permanent apical akinesia needing heart transplant", "Progression to restrictive cardiomyopathy", "Twelve months of dual antiplatelet therapy as the key treatment", "Recovery of left ventricular function within weeks in most patients", "Need for coronary artery bypass grafting"]', 3, 3, '## Takotsubo (stress) cardiomyopathy

```flow
Emotional or physical stress (bereavement, sepsis, surgery)
 -> catecholamine surge -> stunned apical myocardium
 -> mimics STEMI: chest pain, ST elevation, troponin raised
 -> angiography: NORMAL coronaries
 -> LV: APICAL BALLOONING, hyperkinetic base ("octopus pot")
 -> supportive HF treatment, watch for LV outflow obstruction,
    LV thrombus, arrhythmia
 -> LV function recovers in days to weeks; recurrence about 2 to 4% per year
```

> Key point: Takotsubo mimics anterior STEMI in a stressed postmenopausal woman, and the LV usually recovers fully within weeks.', '{"0": "The wall-motion change in Takotsubo is reversible stunning, not infarction.\n\n**Would be correct if** she had a large transmural anterior infarct with severe end-stage heart failure despite full therapy.", "1": "Takotsubo does not cause restrictive physiology.\n\n**Would be correct if** she had cardiac amyloidosis, with thick walls, low-voltage ECG and diastolic failure.", "2": "Antiplatelets treat plaque rupture; Takotsubo has no coronary thrombus.\n\n**Would be correct if** angiography had shown an acute plaque rupture treated with a drug-eluting stent.", "4": "Her coronaries are unobstructed, so revascularisation has no role.\n\n**Would be correct if** angiography had shown left main stem or three-vessel disease in a diabetic."}'),
  ('MED-0260', 'Medicine', 'Cardiology', 'Resistant hypertension', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old man''s clinic BP is 158/96 mmHg, confirmed on ambulatory monitoring, despite good adherence to amlodipine 10 mg, ramipril 10 mg and indapamide 2.5 mg. Serum potassium is 4.1 mmol/L, eGFR 70 and the aldosterone-renin ratio is normal. What is the next drug to add?', '["Doxazosin as first choice", "Losartan added to ramipril", "Low-dose spironolactone", "Increase indapamide to 5 mg", "Diltiazem added to amlodipine"]', 2, 2, '## Step 4 hypertension (NICE)

```flow
Step 1: ACEi/ARB (or CCB if over 55 or Black African/Caribbean)
Step 2: ACEi/ARB + CCB (or thiazide-like diuretic)
Step 3: ACEi/ARB + CCB + thiazide-like diuretic
 -> check adherence, ambulatory BP, secondary causes
Step 4: K+ 4.5 or less -> add low-dose SPIRONOLACTONE
        K+ over 4.5   -> alpha-blocker or beta-blocker
 -> still high: specialist referral
```

Spironolactone has the best evidence in resistant hypertension (PATHWAY-2). Check potassium and renal function within a month.

> Key point: resistant hypertension with potassium 4.5 or less gets low-dose spironolactone at step 4.', '{"0": "Alpha-blockers are the step 4 choice only when potassium is above 4.5 or spironolactone is not tolerated.\n\n**Would be correct if** his potassium were 4.9 mmol/L, or if he also had symptoms of benign prostatic hyperplasia.", "1": "Combining an ACE inhibitor with an ARB raises the risk of hyperkalaemia and renal failure without benefit.\n\n**Would be correct if** he were intolerant of ramipril (cough) and needed an ARB INSTEAD of the ACE inhibitor.", "3": "Doubling a thiazide-like diuretic adds metabolic side effects with little extra BP effect.\n\n**Would be correct if** he were on a sub-maximal 1.25 mg modified-release dose and could be titrated within licensed limits.", "4": "Adding a second calcium channel blocker gives little benefit and risks bradycardia and oedema.\n\n**Would be correct if** he had angina and atrial fibrillation needing rate control and could not take a beta-blocker (diltiazem replacing amlodipine, not added)."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0241' AND 'MED-0260';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 260) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 260);
