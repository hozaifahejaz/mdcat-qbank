-- PGET Paper I and FCPS Part 1: Microbiology, Bacteriology, 20 questions (MIC-0041 to MIC-0060).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0041', 'Microbiology', 'Bacteriology', 'Mycobacteria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 7-year-old child had contact with an adult with smear-positive tuberculosis. A routine chest X-ray months later shows a small calcified lesion in the lower part of the right upper lobe together with a calcified hilar lymph node. What is this combination called?', '["Simon focus of reactivation tuberculosis", "Assmann focus", "Ghon complex of primary tuberculosis", "Miliary tuberculosis", "Tuberculoma"]', 2, 2, 'In **primary tuberculosis**, inhaled bacilli settle in the **well-ventilated lower part of the upper lobe or upper part of the lower lobe** (subpleural), forming the **Ghon focus**. Spread to **hilar lymph nodes** completes the **Ghon complex**; when calcified it is the **Ranke complex**. Most heal; bacilli may stay dormant.

## Primary vs secondary (reactivation) TB
| Feature | **Primary** | **Secondary** |
|---|---|---|
| Who | Non-sensitised (children) | Previously infected; reactivation or reinfection |
| Site | **Mid-zone** (lower upper / upper lower lobe) + **hilar nodes** | **Apices** (high O2), **Simon foci** |
| Lesion | Ghon complex | **Cavitation**, caseation, fibrosis |
| Symptoms | Often none | Cough, haemoptysis, fever, night sweats, weight loss |
| Infectivity | Low | **High** (cavities) |

## Progressive primary disease
Immunocompromised or very young: **miliary TB**, TB meningitis.

## Granuloma
**Caseating** granuloma: epithelioid macrophages, **Langhans giant cells**, lymphocytes; driven by **Th1 / IFN-γ** and **TNF-α**.

