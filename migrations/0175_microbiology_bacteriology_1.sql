-- PGET Paper I and FCPS Part 1: Microbiology, Bacteriology, 20 questions (MIC-0021 to MIC-0040).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0021', 'Microbiology', 'Bacteriology', 'Staphylococci', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Gram-positive cocci in clusters are grown from a wound abscess. Which test result best identifies Staphylococcus aureus rather than coagulase-negative staphylococci?', '["Catalase positive", "Optochin sensitive", "Bile esculin positive", "Bacitracin sensitive", "Coagulase positive"]', 0, 4, 'All staphylococci are **catalase positive** (streptococci are catalase negative). **Coagulase** (and clumping factor) separates **S. aureus** (positive) from coagulase-negative staphylococci.

```flow
Gram-positive cocci
→ catalase + → Staphylococcus
   → coagulase + → S. aureus (golden colonies, β-haemolysis, ferments mannitol)
   → coagulase - → novobiocin sensitive: S. epidermidis
                 → novobiocin resistant: S. saprophyticus
→ catalase - → Streptococcus / Enterococcus
```

## Coagulase-negative staphylococci
| Species | Disease |
|---|---|
| **S. epidermidis** | **Biofilms** on **prosthetic devices**, IV lines, shunts; common blood culture contaminant |
| **S. saprophyticus** | **UTI in young sexually active women** |

## S. aureus virulence
**Protein A** (binds Fc of IgG), coagulase, **TSST-1** (toxic shock), **enterotoxins** (heat-stable, food poisoning within 1–6 h), **exfoliatins** (scalded skin), **Panton-Valentine leukocidin** (necrotising pneumonia, boils). **MRSA**: altered PBP2a (**mecA**).

