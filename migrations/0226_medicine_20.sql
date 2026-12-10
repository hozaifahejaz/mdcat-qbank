-- PGET Paper II and FCPS Part 1: Medicine, Infectious diseases, 20 questions (MED-0381 to MED-0400).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0381', 'Medicine', 'Infectious diseases', 'Uncomplicated vivax malaria', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man from Karachi has 4 days of fever with rigors every 48 hours. He is alert, eating and drinking, with no jaundice, bleeding or low BP. Blood film shows Plasmodium vivax trophozoites, parasitaemia under 1%. G6PD activity is normal. What is the best treatment?', '["IV artesunate in ICU", "Chloroquine (or an ACT) followed by 14 days of primaquine", "Chloroquine alone", "Doxycycline alone", "Primaquine alone"]', 1, 1, '## Vivax malaria

```flow
P. vivax / P. ovale -> blood stage + HYPNOZOITES (dormant liver stage)
 -> BLOOD STAGE: chloroquine (where sensitive) or ACT
 -> RADICAL CURE of hypnozoites: PRIMAQUINE 14 days (or tafenoquine)
    -> CHECK G6PD FIRST (haemolysis)
    -> avoid in pregnancy and breastfeeding of G6PD-unknown infants
 -> SEVERE vivax (rare) -> IV artesunate
```

| P. falciparum | P. vivax/ovale |
|---|---|
| No hypnozoites | Hypnozoites -> RELAPSE |
| Severe disease, cerebral malaria | Usually uncomplicated |
| ACT (artemether-lumefantrine) | Chloroquine/ACT + PRIMAQUINE |