> Ghon focus + hilar node = Ghon complex (primary TB).', '{"0": "Simon foci are apical seeding lesions that can reactivate later in adult (secondary) TB.\n\n**Would be correct if** the question asked about **apical** foci that give rise to **reactivation** TB.", "1": "An Assmann focus is an infraclavicular early lesion of post-primary TB.\n\n**Would be correct if** an adult had an **infraclavicular** infiltrate from reinfection.", "3": "Miliary TB shows innumerable tiny nodules throughout both lungs from haematogenous spread.\n\n**Would be correct if** the X-ray showed **diffuse millet-seed nodules** in a very ill child.", "4": "A tuberculoma is a well-defined rounded caseous nodule, often mimicking a tumour.\n\n**Would be correct if** an adult had a **solitary coin lesion** with central calcification."}'),
  ('MIC-0042', 'Microbiology', 'Bacteriology', 'Mycobacteria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 35-year-old man from a rural area has several large, hypopigmented, anaesthetic patches with sharp edges and a thickened, tender ulnar nerve. Slit-skin smears show very few acid-fast bacilli. Lepromin test is strongly positive. What type of leprosy does he have, and what immune response dominates?', '["Lepromatous leprosy with a Th2 response", "Lepromatous leprosy with a strong Th1 response", "Tuberculoid leprosy with high antibody levels and many bacilli", "Tuberculoid leprosy with a strong Th1 cell-mediated response", "Histoid leprosy with no immune response"]', 3, 3, '**Mycobacterium leprae** prefers **cooler** body parts (skin, peripheral nerves, nose, testes) and cannot be cultured in vitro (grown in **armadillos** and mouse footpads). The disease form depends on the **host''s immune response**.

## Leprosy spectrum
| Feature | **Tuberculoid** | **Lepromatous** |
|---|---|---|
| Immunity | **Strong Th1** (IL-2, IFN-γ) | **Th2** (IL-4, IL-10), weak CMI |
| Lesions | **Few**, well-defined, **anaesthetic**, hypopigmented | **Many**, symmetrical nodules, **leonine facies**, loss of eyebrows |
| Nerves | **Early, asymmetric thickening** | Later, symmetrical glove-and-stocking |
| Bacilli | **Few** (paucibacillary) | **Many** (multibacillary, globi) |
| **Lepromin test** | **Positive** | **Negative** |
| Infectivity | Low | High (nasal secretions) |

## WHO treatment (multidrug therapy)
| Type | Drugs | Duration |
|---|---|---|
| Paucibacillary | Rifampicin + dapsone + clofazimine | 6 months |
| Multibacillary | Same | 12 months |

**Reactions**: type 1 (reversal, cell-mediated), type 2 (**erythema nodosum leprosum**, immune complex; thalidomide).

> Few anaesthetic patches, few bacilli, lepromin + = tuberculoid (Th1).', '{"0": "Lepromatous leprosy has many symmetrical lesions, many bacilli and a negative lepromin test.\n\n**Would be correct if** he had **leonine facies, loss of eyebrows and many bacilli** on smears.", "1": "Lepromatous leprosy is a failure of Th1 immunity, not a strong Th1 response.\n\n**Would be correct if** the question asked which form shows **weak cell-mediated immunity**.", "2": "Tuberculoid leprosy has few bacilli; high antibody levels with many bacilli fit lepromatous disease.\n\n**Would be correct if** the smear showed **globi** with a negative lepromin test.", "4": "Histoid leprosy is a lepromatous variant with nodules full of bacilli, often after dapsone resistance.\n\n**Would be correct if** he had **firm shiny nodules packed with bacilli** after previous treatment."}'),
  ('MIC-0043', 'Microbiology', 'Bacteriology', 'Spirochaetes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 28-year-old man has a single painless, indurated, clean-based ulcer on the penis with rubbery painless inguinal lymph nodes, 3 weeks after unprotected sex. Which test is best to see the organism directly from the ulcer, and which serological tests confirm infection?', '["Gram stain; blood culture", "Ziehl-Neelsen stain; Mantoux test", "Tzanck smear; HSV PCR", "Giemsa stain for Donovan bodies; biopsy", "Dark-field microscopy; non-treponemal (VDRL/RPR) and treponemal (TPPA/FTA-ABS) tests"]', 0, 4, '**Primary syphilis** (Treponema pallidum): a **painless, indurated chancre** with painless lymphadenopathy. Treponemes are too thin to Gram stain; they are seen by **dark-field microscopy** (or PCR).

## Serology
| Test | Type | Use |
|---|---|---|
| **VDRL, RPR** | **Non-treponemal** (anti-cardiolipin) | **Screening**, **titres follow treatment**; false positives (SLE, pregnancy, malaria, leprosy) |
| **TPPA, FTA-ABS**, EIA | **Treponemal** | **Confirmation**; usually stay positive for life |

## Stages of syphilis
| Stage | Timing | Features |
|---|---|---|
| **Primary** | 3 weeks | **Painless chancre** |
| **Secondary** | 6–12 weeks | **Rash on palms and soles**, **condylomata lata**, snail-track ulcers, lymphadenopathy |
| Latent | | No symptoms |
| **Tertiary** | Years | **Gummas**, **aortitis** (ascending aorta aneurysm), **tabes dorsalis**, general paresis, **Argyll Robertson pupil** |

**Treatment**: **benzathine penicillin G** IM. Watch for the **Jarisch-Herxheimer reaction** (fever, rash within hours, from released antigens).

## Genital ulcers compared
| Ulcer | Organism | Pain |
|---|---|---|
| **Syphilis** | T. pallidum | **Painless**, indurated |
| **Chancroid** | H. ducreyi | **Painful**, ragged; painful buboes |
| Herpes | HSV-2 | Painful vesicles |
| Donovanosis | Klebsiella granulomatis | Painless, beefy red |
| LGV | C. trachomatis L1-L3 | Small ulcer, then painful nodes |

> Painless indurated ulcer = syphilis: dark-field, then VDRL/RPR + TPPA.', '{"0": "Treponemes do not Gram stain or grow in blood culture.\n\n**Would be correct if** the ulcer were a **chancroid** (Haemophilus ducreyi, ''school of fish'' on Gram stain).", "1": "Ziehl-Neelsen and Mantoux are tests for mycobacteria.\n\n**Would be correct if** the ulcer were a **tuberculous** ulcer with chronic undermined edges.", "2": "Tzanck smears and HSV PCR diagnose herpes, which gives painful grouped vesicles.\n\n**Would be correct if** he had **painful clustered vesicles** that ulcerated.", "3": "Donovan bodies are seen in granuloma inguinale (donovanosis).\n\n**Would be correct if** he had a **painless, beefy-red, bleeding ulcer** without lymphadenopathy."}'),
  ('MIC-0044', 'Microbiology', 'Bacteriology', 'Chlamydia', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 10-day-old baby has bilateral sticky eye discharge with swollen eyelids. The mother had untreated vaginal discharge. Conjunctival scrapings show intracytoplasmic inclusion bodies in epithelial cells. Which organism is most likely, and why is the treatment oral rather than topical?', '["Neisseria gonorrhoeae; oral ciprofloxacin is preferred in neonates", "Chlamydia trachomatis; oral erythromycin also treats or prevents associated pneumonia", "Staphylococcus aureus; topical drops cannot reach staphylococci", "Herpes simplex virus; oral aciclovir is needed for keratitis", "Pseudomonas aeruginosa; topical drugs are too toxic"]', 1, 1, '**Chlamydial ophthalmia neonatorum** usually appears **5–14 days** after birth (gonococcal: **2–5 days**, severe purulent). **Chlamydia trachomatis** is an **obligate intracellular** bacterium forming **inclusion bodies**. Babies can also develop **chlamydial pneumonia** (staccato cough, eosinophilia at 4–12 weeks), so **systemic oral erythromycin (or azithromycin)** is used.

## Chlamydia life cycle
```flow
Elementary body (infectious, extracellular, "Enfects")
→ endocytosed → Reticulate body (replicates, intracellular, "Replicates")
→ inclusion body → back to elementary bodies → released
```

## C. trachomatis serovars
| Serovars | Disease |
|---|---|
| **A–C** | **Trachoma** (blindness; Africa, Asia) |
| **D–K** | **Urethritis, cervicitis, PID**, neonatal conjunctivitis and pneumonia, reactive arthritis |
| **L1–L3** | **Lymphogranuloma venereum** |

**Diagnosis**: **NAAT**. **Treatment** in adults: **doxycycline** (or azithromycin).

## Neonatal conjunctivitis
| Organism | Onset |
|---|---|
| Chemical (silver nitrate) | < 24 h |
| **Gonococcus** | **2–5 days**, hyperacute, risk of corneal perforation |
| **Chlamydia** | **5–14 days** |

> Neonatal conjunctivitis at 5–14 days with inclusions = Chlamydia; give oral erythromycin.', '{"0": "Gonococcal ophthalmia appears earlier (2–5 days) with hyperpurulent discharge; it is treated with a single dose of ceftriaxone, and ciprofloxacin is avoided in neonates.\n\n**Would be correct if** a **3-day-old** had **profuse pus** and Gram-negative diplococci.", "2": "Staphylococcal conjunctivitis responds to topical treatment and shows no inclusion bodies.\n\n**Would be correct if** scrapings showed **Gram-positive cocci in clusters** without inclusions.", "3": "HSV conjunctivitis may show vesicles and dendritic ulcers, with multinucleated giant cells.\n\n**Would be correct if** the baby had **skin vesicles** and multinucleated cells on Tzanck smear.", "4": "Pseudomonas conjunctivitis is rare, mainly in sick or ventilated preterm babies.\n\n**Would be correct if** a **preterm baby in NICU** had rapidly progressive keratitis."}'),
  ('MIC-0045', 'Microbiology', 'Bacteriology', 'Zoonoses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 40-year-old shepherd from Balochistan has 6 weeks of fever that rises in the evening and falls with drenching sweats, joint pains, back pain and an enlarged liver and spleen. He drinks raw goat milk. Which organism is most likely?', '["Salmonella Typhi", "Coxiella burnetii", "Brucella melitensis", "Leptospira interrogans", "Mycobacterium bovis"]', 2, 2, '**Brucellosis** ("**undulant fever**", Malta fever) is a zoonosis from **unpasteurised milk and cheese** or contact with **goats, sheep, cattle, camels** (farmers, vets, abattoir workers). **Brucella** are small Gram-negative **facultative intracellular** coccobacilli that live in macrophages of the reticuloendothelial system.

## Brucellosis
| Feature | |
|---|---|
| Species | **B. melitensis** (goats, sheep; most severe), B. abortus (cattle), B. suis (pigs), B. canis |
| Fever | **Undulant**, drenching sweats (musty smell) |
| Complications | **Sacroiliitis, spondylitis**, orchitis, endocarditis, hepatosplenomegaly |
| Diagnosis | **Blood culture** (prolonged incubation; warn lab: hazard), **serology** (SAT ≥ 1:160), bone marrow culture |
| Treatment | **Doxycycline + rifampicin** (6 weeks) or doxycycline + streptomycin/gentamicin |

## Occupational zoonoses
| Disease | Source |
|---|---|
| Brucellosis | Raw milk, livestock |
| **Q fever** (Coxiella) | Inhaled dust from **birth products** of sheep/goats |
| **Leptospirosis** | **Rat urine** in water (farmers, sewer workers, floods) |
| Anthrax | Hides, wool |

> Shepherd + raw goat milk + undulant fever + sacroiliitis = Brucella melitensis.', '{"0": "Typhoid has a step-ladder fever, relative bradycardia and rose spots, from contaminated food or water.\n\n**Would be correct if** he had **rose spots and constipation** after drinking contaminated water.", "1": "Q fever comes from inhaling dust from animal birth products, presenting with pneumonia, hepatitis or endocarditis.\n\n**Would be correct if** he had **atypical pneumonia** after helping sheep give birth.", "3": "Leptospirosis follows contact with water contaminated by rat urine, with conjunctival suffusion and jaundice.\n\n**Would be correct if** he had **red eyes, calf pain, jaundice and renal failure** after floods.", "4": "M. bovis from raw milk causes tuberculosis, especially of the gut and cervical nodes, with a chronic course.\n\n**Would be correct if** he had **ileocaecal TB** or **scrofula** from unpasteurised cow milk."}'),
  ('MIC-0046', 'Microbiology', 'Bacteriology', 'Atypical bacteria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 19-year-old student has 2 weeks of low-grade fever, headache, dry cough and malaise. Chest X-ray shows patchy bilateral infiltrates that look worse than he does. His blood agglutinates when chilled. Why is amoxicillin ineffective against the likely organism?', '["It produces a β-lactamase", "It is an obligate intracellular parasite", "It has an outer membrane impermeable to all drugs", "It has no cell wall", "It forms spores"]', 3, 3, '**Mycoplasma pneumoniae** causes **atypical ("walking") pneumonia** in young adults (schools, barracks). It has **no cell wall** (membrane contains **sterols**), so **β-lactams cannot work**. It also does not Gram stain.

## Mycoplasma pneumoniae
| Feature | |
|---|---|
| Clinical | Dry cough, headache, X-ray worse than clinical picture |
| **Cold agglutinins** (IgM anti-I) | **Cold autoimmune haemolysis** |
| Extrapulmonary | **Bullous myringitis**, **erythema multiforme / SJS**, encephalitis, Guillain-Barré |
| Culture | **Eaton agar** ("fried egg" colonies), slow |
| Diagnosis | PCR, serology |
| Treatment | **Macrolides** (azithromycin), doxycycline, fluoroquinolones |

## Atypical pneumonia organisms
Mycoplasma, **Chlamydophila pneumoniae**, **Legionella**, Coxiella. They are not covered by β-lactams; use **macrolides, tetracyclines or quinolones**.

> No cell wall → β-lactams fail; treat Mycoplasma with azithromycin.', '{"0": "β-Lactamase production is a resistance mechanism of many bacteria, but Mycoplasma has no wall for β-lactams to target in the first place.\n\n**Would be correct if** the organism were **Haemophilus influenzae** or Moraxella producing β-lactamase.", "1": "Mycoplasma is extracellular (attaches to respiratory epithelium); Chlamydia and Rickettsia are obligate intracellular.\n\n**Would be correct if** the organism were **Chlamydophila psittaci** after exposure to birds.", "2": "An impermeable outer membrane belongs to Gram-negative bacteria such as Pseudomonas, and does not block all drugs.\n\n**Would be correct if** the question asked why **vancomycin** does not work on Gram-negatives.", "4": "Mycoplasma does not form spores.\n\n**Would be correct if** the organism were **Bacillus** or **Clostridium**."}'),
  ('MIC-0047', 'Microbiology', 'Bacteriology', 'Bordetella', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'An unvaccinated 4-month-old has had 2 weeks of paroxysms of coughing ending in a high-pitched inspiratory whoop, vomiting after coughing and episodes of cyanosis. The white cell count is 38 × 10⁹/L with 80% lymphocytes. What explains the marked lymphocytosis?', '["The organism invades lymphocytes and makes them divide", "Pertussis toxin inhibits Gi, raising cAMP and blocking lymphocyte homing to lymph nodes", "Viral co-infection with Epstein-Barr virus", "Bone marrow infiltration by the organism", "Stress-induced cortisol release"]', 1, 1, '**Bordetella pertussis** produces **pertussis toxin**, which **ADP-ribosylates Gi**, so it can no longer inhibit adenylyl cyclase: **cAMP rises**. Lymphocytes cannot leave the blood to enter lymph nodes, causing **marked lymphocytosis**. Tracheal cytotoxin damages ciliated cells.

## Stages of whooping cough
| Stage | Duration | Features | Infectivity |
|---|---|---|---|
| **Catarrhal** | 1–2 weeks | Cold-like | **Most infectious**; culture best |
| **Paroxysmal** | 2–6 weeks | **Whoop**, post-tussive vomiting, apnoea and cyanosis in infants | Lower |
| Convalescent | Weeks–months | Fading cough ("100-day cough") | |

**Diagnosis**: nasopharyngeal swab **PCR**; culture on **Bordet-Gengou** or **Regan-Lowe** (charcoal) agar.

**Treatment**: **macrolide** (azithromycin) reduces spread; give contacts prophylaxis.

**Prevention**: **DTaP/DTwP** in infancy; **Tdap in pregnancy** (27–36 weeks) protects newborns through maternal IgG.

> Pertussis toxin inhibits Gi → cAMP ↑ → lymphocytosis.', '{"0": "B. pertussis stays on the respiratory epithelium; it does not invade lymphocytes.\n\n**Would be correct if** the question were about **EBV**, which infects B cells and drives atypical lymphocytosis.", "2": "EBV causes atypical lymphocytes in teenagers with pharyngitis, not whooping cough in infants.\n\n**Would be correct if** a teenager had **fever, sore throat, splenomegaly** and a positive Monospot.", "3": "B. pertussis does not infiltrate bone marrow.\n\n**Would be correct if** the lymphocytosis came from **acute lymphoblastic leukaemia** with blasts in the marrow.", "4": "Stress and cortisol cause **neutrophilia** with lymphopenia, the opposite pattern.\n\n**Would be correct if** the question asked why **steroids lower** lymphocyte counts."}'),
  ('MIC-0048', 'Microbiology', 'Bacteriology', 'Spirochaetes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Ten days after wading through floodwater in Lahore, a 30-year-old sanitation worker develops high fever, severe calf pain, red eyes without discharge, then jaundice, oliguria and haemoptysis. Which organism is most likely, and how is it acquired?', '["Hepatitis A virus, from contaminated food", "Plasmodium falciparum, from mosquito bites", "Borrelia burgdorferi, from tick bites", "Leptospira interrogans, from water contaminated with rat urine", "Salmonella Typhi, from contaminated water"]', 3, 3, '**Leptospirosis** (Leptospira interrogans): a spirochaete shed in the **urine of rats** (and dogs, cattle). It enters through **cuts or mucous membranes** in contaminated water, mud or soil. Risk: **floods**, sewer workers, farmers, swimmers.

## Two forms
| Form | Features |
|---|---|
| **Anicteric** (most) | Fever, headache, **severe myalgia (calves)**, **conjunctival suffusion** (red eyes, no pus) |
| **Weil disease** (severe) | **Jaundice + acute kidney injury + haemorrhage** (pulmonary haemorrhage), myocarditis |

## Diagnosis
Blood/CSF in week 1, **urine** in week 2 (culture slow), **PCR**, **MAT** serology.

## Treatment
**Doxycycline** (mild, and prophylaxis for exposure), **IV penicillin** or **ceftriaxone** (severe).

## Spirochaetes
| Organism | Disease |
|---|---|
| **Leptospira** | Leptospirosis, Weil disease |
| **Treponema** | Syphilis, yaws |
| **Borrelia burgdorferi** | **Lyme disease** (erythema migrans, ticks) |
| Borrelia recurrentis | Relapsing fever (lice) |

> Floodwater + calf pain + red eyes + jaundice + AKI = leptospirosis.', '{"0": "Hepatitis A causes jaundice but not calf pain, conjunctival suffusion, renal failure or pulmonary haemorrhage.\n\n**Would be correct if** he had **jaundice after a prodrome of nausea**, with very high ALT and positive anti-HAV IgM.", "1": "Falciparum malaria can cause jaundice and renal failure, but red eyes and calf pain after floodwater point elsewhere.\n\n**Would be correct if** a blood film showed **ring forms** after travel to an endemic area.", "2": "Lyme disease is tick-borne with erythema migrans; it is rare in Pakistan.\n\n**Would be correct if** a hiker in the US or Europe had a **target-like expanding rash** after a tick bite.", "4": "Typhoid gives step-ladder fever and abdominal symptoms, not red eyes and calf pain.\n\n**Would be correct if** he had **rose spots, relative bradycardia and constipation**."}'),
  ('MIC-0049', 'Microbiology', 'Bacteriology', 'Actinomycetes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 45-year-old man with poor dental hygiene had a tooth extracted 2 months ago. He now has a hard, painless swelling of the jaw with multiple draining sinuses that discharge yellow granules. Microscopy shows branching Gram-positive filaments that are not acid-fast. What is the treatment?', '["Prolonged high-dose penicillin and drainage", "Co-trimoxazole for Nocardia", "Antituberculosis therapy", "Amphotericin B", "Metronidazole alone"]', 0, 0, '**Actinomyces israelii** is a **Gram-positive, branching, anaerobic** filamentous bacterium of the **normal oral flora**. After dental trauma it causes **cervicofacial actinomycosis**: hard swelling ("**lumpy jaw**") with **sinus tracts** discharging **sulfur granules** (yellow clumps of filaments). It ignores tissue planes.

## Actinomyces vs Nocardia
| Feature | **Actinomyces** | **Nocardia** |
|---|---|---|
| Oxygen | **Anaerobic** | **Aerobic** |
| Acid-fast | **No** | **Weakly acid-fast** |
| Source | **Normal oral/GI flora** | **Soil** |
| Disease | **Cervicofacial abscesses with sinuses and sulfur granules**, pelvic (IUCD), thoracic | **Pulmonary** infection and **brain abscess** in **immunocompromised** (transplant, steroids); cutaneous |
| Treatment | **Penicillin** | **Co-trimoxazole (sulfonamides)** |

Mnemonic: "**SNAP**": **S**ulfonamides for **N**ocardia, **A**ctinomyces gets **P**enicillin.

> Branching Gram-positive, not acid-fast, sulfur granules after dental work = Actinomyces → penicillin.', '{"1": "Co-trimoxazole treats Nocardia, which is aerobic, weakly acid-fast and causes lung and brain infection in the immunocompromised.\n\n**Would be correct if** a **transplant patient** had a cavitating lung lesion and brain abscess with weakly acid-fast branching rods.", "2": "Antituberculosis therapy treats mycobacteria, which are acid-fast and do not branch.\n\n**Would be correct if** he had **tuberculous cervical lymphadenitis (scrofula)** with acid-fast bacilli.", "3": "Amphotericin treats fungal infections.\n\n**Would be correct if** the swelling were **eumycetoma** (Madura foot) with black fungal grains, or **mucormycosis**.", "4": "Metronidazole is active against many anaerobes but **not Actinomyces**.\n\n**Would be correct if** the infection were a **Bacteroides** abscess or bacterial vaginosis."}'),
  ('MIC-0050', 'Microbiology', 'Bacteriology', 'Vaginal infections', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 28-year-old woman has a thin grey-white vaginal discharge with a fishy odour, which is stronger after intercourse. Vaginal pH is 5.5, adding KOH releases a fishy smell, and microscopy shows epithelial cells covered with bacteria. What is the diagnosis and treatment?', '["Vulvovaginal candidiasis; fluconazole", "Bacterial vaginosis; metronidazole", "Trichomoniasis; ceftriaxone", "Gonococcal cervicitis; azithromycin alone", "Normal physiological discharge; no treatment"]', 1, 1, '**Bacterial vaginosis (BV)**: loss of normal **Lactobacillus** and overgrowth of anaerobes, especially **Gardnerella vaginalis**. It is not a classic STI.

## Amsel criteria (3 of 4)
1. Thin, grey-white homogeneous discharge
2. **pH > 4.5**
3. **Positive whiff test** (fishy amine smell with 10% KOH)
4. **Clue cells** (epithelial cells coated with bacteria)

## Vaginal discharge compared
| | **BV** | **Candida** | **Trichomonas** |
|---|---|---|---|
| Discharge | Thin, grey, **fishy** | **Thick, white, curdy** | **Frothy, yellow-green**, smelly |
| Itch | Little | **Marked** | Itch, soreness |
| pH | **> 4.5** | **Normal (< 4.5)** | **> 4.5** |
| Microscopy | **Clue cells** | **Pseudohyphae** | **Motile flagellates**; **strawberry cervix** |
| Treatment | **Metronidazole** (or clindamycin) | **Fluconazole** / clotrimazole | **Metronidazole** (treat partner) |

BV in pregnancy increases risk of **preterm birth**.

> Fishy discharge + pH > 4.5 + clue cells = BV → metronidazole.', '{"0": "Candidiasis gives thick curdy discharge, itching and a **normal** pH, with pseudohyphae.\n\n**Would be correct if** she had **itchy, cottage-cheese discharge** after antibiotics with normal pH.", "2": "Trichomoniasis is treated with metronidazole, not ceftriaxone; microscopy shows motile protozoa.\n\n**Would be correct if** the question asked which drug treats **gonorrhoea**.", "3": "Gonococcal cervicitis gives purulent discharge and needs ceftriaxone; it does not produce clue cells.\n\n**Would be correct if** NAAT was **positive for N. gonorrhoeae** with mucopurulent cervicitis.", "4": "Physiological discharge has a normal pH, no odour and no clue cells.\n\n**Would be correct if** she had **clear or white odourless discharge** varying with her cycle."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0051', 'Microbiology', 'Bacteriology', 'Legionella', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 62-year-old smoker returns from a hotel stay with high fever, dry cough, confusion, diarrhoea and a sodium of 126 mmol/L. Chest X-ray shows lobar consolidation. Sputum Gram stain shows few organisms. Which test gives the fastest diagnosis?', '["Urinary antigen test", "Gram stain of sputum", "Blood culture on routine media", "Cold agglutinin titre", "Ziehl-Neelsen stain"]', 0, 0, '**Legionnaires'' disease** (Legionella pneumophila): a Gram-negative rod that **stains poorly** and lives in **water systems** (air-conditioning cooling towers, showers, hot tubs). It is inhaled as **aerosols**; there is **no person-to-person** spread.

## Clues
- Severe pneumonia in **older smokers** or immunosuppressed
- **Hyponatraemia**, **diarrhoea**, **confusion**, high fever, deranged LFTs

## Diagnosis
| Test | Note |
|---|---|
| **Urinary antigen** | **Fast**, detects **serogroup 1** (most cases) |
| Culture | **Buffered charcoal yeast extract (BCYE)** with **cysteine and iron** |
| Stain | **Silver stain** (poor Gram stain) |
| PCR | Respiratory samples |

## Treatment
**Macrolide (azithromycin)** or **fluoroquinolone (levofloxacin)**: both reach **intracellular** organisms (Legionella lives in macrophages). β-Lactams do not work.

**Pontiac fever**: mild flu-like illness from Legionella without pneumonia.

> Pneumonia + hyponatraemia + diarrhoea + water source = Legionella; urinary antigen.', '{"1": "Legionella stains poorly with Gram stain, so few organisms are seen.\n\n**Would be correct if** the cause were **pneumococcus**, which shows many Gram-positive diplococci.", "2": "Legionella does not grow on routine media; it needs BCYE.\n\n**Would be correct if** the question asked about **pneumococcal bacteraemia** in severe pneumonia.", "3": "Cold agglutinins suggest Mycoplasma pneumoniae.\n\n**Would be correct if** a **young adult** had walking pneumonia with haemolysis.", "4": "Ziehl-Neelsen detects acid-fast bacilli, not Legionella.\n\n**Would be correct if** the patient had **cavitating upper lobe tuberculosis**."}'),
  ('MIC-0052', 'Microbiology', 'Bacteriology', 'Rickettsia', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A soldier posted in a rural forested area has high fever, severe headache and a maculopapular rash that began on the trunk. A painless black eschar is found in his groin where a mite bit him. Weil-Felix test shows agglutination with Proteus OX-K. Which disease is most likely?', '["Epidemic typhus (Rickettsia prowazekii)", "Rocky Mountain spotted fever (Rickettsia rickettsii)", "Q fever (Coxiella burnetii)", "Scrub typhus (Orientia tsutsugamushi)", "Cutaneous anthrax"]', 3, 3, '**Scrub typhus** is caused by **Orientia tsutsugamushi**, spread by **larval trombiculid mites (chiggers)** in scrub vegetation. It is common in South Asia, including Pakistan. A painless **eschar** at the bite site (often hidden in groin, axilla, under the waistband) is a key clue.

## Rickettsial diseases
| Disease | Organism | Vector | Rash | Weil-Felix |
|---|---|---|---|---|
| **Scrub typhus** | Orientia tsutsugamushi | **Mite** | Trunk outward; **eschar** | **OX-K** |
| **Epidemic typhus** | R. prowazekii | **Body louse** | **Trunk → limbs**, spares palms and soles | OX-19 |
| Endemic typhus | R. typhi | Rat flea | Trunk | OX-19 |
| **Rocky Mountain spotted fever** | R. rickettsii | **Tick** | **Wrists, ankles → trunk; palms and soles** | OX-19, OX-2 |
| **Q fever** | Coxiella burnetii | **Inhaled** (no vector) | **No rash** | **Negative** |

Rickettsiae are **obligate intracellular**, infect **endothelium** (vasculitis).

**Treatment**: **doxycycline** (all ages in severe disease).

> Mite bite + eschar + OX-K = scrub typhus; treat with doxycycline.', '{"0": "Epidemic typhus spreads by body lice in crowded, war-time or refugee conditions and reacts with OX-19, without an eschar.\n\n**Would be correct if** the patient were in a **lice-infested refugee camp** with OX-19 positivity.", "1": "Rocky Mountain spotted fever is tick-borne in the Americas, with a rash starting on wrists and ankles.\n\n**Would be correct if** a hiker in the **USA** had a rash spreading from **wrists and ankles to palms and soles**.", "2": "Q fever is acquired by inhalation and causes no rash; Weil-Felix is negative.\n\n**Would be correct if** he had **atypical pneumonia** after contact with lambing sheep.", "4": "Anthrax eschars come from contact with animal products and have marked oedema; there is no rickettsial rash or Weil-Felix reaction.\n\n**Would be correct if** a **wool worker** had a black eschar with massive surrounding oedema."}'),
  ('MIC-0053', 'Microbiology', 'Bacteriology', 'Enterobacteriaceae', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 60-year-old woman with recurrent urinary tract infections has alkaline urine (pH 8) and a large staghorn calculus in the right kidney. Urine culture grows a swarming, urease-positive Gram-negative rod. Which stone type forms?', '["Calcium oxalate", "Uric acid", "Cystine", "Xanthine", "Magnesium ammonium phosphate (struvite)"]', 0, 4, '**Proteus mirabilis** (and other urease producers such as Klebsiella) split **urea → ammonia**, making urine **alkaline**. Magnesium, ammonium and phosphate then precipitate as **struvite (triple phosphate)** stones, which can grow into **staghorn calculi** filling the renal pelvis.

## Proteus
| Feature | |
|---|---|
| Colonies | **Swarming** motility on blood agar, fishy smell |
| Biochemistry | **Urease +**, H2S +, non-lactose fermenter |
| Weil-Felix | Its antigens (OX-19, OX-2, OX-K) cross-react with rickettsiae |
| Disease | UTI, **struvite stones**, catheter infections |

## Kidney stones
| Stone | Urine pH | X-ray | Crystals |
|---|---|---|---|
| **Calcium oxalate** (commonest) | Any | **Opaque** | **Envelope** / dumbbell |
| **Struvite** | **Alkaline** | Opaque | **Coffin-lid** |
| **Uric acid** | **Acid** | **Lucent** | Rhomboid |
| **Cystine** | Acid | Faintly opaque | **Hexagonal** |

**Treatment**: remove the stone completely (percutaneous nephrolithotomy) and treat infection; bacteria live inside the stone.

> Urease-positive Proteus → alkaline urine → struvite staghorn.', '{"0": "Calcium oxalate is the commonest stone but is not caused by urease-producing infection.\n\n**Would be correct if** a patient had **hypercalciuria** or Crohn disease (enteric hyperoxaluria) with envelope crystals.", "1": "Uric acid stones form in **acidic** urine and are radiolucent.\n\n**Would be correct if** a patient with **gout or tumour lysis** had radiolucent stones in acid urine.", "2": "Cystine stones form in cystinuria with hexagonal crystals.\n\n**Would be correct if** a **young adult** had recurrent stones with a positive cyanide-nitroprusside test.", "3": "Xanthine stones are rare, seen in xanthine oxidase deficiency or with allopurinol in tumour lysis.\n\n**Would be correct if** a patient on **high-dose allopurinol** for tumour lysis formed radiolucent stones."}'),
  ('MIC-0054', 'Microbiology', 'Bacteriology', 'Campylobacter', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Three weeks after an episode of bloody diarrhoea with fever and cramps from undercooked chicken, a 25-year-old man develops ascending symmetrical weakness of the legs, areflexia and tingling. Which organism most likely caused the diarrhoea?', '["Salmonella Typhi", "Campylobacter jejuni", "Vibrio cholerae", "Clostridium botulinum", "Staphylococcus aureus"]', 1, 1, '**Campylobacter jejuni** is the commonest bacterial cause of gastroenteritis in many countries and the commonest infection preceding **Guillain-Barré syndrome (GBS)**. Antibodies against its **lipooligosaccharide** cross-react with **gangliosides** on peripheral nerves (**molecular mimicry**).

## Campylobacter jejuni
| Feature | |
|---|---|
| Shape | **Comma or S-shaped**, "seagull wings", Gram-negative |
| Growth | **Microaerophilic**, grows at **42 °C** |
| Source | **Poultry**, unpasteurised milk, contaminated water |
| Disease | Fever, cramps, **bloody diarrhoea**; can mimic appendicitis |
| Complications | **Guillain-Barré** (esp. AMAN variant), **reactive arthritis** (HLA-B27) |
| Treatment | Usually self-limiting; **azithromycin** if severe |

## Guillain-Barré
Ascending flaccid weakness, **areflexia**, CSF **albuminocytological dissociation**; treat with **IVIG** or plasma exchange; monitor **FVC**.

> Bloody diarrhoea from chicken then GBS = Campylobacter jejuni.', '{"0": "Typhoid causes systemic illness with step-ladder fever, not a classic GBS trigger.\n\n**Would be correct if** he had **rose spots and relative bradycardia**.", "2": "Cholera causes painless watery diarrhoea and is not linked to GBS.\n\n**Would be correct if** he had **rice-water stools** with severe dehydration.", "3": "Botulism causes **descending** paralysis starting with cranial nerves, without preceding bloody diarrhoea.\n\n**Would be correct if** he had **diplopia, dysphagia and descending weakness** after canned food.", "4": "S. aureus food poisoning causes rapid vomiting from preformed toxin and is not linked to GBS.\n\n**Would be correct if** vomiting began **2–4 hours** after eating custard or mayonnaise."}'),
  ('MIC-0055', 'Microbiology', 'Bacteriology', 'Mycobacteria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 25-year-old man has new pulmonary tuberculosis. Sputum is tested with GeneXpert MTB/RIF, which detects M. tuberculosis DNA and a mutation conferring rifampicin resistance. Which gene does this test examine for resistance?', '["katG, encoding catalase-peroxidase", "inhA, encoding enoyl reductase", "embB, encoding arabinosyl transferase", "gyrA, encoding DNA gyrase", "rpoB, encoding the β subunit of RNA polymerase"]', 0, 4, '**Rifampicin** binds the **β subunit of bacterial DNA-dependent RNA polymerase**, encoded by **rpoB**. About **95% of rifampicin resistance** comes from mutations in an 81-bp hotspot of rpoB, which **GeneXpert MTB/RIF** detects in about 2 hours. Rifampicin resistance is also a marker of **MDR-TB** (most also resist isoniazid).

## TB drug targets and resistance genes
| Drug | Target | Resistance gene |
|---|---|---|
| **Rifampicin** | RNA polymerase | **rpoB** |
| **Isoniazid** | Mycolic acid synthesis (activated by catalase-peroxidase) | **katG** (high-level), **inhA** |
| **Pyrazinamide** | Disrupts membrane (acid conditions) | pncA |
| **Ethambutol** | Arabinosyl transferase (arabinogalactan) | **embB** |
| **Fluoroquinolones** | DNA gyrase | **gyrA** |
| Bedaquiline | ATP synthase | atpE |

## Definitions
| Term | Resistant to |
|---|---|
| **MDR-TB** | Isoniazid + rifampicin |
| Pre-XDR | MDR + a fluoroquinolone |
| **XDR-TB** | Pre-XDR + bedaquiline or linezolid |

> GeneXpert detects rpoB mutations (rifampicin resistance).', '{"0": "katG mutations cause high-level isoniazid resistance; GeneXpert MTB/RIF does not test them.\n\n**Would be correct if** the question asked about **line probe assays** detecting **isoniazid resistance**.", "1": "inhA mutations cause low-level isoniazid (and ethionamide) resistance.\n\n**Would be correct if** the question asked which mutation causes **isoniazid and ethionamide cross-resistance**.", "2": "embB mutations cause ethambutol resistance.\n\n**Would be correct if** the question asked about **ethambutol** resistance.", "3": "gyrA mutations cause fluoroquinolone resistance, important in pre-XDR TB.\n\n**Would be correct if** the question asked about resistance to **moxifloxacin or levofloxacin**."}'),
  ('MIC-0056', 'Microbiology', 'Bacteriology', 'Mycobacteria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 38-year-old man with advanced HIV (CD4 count 30 cells/µL) has fever, night sweats, weight loss, diarrhoea, anaemia and hepatosplenomegaly. Blood cultures grow acid-fast bacilli. At what CD4 count is prophylaxis traditionally considered for this organism, and which organism is it?', '["Mycobacterium tuberculosis; CD4 below 500", "Pneumocystis jirovecii; CD4 below 50", "Mycobacterium leprae; CD4 below 200", "Toxoplasma gondii; CD4 below 500", "Mycobacterium avium complex; CD4 below 50"]', 0, 4, '**Disseminated Mycobacterium avium complex (MAC)** occurs in advanced HIV with **CD4 < 50**. It is a non-tuberculous mycobacterium from **soil and water** (not spread person to person). Disease: fever, sweats, weight loss, diarrhoea, anaemia, hepatosplenomegaly, raised ALP.

Prophylaxis with **azithromycin** was used for CD4 < 50; it is now usually unnecessary if effective **ART** is started promptly. Treatment: **clarithromycin or azithromycin + ethambutol** (± rifabutin).

## Opportunistic infections by CD4 count
| CD4 (cells/µL) | Infection | Prophylaxis |
|---|---|---|
| Any | **TB** (risk rises as CD4 falls), bacterial pneumonia | Isoniazid preventive therapy |
| **< 200** | **Pneumocystis pneumonia**, oral candida | **Co-trimoxazole** |
| **< 100** | **Toxoplasma** encephalitis (IgG +), **cryptococcal meningitis** | Co-trimoxazole; cryptococcal antigen screening |
| **< 50** | **MAC**, **CMV retinitis**, primary CNS lymphoma (EBV) | (Azithromycin if no ART) |

> CD4 < 50 + disseminated acid-fast bacilli = MAC.', '{"0": "TB can occur at any CD4 count and is not given prophylaxis based on CD4 < 500 alone; it also grows in blood less typically.\n\n**Would be correct if** an HIV patient with **any CD4 count** had cough, cavities or lymphadenitis with M. tuberculosis.", "1": "Pneumocystis is a fungus (not acid-fast), and prophylaxis starts at CD4 < 200.\n\n**Would be correct if** he had **dry cough, exertional desaturation** and bilateral interstitial infiltrates.", "2": "M. leprae is not an opportunistic infection in HIV and does not grow in culture.\n\n**Would be correct if** he had **anaesthetic skin patches with nerve thickening**.", "3": "Toxoplasma is a protozoan causing ring-enhancing brain lesions, with prophylaxis at CD4 < 100.\n\n**Would be correct if** he had **headache, fits and multiple ring-enhancing lesions** in the basal ganglia."}'),
  ('MIC-0057', 'Microbiology', 'Bacteriology', 'Zoonoses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 12-year-old boy has a tender, enlarged axillary lymph node for 3 weeks. He plays with a new kitten that scratched his hand, where a small papule appeared a week before the node. Biopsy shows stellate necrotising granulomas. Which organism is most likely?', '["Bartonella henselae", "Pasteurella multocida", "Toxoplasma gondii", "Francisella tularensis", "Mycobacterium tuberculosis"]', 0, 0, '**Cat-scratch disease** is caused by **Bartonella henselae**, a small Gram-negative rod carried by **kittens** (spread between cats by fleas). A papule at the scratch is followed by **regional lymphadenopathy** with **stellate necrotising granulomas**. It is usually self-limiting; azithromycin may speed recovery.

**In HIV**, Bartonella causes **bacillary angiomatosis** (vascular skin papules mimicking Kaposi sarcoma).

## Animal-related bacterial infections
| Organism | Source | Disease |
|---|---|---|
| **Bartonella henselae** | **Cat scratch** | Cat-scratch disease, bacillary angiomatosis |
| **Pasteurella multocida** | **Cat or dog bite** | **Rapid cellulitis within 24 h**, osteomyelitis |
| **Capnocytophaga canimorsus** | Dog bite | Sepsis in **asplenic** or alcoholic people |
| Francisella tularensis | Rabbits, ticks | Tularaemia |
| **Leptospira** | Rat urine | Leptospirosis |
| **Brucella** | Livestock, raw milk | Brucellosis |
| Coxiella | Sheep birth products | Q fever |
| Yersinia pestis | Rodent fleas | Plague |
| Chlamydophila psittaci | Birds (parrots) | Psittacosis |

> Kitten scratch + regional node + stellate granulomas = Bartonella henselae.', '{"1": "Pasteurella causes rapid cellulitis within a day of a cat or dog bite, not weeks of lymphadenopathy.\n\n**Would be correct if** his hand became **red, swollen and painful within 12–24 hours** of a cat bite.", "2": "Toxoplasma can cause lymphadenopathy (cats are the definitive host), but not stellate necrotising granulomas at a scratch site.\n\n**Would be correct if** he had **posterior cervical lymphadenopathy** with positive Toxoplasma IgM after eating undercooked meat.", "3": "Tularaemia is linked to rabbits and ticks, with an ulcer and node (ulceroglandular), mostly in the northern hemisphere.\n\n**Would be correct if** a **hunter who skinned rabbits** had an ulcer with large tender nodes.", "4": "TB lymphadenitis is chronic with caseating granulomas, not linked to a kitten scratch.\n\n**Would be correct if** he had a **cold abscess** in the neck with acid-fast bacilli."}'),
  ('MIC-0058', 'Microbiology', 'Bacteriology', 'Antibiotic resistance', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A hospital outbreak of urinary infections is caused by Klebsiella pneumoniae resistant to third-generation cephalosporins but sensitive to carbapenems. Testing shows the resistance is inhibited by clavulanic acid. What is the mechanism?', '["Altered penicillin-binding protein (PBP2a)", "Carbapenemase (NDM-1)", "Extended-spectrum β-lactamase (ESBL) carried on a plasmid", "Efflux pump for aminoglycosides", "D-Ala-D-Lac change in cell wall precursors"]', 2, 2, '**ESBLs** are plasmid-encoded β-lactamases (e.g. **CTX-M**) that hydrolyse **penicillins, cephalosporins (including 3rd generation) and aztreonam**, but **not carbapenems or cephamycins**. They are **inhibited by clavulanic acid** (used in the lab confirmation test).

## Key resistance mechanisms
| Organism / resistance | Mechanism | Treatment |
|---|---|---|
| **ESBL** Enterobacterales | Plasmid β-lactamase | **Carbapenems** (meropenem), nitrofurantoin/fosfomycin for simple UTI |
| **Carbapenemase** (KPC, **NDM-1**, OXA-48) | Hydrolyses carbapenems | Ceftazidime-avibactam (KPC, OXA-48), colistin, cefiderocol |
| **MRSA** | **mecA → PBP2a** (low β-lactam affinity) | **Vancomycin**, linezolid, daptomycin |
| **VRE** | **D-Ala-D-Lac** (vanA) | Linezolid, daptomycin |
| Aminoglycoside resistance | Modifying enzymes (acetylation etc.) | |
| Macrolide resistance | Methylation of 23S rRNA (erm), efflux (mef) | |

**NDM-1** (New Delhi metallo-β-lactamase) is widespread in South Asia, including Pakistan.

> Resistant to 3rd-generation cephalosporins, blocked by clavulanate, carbapenem sensitive = ESBL.', '{"0": "PBP2a explains MRSA, a Gram-positive organism.\n\n**Would be correct if** the organism were **MRSA** resistant to all β-lactams except ceftaroline.", "1": "A carbapenemase would make the organism carbapenem resistant, which it is not here.\n\n**Would be correct if** the Klebsiella were also **resistant to meropenem**.", "3": "Aminoglycoside efflux does not explain cephalosporin resistance inhibited by clavulanate.\n\n**Would be correct if** the question asked about **gentamicin resistance** in Pseudomonas.", "4": "D-Ala-D-Lac substitution is how enterococci become vancomycin resistant.\n\n**Would be correct if** the organism were **vancomycin-resistant Enterococcus**."}'),
  ('MIC-0059', 'Microbiology', 'Bacteriology', 'Bacterial infections of the skin', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 5-year-old has honey-coloured crusted lesions around the nose and mouth. A few weeks later his face swells and his urine turns cola-coloured. Which organism caused the skin infection, and which complication followed?', '["Group A Streptococcus; post-streptococcal glomerulonephritis", "Staphylococcus aureus; staphylococcal scalded skin syndrome", "Group A Streptococcus; acute rheumatic fever", "Pseudomonas; ecthyma gangrenosum", "Herpes simplex virus; eczema herpeticum"]', 0, 0, '**Impetigo** (honey-coloured crusts) is caused by **S. aureus** and/or **group A Streptococcus (S. pyogenes)**. **Nephritogenic** GAS strains can cause **post-streptococcal glomerulonephritis (PSGN)** after **skin** (about 3–6 weeks) or throat (1–2 weeks) infection.

## PSGN
| Feature | |
|---|---|
| Mechanism | **Immune complex** (type III) deposition |
| Clinical | **Haematuria (cola urine)**, oedema, **hypertension**, oliguria (nephritic) |
| Labs | **Low C3** (returns to normal in 6–8 weeks), **raised ASO** (throat) or **anti-DNase B** (skin) |
| Biopsy | **Subepithelial humps** on EM, lumpy-bumpy IF |
| Prognosis | Children usually recover fully |

## Rheumatic fever vs PSGN
| | Rheumatic fever | PSGN |
|---|---|---|
| After skin infection? | **No** | **Yes** |
| Prevented by antibiotics | Yes | **No** |

> Impetigo then cola urine and oedema = GAS → PSGN.', '{"1": "S. aureus can cause impetigo, but scalded skin syndrome gives widespread blistering, not cola urine.\n\n**Would be correct if** a young child had **fever, tender red skin and large flaccid blisters** with a positive Nikolsky sign.", "2": "Rheumatic fever follows pharyngitis only, never skin infection.\n\n**Would be correct if** he developed **arthritis and carditis** weeks after a **sore throat**.", "3": "Ecthyma gangrenosum is a necrotic lesion from Pseudomonas bacteraemia in neutropenic patients.\n\n**Would be correct if** a **neutropenic** patient had a black necrotic skin ulcer.", "4": "Eczema herpeticum is widespread HSV infection on eczematous skin with punched-out erosions.\n\n**Would be correct if** a child with **atopic eczema** suddenly had monomorphic punched-out erosions and fever."}'),
  ('MIC-0060', 'Microbiology', 'Bacteriology', 'Bacterial infections of the bone', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 9-year-old boy with sickle cell disease has fever and a painful swollen tibia. Blood culture grows a non-lactose-fermenting, H2S-producing Gram-negative rod. Which organism is particularly associated with osteomyelitis in sickle cell disease?', '["Pseudomonas aeruginosa", "Neisseria gonorrhoeae", "Salmonella species", "Mycobacterium tuberculosis", "Streptococcus agalactiae"]', 2, 2, 'In **sickle cell disease**, bone infarcts and **functional asplenia** predispose to osteomyelitis by **Salmonella** (non-typhoidal), which is characteristic, though **S. aureus** remains common overall.

## Osteomyelitis: likely organisms
| Setting | Organism |
|---|---|
| **Most people** | **Staphylococcus aureus** |
| **Sickle cell disease** | **Salmonella** (and S. aureus) |
| Neonates | Group B strep, S. aureus, E. coli |
| **Nail through trainer sole** | **Pseudomonas** |
| **Injecting drug users** | S. aureus, Pseudomonas |
| **Prosthetic joint** | **S. epidermidis**, S. aureus |
| **Spine (Pott disease)** | **M. tuberculosis** |
| Cat or dog bite | Pasteurella |
| Sexually active, septic arthritis | N. gonorrhoeae |

**Diagnosis**: MRI most sensitive; bone biopsy and blood cultures. **Treatment**: prolonged IV antibiotics (e.g. ceftriaxone for Salmonella), surgery if abscess.

> Sickle cell + osteomyelitis + Gram-negative H2S producer = Salmonella.', '{"0": "Pseudomonas osteomyelitis classically follows a nail through a shoe, and it does not produce H2S.\n\n**Would be correct if** he had **stepped on a nail through his trainer** and developed foot osteomyelitis.", "1": "Gonococcus causes septic arthritis in sexually active young adults, not tibial osteomyelitis in children.\n\n**Would be correct if** a **young adult** had migratory arthralgia, tenosynovitis and pustules.", "3": "TB causes chronic spinal (Pott) or joint infection, with acid-fast bacilli, not a Gram-negative rod.\n\n**Would be correct if** he had **chronic back pain with vertebral collapse** and a paraspinal abscess.", "4": "Group B strep causes osteomyelitis in neonates, not school-age children with sickle cell.\n\n**Would be correct if** a **3-week-old** had a swollen limb and fever."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Microbiology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'MIC-0041' AND 'MIC-0060';

INSERT INTO question_counters (prefix, n) VALUES ('MIC', 60) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 60);
