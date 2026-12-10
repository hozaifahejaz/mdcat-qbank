-- PGET Paper II and FCPS Part 1: Medicine, Rheumatology, 20 questions (MED-0161 to MED-0180).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0161', 'Medicine', 'Rheumatology', 'Acute gout', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old man wakes with an exquisitely painful, red, swollen first metatarsophalangeal joint. He drinks beer most evenings and takes bendroflumethiazide. Joint aspiration shows needle-shaped, negatively birefringent crystals and no organisms. eGFR is normal and he has no peptic ulcer history. What is the best treatment now?', '["Start allopurinol 300 mg alone today", "An NSAID such as naproxen (with a PPI) or colchicine", "IV flucloxacillin", "Probenecid", "Paracetamol alone and rest"]', 1, 1, '## Gout: treat the attack, then lower urate

```flow
Monosodium urate crystals (NEEDLE-shaped, NEGATIVELY birefringent)
   triggers: alcohol (beer), purine-rich food, THIAZIDE/loop diuretics,
   low-dose aspirin, dehydration, surgery, ciclosporin
ACUTE ATTACK
   => NSAID (+ PPI) or low-dose COLCHICINE (500 micrograms 2 to 4 times daily)
   => steroids (oral or intra-articular) if these are unsuitable
   => rest, ice; continue urate-lowering therapy if already on it
URATE-LOWERING THERAPY (ULT): recurrent attacks, tophi, erosions, CKD, stones
   => ALLOPURINOL (start low, titrate), target urate under 360
      (under 300 if tophi); FEBUXOSTAT second-line
   => cover with colchicine for up to 6 months (flares on starting)
   => switch thiazide to losartan if possible
```

| Crystal | Shape | Birefringence |
|---|---|---|
| Urate (gout) | Needle | NEGATIVE |
| Calcium pyrophosphate | Rhomboid | Weakly POSITIVE |

