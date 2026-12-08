-- PGET Paper I and FCPS Part 1: Microbiology, Bacteriology, 20 questions (MIC-0141 to MIC-0160).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0141', 'Microbiology', 'Bacteriology', 'Clostridia', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 4-month-old infant who was given honey to soothe colic develops constipation, a weak cry, poor feeding, drooping eyelids and generalised floppiness over several days. He is afebrile and alert. What is the mechanism of the illness?', '["Toxin blocks release of glycine and GABA from spinal inhibitory interneurons", "Toxin produced in the infant''s gut blocks acetylcholine release at the neuromuscular junction", "Antibodies block postsynaptic acetylcholine receptors", "Bacteria invade anterior horn cells", "Autoimmune demyelination of peripheral nerves"]', 1, 1, 'This is **infant botulism**. **Clostridium botulinum spores** in **honey** (or soil/dust) germinate in the immature infant gut, and the bacteria make toxin there. The toxin cleaves **SNARE proteins**, blocking **acetylcholine release** at cholinergic synapses, causing **descending flaccid paralysis**.

## Forms of botulism
| Form | Source |
|---|---|
| **Food-borne** | **Preformed toxin** in poorly canned or preserved food |
| **Infant** | **Spores** (honey) germinate in gut |
| Wound | Contaminated wounds, injecting drug users |

## Clinical clues
- **Afebrile, alert**, symmetrical **descending** paralysis starting with cranial nerves (ptosis, diplopia, dysphagia)
- Constipation, "floppy baby"
- Pupils may be dilated and unreactive

## Treatment
Supportive care and ventilation; **botulism immune globulin** for infants; antitoxin for adults. **No honey under 1 year.**

## Clostridial neurotoxins
| Toxin | Site | Result |
|---|---|---|
| **Botulinum** | **Neuromuscular junction** (ACh) | **Flaccid** paralysis |
| **Tetanus** | **Spinal inhibitory interneurons** (glycine, GABA) | **Spastic** paralysis |

