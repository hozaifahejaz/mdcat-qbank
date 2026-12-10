-- PGET Paper II and FCPS Part 1: Medicine, Rheumatology, 20 questions (MED-0401 to MED-0420).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0401', 'Medicine', 'Rheumatology', 'Screening before anti-TNF therapy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old woman from Peshawar with rheumatoid arthritis has active disease despite methotrexate and sulfasalazine. Infliximab is planned. Which screening is essential before starting it?', '["DEXA scan only", "Echocardiogram only", "Bone marrow biopsy", "Nerve conduction studies", "Screen for latent TB (IGRA and chest X-ray) and hepatitis B/C"]', 0, 4, '## Before biologics

```flow
Anti-TNF (infliximab, adalimumab, etanercept)
 -> TNF holds granulomas together -> REACTIVATION OF TB (often extrapulmonary)
 -> screen: history, CHEST X-RAY, IGRA (or TST)
    latent TB -> preventive therapy (e.g. 3HR or 6H) before or alongside
 -> HEPATITIS B (HBsAg, anti-HBc) and C, HIV
 -> update vaccines (no LIVE vaccines once on treatment)
 -> avoid in: active infection, moderate-severe heart failure, demyelination,
    recent cancer
```

> Key point: always screen for latent TB and hepatitis B before anti-TNF therapy, as TNF blockade reactivates both.', '{"0": "Bone density matters with steroids, but it is not the essential pre-biologic safety test.\n\n**Would be correct if** she were starting long-term prednisolone and had risk factors for osteoporosis.", "1": "Echo is needed only with suspected heart failure.\n\n**Would be correct if** she had breathlessness and oedema suggesting heart failure (anti-TNF can worsen it).", "2": "There is no indication for marrow examination.\n\n**Would be correct if** she had unexplained pancytopenia on methotrexate.", "3": "Nerve studies are not part of pre-biologic screening.\n\n**Would be correct if** she had numbness in the median nerve distribution from carpal tunnel syndrome."}'),
  ('MED-0402', 'Medicine', 'Rheumatology', 'Hydroxychloroquine eye screening', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman with SLE has taken hydroxychloroquine 400 mg daily for 6 years. She weighs 55 kg and has normal kidney function. Which monitoring does she need?', '["Monthly full blood count", "Annual retinal screening (OCT and visual fields) for maculopathy", "Monthly liver function tests", "Annual audiometry", "No monitoring is needed"]', 1, 1, '## Hydroxychloroquine

```flow
Uses: SLE (reduces flares, thrombosis, mortality), RA, Sjogren
 -> main serious toxicity: RETINOPATHY ("bull''s eye" maculopathy), irreversible
 -> risk: dose over 5 mg/kg/day (ACTUAL body weight), use over 5 years,
    kidney disease, tamoxifen
 -> baseline exam, then ANNUAL SCREENING after 5 years (OCT + visual fields)
 -> also: rare cardiomyopathy, QT prolongation, skin pigmentation;
    safe in pregnancy
```

Her dose is 400/55 = 7.3 mg/kg/day, above the recommended 5 mg/kg.

> Key point: hydroxychloroquine needs yearly retinal screening after 5 years (earlier if high risk), and dosing at 5 mg/kg or less.', '{"0": "Hydroxychloroquine rarely affects the blood count.\n\n**Would be correct if** she were taking methotrexate, azathioprine or leflunomide.", "2": "Liver toxicity is rare with hydroxychloroquine.\n\n**Would be correct if** she were on methotrexate or leflunomide.", "3": "Ototoxicity is not a recognised routine monitoring need.\n\n**Would be correct if** she were receiving aminoglycosides or cisplatin.", "4": "Retinal toxicity is silent until advanced and irreversible.\n\n**Would be correct if** she had been taking it for under a year at a safe dose with no risk factors (baseline exam only)."}'),
  ('MED-0403', 'Medicine', 'Rheumatology', 'Felty syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old woman with long-standing seropositive nodular rheumatoid arthritis has recurrent chest infections. She has splenomegaly and leg ulcers. Neutrophil count is 0.8 x10^9/L; Hb and platelets are mildly low. What is the most likely diagnosis?', '["Still disease", "Caplan syndrome", "Sjogren syndrome", "Felty syndrome", "Chronic myeloid leukaemia"]', 3, 3, '## Extra-articular rheumatoid arthritis

| Feature | Detail |
|---|---|
| FELTY | RA + SPLENOMEGALY + NEUTROPENIA; infections, leg ulcers; large granular lymphocytes |
| Caplan | RA + pneumoconiosis -> lung nodules |
| Lungs | Interstitial lung disease, nodules, effusion (low glucose) |
| Eyes | Episcleritis, scleritis, keratoconjunctivitis sicca |
| Others | Vasculitis, anaemia, amyloidosis, atlantoaxial subluxation |

Felty treatment: control RA (methotrexate, rituximab), G-CSF for infections; splenectomy if refractory.

> Key point: rheumatoid arthritis with splenomegaly and neutropenia is Felty syndrome.', '{"0": "Adult-onset Still disease causes fever, salmon rash and very high ferritin with high neutrophils.\n\n**Would be correct if** a young adult had daily spiking fevers, evanescent rash and arthritis with ferritin 8,000.", "1": "Caplan syndrome is lung nodules in RA with dust exposure.\n\n**Would be correct if** a coal miner with RA had multiple peripheral lung nodules.", "2": "Sjogren causes dry eyes and mouth, not neutropenia with splenomegaly.\n\n**Would be correct if** she had dry eyes, dry mouth and anti-Ro antibodies.", "4": "CML causes a very high white count, not neutropenia.\n\n**Would be correct if** she had WCC 200 x10^9/L with BCR-ABL."}'),
  ('MED-0404', 'Medicine', 'Rheumatology', 'Atlantoaxial subluxation in rheumatoid arthritis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old woman with 25 years of rheumatoid arthritis is listed for hip replacement under general anaesthesia. She has neck pain and occasional tingling in the hands when she looks down. What investigation is needed before surgery?', '["Lumbar spine X-ray", "Flexion-extension cervical spine X-rays (with MRI if unstable)", "Shoulder ultrasound", "Nerve conduction studies only", "No investigation; proceed with standard intubation"]', 1, 1, '## Cervical spine in RA

```flow
Synovitis erodes transverse ligament / odontoid peg
 -> ATLANTOAXIAL SUBLUXATION (C1 on C2)
 -> neck pain, occipital headache, tingling with neck flexion (Lhermitte),
    myelopathy, sudden death
 -> RISK during INTUBATION (neck extension/flexion)
 -> before anaesthesia: FLEXION-EXTENSION X-RAYS
    (atlanto-dental interval over 3 mm abnormal), MRI if signs
 -> careful (fibreoptic) intubation; surgical fixation if unstable
```

> Key point: long-standing RA patients need cervical spine assessment for atlantoaxial instability before general anaesthesia.', '{"0": "The lumbar spine is not the area at risk during intubation.\n\n**Would be correct if** she had low back pain with sciatica.", "2": "Shoulder imaging does not assess cervical instability.\n\n**Would be correct if** she had painful shoulder abduction suggesting rotator cuff disease.", "3": "Nerve conduction studies assess peripheral nerves, not cord compression at C1/C2.\n\n**Would be correct if** she had night-time tingling of the thumb and index finger from carpal tunnel syndrome.", "4": "Unrecognised instability can cause cord damage during intubation.\n\n**Would be correct if** she had early RA without neck symptoms (local protocols may still require imaging)."}'),
  ('MED-0405', 'Medicine', 'Rheumatology', 'Early rheumatoid arthritis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 38-year-old woman has 8 weeks of pain, swelling and morning stiffness lasting 2 hours in the small joints of both hands and feet. MCP squeeze test is positive. Rheumatoid factor is negative but anti-CCP is strongly positive. CRP is 25 mg/L. What is the best next step?', '["Urgent rheumatology referral and start methotrexate (with short-term steroid bridging) promptly", "Wait until rheumatoid factor becomes positive", "NSAIDs alone for 6 months", "Start allopurinol", "Start an anti-TNF drug as first-line"]', 0, 0, '## Early inflammatory arthritis

```flow
Persistent synovitis (over 6 weeks), small joints, morning stiffness over 30 min,
 positive squeeze test
 -> URGENT REFERRAL (window of opportunity: first 3 months)
 -> ANTI-CCP: most specific (about 95%), predicts erosive disease
    (RF less specific; can be negative)
 -> X-rays hands and feet (baseline erosions)
 -> conventional DMARD: METHOTREXATE first-line (with folic acid)
    + short-term steroid bridging
 -> treat-to-target (DAS28); biologics if 2 DMARDs fail
```

> Key point: early inflammatory arthritis with positive anti-CCP needs prompt DMARD treatment, even if rheumatoid factor is negative.', '{"1": "Anti-CCP is more specific than RF; waiting allows joint damage.\n\n**Would be correct if** she had joint aches without swelling or synovitis and negative antibodies, where review in a few weeks is reasonable.", "2": "NSAIDs ease symptoms but do not prevent erosions.\n\n**Would be correct if** she had osteoarthritis of the hands with no inflammatory markers.", "3": "Allopurinol lowers urate in gout.\n\n**Would be correct if** she had recurrent gout with tophi.", "4": "Biologics are used after failure of conventional DMARDs.\n\n**Would be correct if** her disease stayed active (DAS28 over 5.1) despite two conventional DMARDs."}'),
  ('MED-0406', 'Medicine', 'Rheumatology', 'Starting urate-lowering therapy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old man has had three attacks of gout in the past year; the latest settled 3 weeks ago. Serum urate is 0.52 mmol/L, eGFR 75. He wants to prevent further attacks. What is the best plan?', '["Start allopurinol at full dose with no prophylaxis", "Start allopurinol at a low dose and titrate to urate under 0.36 mmol/L, with colchicine cover for the first months", "Wait for 5 attacks before treating", "Long-term prednisolone", "Stop allopurinol whenever an attack occurs"]', 1, 1, '## Urate-lowering therapy (ULT)

```flow
Offer ULT: recurrent attacks, tophi, joint damage, CKD, urate stones, diuretics
 -> ALLOPURINOL (xanthine oxidase inhibitor) start 100 mg, titrate monthly
    target URATE under 0.36 mmol/L (under 0.30 if tophi)
 -> PROPHYLAXIS: colchicine (or low-dose NSAID) for up to 6 months
    (urate shifts trigger flares)
 -> do NOT stop ULT during a flare
 -> febuxostat if allopurinol unsuitable (caution in CV disease)
 -> HLA-B*58:01 (Han Chinese, Thai, Korean): allopurinol SJS risk
```

> Key point: start allopurinol low, titrate to target urate, cover with colchicine, and keep it going through flares.', '{"0": "A high starting dose without cover provokes flares and raises hypersensitivity risk.\n\n**Would be correct if** he had been on allopurinol for months at a stable dose and needed a small increase to reach target.", "2": "Three attacks a year is already an indication for urate-lowering therapy.\n\n**Would be correct if** he had had a single attack with no tophi, CKD or stones.", "3": "Long-term steroids cause major harm and do not lower urate.\n\n**Would be correct if** he had an acute flare and could not take NSAIDs or colchicine (short course).", "4": "Stopping ULT during a flare causes urate swings and more attacks.\n\n**Would be correct if** he developed a hypersensitivity rash on allopurinol."}'),
  ('MED-0407', 'Medicine', 'Rheumatology', 'Drug-induced lupus', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old man taking hydralazine for hypertension for 2 years develops arthralgia, a pleuritic chest pain and a small pericardial effusion. ANA is positive and anti-histone antibodies are positive; anti-dsDNA is negative and complement is normal. Kidney function is normal. What is the best management?', '["Start cyclophosphamide", "Start lifelong hydroxychloroquine and continue hydralazine", "Stop hydralazine; symptoms usually resolve over weeks", "Kidney biopsy", "Long-term azathioprine"]', 2, 2, '## Drug-induced lupus

```flow
Drugs: HYDRALAZINE, PROCAINAMIDE, ISONIAZID, minocycline, anti-TNF, quinidine
 -> slow acetylators at higher risk
 -> arthralgia, serositis, rash, fever
 -> RARELY kidney or CNS disease
 -> ANTI-HISTONE positive; dsDNA usually negative (except anti-TNF);
    complement normal
 -> STOP the drug -> resolves in weeks to months
```

| | SLE | Drug-induced lupus |
|---|---|---|
| Sex | Women 9:1 | Equal, older |
| Kidney/CNS | Common | Rare |
| Antibody | Anti-dsDNA, anti-Smith | ANTI-HISTONE |
| Complement | Low in flares | Normal |

> Key point: lupus symptoms on hydralazine with anti-histone antibodies and normal complement settle after stopping the drug.', '{"0": "Cyclophosphamide is for severe lupus nephritis or CNS lupus.\n\n**Would be correct if** he had idiopathic SLE with class IV nephritis on biopsy.", "1": "Continuing the cause keeps the disease going.\n\n**Would be correct if** he had idiopathic SLE with skin and joint disease.", "3": "His kidneys are normal; drug-induced lupus rarely involves them.\n\n**Would be correct if** he had proteinuria and active urinary sediment with SLE.", "4": "Drug-induced lupus settles when the drug stops, so long-term immunosuppression is not needed.\n\n**Would be correct if** he had idiopathic SLE needing a steroid-sparing maintenance drug."}'),
  ('MED-0408', 'Medicine', 'Rheumatology', 'Monitoring lupus activity', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old woman with SLE has new ankle swelling and frothy urine. BP is 150/95 mmHg. Which pair of blood tests best reflects active lupus disease?', '["ANA titre and rheumatoid factor", "Rising anti-dsDNA titre with falling C3 and C4", "Anti-Ro and anti-La", "Anti-histone and ESR", "CRP and procalcitonin"]', 1, 1, '## SLE antibodies

| Test | Use |
|---|---|
| ANA | Sensitive SCREEN (about 95%), not for activity |
| ANTI-dsDNA | Specific; TITRE RISES with ACTIVITY, especially NEPHRITIS |
| Anti-Smith | Very specific, not related to activity |
| LOW C3/C4 | Consumption in ACTIVE disease |
| Anti-Ro/La | Sjogren, neonatal lupus, congenital heart block |
| Antiphospholipid | Clots, pregnancy loss |

CRP is often normal in a lupus flare; a high CRP suggests infection or serositis.

New nephrotic features -> urine protein:creatinine ratio, kidney biopsy.

> Key point: rising anti-dsDNA with low complement tracks active lupus, especially nephritis.', '{"0": "ANA stays positive regardless of activity, and RF is not a lupus marker.\n\n**Would be correct if** she were a new patient with possible SLE who needed a sensitive screening test (ANA).", "2": "Anti-Ro and anti-La do not change with activity.\n\n**Would be correct if** she were pregnant and the concern was neonatal lupus or congenital heart block.", "3": "Anti-histone suggests drug-induced lupus.\n\n**Would be correct if** she were taking hydralazine and developed lupus-like symptoms.", "4": "CRP is often normal in lupus flares; procalcitonin suggests bacterial infection.\n\n**Would be correct if** she were febrile on immunosuppression and infection had to be distinguished from a flare."}'),
  ('MED-0409', 'Medicine', 'Rheumatology', 'Raynaud phenomenon', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old woman has episodes of her fingers turning white, then blue, then red in the cold for 3 years. Examination is normal, nailfold capillaries are normal, ANA is negative and there are no ulcers. Avoiding cold and gloves have not helped enough. What is the first-line drug?', '["Propranolol", "Ergotamine", "Warfarin", "Prednisolone", "Nifedipine (modified-release)"]', 0, 4, '## Raynaud phenomenon

| Primary | Secondary |
|---|---|
| Young women, family history | Older onset (over 30), severe, asymmetric |
| No digital ulcers | Ulcers, gangrene |
| Normal nailfolds, ANA negative | Abnormal nailfold capillaries, ANA positive |
| - | Causes: SYSTEMIC SCLEROSIS, SLE, vibration tools, beta-blockers, cervical rib |

```flow
Avoid cold, smoking, beta-blockers
 -> NIFEDIPINE (calcium channel blocker) first-line
 -> then: sildenafil, losartan, fluoxetine
 -> severe/ulcers: IV iloprost, botulinum toxin, sympathectomy
```

> Key point: first-line drug treatment of Raynaud phenomenon is nifedipine; beta-blockers make it worse.', '{"0": "Beta-blockers cause vasoconstriction and worsen Raynaud.\n\n**Would be correct if** she had migraine needing prophylaxis without Raynaud.", "1": "Ergotamine is a vasoconstrictor and can trigger ischaemia.\n\n**Would be correct if** an older migraine patient needed acute treatment (rarely used now).", "2": "Anticoagulation does not treat vasospasm.\n\n**Would be correct if** she had atrial fibrillation or antiphospholipid syndrome with thrombosis.", "3": "Steroids do not help vasospasm.\n\n**Would be correct if** she had polymyalgia rheumatica or giant cell arteritis."}'),
  ('MED-0410', 'Medicine', 'Rheumatology', 'Limited cutaneous systemic sclerosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old woman has long-standing Raynaud phenomenon, tight skin on the fingers only, small calcium deposits in the fingertips, facial telangiectasia and heartburn. She now has progressive breathlessness. Anti-centromere antibodies are positive. Which complication most likely explains her breathlessness?', '["Scleroderma renal crisis", "Pleural effusion from lupus", "Bronchiectasis", "Asthma", "Pulmonary arterial hypertension"]', 0, 4, '## Systemic sclerosis: limited versus diffuse

| | LIMITED (CREST) | DIFFUSE |
|---|---|---|
| Skin | Hands, forearms, face | Trunk and proximal limbs |
| Antibody | ANTI-CENTROMERE | ANTI-SCL-70 (topoisomerase), anti-RNA polymerase III |
| Lung | PULMONARY HYPERTENSION (late) | INTERSTITIAL LUNG DISEASE (early) |
| Kidney | Rare | RENAL CRISIS (RNA pol III, steroids) |

CREST: Calcinosis, Raynaud, oEsophageal dysmotility, Sclerodactyly, Telangiectasia.

Screen yearly: echo + lung function (low DLCO).

> Key point: breathlessness in limited systemic sclerosis with anti-centromere antibodies is classically due to pulmonary arterial hypertension.', '{"0": "Renal crisis causes malignant hypertension and AKI, mainly in diffuse disease.\n\n**Would be correct if** she had diffuse disease with anti-RNA polymerase III and sudden severe hypertension.", "1": "Lupus serositis does not fit anti-centromere limited scleroderma.\n\n**Would be correct if** she had SLE with pleuritic pain and anti-dsDNA.", "2": "Bronchiectasis is not a typical feature of systemic sclerosis.\n\n**Would be correct if** she had chronic productive cough with tram-track airways on CT.", "3": "Asthma causes variable wheeze, not progressive breathlessness in CREST.\n\n**Would be correct if** she had reversible airflow obstruction with atopy."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0411', 'Medicine', 'Rheumatology', 'Takayasu arteritis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old woman has 6 months of fatigue, low-grade fever and pain in her left arm when combing her hair. The left radial pulse is weak, BP is 90/60 in the left arm and 130/80 in the right, and there is a bruit over the left subclavian artery. ESR is 70 mm/h. What is the most likely diagnosis?', '["Takayasu arteritis", "Giant cell arteritis", "Polyarteritis nodosa", "Kawasaki disease", "Thoracic outlet syndrome"]', 0, 0, '## Vasculitis by vessel size

| Size | Disease | Clues |
|---|---|---|
| LARGE | TAKAYASU | Young women (often Asian), PULSELESS arm, BP difference, bruits |
| LARGE | Giant cell arteritis | Over 50, headache, jaw claudication, PMR |
| MEDIUM | Polyarteritis nodosa | Hepatitis B, renal aneurysms, mononeuritis, spares lungs |
| MEDIUM | Kawasaki | Child, fever 5 days, coronary aneurysms |
| SMALL | GPA, MPA, EGPA (ANCA), IgA vasculitis | Lungs, kidneys, purpura |

Takayasu: MR/CT angiography of aorta and branches; treat with high-dose steroids, methotrexate or tocilizumab; revascularisation when inactive.

> Key point: a young woman with arm claudication, unequal arm BP and absent pulse has Takayasu arteritis.', '{"1": "Giant cell arteritis affects people over 50 with headache and jaw claudication.\n\n**Would be correct if** a 72-year-old had temporal headache, scalp tenderness and jaw claudication.", "2": "PAN affects medium arteries (kidney, gut, nerves) and spares the aortic arch.\n\n**Would be correct if** she had hepatitis B, testicular pain, mononeuritis and renal microaneurysms.", "3": "Kawasaki disease affects young children with fever, rash and coronary aneurysms.\n\n**Would be correct if** a 3-year-old had 5 days of fever, red lips, rash and peeling fingers.", "4": "Thoracic outlet syndrome does not cause raised ESR or fever.\n\n**Would be correct if** symptoms came only with arm elevation and she had a cervical rib."}'),
  ('MED-0412', 'Medicine', 'Rheumatology', 'Polyarteritis nodosa', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old man with chronic hepatitis B has weight loss, fever, testicular pain, livedo reticularis and a foot drop. BP is 170/100 mmHg and creatinine rising. ANCA is negative. Mesenteric angiography shows multiple microaneurysms in the renal and mesenteric arteries. What is the diagnosis?', '["Granulomatosis with polyangiitis", "Microscopic polyangiitis", "IgA vasculitis", "Cryoglobulinaemic vasculitis", "Polyarteritis nodosa"]', 0, 4, '## Polyarteritis nodosa (PAN)

```flow
Medium-vessel necrotising vasculitis, ANCA NEGATIVE
 -> associated with HEPATITIS B
 -> fever, weight loss, myalgia
 -> MONONEURITIS MULTIPLEX (foot drop), skin (livedo, nodules, ulcers),
    TESTICULAR pain, gut ischaemia, renal infarcts -> HYPERTENSION
 -> SPARES LUNGS and glomeruli
 -> angiography: MICROANEURYSMS ("rosary beads")
 -> HBV-related: antivirals + short steroids +/- plasma exchange
    idiopathic: steroids + cyclophosphamide
```

> Key point: ANCA-negative medium-vessel vasculitis with hepatitis B, mononeuritis and renal microaneurysms = polyarteritis nodosa.', '{"0": "GPA involves the airways and lungs with c-ANCA.\n\n**Would be correct if** he had sinusitis, cavitating lung nodules and PR3-ANCA.", "1": "MPA is small-vessel, MPO-ANCA positive, with glomerulonephritis and lung haemorrhage.\n\n**Would be correct if** he had pulmonary haemorrhage and red cell casts with MPO-ANCA.", "2": "IgA vasculitis gives palpable purpura on the legs, arthritis and IgA nephritis.\n\n**Would be correct if** he had purpura on the buttocks and legs after a throat infection.", "3": "Cryoglobulinaemia is linked to hepatitis C, with purpura and low C4.\n\n**Would be correct if** he had hepatitis C, purpura, arthralgia and low complement."}'),
  ('MED-0413', 'Medicine', 'Rheumatology', 'IgA vasculitis in adults', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man has a palpable purpuric rash on his legs and buttocks, knee and ankle pain and colicky abdominal pain a week after a sore throat. Platelets are normal. Urine shows blood 2+ and protein 1+, creatinine normal. What is the most likely diagnosis?', '["Immune thrombocytopenia", "Meningococcal septicaemia", "IgA vasculitis (Henoch-Schonlein purpura)", "Thrombotic thrombocytopenic purpura", "Scurvy"]', 2, 2, '## IgA vasculitis

```flow
IgA immune complexes in small vessels, often after URTI
 -> PALPABLE PURPURA (legs, buttocks) with NORMAL PLATELETS
 -> ARTHRITIS/ARTHRALGIA (knees, ankles)
 -> ABDOMINAL PAIN, GI bleeding, intussusception (children)
 -> NEPHRITIS (IgA deposits): haematuria, proteinuria
 -> usually self-limiting in children; adults more renal disease
 -> monitor BP and urine; steroids for severe gut/renal disease
```

> Key point: palpable purpura with normal platelets, arthritis, abdominal pain and haematuria = IgA vasculitis.', '{"0": "ITP causes NON-palpable petechiae with LOW platelets.\n\n**Would be correct if** platelets were 8 x10^9/L with petechiae and no other features.", "1": "Meningococcaemia causes a non-blanching rash with fever and shock.\n\n**Would be correct if** he were febrile, hypotensive and rapidly unwell.", "3": "TTP causes low platelets, haemolysis and neurological signs.\n\n**Would be correct if** he had thrombocytopenia, schistocytes and confusion.", "4": "Scurvy causes perifollicular haemorrhages and bleeding gums in poor diets.\n\n**Would be correct if** he had corkscrew hairs, swollen bleeding gums and a diet without fruit or vegetables."}'),
  ('MED-0414', 'Medicine', 'Rheumatology', 'Eosinophilic granulomatosis with polyangiitis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 48-year-old woman with late-onset asthma and nasal polyps now has numbness and weakness of the right foot (foot drop) and of the left hand. Eosinophils are 4.2 x10^9/L and chest X-ray shows migrating patchy infiltrates. MPO-ANCA is positive. What is the diagnosis?', '["Eosinophilic granulomatosis with polyangiitis (Churg-Strauss)", "Allergic bronchopulmonary aspergillosis", "Granulomatosis with polyangiitis", "Hypereosinophilic syndrome from a parasite", "Polyarteritis nodosa"]', 0, 0, '## EGPA (Churg-Strauss)

```flow
Phases: 1. late-onset ASTHMA, rhinitis, NASAL POLYPS
        2. EOSINOPHILIA, eosinophilic pneumonia (migrating infiltrates)
        3. small-vessel VASCULITIS: MONONEURITIS MULTIPLEX, purpura,
           cardiac (myocarditis, main cause of death), kidney (less)
 -> p-ANCA (MPO) in about 40%
 -> treat: steroids; cyclophosphamide/rituximab if organ-threatening;
    MEPOLIZUMAB (anti-IL-5)
```

Leukotriene antagonists may unmask EGPA as steroids are reduced.

> Key point: asthma, eosinophilia and mononeuritis multiplex = EGPA (Churg-Strauss).', '{"1": "ABPA causes asthma, eosinophilia and infiltrates but not mononeuritis or ANCA.\n\n**Would be correct if** she had central bronchiectasis, high total IgE and Aspergillus-specific IgE.", "2": "GPA has c-ANCA, destructive sinus disease and cavitating nodules, without asthma or marked eosinophilia.\n\n**Would be correct if** she had saddle nose, cavitating nodules and PR3-ANCA.", "3": "Parasites cause eosinophilia but not ANCA-positive vasculitis with neuropathy.\n\n**Would be correct if** she had strongyloides larvae in stool with eosinophilia and gut symptoms.", "4": "PAN spares the lungs and is ANCA-negative.\n\n**Would be correct if** she had hepatitis B with renal microaneurysms and no lung disease."}'),
  ('MED-0415', 'Medicine', 'Rheumatology', 'Adult-onset Still disease', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old woman has 4 weeks of daily spiking fevers to 39.5 C in the evening, a salmon-pink rash that appears with the fever, sore throat and arthritis of the wrists and knees. WCC is 22 x10^9/L with neutrophilia, ferritin is 9,500 micrograms/L, and ANA and RF are negative. Cultures and infection screen are negative. What is the most likely diagnosis?', '["Rheumatoid arthritis", "Systemic lupus erythematosus", "Adult-onset Still disease", "Acute rheumatic fever", "Lymphoma"]', 2, 2, '## Adult-onset Still disease (AOSD)

```flow
Young adult
 -> QUOTIDIAN SPIKING FEVER (evening)
 -> evanescent SALMON-PINK rash with fever
 -> arthritis, sore throat, lymphadenopathy, splenomegaly, serositis
 -> NEUTROPHILIA, very HIGH FERRITIN, abnormal LFTs
 -> ANA and RF NEGATIVE
 -> diagnosis of exclusion (infection, lymphoma)
 -> NSAIDs, steroids, IL-1 (anakinra) or IL-6 (tocilizumab) blockers
 -> danger: macrophage activation syndrome
```

> Key point: spiking fevers, salmon rash, arthritis and very high ferritin with negative autoantibodies = adult-onset Still disease.', '{"0": "RA does not cause spiking fevers, rash and ferritin this high.\n\n**Would be correct if** she had symmetrical small-joint synovitis with anti-CCP.", "1": "SLE usually causes LOW white count and positive ANA.\n\n**Would be correct if** she had malar rash, leucopenia, ANA and anti-dsDNA.", "3": "Rheumatic fever follows streptococcal infection with carditis and migratory arthritis, and high ASO.\n\n**Would be correct if** she had carditis and a raised ASO titre after pharyngitis.", "4": "Lymphoma must be excluded, but the rash with fever and ferritin pattern fit Still disease.\n\n**Would be correct if** she had night sweats, weight loss and a lymph node biopsy showing Reed-Sternberg cells."}'),
  ('MED-0416', 'Medicine', 'Rheumatology', 'Statin-associated myopathy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old man started atorvastatin 80 mg after an MI. Two months later clarithromycin was added for a chest infection, and he now has diffuse muscle aches and weakness with dark urine. CK is 18,000 U/L and creatinine has risen. What is the best management?', '["Continue the statin and add coenzyme Q10", "IV dantrolene", "Stop the statin and clarithromycin, give IV fluids and monitor kidney function", "Start prednisolone for polymyositis", "Reassure: CK rises are expected on statins"]', 2, 2, '## Statin muscle effects

| Picture | CK | Action |
|---|---|---|
| Myalgia, normal CK | Normal | Continue or switch/lower dose |
| Myopathy | Under 5x normal | Review dose, interactions; reduce or pause |
| CK over 5 to 10x with symptoms | High | STOP statin |
| RHABDOMYOLYSIS | Over 10x, myoglobinuria, AKI | STOP, IV fluids, monitor K and creatinine |
| Immune-mediated necrotising myopathy | High, persists after stopping | Anti-HMGCR antibodies -> immunosuppression |

CYP3A4 inhibitors (clarithromycin, azoles, diltiazem, grapefruit) raise atorvastatin and simvastatin levels.

> Key point: rhabdomyolysis on a statin plus a CYP3A4 inhibitor needs both drugs stopped and IV fluids to protect the kidneys.', '{"0": "Continuing the statin worsens rhabdomyolysis; CoQ10 has no proven role.\n\n**Would be correct if** he had mild aches with a normal CK and wanted to try supplements (limited evidence).", "1": "Dantrolene treats muscle hypermetabolism from anaesthetic or antipsychotic reactions, not statin toxicity.\n\n**Would be correct if** he developed malignant hyperthermia during general anaesthesia with rigidity and rising temperature.", "3": "The timing with a drug interaction points to toxic myopathy, not polymyositis.\n\n**Would be correct if** CK stayed high months after stopping the statin with anti-HMGCR antibodies, or he had polymyositis on biopsy.", "4": "A CK of 18,000 with AKI is dangerous rhabdomyolysis.\n\n**Would be correct if** he had a small isolated CK rise (under 3x normal) without symptoms after exercise."}'),
  ('MED-0417', 'Medicine', 'Rheumatology', 'Avascular necrosis of the femoral head', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old man treated with high-dose prednisolone for 3 months for severe asthma now has groin pain on walking and reduced internal rotation of the right hip. Plain X-ray is normal. What is the most sensitive investigation?', '["Repeat plain X-ray in 6 months", "Ultrasound of the hip", "Serum calcium and ALP", "MRI of both hips", "Bone densitometry (DEXA)"]', 3, 3, '## Avascular (osteo)necrosis

```flow
Causes: STEROIDS, ALCOHOL, SICKLE CELL, SLE, Gaucher, radiation,
 decompression (divers), femoral neck fracture/hip dislocation
 -> groin pain, limp, reduced internal rotation
 -> X-ray NORMAL early -> MRI (most sensitive, check both hips)
 -> later: crescent sign, collapse
 -> early: core decompression, protected weight-bearing, bisphosphonates
 -> collapse: total hip replacement
```

> Key point: suspected avascular necrosis with a normal X-ray needs MRI, which detects early disease (often bilateral).', '{"0": "Waiting allows collapse of the femoral head when early treatment could help.\n\n**Would be correct if** he had established AVN already confirmed on MRI and was being followed after core decompression.", "1": "Ultrasound shows effusions but not early bone necrosis.\n\n**Would be correct if** a child had an irritable hip and an effusion needed aspiration.", "2": "Calcium and ALP are normal in AVN.\n\n**Would be correct if** an older patient had suspected Paget disease or osteomalacia.", "4": "DEXA measures bone density, not necrosis.\n\n**Would be correct if** the concern were steroid-induced osteoporosis."}'),
  ('MED-0418', 'Medicine', 'Rheumatology', 'Carpal tunnel syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 48-year-old woman has 6 months of tingling in the thumb, index and middle fingers, waking her at night; shaking her hand helps. Phalen test is positive and there is mild thenar wasting. Nerve conduction confirms severe median nerve compression at the wrist. What is the best treatment?', '["Night splint alone indefinitely", "Ulnar nerve transposition", "Cervical spine fusion", "Surgical carpal tunnel release", "Oral gabapentin as definitive treatment"]', 3, 3, '## Carpal tunnel syndrome

```flow
Median nerve compression under the flexor retinaculum
 -> risk: pregnancy, hypothyroidism, diabetes, RA, acromegaly,
    obesity, amyloidosis (dialysis), repetitive use
 -> night paraesthesia (thumb, index, middle, radial half ring finger),
    PHALEN / TINEL positive, THENAR WASTING (APB) late
 -> mild: wrist SPLINT at night, steroid injection
 -> SEVERE / WASTING / failed conservative: SURGICAL RELEASE
```

Check TSH, glucose and look for underlying causes.

> Key point: carpal tunnel syndrome with thenar wasting or severe nerve conduction changes needs surgical decompression.', '{"0": "Splints help mild disease, not established wasting.\n\n**Would be correct if** she were pregnant with mild symptoms likely to settle after delivery.", "1": "Ulnar transposition treats cubital tunnel syndrome (little and ring fingers).\n\n**Would be correct if** she had numbness of the little finger and weak interossei from elbow compression.", "2": "Nerve conduction localises the lesion to the wrist, not the neck.\n\n**Would be correct if** she had cervical myelopathy with upper motor neurone signs in the legs.", "4": "Drugs do not relieve mechanical compression.\n\n**Would be correct if** she had diabetic neuropathic pain without compression."}'),
  ('MED-0419', 'Medicine', 'Rheumatology', 'Adhesive capsulitis (frozen shoulder)', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 52-year-old woman with type 2 diabetes has 3 months of shoulder pain followed by increasing stiffness. Both active and passive movements are reduced in all directions, especially external rotation. Shoulder X-ray is normal. What is the most likely diagnosis?', '["Rotator cuff tear", "Subacromial impingement", "Glenohumeral osteoarthritis", "Adhesive capsulitis", "Acromioclavicular joint arthritis"]', 3, 3, '## Painful shoulder

| Condition | Key finding |
|---|---|
| ADHESIVE CAPSULITIS | ACTIVE and PASSIVE loss, especially EXTERNAL ROTATION; diabetes; normal X-ray |
| Rotator cuff tear | Weak ACTIVE movement, PASSIVE normal; drop arm sign |
| Subacromial impingement | Painful arc 60 to 120 degrees |
| Glenohumeral OA | Older, crepitus, X-ray changes |
| AC joint | Pain at top of shoulder, arc 170 to 180 degrees, scarf test |

Frozen shoulder phases: freezing (painful), frozen (stiff), thawing; 1 to 3 years. Treat: analgesia, physio, steroid injection, hydrodilatation.

> Key point: equal loss of active and passive shoulder movement, especially external rotation, with a normal X-ray = frozen shoulder.', '{"0": "A cuff tear weakens ACTIVE movement while passive range is preserved.\n\n**Would be correct if** she could not lift her arm actively but it could be moved passively.", "1": "Impingement gives a painful mid arc with preserved passive range.\n\n**Would be correct if** she had pain between 60 and 120 degrees of abduction only.", "2": "OA would show joint space loss and osteophytes on X-ray.\n\n**Would be correct if** an older patient had crepitus and X-ray joint narrowing.", "4": "AC joint pain is localised to the top of the shoulder at full elevation.\n\n**Would be correct if** she had pain over the AC joint and on cross-body adduction."}'),
  ('MED-0420', 'Medicine', 'Rheumatology', 'Hand osteoarthritis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 64-year-old woman has painful bony swellings of the distal and proximal interphalangeal joints and the base of the thumb, with morning stiffness under 20 minutes. CRP is normal and rheumatoid factor and anti-CCP are negative. What is the most likely diagnosis?', '["Nodal osteoarthritis (Heberden and Bouchard nodes)", "Rheumatoid arthritis", "Psoriatic arthritis", "Gout", "Haemochromatosis arthropathy"]', 0, 0, '## Hand arthritis patterns

| Disease | Joints | Clues |
|---|---|---|
| NODAL OA | DIP (HEBERDEN), PIP (BOUCHARD), 1st CMC (thumb base) | Bony hard swellings, short stiffness, normal CRP |
| Rheumatoid | MCP, PIP, wrists; SPARES DIP | Soft synovitis, long stiffness, anti-CCP |
| Psoriatic | DIP, dactylitis | Nail pitting, psoriasis |
| Haemochromatosis | 2nd and 3rd MCP (hook osteophytes) | Diabetes, high ferritin |
| Gout | 1st MTP, asymmetric | Tophi, urate crystals |

OA treatment: exercise, topical NSAIDs, paracetamol, thumb splint.

> Key point: hard DIP and PIP swellings with thumb base pain, short stiffness and normal CRP are nodal osteoarthritis.', '{"1": "RA spares the DIP joints and causes soft synovitis with longer stiffness.\n\n**Would be correct if** she had MCP swelling, morning stiffness over an hour and positive anti-CCP.", "2": "Psoriatic arthritis affects DIP joints but with nail changes, dactylitis or skin psoriasis.\n\n**Would be correct if** she had nail pitting, onycholysis and sausage digits.", "3": "Gout is episodic and acutely inflammatory.\n\n**Would be correct if** she had sudden hot swelling of a finger joint with urate crystals.", "4": "Haemochromatosis affects the 2nd and 3rd MCP joints.\n\n**Would be correct if** she had MCP hook osteophytes, diabetes and transferrin saturation over 50%."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0401' AND 'MED-0420';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 420) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 420);

-- Replace three round-two questions that repeated round-one topics (Alzheimer treatment, osteoporosis, osteomalacia). Answer keys are unchanged.

UPDATE questions SET topic='Frontotemporal dementia', stem='A 56-year-old man has 18 months of personality change: he has become rude to strangers, overeats sweets, spends money recklessly and shows no concern for his family. Memory and orientation are relatively preserved. MRI shows atrophy of the frontal and anterior temporal lobes. What is the most likely diagnosis?', options='["Alzheimer disease", "Behavioural variant frontotemporal dementia", "Vascular dementia", "Dementia with Lewy bodies", "Normal pressure hydrocephalus"]', why='## Dementia types

| Type | Early features | Imaging |
|---|---|---|
| FRONTOTEMPORAL (often under 65) | DISINHIBITION, apathy, loss of empathy, HYPERORALITY (sweets), compulsions; memory relatively spared | FRONTAL + anterior TEMPORAL atrophy |
| Alzheimer | Episodic MEMORY loss first | Hippocampal atrophy |
| Vascular | Stepwise decline, focal signs | Infarcts, white matter disease |
| Lewy body | Fluctuation, visual hallucinations, parkinsonism | Reduced DaT uptake |
| NPH | Gait, incontinence, cognition | Large ventricles |

FTD: tau or TDP-43 pathology (Pick bodies); often familial (C9orf72, MAPT, GRN); may overlap with motor neurone disease. AChE inhibitors do not help and may worsen behaviour; SSRIs may help.

> Key point: early personality change, disinhibition and hyperorality with spared memory in a person under 65 = frontotemporal dementia.', wrong='{"0": "Alzheimer disease starts with memory loss, not behaviour change, in most people.\n\n**Would be correct if** his main problem were forgetting recent events with hippocampal atrophy.", "2": "Vascular dementia progresses stepwise with vascular risk factors and focal signs.\n\n**Would be correct if** he had sudden step-like declines after small strokes with white matter disease on MRI.", "3": "Lewy body dementia has fluctuations, visual hallucinations and parkinsonism.\n\n**Would be correct if** he saw small animals, had REM sleep behaviour disorder and rigidity.", "4": "NPH causes gait apraxia and urinary incontinence with enlarged ventricles.\n\n**Would be correct if** he had a magnetic gait, incontinence and ventriculomegaly."}', updated_at=unixepoch()*1000 WHERE id='MED-0356' AND answer_key=1;
UPDATE questions SET topic='Toxic multinodular goitre', stem='A 72-year-old woman has weight loss, palpitations and new atrial fibrillation. She has a long-standing nodular goitre. TSH is suppressed, free T4 mildly raised and TRAb negative. Technetium scan shows several hot nodules with suppressed uptake in the rest of the gland. After starting a beta-blocker, what is the best definitive treatment?', options='["Lifelong carbimazole as the preferred option", "Prednisolone", "Levothyroxine", "Observation only", "Radioactive iodine"]', why='## Causes of hyperthyroidism on uptake scan

| Cause | Scan |
|---|---|
| GRAVES | Diffuse HIGH uptake, TRAb positive |
| TOXIC MULTINODULAR GOITRE | PATCHY: several hot nodules |
| Toxic adenoma | Single hot nodule, rest suppressed |
| Thyroiditis (de Quervain, postpartum, amiodarone type 2) | LOW uptake |
| Exogenous thyroxine | Low uptake, low thyroglobulin |

```flow
Toxic nodular disease rarely remits on drugs
 -> beta-blocker for symptoms
 -> RADIOIODINE (first choice) or surgery (large goitre, compression)
 -> carbimazole to control before treatment, or lifelong if neither suits
 -> AF: anticoagulate by CHA2DS2-VASc
```

> Key point: toxic multinodular goitre does not remit on antithyroid drugs; radioiodine is the usual definitive treatment.', wrong='{"0": "Nodular toxic disease does not remit, so lifelong drugs are a fallback, not the first choice.\n\n**Would be correct if** she declined radioiodine and was unfit for surgery.", "1": "Steroids treat destructive thyroiditis, which shows LOW uptake.\n\n**Would be correct if** she had amiodarone type 2 thyroiditis or severe subacute thyroiditis.", "2": "Levothyroxine would worsen thyrotoxicosis.\n\n**Would be correct if** she became hypothyroid after radioiodine.", "3": "Untreated thyrotoxicosis with AF risks heart failure, stroke and bone loss.\n\n**Would be correct if** she had subclinical hyperthyroidism with TSH 0.2 and no symptoms or AF."}', updated_at=unixepoch()*1000 WHERE id='MED-0336' AND answer_key=4;
UPDATE questions SET topic='Insulinoma', stem='A 45-year-old woman has episodes of sweating, confusion and odd behaviour before breakfast and after exercise, relieved by eating. She has gained weight. During a supervised 72-hour fast, glucose falls to 2.1 mmol/L with symptoms; at that time insulin and C-peptide are both raised and the sulfonylurea screen is negative. What is the most likely diagnosis?', options='["Surreptitious insulin injection", "Insulinoma", "Sulfonylurea misuse", "Addison disease", "Reactive post-prandial hypoglycaemia"]', why='## Hypoglycaemia in a non-diabetic: insulin and C-peptide

| Cause | Insulin | C-PEPTIDE | Sulfonylurea screen |
|---|---|---|---|
| INSULINOMA | HIGH | HIGH | Negative |
| Injected insulin | HIGH | LOW (exogenous insulin has no C-peptide) | Negative |
| Sulfonylurea | HIGH | HIGH | POSITIVE |
| IGF-2 tumour, adrenal failure, liver failure | LOW | LOW | Negative |

Whipple triad: symptoms of hypoglycaemia + low glucose + relief with glucose.

```flow
Insulinoma: pancreatic beta-cell tumour, usually small and benign
 -> 72 h fast -> localise (CT/MRI, endoscopic ultrasound, GLP-1 receptor PET)
 -> surgical enucleation; diazoxide or somatostatin analogue if inoperable
 -> 10% part of MEN1
```

> Key point: fasting hypoglycaemia with high insulin, high C-peptide and a negative sulfonylurea screen = insulinoma.', wrong='{"0": "Injected insulin suppresses the body''s own C-peptide, which here is high.\n\n**Would be correct if** insulin were high and C-peptide low in a healthcare worker with access to insulin.", "2": "Sulfonylureas raise both insulin and C-peptide, but the drug screen is negative.\n\n**Would be correct if** the sulfonylurea screen were positive.", "3": "Addison disease causes hypoglycaemia with LOW insulin.\n\n**Would be correct if** she had pigmentation, hyponatraemia and hyperkalaemia with low insulin during hypoglycaemia.", "4": "Reactive hypoglycaemia occurs 2 to 4 hours after meals, not when fasting.\n\n**Would be correct if** her symptoms came only after meals, for example after gastric bypass surgery."}', updated_at=unixepoch()*1000 WHERE id='MED-0337' AND answer_key=1;
