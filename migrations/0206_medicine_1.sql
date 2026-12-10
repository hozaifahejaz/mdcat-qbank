-- PGET Paper II and FCPS Part 1: Medicine, Cardiology, 20 questions (MED-0001 to MED-0020).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0001', 'Medicine', 'Cardiology', 'Right ventricular infarction', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man has had central chest pain for two hours. ECG shows ST elevation in II, III and aVF, with 1 mm ST elevation in V4R. After sublingual glyceryl trinitrate his blood pressure falls from 110/70 to 78/50 mmHg. His chest is clear and his JVP is raised. What is the most appropriate immediate step while reperfusion is arranged?', '["Give intravenous furosemide for raised venous pressure", "Give an intravenous fluid bolus and withhold nitrates and diuretics", "Start an intravenous glyceryl trinitrate infusion", "Give intravenous morphine and repeat the sublingual nitrate", "Start intravenous metoprolol to reduce infarct size"]', 1, 1, '## The preload-dependent right ventricle

```flow
Inferior STEMI (II, III, aVF) -> usually the RIGHT coronary artery
   -> the RCA also supplies the RIGHT VENTRICLE
   -> ST elevation in V4R (right-sided lead) = RV infarction
   -> the stunned RV cannot push blood through the lungs
   -> LV filling depends entirely on venous return (PRELOAD)
   -> nitrate or diuretic -> venodilatation / volume loss -> preload falls
   -> sudden HYPOTENSION
   => GIVE FLUID (e.g. 250 to 500 mL boluses, reassess), STOP venodilators
   => then urgent reperfusion (primary PCI or fibrinolysis)
```

| Classic triad of RV infarction | Why |
|---|---|
| Hypotension | Low LV filling |
| Raised JVP, Kussmaul sign | Blood backs up behind the failing RV |
| CLEAR lungs | The LV is not the problem, so no pulmonary oedema |