> Honey + floppy infant + constipation + ptosis = infant botulism (blocked ACh release).', '{"0": "Blocking glycine and GABA release is how tetanus toxin causes spasms and rigidity.\n\n**Would be correct if** a newborn with an **unclean cord** had **trismus, rigidity and spasms** (neonatal tetanus).", "2": "Antibodies against acetylcholine receptors cause myasthenia gravis; transient neonatal myasthenia occurs in babies of affected mothers.\n\n**Would be correct if** a newborn of a **mother with myasthenia gravis** was weak in the first days of life.", "3": "Invasion of anterior horn cells is how poliovirus causes asymmetric paralysis.\n\n**Would be correct if** an unvaccinated child had **fever then asymmetric** leg paralysis.", "4": "Autoimmune demyelination describes Guillain-Barré syndrome, which ascends and is rare in infants.\n\n**Would be correct if** an older child had **ascending** weakness after a diarrhoeal illness."}'),
  ('MIC-0142', 'Microbiology', 'Bacteriology', 'Staphylococci', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A hospital isolate of Staphylococcus aureus is resistant to cloxacillin, cefazolin and all other β-lactams except ceftaroline. Which mechanism explains this resistance?', '["Production of a penicillinase (β-lactamase)", "Altered D-Ala-D-Lac cell wall precursor", "Altered penicillin-binding protein (PBP2a) encoded by the mecA gene", "Efflux pump expulsion of β-lactams", "Reduced porin channels in the outer membrane"]', 2, 2, '**MRSA** carries the **mecA gene** (on the **SCCmec** element), which encodes **PBP2a**. PBP2a has **low affinity for β-lactams**, so the bacterium keeps building its cell wall despite the drug. This makes MRSA resistant to **nearly all β-lactams**, including **anti-staphylococcal penicillins** (methicillin, cloxacillin) and most cephalosporins. **Ceftaroline** (a 5th-generation cephalosporin) binds PBP2a.

## Treatment of MRSA
| Setting | Drugs |
|---|---|
| Serious infection | **Vancomycin**, daptomycin (not for pneumonia), linezolid |
| Skin infection (community) | Co-trimoxazole, doxycycline, clindamycin |
| Carrier decolonisation | **Mupirocin** nasal, chlorhexidine wash |

## Resistance mechanisms compared
| Organism | Mechanism |
|---|---|
| **MRSA** | **PBP2a (mecA)** |
| Penicillin-resistant S. aureus | **β-lactamase** (still sensitive to cloxacillin) |
| **VRE** | **D-Ala-D-Ala to D-Ala-D-Lac** |
| Pseudomonas | Porin loss, efflux pumps |

> MRSA = mecA → PBP2a → resistant to all β-lactams except ceftaroline.', '{"0": "Penicillinase destroys penicillin but not cloxacillin, which is designed to resist it.\n\n**Would be correct if** the isolate were resistant to **penicillin and ampicillin** but **sensitive to cloxacillin**.", "1": "D-Ala-D-Lac precursors explain vancomycin resistance in enterococci (VRE).\n\n**Would be correct if** an **Enterococcus** was resistant to **vancomycin**.", "3": "Efflux pumps contribute to resistance in Gram-negatives and to tetracycline and macrolide resistance.\n\n**Would be correct if** the question asked about **tetracycline resistance** in many bacteria.", "4": "Staphylococci are Gram-positive and have no outer membrane porins.\n\n**Would be correct if** the question asked about **carbapenem resistance in Pseudomonas** due to loss of OprD porin."}'),
  ('MIC-0143', 'Microbiology', 'Bacteriology', 'Staphylococci', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 19-year-old woman using a tampon develops sudden high fever, vomiting, watery diarrhoea, hypotension and a diffuse red ''sunburn'' rash. A week later the skin of her palms and soles peels. Blood cultures are negative. What is the mechanism?', '["An endotoxin triggers complement activation alone", "Bacterial invasion of the bloodstream causes septic shock", "A toxin ADP-ribosylates elongation factor 2", "IgE-mediated mast cell degranulation", "A superantigen toxin binds MHC class II and T-cell receptors outside the antigen groove, activating many T cells"]', 0, 4, 'This is **toxic shock syndrome (TSS)** from **TSST-1**, made by **Staphylococcus aureus** colonising a **tampon**, nasal packing or wound. TSST-1 is a **superantigen**: it links the **MHC class II** molecule to the **Vβ region of T-cell receptors** outside the normal peptide groove, activating up to **20% of T cells** at once. The result is a **cytokine storm** (IL-2, IFN-γ, TNF-α).

## Features
Fever, **hypotension**, **diffuse erythroderma**, **desquamation of palms and soles** (1 to 2 weeks), multi-organ involvement. **Blood cultures often negative** in staphylococcal TSS (toxin, not invasion).

## Treatment
Remove the source (tampon), fluids, **anti-staphylococcal antibiotic + clindamycin** (stops toxin synthesis), IVIG in severe cases.

## Superantigens
| Organism | Toxin |
|---|---|
| **S. aureus** | **TSST-1**, enterotoxins |
| **S. pyogenes** | **SpeA/SpeC** (streptococcal TSS, often with necrotising fasciitis; **blood cultures positive**) |

> Tampon + shock + sunburn rash + later peeling = staphylococcal TSS (superantigen).', '{"0": "Endotoxin (LPS) is from Gram-negative bacteria and acts through TLR4 on macrophages, not by binding T-cell receptors.\n\n**Would be correct if** a patient had **Gram-negative septic shock** with E. coli in blood culture.", "1": "Blood cultures are negative and the disease is toxin-mediated, not from bloodstream invasion.\n\n**Would be correct if** blood cultures had grown organisms in a patient with **bacteraemic septic shock**.", "2": "ADP-ribosylation of EF-2 is the action of diphtheria toxin and Pseudomonas exotoxin A.\n\n**Would be correct if** a child had a **grey pharyngeal membrane** and myocarditis.", "3": "IgE-mediated degranulation causes anaphylaxis with urticaria, wheeze and angioedema, not later desquamation.\n\n**Would be correct if** the reaction occurred **minutes after a bee sting** or penicillin injection."}'),
  ('MIC-0144', 'Microbiology', 'Bacteriology', 'Streptococci', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 68-year-old man has sudden fever, rigors, productive cough with rust-coloured sputum and right lower lobe consolidation. Sputum shows Gram-positive lancet-shaped diplococci. The isolate is alpha-haemolytic, bile soluble and sensitive to optochin. Which virulence factor is most important?', '["M protein", "Protein A", "Polysaccharide capsule", "Coagulase", "Lipoteichoic acid only"]', 2, 2, '**Streptococcus pneumoniae** is the commonest cause of **community-acquired pneumonia**, otitis media, sinusitis and adult meningitis. Its main virulence factor is the **polysaccharide capsule**, which prevents **phagocytosis**. Antibodies against the capsule (as in vaccines) give protection.

## Identification
| Test | Result |
|---|---|
| Gram stain | **Lancet-shaped diplococci** |
| Haemolysis | **Alpha** (green) |
| **Optochin** | **Sensitive** (viridans streptococci resistant) |
| **Bile solubility** | **Soluble** |
| **Quellung reaction** | Capsule swelling with antiserum |
| Urinary antigen | Rapid test |

## Other virulence factors
**Pneumolysin** (toxin), **IgA protease**.

## Risk of invasive disease
**Asplenia** (sickle cell, splenectomy), elderly, alcohol, HIV, complement deficiency.

## Prevention
**PCV** (conjugate, children; in Pakistan''s EPI) and **PPSV23** (elderly).

> Pneumococcus: optochin sensitive, bile soluble; capsule is the key virulence factor.', '{"0": "M protein is the key antiphagocytic protein of Streptococcus pyogenes.\n\n**Would be correct if** the organism were **beta-haemolytic, bacitracin-sensitive** group A strep.", "1": "Protein A binds the Fc portion of IgG and belongs to Staphylococcus aureus.\n\n**Would be correct if** the organism were a **coagulase-positive** staphylococcus.", "3": "Coagulase is produced by Staphylococcus aureus, not streptococci.\n\n**Would be correct if** the isolate were Gram-positive **cocci in clusters** forming clots in plasma.", "4": "Lipoteichoic acid is in all Gram-positive cell walls and is not the main defence of pneumococcus.\n\n**Would be correct if** the question asked which Gram-positive cell wall component triggers **TLR2** inflammation."}'),
  ('MIC-0145', 'Microbiology', 'Bacteriology', 'Enterococci', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A patient in the ICU after abdominal surgery develops bacteraemia with Gram-positive cocci in pairs and short chains. They grow in 6.5% NaCl and bile esculin and are resistant to vancomycin. Which drug is suitable?', '["Ceftriaxone", "Linezolid", "Cloxacillin", "Vancomycin at a higher dose", "Aztreonam"]', 1, 1, 'This is **vancomycin-resistant Enterococcus (VRE)**, usually **E. faecium**. Enterococci are **intrinsically resistant to cephalosporins** and grow in **6.5% NaCl** and **bile esculin**. In VRE, the **vanA/vanB** genes change the cell wall precursor from **D-Ala-D-Ala to D-Ala-D-Lac**, which vancomycin cannot bind.

## Treatment of VRE
- **Linezolid** (50S, blocks initiation complex)
- **Daptomycin** (membrane depolarisation)
- Tigecycline (not for bacteraemia alone)

## Enterococcal infections
UTI, **biliary and abdominal infections**, **endocarditis** (after GI or GU procedures), line infections.

For susceptible E. faecalis endocarditis: **ampicillin + ceftriaxone** (or ampicillin + gentamicin).

> Enterococci never respond to cephalosporins alone; VRE: linezolid or daptomycin.', '{"0": "Enterococci are intrinsically resistant to cephalosporins (low-affinity PBPs).\n\n**Would be correct if** the organism were **Streptococcus pneumoniae** sensitive to ceftriaxone.", "2": "Cloxacillin has no useful activity against enterococci.\n\n**Would be correct if** the isolate were **MSSA** (methicillin-sensitive Staph aureus).", "3": "Raising the dose cannot overcome a changed binding target.\n\n**Would be correct if** the organism were vancomycin-sensitive MRSA with a **low trough level**.", "4": "Aztreonam has activity only against Gram-negative bacteria.\n\n**Would be correct if** the patient had a **Pseudomonas** infection and a severe penicillin allergy."}'),
  ('MIC-0146', 'Microbiology', 'Bacteriology', 'Streptococci', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 10-year-old girl had a sore throat 3 weeks ago that was not treated. She now has fever, migrating pain and swelling of large joints, a new apical pansystolic murmur and a raised ESR. ASO titre is high. What is the mechanism of the heart damage?', '["Direct bacterial invasion of the heart valves", "Immune complex deposition in glomeruli", "Pyrogenic exotoxin acting as a superantigen on the myocardium", "Molecular mimicry: antibodies against streptococcal M protein cross-react with cardiac myosin", "Vegetations from bacteraemia during the sore throat"]', 3, 3, 'This is **acute rheumatic fever**, a **type II hypersensitivity** reaction 2 to 4 weeks after **group A streptococcal pharyngitis** (not skin infection). Antibodies against **M protein** cross-react with **cardiac myosin**, valves and joints (**molecular mimicry**).

## Jones criteria (with evidence of recent strep infection)
| Major | Minor |
|---|---|
| **Carditis** (pancarditis, mitral regurgitation) | Fever |
| **Migratory polyarthritis** | Arthralgia |
| **Sydenham chorea** | Raised ESR/CRP |
| **Erythema marginatum** | Prolonged PR interval |
| **Subcutaneous nodules** | |

## Pathology
**Aschoff bodies** with **Anitschkow (caterpillar) cells**. Chronic disease: **mitral stenosis**.

## Prevention
Treat strep throat with **penicillin**; secondary prophylaxis with **benzathine penicillin** every 3 to 4 weeks.

> Strep throat then carditis + arthritis = rheumatic fever (M protein mimicry).', '{"0": "The valves are not infected; the damage is immune-mediated after the infection.\n\n**Would be correct if** a patient had **bacterial endocarditis** with positive blood cultures and vegetations.", "1": "Immune complex deposition in glomeruli describes post-streptococcal glomerulonephritis (type III).\n\n**Would be correct if** a child had **cola-coloured urine, oedema and hypertension** after strep infection.", "2": "Pyrogenic exotoxins cause scarlet fever and streptococcal toxic shock, not rheumatic carditis.\n\n**Would be correct if** the child had a **sandpaper rash and strawberry tongue** during the throat infection.", "4": "Rheumatic fever does not cause infective vegetations from bacteraemia.\n\n**Would be correct if** a patient with an **old rheumatic valve** developed fever and **viridans streptococci** in blood after dental work."}'),
  ('MIC-0147', 'Microbiology', 'Bacteriology', 'Streptococci', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A pregnant woman at 36 weeks has a rectovaginal swab that grows beta-haemolytic, bacitracin-resistant, CAMP-positive streptococci that hydrolyse hippurate. What should be done to protect the baby?', '["Oral amoxicillin for 7 days now, no further action", "Caesarean section regardless of other factors", "Intravenous penicillin during labour", "Treat the baby with antibiotics only if symptomatic after birth, with no maternal treatment", "Vaccinate the baby at birth"]', 2, 2, 'The organism is **Streptococcus agalactiae (group B streptococcus, GBS)**. About 10 to 30% of women carry it. Transmission during delivery can cause **early-onset neonatal sepsis, pneumonia and meningitis**. **Intrapartum IV penicillin** (or ampicillin) given at least 4 hours before birth prevents most early-onset disease. Treating earlier in pregnancy does not work because recolonisation occurs.

## Identification
| Test | Group B |
|---|---|
| Haemolysis | Beta |
| **Bacitracin** | **Resistant** (group A sensitive) |
| **CAMP test** | **Positive** |
| **Hippurate** | **Hydrolysed** |

## Neonatal meningitis causes
**GBS**, **E. coli (K1 capsule)**, **Listeria**: empiric **ampicillin + gentamicin** (or cefotaxime).

> GBS carrier in pregnancy: IV penicillin in labour.', '{"0": "Antenatal oral antibiotics do not eradicate carriage; GBS returns by delivery.\n\n**Would be correct if** GBS caused a **urinary tract infection** in pregnancy (treat now and also give intrapartum antibiotics).", "1": "Caesarean section is not indicated for GBS carriage alone.\n\n**Would be correct if** there were an **obstetric indication** such as placenta praevia.", "3": "Waiting for symptoms misses the chance to prevent early-onset sepsis, which can be rapidly fatal.\n\n**Would be correct if** the mother was **GBS negative** and the baby had no risk factors.", "4": "No GBS vaccine is in routine use.\n\n**Would be correct if** the question asked about **hepatitis B vaccine** given at birth."}'),
  ('MIC-0148', 'Microbiology', 'Bacteriology', 'Actinomycetes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 50-year-old kidney transplant recipient has cough, fever and a cavitating lung lesion, followed by headache and focal seizures. CT shows a brain abscess. Sputum shows branching, beaded Gram-positive filaments that are weakly acid-fast on modified Ziehl-Neelsen stain. What is the treatment?', '["Penicillin G alone", "Isoniazid and rifampicin", "Amphotericin B", "Co-trimoxazole (high dose), often with another agent", "Metronidazole"]', 3, 3, '**Nocardia** (N. asteroides complex) is an **aerobic**, **branching**, Gram-positive filamentous bacterium found in **soil**. It is **weakly (partially) acid-fast** on modified stain. In the **immunocompromised** (transplant, steroids, HIV) it causes **lung infection** that spreads to the **brain (abscess)** and skin.

## Treatment
**High-dose co-trimoxazole** (sulfonamides) for months; add imipenem or amikacin for severe or CNS disease.

## Nocardia vs Actinomyces
| Feature | **Nocardia** | **Actinomyces** |
|---|---|---|
| Oxygen | **Aerobic** | **Anaerobic** |
| Acid-fast | **Weakly** | No |
| Source | **Soil** (inhaled) | **Normal oral flora** |
| Disease | **Lung + brain**, immunocompromised | **Cervicofacial abscess, sinuses, sulfur granules** |
| Treatment | **Sulfonamides (co-trimoxazole)** | **Penicillin** |

"**SNAP**": **S**ulfonamides for **N**ocardia; **A**ctinomyces gets **P**enicillin.

> Immunosuppressed + lung + brain abscess + weakly acid-fast branching rods = Nocardia: co-trimoxazole.', '{"0": "Penicillin treats Actinomyces, which is anaerobic and not acid-fast.\n\n**Would be correct if** a patient had a **jaw swelling with sinuses discharging sulfur granules** after dental work.", "1": "TB drugs do not treat Nocardia, which is only weakly acid-fast and branching.\n\n**Would be correct if** sputum showed **strongly acid-fast, non-branching rods** (Mycobacterium tuberculosis).", "2": "Amphotericin B is antifungal and has no effect on Nocardia, a bacterium.\n\n**Would be correct if** the brain lesions were from **mucormycosis** or Cryptococcus.", "4": "Metronidazole covers anaerobes and amoebae, not Nocardia.\n\n**Would be correct if** the brain abscess came from **anaerobic** spread from the middle ear or sinuses."}'),
  ('MIC-0149', 'Microbiology', 'Bacteriology', 'Zoonoses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 40-year-old sheep farmer develops fever, severe headache, atypical pneumonia and raised liver enzymes a few weeks after the lambing season. Months later he has culture-negative endocarditis. Which organism is responsible?', '["Brucella melitensis", "Coxiella burnetii", "Bacillus anthracis", "Leptospira interrogans", "Francisella tularensis"]', 1, 1, '**Q fever** is caused by **Coxiella burnetii**, an obligate intracellular bacterium. It is spread by **inhaling dust** contaminated by **birth products (placenta, amniotic fluid)** of sheep, goats and cattle, so cases follow **lambing**. Unlike rickettsiae, it needs **no arthropod vector** and causes **no rash**.

## Features
- **Acute**: fever, headache, **atypical pneumonia**, **hepatitis** (granulomas: **doughnut granulomas**)
- **Chronic**: **culture-negative endocarditis** (especially with valve disease)
- Spore-like form very resistant; infectious dose tiny

## Diagnosis
**Serology** (phase II antibodies for acute, phase I for chronic).

## Treatment
**Doxycycline**; chronic endocarditis: doxycycline + hydroxychloroquine for 18 months or more.

## Culture-negative endocarditis causes
**Coxiella**, **Bartonella**, **HACEK**, Brucella, Tropheryma whipplei, prior antibiotics.

> Lambing + pneumonia + hepatitis, then culture-negative endocarditis = Q fever.', '{"0": "Brucella causes undulant fever, sweats, arthritis and sacroiliitis, often from raw milk.\n\n**Would be correct if** a farmer who drank **unpasteurised milk** had **weeks of undulant fever**, sweats and back pain.", "2": "Anthrax causes a painless black eschar or severe inhalational disease with mediastinal widening.\n\n**Would be correct if** a wool worker had a **painless black eschar** with marked oedema.", "3": "Leptospirosis follows water contaminated with rat urine and causes jaundice and renal failure.\n\n**Would be correct if** a flood victim had **jaundice, AKI and conjunctival suffusion**.", "4": "Tularaemia follows contact with rabbits or tick bites, causing an ulcer with regional lymphadenopathy.\n\n**Would be correct if** a hunter who skinned **rabbits** had a hand ulcer with large axillary nodes."}'),
  ('MIC-0150', 'Microbiology', 'Bacteriology', 'Staphylococci', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 65-year-old man with a prosthetic hip replaced 8 months ago has persistent hip pain and a raised CRP. Joint aspirate grows Gram-positive cocci in clusters that are coagulase negative and novobiocin sensitive. Which virulence feature allows this organism to cause this infection?', '["Exfoliative toxin", "TSST-1 superantigen", "Panton-Valentine leucocidin", "Urease production", "Biofilm (slime) production on foreign material"]', 0, 4, '**Staphylococcus epidermidis** is normal skin flora, but it produces a **biofilm (extracellular polysaccharide slime)** that sticks to **prosthetic joints, heart valves, catheters and shunts**. The biofilm protects the bacteria from antibiotics and host defences, so infections are **low-grade and persistent**, and often need **removal of the device**.

## Coagulase-negative staphylococci
| Organism | Novobiocin | Disease |
|---|---|---|
| **S. epidermidis** | **Sensitive** | **Prosthetic device, line infections** |
| **S. saprophyticus** | **Resistant** | **UTI in young sexually active women** |
| S. lugdunensis | | Aggressive endocarditis |

Treatment: **vancomycin** (most are methicillin resistant) ± rifampicin (penetrates biofilm), plus device revision.

A single positive blood culture may be a **contaminant**; repeated positive cultures with a device suggest true infection.

> Coagulase-negative, novobiocin sensitive + prosthesis = S. epidermidis (biofilm).', '{"0": "Exfoliative toxin is made by S. aureus and causes staphylococcal scalded skin syndrome.\n\n**Would be correct if** a neonate had **widespread blistering and peeling** with a positive Nikolsky sign.", "1": "TSST-1 is a superantigen of S. aureus causing toxic shock syndrome.\n\n**Would be correct if** a woman using a **tampon** had shock and a sunburn rash.", "2": "PVL is a toxin of community MRSA causing necrotising skin infections and pneumonia.\n\n**Would be correct if** a young adult had **recurrent boils** or necrotising pneumonia after influenza.", "3": "Urease is a feature of Proteus and Staph saprophyticus (in urine) but not the key to device infection.\n\n**Would be correct if** the question were about **struvite stones** from Proteus."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0151', 'Microbiology', 'Bacteriology', 'Antibacterial drugs', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A patient with severe community-acquired pneumonia is given a macrolide. Which statement about its mechanism and a key adverse effect is correct?', '["Binds the 30S subunit, causing misreading; causes nephrotoxicity", "Inhibits DNA gyrase; causes tendon rupture", "Binds the 50S subunit, blocking translocation; can prolong the QT interval", "Inhibits folate synthesis; causes marrow suppression", "Inhibits cell wall cross-linking; causes seizures"]', 2, 2, '**Macrolides** (azithromycin, clarithromycin, erythromycin) bind the **23S rRNA of the 50S subunit** and block **translocation** of the growing peptide. They are **bacteriostatic** and cover **atypical pathogens** (**Mycoplasma, Chlamydia, Legionella**), plus many respiratory Gram-positives.

## Adverse effects
- **QT prolongation** (avoid with other QT drugs)
- **GI upset** (erythromycin is a **motilin agonist**: used for gastroparesis)
- **Cholestatic hepatitis**
- **CYP3A4 inhibition** (clarithromycin, erythromycin; azithromycin least)

## Protein synthesis inhibitors
| Site | Drugs | Memory aid |
|---|---|---|
| **30S** | **A**minoglycosides, **T**etracyclines | "buy AT 30" |
| **50S** | **C**hloramphenicol, **C**lindamycin, **E**rythromycin (macrolides), **L**inezolid | "CCEL at 50" |

Resistance: **methylation of the ribosomal binding site (erm genes)**, efflux.

> Macrolides: 50S, block translocation; beware QT prolongation.', '{"0": "Misreading at the 30S subunit with nephrotoxicity describes aminoglycosides.\n\n**Would be correct if** the drug were **gentamicin**, which also causes ototoxicity.", "1": "DNA gyrase inhibition with tendon rupture describes fluoroquinolones.\n\n**Would be correct if** the drug were **levofloxacin** or ciprofloxacin.", "3": "Folate synthesis inhibition with marrow suppression describes co-trimoxazole.\n\n**Would be correct if** the drug were **trimethoprim-sulfamethoxazole**.", "4": "Cell wall inhibition with seizures at high dose describes penicillins and carbapenems (imipenem).\n\n**Would be correct if** the drug were **imipenem** in a patient with renal failure."}'),
  ('MIC-0152', 'Microbiology', 'Bacteriology', 'Antibacterial drugs', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 68-year-old man with pyelonephritis is given gentamicin once daily. Why is once-daily dosing preferred over three divided doses, given the same total dose?', '["Time above MIC is what matters for aminoglycosides", "It avoids the need to monitor renal function", "It prevents ototoxicity completely", "Concentration-dependent killing with a post-antibiotic effect, and less renal uptake", "It makes the drug bacteriostatic rather than bactericidal"]', 3, 3, '**Aminoglycosides** show **concentration-dependent killing** and a long **post-antibiotic effect**, so a high peak is more effective than steady levels. **Uptake into renal tubular cells is saturable**, so one large dose causes **less accumulation** than several small doses. Extended-interval dosing is therefore as effective and less nephrotoxic.

## Aminoglycosides
| Feature | Detail |
|---|---|
| Mechanism | Bind **30S**, cause **misreading**; **bactericidal** |
| Entry | Needs **oxygen-dependent transport**: no activity against **anaerobes** |
| Spectrum | **Gram-negative aerobes**; synergy with β-lactams for enterococci, staphylococci |
| Toxicity | **Nephrotoxicity** (reversible, ATN), **ototoxicity** (irreversible: cochlear and vestibular), **neuromuscular blockade**, teratogenic |
| Monitoring | **Trough** levels and creatinine |

They are **inactive at acidic pH** and in abscesses.

> Aminoglycosides: concentration-dependent killing + saturable renal uptake = once-daily dosing.', '{"0": "Time above MIC governs β-lactams, not aminoglycosides.\n\n**Would be correct if** the drug were **piperacillin** or meropenem, where prolonged infusions help.", "1": "Renal function and drug levels still need monitoring with once-daily dosing.\n\n**Would be correct if** the question asked about a drug with **no renal clearance** and a wide safety margin.", "2": "Ototoxicity risk is reduced but not eliminated and is irreversible when it occurs.\n\n**Would be correct if** the question asked about an entirely **non-ototoxic** alternative such as a β-lactam.", "4": "Aminoglycosides remain bactericidal; the dosing schedule does not change that.\n\n**Would be correct if** the question asked about **clindamycin** or macrolides, which are bacteriostatic."}'),
  ('MIC-0153', 'Microbiology', 'Bacteriology', 'Antibacterial drugs', 'hard', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A patient on anti-tuberculosis treatment develops numbness and tingling in both feet after 6 weeks. Which drug is responsible and which vitamin prevents this?', '["Isoniazid; pyridoxine (vitamin B6)", "Rifampicin; vitamin K", "Ethambutol; vitamin A", "Pyrazinamide; vitamin C", "Streptomycin; thiamine"]', 0, 0, '**Isoniazid** causes **peripheral neuropathy** by increasing excretion of **pyridoxine (B6)**, which is needed for neurotransmitter and myelin metabolism. **Pyridoxine 10 to 25 mg daily** prevents it, especially in **diabetes, pregnancy, alcohol use, malnutrition, HIV and renal failure**.

## First-line anti-TB drugs
| Drug | Mechanism | Main toxicity |
|---|---|---|
| **Isoniazid** | Inhibits **mycolic acid** synthesis (needs KatG activation) | **Hepatitis**, **peripheral neuropathy**, drug-induced lupus |
| **Rifampicin** | Inhibits **DNA-dependent RNA polymerase** | **Orange secretions**, hepatitis, **CYP450 induction** (fails oral contraceptives, warfarin) |
| **Pyrazinamide** | Disrupts membrane transport (acidic pH) | **Hyperuricaemia (gout)**, hepatitis |
| **Ethambutol** | Inhibits **arabinosyl transferase** | **Optic neuritis** (red-green colour loss) |
| **Streptomycin** | 30S | Ototoxicity, nephrotoxicity |

Isoniazid neuropathy is worse in **slow acetylators**.

> Isoniazid neuropathy: give pyridoxine.', '{"1": "Rifampicin causes orange secretions, hepatitis and enzyme induction, not neuropathy; vitamin K is used for warfarin reversal.\n\n**Would be correct if** the patient noticed **orange urine** or his warfarin stopped working.", "2": "Ethambutol causes optic neuritis; vitamin A does not prevent it.\n\n**Would be correct if** the patient complained of **blurred vision and loss of red-green discrimination**.", "3": "Pyrazinamide causes hyperuricaemia and hepatitis, not neuropathy.\n\n**Would be correct if** the patient developed a **painful swollen big toe** (gout).", "4": "Streptomycin causes ototoxicity and nephrotoxicity; thiamine deficiency neuropathy relates to alcohol or poor diet.\n\n**Would be correct if** the patient had **hearing loss and vertigo** on an injectable regimen."}'),
  ('MIC-0154', 'Microbiology', 'Bacteriology', 'General bacteriology', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A hospital unit sterilises surgical instruments in an autoclave at 121 °C and 15 psi for 15 minutes. Which test organism and method confirm that the cycle is effective?', '["A culture of Escherichia coli on blood agar", "Visual inspection for cleanliness only", "Spores of Clostridium tetani in broth", "Growth of Staphylococcus aureus after the cycle", "Spores of Geobacillus stearothermophilus as a biological indicator"]', 0, 4, '**Autoclaving (moist heat)** kills by **denaturing proteins**. Its effectiveness is validated with **biological indicators**: strips of **Geobacillus stearothermophilus spores**, which are the most heat-resistant practical test organism. If they do not grow after the cycle, sterilisation succeeded. Chemical indicators (tape, Bowie-Dick test) check steam penetration but not killing.

## Sterilisation methods
| Method | Conditions | Use | Indicator organism |
|---|---|---|---|
| **Autoclave** | 121 °C, 15 psi, 15 min (or 134 °C, 3 min) | Instruments, media, dressings | **G. stearothermophilus** |
| **Hot air oven** | 160 °C, 2 h | Glassware, oils, powders | **Bacillus atrophaeus** |
| **Ethylene oxide** | Gas | Plastics, endoscopes | B. atrophaeus |
| Ionising radiation | Gamma | Disposables | B. pumilus |
| **Pasteurisation** | 63 °C 30 min / 72 °C 15 s | Milk (not sterilisation) | |
| Filtration | 0.22 µm | Heat-labile fluids | |

Prions need **134 °C with NaOH** or disposables.

> Autoclave validation uses Geobacillus stearothermophilus spores.', '{"0": "E. coli is a vegetative organism killed easily and is not a validation indicator.\n\n**Would be correct if** the question asked about a test organism for **disinfectant** efficacy testing of a surface.", "1": "Visual cleanliness shows decontamination, not sterility.\n\n**Would be correct if** the question asked about the first step of instrument processing (**cleaning**).", "2": "C. tetani spores are pathogenic and less heat-resistant than Geobacillus; they are not used.\n\n**Would be correct if** the question asked which organism causes **tetanus** from soil-contaminated wounds.", "3": "S. aureus is a vegetative organism and far less resistant than spores.\n\n**Would be correct if** the question asked which organism tests **hand hygiene** or carriage."}'),
  ('MIC-0155', 'Microbiology', 'Bacteriology', 'Hospital infection', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'An intensive care unit has an outbreak of ventilator-associated pneumonia with a multidrug-resistant Gram-negative rod that is oxidase negative, non-lactose fermenting and resistant to carbapenems because of a carbapenemase. Which single measure most reduces spread between patients?', '["Routine environmental fogging with disinfectant", "Giving all patients prophylactic antibiotics", "Screening all staff for nasal carriage", "Hand hygiene with contact precautions and cohorting", "Daily chest X-rays"]', 3, 3, 'Multidrug-resistant Gram-negative organisms such as **Acinetobacter baumannii** and carbapenem-resistant Enterobacterales spread largely by **hands and contaminated equipment**. **Hand hygiene**, **contact precautions** (gloves and gowns), dedicated equipment and **cohorting** of affected patients are the core measures, with environmental cleaning and **antibiotic stewardship**.

## Carbapenem resistance
| Mechanism | Examples |
|---|---|
| **Carbapenemases** | **KPC**, **NDM-1** (common in South Asia), OXA-48 |
| Porin loss + efflux | Pseudomonas |

Treatment options: **colistin/polymyxin B**, **ceftazidime-avibactam** (not NDM), tigecycline, high-dose meropenem combinations, depending on susceptibility.

## Preventing VAP
Head elevation 30 to 45°, sedation breaks and daily weaning assessment, oral care, avoid unnecessary ventilator circuit changes.

> MDR Gram-negative outbreak: hand hygiene, contact precautions, cohorting, stewardship.', '{"0": "Fogging may supplement terminal cleaning but does not replace hand hygiene and precautions.\n\n**Would be correct if** the question asked about **terminal disinfection** of a room after discharge in a spore outbreak.", "1": "Prophylactic antibiotics increase resistance and do not stop transmission.\n\n**Would be correct if** the question asked about **surgical prophylaxis** before a clean-contaminated operation.", "2": "Staff nasal screening is relevant to Staphylococcus aureus outbreaks, not Gram-negative ones.\n\n**Would be correct if** the outbreak were due to **MRSA** linked to a carrier.", "4": "Imaging helps diagnosis but does not reduce transmission.\n\n**Would be correct if** the question asked how to **diagnose** ventilator-associated pneumonia."}'),
  ('MIC-0156', 'Microbiology', 'Bacteriology', 'Enteric fever', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 17-year-old in Karachi has 10 days of fever rising in a stepwise pattern, headache, abdominal discomfort and constipation. Pulse is 78/min with a temperature of 39.5 °C. Blood culture grows Salmonella Typhi resistant to ampicillin, chloramphenicol, co-trimoxazole, fluoroquinolones and ceftriaxone. Which treatment is appropriate?', '["Oral ciprofloxacin", "Intravenous ceftriaxone", "Oral amoxicillin", "Co-trimoxazole", "Azithromycin or meropenem"]', 0, 4, 'This is **extensively drug-resistant (XDR) typhoid**, which emerged in **Hyderabad, Sindh in 2016** and spread across Pakistan. XDR S. Typhi is resistant to **first-line drugs plus fluoroquinolones and third-generation cephalosporins**, leaving **azithromycin** and **carbapenems (meropenem)**.

## Enteric fever
| Feature | Detail |
|---|---|
| Organism | **Salmonella** Typhi/Paratyphi (Gram-negative, motile, H2S positive) |
| Spread | **Faeco-oral**; **humans are the only reservoir** |
| Clues | **Stepwise fever**, **relative bradycardia**, rose spots, splenomegaly, **leucopenia** |
| Week 3 risk | **Intestinal perforation and haemorrhage** (Peyer patch necrosis) |
| Best test | **Blood culture** (bone marrow most sensitive); Widal is unreliable |
| Carriers | **Gallbladder** (chronic carriage; linked to gallstones and gallbladder cancer) |

## Prevention
**Typhoid conjugate vaccine (TCV)** is in Pakistan''s EPI; safe water and sanitation.

> XDR typhoid in Pakistan: azithromycin or a carbapenem.', '{"0": "The isolate is fluoroquinolone resistant, which is now widespread in South Asia.\n\n**Would be correct if** the isolate were **fully sensitive** typhoid in a region without quinolone resistance.", "1": "XDR strains are resistant to third-generation cephalosporins, which is what defines XDR typhoid.\n\n**Would be correct if** the isolate were **MDR but cephalosporin sensitive**.", "2": "Amoxicillin resistance is part of the MDR pattern.\n\n**Would be correct if** the question asked about treating a **chronic gallbladder carrier** with a sensitive strain (plus cholecystectomy).", "3": "Co-trimoxazole resistance is also part of the MDR pattern.\n\n**Would be correct if** the question asked about **Nocardia** or Pneumocystis."}'),
  ('MIC-0157', 'Microbiology', 'Bacteriology', 'Mycobacteria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 35-year-old woman is started on standard treatment for pulmonary tuberculosis. Three weeks later she is jaundiced with ALT 10 times the upper limit of normal. Which combination of her drugs is most likely responsible, and what is the immediate step?', '["Isoniazid, rifampicin and pyrazinamide; stop all hepatotoxic drugs and reintroduce after liver tests improve", "Ethambutol alone; reduce the dose", "Streptomycin; add pyridoxine", "Rifampicin alone; continue treatment unchanged", "Pyrazinamide alone; replace it with isoniazid"]', 0, 0, '**Drug-induced liver injury** is the commonest serious adverse effect of TB treatment. **Isoniazid, rifampicin and pyrazinamide** are all hepatotoxic (pyrazinamide the most, isoniazid the most frequent). When ALT is **more than 5 times normal**, or **more than 3 times with symptoms or jaundice**, **all hepatotoxic drugs are stopped**.

## Management
1. Stop **isoniazid, rifampicin, pyrazinamide**
2. If treatment is still needed urgently, bridge with **non-hepatotoxic drugs** (ethambutol, a fluoroquinolone, an injectable)
3. Once ALT falls **below twice normal** and symptoms settle, **reintroduce one at a time** (usually rifampicin first, then isoniazid; pyrazinamide often omitted)
4. Exclude **viral hepatitis** and alcohol

## Standard regimen
**2 months HRZE**, then **4 months HR** (DOTS).

> Hepatotoxicity: stop H, R and Z, then reintroduce stepwise.', '{"1": "Ethambutol is not notably hepatotoxic; its main toxicity is optic neuritis.\n\n**Would be correct if** she had **blurred vision** with reduced red-green discrimination.", "2": "Streptomycin is not hepatotoxic; pyridoxine prevents isoniazid neuropathy, not hepatitis.\n\n**Would be correct if** she had developed **numb feet** on isoniazid.", "3": "Continuing hepatotoxic drugs despite jaundice risks fulminant liver failure.\n\n**Would be correct if** ALT were only **mildly raised without symptoms**, where monitoring may continue.", "4": "Both isoniazid and rifampicin are hepatotoxic too; replacing pyrazinamide with isoniazid makes no sense as isoniazid is already in the regimen.\n\n**Would be correct if** the question asked which drug is **most** hepatotoxic (pyrazinamide) in a regimen choice discussion."}'),
  ('MIC-0158', 'Microbiology', 'Bacteriology', 'Anaerobes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 60-year-old man has a foul-smelling lung abscess in the right lower lobe after an episode of unconsciousness from alcohol intoxication. Gram stain of aspirate shows mixed flora with Gram-negative rods and Gram-positive cocci; culture on routine aerobic media is negative. Which treatment is appropriate?', '["Clindamycin or a beta-lactam with a beta-lactamase inhibitor", "Gentamicin", "Aztreonam", "Cloxacillin alone", "Ciprofloxacin alone"]', 0, 0, 'Aspiration of **oral anaerobes** (Prevotella, Fusobacterium, Peptostreptococcus, Bacteroides) after loss of consciousness causes a **foul-smelling lung abscess**, often in the **dependent segments** (right lower lobe, or posterior segment of the right upper lobe when supine).

## Treatment
**Clindamycin**, or **ampicillin-sulbactam / co-amoxiclav / piperacillin-tazobactam**; metronidazole alone misses aerobic streptococci.

## Anaerobes
| Feature | Detail |
|---|---|
| Clues | **Foul smell**, gas, abscess, necrotic tissue, **no growth on aerobic culture** |
| Above the diaphragm | Mouth flora: Prevotella, Fusobacterium, Peptostreptococcus |
| Below the diaphragm | **Bacteroides fragilis** |
| Drugs | **Metronidazole**, clindamycin, carbapenems, β-lactam/inhibitor combinations, moxifloxacin |
| Ineffective | **Aminoglycosides** (need oxygen for uptake), aztreonam |

> Aspiration + foul-smelling abscess = anaerobes: clindamycin or a β-lactam/inhibitor combination.', '{"1": "Aminoglycosides need oxygen-dependent uptake and do not work against anaerobes.\n\n**Would be correct if** the infection were a **Gram-negative aerobic** pyelonephritis.", "2": "Aztreonam covers only aerobic Gram-negatives.\n\n**Would be correct if** a penicillin-allergic patient needed cover for **Pseudomonas**.", "3": "Cloxacillin covers staphylococci only.\n\n**Would be correct if** the abscess followed **staphylococcal pneumonia** after influenza.", "4": "Ciprofloxacin has poor anaerobic cover; moxifloxacin is better.\n\n**Would be correct if** the infection were a **Gram-negative urinary** or enteric infection."}'),
  ('MIC-0159', 'Microbiology', 'Bacteriology', 'Vibrio and related', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'During a flood, many people develop sudden profuse painless watery diarrhoea described as looking like rice water, with rapid dehydration and no fever. Which mechanism causes the fluid loss?', '["Toxin ADP-ribosylates Gs protein, raising cyclic AMP and driving chloride secretion", "Invasion of colonic epithelium with ulceration", "Toxin inactivates the 60S ribosomal subunit", "Blockade of neurotransmitter release in enteric neurons", "Immune complex deposition in the gut wall"]', 0, 0, '**Cholera toxin** (Vibrio cholerae) has a **B subunit** that binds **GM1 ganglioside** and an **A subunit** that **ADP-ribosylates the Gs alpha subunit**, locking it on. **Adenylyl cyclase** then runs continuously, **cyclic AMP** rises, and the **CFTR channel** pumps out **chloride** with sodium and water. The mucosa is **not invaded**, so there is **no blood and no fever**.

## Cholera
| Feature | Detail |
|---|---|
| Organism | **Comma-shaped**, oxidase positive, **alkaline-loving**; grows on **TCBS** |
| Serogroups | **O1** (classical, El Tor) and O139 |
| Stool | **Rice-water**, no blood |
| Treatment | **ORS / IV Ringer lactate** (the mainstay); **doxycycline** or azithromycin shortens shedding |
| Prevention | Safe water, **oral cholera vaccine** |

## Diarrhoea toxin mechanisms
| Toxin | Action |
|---|---|
| **Cholera / LT of ETEC** | ↑ cAMP (Gs) |
| **ST of ETEC** | ↑ cGMP |
| **Pertussis** | Inhibits **Gi** |
| **Shiga / EHEC** | Inactivates **60S** ribosome |

> Cholera toxin: Gs ADP-ribosylation → high cAMP → massive chloride and water loss.', '{"1": "Invasion with ulceration describes Shigella and EIEC dysentery, with blood, mucus and fever.\n\n**Would be correct if** patients had **bloody stools with tenesmus** and high fever.", "2": "Inactivating the 60S ribosome is the action of Shiga toxin.\n\n**Would be correct if** a child had **bloody diarrhoea** followed by **haemolytic uraemic syndrome**.", "3": "Blocking neurotransmitter release describes botulinum and tetanus toxins.\n\n**Would be correct if** patients had **paralysis** after eating canned food.", "4": "Immune complexes do not cause acute secretory diarrhoea.\n\n**Would be correct if** the question were about **post-infectious** immune-mediated disease such as reactive arthritis."}'),
  ('MIC-0160', 'Microbiology', 'Bacteriology', 'Mycobacteria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A sputum sample from a patient with suspected tuberculosis is stained by the Ziehl-Neelsen method. Which cell wall component makes the organism retain carbol fuchsin after acid-alcohol decolourisation?', '["Peptidoglycan with teichoic acid", "Mycolic acid in the lipid-rich cell wall", "Lipopolysaccharide outer membrane", "A polysaccharide capsule", "Mycoplasma-like sterol membrane"]', 1, 1, '**Mycobacteria** have a cell wall rich in **long-chain mycolic acids** bound to arabinogalactan and peptidoglycan. This waxy layer traps **carbol fuchsin** and resists decolourisation by acid-alcohol, so the bacilli stain **red (acid-fast)** against a blue background. It also makes them resistant to drying, disinfectants and many antibiotics, and causes slow growth.

## Staining and culture
| Method | Detail |
|---|---|
| **Ziehl-Neelsen** | Hot carbol fuchsin, acid-alcohol, methylene blue |
| **Auramine-rhodamine** | Fluorescent, more sensitive |
| **Lowenstein-Jensen** | Solid medium, 3 to 8 weeks; rough, buff, tough colonies |
| Liquid culture (MGIT) | Faster |
| **GeneXpert MTB/RIF** | Detects **M. tuberculosis DNA + rpoB** (rifampicin resistance) in 2 hours |

Also **partially acid-fast**: **Nocardia**, Cryptosporidium oocysts (modified stain).

> Acid-fastness comes from mycolic acids.', '{"0": "Peptidoglycan with teichoic acid is typical of Gram-positive bacteria and does not confer acid-fastness.\n\n**Would be correct if** the question asked why **Staphylococcus** retains crystal violet in Gram staining.", "2": "LPS is the endotoxin of Gram-negative outer membranes.\n\n**Would be correct if** the question asked which component triggers **septic shock** in Gram-negative infection.", "3": "A polysaccharide capsule resists phagocytosis but does not retain carbol fuchsin.\n\n**Would be correct if** the question asked about the **Quellung reaction** of pneumococcus.", "4": "Mycoplasma lacks a cell wall and has sterols in its membrane; it is not acid-fast.\n\n**Would be correct if** the question asked why **Mycoplasma** is not seen on Gram stain and resists β-lactams."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Microbiology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'MIC-0141' AND 'MIC-0160';

INSERT INTO question_counters (prefix, n) VALUES ('MIC', 160) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 160);
