-- PGET Paper II and FCPS Part 1: Medicine, Infectious diseases, 20 questions (MED-0141 to MED-0160).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0141', 'Medicine', 'Infectious diseases', 'XDR typhoid fever', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 14-year-old boy in Karachi has 9 days of stepwise rising fever, headache, abdominal pain and constipation. Pulse is 84 at 39.8 °C. Blood culture grows Salmonella Typhi resistant to ampicillin, chloramphenicol, co-trimoxazole, fluoroquinolones and ceftriaxone. He is not vomiting and has no complications. What is the most appropriate oral treatment?', '["Ciprofloxacin", "Azithromycin", "Cefixime", "Co-trimoxazole", "Chloramphenicol"]', 1, 1, '## Enteric fever in Pakistan

```flow
Salmonella Typhi/Paratyphi: faeco-oral
   -> week 1: rising fever, RELATIVE BRADYCARDIA, headache, constipation
   -> week 2: rose spots, hepatosplenomegaly, coated tongue
   -> week 3: complications: ILEAL PERFORATION, GI bleeding,
      encephalopathy, myocarditis
   Diagnosis: BLOOD CULTURE (best in week 1); bone marrow culture most
   sensitive; Widal unreliable
   Pakistan XDR strain (Sindh, since 2016):
   resistant to first-line drugs + FQs + 3rd-generation cephalosporins
   => UNCOMPLICATED XDR: oral AZITHROMYCIN 10 to 20 mg/kg (7 days)
   => COMPLICATED / severe XDR: IV MEROPENEM (+/- azithromycin)
   => prevention: Typbar-TCV conjugate vaccine, clean water
```