> Catalase + = staph; coagulase + = S. aureus.', '{"0": "Catalase is positive in **all** staphylococci, so it does not separate S. aureus from the others.\n\n**Would be correct if** the question asked how to tell **staphylococci from streptococci**.", "1": "Optochin sensitivity identifies Streptococcus pneumoniae among α-haemolytic streptococci.\n\n**Would be correct if** α-haemolytic, lancet-shaped diplococci came from a **pneumonia** patient.", "2": "Bile esculin positivity identifies enterococci and group D streptococci.\n\n**Would be correct if** the organism were **Enterococcus faecalis** from a urinary or endocarditis infection.", "3": "Bacitracin sensitivity identifies group A Streptococcus (S. pyogenes).\n\n**Would be correct if** **β-haemolytic** catalase-negative cocci came from a **sore throat**."}'),
  ('MIC-0022', 'Microbiology', 'Bacteriology', 'Streptococci', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 10-year-old boy has fever, migratory polyarthritis of the knees and ankles, a new apical pansystolic murmur and subcutaneous nodules, 3 weeks after an untreated sore throat. Antistreptolysin O titre is high. What is the mechanism of his illness?', '["Direct invasion of the heart valves by Streptococcus pyogenes", "Molecular mimicry: antibodies to streptococcal M protein cross-react with cardiac and joint antigens", "Immune complex deposition in the glomeruli", "Erythrogenic toxin acting as a superantigen", "Streptolysin S destroying cardiac myocytes"]', 1, 1, '**Acute rheumatic fever** follows **group A streptococcal pharyngitis** (not skin infection) after **2–4 weeks**. Antibodies against the **M protein** cross-react with **myosin, valve glycoproteins, joint and brain antigens**: **molecular mimicry** (type II hypersensitivity).

## Jones criteria (with evidence of recent GAS infection: ASO, anti-DNase B, culture)
| Major ("**J♥NES**") | Minor |
|---|---|
| **J**oints: migratory polyarthritis | Fever |
| **♥** Carditis (pancarditis; **mitral** valve) | Arthralgia |
| **N**odules (subcutaneous) | Raised ESR/CRP |
| **E**rythema marginatum | Prolonged PR interval |
| **S**ydenham chorea | |

Diagnosis: 2 major, or 1 major + 2 minor.

**Pathology**: **Aschoff bodies** with **Anitschkow (caterpillar) cells**. Long-term: **mitral stenosis**.

## Post-streptococcal sequelae compared
| | Rheumatic fever | **Post-streptococcal GN** |
|---|---|---|
| After | **Pharyngitis only** | Pharyngitis **or skin** |
| Mechanism | **Type II** (mimicry) | **Type III** (immune complex) |
| Prevented by antibiotics | **Yes** | No |

**Prevention**: treat strep throat with penicillin; secondary prophylaxis with **benzathine penicillin**.

> Rheumatic fever: M protein mimicry after strep throat.', '{"0": "Rheumatic fever is sterile inflammation; bacteria are not found in the valves.\n\n**Would be correct if** the patient had **infective endocarditis** with positive blood cultures and fever.", "2": "Immune complex deposition in glomeruli causes post-streptococcal glomerulonephritis.\n\n**Would be correct if** he had **cola-coloured urine, oedema and hypertension** with low C3.", "3": "Erythrogenic (pyrogenic) exotoxins cause scarlet fever and streptococcal toxic shock.\n\n**Would be correct if** he had a **sandpaper rash, strawberry tongue and circumoral pallor**.", "4": "Streptolysin S causes β-haemolysis on blood agar; it does not cause rheumatic carditis.\n\n**Would be correct if** the question asked what causes **β-haemolysis** of S. pyogenes colonies."}'),
  ('MIC-0023', 'Microbiology', 'Bacteriology', 'Streptococci', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 70-year-old man has community-acquired pneumonia with rust-coloured sputum. Sputum shows Gram-positive lancet-shaped diplococci. On blood agar the colonies are α-haemolytic. Which test confirms Streptococcus pneumoniae?', '["Bacitracin sensitivity", "Optochin sensitivity and bile solubility", "CAMP test positive", "Growth in 6.5% NaCl", "Coagulase positive"]', 1, 1, '**S. pneumoniae** is **α-haemolytic** (green, partial haemolysis), **optochin sensitive** and **bile soluble**. The **viridans streptococci** are also α-haemolytic but optochin resistant and bile insoluble.

## Streptococcus identification
| Organism | Haemolysis | Key test |
|---|---|---|
| **S. pneumoniae** | **α** | **Optochin sensitive, bile soluble**, Quellung + |
| Viridans group | α | Optochin **resistant** |
| **S. pyogenes (group A)** | **β** | **Bacitracin sensitive**, PYR + |
| **S. agalactiae (group B)** | **β** | Bacitracin resistant, **CAMP +**, hippurate + |
| **Enterococcus** | γ (or α) | **Bile esculin +, grows in 6.5% NaCl** |
| S. gallolyticus (bovis) | γ | Bile esculin +, no growth in 6.5% NaCl; **colon cancer** link |

## Pneumococcus
- Commonest cause of **community-acquired pneumonia**, **otitis media**, **sinusitis** and adult **meningitis**.
- Virulence: **polysaccharide capsule**, IgA protease, pneumolysin.
- Vaccines: **PCV** (conjugate, infants), **PPSV23** (adults over 65, asplenia).

> α-haemolytic + optochin sensitive + bile soluble = pneumococcus.', '{"0": "Bacitracin sensitivity identifies group A strep, which is β-haemolytic.\n\n**Would be correct if** **β-haemolytic** cocci came from a child with **pharyngitis**.", "2": "A positive CAMP test identifies group B strep.\n\n**Would be correct if** the organism came from a **neonate with sepsis or meningitis**.", "3": "Growth in 6.5% NaCl identifies Enterococcus.\n\n**Would be correct if** the organism came from a **UTI or endocarditis** after a urinary procedure.", "4": "Coagulase positivity identifies Staphylococcus aureus, which grows in clusters, not lancet-shaped diplococci.\n\n**Would be correct if** **clusters** of Gram-positive cocci came from a **post-influenza** pneumonia with cavities."}'),
  ('MIC-0024', 'Microbiology', 'Bacteriology', 'Corynebacterium', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'An unvaccinated 6-year-old in a village has fever, sore throat and a greyish membrane over the tonsils that bleeds when scraped. Neck swelling gives a ''bull neck''. Two weeks later he develops heart block. How does the toxin cause tissue damage?', '["Increasing cAMP by ADP-ribosylating Gs", "ADP-ribosylation of elongation factor 2, stopping protein synthesis", "Blocking release of acetylcholine at nerve terminals", "Blocking release of glycine and GABA from inhibitory interneurons", "Cleaving 60S ribosomal RNA"]', 1, 1, '**Diphtheria toxin** (from **Corynebacterium diphtheriae**, encoded by a **β-prophage**) has two parts: **B** binds cells, **A** **ADP-ribosylates elongation factor 2 (EF-2)**, so translation stops and the cell dies. It damages **heart** (myocarditis, arrhythmias, heart block) and **nerves** (palatal paralysis, cranial and peripheral neuropathy).

## Diphtheria
| Feature | |
|---|---|
| Organism | **Gram-positive club-shaped rods** in "Chinese letter" arrangement; **metachromatic (Babes-Ernst) granules** |
| Culture | **Loeffler serum** (granules); **tellurite agar** (black colonies) |
| Toxin test | **Elek test** (immunodiffusion) |
| Clinical | **Pseudomembrane** that bleeds, bull neck, airway obstruction |
| Treatment | **Antitoxin** (urgently) + penicillin or erythromycin; isolate |
| Prevention | **Toxoid** vaccine (DTP / pentavalent) |

## Toxins with similar or contrasting actions
| Toxin | Action |
|---|---|
| **Diphtheria**, Pseudomonas exotoxin A | **EF-2** ADP-ribosylation |
| **Shiga**, Shiga-like | Cleave **60S rRNA** |
| **Cholera**, ETEC heat-labile | ↑ cAMP (**Gs** on) |
| **Pertussis** | ↑ cAMP (**Gi** off) |
| **Tetanus** | Blocks **glycine and GABA** release |
| **Botulinum** | Blocks **ACh** release |

> Diphtheria toxin: ADP-ribosylates EF-2.', '{"0": "ADP-ribosylating Gs to raise cAMP is the action of cholera toxin and ETEC heat-labile toxin.\n\n**Would be correct if** the patient had **profuse rice-water diarrhoea**.", "2": "Blocking ACh release is the action of botulinum toxin, causing descending flaccid paralysis.\n\n**Would be correct if** a patient had **diplopia, dysphagia and descending paralysis** after eating home-canned food.", "3": "Blocking glycine and GABA release is the action of tetanus toxin, causing spastic paralysis.\n\n**Would be correct if** a patient had **lockjaw and opisthotonus** after a dirty wound.", "4": "Cleaving 60S rRNA is the action of Shiga toxin and ricin.\n\n**Would be correct if** a child had **bloody diarrhoea followed by haemolytic uraemic syndrome**."}'),
  ('MIC-0025', 'Microbiology', 'Bacteriology', 'Clostridia', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 50-year-old farmer stepped on a rusty nail 10 days ago and did not seek care. He now has jaw stiffness, a fixed grin, painful muscle spasms triggered by noise, and arching of his back. Which mechanism explains his symptoms?', '["Toxin blocks acetylcholine release at the neuromuscular junction", "Bacteria invade and destroy spinal motor neurons", "Antibodies block acetylcholine receptors", "Toxin increases cAMP in muscle cells", "Toxin blocks release of inhibitory neurotransmitters (glycine, GABA) from spinal interneurons"]', 0, 4, '**Tetanus**: **Clostridium tetani** spores germinate in anaerobic wounds and release **tetanospasmin**. The toxin travels **retrogradely** along motor axons to the spinal cord and cleaves **synaptobrevin**, blocking release of **glycine and GABA** from **Renshaw cells and inhibitory interneurons**. Without inhibition, motor neurons fire continuously: **spastic paralysis**.

## Features
| Feature | |
|---|---|
| **Trismus** (lockjaw) | Often first sign |
| **Risus sardonicus** | Fixed grin |
| **Opisthotonus** | Back arching |
| Spasms | Triggered by noise, light, touch |
| Autonomic | Tachycardia, sweating, BP swings |
| **Neonatal tetanus** | Unclean cord care; prevented by maternal tetanus toxoid |

## Management
Human **tetanus immunoglobulin**, wound debridement, **metronidazole**, benzodiazepines, quiet dark room, airway support (often ICU), and **toxoid** (disease does not give immunity).

## Tetanus vs botulism
| | **Tetanus** | **Botulism** |
|---|---|---|
| Blocks | **Glycine/GABA** (inhibitory) | **ACh** at NMJ |
| Paralysis | **Spastic** | **Flaccid**, descending |
| Both | Cleave **SNARE** proteins | |

> Tetanus toxin blocks inhibitory glycine and GABA → spastic paralysis.', '{"0": "Blocking ACh release causes **flaccid** paralysis (botulism), not spasms.\n\n**Would be correct if** he had **ptosis, diplopia and descending flaccid weakness** after home-canned food.", "1": "C. tetani stays at the wound; its toxin, not invasion, causes disease.\n\n**Would be correct if** the question were about **poliovirus**, which destroys anterior horn cells.", "2": "Antibodies against ACh receptors cause myasthenia gravis.\n\n**Would be correct if** he had **fatigable ptosis and diplopia** improving with anticholinesterase.", "3": "Raising cAMP is how cholera and pertussis toxins act.\n\n**Would be correct if** he had **profuse watery diarrhoea** from cholera toxin."}'),
  ('MIC-0026', 'Microbiology', 'Bacteriology', 'Clostridia', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 68-year-old woman develops profuse watery diarrhoea, fever and a raised white cell count on day 6 of clindamycin for a dental abscess. Colonoscopy shows yellow-white plaques on the colonic mucosa. What is the first-line treatment?', '["Oral vancomycin or fidaxomicin", "Intravenous vancomycin", "Intravenous clindamycin at a higher dose", "Oral loperamide", "Oral ciprofloxacin"]', 0, 0, 'This is **Clostridioides difficile** infection with **pseudomembranous colitis**. Antibiotics (classically **clindamycin**, also cephalosporins, co-amoxiclav, fluoroquinolones) disrupt gut flora, letting toxigenic C. difficile overgrow. **Toxin A** (enterotoxin) and **toxin B** (cytotoxin) glucosylate Rho GTPases, damaging colonocytes.

## Management
```flow
Stop the causative antibiotic if possible; contact isolation; soap-and-water hand washing
→ first episode: ORAL VANCOMYCIN or FIDAXOMICIN (metronidazole only if these unavailable, mild disease)
→ fulminant (shock, ileus, megacolon): oral/NG vancomycin + IV metronidazole ± surgery
→ recurrent: fidaxomicin, bezlotoxumab, FAECAL MICROBIOTA TRANSPLANT
```

**Diagnosis**: GDH antigen and/or PCR for toxin genes plus **toxin EIA** in stool.

**Why oral**: oral vancomycin is **not absorbed**, so it reaches high levels in the colon. IV vancomycin is **not excreted into the gut**.

**Avoid antimotility drugs** (loperamide): risk of toxic megacolon.

> C. difficile: oral vancomycin or fidaxomicin; IV vancomycin does not reach the colon.', '{"1": "IV vancomycin is not excreted into the colon, so it does not treat C. difficile.\n\n**Would be correct if** she had **MRSA bacteraemia** or another serious Gram-positive systemic infection.", "2": "Clindamycin is the likely cause; giving more worsens the problem.\n\n**Would be correct if** the question asked which antibiotic is **most associated** with triggering C. difficile.", "3": "Antimotility agents can precipitate toxic megacolon in C. difficile infection.\n\n**Would be correct if** she had **mild, non-infective diarrhoea** such as irritable bowel syndrome.", "4": "Ciprofloxacin is itself a common trigger of C. difficile and does not treat it.\n\n**Would be correct if** she had **traveller''s diarrhoea** from enterotoxigenic E. coli or severe Campylobacter infection."}'),
  ('MIC-0027', 'Microbiology', 'Bacteriology', 'Gram-positive rods', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 30-year-old woman at 32 weeks of pregnancy has a flu-like illness after eating soft unpasteurised cheese. Blood cultures grow Gram-positive rods that show tumbling motility at room temperature and grow at 4 °C. Which antibiotic is first-line?', '["Ceftriaxone alone", "Ampicillin (with or without gentamicin)", "Ciprofloxacin", "Vancomycin alone", "Metronidazole"]', 1, 1, '**Listeria monocytogenes**: a **Gram-positive rod** with **tumbling motility** at 25 °C, **β-haemolysis**, and growth at **refrigerator temperatures** ("**cold enrichment**"). It spreads from cell to cell using **actin rockets** and escapes the phagosome with **listeriolysin O**.

## Listeria
| Feature | |
|---|---|
| Sources | **Unpasteurised dairy, soft cheese**, deli meats, coleslaw |
| At risk | **Pregnancy**, **neonates**, elderly, immunocompromised (cell-mediated immunity defects) |
| Disease | **Amnionitis, abortion**, granulomatosis infantiseptica, **neonatal sepsis and meningitis**, adult meningitis |
| Treatment | **Ampicillin** ± gentamicin; co-trimoxazole if allergic |
| Resistant | **All cephalosporins** (intrinsic) |

**Empirical meningitis cover** in neonates, over-50s and immunocompromised adults adds **ampicillin** to a cephalosporin to cover Listeria.

> Pregnancy + soft cheese + tumbling Gram-positive rod = Listeria → ampicillin.', '{"0": "Listeria is intrinsically resistant to cephalosporins.\n\n**Would be correct if** the organism were **Streptococcus pneumoniae** or **Neisseria meningitidis** causing meningitis.", "2": "Ciprofloxacin has poor reliability against Listeria and is avoided in pregnancy.\n\n**Would be correct if** a non-pregnant adult had **Salmonella typhi** sensitive to quinolones.", "3": "Vancomycin alone is not the treatment of choice for Listeria.\n\n**Would be correct if** the organism were **MRSA** or penicillin-resistant pneumococcus.", "4": "Metronidazole covers anaerobes and protozoa, not Listeria.\n\n**Would be correct if** the infection were **bacterial vaginosis** or **amoebiasis**."}'),
  ('MIC-0028', 'Microbiology', 'Bacteriology', 'Gram-positive rods', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A wool sorter develops a painless papule on his forearm that becomes a vesicle and then a black necrotic eschar surrounded by marked non-pitting oedema. Smears show large Gram-positive rods in chains with a ''bamboo stick'' appearance. What is the main virulence factor besides its toxin?', '["A polysaccharide capsule", "Mycolic acid", "Lipopolysaccharide", "Protein A", "A poly-D-glutamate capsule"]', 0, 4, '**Bacillus anthracis** causes **anthrax**. It is unique in having a **protein capsule of poly-D-glutamic acid** (not polysaccharide), which resists phagocytosis.

## Anthrax toxin (three parts)
| Part | Action |
|---|---|
| **Protective antigen** | Binds cells, forms pore |
| **Oedema factor** | **Adenylate cyclase** → cAMP ↑ → **oedema** |
| **Lethal factor** | Protease (cleaves MAPKK) → cell death |

## Forms of anthrax
| Form | Source | Features |
|---|---|---|
| **Cutaneous** (95%) | Handling **wool, hides** | **Painless black eschar** with oedema ("malignant pustule") |
| **Inhalational** | Spores ("**woolsorter''s disease**") | **Haemorrhagic mediastinitis** (widened mediastinum), shock |
| Gastrointestinal | Undercooked meat | Haemorrhagic enteritis |

**Lab**: **medusa head** colonies, non-haemolytic, non-motile; **McFadyean** reaction for capsule. **Treatment**: **ciprofloxacin** or doxycycline.

> Anthrax: poly-D-glutamate capsule + oedema factor + lethal factor.', '{"0": "Polysaccharide capsules are typical of pneumococcus, Hib and meningococcus, but B. anthracis has a protein capsule.\n\n**Would be correct if** the organism were **Streptococcus pneumoniae**.", "1": "Mycolic acid is in mycobacteria and Nocardia, making them acid-fast.\n\n**Would be correct if** the organism were **Mycobacterium ulcerans** causing a skin ulcer (Buruli ulcer).", "2": "LPS is in Gram-negative outer membranes; B. anthracis is Gram-positive.\n\n**Would be correct if** the eschar were caused by a **Gram-negative** organism such as Pseudomonas (ecthyma gangrenosum).", "3": "Protein A is a virulence factor of Staphylococcus aureus, binding the Fc of IgG.\n\n**Would be correct if** the organism were **S. aureus** in clusters."}'),
  ('MIC-0029', 'Microbiology', 'Bacteriology', 'Gram-positive rods', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Twenty people develop nausea and vomiting 2 hours after eating fried rice that had been left at room temperature overnight. There is no fever and they recover within 24 hours. Which organism is most likely?', '["Bacillus cereus", "Salmonella enteritidis", "Clostridium perfringens", "Vibrio parahaemolyticus", "Campylobacter jejuni"]', 0, 0, '**Bacillus cereus** spores survive cooking; if rice is kept warm, they germinate and produce a **heat-stable emetic toxin (cereulide)**. Reheating does not destroy it. Vomiting starts **1–6 hours** later ("**fried rice syndrome**"). A diarrhoeal form (heat-labile toxin) causes watery diarrhoea after 8–16 hours.

## Food poisoning by incubation time
| Time | Organism | Typical food | Main symptom |
|---|---|---|---|
| **1–6 h** | **S. aureus** (preformed toxin) | Custard, mayonnaise, meat, dairy handled by carrier | Vomiting |
| **1–6 h** | **B. cereus** (emetic) | **Reheated rice** | Vomiting |
| 8–16 h | **C. perfringens**, B. cereus (diarrhoeal) | **Reheated meat**, stews | Watery diarrhoea, cramps |
| 12–72 h | **Salmonella** | Eggs, poultry | Fever, diarrhoea |
| 2–5 days | **Campylobacter** | Poultry, milk | Bloody diarrhoea; GBS later |
| 12–36 h | C. botulinum | Canned food, honey (infants) | Descending paralysis |

Short incubation with vomiting = **preformed toxin**.

> Vomiting 2 hours after reheated rice = B. cereus.', '{"1": "Salmonella takes 12–72 hours and causes fever with diarrhoea.\n\n**Would be correct if** people developed **fever and diarrhoea a day after** eating undercooked eggs or chicken.", "2": "C. perfringens causes watery diarrhoea and cramps 8–16 hours after reheated meat.\n\n**Would be correct if** symptoms began **overnight after a large-batch meat stew**.", "3": "V. parahaemolyticus follows raw or undercooked seafood, with diarrhoea after 12–24 hours.\n\n**Would be correct if** the group had eaten **raw shellfish**.", "4": "Campylobacter has a 2–5 day incubation with fever and bloody diarrhoea.\n\n**Would be correct if** symptoms started **3 days** after undercooked chicken or unpasteurised milk."}'),
  ('MIC-0030', 'Microbiology', 'Bacteriology', 'Clostridia', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 25-year-old man has a crush injury of the thigh contaminated with soil. Within 24 hours the wound is extremely painful, swollen and discharging thin brown fluid, with crepitus. Gram stain shows large Gram-positive rods with few white cells. Which toxin is mainly responsible for tissue destruction?', '["Tetanospasmin", "Botulinum toxin", "α-toxin (lecithinase, phospholipase C)", "Toxin B (cytotoxin)", "Exfoliative toxin"]', 2, 2, '**Gas gangrene (clostridial myonecrosis)** is caused mainly by **Clostridium perfringens**. Its **α-toxin** is a **lecithinase (phospholipase C)** that splits membrane phospholipids, destroying muscle, red cells, platelets and white cells (hence **few neutrophils** in the wound). Fermentation produces **gas** (crepitus).

## C. perfringens
| Feature | |
|---|---|
| Lab | **Double zone of β-haemolysis**; **Nagler reaction** (lecithinase, inhibited by antitoxin); **stormy fermentation** of milk |
| Diseases | **Gas gangrene**, **food poisoning** (reheated meat), necrotising enteritis |
| Treatment | **Urgent surgical debridement**, high-dose **penicillin + clindamycin** (clindamycin suppresses toxin production), hyperbaric oxygen |

## Clostridial diseases
| Species | Toxin | Disease |
|---|---|---|
| **C. perfringens** | **α-toxin** (lecithinase) | **Gas gangrene**, food poisoning |
| C. tetani | Tetanospasmin | Tetanus |
| C. botulinum | Botulinum | Botulism |
| C. difficile | Toxins A and B | Pseudomembranous colitis |

> Gas gangrene: C. perfringens α-toxin (lecithinase).', '{"0": "Tetanospasmin causes spastic paralysis, not muscle necrosis.\n\n**Would be correct if** he developed **lockjaw and spasms** days after the injury.", "1": "Botulinum toxin causes flaccid paralysis by blocking ACh release.\n\n**Would be correct if** a **wound botulism** patient (often an injecting drug user) had descending paralysis.", "3": "Toxin B is a C. difficile cytotoxin that damages colonic cells.\n\n**Would be correct if** the patient had **antibiotic-associated colitis**.", "4": "Exfoliative toxin from S. aureus splits the epidermis in scalded skin syndrome.\n\n**Would be correct if** a **young child** had widespread blistering with a positive Nikolsky sign."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0031', 'Microbiology', 'Bacteriology', 'Neisseria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'An 18-year-old hostel student has fever, headache, neck stiffness and a non-blanching purpuric rash. He becomes hypotensive, and CT later shows bilateral adrenal haemorrhage. CSF shows Gram-negative diplococci. Besides treating him, what should be given to his roommates?', '["Oral amoxicillin for 10 days", "Intravenous ceftriaxone for 7 days", "Pneumococcal vaccine only", "Single-dose ciprofloxacin (or rifampicin) as chemoprophylaxis", "No action unless they become unwell"]', 3, 3, '**Neisseria meningitidis**: Gram-negative **kidney-bean diplococci**, oxidase positive, ferments **maltose and glucose** (gonococcus ferments glucose only). **Endotoxin (LOS)** drives septic shock, **DIC** and **Waterhouse-Friderichsen syndrome** (adrenal haemorrhage).

## Close contacts need chemoprophylaxis
| Drug | Dose |
|---|---|
| **Ciprofloxacin** | Single oral dose (also in pregnancy in many guidelines) |
| Rifampicin | 2 days (interacts with OCP, colours urine orange) |
| Ceftriaxone | Single IM dose (pregnancy) |

Plus **meningococcal vaccine** for the relevant serogroup.

## Treatment of the patient
Immediate **IV ceftriaxone** (or benzylpenicillin in primary care **before transfer**), resuscitation.

## Meningitis causes by age
| Age | Organisms |
|---|---|
| Neonate | **Group B strep**, E. coli, Listeria |
| Children, young adults | **N. meningitidis**, S. pneumoniae |
| Adults, elderly | **S. pneumoniae**, N. meningitidis, Listeria (> 50) |

> Meningococcal meningitis: treat with ceftriaxone; give contacts ciprofloxacin.', '{"0": "Amoxicillin does not reliably clear nasopharyngeal carriage.\n\n**Would be correct if** the question asked about treating **acute otitis media** in a child.", "1": "IV ceftriaxone for 7 days is treatment, not prophylaxis for well contacts.\n\n**Would be correct if** the question asked how to **treat the patient** with meningococcal meningitis.", "2": "Pneumococcal vaccine does not protect against meningococcus.\n\n**Would be correct if** the patient had **pneumococcal** meningitis (contacts usually need nothing).", "4": "Close contacts carry a high risk and need prophylaxis promptly.\n\n**Would be correct if** the patient had **pneumococcal** meningitis, where contacts need no prophylaxis."}'),
  ('MIC-0032', 'Microbiology', 'Bacteriology', 'Neisseria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 24-year-old man has burning urination and a thick yellow urethral discharge 4 days after unprotected sex. Gram stain shows Gram-negative diplococci inside neutrophils. Why can he be reinfected repeatedly by the same organism, and what is the recommended treatment?', '["A polysaccharide capsule; oral penicillin", "Exotoxin production; vancomycin", "Antigenic variation of pili; ceftriaxone with treatment for chlamydia if not excluded", "Intracellular survival in macrophages; isoniazid", "Spore formation; metronidazole"]', 2, 2, '**Neisseria gonorrhoeae** changes its **pili (pilin)** and **Opa proteins** by **antigenic and phase variation**, so antibodies from a previous infection do not protect. There is **no vaccine**.

## Gonorrhoea
| Feature | |
|---|---|
| Lab | Gram-negative **intracellular diplococci**; **Thayer-Martin** medium; **NAAT** is the test of choice |
| Men | Urethritis, epididymitis |
| Women | Cervicitis, **PID**, infertility, ectopic pregnancy; often asymptomatic |
| Neonates | **Ophthalmia neonatorum** (days 2–5) |
| Disseminated | **Septic arthritis** (knee), tenosynovitis, pustular skin lesions |
| Treatment | **IM ceftriaxone**; add **doxycycline** if chlamydia not excluded; treat partners |

## Gonococcus vs meningococcus
| | Gonococcus | Meningococcus |
|---|---|---|
| Capsule | **No** | **Yes** |
| Sugar fermentation | Glucose | **Glucose + maltose** |
| Vaccine | **None** | Yes |
| Treatment | Ceftriaxone | Ceftriaxone |

> Gonorrhoea: pilus variation → no lasting immunity; treat with ceftriaxone.', '{"0": "Gonococci lack a capsule (meningococci have one), and penicillin resistance is widespread.\n\n**Would be correct if** the question asked about **meningococcus**, which has a capsule targeted by vaccines.", "1": "Gonococci do not cause disease through classic exotoxins, and vancomycin does not treat Gram-negatives.\n\n**Would be correct if** the organism were a **toxin-producing Gram-positive** such as C. difficile treated with oral vancomycin.", "3": "Intracellular survival in macrophages is typical of M. tuberculosis; isoniazid treats TB.\n\n**Would be correct if** the patient had **pulmonary tuberculosis**.", "4": "Neisseria do not form spores; metronidazole treats anaerobes and Trichomonas.\n\n**Would be correct if** he had **Trichomonas vaginalis** urethritis (frothy discharge in partner)."}'),
  ('MIC-0033', 'Microbiology', 'Bacteriology', 'Haemophilus', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 2-year-old unvaccinated child has fever, drooling, stridor and sits leaning forward. A small Gram-negative coccobacillus grows only on chocolate agar or around a Staphylococcus aureus streak on blood agar. Which growth factors does it need?', '["Cysteine and iron", "Ergosterol", "Factor X (haemin) and factor V (NAD)", "Mycolic acid", "Vitamin B12 and folate"]', 2, 2, '**Haemophilus influenzae** requires **factor X (haemin)** and **factor V (NAD+)**. **Chocolate agar** (lysed blood) releases both. On blood agar, it grows near S. aureus, which supplies NAD by lysing red cells: **satellitism**.

## H. influenzae
| Feature | |
|---|---|
| Type b (Hib) capsule | **Polyribosyl-ribitol phosphate (PRP)** |
| Hib disease | **Epiglottitis**, **meningitis**, septic arthritis, cellulitis, bacteraemia (under 5s) |
| Non-typeable | **Otitis media**, sinusitis, COPD exacerbations, conjunctivitis |
| Treatment | **Ceftriaxone** (invasive); amoxicillin ± clavulanate (mucosal) |
| Prophylaxis | Rifampicin for close contacts |
| Vaccine | **Hib conjugate** (PRP + protein), in pentavalent |

## Acute epiglottitis
"**4 Ds**": drooling, dysphagia, dysphonia, distress. **Thumb sign** on lateral neck X-ray. **Do not examine the throat**; secure the airway in theatre.

## Fastidious organisms and their needs
| Organism | Needs |
|---|---|
| **Haemophilus** | **X + V** |
| **Legionella** | **Cysteine + iron** (BCYE) |
| Bordetella | Charcoal, blood (Bordet-Gengou, Regan-Lowe) |

> H. influenzae: needs X and V, grows on chocolate agar, satellitism with S. aureus.', '{"0": "Cysteine and iron are needed by Legionella (BCYE agar).\n\n**Would be correct if** an older smoker had **pneumonia with hyponatraemia and diarrhoea** after exposure to air-conditioning water.", "1": "Ergosterol is a fungal membrane sterol, not a bacterial growth factor.\n\n**Would be correct if** the question asked about the target of **amphotericin B and azoles**.", "3": "Mycolic acid is part of the mycobacterial wall, not a growth factor.\n\n**Would be correct if** the question asked why mycobacteria are **acid-fast**.", "4": "B12 and folate are human vitamins, not growth factors for Haemophilus.\n\n**Would be correct if** the question asked about **Diphyllobothrium latum** competing for B12."}'),
  ('MIC-0034', 'Microbiology', 'Bacteriology', 'Pseudomonas', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 20-year-old with cystic fibrosis has chronic cough with green sputum. Culture grows an oxidase-positive, non-lactose-fermenting Gram-negative rod with a grape-like smell and blue-green pigment, forming mucoid colonies. Which feature explains the mucoid colonies and persistence in his lungs?', '["A poly-D-glutamate capsule", "Protein A binding IgG", "Mycolic acids in the cell wall", "Alginate (an exopolysaccharide) forming a biofilm", "Spore formation"]', 3, 3, '**Pseudomonas aeruginosa**: **aerobic, oxidase-positive, non-lactose-fermenting** Gram-negative rod. Pigments: **pyocyanin** (blue-green) and pyoverdine; **grape-like (corn taco) odour**. In cystic fibrosis, **mucoid strains** produce **alginate**, forming a **biofilm** that resists antibiotics and phagocytosis.

## Pseudomonas infections
| Setting | Infection |
|---|---|
| **Cystic fibrosis** | Chronic lung infection |
| **Burns** | Wound infection, sepsis |
| Hospital | **Ventilator pneumonia**, catheter UTI, line infection |
| Diabetes | **Malignant otitis externa** |
| Neutropenia | **Ecthyma gangrenosum**, sepsis |
| **Contact lens** wearers | **Keratitis** |
| Hot tubs | **Folliculitis** |
| Nail puncture through trainers | **Osteomyelitis** of foot |

## Virulence
**Exotoxin A** (ADP-ribosylates EF-2), endotoxin, phospholipase C, elastase.

## Anti-pseudomonal antibiotics
**Piperacillin-tazobactam**, **ceftazidime, cefepime**, carbapenems (not ertapenem), **aminoglycosides**, **ciprofloxacin** (only oral option), aztreonam, colistin.

> Mucoid Pseudomonas in CF = alginate biofilm.', '{"0": "A poly-D-glutamate capsule belongs to Bacillus anthracis.\n\n**Would be correct if** the organism were **anthrax** with a black eschar.", "1": "Protein A is a Staphylococcus aureus factor.\n\n**Would be correct if** the organism were **S. aureus**, another common CF pathogen in childhood.", "2": "Mycolic acids belong to mycobacteria; non-tuberculous mycobacteria also infect CF lungs but are acid-fast.\n\n**Would be correct if** the culture grew **Mycobacterium abscessus**.", "4": "Pseudomonas does not form spores.\n\n**Would be correct if** the organism were **Bacillus** or **Clostridium**."}'),
  ('MIC-0035', 'Microbiology', 'Bacteriology', 'Enterobacteriaceae', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 4-year-old girl had bloody diarrhoea after eating an undercooked burger at a fair. A week later she is pale, oliguric and has petechiae. Blood shows haemoglobin 7 g/dL with schistocytes, platelets 40 × 10⁹/L and creatinine 280 µmol/L. Stool culture grows a sorbitol-non-fermenting E. coli. Why should antibiotics generally be avoided?', '["The organism is resistant to all antibiotics", "Antibiotics cause pseudomembranous colitis in every child", "Antibiotics may increase release of Shiga-like toxin and worsen haemolytic uraemic syndrome", "The toxin is only released by living bacteria", "Antibiotics directly damage glomeruli"]', 2, 2, '**Enterohaemorrhagic E. coli (EHEC, O157:H7)** produces **Shiga-like toxin (verotoxin)**, which damages **endothelium** in the gut, kidney and brain, causing **haemolytic uraemic syndrome (HUS)**: **microangiopathic haemolytic anaemia, thrombocytopenia, acute kidney injury**.

Antibiotics can kill bacteria and increase **toxin release** (and toxin gene induction in the phage), so they are **generally avoided**. Treatment is **supportive** (fluids, dialysis, transfusion). Avoid antimotility drugs.

## E. coli pathotypes
| Type | Mechanism | Disease |
|---|---|---|
| **ETEC** | Heat-labile (↑ cAMP), heat-stable (↑ cGMP) toxins | **Traveller''s diarrhoea** (watery) |
| **EPEC** | Attaching and effacing | Infant diarrhoea |
| **EIEC** | Invasion (like Shigella) | Dysentery |
| **EHEC (O157:H7)** | **Shiga-like toxin**; **no sorbitol fermentation** | **Bloody diarrhoea, HUS** |
| EAEC | Aggregative adherence | Persistent diarrhoea |
| **UPEC** | **P fimbriae** | **UTI**, pyelonephritis |
| K1 capsule | | **Neonatal meningitis** |

> EHEC O157:H7 → Shiga-like toxin → HUS; avoid antibiotics.', '{"0": "EHEC is usually not resistant to all antibiotics; the concern is toxin release.\n\n**Would be correct if** the question were about **carbapenem-resistant Klebsiella** with few treatment options.", "1": "Antibiotics can cause C. difficile colitis, but that is not why they are avoided in EHEC.\n\n**Would be correct if** the question asked about **risks of clindamycin** in general.", "3": "The toxin is released as bacteria are killed and lyse; antibiotics increase this.\n\n**Would be correct if** the question were about a toxin made only by **growing** bacteria, such as preformed staphylococcal enterotoxin in food.", "4": "Antibiotics do not directly cause the glomerular injury of HUS; the toxin does.\n\n**Would be correct if** the drug were **gentamicin** causing tubular nephrotoxicity."}'),
  ('MIC-0036', 'Microbiology', 'Bacteriology', 'Enterobacteriaceae', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 22-year-old man from Karachi has had a step-ladder rising fever for 9 days, headache, abdominal pain, constipation, a relative bradycardia and faint rose-coloured spots on his trunk. Blood culture grows a non-lactose-fermenting, H2S-producing Gram-negative rod resistant to ampicillin, chloramphenicol, co-trimoxazole, fluoroquinolones and ceftriaxone. Which antibiotic is appropriate?', '["Azithromycin or a carbapenem (meropenem)", "Ciprofloxacin", "Ceftriaxone", "Ampicillin", "Chloramphenicol"]', 0, 0, 'This is **typhoid fever** caused by **extensively drug-resistant (XDR) Salmonella Typhi**, which emerged in **Sindh, Pakistan, in 2016**. XDR strains resist the first-line drugs (**ampicillin, chloramphenicol, co-trimoxazole**), **fluoroquinolones** and **third-generation cephalosporins**. Treatment: **azithromycin** (uncomplicated) or **meropenem** (complicated or severe).

## Typhoid
| Feature | |
|---|---|
| Transmission | Faecal-oral (water, food); humans only reservoir; **carriers** (gallbladder) |
| Pathogenesis | Invades **Peyer patches** → macrophages → bloodstream → reticuloendothelial system |
| Week 1 | **Step-ladder fever**, relative bradycardia, **blood culture +** |
| Week 2 | **Rose spots**, splenomegaly, **stool/urine culture +**, Widal rises |
| Week 3 | Complications: **ileal perforation**, bleeding |
| Best culture | **Bone marrow** (highest yield, even after antibiotics) |
| Prevention | Safe water, **typhoid conjugate vaccine (TCV)** in Pakistan''s EPI |

**Mnemonic for blood, bone marrow, stool, urine timing**: "**BASU**" (Blood week 1, Antibodies week 2, Stool week 3, Urine week 4).

> XDR typhoid (Pakistan): azithromycin or meropenem.', '{"1": "XDR Salmonella Typhi is resistant to fluoroquinolones.\n\n**Would be correct if** the isolate were **fluoroquinolone-sensitive** typhoid.", "2": "XDR strains are resistant to ceftriaxone by definition.\n\n**Would be correct if** the isolate were **MDR but not XDR** (resistant to first-line drugs and quinolones, sensitive to ceftriaxone).", "3": "Ampicillin is a first-line drug to which this strain is resistant.\n\n**Would be correct if** the isolate were **fully sensitive** (rare in Pakistan now).", "4": "Chloramphenicol was the classic drug, but this strain is resistant, and it carries a risk of aplastic anaemia.\n\n**Would be correct if** the isolate were sensitive in a setting **without alternatives**."}'),
  ('MIC-0037', 'Microbiology', 'Bacteriology', 'Enterobacteriaceae', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 5-year-old child at a crowded school has fever, abdominal cramps, tenesmus and frequent small stools with blood and mucus. Stool culture grows a non-lactose-fermenting, non-motile Gram-negative rod that does not produce H2S. Very few organisms (about 10-100) are enough to cause infection. Which organism is it?', '["Salmonella Typhimurium", "Vibrio cholerae", "Enterotoxigenic Escherichia coli", "Proteus mirabilis", "Shigella"]', 0, 4, '**Shigella** causes **bacillary dysentery**. It has a **very low infective dose (10–100 organisms)**, so it spreads person-to-person in crowded settings. It **invades colonic M cells**, spreads cell to cell (actin-based), and some species (**S. dysenteriae type 1**) make **Shiga toxin** (60S rRNA cleavage; can cause HUS).

## Shigella vs Salmonella
| Feature | **Shigella** | **Salmonella** |
|---|---|---|
| Motility | **Non-motile** | **Motile** |
| H2S | **No** | **Yes** (black colonies) |
| Lactose | Non-fermenter | Non-fermenter |
| Infective dose | **Very low** | **High** (stomach acid kills most) |
| Reservoir | Humans only | Animals (non-typhoidal), humans (Typhi) |
| Spread in body | Stays in colon mucosa | Can spread via blood |

## Infective doses
**Low**: Shigella, EHEC, Campylobacter (moderate), Giardia, Entamoeba cysts. **High**: Vibrio cholerae, Salmonella.

**Treatment**: rehydration; **azithromycin** or ciprofloxacin (depending on local resistance), ceftriaxone for severe disease.

> Dysentery, non-motile, no H2S, tiny infective dose = Shigella.', '{"0": "Salmonella is motile, produces H2S and needs a large dose.\n\n**Would be correct if** the organism produced **black colonies (H2S)** after eating undercooked eggs.", "1": "Vibrio cholerae causes painless profuse watery diarrhoea, not dysentery.\n\n**Would be correct if** stools were **rice-water** without blood.", "2": "ETEC causes watery traveller''s diarrhoea without blood.\n\n**Would be correct if** a **visitor** had watery diarrhoea without fever or blood.", "3": "Proteus is a urease-positive cause of UTI and struvite stones, not dysentery.\n\n**Would be correct if** the patient had **staghorn calculi** with alkaline urine."}'),
  ('MIC-0038', 'Microbiology', 'Bacteriology', 'Vibrio', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 30-year-old man has sudden painless profuse ''rice-water'' stools and vomiting, with severe dehydration. Comma-shaped, oxidase-positive Gram-negative rods with darting motility are seen. How does the toxin cause the diarrhoea?', '["Inhibits Gi, raising cAMP", "Raises cGMP by activating guanylyl cyclase only", "Cleaves 60S ribosomal RNA in enterocytes", "ADP-ribosylates Gs, permanently activating adenylyl cyclase and raising cAMP", "Invades and destroys the colonic mucosa"]', 3, 3, '**Cholera toxin** (A-B toxin, gene on a phage, **CTXφ**): the A subunit **ADP-ribosylates the Gs α-subunit**, locking it "on". **Adenylyl cyclase** stays active, **cAMP rises**, and **CFTR** pumps out **chloride**, with Na+ and water following: massive secretory diarrhoea. The mucosa is **not damaged**.

## Cholera
| Feature | |
|---|---|
| Organism | **Comma-shaped**, **darting motility**, oxidase +; serogroups O1, O139 |
| Culture | **TCBS** (yellow colonies), alkaline peptone water enrichment |
| Infective dose | **High** (acid sensitive; achlorhydria increases risk) |
| Stools | **Rice-water**, fishy smell, up to 1 L/hour |
| Treatment | **Rehydration (ORS, IV Ringer lactate)** is the key; antibiotic (**doxycycline**, azithromycin) shortens illness |
| ORS | Glucose-sodium **co-transport (SGLT1)** still works |

## Toxins acting on G proteins
| Toxin | Target | Result |
|---|---|---|
| **Cholera**, ETEC heat-labile | **Gs activated** | cAMP ↑ |
| **Pertussis** | **Gi inhibited** | cAMP ↑ |
| ETEC heat-stable | Guanylyl cyclase | cGMP ↑ |

> Cholera toxin: Gs locked on → cAMP ↑ → chloride and water secretion.', '{"0": "Inhibiting Gi is the mechanism of pertussis toxin.\n\n**Would be correct if** a child had **whooping cough** with lymphocytosis.", "1": "Raising cGMP is the action of ETEC heat-stable toxin, not cholera toxin.\n\n**Would be correct if** the question asked about the **heat-stable toxin of ETEC**.", "2": "Cleaving 60S rRNA is the action of Shiga toxin, causing bloody diarrhoea.\n\n**Would be correct if** a child had **bloody diarrhoea followed by HUS**.", "4": "Cholera does not invade; the mucosa stays intact.\n\n**Would be correct if** the organism were **Shigella** or **Entamoeba**, causing dysentery."}'),
  ('MIC-0039', 'Microbiology', 'Bacteriology', 'Helicobacter', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 40-year-old man has epigastric pain relieved by food. Endoscopy shows a duodenal ulcer. A rapid test on the antral biopsy turns pink within minutes. Which enzyme does the test detect, and how does it help the organism survive?', '["Catalase, which breaks down hydrogen peroxide", "Coagulase, which forms a fibrin coat", "Lecithinase, which damages membranes", "Urease, which produces ammonia to neutralise gastric acid", "β-Lactamase, which destroys penicillin"]', 3, 3, '**Helicobacter pylori** is a curved, **flagellated**, microaerophilic Gram-negative rod. Its **urease** splits urea into **ammonia and CO2**, raising local pH so it survives in the stomach mucus. The **rapid urease (CLO) test** detects the pH rise (phenol red turns **pink**).

## H. pylori
| Feature | |
|---|---|
| Diseases | **Duodenal ulcer** (~90%), **gastric ulcer** (~70%), chronic antral gastritis, **gastric adenocarcinoma**, **MALT lymphoma** |
| Virulence | **Urease**, flagella, **CagA**, VacA |
| Non-invasive tests | **Urea breath test**, **stool antigen** (stop PPI 2 weeks, antibiotics 4 weeks before) |
| Invasive | Rapid urease test, histology, culture |
| Treatment | **PPI + 2 antibiotics** (e.g. clarithromycin + amoxicillin) or bismuth quadruple therapy, 14 days |

**Other urease-positive organisms**: Proteus, Klebsiella, S. saprophyticus, Ureaplasma, Cryptococcus, Nocardia.

**MALT lymphoma** can regress after H. pylori eradication.

> H. pylori: urease → ammonia; positive rapid urease test.', '{"0": "Catalase breaks down H2O2; it is not what the rapid biopsy test detects.\n\n**Would be correct if** the question asked which enzyme lets organisms survive in **chronic granulomatous disease** patients.", "1": "Coagulase is a S. aureus enzyme.\n\n**Would be correct if** the question asked how to identify **Staphylococcus aureus**.", "2": "Lecithinase is the α-toxin of C. perfringens.\n\n**Would be correct if** the question asked about **gas gangrene**.", "4": "β-Lactamase causes resistance to penicillins but does not help survival in acid.\n\n**Would be correct if** the question asked why **amoxicillin alone** fails against some organisms."}'),
  ('MIC-0040', 'Microbiology', 'Bacteriology', 'Enterobacteriaceae', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 55-year-old man with alcohol dependence has sudden fever, rigors and cough with thick, blood-stained ''currant jelly'' sputum. Chest X-ray shows right upper lobe consolidation with a bulging fissure. Sputum grows a lactose-fermenting, mucoid, non-motile Gram-negative rod. Which organism is most likely?', '["Klebsiella pneumoniae", "Streptococcus pneumoniae", "Haemophilus influenzae", "Legionella pneumophila", "Pseudomonas aeruginosa"]', 0, 0, '**Klebsiella pneumoniae** is a **heavily encapsulated** (mucoid colonies), **non-motile**, **lactose-fermenting** Gram-negative rod. It causes **lobar pneumonia** in **alcoholics, diabetics** and aspiration, often **upper lobe**, with **cavitation** and abscess. The thick capsule gives **currant jelly sputum** and a **bulging fissure**.

## Pneumonia clues
| Organism | Typical clue |
|---|---|
| **S. pneumoniae** | Commonest; **rusty sputum**, lobar |
| **Klebsiella** | **Alcoholics**, **currant jelly sputum**, upper lobe, cavities |
| **S. aureus** | **After influenza**, cavities, pneumatoceles |
| **Legionella** | **Hyponatraemia**, diarrhoea, confusion, air-conditioning; urinary antigen |
| **Mycoplasma** | Young adults, **cold agglutinins**, bullous myringitis, rash |
| **Pseudomonas** | Cystic fibrosis, ventilator, bronchiectasis |
| **Anaerobes** | Aspiration, foul sputum, right lower lobe |

**Hospital Klebsiella** may carry **ESBL** or **carbapenemase (KPC, NDM)**: major resistance threat.

> Alcoholic + currant jelly sputum + mucoid lactose fermenter = Klebsiella.', '{"1": "Pneumococcus is the commonest cause but is a Gram-positive diplococcus with rusty sputum.\n\n**Would be correct if** sputum showed **Gram-positive lancet-shaped diplococci**.", "2": "H. influenzae is a small coccobacillus needing X and V factors; it does not ferment lactose on MacConkey.\n\n**Would be correct if** a **COPD** patient had an exacerbation with a coccobacillus on chocolate agar.", "3": "Legionella does not grow on routine media and is diagnosed by urinary antigen.\n\n**Would be correct if** he had **hyponatraemia, diarrhoea and confusion** after a hotel stay.", "4": "Pseudomonas is a non-lactose fermenter with a green pigment.\n\n**Would be correct if** the patient were **ventilated in ICU** or had cystic fibrosis."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Microbiology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'MIC-0021' AND 'MIC-0040';

INSERT INTO question_counters (prefix, n) VALUES ('MIC', 40) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 40);