> Key point: vivax malaria needs blood-stage treatment plus primaquine to kill liver hypnozoites, after a normal G6PD test.', '{"0": "He has no severe features; IV artesunate is for severe malaria.\n\n**Would be correct if** he had impaired consciousness, shock, jaundice, acidosis or parasitaemia over 10% (for falciparum, 2% or more).", "2": "Chloroquine alone leaves hypnozoites, so the infection relapses.\n\n**Would be correct if** he had P. malariae or chloroquine-sensitive P. falciparum (no hypnozoites).", "3": "Doxycycline is a slow, partner drug and not monotherapy for vivax.\n\n**Would be correct if** the question were about prophylaxis for a traveller to a malarious area.", "4": "Primaquine kills liver stages but not enough blood stages to treat the acute illness.\n\n**Would be correct if** he had already finished blood-stage treatment and now needed radical cure."}'),
  ('MED-0382', 'Medicine', 'Infectious diseases', 'Cellulitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old woman has a hot, red, swollen, tender left lower leg with a poorly demarcated edge spreading from a toe-web crack. Temperature 38.0 C, pulse 92, BP normal, and she is otherwise well. She has no penicillin allergy. What is the first-line treatment?', '["Oral ciprofloxacin", "IV meropenem", "Oral flucloxacillin", "Topical fusidic acid only", "Urgent surgical debridement"]', 2, 2, '## Cellulitis

```flow
Usually STREPTOCOCCUS PYOGENES or STAPH AUREUS
 -> entry: tinea pedis cracks, wounds, ulcers, lymphoedema
 -> Eron classification:
    class I (no systemic toxicity) -> ORAL FLUCLOXACILLIN
    (penicillin allergy -> clarithromycin, doxycycline)
    class III/IV or severe -> IV (flucloxacillin, or ceftriaxone)
 -> RED FLAGS for necrotising fasciitis: pain out of proportion,
    rapid spread, bullae, crepitus, shock -> surgery
 -> treat the athlete''s foot to prevent recurrence
```

> Key point: mild to moderate cellulitis is treated with oral flucloxacillin; treat tinea pedis to stop recurrence.', '{"0": "Ciprofloxacin has poor streptococcal cover.\n\n**Would be correct if** she had uncomplicated Gram-negative infection, e.g. pyelonephritis.", "1": "Meropenem is unnecessarily broad for simple cellulitis.\n\n**Would be correct if** she had sepsis from an ESBL-producing Gram-negative infection.", "3": "Topical treatment does not reach deep dermal infection.\n\n**Would be correct if** she had small localised impetigo.", "4": "There are no features of necrotising infection.\n\n**Would be correct if** she had pain out of proportion, crepitus, bullae and shock."}'),
  ('MED-0383', 'Medicine', 'Infectious diseases', 'Dog bite', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old man was bitten on the hand by a stray dog in Lahore 3 hours ago. There is a deep puncture wound over the knuckle that bled. He has never had rabies vaccine and his tetanus status is unknown. The wound has been washed with soap and water for 15 minutes. What else is needed?', '["Primary suture of the wound and no antibiotics", "Rabies vaccine only if the dog dies within 10 days", "Co-amoxiclav prophylaxis, rabies vaccine plus rabies immunoglobulin into the wound, and tetanus cover", "Oral flucloxacillin alone", "Tetanus toxoid only"]', 2, 2, '## Animal bites

```flow
1. WOUND CARE: wash with soap and running water for 15 min, irrigate
   -> leave puncture/hand bites OPEN (no primary closure)
2. ANTIBIOTIC prophylaxis for high-risk bites (hand, deep, puncture, cat):
   CO-AMOXICLAV (Pasteurella, Staph, Strep, anaerobes)
3. RABIES (WHO category III: transdermal bite, bleeding, saliva on mucosa)
   -> VACCINE (days 0, 3, 7, 14/28) + RABIES IMMUNOGLOBULIN infiltrated
      into and around the wound
4. TETANUS: toxoid +/- immunoglobulin if tetanus-prone and unknown status
```

> Key point: a deep dog bite in a rabies-endemic area needs co-amoxiclav, rabies vaccine plus immunoglobulin, and tetanus cover.', '{"0": "Hand and puncture bites should not be closed primarily and need antibiotics.\n\n**Would be correct if** it were a clean facial laceration needing cosmetic closure after thorough irrigation (often with antibiotics).", "1": "Waiting for the dog to die delays treatment; a stray dog cannot be observed and rabies is fatal.\n\n**Would be correct if** it were a minor graze (category II) from a vaccinated pet dog that can be observed, where vaccine may be stopped if the dog stays healthy for 10 days.", "3": "Flucloxacillin misses Pasteurella and anaerobes.\n\n**Would be correct if** he had simple cellulitis without a bite.", "4": "Tetanus cover is only one part; rabies and bacterial infection must also be addressed.\n\n**Would be correct if** he had a clean garden wound and unknown tetanus status."}'),
  ('MED-0384', 'Medicine', 'Infectious diseases', 'Uncomplicated cystitis in women', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old non-pregnant woman has 2 days of dysuria, frequency and suprapubic discomfort, with no fever, loin pain or vaginal discharge. Urine dipstick is positive for nitrites and leucocytes. eGFR is normal. What is the best treatment?', '["Ciprofloxacin for 14 days", "Nitrofurantoin for 3 days", "Amoxicillin for 7 days", "IV gentamicin", "No antibiotic and no follow-up advice"]', 1, 1, '## Urinary tract infection

| Group | Treatment |
|---|---|
| Women, uncomplicated lower UTI | NITROFURANTOIN 3 days (or trimethoprim if low resistance), or pivmecillinam / fosfomycin |
| Men | 7 days (nitrofurantoin or trimethoprim) |
| Pregnancy | Nitrofurantoin (avoid at term), amoxicillin/cefalexin; 7 days; culture |
| PYELONEPHRITIS | Cefalexin, co-amoxiclav or ciprofloxacin 7 to 10 days |

Nitrofurantoin needs adequate kidney function (eGFR over 45) and does not reach the kidney, so it is not used for pyelonephritis.

> Key point: uncomplicated cystitis in a non-pregnant woman is treated with 3 days of nitrofurantoin.', '{"0": "Quinolones are kept for complicated infections and cause tendon and C. difficile problems.\n\n**Would be correct if** she had acute pyelonephritis with fever and loin pain (7 days).", "2": "Amoxicillin resistance in E. coli is high.\n\n**Would be correct if** culture showed a sensitive organism in pregnancy.", "3": "IV aminoglycosides are for severe pyelonephritis or urosepsis.\n\n**Would be correct if** she had urosepsis with hypotension.", "4": "Symptomatic, dipstick-positive cystitis is usually treated; at least a back-up prescription and safety-netting are needed.\n\n**Would be correct if** she had mild symptoms and chose a delayed (back-up) prescription after discussion."}'),
  ('MED-0385', 'Medicine', 'Infectious diseases', 'Acute pyelonephritis in pregnancy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old woman at 24 weeks'' gestation has fever 39 C, rigors, right loin pain and vomiting. Urine dipstick shows nitrites and leucocytes. BP 108/66 mmHg, pulse 112. What is the best management?', '["Oral nitrofurantoin for 3 days at home", "Admit, send urine and blood cultures, IV cefuroxime (or co-amoxiclav) and fluids", "Oral ciprofloxacin at home", "Oral trimethoprim for 7 days at home", "Await urine culture before any antibiotics"]', 1, 1, '## Pyelonephritis in pregnancy

```flow
Pregnancy: progesterone relaxes ureters + uterus compresses
 -> stasis -> asymptomatic bacteriuria -> PYELONEPHRITIS (right more often)
 -> risks: preterm labour, sepsis, ARDS
 -> ADMIT, cultures, IV fluids
 -> IV CEFUROXIME / cefotaxime (or co-amoxiclav), switch to oral when better
    (10 to 14 days total)
 -> AVOID: quinolones, trimethoprim (1st trimester, folate),
    nitrofurantoin (does not treat kidney, avoid at term)
 -> test of cure + monitor for recurrence
```

> Key point: pyelonephritis in pregnancy needs admission and IV cephalosporin; nitrofurantoin and quinolones are unsuitable.', '{"0": "Nitrofurantoin does not reach therapeutic levels in the kidney.\n\n**Would be correct if** she had lower urinary tract infection only (and not near term), for 7 days in pregnancy.", "2": "Quinolones are avoided in pregnancy, and she is septic.\n\n**Would be correct if** a non-pregnant woman had mild pyelonephritis managed at home.", "3": "Trimethoprim is a folate antagonist and does not suit a septic pregnant woman.\n\n**Would be correct if** a non-pregnant woman had cystitis caused by a trimethoprim-sensitive organism.", "4": "Delaying antibiotics in sepsis worsens outcomes.\n\n**Would be correct if** she had asymptomatic bacteriuria detected at booking (treat once culture results are known)."}'),
  ('MED-0386', 'Medicine', 'Infectious diseases', 'Early syphilis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old man has a painless, clean-based genital ulcer with firm edges and painless rubbery inguinal nodes. Dark-field microscopy shows spirochaetes and treponemal serology is positive. He has no penicillin allergy. A few hours after treatment he develops fever, myalgia and headache. What treatment was given and what is the reaction?', '["Single IM benzathine penicillin; Jarisch-Herxheimer reaction", "Oral doxycycline; penicillin allergy", "IM ceftriaxone; serum sickness", "Oral aciclovir; drug fever", "IV benzylpenicillin for 14 days; anaphylaxis"]', 0, 0, '## Syphilis (Treponema pallidum)

| Stage | Features |
|---|---|
| Primary | Painless CHANCRE, rubbery nodes |
| Secondary | Rash including PALMS and SOLES, condylomata lata, mucous patches |
| Latent | No signs |
| Tertiary | Gummas, aortitis, neurosyphilis (tabes, GPI, Argyll Robertson pupils) |

```flow
Early syphilis -> BENZATHINE PENICILLIN 2.4 MU IM single dose
 -> JARISCH-HERXHEIMER: fever, myalgia within 24 h (dying spirochaetes),
    treat with antipyretics; warn patients (may cause preterm labour)
 -> penicillin allergy -> doxycycline 14 days
 -> neurosyphilis -> IV benzylpenicillin
 -> follow with non-treponemal titre (RPR/VDRL) fall, test for HIV, partner notification
```

> Key point: early syphilis is cured by one IM dose of benzathine penicillin; fever hours later is the Jarisch-Herxheimer reaction.', '{"1": "Doxycycline is for penicillin allergy, and allergy does not appear hours later as a flu-like illness.\n\n**Would be correct if** he had a documented penicillin allergy (doxycycline for 14 days).", "2": "Ceftriaxone is first-line for gonorrhoea, not syphilis.\n\n**Would be correct if** he had purulent urethral discharge with Gram-negative diplococci.", "3": "Aciclovir treats genital herpes, which causes painful multiple ulcers.\n\n**Would be correct if** he had painful grouped vesicles and shallow ulcers.", "4": "IV penicillin is for neurosyphilis; anaphylaxis presents within minutes with wheeze and hypotension.\n\n**Would be correct if** he had neurosyphilis with positive CSF VDRL."}'),
  ('MED-0387', 'Medicine', 'Infectious diseases', 'Gonorrhoea', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old man has 3 days of dysuria and thick purulent urethral discharge. Gram stain of the discharge shows intracellular Gram-negative diplococci. What is the recommended treatment?', '["Oral ciprofloxacin for all cases without testing", "Oral penicillin V", "Single IM dose of ceftriaxone 1 g", "Oral metronidazole", "Oral fluconazole"]', 2, 2, '## Gonorrhoea (Neisseria gonorrhoeae)

```flow
Purulent discharge, dysuria; women often asymptomatic (cervicitis, PID)
 -> NAAT; culture for SENSITIVITIES (resistance widespread)
 -> CEFTRIAXONE 1 g IM single dose
    (ciprofloxacin only if known sensitive)
 -> test for chlamydia, HIV, syphilis; treat chlamydia if positive
    (doxycycline 7 days)
 -> partner notification, test of cure
Complications: epididymitis, PID, infertility, disseminated
 gonococcal infection (arthritis, tenosynovitis, pustules)
```

> Key point: gonorrhoea is treated with a single IM dose of ceftriaxone, because of high resistance to other drugs.', '{"0": "Quinolone resistance is common, so ciprofloxacin is used only when the isolate is known sensitive.\n\n**Would be correct if** culture showed a ciprofloxacin-sensitive strain.", "1": "Gonococci commonly produce penicillinase; penicillin is no longer reliable.\n\n**Would be correct if** the question were about streptococcal pharyngitis.", "3": "Metronidazole treats trichomonas and bacterial vaginosis.\n\n**Would be correct if** he had a female partner with frothy green discharge from Trichomonas.", "4": "Fluconazole treats candida.\n\n**Would be correct if** he had candidal balanitis with itchy red glans."}'),
  ('MED-0388', 'Medicine', 'Infectious diseases', 'Cryptococcal meningitis in HIV', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old man with untreated HIV (CD4 35) has 3 weeks of headache, fever and mild confusion. CSF opening pressure is 32 cm H2O, India ink stain shows encapsulated yeasts and cryptococcal antigen is positive. What is the correct plan?', '["Fluconazole alone and start ART today", "IV ceftriaxone and dexamethasone", "Amphotericin B plus flucytosine, repeated LPs to relieve pressure, and delay ART for 4 to 6 weeks", "Start ART immediately and treat the fungus later", "Acetazolamide and steroids to lower pressure"]', 2, 2, '## Cryptococcal meningitis

```flow
Cryptococcus neoformans, CD4 under 100
 -> subacute headache, fever, confusion; neck stiffness often mild
 -> CSF: HIGH opening pressure, India ink, CrAg positive
 -> INDUCTION: liposomal AMPHOTERICIN B + FLUCYTOSINE (WHO single high-dose regimen)
 -> then fluconazole consolidation and maintenance
 -> RAISED PRESSURE: THERAPEUTIC LUMBAR PUNCTURES (not acetazolamide or steroids)
 -> DELAY ART 4 to 6 weeks (early ART raises death from IRIS)
```

> Key point: cryptococcal meningitis needs amphotericin plus flucytosine, repeated LPs for high pressure, and ART deferred 4 to 6 weeks.', '{"0": "Fluconazole alone is weaker induction, and early ART increases mortality.\n\n**Would be correct if** he had asymptomatic cryptococcal antigenaemia with normal CSF (pre-emptive fluconazole, then ART).", "1": "This treats bacterial meningitis.\n\n**Would be correct if** CSF showed Gram-positive diplococci with neutrophils.", "3": "Starting ART first increases death from IRIS in cryptococcal meningitis.\n\n**Would be correct if** he had HIV without an active CNS opportunistic infection.", "4": "Acetazolamide and steroids worsen outcomes in cryptococcal meningitis.\n\n**Would be correct if** he had idiopathic intracranial hypertension (acetazolamide)."}'),
  ('MED-0389', 'Medicine', 'Infectious diseases', 'Cerebral toxoplasmosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old woman with HIV (CD4 60) not on treatment has headache, fever and right-sided weakness over 1 week. MRI shows multiple ring-enhancing lesions in the basal ganglia with surrounding oedema. Toxoplasma IgG is positive. What is the best initial treatment?', '["Brain biopsy before any treatment", "Whole-brain radiotherapy", "Anti-TB treatment", "Fluconazole", "Pyrimethamine plus sulfadiazine with folinic acid"]', 0, 4, '## Ring-enhancing lesions in HIV

| | Toxoplasmosis | Primary CNS lymphoma |
|---|---|---|
| Number | MULTIPLE | Often SINGLE |
| Site | Basal ganglia, corticomedullary junction | Periventricular |
| Toxo serology | Positive | May be positive |
| EBV PCR in CSF | Negative | POSITIVE |
| Thallium SPECT/PET | Cold | Hot |

```flow
Multiple ring lesions + toxo IgG positive + CD4 under 100
 -> EMPIRICAL PYRIMETHAMINE + SULFADIAZINE + FOLINIC ACID 6 weeks
 -> repeat imaging at 2 weeks: improvement confirms diagnosis
 -> no response -> biopsy (lymphoma)
 -> prophylaxis: co-trimoxazole if CD4 under 100 and IgG positive
```

> Key point: multiple ring-enhancing basal ganglia lesions in advanced HIV are treated empirically as toxoplasmosis.', '{"0": "Biopsy is for lesions that fail to respond to 2 weeks of anti-toxoplasma therapy.\n\n**Would be correct if** she had a single lesion with positive EBV PCR or no improvement on treatment.", "1": "Radiotherapy is for primary CNS lymphoma or metastases.\n\n**Would be correct if** biopsy had confirmed lymphoma in a patient unsuitable for chemotherapy.", "2": "Tuberculomas can ring-enhance, but toxoplasmosis is much more likely here.\n\n**Would be correct if** she had TB meningitis features with basal enhancement and positive CSF GeneXpert.", "3": "Fluconazole treats cryptococcal and candidal disease.\n\n**Would be correct if** CSF showed cryptococcal antigen in a patient tolerating no amphotericin."}'),
  ('MED-0390', 'Medicine', 'Infectious diseases', 'Immune reconstitution inflammatory syndrome', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man with HIV (CD4 50) and pulmonary TB started anti-TB drugs, then ART 2 weeks later. Four weeks after starting ART he has new fever, enlarging neck nodes and worsening chest X-ray changes. Sputum is now smear-negative, CD4 has risen to 180 and viral load has fallen sharply. Adherence is good. What is the most likely explanation?', '["Multidrug-resistant TB", "ART failure", "Drug-induced lymphoma", "Paradoxical TB immune reconstitution inflammatory syndrome (IRIS)", "Non-adherence to anti-TB treatment"]', 3, 3, '## IRIS

```flow
ART -> rapid recovery of immunity (CD4 rises, viral load falls)
 -> inflammatory response against a known (paradoxical) or hidden
    (unmasking) infection: TB, cryptococcus, CMV, MAC
 -> fever, enlarging nodes, worsening infiltrates, effusions
 -> usually within 3 months of ART, especially low starting CD4
 -> exclude drug resistance, new infection, treatment failure
 -> CONTINUE ART and anti-TB drugs; NSAIDs or PREDNISOLONE for moderate-severe
```

TB with CD4 under 50: start ART within 2 weeks (survival benefit). TB meningitis: delay ART 4 to 8 weeks.

> Key point: worsening TB features after starting ART with rising CD4 and falling viral load is IRIS; continue both treatments and consider steroids.', '{"0": "MDR-TB would leave sputum positive and does not explain rising CD4.\n\n**Would be correct if** sputum stayed smear-positive with GeneXpert showing rifampicin resistance.", "1": "Falling viral load and rising CD4 show ART is working.\n\n**Would be correct if** viral load remained high after 6 months of ART.", "2": "Lymphoma is not drug-induced here, and the timing fits IRIS.\n\n**Would be correct if** node biopsy showed diffuse large B-cell lymphoma with no response to treatment.", "4": "Adherence is good and sputum has cleared.\n\n**Would be correct if** pill counts showed missed doses and sputum remained positive."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0391', 'Medicine', 'Infectious diseases', 'Herpes zoster ophthalmicus', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old man has 2 days of burning pain then a vesicular rash over the left forehead, upper eyelid and the tip and side of his nose. His eye is red. What is the most appropriate management?', '["Topical steroid eye drops and review in 2 weeks", "Antivirals only if the rash spreads", "Oral flucloxacillin", "Reassurance; shingles settles alone", "Oral aciclovir (or valaciclovir) now and same-day ophthalmology review"]', 0, 4, '## Herpes zoster

```flow
Reactivation of VZV from a dorsal root or cranial ganglion
 -> dermatomal pain then vesicles
 -> ANTIVIRAL within 72 h (aciclovir, valaciclovir, famciclovir)
    for over 50s, severe pain/rash, immunosuppressed, non-truncal
 -> OPHTHALMIC (V1): HUTCHINSON SIGN (tip of nose = nasociliary branch)
    -> high risk of keratitis/uveitis -> ANTIVIRAL + SAME-DAY OPHTHALMOLOGY
 -> Ramsay Hunt (geniculate): facial palsy + ear vesicles
 -> postherpetic neuralgia: amitriptyline, pregabalin; vaccine prevents
```

> Key point: zoster involving the nose tip (Hutchinson sign) predicts eye involvement: give antivirals and get same-day eye review.', '{"0": "Topical steroids without antivirals and specialist care can worsen herpetic eye disease.\n\n**Would be correct if** an ophthalmologist were treating zoster uveitis alongside antivirals.", "1": "Antivirals work best within 72 hours, and eye involvement needs treatment now.\n\n**Would be correct if** a young healthy person had a mild truncal rash presenting after 7 days.", "2": "This is viral, not bacterial.\n\n**Would be correct if** the vesicles became secondarily infected with spreading cellulitis.", "3": "Ophthalmic zoster can threaten sight.\n\n**Would be correct if** a young adult had mild truncal zoster seen more than 72 hours after onset with crusting lesions."}'),
  ('MED-0392', 'Medicine', 'Infectious diseases', 'Varicella pneumonia in adults', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old male smoker has had chickenpox for 3 days and now has cough, breathlessness and SpO2 89% on air. Chest X-ray shows widespread nodular shadowing. What is the best treatment?', '["Oral aciclovir at home", "Varicella-zoster immunoglobulin only", "Oral amoxicillin", "IV aciclovir and oxygen in hospital", "Live varicella vaccine"]', 3, 3, '## Chickenpox in adults

```flow
Adults (especially SMOKERS, pregnant women, immunosuppressed)
 -> more severe disease
 -> VARICELLA PNEUMONIA: 1 to 6 days after rash, cough, hypoxia,
    nodular infiltrates (later calcify)
 -> IV ACICLOVIR + oxygen, ICU if needed
 -> other complications: encephalitis, cerebellar ataxia (children),
    secondary bacterial skin infection, hepatitis
 -> exposure prophylaxis in pregnancy/immunosuppressed (non-immune):
    aciclovir days 7 to 14 or VZIG
```

> Key point: varicella pneumonia is a medical emergency in adults, especially smokers: give IV aciclovir.', '{"0": "Hypoxic pneumonia needs IV antiviral and hospital care.\n\n**Would be correct if** he had uncomplicated adult chickenpox seen within 24 hours of the rash.", "1": "VZIG is post-exposure prophylaxis, not treatment of established disease.\n\n**Would be correct if** a non-immune pregnant woman had been exposed to chickenpox.", "2": "This is viral pneumonia; amoxicillin does not treat it.\n\n**Would be correct if** he had lobar bacterial pneumonia.", "4": "Live vaccine is for prevention in non-immune people and is contraindicated during illness or immunosuppression.\n\n**Would be correct if** a non-immune healthcare worker needed protection before working on a paediatric ward."}'),
  ('MED-0393', 'Medicine', 'Infectious diseases', 'Hospital-acquired pneumonia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old man, admitted 6 days ago after a hip fracture, develops fever, purulent sputum and new right lower lobe consolidation. He has no penicillin allergy. Local guidance notes high rates of resistant Gram-negative organisms. What is the most appropriate empirical antibiotic?', '["Oral amoxicillin", "Oral clarithromycin", "Oral nitrofurantoin", "IV piperacillin-tazobactam", "IV benzylpenicillin"]', 3, 3, '## Hospital-acquired pneumonia (HAP)

```flow
Pneumonia starting 48 h or more after admission
 -> EARLY (under 5 days), low risk -> co-amoxiclav (community organisms)
 -> LATE (5 days or more) or risk of resistance
    -> cover PSEUDOMONAS, Klebsiella, Enterobacter, MRSA
    -> PIPERACILLIN-TAZOBACTAM (or ceftazidime/meropenem)
    -> + vancomycin/linezolid if MRSA risk
 -> sputum and blood cultures first; narrow when results are back
```

> Key point: late-onset hospital-acquired pneumonia needs broad Gram-negative cover such as piperacillin-tazobactam.', '{"0": "Amoxicillin misses resistant Gram-negative hospital organisms.\n\n**Would be correct if** he had low-severity community-acquired pneumonia (CURB-65 of 0 to 1).", "1": "Macrolides cover atypical organisms but not Pseudomonas or Klebsiella.\n\n**Would be correct if** he had mild CAP with penicillin allergy, or atypical cover was needed.", "2": "Nitrofurantoin only works in the bladder.\n\n**Would be correct if** he had uncomplicated cystitis.", "4": "Benzylpenicillin covers pneumococcus only.\n\n**Would be correct if** he had pneumococcal pneumonia confirmed with sensitivities."}'),
  ('MED-0394', 'Medicine', 'Infectious diseases', 'Campylobacter enteritis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old man has 3 days of fever, cramping abdominal pain and bloody diarrhoea after eating undercooked chicken at a barbecue. Stool culture grows Campylobacter jejuni. He is improving and well hydrated. Two weeks later, which complication should he be warned about?', '["Guillain-Barre syndrome", "Haemolytic uraemic syndrome", "Toxic shock syndrome", "Rheumatic fever", "Hepatic abscess"]', 0, 0, '## Campylobacter

```flow
Commonest bacterial gastroenteritis in many countries
 -> undercooked POULTRY, unpasteurised milk
 -> fever, CRAMPS (can mimic appendicitis), bloody diarrhoea
 -> usually self-limiting; antibiotics (CLARITHROMYCIN/azithromycin)
    if severe, immunocompromised or prolonged
 -> post-infectious:
    GUILLAIN-BARRE syndrome (molecular mimicry with nerve gangliosides)
    REACTIVE ARTHRITIS (HLA-B27)
```

| Organism | Post-infectious complication |
|---|---|
| Campylobacter | GBS, reactive arthritis |
| E. coli O157 | HUS |
| Shigella, Salmonella, Yersinia | Reactive arthritis |

> Key point: Campylobacter is the classic trigger of Guillain-Barre syndrome.', '{"1": "HUS follows Shiga toxin E. coli O157 (or Shigella dysenteriae), not Campylobacter.\n\n**Would be correct if** a child had bloody diarrhoea after undercooked beef.", "2": "Toxic shock is from staphylococcal or streptococcal toxins.\n\n**Would be correct if** she had fever, rash and shock with a retained tampon.", "3": "Rheumatic fever follows streptococcal pharyngitis.\n\n**Would be correct if** he had migratory arthritis and carditis 3 weeks after a sore throat.", "4": "Liver abscess follows amoebic dysentery or biliary sepsis.\n\n**Would be correct if** he had Entamoeba histolytica colitis with right upper quadrant pain later."}'),
  ('MED-0395', 'Medicine', 'Infectious diseases', 'Fever in a returning traveller', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old man returned 10 days ago from a business trip to Nigeria, where he took no malaria prophylaxis. He has fever 39.2 C, headache and myalgia but no focal signs. He is alert with normal BP. What is the most important first test?', '["Blood cultures only", "Dengue serology only", "Chest X-ray", "Lumbar puncture", "Thick and thin blood films (or rapid antigen test) for malaria, repeated if negative"]', 0, 4, '## Fever after travel

```flow
Fever after travel to a MALARIA area (within 1 year, especially 3 months)
 -> MALARIA until proven otherwise (falciparum can kill within days)
 -> THREE blood films over 48 to 72 h (thick: detect; thin: species, parasitaemia)
    + rapid diagnostic test
 -> also: FBC, LFTs, blood cultures (typhoid), dengue NS1
 -> consider viral haemorrhagic fever if exposure (Lassa, Ebola) -> isolate
```

Incubation: falciparum usually 7 to 30 days, so 10 days fits.

> Key point: any fever after travel to a malaria area needs urgent malaria films, repeated if negative.', '{"0": "Blood cultures matter (typhoid), but malaria is the most urgent and lethal cause to exclude first.\n\n**Would be correct if** he had returned from a non-malarious area with a step-ladder fever and relative bradycardia.", "1": "Dengue is possible but not the priority; falciparum malaria can be fatal within hours.\n\n**Would be correct if** he had travelled only to a malaria-free city and had rash, retro-orbital pain and thrombocytopenia.", "2": "He has no chest signs.\n\n**Would be correct if** he had cough, crackles and hypoxia.", "3": "He has no meningism or altered consciousness.\n\n**Would be correct if** he had neck stiffness and confusion (after excluding malaria and raised pressure)."}'),
  ('MED-0396', 'Medicine', 'Infectious diseases', 'Spinal tuberculosis (Pott disease)', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old woman from rural Punjab has 4 months of thoracic back pain, night sweats and weight loss, and now weakness of both legs. MRI shows destruction of two adjacent thoracic vertebral bodies and the disc between them, with a paravertebral abscess compressing the cord. What is the best management?', '["Anti-TB therapy alone, without surgery", "Radiotherapy to the spine", "IV flucloxacillin for 6 weeks only", "Anti-TB therapy (about 12 months) plus surgical decompression for the cord compression", "Bed rest and analgesia"]', 3, 3, '## Spinal TB (Pott disease)

```flow
Haematogenous spread -> anterior vertebral body -> DISC SPACE -> next vertebra
 -> thoracolumbar commonest
 -> back pain, gibbus (kyphosis), COLD (paravertebral/psoas) ABSCESS
 -> paraplegia from compression
 -> MRI; biopsy for AFB culture/GeneXpert, histology (granulomas)
 -> anti-TB drugs (2HRZE + 7 to 10 HR, total about 9 to 12 months)
 -> SURGERY: neurological deficit, instability, large abscess, no response
```

| TB spine | Pyogenic discitis | Metastasis |
|---|---|---|
| Slow, multilevel, large cold abscess | Acute, febrile, high CRP | DISC SPARED, pedicles |

> Key point: spinal TB with cord compression needs prolonged anti-TB therapy plus surgical decompression.', '{"0": "Drugs alone are slow to relieve an abscess already compressing the cord with leg weakness.\n\n**Would be correct if** she had spinal TB with back pain but no neurological deficit, instability or large abscess.", "1": "Radiotherapy treats malignant cord compression, not TB.\n\n**Would be correct if** MRI showed metastatic collapse with sparing of the disc in a patient with known breast cancer.", "2": "Flucloxacillin treats staphylococcal discitis, which is acute and febrile.\n\n**Would be correct if** biopsy grew Staphylococcus aureus in an IV drug user with acute fever.", "4": "Cord compression needs active treatment to save leg function.\n\n**Would be correct if** she had simple mechanical back pain without red flags."}'),
  ('MED-0397', 'Medicine', 'Infectious diseases', 'Penicillin allergy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old man needs treatment for community-acquired pneumonia. He reports that amoxicillin caused throat swelling, wheeze and collapse needing adrenaline 5 years ago. Which statement about his antibiotic choice is correct?', '["Give co-amoxiclav because it differs from amoxicillin", "Avoid all penicillins; use a non-beta-lactam (e.g. doxycycline or clarithromycin), and avoid cephalosporins unless specialist-advised", "Give flucloxacillin, which is not a true penicillin", "Give amoxicillin with an antihistamine", "Give piperacillin-tazobactam as it is safe in allergy"]', 1, 1, '## Penicillin allergy

| Reaction | Type | Action |
|---|---|---|
| ANAPHYLAXIS, angioedema, urticaria within 1 h | IgE (type I) | AVOID ALL PENICILLINS; avoid cephalosporins and carbapenems unless advised |
| Minor rash days later, non-urticarial | Usually non-IgE | Cephalosporins often acceptable |
| Diarrhoea, nausea | Side effect, not allergy | Penicillin can be used |
| SJS/TEN, DRESS | Severe delayed | Avoid all beta-lactams |

Penicillins include amoxicillin, co-amoxiclav, flucloxacillin, piperacillin, benzylpenicillin.

> Key point: a history of penicillin anaphylaxis means avoiding every penicillin (including co-amoxiclav, flucloxacillin and piperacillin).', '{"0": "Co-amoxiclav contains amoxicillin.\n\n**Would be correct if** his only reaction had been diarrhoea (an intolerance, not allergy).", "2": "Flucloxacillin is a penicillin and can trigger anaphylaxis.\n\n**Would be correct if** he had no penicillin allergy and needed staphylococcal cover.", "3": "Antihistamines do not prevent anaphylaxis.\n\n**Would be correct if** he had been formally de-labelled after negative allergy testing and challenge.", "4": "Piperacillin is a penicillin.\n\n**Would be correct if** he had no allergy and needed broad hospital-acquired cover."}'),
  ('MED-0398', 'Medicine', 'Infectious diseases', 'Gentamicin monitoring', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old woman with urosepsis is given once-daily IV gentamicin. Her eGFR is 40. A level taken 6 to 14 hours after the first dose falls above the line on the Hartford nomogram. What should be done?', '["Extend the dosing interval (e.g. to every 36 or 48 hours) as the nomogram directs", "Increase the dose and keep it once daily", "Give the next dose early", "Ignore the level because she is improving", "Add IV vancomycin"]', 0, 0, '## Aminoglycoside monitoring

```flow
Once-daily gentamicin (about 5 to 7 mg/kg, ideal/adjusted weight)
 -> level 6 to 14 h post-dose -> HARTFORD NOMOGRAM
    -> sets interval: 24, 36 or 48 h
    -> above the 48 h line -> stop, recheck, seek advice
 -> toxicity: NEPHROTOXIC (acute tubular necrosis), OTOTOXIC
    (vestibular + cochlear, often irreversible), neuromuscular block
 -> risk: elderly, CKD, loop diuretics, vancomycin, long courses
 -> review daily; switch to oral by 72 h if possible
```

> Key point: a high gentamicin level means extending the dosing interval to avoid kidney and ear toxicity.', '{"1": "A higher dose with a high level worsens toxicity.\n\n**Would be correct if** the level were very low and she had a high volume of distribution, under specialist advice.", "2": "Giving the next dose earlier raises levels further.\n\n**Would be correct if** she had very high clearance (e.g. young burns patient) with an undetectable level.", "3": "Improvement does not protect the kidneys and inner ear from accumulation.\n\n**Would be correct if** the level were within the 24 h interval range.", "4": "Vancomycin adds nephrotoxicity and is not needed for Gram-negative urosepsis.\n\n**Would be correct if** she had MRSA bacteraemia."}'),
  ('MED-0399', 'Medicine', 'Infectious diseases', 'Needlestick exposure to hepatitis B', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A house officer sustains a deep needlestick injury from a patient known to be HBsAg-positive. She has never been vaccinated against hepatitis B. HIV and HCV tests on the source are negative. What is the correct prophylaxis?', '["Hepatitis B vaccine only, starting next month", "Tenofovir-based HIV PEP for 28 days", "Hepatitis B immunoglobulin alone", "No prophylaxis; test her in 6 months", "Hepatitis B immunoglobulin plus an accelerated course of hepatitis B vaccine, as soon as possible"]', 0, 4, '## Hepatitis B after exposure

| Her status | Source HBsAg positive |
|---|---|
| UNVACCINATED | HBIG + ACCELERATED VACCINE (0, 1, 2, 12 months) |
| Vaccinated, known responder (anti-HBs over 10) | Booster dose |
| Known NON-RESPONDER | HBIG x2 (1 month apart) |

```flow
Needlestick -> wash, encourage bleeding, report
 -> source testing (HBV, HCV, HIV) with consent
 -> HBV: within 48 h ideally (up to 7 days)
 -> HIV PEP within 72 h if source HIV positive/high risk
 -> HCV: no PEP; follow-up testing (PCR, antibody) for early treatment
```

Transmission risk by needlestick: HBV about 30%, HCV 3%, HIV 0.3%.

> Key point: an unvaccinated person exposed to HBsAg-positive blood needs HBIG plus an accelerated vaccine course straight away.', '{"0": "Delaying vaccine and omitting HBIG leaves her unprotected during a high-risk window.\n\n**Would be correct if** she had a low-risk exposure to a source of unknown status and was starting routine vaccination.", "1": "The source is HIV-negative, so HIV PEP is not indicated.\n\n**Would be correct if** the source were HIV-positive with a detectable viral load.", "2": "HBIG alone gives short protection; vaccine gives lasting immunity.\n\n**Would be correct if** she were a known vaccine non-responder (HBIG twice).", "3": "Waiting allows infection that prophylaxis could prevent.\n\n**Would be correct if** she had documented anti-HBs over 100 mIU/mL from previous vaccination."}'),
  ('MED-0400', 'Medicine', 'Infectious diseases', 'Rhinocerebral mucormycosis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old man with poorly controlled diabetes, admitted in DKA, develops facial pain, swelling around the right eye, nasal discharge and a black eschar on the nasal turbinate and palate. CT shows sinus opacification with bone erosion. What is the best management?', '["Urgent surgical debridement plus IV liposomal amphotericin B, and correct the DKA", "Oral fluconazole", "IV voriconazole alone", "Nasal decongestants and oral co-amoxiclav", "Oral itraconazole for 3 months"]', 0, 0, '## Mucormycosis

```flow
Rhizopus / Mucor (broad, ribbon-like, ASEPTATE hyphae, right-angle branching)
 -> risk: DKA (acidosis + iron availability), neutropenia, steroids,
    deferoxamine, (COVID-19 era steroid use)
 -> angioinvasion -> tissue necrosis
 -> rhinocerebral: facial pain, proptosis, BLACK ESCHAR on palate/turbinates,
    cavernous sinus thrombosis
 -> EMERGENCY: SURGICAL DEBRIDEMENT + LIPOSOMAL AMPHOTERICIN B
    + reverse risk (correct DKA, cut steroids)
 -> step-down: posaconazole or isavuconazole
```

Voriconazole does NOT cover mucor (it covers Aspergillus).

> Key point: black necrotic eschar in a ketoacidotic diabetic = mucormycosis: debridement plus amphotericin B and correction of DKA.', '{"1": "Fluconazole has no activity against Mucorales.\n\n**Would be correct if** he had oral or oesophageal candidiasis.", "2": "Voriconazole covers Aspergillus but not Mucor, and surgery is needed.\n\n**Would be correct if** a neutropenic patient had invasive aspergillosis with halo-sign nodules.", "3": "This is invasive fungal disease, not simple sinusitis.\n\n**Would be correct if** he had acute bacterial sinusitis lasting over 10 days.", "4": "Itraconazole is too weak and slow for angioinvasive mucormycosis.\n\n**Would be correct if** he had chronic pulmonary aspergillosis or onychomycosis."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0381' AND 'MED-0400';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 400) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 400);

-- Replace two round-two questions that repeated round-one topics (PCP, C. difficile) with new topics. Answer keys are unchanged.
UPDATE questions SET topic='Aspergilloma', stem='A 45-year-old man treated for pulmonary TB 8 years ago has recurrent small haemoptysis. He is otherwise well, sputum is negative for AFB on three samples, and chest X-ray shows a rounded opacity inside a left upper lobe cavity with a crescent of air around it that moves when he lies down. Aspergillus IgG is strongly positive. What is the most likely diagnosis?', options='["Relapse of pulmonary TB", "Allergic bronchopulmonary aspergillosis", "Invasive pulmonary aspergillosis", "Squamous cell lung cancer", "Aspergilloma (fungal ball) in an old TB cavity"]', why='## Aspergillus and the lung

| Form | Host | Features |
|---|---|---|
| ASPERGILLOMA | Old CAVITY (TB, sarcoid) | Mobile ball, AIR CRESCENT, haemoptysis, high Aspergillus IgG |
| Chronic cavitary aspergillosis | COPD, old TB | Enlarging cavities, weight loss |
| ABPA | Asthma, cystic fibrosis | Wheeze, eosinophilia, high IgE, central bronchiectasis |
| INVASIVE | NEUTROPENIA, transplant | Fever, nodules with HALO sign, angioinvasion |

```flow
Aspergilloma
 -> asymptomatic: observe
 -> haemoptysis: tranexamic acid, BRONCHIAL ARTERY EMBOLISATION
 -> recurrent/major bleeding and fit: SURGICAL RESECTION
 -> antifungals (itraconazole) for chronic cavitary disease
```

> Key point: a mobile ball with an air crescent in an old TB cavity is an aspergilloma; haemoptysis is its main danger.', wrong='{"0": "TB relapse causes fever, weight loss and positive sputum, not a mobile ball in a cavity.\n\n**Would be correct if** he had night sweats, weight loss and sputum smear positive for AFB.", "1": "ABPA occurs in asthma or CF with wheeze, eosinophilia and high IgE.\n\n**Would be correct if** he had poorly controlled asthma, eosinophilia and central bronchiectasis.", "2": "Invasive aspergillosis occurs in severe immunosuppression, with fever and halo-sign nodules.\n\n**Would be correct if** he were neutropenic after chemotherapy with fever not responding to antibiotics.", "3": "Cancer can cavitate but does not form a mobile ball with an air crescent.\n\n**Would be correct if** a smoker had a thick-walled irregular cavitating mass and hypercalcaemia."}', updated_at=unixepoch()*1000 WHERE id='MED-0268' AND answer_key=4;
UPDATE questions SET topic='Small intestinal bacterial overgrowth', stem='A 60-year-old woman with long-standing systemic sclerosis has bloating, watery diarrhoea and weight loss. B12 is low but folate is high. Coeliac serology and faecal elastase are normal. A glucose hydrogen breath test shows an early rise in breath hydrogen. What is the best treatment?', options='["Gluten-free diet", "Pancreatic enzyme replacement", "A course of antibiotics such as rifaximin", "Oral budesonide", "Loperamide as the only treatment"]', why='## Small intestinal bacterial overgrowth (SIBO)

```flow
Stasis or reduced clearance of small bowel
 -> causes: SCLERODERMA, diabetic autonomic neuropathy, blind loops after
    surgery, strictures (Crohn), diverticula, PPIs, hypochlorhydria
 -> bacteria deconjugate bile salts (fat malabsorption)
    and CONSUME B12 (low B12)
    and MAKE FOLATE (high folate)
 -> bloating, diarrhoea, weight loss
 -> glucose or lactulose HYDROGEN BREATH TEST, or jejunal aspirate culture
 -> RIFAXIMIN (or metronidazole, co-amoxiclav), treat cause, replace B12
```

> Key point: low B12 with high folate and bloating in a patient with gut dysmotility suggests SIBO; treat with antibiotics such as rifaximin.', wrong='{"0": "Coeliac serology is normal, so a gluten-free diet is not indicated.\n\n**Would be correct if** she had positive tTG antibodies and villous atrophy on biopsy.", "1": "Faecal elastase is normal, so the pancreas is working.\n\n**Would be correct if** she had steatorrhoea with low faecal elastase from chronic pancreatitis.", "3": "Budesonide treats microscopic colitis and Crohn disease.\n\n**Would be correct if** colonic biopsies showed a thickened collagen band.", "4": "Loperamide slows transit and may worsen overgrowth; it treats symptoms only.\n\n**Would be correct if** she had functional diarrhoea (IBS-D) with normal tests."}', updated_at=unixepoch()*1000 WHERE id='MED-0293' AND answer_key=2;