> Key point: uncomplicated XDR typhoid in Pakistan is treated with oral azithromycin; severe or complicated cases need IV meropenem.', '{"0": "This strain is resistant to fluoroquinolones.\n\n**Would be correct if** the isolate were fluoroquinolone-sensitive, as in many non-XDR cases outside Pakistan.", "2": "Cefixime is a third-generation cephalosporin; XDR strains produce ESBL (CTX-M-15) and are resistant.\n\n**Would be correct if** the isolate were MDR but ceftriaxone-sensitive, when oral cefixime is a reasonable step-down.", "3": "Co-trimoxazole is a first-line drug the XDR strain resists.\n\n**Would be correct if** the organism were fully sensitive to first-line agents.", "4": "Chloramphenicol is also resisted and causes marrow aplasia.\n\n**Would be correct if** a sensitive strain were being treated in a setting where no safer drug was available."}'),
  ('MED-0142', 'Medicine', 'Infectious diseases', 'Dengue with warning signs', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old man in Lahore has had fever for 5 days. The fever has just settled but he now has persistent vomiting, abdominal pain, tender hepatomegaly and gum bleeding. Haematocrit has risen from 40% to 49% while platelets have fallen to 28 x 10^9/L. Blood pressure is 110/80 mmHg. NS1 was positive on day 2. What is the most appropriate management?', '["Platelet transfusion to keep platelets over 50", "Oral fluids at home and paracetamol, review in 3 days", "Admit for IV isotonic crystalloid guided by haematocrit and vital signs", "IV methylprednisolone", "Ibuprofen for fever and pain, and oral fluids"]', 2, 2, '## Dengue phases

```flow
FEBRILE (days 1 to 3): high fever, retro-orbital pain, myalgia, rash
   -> NS1 antigen positive
CRITICAL (around defervescence, days 3 to 7): PLASMA LEAK
   WARNING SIGNS: abdominal pain, persistent vomiting, mucosal bleeding,
   lethargy, liver over 2 cm, fluid accumulation,
   RISING HAEMATOCRIT with FALLING PLATELETS
   -> ADMIT -> IV crystalloid 5 to 7 mL/kg/h, then taper
      (titrate by Hct, urine output, pulse, BP)
   -> SHOCK (narrow pulse pressure 20 or less) -> 10 to 20 mL/kg bolus
RECOVERY: reabsorption -> watch for FLUID OVERLOAD
```

| Avoid | Why |
|---|---|
| NSAIDs, aspirin, IM injections | Bleeding |
| Prophylactic platelets | No benefit; given only for significant bleeding |
| Steroids | No proven benefit |

> Key point: dengue with warning signs (rising haematocrit, falling platelets, abdominal pain, vomiting) needs admission and careful IV crystalloid titrated to haematocrit.', '{"0": "Prophylactic platelet transfusion does not prevent bleeding or shorten illness and can cause fluid overload.\n\n**Would be correct if** he had severe active bleeding (e.g. major GI bleed) with very low platelets.", "1": "He has warning signs of plasma leak and needs admission.\n\n**Would be correct if** he were in the febrile phase without warning signs, eating and drinking, with a stable haematocrit.", "3": "Steroids have no proven benefit in dengue.\n\n**Would be correct if** this were a steroid-responsive condition such as tuberculous meningitis.", "4": "NSAIDs increase bleeding risk in dengue.\n\n**Would be correct if** this were a simple viral fever with normal platelets where dengue had been excluded."}'),
  ('MED-0143', 'Medicine', 'Infectious diseases', 'Severe falciparum malaria', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man returned from Sudan 2 weeks ago. He has fever, confusion (GCS 12), jaundice and dark urine. Thick and thin films show Plasmodium falciparum with 8% parasitaemia. Glucose is 3.5 mmol/L and creatinine 280 micromol/L. What is the treatment of choice?', '["Oral chloroquine", "Oral artemether-lumefantrine", "Primaquine", "Oral doxycycline alone", "Intravenous artesunate"]', 0, 4, '## Falciparum malaria

| SEVERE if any | |
|---|---|
| Impaired consciousness, seizures | Cerebral malaria |
| Parasitaemia over 2% (non-immune) to 10% | |
| Hypoglycaemia, acidosis, lactate over 5 | |
| AKI, jaundice, severe anaemia (Hb under 7) | |
| Shock, pulmonary oedema/ARDS, bleeding/DIC | |
| Haemoglobinuria (blackwater fever) | |

```flow
SEVERE -> IV ARTESUNATE 2.4 mg/kg at 0, 12, 24 h then daily
   (faster parasite clearance and lower mortality than quinine:
    SEAQUAMAT, AQUAMAT)
   -> switch to full oral ACT once able to eat (at least 24 h IV)
   -> check glucose often; ICU; monitor for delayed haemolysis
UNCOMPLICATED -> oral ACT (artemether-lumefantrine)
VIVAX/OVALE -> chloroquine (where sensitive) or ACT
   + PRIMAQUINE for liver hypnozoites (check G6PD)
```

> Key point: severe falciparum malaria is treated with IV artesunate, followed by a full oral artemisinin combination once the patient can eat.', '{"0": "Falciparum is widely chloroquine-resistant, and oral treatment is inadequate for severe disease.\n\n**Would be correct if** he had uncomplicated P. vivax malaria acquired in a chloroquine-sensitive area.", "1": "Oral ACT is for uncomplicated malaria; he has cerebral and renal involvement.\n\n**Would be correct if** he were alert, eating, with parasitaemia under 2% and no severe features, or after 24 h of IV artesunate.", "2": "Primaquine kills liver hypnozoites of vivax and ovale and gametocytes; it does not treat severe blood-stage infection.\n\n**Would be correct if** he had recovered from P. vivax infection and needed radical cure (after checking G6PD).", "3": "Doxycycline is a slow-acting partner drug or prophylactic, not monotherapy for severe malaria.\n\n**Would be correct if** a traveller needed malaria chemoprophylaxis for a trip to a chloroquine-resistant area."}'),
  ('MED-0144', 'Medicine', 'Infectious diseases', 'Brucellosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old dairy farmer from rural Punjab has 6 weeks of undulant fever, drenching sweats with a sour smell, low back pain and weight loss. He drinks unpasteurised milk. Blood cultures grow a small Gram-negative coccobacillus after prolonged incubation. MRI shows lumbar spondylitis. What is the recommended treatment?', '["Amoxicillin for 7 days", "Ceftriaxone for 5 days", "Doxycycline plus rifampicin (or doxycycline plus an aminoglycoside), for at least 3 months for spondylitis", "Doxycycline alone for 7 days", "Isoniazid, rifampicin, pyrazinamide and ethambutol"]', 2, 2, '## Brucellosis

```flow
Brucella melitensis (goats, sheep), abortus (cattle)
   -> unpasteurised dairy, contact with animals/placentas, lab workers
   -> UNDULANT fever, sweats, arthralgia, hepatosplenomegaly
   -> FOCAL: SACROILIITIS, SPONDYLITIS (lumbar), orchitis,
      endocarditis (main cause of death), neurobrucellosis
   Diagnosis: blood culture (tell the lab: hazard), serology (SAT, Coombs)
   => uncomplicated: DOXYCYCLINE 6 weeks + RIFAMPICIN 6 weeks
      (or + streptomycin/gentamicin first 2 to 3 weeks)
   => spondylitis: doxycycline + aminoglycoside/rifampicin
      for at least 12 weeks
   => endocarditis: triple therapy + often valve surgery
   => children under 8 / pregnancy: co-trimoxazole + rifampicin
```

Monotherapy and short courses lead to relapse.

> Key point: brucellosis is treated with combination therapy (doxycycline plus rifampicin or an aminoglycoside), at least 6 weeks, and 3 months or more for spondylitis.', '{"0": "Brucella is intracellular; beta-lactams do not work and a short course relapses.\n\n**Would be correct if** this were streptococcal pharyngitis or uncomplicated community-acquired pneumonia.", "1": "Ceftriaxone alone has poor intracellular activity and is not recommended.\n\n**Would be correct if** this were enteric fever sensitive to ceftriaxone.", "3": "Short-course monotherapy has high relapse rates.\n\n**Would be correct if** this were early Lyme disease, rickettsial infection or uncomplicated chlamydia (7 days of doxycycline).", "4": "This is TB treatment; spinal TB (Pott disease) is a key differential but culture grew Brucella.\n\n**Would be correct if** biopsy of the spine showed caseating granulomas with acid-fast bacilli."}'),
  ('MED-0145', 'Medicine', 'Infectious diseases', 'Pulmonary tuberculosis treatment', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old man has 2 months of cough, fever, night sweats and weight loss. Sputum smear shows acid-fast bacilli and GeneXpert MTB/RIF detects M. tuberculosis with no rifampicin resistance. HIV test is negative. Which regimen is standard?', '["6 months of isoniazid alone", "2 months of isoniazid, rifampicin, pyrazinamide and ethambutol, then 4 months of isoniazid and rifampicin", "2 months of isoniazid and rifampicin only", "Bedaquiline, linezolid and pretomanid for 6 months", "Streptomycin alone for 1 month"]', 1, 1, '## Drug-sensitive TB

```flow
Diagnosis: sputum smear, culture, GeneXpert (also detects RIFAMPICIN
resistance, a marker for MDR-TB)
   => 2 HRZE / 4 HR (6 months) with pyridoxine; directly observed therapy
   => CNS TB: 12 months + steroids; bone: 6 to 12 months
   => notify; screen household contacts
   => MDR-TB (rifampicin resistant): BPaL(M) 6 months
```

| Drug | Main toxicity |
|---|---|
| Isoniazid (H) | Peripheral neuropathy (give PYRIDOXINE), hepatitis |
| Rifampicin (R) | Orange secretions, HEPATITIS, enzyme INDUCER (pill, warfarin) |
| Pyrazinamide (Z) | Hepatitis, GOUT (hyperuricaemia) |
| Ethambutol (E) | OPTIC NEURITIS (red-green colour vision; check acuity) |

> Key point: drug-sensitive pulmonary TB is treated with 2 months of HRZE followed by 4 months of HR.', '{"0": "Isoniazid alone treats latent TB; monotherapy for active TB breeds resistance.\n\n**Would be correct if** he had LATENT TB (positive IGRA, normal chest X-ray, no symptoms), as isoniazid for 6 to 9 months is an option.", "2": "Two drugs for 2 months is far too short and too weak for active disease.\n\n**Would be correct if** this described the shorter 3-month isoniazid-rifampicin regimen (3HR) for LATENT TB.", "3": "BPaL(M) is for rifampicin-resistant (MDR) TB.\n\n**Would be correct if** GeneXpert had shown rifampicin resistance.", "4": "Streptomycin monotherapy is obsolete and causes resistance.\n\n**Would be correct if** this were plague or tularaemia, where streptomycin (or gentamicin) is an effective first-line drug."}'),
  ('MED-0146', 'Medicine', 'Infectious diseases', 'Tuberculous meningitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old woman has 3 weeks of headache, low-grade fever, vomiting and increasing confusion. She has a left sixth nerve palsy. CSF shows lymphocytes 250/microL, protein 2.8 g/L, glucose 1.2 mmol/L (blood 6.0) and a fibrin web on standing. MRI shows basal meningeal enhancement and hydrocephalus. In addition to anti-TB drugs, what improves survival?', '["Intrathecal amphotericin", "IV aciclovir", "Stopping anti-TB drugs until culture is positive", "Dexamethasone (adjunctive corticosteroids)", "Ceftriaxone alone"]', 3, 3, '## TB meningitis

```flow
Subacute (weeks): headache, fever, confusion, CRANIAL NERVE palsies
(VI commonest), basal exudate -> HYDROCEPHALUS, vasculitis -> infarcts
   CSF: LYMPHOCYTES, VERY HIGH protein, LOW glucose (ratio under 0.5),
        fibrin web/cobweb clot; AFB smear insensitive; GeneXpert Ultra
   => START TREATMENT ON SUSPICION (delay worsens outcome)
      2 months HRZE + 10 months HR (12 months total)
   => + DEXAMETHASONE for 6 to 8 weeks (taper): reduces death
   => hydrocephalus -> VP shunt or external drain
   => watch for hyponatraemia, paradoxical reactions (IRIS in HIV)
```

| CSF | TB | Bacterial | Viral | Cryptococcal |
|---|---|---|---|---|
| Cells | Lymphocytes | Neutrophils | Lymphocytes | Lymphocytes |
| Protein | VERY high | High | Mildly high | High |
| Glucose | Low | Low | Normal | Low |

> Key point: TB meningitis is treated with 12 months of anti-TB drugs plus adjunctive dexamethasone, which reduces death.', '{"0": "Amphotericin treats cryptococcal meningitis, diagnosed by India ink or cryptococcal antigen in an immunocompromised patient.\n\n**Would be correct if** she were HIV-positive with a positive CSF cryptococcal antigen (IV amphotericin with flucytosine; intrathecal only in refractory cases).", "1": "Aciclovir treats HSV encephalitis, which is acute with normal glucose and temporal lobe changes.\n\n**Would be correct if** she had acute fever, personality change and seizures with temporal lobe changes on MRI.", "2": "Delaying treatment in TB meningitis increases death and disability; culture takes weeks.\n\n**Would be correct if** the suspicion of TB were low and the patient stable, such as in suspected latent infection awaiting results.", "4": "Ceftriaxone treats bacterial meningitis, which has neutrophils and an acute course.\n\n**Would be correct if** CSF showed a neutrophil pleocytosis with Gram-positive diplococci."}'),
  ('MED-0147', 'Medicine', 'Infectious diseases', 'Starting antiretroviral therapy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old man is newly diagnosed with HIV. CD4 count is 420 cells/microL, he has no opportunistic infection, and hepatitis B surface antigen is negative. When should antiretroviral therapy be started?', '["Only when CD4 falls below 200", "Delay ART for 4 to 6 weeks, then start", "As soon as possible, ideally within days (same-day if ready), regardless of CD4 count", "Only after an AIDS-defining illness", "Give tenofovir-emtricitabine alone as pre-exposure prophylaxis (PrEP)"]', 2, 2, '## Treat all

```flow
Any confirmed HIV -> START ART, regardless of CD4 (START, TEMPRANO trials)
   -> reduces AIDS, serious non-AIDS events and death
   -> undetectable viral load = UNTRANSMITTABLE (U = U)
   First-line (WHO): TENOFOVIR + LAMIVUDINE + DOLUTEGRAVIR (TLD)
   Before starting: CD4, viral load, HBV/HCV, creatinine, TB screen,
   cryptococcal antigen if CD4 under 200
   EXCEPTIONS (delay to avoid fatal IRIS):
      CRYPTOCOCCAL meningitis -> delay 4 to 6 weeks
      TB meningitis -> delay 4 to 8 weeks
      (pulmonary TB: start within 2 weeks if CD4 under 50, else 8 weeks)
   Prophylaxis: co-trimoxazole if CD4 under 200 (PJP, toxoplasma)
```

> Key point: antiretroviral therapy is offered to everyone with HIV as soon as possible, regardless of CD4; only cryptococcal and TB meningitis justify a deliberate delay.', '{"0": "CD4 thresholds were abandoned after trials showed benefit from early treatment.\n\n**Would be correct if** the question were about starting co-trimoxazole PJP prophylaxis, which is given when CD4 is under 200.", "1": "He has no opportunistic infection, so there is no reason to delay; every week untreated adds risk.\n\n**Would be correct if** he had cryptococcal meningitis, where starting ART in the first weeks increased deaths from IRIS (COAT trial).", "3": "Waiting for AIDS increases death and transmission.\n\n**Would be correct if** the question were about the definition of AIDS (CD4 under 200 or an AIDS-defining illness), not the timing of ART.", "4": "PrEP is two drugs for HIV-NEGATIVE people; in established infection it is inadequate and breeds resistance.\n\n**Would be correct if** he were HIV-negative with a high-risk partner, as PrEP prevents infection."}'),
  ('MED-0148', 'Medicine', 'Infectious diseases', 'Pneumocystis pneumonia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 38-year-old man with untreated HIV (CD4 40 cells/microL) has 3 weeks of progressive breathlessness and dry cough. Oxygen saturation drops from 93% to 84% on walking. PaO2 on air is 8.1 kPa. Chest X-ray shows bilateral perihilar interstitial shadowing. Induced sputum PCR is positive for Pneumocystis jirovecii. What is the best treatment?', '["High-dose co-trimoxazole alone", "Fluconazole", "Amoxicillin and clarithromycin", "High-dose co-trimoxazole plus prednisolone", "Start ART today and give no specific treatment"]', 3, 3, '## Pneumocystis pneumonia (PJP)

```flow
HIV with CD4 under 200 (or steroids, transplant, chemo)
   -> subacute breathlessness, DRY cough, fever
   -> EXERCISE DESATURATION (classic), often normal chest exam
   -> CXR: bilateral perihilar ground-glass (may be normal);
      PNEUMOTHORAX risk
   -> diagnosis: induced sputum/BAL (PCR, silver stain), beta-D-glucan
   => HIGH-DOSE CO-TRIMOXAZOLE (IV or oral) 21 days
   => + PREDNISOLONE if PaO2 under 9.3 kPa (70 mmHg) or A-a gradient
      over 4.7 kPa: reduces death and ventilation
   => alternatives: primaquine + clindamycin, atovaquone, pentamidine
   => start ART within 2 weeks; then secondary prophylaxis until CD4 over 200
```

> Key point: PJP with hypoxia (PaO2 under 9.3 kPa) is treated with high-dose co-trimoxazole plus prednisolone.', '{"0": "Co-trimoxazole is right, but with PaO2 under 9.3 kPa adding steroids reduces mortality.\n\n**Would be correct if** his PaO2 were 11 kPa with only mild disease.", "1": "Pneumocystis lacks ergosterol in its membrane, so azoles do not work.\n\n**Would be correct if** he had oral or oesophageal candidiasis, or cryptococcal maintenance therapy.", "2": "These cover typical and atypical bacterial pneumonia, not Pneumocystis.\n\n**Would be correct if** he had community-acquired lobar pneumonia with productive cough and a high CD4.", "4": "ART without treating PJP leaves a life-threatening infection untreated, and early ART may provoke IRIS.\n\n**Would be correct if** he had no active opportunistic infection, when ART is started at once."}'),
  ('MED-0149', 'Medicine', 'Infectious diseases', 'Necrotising fasciitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old man with diabetes has a red, swollen thigh after a small abrasion 2 days ago. The pain is far worse than the visible skin changes suggest. There is crepitus, dusky skin and blisters. He is febrile, pulse 124, BP 88/54 mmHg. What is the most important treatment?', '["Oral flucloxacillin and review in 48 hours", "Urgent surgical debridement with broad-spectrum IV antibiotics including clindamycin", "IV antibiotics alone and an MRI tomorrow", "Elevate the leg and apply warm compresses", "Incision and drainage under local anaesthetic in clinic"]', 1, 1, '## Necrotising soft tissue infection

| Clue | |
|---|---|
| Pain OUT OF PROPORTION to skin findings | Earliest sign |
| Rapid spread, skin anaesthesia, bullae, dusky/black skin | Late |
| Crepitus (gas) | Type I (polymicrobial) or clostridial |
| Shock, high CRP, low sodium (LRINEC score) | |

```flow
Type I: polymicrobial (diabetes, perineum = Fournier gangrene)
Type II: Group A Strep (+/- S. aureus), healthy people, toxic shock
   => SURGEON NOW: radical DEBRIDEMENT (diagnostic + therapeutic),
      repeat look within 24 h; delay is the main cause of death
   => IV broad-spectrum: e.g. piperacillin-tazobactam (or meropenem)
      + CLINDAMYCIN (stops toxin synthesis) +/- vancomycin (MRSA)
   => sepsis resuscitation, ICU; IVIG in streptococcal toxic shock
```

Imaging must not delay surgery.

> Key point: necrotising fasciitis is a surgical emergency: immediate debridement plus broad-spectrum IV antibiotics including clindamycin.', '{"0": "Oral antibiotics for a patient in septic shock with necrotising infection are dangerously inadequate.\n\n**Would be correct if** this were mild uncomplicated cellulitis without systemic features.", "2": "Antibiotics cannot penetrate necrotic tissue; delaying surgery for imaging increases mortality.\n\n**Would be correct if** this were cellulitis with suspected underlying OSTEOMYELITIS in a stable patient.", "3": "Supportive measures alone allow rapid progression and death.\n\n**Would be correct if** used as an adjunct for uncomplicated cellulitis treated with antibiotics.", "4": "Clinic drainage is inadequate for a spreading necrotising infection in a shocked patient.\n\n**Would be correct if** he had a simple localised skin abscess without systemic illness."}'),
  ('MED-0150', 'Medicine', 'Infectious diseases', 'Sepsis bundle', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old woman with a urinary tract infection is confused, with temperature 38.9 °C, pulse 118, respiratory rate 26, BP 84/50 mmHg and lactate 4.6 mmol/L. Which set of actions should be completed within the first hour?', '["Wait for urine culture before antibiotics", "Oral antibiotics and recheck in 4 hours", "IV albumin as the first resuscitation fluid with no antibiotics until a source is proven", "IV hydrocortisone as first-line before fluids", "Blood cultures, IV broad-spectrum antibiotics, 30 mL/kg IV crystalloid, lactate measurement, and vasopressors if hypotension persists"]', 0, 4, '## Hour-1 sepsis bundle (Surviving Sepsis Campaign)

```flow
Suspected infection + organ dysfunction (SOFA/qSOFA, NEWS2 5+)
   1. Measure LACTATE (repeat if over 2)
   2. BLOOD CULTURES before antibiotics (do not delay them)
   3. Broad-spectrum IV ANTIBIOTICS within 1 hour
   4. 30 mL/kg IV CRYSTALLOID for hypotension or lactate 4 or more
   5. VASOPRESSOR (NORADRENALINE) if MAP under 65 during/after fluids
   + source control (drain abscess, relieve obstruction: obstructed
     infected kidney -> nephrostomy)
   SEPTIC SHOCK = vasopressors for MAP 65 + lactate over 2
   despite adequate fluid
```

Hydrocortisone is added only for shock needing ongoing vasopressors.

> Key point: in sepsis, within an hour: lactate, blood cultures, IV antibiotics, 30 mL/kg crystalloid, and noradrenaline if hypotension persists.', '{"0": "Each hour''s delay in antibiotics in septic shock increases mortality.\n\n**Would be correct if** she were well with an uncomplicated UTI and no systemic features, where culture-guided treatment can follow.", "1": "Oral antibiotics are not adequate in septic shock.\n\n**Would be correct if** she had an uncomplicated lower UTI with normal observations.", "2": "Crystalloids are first-line; albumin may be added later in large-volume resuscitation. Antibiotics must not wait.\n\n**Would be correct if** she had received large volumes of crystalloid already, when albumin can be added.", "3": "Steroids are for shock that persists despite fluids and vasopressors.\n\n**Would be correct if** she remained hypotensive on escalating noradrenaline, or had known adrenal insufficiency."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0151', 'Medicine', 'Infectious diseases', 'Tetanus', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old farmer stepped on a rusty nail 10 days ago. He now has jaw stiffness, difficulty swallowing, a fixed grin and painful generalised spasms triggered by noise. He has never been vaccinated. What is the correct management?', '["Tetanus toxoid vaccine alone", "Penicillin alone and discharge", "Human tetanus immunoglobulin, wound debridement, metronidazole, benzodiazepines for spasms, and ICU care", "Neostigmine to reverse the muscle spasm", "Lumbar puncture to confirm the diagnosis before treatment"]', 2, 2, '## Tetanus

```flow
Clostridium tetani spores in a wound -> TETANOSPASMIN
   -> retrograde axonal transport to the spinal cord
   -> blocks release of GABA and glycine from inhibitory interneurons
   -> TRISMUS (lockjaw), risus sardonicus, opisthotonus,
      reflex SPASMS, autonomic instability, laryngospasm
   Diagnosis is CLINICAL
   => HUMAN TETANUS IMMUNOGLOBULIN (neutralises UNBOUND toxin;
      bound toxin is irreversible)
   => WOUND DEBRIDEMENT
   => METRONIDAZOLE (or penicillin)
   => SPASMS: benzodiazepines, magnesium; paralysis + ventilation if severe
   => quiet dark room, ICU, airway (tracheostomy)
   => TOXOID vaccination course: disease gives NO immunity
```

> Key point: tetanus is treated with human tetanus immunoglobulin, debridement, metronidazole, spasm control and ICU support, followed by vaccination.', '{"0": "The toxoid takes weeks to induce antibodies and does not neutralise toxin already present.\n\n**Would be correct if** a fully vaccinated person with a clean minor wound had their last booster over 10 years ago.", "1": "Antibiotics kill the bacteria but do not neutralise toxin, and he needs ICU care for spasms and autonomic instability.\n\n**Would be correct if** this were a simple infected wound without tetanus features.", "3": "Neostigmine increases acetylcholine at the neuromuscular junction and would worsen spasms.\n\n**Would be correct if** reversing non-depolarising neuromuscular blockade after anaesthesia, or treating myasthenia gravis.", "4": "CSF is normal in tetanus; delaying treatment is dangerous and LP may trigger spasms.\n\n**Would be correct if** meningitis were suspected with fever and neck stiffness without trismus."}'),
  ('MED-0152', 'Medicine', 'Infectious diseases', 'Cholera rehydration', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old man during a summer outbreak has profuse painless ''rice-water'' diarrhoea. He is lethargic, with sunken eyes, very slow skin pinch, weak rapid pulse and BP 70/40 mmHg. He weighs 60 kg. What is the first priority?', '["Oral rehydration solution sips only", "Loperamide to stop the diarrhoea", "IV 5% dextrose", "Rapid IV Ringer''s lactate, 100 mL/kg within 3 hours (30 mL/kg in the first 30 minutes)", "Wait for stool culture before treatment"]', 3, 3, '## Cholera: replace losses fast

```flow
Vibrio cholerae toxin -> raised cAMP in enterocytes -> massive secretion
   -> litres of RICE-WATER stool, vomiting, no fever
   -> hypovolaemic shock, hypokalaemia, metabolic acidosis, AKI
   SEVERE dehydration (WHO plan C):
   => IV RINGER''S LACTATE 100 mL/kg over 3 h (adults):
      30 mL/kg in 30 min, then 70 mL/kg in 2.5 h
   => ORS as soon as he can drink; match ongoing losses
   => single-dose DOXYCYCLINE (or azithromycin in children/pregnancy)
      shortens illness
   => zinc in children
```

| Dehydration | Plan |
|---|---|
| None | A: ORS at home |
| Some | B: ORS 75 mL/kg over 4 h |
| Severe | C: IV Ringer''s lactate |

> Key point: severe cholera dehydration is treated with rapid IV Ringer''s lactate (100 mL/kg in 3 hours), then oral rehydration and a single antibiotic dose.', '{"0": "He is shocked and lethargic; oral fluid alone cannot keep up with losses.\n\n**Would be correct if** he had SOME dehydration (thirsty, restless, slow skin pinch) but was alert and could drink (WHO plan B).", "1": "Antimotility agents are not used in cholera; the key is replacing fluid.\n\n**Would be correct if** an adult had mild non-bloody traveller''s diarrhoea without fever.", "2": "Dextrose 5% contains no sodium and does not restore circulating volume.\n\n**Would be correct if** a patient needed maintenance free water for hypernatraemia without shock.", "4": "Severe dehydration kills within hours; diagnosis does not change initial treatment.\n\n**Would be correct if** he had mild bloody diarrhoea and was stable, where culture guides antibiotic choice."}'),
  ('MED-0153', 'Medicine', 'Infectious diseases', 'Scrub typhus', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man from northern Pakistan who works in fields has 7 days of high fever, headache, myalgia and dry cough. There is a painless black crusted lesion in his groin with tender regional lymphadenopathy. Platelets are low and transaminases raised. What is the treatment of choice?', '["Doxycycline", "Amoxicillin", "Ceftriaxone", "Metronidazole", "Artesunate"]', 0, 0, '## Rickettsial infections

| Disease | Organism | Vector | Clue |
|---|---|---|---|
| SCRUB TYPHUS | Orientia tsutsugamushi | Chigger mite | ESCHAR in groin/axilla, rural fields |
| Spotted fevers | R. conorii, R. rickettsii | Ticks | Rash on palms and soles |
| Epidemic typhus | R. prowazekii | Body louse | Crowding, war |

```flow
Fever + headache + myalgia + ESCHAR + lymphadenopathy
   +/- pneumonitis, meningoencephalitis, myocarditis, AKI
   Diagnosis: clinical; serology (IgM ELISA), PCR of eschar
   => DOXYCYCLINE 100 mg twice daily 7 days (even in children: short course safe)
   => pregnancy: AZITHROMYCIN
   => rapid defervescence within 48 h supports the diagnosis
```

Rickettsiae are intracellular: beta-lactams do not work.

> Key point: fever with an eschar after field exposure suggests scrub typhus; treat with doxycycline (azithromycin in pregnancy).', '{"1": "Beta-lactams have no activity against intracellular rickettsiae.\n\n**Would be correct if** this were streptococcal tonsillitis or community-acquired pneumonia in a healthy adult.", "2": "Ceftriaxone does not treat Orientia; leptospirosis and enteric fever are key differentials where it works.\n\n**Would be correct if** this were severe leptospirosis or sensitive enteric fever.", "3": "Metronidazole treats anaerobes and protozoa.\n\n**Would be correct if** he had amoebic liver abscess or Clostridioides difficile colitis.", "4": "Artesunate treats malaria, an important differential, but the eschar points to scrub typhus.\n\n**Would be correct if** a blood film showed Plasmodium falciparum with severe features."}'),
  ('MED-0154', 'Medicine', 'Infectious diseases', 'Diphtheria', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 6-year-old unvaccinated boy has fever, sore throat and a ''bull neck''. There is a grey adherent membrane over the tonsils that bleeds when scraped. Three days later he develops a gallop rhythm. What is the most important specific treatment, given as early as possible?', '["Antibiotics alone", "Diphtheria toxoid vaccine now as treatment", "IV dexamethasone", "Remove the membrane by scraping it off", "Diphtheria antitoxin, plus erythromycin or penicillin"]', 0, 4, '## Diphtheria

```flow
Corynebacterium diphtheriae (toxigenic, tox gene from a phage)
   -> exotoxin: ADP-ribosylates EF-2 -> stops protein synthesis
   -> local: grey PSEUDOMEMBRANE, bull neck (lymphadenopathy, oedema),
      airway obstruction
   -> systemic: MYOCARDITIS (week 1 to 2: arrhythmia, heart block, death),
      NEUROPATHY (palatal palsy, later polyneuropathy)
   => DIPHTHERIA ANTITOXIN (equine) ASAP on clinical suspicion
      (neutralises unbound toxin only)
   => ERYTHROMYCIN/AZITHROMYCIN or PENICILLIN (eradicate, stop spread)
   => ISOLATION; airway; ECG monitoring
   => contacts: swab, prophylactic antibiotics, vaccinate
   => patient: vaccinate after recovery (disease does not give immunity)
```

> Key point: diphtheria is treated with antitoxin as early as possible plus antibiotics; delay increases myocarditis and death.', '{"0": "Antibiotics stop further toxin production and spread but do not neutralise toxin already circulating.\n\n**Would be correct if** he were an asymptomatic close CONTACT or a carrier, where antibiotics alone are given.", "1": "The toxoid induces antibodies over weeks and does not treat established disease.\n\n**Would be correct if** given after recovery, or to his unvaccinated siblings as part of contact management.", "2": "Steroids are not standard diphtheria treatment.\n\n**Would be correct if** this were croup (viral laryngotracheobronchitis) with stridor.", "3": "Scraping the membrane causes bleeding and can increase toxin absorption.\n\n**Would be correct if** the question were about a removable white plaque of oral candidiasis."}'),
  ('MED-0155', 'Medicine', 'Infectious diseases', 'Infectious mononucleosis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'An 18-year-old student has fever, a very sore throat with exudative tonsils, posterior cervical lymphadenopathy and fatigue. The spleen is palpable. The blood film shows atypical lymphocytes and the heterophile antibody (Monospot) test is positive. What advice is most important?', '["Take amoxicillin for 10 days", "Start oral aciclovir", "Start prednisolone routinely", "Avoid contact sports for at least 3 to 4 weeks because of the risk of splenic rupture", "No restriction on activity is needed"]', 3, 3, '## Glandular fever (EBV)

```flow
EBV infects B cells via CD21 -> CYTOTOXIC T cells respond
   (= ATYPICAL LYMPHOCYTES on film)
   -> fever, exudative pharyngitis, POSTERIOR cervical nodes,
      splenomegaly, hepatitis, fatigue (weeks)
   -> Monospot (heterophile antibodies); EBV VCA IgM if negative/young
   => SUPPORTIVE: rest, fluids, paracetamol
   => AVOID CONTACT SPORT for 3 to 4 weeks (or until spleen normal):
      splenic rupture risk
   => STEROIDS only for airway obstruction, severe haemolysis or
      thrombocytopenia
   AMOXICILLIN/ampicillin -> widespread maculopapular RASH (not true allergy)
```

Complications: airway obstruction, splenic rupture, haemolysis (cold agglutinins), later Burkitt and Hodgkin lymphoma, nasopharyngeal carcinoma.

> Key point: in infectious mononucleosis, avoid contact sports for at least 3 to 4 weeks because of splenic rupture risk; avoid amoxicillin, which causes a rash.', '{"0": "This is viral; amoxicillin causes a characteristic rash in EBV infection.\n\n**Would be correct if** this were group A streptococcal tonsillitis (high Centor score, negative Monospot), when penicillin V is preferred.", "1": "Aciclovir does not change the course of infectious mononucleosis.\n\n**Would be correct if** this were HSV encephalitis, or shingles or chickenpox in an adult.", "2": "Steroids are reserved for complications.\n\n**Would be correct if** his tonsils were so enlarged that they threatened the airway.", "4": "Splenic rupture can occur with minor trauma in the first weeks.\n\n**Would be correct if** this were an uncomplicated viral pharyngitis without splenomegaly."}'),
  ('MED-0156', 'Medicine', 'Infectious diseases', 'Clostridioides difficile infection', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 76-year-old woman develops watery diarrhoea 6 times a day while on co-amoxiclav for pneumonia. Temperature is 38.2 °C, white count 18 x 10^9/L and creatinine is normal. Stool is positive for C. difficile toxin. There is no ileus or hypotension. What is the first-line treatment?', '["IV vancomycin", "Loperamide", "Oral metronidazole as first-line for all severities", "Immediate colectomy", "Stop co-amoxiclav if possible and give oral vancomycin (or fidaxomicin) for 10 days"]', 0, 4, '## C. difficile infection

```flow
Antibiotics (clindamycin, cephalosporins, co-amoxiclav, quinolones) + PPIs
   + elderly + hospital -> toxin A/B -> colitis (pseudomembranes)
   => STOP the causing antibiotic if possible; stop PPIs and
      antimotility drugs; isolate, SOAP-AND-WATER hand washing
      (alcohol gel does NOT kill spores)
   => FIRST EPISODE: ORAL VANCOMYCIN 125 mg 6-hourly 10 days
      or FIDAXOMICIN (fewer recurrences)
   => FULMINANT (shock, ileus, megacolon): oral vancomycin 500 mg
      + IV metronidazole; surgical review (subtotal colectomy)
   => RECURRENCE: fidaxomicin, bezlotoxumab;
      FAECAL MICROBIOTA TRANSPLANT after 2+ recurrences
```

Oral vancomycin is not absorbed, so it reaches the colon; IV vancomycin does not.

> Key point: C. difficile infection is treated with oral vancomycin or fidaxomicin, stopping the provoking antibiotic where possible.', '{"0": "IV vancomycin is not excreted into the colon and does not treat C. difficile.\n\n**Would be correct if** she had MRSA bacteraemia or line infection.", "1": "Antimotility agents risk toxic megacolon by keeping toxin in the bowel.\n\n**Would be correct if** she had simple non-infective diarrhoea, e.g. after a viral illness, without fever.", "2": "Metronidazole is now inferior and only an option for non-severe disease when vancomycin and fidaxomicin are unavailable.\n\n**Would be correct if** given IV alongside oral vancomycin in FULMINANT disease with ileus.", "3": "Surgery is reserved for fulminant colitis with perforation, toxic megacolon or failure of medical treatment.\n\n**Would be correct if** she developed toxic megacolon with shock and rising lactate despite treatment."}'),
  ('MED-0157', 'Medicine', 'Infectious diseases', 'Leptospirosis (Weil disease)', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old man waded through flood water in Karachi 10 days ago. He now has high fever, severe calf pain, conjunctival suffusion, deep jaundice and reduced urine output. Creatinine is 340 micromol/L, bilirubin 280 micromol/L, and transaminases only mildly raised. What is the most likely diagnosis and treatment?', '["Severe leptospirosis; IV penicillin or ceftriaxone", "Hepatitis A; supportive care only", "Dengue; IV fluids alone", "Falciparum malaria; IV artesunate", "Acute viral hepatitis E; supportive care"]', 0, 0, '## Leptospirosis

```flow
Leptospira interrogans in rat urine -> floods, sewers, farming
   -> enters via cuts or mucosa
   PHASE 1 (septicaemic): fever, headache, CALF MYALGIA,
      CONJUNCTIVAL SUFFUSION (red eyes without discharge)
   PHASE 2 (immune): aseptic meningitis, uveitis
   WEIL DISEASE (severe): JAUNDICE + AKI + bleeding +/- pulmonary haemorrhage
      bilirubin very high but transaminases only MILDLY raised
      (cholestasis, not hepatocyte necrosis)
   Diagnosis: serology (MAT, IgM ELISA), PCR
   => severe: IV PENICILLIN or CEFTRIAXONE; dialysis for AKI
   => mild: oral DOXYCYCLINE
   => prophylaxis: doxycycline 200 mg weekly in high-exposure periods
```

> Key point: fever, calf pain and red eyes after flood water, with jaundice and AKI, is Weil disease; treat severe leptospirosis with IV penicillin or ceftriaxone.', '{"1": "Hepatitis A causes very high transaminases and rarely AKI, and no calf pain or conjunctival suffusion.\n\n**Would be correct if** he had jaundice with ALT over 1,000, anti-HAV IgM positive and normal kidney function.", "2": "Dengue causes thrombocytopenia and plasma leak; deep jaundice with AKI is unusual.\n\n**Would be correct if** he had fever, retro-orbital pain, rash, rising haematocrit and falling platelets with NS1 positive.", "3": "Malaria can cause jaundice and AKI and must be excluded, but calf pain and conjunctival suffusion after floodwater point to leptospirosis.\n\n**Would be correct if** a blood film showed falciparum parasites.", "4": "Hepatitis E gives high transaminases and is dangerous in pregnancy, not AKI with calf myalgia.\n\n**Would be correct if** a pregnant woman had jaundice with very high ALT during a waterborne outbreak."}'),
  ('MED-0158', 'Medicine', 'Infectious diseases', 'HIV post-exposure prophylaxis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A nurse sustains a deep needle-stick injury with a hollow-bore needle used on a patient with known HIV and a detectable viral load. What is the correct immediate action?', '["Wash the wound with soap and water, encourage bleeding, report, and start HIV post-exposure prophylaxis as soon as possible (ideally within 1 hour, up to 72 hours) for 28 days", "Wait for the nurse''s own HIV test result before deciding on PEP", "Start PEP after 7 days if the nurse develops symptoms", "Start long-term daily pre-exposure prophylaxis (PrEP) instead", "Give hepatitis B immunoglobulin only"]', 0, 0, '## Occupational exposure

```flow
Sharps injury / mucosal splash
   -> WASH with soap and running water; encourage gentle bleeding;
      do NOT scrub or suck
   -> REPORT; risk assess: source HIV/HBV/HCV status, injury type
      (hollow, deep, visible blood, high viral load = higher risk)
   -> HIV PEP: start AS SOON AS POSSIBLE (ideally within 1 h,
      not after 72 h), 28 days
      e.g. tenofovir + emtricitabine + dolutegravir/raltegravir
   -> baseline HIV test of the worker (do not delay PEP for result)
   -> HBV: vaccine booster/HBIG depending on worker''s immunity
   -> HCV: no PEP; test at 6 and 12 weeks, treat early infection
   -> follow-up HIV test at 6 weeks after PEP ends (4th-gen)
```

| Risk of transmission (per exposure, untreated) | |
|---|---|
| HBV (e-antigen positive) | Up to 30% |
| HCV | About 2% |
| HIV | About 0.3% |

> Key point: after a high-risk needle-stick, wash the wound and start HIV PEP as soon as possible, ideally within an hour and no later than 72 hours, for 28 days.', '{"1": "PEP works best the earlier it is started; waiting for results loses time.\n\n**Would be correct if** the SOURCE patient''s status were unknown and could be tested within an hour or two, when a rapid source test may avoid unnecessary PEP; even then PEP is often started first.", "2": "PEP after 72 hours is unlikely to work; waiting for symptoms means infection has occurred.\n\n**Would be correct if** the question were about investigating a possible acute seroconversion illness, which needs an HIV test, not PEP.", "3": "PrEP is for ongoing risk before exposure; after a single high-risk exposure, a 28-day PEP course is needed.\n\n**Would be correct if** she were HIV-negative with an HIV-positive partner who was not virally suppressed, giving ongoing risk.", "4": "HBIG addresses hepatitis B only; the source has HIV.\n\n**Would be correct if** the source were HBsAg-positive and the nurse a known non-responder to hepatitis B vaccine."}'),
  ('MED-0159', 'Medicine', 'Infectious diseases', 'Meningococcal disease contacts', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 19-year-old university student is admitted with meningococcal septicaemia. His roommate, who shares his room and kitchen, is well. What should the roommate be offered?', '["A single dose of oral ciprofloxacin (and meningococcal vaccination as advised by public health)", "Nothing, unless he develops symptoms", "IV ceftriaxone for 7 days", "Oral amoxicillin for 5 days", "Dexamethasone"]', 0, 0, '## Meningococcal disease

```flow
Neisseria meningitidis (Gram-negative diplococcus)
   -> meningitis and/or SEPTICAEMIA (non-blanching purpuric rash,
      shock, DIC, Waterhouse-Friderichsen adrenal haemorrhage)
   => CASE: IV CEFTRIAXONE (pre-hospital IM benzylpenicillin)
   => notify public health
   => CHEMOPROPHYLAXIS for CLOSE CONTACTS (household, same dormitory,
      kissing contacts in the previous 7 days), regardless of vaccine status:
      single dose CIPROFLOXACIN (all ages, pregnancy acceptable)
      or rifampicin 2 days
   => VACCINE (MenACWY or MenB) for contacts if the strain is
      vaccine-preventable
   => the case also needs eradication if treated with
      penicillin alone (ceftriaxone clears carriage)
```

> Key point: close contacts of meningococcal disease are given single-dose ciprofloxacin, plus vaccination when the strain is vaccine-preventable.', '{"1": "Close contacts have a much higher risk of disease; prophylaxis eradicates carriage.\n\n**Would be correct if** the contact were a casual classmate who had no close or household contact, as they do not need prophylaxis.", "2": "Treatment doses are for cases, not well contacts.\n\n**Would be correct if** the roommate himself developed fever and a purpuric rash.", "3": "Amoxicillin does not reliably eradicate nasopharyngeal carriage.\n\n**Would be correct if** treating a simple bacterial infection such as otitis media, not meningococcal prophylaxis.", "4": "Steroids have no preventive role.\n\n**Would be correct if** the roommate had suspected pneumococcal meningitis, given before the first antibiotic dose."}'),
  ('MED-0160', 'Medicine', 'Infectious diseases', 'Asymptomatic bacteriuria in pregnancy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old woman at 14 weeks of pregnancy has a routine urine culture growing over 10^5 CFU/mL of E. coli on two samples. She has no urinary symptoms. The organism is sensitive to nitrofurantoin, cefalexin and amoxicillin. What should be done?', '["No treatment, because she has no symptoms", "Treat with an antibiotic (e.g. nitrofurantoin or cefalexin) for 7 days and repeat the culture", "Ciprofloxacin for 3 days", "Trimethoprim in the first trimester", "Wait and treat only if she develops pyelonephritis"]', 1, 1, '## Asymptomatic bacteriuria

| Treat | Do NOT treat |
|---|---|
| PREGNANCY | Elderly, care-home residents |
| Before urological procedures with mucosal bleeding | Catheterised patients without symptoms |
| | Diabetics, spinal cord injury |

```flow
Pregnancy: progesterone relaxes ureters + bladder compression
   -> bacteriuria progresses to PYELONEPHRITIS in up to 30%
   -> pyelonephritis -> preterm labour, low birth weight, sepsis
   => SCREEN with culture at booking
   => TREAT per sensitivities for 7 days:
      nitrofurantoin (avoid at term: neonatal haemolysis)
      cefalexin, amoxicillin
   => repeat culture to confirm clearance
   AVOID: trimethoprim in 1st trimester (folate antagonist),
          quinolones, tetracyclines
```

> Key point: asymptomatic bacteriuria is treated in pregnancy because it often progresses to pyelonephritis and preterm labour.', '{"0": "In pregnancy, untreated bacteriuria commonly progresses to pyelonephritis.\n\n**Would be correct if** she were a non-pregnant woman, or an elderly care-home resident, with asymptomatic bacteriuria.", "2": "Quinolones are avoided in pregnancy (cartilage toxicity concerns), and 3 days is short.\n\n**Would be correct if** a non-pregnant woman had uncomplicated pyelonephritis with a resistant organism sensitive to ciprofloxacin (usually 7 days).", "3": "Trimethoprim is a folate antagonist and is avoided in the first trimester.\n\n**Would be correct if** a non-pregnant woman had an uncomplicated lower UTI with a sensitive organism.", "4": "Pyelonephritis in pregnancy carries risks to mother and baby; screening exists to prevent it.\n\n**Would be correct if** this were a non-pregnant adult, where asymptomatic bacteriuria is left untreated."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0141' AND 'MED-0160';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 160) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 160);

-- Fix MED-0138 (polycythaemia vera): sharper distractor and explanation for the low-risk scenario.
UPDATE questions SET options = '["Venesection to haematocrit under 0.45 and aspirin, without cytoreduction", "Imatinib", "Venesection to keep haematocrit under 0.45, low-dose aspirin, and cytoreduction with hydroxycarbamide", "Oral iron for iron deficiency after venesection", "Observation only"]', wrong = '{"0": "Venesection and aspirin are right, but he is high-risk (over 60 and a previous TIA), so cytoreduction is also needed.\n\n**Would be correct if** he were under 60 with no previous thrombosis (low-risk polycythaemia vera).", "1": "Imatinib targets BCR-ABL in CML.\n\n**Would be correct if** he had CML with very high white cells and the Philadelphia chromosome.", "3": "Iron would fuel red cell production; mild iron deficiency after venesection helps control the counts.\n\n**Would be correct if** this were iron deficiency anaemia from blood loss in a patient without a myeloproliferative disorder.", "4": "He is high-risk with previous TIA; untreated PV carries a high thrombosis risk.\n\n**Would be correct if** this were apparent (relative) polycythaemia from dehydration with normal red cell mass, corrected by fluids."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0138' AND answer_key = 2;