> Key point: inferior STEMI + hypotension + raised JVP + clear lungs = RV infarction. Treat with fluid, never nitrates or diuretics.', '{"0": "A raised JVP here does not mean fluid overload. Diuresis removes the preload the right ventricle depends on and deepens the shock.\n\n**Would be correct if** the patient had LEFT ventricular failure with pulmonary oedema (crackles, hypoxia, congested chest X-ray) and an adequate blood pressure.", "2": "Nitrates dilate veins and caused this collapse in the first place. A nitrate infusion would make the hypotension worse.\n\n**Would be correct if** this were ongoing ischaemic pain or pulmonary oedema with systolic blood pressure above about 90 to 100 mmHg and no RV involvement.", "3": "Morphine and repeated nitrate both cause venodilatation and lower preload further. In a preload-dependent RV infarct, both can deepen the hypotension.\n\n**Would be correct if** the patient had ischaemic pain with a normal blood pressure and no right ventricular involvement (morphine is now used sparingly even then).", "4": "Intravenous beta-blockers are contraindicated in hypotension, shock or heart block. Inferior infarcts often come with bradycardia and AV block too.\n\n**Would be correct if** a haemodynamically stable patient with an anterior STEMI had ongoing tachycardia and hypertension, with no signs of heart failure."}'),
  ('MED-0002', 'Medicine', 'Cardiology', 'Atrial fibrillation: stroke prevention', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old woman with treated hypertension is found to have atrial fibrillation on a routine ECG. She has no other illness, her eGFR is 75 mL/min and she has no history of bleeding. Which is the most appropriate stroke prevention?', '["A direct oral anticoagulant such as apixaban", "Aspirin 75 mg daily", "No antithrombotic, because she has no symptoms", "Aspirin plus clopidogrel", "Low-molecular-weight heparin for life"]', 0, 0, '## Scoring the stroke risk: CHA2DS2-VASc

| Letter | Factor | Points | Her score |
|---|---|---|---|
| C | Congestive heart failure | 1 | 0 |
| H | Hypertension | 1 | 1 |
| A2 | Age 75 or over | 2 | 0 |
| D | Diabetes | 1 | 0 |
| S2 | Previous stroke, TIA or embolism | 2 | 0 |
| V | Vascular disease (MI, PAD, aortic plaque) | 1 | 0 |
| A | Age 65 to 74 | 1 | 1 |
| Sc | Sex category, female | 1 | 1 |
| | **Total** | | **3** |

```flow
Non-valvular AF -> calculate CHA2DS2-VASc
   -> men 0 / women 1: no anticoagulation
   -> men 1 / women 2: consider anticoagulation
   -> men 2 or more / women 3 or more: ANTICOAGULATE
   => a DOAC (apixaban, rivaroxaban, dabigatran, edoxaban) is preferred to warfarin
   => WARFARIN instead for a mechanical valve or moderate-to-severe mitral stenosis
```

Assess bleeding risk too (HAS-BLED), but a high bleeding score is a reason to fix reversible risks, not to withhold anticoagulation.

> Key point: asymptomatic AF carries the same stroke risk as symptomatic AF. Aspirin is not adequate stroke prevention in AF.', '{"1": "Aspirin gives little protection from AF-related stroke. It still causes about as much major bleeding as a DOAC, so guidelines no longer use it for this.\n\n**Would be correct if** she had stable coronary disease with no AF and needed antiplatelet secondary prevention.", "2": "Stroke risk comes from the AF itself, not from symptoms. Her score of 3 gives a yearly stroke risk of about 3%, which justifies anticoagulation.\n\n**Would be correct if** her CHA2DS2-VASc score were 1 (a woman with no other risk factor), which counts as low risk.", "3": "Dual antiplatelet therapy is less effective than an anticoagulant in AF and bleeds about as much.\n\n**Would be correct if** she had a recent coronary stent and no AF, so that the aim was to prevent stent thrombosis.", "4": "Lifelong daily injections are impractical, and LMWH is not licensed for long-term stroke prevention in AF.\n\n**Would be correct if** the question were short-term bridging, or treatment of venous thromboembolism in active cancer."}'),
  ('MED-0003', 'Medicine', 'Cardiology', 'Right-sided infective endocarditis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man who injects heroin has had fever for 10 days. He has a pansystolic murmur at the left lower sternal border that gets louder on inspiration, and his chest X-ray shows several round cavitating lesions in both lungs. Which organism and valve are most likely?', '["Viridans streptococci on the mitral valve", "Enterococcus faecalis on the aortic valve", "Staphylococcus aureus on the tricuspid valve", "Staphylococcus epidermidis on the pulmonary valve", "Coxiella burnetii on the aortic valve"]', 2, 2, '## Injecting drug use and the tricuspid valve

```flow
Non-sterile injection -> skin flora enter the VENOUS blood
   -> the first valve they meet is the TRICUSPID
   -> STAPHYLOCOCCUS AUREUS vegetations (aggressive, destructive)
   -> tricuspid regurgitation: pansystolic murmur at the left lower sternal border,
      louder on INSPIRATION (Carvallo sign), giant v waves in the JVP
   -> fragments break off into the pulmonary arteries
   -> SEPTIC PULMONARY EMBOLI: multiple round, often cavitating lung lesions
```

| Setting | Usual organism | Usual valve |
|---|---|---|
| Injecting drug use | S. aureus | Tricuspid |
| Poor dental health, native damaged valve (e.g. rheumatic) | Viridans streptococci | Mitral or aortic |
| Elderly man after GU or GI procedure | Enterococcus | Aortic or mitral |
| Prosthetic valve within 1 year | S. epidermidis | Prosthesis |
| Colon cancer | Streptococcus gallolyticus (bovis) | Any |
| Culture-negative, farm animal contact | Coxiella, Bartonella | Any |

> Key point: injecting drug use + right-sided murmur + septic lung emboli = S. aureus tricuspid endocarditis. Systemic emboli (stroke, splinters, Janeway lesions) are less prominent because the clot goes to the lungs.', '{"0": "Viridans streptococci from the mouth cause slower, subacute endocarditis, usually on an already damaged left-sided valve. They would not explain emboli to the lungs.\n\n**Would be correct if** a patient with rheumatic mitral disease had a low-grade fever for weeks after a dental extraction, with splinter haemorrhages and finger clubbing.", "1": "Enterococci enter from the bowel or urinary tract and affect left-sided valves. Lesions on the left side throw emboli into the systemic circulation, not the lungs.\n\n**Would be correct if** an elderly man developed endocarditis after a prostate operation or urinary catheterisation.", "3": "S. epidermidis is mainly a prosthetic-material organism, and pulmonary valve endocarditis is very rare. Neither fits a native-valve infection after injection.\n\n**Would be correct if** fever began a few months after prosthetic valve surgery or pacemaker insertion.", "4": "Coxiella causes culture-negative endocarditis after exposure to farm animals. It is chronic and left-sided, and it does not cause septic lung emboli.\n\n**Would be correct if** a farmer or livestock handler had persistent fever and negative blood cultures, and serology showed phase I antibodies."}'),
  ('MED-0004', 'Medicine', 'Cardiology', 'Hypertrophic cardiomyopathy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 19-year-old footballer fainted during a match. His uncle died suddenly at 25. He has an ejection systolic murmur at the left sternal edge that gets louder when he stands from squatting and during the Valsalva manoeuvre, and quieter when he squats. What is the most likely diagnosis?', '["Valvular aortic stenosis", "Ventricular septal defect", "Mitral valve prolapse", "Innocent flow murmur of an athlete", "Hypertrophic obstructive cardiomyopathy"]', 0, 4, '## A murmur that gets louder when the heart is emptier

```flow
Autosomal dominant sarcomere mutation (often beta-myosin heavy chain)
   -> asymmetric SEPTAL hypertrophy
   -> in systole the anterior mitral leaflet is pulled toward the septum
      (systolic anterior motion, SAM)
   -> dynamic LV OUTFLOW TRACT obstruction
   -> anything that makes the LV SMALLER increases the obstruction
   -> MURMUR LOUDER: Valsalva, standing, nitrates, dehydration
   -> MURMUR SOFTER: squatting, leg raise, handgrip (bigger LV, higher afterload)
   => risk of exertional syncope and SUDDEN DEATH (ventricular arrhythmia) in young athletes
```

| Manoeuvre | HOCM | Aortic stenosis |
|---|---|---|
| Valsalva / standing | LOUDER | Softer |
| Squatting / leg raise | Softer | Louder |
| Handgrip | Softer | Softer or same |
| Carotid pulse | Brisk, jerky, sometimes bisferiens | Slow-rising, low volume |

Management: stop competitive sport, beta-blocker or verapamil, avoid dehydration and vasodilators, assess sudden death risk for an ICD, and screen first-degree relatives.

> Key point: the Valsalva manoeuvre makes only two murmurs louder, HOCM and mitral valve prolapse. HOCM is the one with an ejection murmur and a family history of sudden death.', '{"0": "Fixed valvular stenosis gives a murmur that gets SOFTER with Valsalva, because less blood crosses the valve. It usually affects older people or those with a bicuspid valve.\n\n**Would be correct if** an older patient had a murmur radiating to the carotids, a slow-rising pulse and a soft second heart sound, and the murmur became softer on standing.", "1": "A VSD gives a harsh pansystolic murmur at the lower left sternal edge. It gets louder with handgrip (higher afterload), and VSDs do not typically cause exertional syncope.\n\n**Would be correct if** the murmur were pansystolic, louder with handgrip, and found in a child, or after a myocardial infarction (septal rupture).", "2": "In MVP the Valsalva manoeuvre moves the click earlier and makes the murmur longer. But the murmur is LATE systolic at the apex, after a mid-systolic click, and MVP rarely causes sudden death in the young.\n\n**Would be correct if** the patient had a mid-systolic click followed by a late systolic murmur at the apex, without a family history of sudden death.", "3": "Innocent flow murmurs are soft, and they get quieter, not louder, with Valsalva and on standing. They do not cause syncope.\n\n**Would be correct if** a well athlete had a soft grade 1 to 2 ejection murmur, no symptoms, no family history and a normal echocardiogram."}'),
  ('MED-0005', 'Medicine', 'Cardiology', 'Heart failure with reduced ejection fraction', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old man with ischaemic heart disease has an ejection fraction of 30%. He still gets breathless walking on flat ground despite furosemide, ramipril, bisoprolol and spironolactone at full doses. His blood pressure is 118/70 mmHg, his potassium is 4.6 mmol/L and his eGFR is 55 mL/min. Which added drug will most improve his survival?', '["Digoxin", "Amlodipine", "Diltiazem", "Doubling the furosemide dose", "Dapagliflozin"]', 0, 4, '## The four pillars of HFrEF treatment

| Pillar | Example | Effect on mortality |
|---|---|---|
| ACE inhibitor / ARB, or ARNI (sacubitril-valsartan) | Ramipril, sacubitril-valsartan | Reduced |
| Beta-blocker | Bisoprolol, carvedilol, metoprolol succinate | Reduced |
| Mineralocorticoid receptor antagonist | Spironolactone, eplerenone | Reduced |
| **SGLT2 inhibitor** | **Dapagliflozin, empagliflozin** | **Reduced** (diabetic or not) |

```flow
HFrEF (EF 40% or less)
   -> all four pillars, started early, titrated to target doses
   -> loop diuretic only for congestion: SYMPTOMS, not survival
   -> still symptomatic with EF 35% or less ->
        replace ACE inhibitor with sacubitril-valsartan
        ivabradine if sinus rhythm and heart rate 70 or more
        device therapy: ICD; CRT if QRS 130 ms or more with LBBB
   -> DIGOXIN: fewer admissions, no survival benefit
   -> AVOID: non-dihydropyridine calcium channel blockers, NSAIDs, glitazones
```

> Key point: he is on three pillars already. The SGLT2 inhibitor is the missing fourth, and it lowers death and hospital admission in HFrEF whether or not he has diabetes.', '{"0": "Digoxin reduces admissions and symptoms, and it helps rate control in AF, but trials showed no effect on mortality.\n\n**Would be correct if** the patient had HFrEF with uncontrolled atrial fibrillation, or stayed symptomatic after all prognostic drugs, and the aim was fewer admissions.", "1": "Amlodipine is safe in heart failure but neutral for survival. It is used only to control hypertension or angina.\n\n**Would be correct if** he had persistent hypertension or angina despite optimal heart failure drugs, and needed a calcium channel blocker that would not worsen his heart failure.", "2": "Diltiazem and verapamil have negative inotropic effects. They worsen HFrEF and increase admissions, so they are contraindicated.\n\n**Would be correct if** the patient had a NORMAL ejection fraction with AF needing rate control, or hypertrophic cardiomyopathy.", "3": "More loop diuretic would relieve congestion but would not prolong life, and he has no sign of fluid overload to treat.\n\n**Would be correct if** he had peripheral oedema, raised JVP or pulmonary congestion, or had gained weight quickly from fluid retention."}'),
  ('MED-0006', 'Medicine', 'Cardiology', 'Severe aortic stenosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 74-year-old man has fainted twice while climbing stairs. He has a harsh ejection systolic murmur radiating to both carotids, a slow-rising pulse and a soft second heart sound. Echocardiography shows a mean aortic valve gradient of 52 mmHg and a valve area of 0.7 cm2, with a normal ejection fraction. What is the definitive management?', '["Aortic valve replacement, surgical or transcatheter", "Regular echocardiographic surveillance every six months", "An ACE inhibitor to reduce afterload", "Balloon aortic valvuloplasty as the definitive treatment", "A beta-blocker to slow the heart and prolong ejection"]', 0, 0, '## Symptoms change everything in aortic stenosis

```flow
Calcific (elderly) or bicuspid (younger) aortic valve narrows
   -> LV pressure overload -> concentric hypertrophy
   -> fixed cardiac output
   -> exertion: muscles vasodilate, output cannot rise -> SYNCOPE
   -> hypertrophied muscle outgrows supply -> ANGINA
   -> LV decompensates -> HEART FAILURE (breathlessness)
   => once SYMPTOMS appear, survival without valve replacement is short
      (about 2 to 3 years after syncope or angina, under 2 years after heart failure)
   => REPLACE THE VALVE: SAVR, or TAVI for older or higher-risk patients
```

| Severe AS on echo | Cut-off |
|---|---|
| Peak velocity | 4 m/s or more |
| Mean gradient | 40 mmHg or more |
| Valve area | under 1.0 cm2 |

Signs of severity: slow-rising pulse, narrow pulse pressure, soft or absent A2, heaving apex, and a murmur that peaks LATE in systole.

> Key point: severe AS + any symptom = valve replacement. No drug changes the outcome.', '{"1": "Watching is right only for ASYMPTOMATIC severe stenosis with a normal ejection fraction. Exertional syncope moves him into the high-mortality group.\n\n**Would be correct if** echocardiography showed severe aortic stenosis but he had no symptoms, a normal exercise test and a normal ejection fraction.", "2": "Vasodilators can cause dangerous hypotension in fixed outflow obstruction, because the output cannot rise to compensate. They do nothing for the valve.\n\n**Would be correct if** this were chronic aortic REGURGITATION with hypertension, where afterload reduction helps.", "3": "Balloon valvuloplasty of a calcified adult valve gives a short-lived benefit, and restenosis follows within months. It is used only as a bridge.\n\n**Would be correct if** the patient was too unstable for replacement and needed a bridge to TAVI or surgery, or was a child or young adult with a non-calcified congenital stenosis.", "4": "Beta-blockers weaken contraction and may cause decompensation in severe AS. They do not relieve the obstruction.\n\n**Would be correct if** the murmur came from hypertrophic obstructive cardiomyopathy, where slowing the heart and reducing contractility lessens a DYNAMIC obstruction."}'),
  ('MED-0007', 'Medicine', 'Cardiology', 'Mitral stenosis in pregnancy', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 27-year-old woman, 28 weeks pregnant, has increasing breathlessness and orthopnoea. She had rheumatic fever as a child. She is in sinus rhythm at 118 beats per minute, with a loud first heart sound and a mid-diastolic rumble at the apex. Echocardiography shows a mitral valve area of 1.0 cm2 with a pliable, non-calcified valve and no regurgitation. Which drug should be started first?', '["An ACE inhibitor such as enalapril", "A cardioselective beta-blocker such as metoprolol", "Warfarin", "Digoxin", "Hydralazine"]', 1, 1, '## Why tachycardia decompensates mitral stenosis

```flow
Rheumatic fever -> commissural fusion -> narrow mitral valve
   -> blood fills the LV only slowly during DIASTOLE
   -> faster heart rate = SHORTER diastole
   -> left atrial pressure rises -> pulmonary congestion
Pregnancy adds: blood volume up 40 to 50%, heart rate up, output up
   -> mitral stenosis often first decompensates in the 2nd or 3rd TRIMESTER
   => SLOW THE HEART: a beta-blocker lengthens diastole and filling time
   => add a cautious loop diuretic for congestion
   => refractory symptoms + pliable valve, no LA clot, no significant MR
      -> PERCUTANEOUS BALLOON MITRAL VALVOTOMY (can be done in pregnancy)
```

| Finding in mitral stenosis | Meaning |
|---|---|
| Loud S1, opening snap, mid-diastolic rumble | Mobile, pliable valve |
| SHORTER interval from A2 to the opening snap | MORE severe stenosis |
| Malar flush, AF, haemoptysis, hoarseness (Ortner) | Long-standing disease |

> Key point: in pregnant women with mitral stenosis the first drug is a beta-blocker, to buy diastolic filling time. Rheumatic MS is still the commonest serious heart disease in pregnancy in Pakistan.', '{"0": "ACE inhibitors are teratogenic in the 2nd and 3rd trimesters (fetal renal failure, oligohydramnios). Afterload reduction also does not help a fixed inflow obstruction.\n\n**Would be correct if** she had heart failure with a reduced ejection fraction AFTER delivery and was not breastfeeding a baby at risk (enalapril is acceptable in breastfeeding).", "2": "Anticoagulation is needed in mitral stenosis with AF, a left atrial clot or previous embolism. She is in sinus rhythm with none of these. Warfarin also crosses the placenta.\n\n**Would be correct if** she had developed atrial fibrillation or had a left atrial thrombus (with LMWH preferred in the first trimester and near delivery).", "3": "Digoxin slows the ventricular rate in AF, but in sinus rhythm it does little to the rate and does not lengthen diastole effectively.\n\n**Would be correct if** she were in atrial fibrillation with a fast ventricular rate and a beta-blocker alone was not enough or was not tolerated.", "4": "Hydralazine is an arteriolar dilator used for blood pressure in pregnancy. It causes a reflex TACHYCARDIA, which would worsen mitral stenosis.\n\n**Would be correct if** she had severe hypertension in pregnancy, such as pre-eclampsia, without a stenotic valve."}'),
  ('MED-0008', 'Medicine', 'Cardiology', 'Acute pericarditis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old man has had sharp central chest pain for two days after a flu-like illness. The pain is worse lying flat and on deep breathing, and better sitting forward. ECG shows concave (saddle-shaped) ST elevation in most leads with PR depression. Troponin is normal and echocardiography shows no effusion. What is the most appropriate treatment?', '["Thrombolysis", "High-dose NSAID with colchicine for three months", "Prednisolone as first-line treatment", "Urgent coronary angiography", "Intravenous antibiotics"]', 1, 1, '## Recognising acute pericarditis

```flow
Usually viral (coxsackie B, echovirus); in Pakistan think also of TB, uraemia, post-MI
   -> inflamed pericardium
   -> SHARP, pleuritic pain, worse lying flat, BETTER SITTING FORWARD
   -> pericardial friction rub (scratchy, best heard leaning forward)
   -> ECG: WIDESPREAD concave ST elevation + PR DEPRESSION
      (not confined to one coronary territory, no reciprocal change except aVR)
   => NSAID (ibuprofen 600 mg 8-hourly, or aspirin) + gastric protection
   => COLCHICINE for 3 months halves the recurrence rate
   => restrict strenuous exercise until symptoms and CRP settle
```

| Feature | Pericarditis | STEMI |
|---|---|---|
| ST shape | Concave, saddle | Convex, dome |
| Distribution | Most leads | One territory, with reciprocal depression |
| PR segment | Depressed | Normal |
| Q waves | No | Develop |

> Key point: widespread saddle ST elevation with PR depression after a viral illness = pericarditis. Treat with NSAID plus colchicine. Never thrombolyse it.', '{"0": "Thrombolysis is not indicated, because there is no coronary occlusion. In pericarditis it risks bleeding into the pericardium and causing tamponade.\n\n**Would be correct if** the ECG showed convex ST elevation in one coronary territory with reciprocal depression, and primary PCI could not be done within 120 minutes.", "2": "Steroids used first increase the risk of recurrence. They are kept for patients who cannot take NSAIDs or colchicine, or for specific causes.\n\n**Would be correct if** pericarditis kept recurring despite NSAID and colchicine, or was due to autoimmune disease, or NSAIDs were contraindicated (with infection, especially TB, excluded).", "3": "Angiography is for acute coronary syndrome. This ECG pattern and the normal troponin point away from coronary occlusion.\n\n**Would be correct if** the ECG showed regional ST elevation with reciprocal change and a rising troponin, suggesting STEMI.", "4": "Bacterial (purulent) pericarditis is rare and dramatic, with high fever, sepsis and usually a large effusion. Viral pericarditis does not need antibiotics.\n\n**Would be correct if** the patient was septic with a pericardial effusion and the pericardial fluid showed pus or organisms."}'),
  ('MED-0009', 'Medicine', 'Cardiology', 'Cardiac tamponade', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman with known metastatic breast cancer comes in breathless and dizzy. Her blood pressure is 82/60 mmHg, falling by 16 mmHg on inspiration. Her pulse is 124, her JVP is raised to the ear, her heart sounds are muffled, and her ECG shows low-voltage complexes that alternate in height from beat to beat. What is the most appropriate immediate treatment?', '["Urgent echocardiography-guided pericardiocentesis", "Intravenous furosemide", "An intravenous nitrate infusion", "Intercostal chest drain on the left side", "Intravenous dobutamine as definitive therapy"]', 0, 0, '## The heart that cannot fill

```flow
Fluid collects in the pericardial sac (malignancy, TB, uraemia, trauma, post-surgery)
   -> pressure in the sac rises above the filling pressure of the heart
   -> the chambers cannot fill in diastole -> stroke volume falls
   -> BECK TRIAD: HYPOTENSION + RAISED JVP + MUFFLED heart sounds
   -> PULSUS PARADOXUS: systolic falls more than 10 mmHg on inspiration
      (inspiration fills the RV, which bulges the septum into the LV)
   -> ECG: low voltage + ELECTRICAL ALTERNANS (the heart swings in the fluid)
   => echocardiography: RA and RV diastolic collapse
   => DRAIN IT NOW: pericardiocentesis (surgical window if recurrent, e.g. malignant)
   => fluid bolus while waiting; AVOID diuretics, vasodilators, positive-pressure ventilation if possible
```

| Cause | Pakistan context |
|---|---|
| Tuberculosis | Common, often large, can progress to constriction |
| Malignancy (lung, breast, lymphoma) | Common, recurrent |
| Uraemia | Kidney failure, needs dialysis |
| Trauma, after cardiac surgery | Rapid accumulation |

> Key point: hypotension, raised JVP, quiet heart, pulsus paradoxus and electrical alternans = tamponade. The treatment is drainage, not drugs.', '{"1": "Diuretics lower the filling pressure that is barely keeping the heart filled, and can cause collapse. The raised JVP comes from external compression, not fluid overload.\n\n**Would be correct if** she had pulmonary oedema from left ventricular failure with adequate blood pressure.", "2": "Nitrates lower preload, which is the only thing still keeping the compressed heart filling. They would deepen the shock.\n\n**Would be correct if** she had acute pulmonary oedema with high blood pressure and no pericardial compression.", "3": "A pleural chest drain removes air or fluid from the PLEURAL space. It does not reach the pericardial sac.\n\n**Would be correct if** she had a tension pneumothorax or large pleural effusion causing breathlessness, with tracheal deviation and reduced breath sounds.", "4": "Inotropes can buy a few minutes, but they cannot overcome external compression and they are not definitive treatment.\n\n**Would be correct if** she had cardiogenic shock from a failing ventricle (low output with a dilated, poorly contracting LV) and no effusion."}'),
  ('MED-0010', 'Medicine', 'Cardiology', 'Pre-excited atrial fibrillation', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old man has palpitations. His pulse is irregular at about 220 beats per minute and his blood pressure is 118/76 mmHg. ECG shows an irregularly irregular broad-complex tachycardia, with QRS complexes that vary in width from beat to beat. A previous ECG showed a short PR interval and delta waves. Which treatment is most appropriate?', '["Intravenous adenosine", "Intravenous procainamide or flecainide, avoiding AV nodal blockers", "Intravenous verapamil", "Intravenous digoxin", "Intravenous metoprolol"]', 1, 1, '## Why the AV node must not be blocked in WPW

```flow
Wolff-Parkinson-White: an ACCESSORY PATHWAY (bundle of Kent) bypasses the AV node
   -> sinus rhythm ECG: SHORT PR + DELTA WAVE + slightly broad QRS
AF develops -> atrial impulses at 300 to 600 per minute
   -> the AV node normally filters them
   -> the accessory pathway does NOT filter -> very fast, irregular, BROAD complexes
      that vary in width (different mixes of the two routes)
   -> block the AV node (adenosine, verapamil, digoxin, beta-blocker)
      -> MORE impulses go down the accessory pathway
      -> rate rises further -> VENTRICULAR FIBRILLATION
   => stable: drug that slows the ACCESSORY PATHWAY: PROCAINAMIDE, FLECAINIDE (or ibutilide)
   => unstable: synchronised DC CARDIOVERSION
   => long term: CATHETER ABLATION of the pathway
```

| Tachycardia in WPW | Treatment |
|---|---|
| Orthodromic AVRT (narrow, regular) | Vagal manoeuvres, adenosine |
| Pre-excited AF (broad, irregular, varying) | Procainamide / flecainide / DC shock; NO nodal blockers |
| Any, unstable | Synchronised DC cardioversion |

> Key point: irregular broad-complex tachycardia at about 250 per minute in a young person = pre-excited AF until proven otherwise. Never give AV nodal blockers.', '{"0": "Adenosine blocks the AV node, sends more impulses down the accessory pathway and can cause VF. It can also trigger AF.\n\n**Would be correct if** this were a REGULAR narrow-complex tachycardia (orthodromic AVRT or AVNRT) after vagal manoeuvres had failed.", "2": "Verapamil blocks the AV node and also lowers blood pressure, and it can speed conduction down the accessory pathway into VF. It is dangerous in pre-excited AF.\n\n**Would be correct if** he had a regular narrow-complex SVT without pre-excitation and adenosine was contraindicated (for example in severe asthma).", "3": "Digoxin shortens the refractory period of the accessory pathway and blocks the AV node, both of which speed conduction to the ventricles.\n\n**Would be correct if** this were ordinary AF without an accessory pathway in a patient with heart failure who needed rate control.", "4": "Beta-blockers act on the AV node, not the accessory pathway, so they can make pre-excited AF worse.\n\n**Would be correct if** this were ordinary AF with a fast ventricular rate, normal narrow complexes and no pre-excitation."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0011', 'Medicine', 'Cardiology', 'Supraventricular tachycardia with asthma', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old woman with severe asthma, on high-dose inhaled steroids and recently admitted with an attack, has sudden palpitations. Her pulse is regular at 190 beats per minute and her blood pressure is 112/74 mmHg. ECG shows a narrow-complex tachycardia with no visible P waves. A modified Valsalva manoeuvre has not worked. What is the most appropriate next drug?', '["Intravenous verapamil", "Intravenous adenosine 6 mg rapid bolus", "Intravenous amiodarone", "Intravenous propranolol", "Intravenous flecainide"]', 0, 0, '## Regular narrow-complex tachycardia: the ladder

```flow
Regular narrow-complex tachycardia (usually AVNRT or AVRT)
   -> UNSTABLE (shock, syncope, ischaemia, heart failure)? -> synchronised DC cardioversion
   -> STABLE:
        1. VAGAL manoeuvres (modified Valsalva: strain, then lie flat with legs raised)
        2. ADENOSINE 6 mg rapid bolus, then 12 mg, then 18 mg
           (blocks the AV node for seconds, breaking the re-entry circuit)
        3. if adenosine is CONTRAINDICATED or fails:
           VERAPAMIL IV (or a beta-blocker if no asthma)
   => adenosine CONTRAINDICATIONS: severe or unstable ASTHMA (bronchospasm),
      pre-excited AF, second or third degree heart block, sick sinus
```

| Drug | Main caution |
|---|---|
| Adenosine | Bronchospasm in asthma; dipyridamole increases its effect, theophylline blocks it |
| Verapamil | Never with IV beta-blocker (asystole); avoid in heart failure, broad-complex VT, pre-excited AF |
| Beta-blocker | Asthma |

> Key point: in severe asthma, skip adenosine and give verapamil for a stable SVT that does not respond to vagal manoeuvres.', '{"1": "Adenosine is the usual next step, but it can cause severe bronchospasm. In someone with brittle, recently unstable asthma, that risk is not acceptable.\n\n**Would be correct if** she had no asthma, or only mild, well-controlled asthma, and vagal manoeuvres had failed.", "2": "Amiodarone is slow to act and reserved for broad-complex or refractory tachycardias. It is not the drug for a simple AV-nodal re-entry.\n\n**Would be correct if** this were a stable broad-complex (ventricular) tachycardia, or AF with heart failure needing rate or rhythm control.", "3": "Propranolol is non-selective and can trigger life-threatening bronchospasm in asthma.\n\n**Would be correct if** she had no asthma and verapamil could not be used, or for long-term prevention in a patient without airway disease.", "4": "Flecainide is not a first-line drug for AV nodal re-entry, and it is avoided in structural heart disease.\n\n**Would be correct if** this were stable pre-excited AF, or recent-onset AF in a structurally normal heart (pill-in-the-pocket cardioversion)."}'),
  ('MED-0012', 'Medicine', 'Cardiology', 'Complete heart block', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 78-year-old woman has had three blackouts in a month, each lasting a few seconds and followed by facial flushing as she recovers. Her pulse is 34 beats per minute and regular, and her blood pressure is 150/60 mmHg. ECG shows P waves at 80 per minute with no relation to broad QRS complexes at 34 per minute. Her electrolytes and thyroid function are normal and she takes no rate-slowing drugs. What is the definitive treatment?', '["Intravenous atropine repeated as needed", "Oral theophylline", "Observation with ambulatory ECG monitoring", "Permanent pacemaker implantation", "An isoprenaline infusion as definitive therapy"]', 3, 3, '## Stokes-Adams attacks in complete heart block

```flow
Degeneration of the conducting system (fibrosis: Lenegre / Lev disease) in the elderly
   -> no atrial impulses reach the ventricles = THIRD-DEGREE (COMPLETE) AV BLOCK
   -> ventricles run on a slow ESCAPE rhythm
        junctional: narrow QRS, about 40 to 60 per minute
        ventricular: BROAD QRS, 20 to 40 per minute, unreliable
   -> sudden pauses -> STOKES-ADAMS attacks: abrupt collapse, pallor,
      then FLUSHING on recovery
   -> wide pulse pressure, cannon a waves in the JVP, variable S1
   => exclude reversible causes: drugs (beta-blocker, digoxin, verapamil),
      hyperkalaemia, inferior MI, Lyme disease, hypothyroidism
   => none found -> PERMANENT PACEMAKER (dual chamber)
```

| Block | Escape / site | Atropine works? | Pacemaker? |
|---|---|---|---|
| First degree | - | - | No |
| Mobitz I (Wenckebach) | AV node | Often | Rarely |
| Mobitz II | Below the node | Unreliable | YES |
| Complete, broad escape | Below the node | NO | YES |

> Key point: symptomatic complete heart block with a broad escape rhythm and no reversible cause needs a permanent pacemaker. Atropine and isoprenaline are only bridges.', '{"0": "Atropine acts on the AV NODE through vagal blockade. A broad escape rhythm means the block is below the node, where atropine has little effect, and it is not definitive.\n\n**Would be correct if** this were symptomatic sinus bradycardia or AV nodal block (for example after an inferior MI) needing emergency treatment.", "1": "Theophylline has a small role in post-transplant bradycardia but no role as definitive treatment of degenerative complete heart block.\n\n**Would be correct if** the patient had bradycardia after a heart transplant or after a spinal cord injury, in specialist care.", "2": "The diagnosis is already proven on a 12-lead ECG and she is having syncope. Waiting puts her at risk of sudden death.\n\n**Would be correct if** she had unexplained infrequent dizzy spells with a NORMAL resting ECG and the arrhythmia had not yet been captured.", "4": "An isoprenaline infusion speeds the escape rhythm temporarily. It is a bridge while temporary pacing or a permanent device is arranged.\n\n**Would be correct if** the question asked for an emergency bridge in an unstable patient with no immediate access to pacing."}'),
  ('MED-0013', 'Medicine', 'Cardiology', 'Hypertensive emergency', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 42-year-old man has headache and blurred vision. His blood pressure is 230/140 mmHg. Fundoscopy shows bilateral papilloedema with flame haemorrhages. His creatinine is 260 umol/L (normal three months ago), and urine shows blood and protein. What is the most appropriate management?', '["Oral amlodipine and review in clinic within a week", "Sublingual nifedipine to normalise the blood pressure quickly", "Intravenous labetalol to bring the blood pressure to 120/80 mmHg within an hour", "Intravenous furosemide 80 mg", "Intravenous labetalol, lowering mean arterial pressure by no more than 25% in the first hour"]', 0, 4, '## Emergency, not urgency: target-organ damage

```flow
Very high BP (usually above 180/120) + ACUTE TARGET-ORGAN DAMAGE
   brain: encephalopathy, stroke | eyes: papilloedema, haemorrhages (grade 4)
   kidneys: AKI, haematuria | heart: pulmonary oedema, ACS | aorta: dissection
   = HYPERTENSIVE EMERGENCY (malignant hypertension if papilloedema)
   -> admit, ARTERIAL LINE, IV titratable drug
        labetalol, nicardipine, sodium nitroprusside, GTN (if pulmonary oedema)
   -> lower MAP by NO MORE THAN 20 to 25% in the FIRST HOUR
   -> then to about 160/100 over the next 2 to 6 hours
   -> then towards normal over 24 to 48 hours
   => cerebral autoregulation has RESET upward: a fast fall -> stroke, blindness, AKI
EXCEPTIONS (faster targets): aortic dissection (SBP under 120 within minutes),
   severe pre-eclampsia, phaeochromocytoma (alpha-blocker first)
```

| | Hypertensive urgency | Hypertensive emergency |
|---|---|---|
| BP | Very high | Very high |
| New organ damage | No | YES |
| Treatment | Oral drugs, lower over days | IV drugs in hospital, staged lowering |

> Key point: severe hypertension with papilloedema and AKI is an emergency. Lower it with IV drugs, but slowly: about 25% in the first hour.', '{"0": "Oral treatment with outpatient review is right for urgency without organ damage. This man has papilloedema and acute kidney injury, so he needs admission and controlled IV therapy.\n\n**Would be correct if** his BP were very high but he had no papilloedema, no AKI and no other acute organ damage.", "1": "Sublingual short-acting nifedipine causes an unpredictable, precipitous fall in blood pressure. It has caused strokes and myocardial infarctions and has been abandoned.\n\n**Would be correct if** it were ORAL MODIFIED-RELEASE nifedipine for chronic or pregnancy hypertension, which lowers BP gradually (sublingual immediate-release nifedipine is never recommended).", "2": "The drug is right but the target is dangerous. Long-standing severe hypertension resets cerebral and renal autoregulation, so rapid normalisation causes ischaemia of the brain, retina and kidneys.\n\n**Would be correct if** the emergency were an acute AORTIC DISSECTION, where systolic BP is brought under about 120 mmHg within minutes.", "3": "Patients with malignant hypertension are often volume DEPLETED by pressure natriuresis. A diuretic can worsen the AKI and does not control BP reliably.\n\n**Would be correct if** the emergency came with acute pulmonary oedema and fluid overload, alongside an IV vasodilator."}'),
  ('MED-0014', 'Medicine', 'Cardiology', 'Aortic dissection', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old man with poorly controlled hypertension has sudden severe tearing chest pain radiating between his shoulder blades. His blood pressure is 180/100 mmHg in the right arm and 140/80 mmHg in the left, and he has an early diastolic murmur. ECG shows no ST elevation. CT angiography shows a dissection flap starting in the ascending aorta. Which treatment is most appropriate?', '["Thrombolysis", "Aspirin 300 mg and heparin", "Intravenous beta-blocker to control heart rate and BP, and emergency cardiothoracic surgery", "Intravenous beta-blocker alone, with surgery only if complications develop", "Primary percutaneous coronary intervention"]', 2, 2, '## Stanford classification decides the treatment

```flow
Hypertension, Marfan, bicuspid valve, cocaine, pregnancy, Turner
   -> intimal tear -> blood tracks through the aortic MEDIA
   -> TEARING pain radiating to the BACK, maximal at onset
   -> pulse or BP difference between arms (over 20 mmHg), aortic regurgitation murmur,
      neurological deficit, widened mediastinum
   -> CT angiography (TOE if unstable)
   STANFORD A (involves the ASCENDING aorta) -> EMERGENCY SURGERY
        (risk of rupture into the pericardium, AR, coronary occlusion: mortality about 1 to 2% per hour)
   STANFORD B (descending only) -> MEDICAL: IV beta-blocker, BP control
        -> endovascular repair (TEVAR) if complicated (malperfusion, rupture, expansion)
   => ALL: IV LABETALOL or esmolol FIRST (HR about 60, SBP 100 to 120),
      then a vasodilator if needed; adequate analgesia
```

> Key point: in Type A dissection give an IV beta-blocker straight away and call the cardiothoracic surgeons. Thrombolysis and antiplatelets are lethal.', '{"0": "Thrombolysis in aortic dissection causes catastrophic bleeding from the false lumen, rupture and death. This is why dissection must be excluded before thrombolysing chest pain.\n\n**Would be correct if** this were a STEMI with no features of dissection, and primary PCI was not available within 120 minutes.", "1": "Antiplatelet and anticoagulant drugs encourage bleeding into the false lumen and the pericardium. They are contraindicated until dissection is excluded.\n\n**Would be correct if** this were an NSTEMI with typical ischaemic pain and no features of dissection.", "3": "Medical therapy alone is for uncomplicated TYPE B (descending) dissection. Ascending dissection without surgery carries a very high early mortality.\n\n**Would be correct if** the flap started distal to the left subclavian artery (Stanford B) with no malperfusion, rupture or uncontrolled pain.", "4": "PCI treats coronary occlusion. Here the ECG shows no ST elevation, and catheters and anticoagulation during PCI would be harmful in dissection.\n\n**Would be correct if** this were an acute STEMI presenting within 12 hours without features of dissection."}'),
  ('MED-0015', 'Medicine', 'Cardiology', 'Lipids after myocardial infarction', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 52-year-old man is recovering from an anterior STEMI treated with primary PCI. His total cholesterol is 4.6 mmol/L and his LDL cholesterol is 2.6 mmol/L. He has no liver disease and takes no interacting drugs. Which lipid treatment is most appropriate?', '["No statin, because his cholesterol is in the normal range", "Diet alone for three months, then recheck", "High-intensity statin, such as atorvastatin 80 mg daily, regardless of the baseline cholesterol", "Fenofibrate", "Low-dose simvastatin 10 mg daily"]', 2, 2, '## Secondary prevention: treat the risk, not the number

```flow
Established atherosclerotic disease (MI, ACS, stroke/TIA, PAD)
   -> very high risk of a further event
   -> HIGH-INTENSITY STATIN for everyone (atorvastatin 40 to 80 mg, rosuvastatin 20 to 40 mg)
   -> statins stabilise plaques (anti-inflammatory, endothelial effects) as well as lowering LDL
   -> targets: LDL under 1.4 mmol/L and at least a 50% fall from baseline (ESC)
   -> not reached -> add EZETIMIBE -> then a PCSK9 inhibitor
```

| Secondary prevention after MI | Why |
|---|---|
| Aspirin + P2Y12 inhibitor (12 months) | Prevents stent and coronary thrombosis |
| High-intensity statin | Lowers death and re-infarction |
| Beta-blocker | Lowers arrhythmia and re-infarction, especially if EF is reduced |
| ACE inhibitor | LV remodelling, especially anterior MI or low EF |
| MRA | If EF 40% or less with heart failure or diabetes |
| Cardiac rehabilitation, stop smoking | Lifestyle |

> Key point: after an MI, every patient gets a high-intensity statin whatever the cholesterol level.', '{"0": "A ''normal'' cholesterol is not a safe one after an MI. Statin trials showed benefit across all baseline LDL levels in coronary disease.\n\n**Would be correct if** the patient had no cardiovascular disease and a low calculated 10-year risk (primary prevention, where risk and LDL do guide treatment).", "1": "Delaying the statin loses its early protective effect, which begins within weeks of an acute coronary syndrome.\n\n**Would be correct if** this were primary prevention with a low or borderline risk, where a trial of lifestyle change first is reasonable.", "3": "Fibrates mainly lower triglycerides and have not been shown to reduce cardiovascular death when added to statins.\n\n**Would be correct if** he had severe hypertriglyceridaemia (above about 10 mmol/L), where the aim is to prevent pancreatitis.", "4": "Low-intensity statins lower LDL by only about 20 to 30%, and they protect less than high-intensity statins after an acute coronary syndrome.\n\n**Would be correct if** he could not tolerate high-intensity doses (myalgia) or had a significant drug interaction, so the highest tolerated dose was being used."}'),
  ('MED-0016', 'Medicine', 'Cardiology', 'Rheumatic fever: secondary prophylaxis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 12-year-old boy from rural Sindh had a sore throat three weeks ago. He now has fever, painful swelling moving from his knees to his ankles to his wrists, and a new apical pansystolic murmur. ASO titre and ESR are raised. Echocardiography shows moderate mitral regurgitation. After treating the acute episode, which secondary prophylaxis is recommended?', '["Benzathine penicillin G every 3 to 4 weeks for 5 years or until age 21, whichever is longer", "Oral amoxicillin only before dental procedures", "A single dose of benzathine penicillin G, with no further prophylaxis", "Benzathine penicillin G intramuscularly every 3 to 4 weeks for 10 years or until age 40, whichever is longer", "Long-term oral prednisolone"]', 3, 3, '## Preventing recurrence is the whole game

```flow
Group A streptococcal pharyngitis -> 2 to 4 weeks later
   -> MOLECULAR MIMICRY: anti-M protein antibodies cross-react with heart, joints, brain, skin
   -> ACUTE RHEUMATIC FEVER (Jones criteria)
   -> every RECURRENCE adds valve damage -> chronic rheumatic heart disease
      (mitral first, then aortic)
   => SECONDARY PROPHYLAXIS: benzathine penicillin G IM every 3 to 4 weeks
      (oral penicillin V twice daily if injections are refused; erythromycin if allergic)
```

| Jones criteria | |
|---|---|
| MAJOR (J-O-N-E-S) | Joints (migratory polyarthritis), Carditis (O for the heart), Nodules (subcutaneous), Erythema marginatum, Sydenham chorea |
| MINOR | Fever, arthralgia, raised ESR/CRP, prolonged PR interval |
| Diagnosis | Evidence of strep infection + 2 major, or 1 major + 2 minor |

| Duration of prophylaxis | |
|---|---|
| No carditis | 5 years or until age 21, whichever is longer |
| Carditis, no residual valve disease | 10 years or until age 21, whichever is longer |
| **Carditis WITH residual valve disease** | **10 years or until age 40, whichever is longer** (sometimes lifelong) |

> Key point: rheumatic fever with persisting valve disease needs penicillin every 3 to 4 weeks for at least 10 years or until 40.', '{"0": "Five years or until 21 is the shortest course, for rheumatic fever WITHOUT carditis. He has residual mitral regurgitation, so he needs the longest course.\n\n**Would be correct if** his episode had caused only arthritis or chorea, with a normal echocardiogram.", "1": "Dental prophylaxis prevents infective endocarditis, not rheumatic fever recurrences. It does nothing against repeated streptococcal throat infections.\n\n**Would be correct if** the question were endocarditis prophylaxis for a high-risk patient, such as one with a prosthetic valve, before a dental extraction.", "2": "One dose eradicates the current throat carriage (primary treatment) but does not prevent future infections. Recurrences cause most of the long-term valve damage.\n\n**Would be correct if** the question asked for treatment of acute streptococcal pharyngitis in a child with no history of rheumatic fever.", "4": "Steroids may be used briefly for severe carditis in the acute phase, but they do not prevent recurrence or change long-term valve outcome.\n\n**Would be correct if** the question asked about short-term treatment of severe acute carditis with heart failure during the acute attack."}'),
  ('MED-0017', 'Medicine', 'Cardiology', 'NSTEMI management', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 64-year-old diabetic man has had central chest pain at rest for three hours. ECG shows 2 mm horizontal ST depression in V4 to V6, and his troponin is raised and rising. He is pain-free on treatment and his blood pressure is 134/82 mmHg. His calculated GRACE score is 165. Which management is most appropriate?', '["Thrombolysis with tenecteplase", "Aspirin alone and discharge with an outpatient exercise test", "Immediate (within 2 hours) angiography because the troponin is raised", "Aspirin, a P2Y12 inhibitor, fondaparinux or heparin, and coronary angiography within 24 hours", "Aspirin and clopidogrel with angiography only if symptoms recur"]', 3, 3, '## Risk-stratified invasive strategy in NSTE-ACS

```flow
Chest pain + ST DEPRESSION or T inversion + RAISED troponin = NSTEMI
   -> antithrombotic therapy:
        ASPIRIN 300 mg loading
        + P2Y12 inhibitor (ticagrelor or prasugrel preferred; clopidogrel if bleeding risk)
        + anticoagulant: FONDAPARINUX (or LMWH / unfractionated heparin)
   -> NO thrombolysis (no benefit and harmful in NSTEMI)
   -> timing of angiography by risk:
        VERY HIGH risk (shock, ongoing pain, arrhythmia, heart failure, mechanical complication)
            -> IMMEDIATE, within 2 hours
        HIGH risk (confirmed NSTEMI, dynamic ST changes, GRACE above 140)
            -> EARLY, within 24 hours
        lower risk -> invasive or non-invasive testing before discharge
```

> Key point: thrombolysis is only for ST ELEVATION (or new LBBB with a typical story). NSTEMI gets dual antiplatelets, an anticoagulant and risk-timed angiography.', '{"0": "Fibrinolysis showed no benefit and possible harm in NSTE-ACS, because the thrombus is usually partly occlusive and platelet-rich.\n\n**Would be correct if** the ECG showed ST ELEVATION in two contiguous leads and primary PCI could not be done within 120 minutes.", "1": "A confirmed NSTEMI is high risk. Early discharge without full antithrombotic therapy or angiography would miss treatable coronary disease.\n\n**Would be correct if** the troponin and ECG stayed normal on serial testing and his pain was judged low risk.", "2": "Immediate angiography is for VERY high-risk features such as haemodynamic instability, refractory pain, life-threatening arrhythmia or acute heart failure. He is stable and pain-free.\n\n**Would be correct if** he had persistent pain despite treatment, cardiogenic shock, recurrent VT/VF or acute heart failure.", "4": "A purely conservative approach suits low-risk patients. His GRACE score above 140 and confirmed NSTEMI mean early invasive treatment improves outcomes.\n\n**Would be correct if** he were frail with major comorbidity or a very high bleeding risk, or had declined revascularisation."}'),
  ('MED-0018', 'Medicine', 'Cardiology', 'STEMI reperfusion when PCI is far', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old man in a district hospital in Balochistan has had crushing chest pain for 90 minutes. ECG shows 3 mm ST elevation in V1 to V5. The nearest centre doing primary PCI is a 4-hour drive away. He has no contraindication to fibrinolysis. What is the most appropriate reperfusion strategy?', '["Transfer for primary PCI, because PCI is always better than fibrinolysis", "Aspirin and heparin only, with angiography in 48 hours", "Fibrinolysis now, aiming for a door-to-needle time under 30 minutes, then transfer to a PCI centre", "Wait for a second troponin before deciding on reperfusion", "Fibrinolysis only if the pain lasts more than 12 hours"]', 2, 2, '## The 120-minute rule

```flow
STEMI within 12 hours of symptom onset
   -> can PRIMARY PCI be done within 120 MINUTES of diagnosis?
        YES -> primary PCI (best outcomes)
        NO  -> FIBRINOLYSIS within 10 to 30 minutes of diagnosis
               (tenecteplase, alteplase, streptokinase)
            -> then TRANSFER to a PCI centre:
                 failed reperfusion (ST resolution under 50% at 60 to 90 minutes)
                    -> RESCUE PCI
                 successful -> routine angiography in 2 to 24 hours
   => the BENEFIT of fibrinolysis is greatest in the FIRST 2 TO 3 HOURS
```

| Absolute contraindications to fibrinolysis |
|---|
| Previous intracranial haemorrhage, or ischaemic stroke within 6 months |
| Brain tumour or AV malformation |
| Major trauma, surgery or head injury within 3 weeks |
| GI bleeding within 1 month, known bleeding disorder |
| Suspected aortic dissection |

> Key point: when primary PCI is more than 120 minutes away, thrombolyse within 30 minutes and then transfer. Time is muscle.', '{"0": "Primary PCI is superior only when it is done promptly. A 4-hour delay loses most of the benefit, and early fibrinolysis does better.\n\n**Would be correct if** a PCI centre could open the artery within 120 minutes of diagnosis.", "1": "Anticoagulation without reperfusion leaves the artery occluded and the anterior wall infarcting. Delayed angiography rescues little myocardium.\n\n**Would be correct if** he had presented more than 12 to 24 hours after onset, pain-free and stable, when routine reperfusion is no longer indicated.", "3": "The diagnosis of STEMI is made on the ECG and the history. Waiting for troponin wastes minutes of salvageable myocardium.\n\n**Would be correct if** the ECG were non-diagnostic (no ST elevation) and the question was whether this was an NSTEMI.", "4": "This reverses the time logic. Fibrinolysis works best EARLY, and after 12 hours its benefit is small while the bleeding risk remains.\n\n**Would be correct if** the question asked when fibrinolysis is NOT routinely given: more than 12 hours after onset, without ongoing ischaemia."}'),
  ('MED-0019', 'Medicine', 'Cardiology', 'Endocarditis prophylaxis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old woman with a mechanical mitral valve, on warfarin, needs extraction of an infected lower molar. She has no penicillin allergy. Which antibiotic prophylaxis is recommended?', '["No prophylaxis, because guidelines have abandoned it for all patients", "Amoxicillin 500 mg three times daily for a week after the procedure", "Intravenous vancomycin and gentamicin", "Amoxicillin 2 g orally 30 to 60 minutes before the procedure", "Ciprofloxacin 500 mg orally before the procedure"]', 3, 3, '## Who still gets endocarditis prophylaxis?

```flow
Dental procedures that involve the GINGIVA, the periapical region or perforate the mucosa
   -> transient viridans streptococcal bacteraemia
   -> HIGH-RISK patients only (ESC / AHA):
        PROSTHETIC valve or prosthetic material used in valve repair (incl. TAVI)
        PREVIOUS infective endocarditis
        cyanotic congenital heart disease (unrepaired, or repaired with residual shunt or conduit)
        (transplant valvulopathy in some guidance)
   => single dose 30 to 60 minutes before:
        AMOXICILLIN 2 g oral (children 50 mg/kg)
        penicillin allergy: AZITHROMYCIN 500 mg (or doxycycline); clindamycin no longer advised
   => NOT needed: GI or GU endoscopy, bronchoscopy, MVP, rheumatic or bicuspid valves
      without previous endocarditis (moderate risk; good dental hygiene instead)
```

> Key point: prosthetic valve + gum-breaching dental procedure = single 2 g dose of amoxicillin before the procedure. UK NICE does not routinely advise it, but ESC and AHA do for high-risk patients.', '{"0": "Prophylaxis was abandoned for most patients, but it is still recommended for the highest-risk groups, and a prosthetic valve is one of them.\n\n**Would be correct if** she had mitral valve prolapse or a bicuspid aortic valve with no history of endocarditis.", "1": "Prophylaxis aims for high blood levels when bacteraemia happens, during the procedure. A course afterwards misses that window and promotes resistance.\n\n**Would be correct if** she had an established dental infection needing therapeutic antibiotic treatment, separate from prophylaxis.", "2": "IV vancomycin and gentamicin are reserved for treating endocarditis, or for specific settings such as MRSA risk. They are excessive for a routine dental extraction.\n\n**Would be correct if** the question asked about empirical TREATMENT of suspected prosthetic valve endocarditis while cultures are pending.", "4": "Ciprofloxacin has poor activity against viridans streptococci, the main organisms from the mouth.\n\n**Would be correct if** the question asked about a prophylactic or treatment antibiotic for Gram-negative organisms, such as some urinary infections."}'),
  ('MED-0020', 'Medicine', 'Cardiology', 'Constrictive pericarditis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old man from Peshawar, treated for tuberculous pericarditis two years ago, has gradually increasing abdominal swelling and leg oedema. His JVP is raised and rises further on inspiration, with a rapid y descent. A high-pitched early diastolic sound is heard. Chest X-ray shows a rim of calcium around the heart, and echocardiography shows a normal ejection fraction with septal bounce. What is the definitive treatment?', '["Pericardiocentesis", "Heart transplantation", "A further full course of antituberculous therapy", "Long-term high-dose loop diuretics alone", "Surgical pericardiectomy"]', 0, 4, '## A stiff shell around a normal heart

```flow
Healed pericarditis (TB in Pakistan; viral, radiation, post-surgery elsewhere)
   -> FIBROSIS and CALCIFICATION of the pericardium
   -> rigid shell: early diastolic filling is FAST, then stops abruptly
   -> PERICARDIAL KNOCK (early diastolic sound)
   -> raised JVP with a prominent, steep Y DESCENT
   -> KUSSMAUL sign: JVP RISES on inspiration (the shell cannot expand)
   -> mainly right-sided failure: hepatomegaly, ASCITES out of proportion to leg oedema
   -> normal systolic function; septal bounce; respiratory variation in filling
   => DEFINITIVE: PERICARDIECTOMY (stripping the pericardium)
   => diuretics relieve symptoms only
```

| Feature | Constrictive pericarditis | Restrictive cardiomyopathy | Tamponade |
|---|---|---|---|
| Kussmaul sign | Yes | Yes | Usually no |
| Pulsus paradoxus | Sometimes | Rare | YES |
| JVP descent | Steep Y | Steep Y | Absent Y |
| Pericardium | Thick, calcified | Normal | Fluid |
| Septal bounce, respiratory variation | Yes | No | Yes |
| Treatment | Pericardiectomy | Treat cause, transplant | Drain |

> Key point: calcified pericardium after TB + Kussmaul sign + pericardial knock + ascites = constrictive pericarditis. Strip the pericardium.', '{"0": "Pericardiocentesis drains FLUID. In constriction the problem is a thick fibrous shell with little or no fluid, so a needle relieves nothing.\n\n**Would be correct if** he had cardiac tamponade from an effusion, with pulsus paradoxus, an absent y descent and an echo-free space on echocardiography.", "1": "Transplantation replaces a failing heart muscle. His myocardium is normal (normal ejection fraction), and only the pericardium is diseased.\n\n**Would be correct if** this were end-stage RESTRICTIVE cardiomyopathy or advanced dilated cardiomyopathy not responding to treatment.", "2": "His TB was treated two years ago, and what remains is scar. More antituberculous therapy cannot reverse calcified fibrosis.\n\n**Would be correct if** he had ACTIVE tuberculous pericarditis with an effusion (antituberculous therapy, sometimes with steroids), before constriction became established.", "3": "Diuretics ease congestion, but the shell keeps limiting filling and the disease progresses. They are a bridge to surgery or used in people unfit for it.\n\n**Would be correct if** he were too unwell or frail for surgery, or had very mild early constriction being monitored."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0001' AND 'MED-0020';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 20) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 20);