> Key point: acute gout is treated with an NSAID or colchicine; urate-lowering therapy such as allopurinol is for long-term prevention.', '{"0": "Starting ULT alone during an attack does not relieve pain and can prolong the flare; it is a long-term preventive, started with anti-inflammatory cover.\n\n**Would be correct if** he had recurrent attacks or tophi and the question asked about long-term prevention (allopurinol with colchicine cover).", "2": "Crystals with no organisms point to gout; antibiotics are not needed.\n\n**Would be correct if** the aspirate showed Gram-positive cocci or turbid fluid with very high neutrophils (septic arthritis).", "3": "Uricosurics are second-line ULT and not used for an acute attack.\n\n**Would be correct if** a patient intolerant of allopurinol and febuxostat, with normal kidney function and no stones, needed urate lowering.", "4": "Paracetamol alone is usually inadequate for the severe inflammation of acute gout.\n\n**Would be correct if** he had mild osteoarthritis pain."}'),
  ('MED-0162', 'Medicine', 'Rheumatology', 'Septic arthritis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old woman with rheumatoid arthritis on methotrexate has a hot, swollen, very painful right knee for 24 hours. She cannot bear weight. Temperature is 38.5 °C, CRP 210 mg/L. What is the most important next step?', '["Start IV antibiotics and aspirate the joint only if there is no improvement after a week", "Intra-articular steroid injection for an RA flare", "Increase methotrexate", "MRI knee before any other action", "Aspirate the joint for Gram stain, culture and crystals, then start IV antibiotics empirically"]', 0, 4, '## Hot swollen joint: septic until proven otherwise

```flow
Single hot, swollen joint + fever
   -> ASPIRATE BEFORE ANTIBIOTICS (do not delay antibiotics for results):
      Gram stain, culture, WCC (often over 50,000), crystals
   -> blood cultures
   => empirical IV FLUCLOXACILLIN (S. aureus commonest)
      (+ vancomycin if MRSA risk; ceftriaxone if gonococcal risk
       in young sexually active)
   => JOINT WASHOUT (repeated aspiration, arthroscopic or open)
   => 2 weeks IV + 4 weeks oral (total about 6 weeks)
   Risks: RA, prosthetic joint, diabetes, immunosuppression,
          IV drug use, elderly
```

A raised CRP and fever in an immunosuppressed RA patient must not be dismissed as a flare; crystals and infection can coexist.

> Key point: in a hot swollen joint, aspirate for Gram stain and culture before starting IV antibiotics; septic arthritis destroys cartilage within days.', '{"0": "Without an aspirate the organism and sensitivities are unknown, and pus left in the joint destroys cartilage.\n\n**Would be correct if** aspiration were technically impossible (e.g. a hip without image guidance available) in a septic patient, when antibiotics start and imaging-guided aspiration follows urgently.", "1": "Injecting steroid into a possibly infected joint is dangerous.\n\n**Would be correct if** infection had been excluded by a sterile aspirate and she had a single-joint RA flare.", "2": "Increasing immunosuppression may worsen infection; methotrexate is often withheld during serious infection.\n\n**Would be correct if** she had active polyarticular RA without infection and was on a low dose.", "3": "Imaging delays the essential diagnostic aspiration.\n\n**Would be correct if** osteomyelitis or a deep collection were suspected after initial treatment, or the joint could not be aspirated."}'),
  ('MED-0163', 'Medicine', 'Rheumatology', 'Pseudogout (CPPD)', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'An 80-year-old woman develops an acutely swollen, warm left knee 3 days after a hip fracture repair. Aspiration shows rhomboid-shaped, weakly positively birefringent crystals and no organisms. X-ray shows linear calcification of the menisci. Which blood test should be checked because of an association with this condition in younger patients?', '["Anti-CCP antibodies", "HLA-B27", "Serum calcium, magnesium, phosphate, ferritin and TSH (metabolic causes)", "Serum urate", "ANCA"]', 2, 2, '## Calcium pyrophosphate deposition (CPPD)

```flow
CPP crystals: RHOMBOID, WEAKLY POSITIVELY birefringent
   -> X-ray: CHONDROCALCINOSIS (menisci, triangular fibrocartilage of wrist)
   -> acute CPP arthritis ("pseudogout"): knee, wrist; elderly;
      triggered by surgery, illness
   => NSAIDs, colchicine, joint aspiration +/- intra-articular steroid
   No urate-lowering equivalent
   Metabolic associations (screen, especially if under 60):
      HAEMOCHROMATOSIS (ferritin), HYPERPARATHYROIDISM (calcium),
      HYPOMAGNESAEMIA, HYPOPHOSPHATASIA, hypothyroidism (TSH)
```

> Key point: CPPD (rhomboid, weakly positive crystals, chondrocalcinosis) is associated with haemochromatosis, hyperparathyroidism and hypomagnesaemia, which should be checked.', '{"0": "Anti-CCP is specific for rheumatoid arthritis.\n\n**Would be correct if** she had symmetrical small joint polyarthritis of the hands with morning stiffness.", "1": "HLA-B27 relates to spondyloarthritis.\n\n**Would be correct if** a young man had inflammatory back pain and sacroiliitis.", "3": "Urate is relevant to gout (needle-shaped, negatively birefringent crystals).\n\n**Would be correct if** the aspirate had shown needle-shaped negatively birefringent crystals.", "4": "ANCA tests for small-vessel vasculitis.\n\n**Would be correct if** she had sinusitis, haemoptysis and glomerulonephritis."}'),
  ('MED-0164', 'Medicine', 'Rheumatology', 'Rheumatoid arthritis first-line DMARD', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 42-year-old woman has 4 months of symmetrical pain and swelling of her MCP and PIP joints with 90 minutes of morning stiffness. Rheumatoid factor and anti-CCP are positive, CRP raised, and hand X-rays show periarticular osteopenia. She is not planning pregnancy and uses contraception. Liver and kidney function are normal. What is the first-line disease-modifying treatment?', '["NSAIDs alone", "Long-term prednisolone alone", "Adalimumab as first-line", "Methotrexate with weekly folic acid (plus short-term bridging steroid)", "Hydroxychloroquine alone for severe erosive disease"]', 3, 3, '## Rheumatoid arthritis: treat early, treat to target

```flow
Inflammatory symmetrical small-joint polyarthritis
   + RF / ANTI-CCP (more specific, predicts erosions)
   -> refer urgently: "window of opportunity"
   => conventional DMARD within 3 months:
      METHOTREXATE (weekly!) + FOLIC ACID (on a different day)
      or leflunomide/sulfasalazine; hydroxychloroquine for mild disease
   => short-term BRIDGING steroid while DMARD takes effect
   => measure DAS28 monthly; TARGET remission/low activity
   => inadequate after 2 csDMARDs -> BIOLOGIC (anti-TNF, abatacept,
      tocilizumab, rituximab) or JAK inhibitor
```

| Methotrexate | |
|---|---|
| Toxicity | Marrow suppression, hepatotoxicity, pneumonitis, mouth ulcers |
| Monitoring | FBC, LFT, U&E every 2 weeks then 3-monthly |
| Pregnancy | Teratogenic: stop 3 months before conception (both partners advised) |
| Interaction | TRIMETHOPRIM/co-trimoxazole -> marrow toxicity |

> Key point: methotrexate (weekly, with folic acid) is the first-line DMARD for active rheumatoid arthritis, with a short steroid bridge.', '{"0": "NSAIDs relieve symptoms but do not prevent erosions.\n\n**Would be correct if** used as symptomatic add-on while a DMARD is started, or for osteoarthritis pain.", "1": "Long-term steroids cause serious side-effects and are not a substitute for DMARDs.\n\n**Would be correct if** used as SHORT-term bridging therapy while methotrexate takes effect, or for a flare.", "2": "Biologics are used after failure of conventional DMARDs (cost and infection risk).\n\n**Would be correct if** she had persistently active disease after 2 conventional DMARDs including methotrexate.", "4": "Hydroxychloroquine is too weak alone for active seropositive erosive disease.\n\n**Would be correct if** she had mild, non-erosive disease, or in pregnancy, where it is safe."}'),
  ('MED-0165', 'Medicine', 'Rheumatology', 'Methotrexate toxicity interaction', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old man on weekly methotrexate for rheumatoid arthritis is given co-trimoxazole by a GP for a urinary tract infection. A week later he has mouth ulcers, fever and bruising. White count is 0.8 x 10^9/L and platelets 22 x 10^9/L. What is the antidote?', '["Folic acid 5 mg weekly", "Vitamin B12 injection", "Protamine sulfate", "Folinic acid (calcium folinate), with methotrexate stopped", "N-acetylcysteine"]', 3, 3, '## Methotrexate toxicity

```flow
Methotrexate inhibits DIHYDROFOLATE REDUCTASE
   + co-trimoxazole/trimethoprim (also antifolate) and reduced renal
     excretion (NSAIDs, CKD) or accidental DAILY dosing
   -> PANCYTOPENIA, mucositis, hepatitis, renal injury
   => STOP methotrexate
   => FOLINIC ACID (leucovorin): already-reduced folate that BYPASSES
      dihydrofolate reductase -> rescues normal cells
   => G-CSF, supportive care, treat infection (neutropenic sepsis protocol)
   => high-dose toxicity with renal failure: glucarpidase
```

Folic acid (not reduced) needs dihydrofolate reductase and so cannot rescue a blocked enzyme. Routine weekly folic acid is a different thing: it reduces side-effects at standard doses.

> Key point: methotrexate toxicity is treated with folinic acid, which bypasses the blocked dihydrofolate reductase; never combine methotrexate with trimethoprim.', '{"0": "Folic acid must be reduced by dihydrofolate reductase, which methotrexate blocks.\n\n**Would be correct if** the question were about ROUTINE prevention of side-effects in a patient on standard-dose weekly methotrexate.", "1": "B12 does not reverse antifolate toxicity.\n\n**Would be correct if** he had pernicious anaemia with neurological signs.", "2": "Protamine reverses heparin.\n\n**Would be correct if** he were bleeding on unfractionated heparin.", "4": "N-acetylcysteine is the antidote for paracetamol overdose.\n\n**Would be correct if** he had taken a paracetamol overdose above the treatment line."}'),
  ('MED-0166', 'Medicine', 'Rheumatology', 'Ankylosing spondylitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old man has 8 months of low back pain and stiffness that is worse in the morning, improves with exercise and wakes him in the second half of the night. Lumbar flexion is reduced (Schober test) and he had an episode of a painful red eye last year. MRI shows bilateral sacroiliitis. What is the first-line treatment?', '["Methotrexate", "Long-term oral prednisolone", "Bed rest", "Spinal fusion surgery", "Regular NSAIDs plus physiotherapy and exercise"]', 0, 4, '## Axial spondyloarthritis

```flow
Young (under 40), INFLAMMATORY back pain over 3 months:
   morning stiffness over 30 min, BETTER WITH EXERCISE, worse with rest,
   night pain (second half), alternating buttock pain
   + HLA-B27 (90%); extra-articular: ANTERIOR UVEITIS, enthesitis
     (Achilles), aortic regurgitation, apical lung fibrosis, IBD, psoriasis
   -> MRI (early: bone marrow oedema) / X-ray (late: bamboo spine)
   => NSAIDs (full dose, 2 to 4 weeks each) + EXERCISE/physiotherapy
   => inadequate response to 2 NSAIDs -> anti-TNF (adalimumab)
      or anti-IL-17 (secukinumab), JAK inhibitor
   => conventional DMARDs (methotrexate) do NOT help AXIAL disease
```

> Key point: ankylosing spondylitis is treated first with NSAIDs and exercise; anti-TNF or anti-IL-17 follows if NSAIDs fail; methotrexate does not help the spine.', '{"0": "Methotrexate and sulfasalazine do not work for axial disease.\n\n**Would be correct if** he had peripheral arthritis, for example psoriatic arthritis with swollen small joints, where methotrexate helps.", "1": "Systemic steroids have little role in axial spondyloarthritis.\n\n**Would be correct if** he had acute anterior uveitis, treated with topical steroid drops.", "2": "Rest worsens inflammatory back pain; exercise improves it.\n\n**Would be correct if** this were an acute mechanical muscle strain for a day or two, though even then staying active is advised.", "3": "Surgery is for severe fixed deformity or spinal fracture, not early disease.\n\n**Would be correct if** he had severe fixed kyphosis limiting forward vision decades later."}'),
  ('MED-0167', 'Medicine', 'Rheumatology', 'Reactive arthritis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old man develops a swollen right knee and left ankle, painful red eyes and dysuria, 3 weeks after an episode of urethritis. He also has heel pain and scaly lesions on his soles. Joint aspirate is sterile with no crystals. What is the most likely diagnosis?', '["Gonococcal septic arthritis", "Gout", "Rheumatoid arthritis", "Reactive arthritis", "Psoriatic arthritis"]', 3, 3, '## Reactive arthritis

```flow
Infection 1 to 4 weeks earlier:
   urogenital (CHLAMYDIA) or enteric (Salmonella, Shigella,
   Campylobacter, Yersinia)
   -> STERILE asymmetrical oligoarthritis of LOWER limbs,
      ENTHESITIS (Achilles, plantar fascia), dactylitis
   -> CONJUNCTIVITIS/uveitis, URETHRITIS ("can''t see, can''t pee,
      can''t climb a tree")
   -> keratoderma blennorrhagicum (soles), circinate balanitis
   -> HLA-B27 positive in many
   => NSAIDs, intra-articular steroid
   => treat chlamydia (doxycycline) in patient and partner
   => most resolve in 6 to 12 months; chronic: sulfasalazine/methotrexate
```

> Key point: sterile lower-limb oligoarthritis with conjunctivitis and urethritis weeks after chlamydia or gastroenteritis is reactive arthritis.', '{"0": "Gonococcal arthritis is infective: the aspirate (or blood/urethral culture) usually shows the organism, and there is tenosynovitis and pustular skin lesions.\n\n**Would be correct if** a sexually active young woman had migratory polyarthralgia, tenosynovitis of the wrist and pustules, with Gram-negative diplococci.", "1": "No crystals were seen, and gout rarely presents with eye and urethral symptoms.\n\n**Would be correct if** an older man had an acute first MTP joint with needle-shaped crystals.", "2": "RA is a symmetrical small-joint polyarthritis, not asymmetrical lower-limb oligoarthritis after infection.\n\n**Would be correct if** she had symmetrical MCP and PIP synovitis with anti-CCP antibodies.", "4": "Psoriatic arthritis can look similar, but the post-infective timing with conjunctivitis and urethritis favours reactive arthritis.\n\n**Would be correct if** he had established plaque psoriasis, nail pitting and distal interphalangeal arthritis."}'),
  ('MED-0168', 'Medicine', 'Rheumatology', 'Psoriatic arthritis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman with plaque psoriasis for 15 years has pain and swelling in the DIP joints of several fingers, nail pitting and onycholysis, and one ''sausage'' finger. Rheumatoid factor is negative. X-ray shows ''pencil-in-cup'' erosion. Which statement is correct?', '["She has rheumatoid arthritis and needs anti-CCP-based diagnosis", "Oral steroids are the preferred long-term treatment", "Hydroxychloroquine is first-line", "Methotrexate treats both skin and joints; biologics (anti-TNF, anti-IL-17, anti-IL-23) are used if it fails", "This is osteoarthritis with Heberden nodes; give paracetamol only"]', 3, 3, '## Psoriatic arthritis

| Pattern | |
|---|---|
| DIP joint disease | With NAIL changes (pitting, onycholysis) |
| Asymmetrical oligoarthritis | Commonest |
| Symmetrical polyarthritis | RA-like but RF negative |
| Spondylitis | Axial |
| ARTHRITIS MUTILANS | Telescoping fingers |

```flow
Features: DACTYLITIS (sausage digit), ENTHESITIS, nail disease
X-ray: "PENCIL-IN-CUP", periostitis, erosions with new bone
   => NSAIDs, intra-articular steroids
   => METHOTREXATE (also helps skin), leflunomide, sulfasalazine
   => biologics: anti-TNF, anti-IL-17 (secukinumab), anti-IL-23,
      JAK inhibitors, apremilast
   => avoid systemic steroids: withdrawal FLARES psoriasis (pustular)
   => hydroxychloroquine may WORSEN psoriasis
```

> Key point: psoriatic arthritis (DIP disease, dactylitis, nail changes, pencil-in-cup) is treated with methotrexate, then biologics.', '{"0": "RF-negative DIP disease with nail changes, dactylitis and psoriasis is psoriatic arthritis.\n\n**Would be correct if** she had symmetrical MCP and PIP synovitis sparing the DIPs, with positive anti-CCP.", "1": "Long-term steroids have many harms and their withdrawal can trigger pustular psoriasis.\n\n**Would be correct if** used as a short bridge for polymyalgia-like symptoms in another condition, or for giant cell arteritis.", "2": "Hydroxychloroquine is weak and may worsen psoriasis.\n\n**Would be correct if** she had mild SLE arthritis or mild RA.", "4": "Heberden nodes are bony, not swollen and inflamed with dactylitis and nail disease.\n\n**Would be correct if** an older woman had hard bony DIP swellings, morning stiffness under 30 minutes and osteophytes on X-ray."}'),
  ('MED-0169', 'Medicine', 'Rheumatology', 'Systemic lupus erythematosus', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old woman has 3 months of arthralgia, a photosensitive malar rash sparing the nasolabial folds, mouth ulcers and pleuritic chest pain. ANA is positive at 1:640. Which antibody is most specific for SLE and correlates with renal disease activity?', '["Anti-histone", "Anti-centromere", "Anti-double-stranded DNA", "Anti-Jo-1", "Anti-Ro"]', 2, 2, '## Autoantibodies

| Antibody | Disease |
|---|---|
| ANA | SLE (sensitive, 95%+; not specific) |
| ANTI-dsDNA | SLE: specific; levels track activity and NEPHRITIS |
| Anti-Sm | SLE: most specific, not related to activity |
| Anti-HISTONE | DRUG-INDUCED lupus (hydralazine, procainamide, isoniazid) |
| Anti-Ro / La | Sjogren; neonatal lupus, CONGENITAL HEART BLOCK |
| Anti-centromere | Limited cutaneous systemic sclerosis (CREST) |
| Anti-Scl-70 | Diffuse systemic sclerosis |
| Anti-Jo-1 | Antisynthetase syndrome (myositis + ILD) |
| Antiphospholipid | APS: clots, miscarriage |

Activity markers in SLE: rising anti-dsDNA, FALLING C3 and C4, high ESR with normal CRP (CRP rises with infection or serositis).

> Key point: anti-dsDNA is specific for SLE and tracks disease activity, especially lupus nephritis, along with low complement.', '{"0": "Anti-histone marks drug-induced lupus, which rarely affects the kidneys.\n\n**Would be correct if** she had developed lupus features while taking hydralazine or procainamide.", "1": "Anti-centromere marks limited cutaneous systemic sclerosis.\n\n**Would be correct if** she had Raynaud''s, calcinosis, sclerodactyly and telangiectasia.", "3": "Anti-Jo-1 marks antisynthetase syndrome.\n\n**Would be correct if** she had proximal myopathy, interstitial lung disease and mechanic''s hands.", "4": "Anti-Ro is found in Sjogren syndrome and some SLE, and matters for pregnancy, but it is not specific or linked to nephritis.\n\n**Would be correct if** the question asked about the risk of congenital heart block in her future baby."}'),
  ('MED-0170', 'Medicine', 'Rheumatology', 'Antiphospholipid syndrome in pregnancy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman has had three consecutive miscarriages before 10 weeks. Lupus anticoagulant and anticardiolipin antibodies are positive on two occasions 12 weeks apart. She has no history of thrombosis and is now 6 weeks pregnant. What is the recommended treatment?', '["Warfarin", "Low-dose aspirin plus prophylactic low-molecular-weight heparin", "No treatment", "Prednisolone alone", "Rivaroxaban"]', 1, 1, '## Antiphospholipid syndrome

```flow
Clinical: arterial or venous THROMBOSIS, or PREGNANCY morbidity
   (3+ early miscarriages, fetal death after 10 weeks, preterm birth
    from pre-eclampsia/placental insufficiency)
 + Lab (2 occasions 12 weeks apart): lupus anticoagulant,
   anticardiolipin, anti-beta-2-glycoprotein I
   Paradox: LUPUS ANTICOAGULANT PROLONGS APTT in vitro but causes clots
   => OBSTETRIC APS: LOW-DOSE ASPIRIN (from conception)
      + PROPHYLACTIC LMWH (from positive pregnancy test), until 6 weeks postpartum
   => THROMBOTIC APS: lifelong WARFARIN (INR 2 to 3)
      DOACs inferior (especially triple-positive, arterial)
      in pregnancy: switch warfarin to TREATMENT-dose LMWH before 6 weeks
```

Warfarin is teratogenic (6 to 12 weeks: nasal hypoplasia, stippled epiphyses).

> Key point: obstetric antiphospholipid syndrome is treated in pregnancy with low-dose aspirin plus prophylactic LMWH.', '{"0": "Warfarin is teratogenic in early pregnancy.\n\n**Would be correct if** she had thrombotic APS and was NOT pregnant, needing long-term anticoagulation.", "2": "Without treatment, live birth rates are low in obstetric APS.\n\n**Would be correct if** she had antiphospholipid antibodies found incidentally once, without any clinical event, and was not pregnant.", "3": "Steroids do not improve pregnancy outcomes in APS and increase complications.\n\n**Would be correct if** she had active SLE needing treatment during pregnancy (low-dose prednisolone is acceptable).", "4": "DOACs cross the placenta and are inferior to warfarin in high-risk APS.\n\n**Would be correct if** she had a provoked DVT without APS and was not pregnant."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0171', 'Medicine', 'Rheumatology', 'Scleroderma renal crisis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman with diffuse cutaneous systemic sclerosis (anti-RNA polymerase III positive) recently started high-dose prednisolone. She now has severe headache, blood pressure 210/120 mmHg, creatinine rising from 80 to 260 micromol/L over a week, and fragmented red cells on the film. What is the treatment of choice?', '["An ACE inhibitor (captopril), titrated up even as creatinine rises", "Increase prednisolone", "Avoid ACE inhibitors because creatinine is rising", "Plasma exchange", "Cyclophosphamide"]', 0, 0, '## Systemic sclerosis

| | Limited cutaneous | Diffuse cutaneous |
|---|---|---|
| Skin | Distal to elbows/knees, face | Proximal limbs, trunk |
| Antibody | Anti-CENTROMERE | Anti-Scl-70, anti-RNA polymerase III |
| Organ | Pulmonary HYPERTENSION (late) | ILD, RENAL CRISIS (early) |
| Features | CREST: calcinosis, Raynaud''s, oesophageal dysmotility, sclerodactyly, telangiectasia | |

```flow
SCLERODERMA RENAL CRISIS
   risk: diffuse disease, anti-RNA pol III, HIGH-DOSE STEROIDS
   -> malignant hypertension, AKI, MAHA, headache, retinopathy
   => ACE INHIBITOR (captopril), even if creatinine rises
      (transformed survival from 10% to over 70%)
   => add CCB etc. if needed; dialysis may be temporary
   => avoid high-dose steroids in diffuse SSc (prednisolone over 15 mg)
```

> Key point: scleroderma renal crisis is treated with an ACE inhibitor, continued despite rising creatinine; high-dose steroids are a trigger.', '{"1": "High-dose steroids PRECIPITATE renal crisis.\n\n**Would be correct if** she had an inflammatory myositis overlap needing steroids, carefully and at the lowest dose.", "2": "ACE inhibitors are life-saving here; the creatinine rise is expected.\n\n**Would be correct if** she had bilateral renal artery stenosis without scleroderma, where ACE inhibitors cause AKI.", "3": "Plasma exchange is not standard; the MAHA is driven by the hypertensive crisis.\n\n**Would be correct if** this were TTP with neurological signs, normal BP and low ADAMTS13.", "4": "Cyclophosphamide treats SSc interstitial lung disease, not renal crisis.\n\n**Would be correct if** she had progressive SSc-associated interstitial lung disease."}'),
  ('MED-0172', 'Medicine', 'Rheumatology', 'Polymyalgia rheumatica', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 72-year-old woman has 6 weeks of pain and morning stiffness lasting over an hour in both shoulders and hips. She has difficulty getting out of bed. Muscle strength is normal. ESR is 68 mm/h and CK is normal. She has no headache, jaw claudication or visual symptoms. What is the most appropriate treatment?', '["Prednisolone 15 mg daily, expecting a dramatic response within a week", "Prednisolone 60 mg daily", "NSAIDs alone long term", "Methotrexate alone", "Muscle biopsy before any treatment"]', 0, 0, '## Polymyalgia rheumatica (PMR)

```flow
Over 50, bilateral SHOULDER and HIP girdle PAIN and STIFFNESS
   (morning stiffness over 45 min), fatigue
   Strength NORMAL (pain limits movement); CK NORMAL; ESR/CRP HIGH
   -> exclude: myositis (high CK), RA, hypothyroidism, myeloma,
      infection, cancer
   => PREDNISOLONE 12.5 to 25 mg daily
      DRAMATIC response within days supports the diagnosis
      (no response in 1 week: reconsider)
   => slow taper over 1 to 2 years; bone protection; PPI
   => about 15 to 20% develop GIANT CELL ARTERITIS: warn about
      headache, jaw claudication, visual symptoms (then 40 to 60 mg)
```

> Key point: polymyalgia rheumatica responds dramatically to prednisolone 15 mg; GCA needs much higher doses.', '{"1": "60 mg is the dose for giant cell arteritis, not uncomplicated PMR.\n\n**Would be correct if** she also had new temporal headache, scalp tenderness or jaw claudication.", "2": "NSAIDs give little relief in PMR and cause harm in older people.\n\n**Would be correct if** she had osteoarthritis pain without systemic inflammation.", "3": "Methotrexate is a steroid-sparing add-on for relapsing PMR, not first-line alone.\n\n**Would be correct if** she relapsed repeatedly when prednisolone was tapered.", "4": "CK is normal and strength preserved; muscle biopsy is not indicated.\n\n**Would be correct if** she had true proximal weakness with a raised CK, suggesting inflammatory myositis."}'),
  ('MED-0173', 'Medicine', 'Rheumatology', 'Dermatomyositis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man has 2 months of progressive difficulty climbing stairs and lifting his arms. He has a purple rash on his upper eyelids, scaly red papules over the knuckles and a rash on his upper back. Proximal muscles are weak; CK is 4,800 U/L. Apart from starting treatment, what is the most important investigation?', '["Tensilon (edrophonium) test", "Nerve conduction studies for Guillain-Barre syndrome", "Thyroid ultrasound", "Repeat CK in 6 months before any further tests", "Screening for underlying malignancy (e.g. CT chest/abdomen/pelvis)"]', 0, 4, '## Dermatomyositis

```flow
Symmetrical PROXIMAL weakness + raised CK
 + skin: HELIOTROPE rash (eyelids), GOTTRON papules (knuckles),
   shawl sign, V-sign, mechanic''s hands, nailfold changes
   -> EMG, MRI muscle, BIOPSY (perifascicular atrophy)
   -> antibodies: anti-Mi-2 (classic), anti-TIF1-gamma (CANCER),
      anti-MDA5 (rapid ILD), anti-Jo-1 (antisynthetase)
   => MALIGNANCY SCREEN (about 15 to 25% of adults, within 3 years):
      ovary, lung, pancreas, stomach, colorectal, NPC (Asia)
   => screen for ILD (HRCT, lung function) and dysphagia
   => high-dose STEROIDS + steroid-sparing agent (methotrexate,
      azathioprine, MMF); IVIG
```

> Key point: dermatomyositis in adults is associated with cancer, so a malignancy screen is essential.', '{"0": "The Tensilon test is an old test for myasthenia gravis, which does not raise CK or cause a rash.\n\n**Would be correct if** historically used for suspected myasthenia with fatigable ptosis (now replaced by antibodies and ice-pack test).", "1": "GBS causes ascending weakness with areflexia and a normal CK.\n\n**Would be correct if** he had rapidly ascending weakness after an infection, with absent reflexes.", "2": "Hypothyroid myopathy can raise CK but does not explain the heliotrope rash and Gottron papules.\n\n**Would be correct if** he had a goitre with nodules needing assessment.", "3": "Waiting delays diagnosis of muscle disease and possible cancer.\n\n**Would be correct if** an athlete had an isolated raised CK after heavy exercise with no weakness."}'),
  ('MED-0174', 'Medicine', 'Rheumatology', 'Sjogren syndrome', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old woman has gritty dry eyes and a dry mouth for a year, with difficulty swallowing dry food and recurrent parotid swelling. Schirmer test shows reduced tear production. Anti-Ro and anti-La are positive. Which long-term complication should she be monitored for?', '["Non-Hodgkin (MALT) lymphoma", "Hepatocellular carcinoma", "Medullary thyroid carcinoma", "Mesothelioma", "Osteosarcoma"]', 0, 0, '## Sjogren syndrome

```flow
Lymphocytic infiltration of EXOCRINE glands
   -> dry eyes (keratoconjunctivitis sicca), dry mouth (xerostomia,
      dental caries), parotid swelling, vaginal dryness
   Primary or secondary (RA, SLE, systemic sclerosis)
   Antibodies: ANTI-RO and ANTI-LA, RF often positive, high IgG
   Extraglandular: arthralgia, RTA type 1 (distal), interstitial
      nephritis, ILD, neuropathy, vasculitis
   => artificial tears, saliva substitutes, PILOCARPINE, dental care
   => hydroxychloroquine for arthralgia/fatigue
   RISKS:
      NON-HODGKIN LYMPHOMA (MALT, about 5% lifetime, 15 to 20x risk):
         persistent parotid swelling, cryoglobulins, low C4
      Pregnancy: anti-Ro -> neonatal lupus, CONGENITAL HEART BLOCK
```

> Key point: Sjogren syndrome carries a markedly increased risk of non-Hodgkin (MALT) lymphoma; persistent parotid enlargement needs investigation.', '{"1": "HCC complicates cirrhosis (HBV, HCV, alcohol), not Sjogren syndrome.\n\n**Would be correct if** she had hepatitis B cirrhosis and needed 6-monthly ultrasound surveillance.", "2": "Medullary thyroid carcinoma is associated with MEN2.\n\n**Would be correct if** she carried a RET mutation.", "3": "Mesothelioma follows asbestos exposure.\n\n**Would be correct if** she had worked in shipbuilding or with asbestos insulation.", "4": "Osteosarcoma is associated with Paget disease, retinoblastoma and radiation.\n\n**Would be correct if** she had long-standing Paget disease with new bone pain and a swelling."}'),
  ('MED-0175', 'Medicine', 'Rheumatology', 'Behcet disease', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old man of Turkish origin has recurrent painful oral ulcers several times a year, genital ulcers that leave scars, and an episode of painful red eye with blurred vision. A sterile pustule forms 48 hours after a needle prick to his forearm. What is the most likely diagnosis?', '["Reactive arthritis", "Herpes simplex infection", "Crohn disease", "Primary syphilis", "Behcet disease"]', 0, 4, '## Behcet disease

```flow
Variable-vessel vasculitis (arteries and VEINS), Silk Road countries
   (Turkey, Middle East, Japan); HLA-B51
   -> RECURRENT ORAL ULCERS (almost all)
   -> GENITAL ULCERS (scrotum, vulva; scarring)
   -> eye: posterior UVEITIS, retinal vasculitis (can blind)
   -> skin: erythema nodosum, pseudofolliculitis, PATHERGY TEST
      (pustule 24 to 48 h after needle prick)
   -> vascular: DVT, Budd-Chiari, PULMONARY ARTERY ANEURYSM (haemoptysis)
   -> neuro-Behcet, GI ulcers
   => COLCHICINE (mucocutaneous), topical steroids, apremilast
   => eye/vascular/neuro: steroids + AZATHIOPRINE, anti-TNF (infliximab)
```

> Key point: recurrent oral and genital ulcers with uveitis and a positive pathergy test suggest Behcet disease.', '{"0": "Reactive arthritis gives arthritis, conjunctivitis and urethritis after infection, not recurrent scarring genital ulcers with pathergy.\n\n**Would be correct if** he had asymmetrical knee arthritis and conjunctivitis 3 weeks after chlamydia.", "1": "HSV ulcers are vesicular, recur at the same site and do not cause uveitis or pathergy.\n\n**Would be correct if** grouped painful vesicles on the genitals were PCR-positive for HSV-2.", "2": "Crohn disease can cause oral ulcers and uveitis but has GI symptoms and no pathergy.\n\n**Would be correct if** he had chronic diarrhoea, weight loss, perianal fistulas and terminal ileitis.", "3": "A syphilitic chancre is single and PAINLESS, and does not recur.\n\n**Would be correct if** he had one painless indurated genital ulcer with positive treponemal serology."}'),
  ('MED-0176', 'Medicine', 'Rheumatology', 'Osteoporosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old woman fractures her wrist falling from standing height. DEXA shows a hip T-score of -2.9. Calcium, vitamin D, kidney function and myeloma screen are normal. She has no swallowing problems. What is the first-line drug treatment?', '["Calcium and vitamin D alone", "Teriparatide as first-line", "Oral alendronate weekly, with calcium and vitamin D if intake is low", "Hormone replacement therapy as first-line at 68", "Calcitonin nasal spray"]', 2, 2, '## Osteoporosis

```flow
T-score -2.5 or below, OR a FRAGILITY FRACTURE (fall from standing)
   -> exclude secondary causes: steroids, hypogonadism, hyperthyroidism,
      hyperparathyroidism, myeloma, coeliac, vitamin D deficiency, CKD
   -> FRAX for 10-year fracture risk
   => first-line: ORAL BISPHOSPHONATE (ALENDRONATE 70 mg weekly,
      risedronate): fasting, upright 30 min, full glass of water
   => intolerant/can''t stay upright: IV ZOLEDRONATE yearly, DENOSUMAB
   => VERY HIGH risk (multiple vertebral fractures): ANABOLIC first
      (teriparatide, romosozumab), then antiresorptive
   => replete calcium/vitamin D; falls prevention
```

| Bisphosphonate risks | |
|---|---|
| Oesophagitis | Take upright with water |
| Osteonecrosis of the jaw | Dental check before starting |
| Atypical femoral fracture | Drug holiday after 5 years (oral) |

> Key point: after a fragility fracture with osteoporosis, an oral bisphosphonate such as alendronate is first-line, with calcium and vitamin D if needed.', '{"0": "Calcium and vitamin D alone do not reduce fracture risk enough in established osteoporosis with a fracture.\n\n**Would be correct if** she had osteopenia with low fracture risk and vitamin D deficiency.", "1": "Anabolic agents are reserved for very high risk (e.g. multiple vertebral fractures, T-score under -3.5) or failure of antiresorptives.\n\n**Would be correct if** she had two vertebral fractures and a T-score of -3.8.", "3": "HRT carries breast cancer and VTE risks; at 68 it is not used first-line for bone.\n\n**Would be correct if** a 50-year-old woman with menopausal symptoms and osteopenia needed treatment.", "4": "Calcitonin is weak, with a cancer signal; it is not used for long-term osteoporosis.\n\n**Would be correct if** a patient needed short-term analgesia for an acute painful vertebral fracture (limited use)."}'),
  ('MED-0177', 'Medicine', 'Rheumatology', 'Paget disease of bone', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 72-year-old man has deep pain in his right tibia, which has become bowed, and he has noticed his hat no longer fits. Alkaline phosphatase is 620 U/L; calcium, phosphate and GGT are normal. X-ray shows thickened cortex with mixed lytic and sclerotic areas. What is the treatment of choice for his bone pain?', '["A single IV infusion of zoledronic acid", "Calcium and vitamin D only", "Oral prednisolone", "Allopurinol", "Radiotherapy"]', 0, 0, '## Paget disease

```flow
Increased, DISORGANISED bone turnover:
   osteoclastic (lytic) -> mixed -> osteoblastic (sclerotic)
   -> bigger, weaker, vascular bone
   Sites: pelvis, skull, spine, femur, tibia
   ISOLATED HIGH ALP; calcium and phosphate NORMAL
   Complications:
      bone pain, BOWING, fractures, OA, DEAFNESS (VIII nerve),
      cord/nerve compression, high-output heart failure,
      OSTEOSARCOMA (under 1%), hypercalcaemia if immobilised
   => BISPHOSPHONATE for PAIN: single IV ZOLEDRONATE (long remission)
      or oral risedronate; simple analgesia
   => surgery for fractures/deformity/OA
```

| | Calcium | Phosphate | ALP | PTH |
|---|---|---|---|---|
| Osteoporosis | N | N | N | N |
| Paget | N | N | HIGH | N |
| Osteomalacia | LOW | LOW | HIGH | HIGH |
| Primary hyperparathyroidism | HIGH | LOW | N/high | HIGH |

> Key point: Paget disease shows an isolated raised ALP with normal calcium; symptomatic bone pain is treated with a bisphosphonate such as IV zoledronate.', '{"1": "Calcium and vitamin D do not control the excessive bone turnover.\n\n**Would be correct if** he had osteomalacia from vitamin D deficiency (low calcium and phosphate, high PTH).", "2": "Steroids have no role in Paget disease.\n\n**Would be correct if** he had polymyalgia rheumatica with girdle stiffness and high ESR.", "3": "Allopurinol lowers urate in gout.\n\n**Would be correct if** he had recurrent gout attacks with tophi.", "4": "Radiotherapy does not treat Paget disease.\n\n**Would be correct if** a painful bone METASTASIS needed palliation."}'),
  ('MED-0178', 'Medicine', 'Rheumatology', 'Osteomalacia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old woman who covers her skin fully and rarely goes outdoors has diffuse bone pain, proximal muscle weakness and a waddling gait. Calcium is 2.05 mmol/L, phosphate low, ALP raised, PTH raised and 25-hydroxy vitamin D very low. X-ray shows Looser zones in the pubic rami. What is the treatment?', '["Alendronate", "Calcitriol as first-line for nutritional deficiency in normal kidneys", "High-dose cholecalciferol (vitamin D3) loading then maintenance, with calcium", "Parathyroidectomy", "Phosphate binders"]', 2, 2, '## Osteomalacia (adults) / rickets (children)

```flow
Defective MINERALISATION of osteoid
   causes: VITAMIN D DEFICIENCY (low sun, dark skin, covered clothing,
           malabsorption, liver/kidney disease, anticonvulsants),
           hypophosphataemia (renal phosphate wasting)
   -> bone pain/tenderness, PROXIMAL MYOPATHY, waddling gait, fractures
   Bloods: LOW/normal calcium, LOW phosphate, HIGH ALP,
           HIGH PTH (secondary), LOW 25(OH)D
   X-ray: LOOSER ZONES (pseudofractures)
   => COLECALCIFEROL loading (e.g. 300,000 IU over 6 to 10 weeks)
      then maintenance 800 to 2,000 IU/day + adequate CALCIUM
   => CKD: active vitamin D (alfacalcidol/calcitriol) needed
```

> Key point: nutritional osteomalacia (low calcium and phosphate, high ALP and PTH, low vitamin D) is treated with high-dose colecalciferol and calcium.', '{"0": "Bisphosphonates in untreated osteomalacia can worsen hypocalcaemia and mineralisation.\n\n**Would be correct if** she had osteoporosis with replete vitamin D and normal calcium.", "1": "Her kidneys can activate vitamin D; nutritional deficiency is treated with colecalciferol, which is cheaper and safer (less hypercalcaemia).\n\n**Would be correct if** she had advanced CKD or hypoparathyroidism, when 1-alpha hydroxylation is impaired.", "3": "Her raised PTH is SECONDARY to low calcium and vitamin D; surgery is wrong.\n\n**Would be correct if** she had PRIMARY hyperparathyroidism with HIGH calcium and a parathyroid adenoma.", "4": "Her phosphate is low; binders would worsen it.\n\n**Would be correct if** she were on dialysis with high phosphate."}'),
  ('MED-0179', 'Medicine', 'Rheumatology', 'Knee osteoarthritis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 64-year-old overweight woman has 2 years of right knee pain worse on walking and at the end of the day, with stiffness lasting 15 minutes after rest. There is crepitus and bony enlargement, no effusion. X-ray shows joint space narrowing and osteophytes. What is the core first-line management?', '["Arthroscopic washout and debridement", "Exercise (strengthening and aerobic), weight loss and education, with topical NSAID if needed", "Long-term opioid analgesia", "Total knee replacement now", "Oral methotrexate"]', 1, 1, '## Osteoarthritis

```flow
Older, weight-bearing joints, hands (DIP: Heberden, PIP: Bouchard),
   pain worse with USE, brief stiffness (under 30 min), crepitus,
   bony swelling; X-ray: LOSS (Loss of joint space, Osteophytes,
   Subchondral Sclerosis, Subchondral cysts)
   => CORE (everyone): EXERCISE (local strengthening + aerobic),
      WEIGHT LOSS, education
   => drugs: TOPICAL NSAID (knee/hand) -> oral NSAID + PPI
      (lowest dose, shortest time); intra-articular steroid for flares
   => avoid: ARTHROSCOPIC LAVAGE, routine opioids, glucosamine
   => JOINT REPLACEMENT when symptoms seriously affect quality of life
      despite non-surgical care
```

> Key point: knee osteoarthritis is managed first with exercise, weight loss and education, adding topical NSAIDs; arthroscopic washout does not help.', '{"0": "Arthroscopic washout gives no lasting benefit in OA.\n\n**Would be correct if** she had a true locking knee from a loose body or displaced meniscal tear.", "2": "Long-term opioids give little benefit in OA and cause falls, dependence and constipation.\n\n**Would be correct if** she had severe pain waiting for joint replacement with no alternatives, briefly and at the lowest dose.", "3": "Surgery is for severe symptoms after core treatments fail.\n\n**Would be correct if** she had severe pain and disability affecting quality of life despite optimised non-surgical care.", "4": "Methotrexate is for inflammatory arthritis.\n\n**Would be correct if** she had RA with symmetrical synovitis and anti-CCP antibodies."}'),
  ('MED-0180', 'Medicine', 'Rheumatology', 'Fibromyalgia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old woman has 2 years of widespread pain above and below the waist, fatigue, unrefreshing sleep and poor concentration. Examination shows widespread tenderness but no joint swelling. FBC, ESR, CRP, CK, TSH, calcium and vitamin D are normal. What is the most effective management?', '["Long-term opioids", "Education, graded aerobic exercise and cognitive behavioural therapy, with low-dose amitriptyline or duloxetine if needed", "Oral prednisolone", "Methotrexate", "Repeated MRI scans of the whole spine"]', 1, 1, '## Fibromyalgia

```flow
Chronic WIDESPREAD pain over 3 months + fatigue, sleep disturbance,
   cognitive symptoms ("fibro fog"), IBS, headaches
   = central SENSITISATION (altered pain processing)
   Normal inflammatory markers and CK
   -> exclude: hypothyroidism, PMR, inflammatory arthritis, myositis,
      vitamin D deficiency, myeloma
   => EDUCATION + reassurance (real but not damaging)
   => GRADED AEROBIC EXERCISE (best evidence)
   => CBT, sleep hygiene
   => drugs (modest): low-dose AMITRIPTYLINE, DULOXETINE, pregabalin
   => AVOID opioids and steroids
```

> Key point: fibromyalgia is managed with education, graded exercise and CBT, with low-dose amitriptyline or duloxetine; opioids and steroids do not help.', '{"0": "Opioids do not help central sensitisation and may worsen pain (hyperalgesia).\n\n**Would be correct if** she had severe cancer-related pain.", "2": "There is no inflammation; steroids do not help and cause harm.\n\n**Would be correct if** she had polymyalgia rheumatica with high ESR and girdle stiffness.", "3": "Methotrexate treats inflammatory arthritis, which she does not have.\n\n**Would be correct if** she had RA or psoriatic arthritis with synovitis.", "4": "Repeated imaging reinforces illness beliefs and finds incidental changes.\n\n**Would be correct if** she had red-flag back pain such as cancer history, weight loss or neurological deficit."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0161' AND 'MED-0180';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 180) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 180);
