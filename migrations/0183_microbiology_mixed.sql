-- PGET Paper I and FCPS Part 1: Microbiology, Bacteriology, 20 questions (MIC-0181 to MIC-0200).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0181', 'Microbiology', 'Bacteriology', 'Urinary tract infection', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 24-year-old sexually active woman has dysuria, frequency and suprapubic discomfort for 2 days without fever or flank pain. Urine dipstick is positive for nitrites and leucocyte esterase. Which organism is most likely and which virulence factor allows it to ascend the urinary tract?', '["Staphylococcus aureus with protein A", "Proteus mirabilis with urease", "Pseudomonas aeruginosa with exotoxin A", "Candida albicans with germ tubes", "Escherichia coli with P fimbriae for adherence to uroepithelium"]', 0, 4, '**Uncomplicated cystitis** in young women is caused by **Escherichia coli** in about 80% of cases. **Uropathogenic E. coli** carries **P fimbriae (pap genes)** and type 1 fimbriae that bind **uroepithelial receptors**, allowing it to resist flushing and ascend from the urethra.

## Urinary pathogens
| Organism | Clue |
|---|---|
| **E. coli** | Commonest; nitrite positive (reduces nitrate) |
| **Staphylococcus saprophyticus** | Young sexually active women; **novobiocin resistant** |
| **Proteus mirabilis** | **Urease**: alkaline urine, **struvite stones**, swarming growth |
| **Klebsiella** | Diabetes, catheters |
| **Enterococcus** | Catheters, after instrumentation |
| **Pseudomonas** | Hospital, catheters, structural abnormality |

## Points
- **Nitrite** positive suggests Gram-negative organisms that reduce nitrate; Staph saprophyticus and Enterococcus are often nitrite negative
- Treatment of cystitis: **nitrofurantoin**, fosfomycin or co-trimoxazole (local resistance permitting); **3 to 5 days**
- Pyelonephritis (fever, flank pain) needs systemic agents and longer treatment

> Cystitis in a young woman: E. coli with P fimbriae.', '{"0": "Staphylococcus aureus in urine suggests haematogenous spread or a foreign body, and protein A is not a urinary adhesin.\n\n**Would be correct if** the patient had **bacteraemia with a renal abscess**.", "1": "Proteus urease matters for stone formation and alkaline urine, which is not described here.\n\n**Would be correct if** the urine were **alkaline** with a **struvite stone** on imaging.", "2": "Pseudomonas affects catheterised or structurally abnormal urinary tracts, not healthy young women.\n\n**Would be correct if** the patient had a **long-term catheter** and had received several antibiotic courses.", "3": "Candiduria usually reflects catheters, diabetes or antibiotics, and germ tubes are a laboratory identification feature.\n\n**Would be correct if** a **diabetic with a catheter** on broad-spectrum antibiotics grew yeast in urine."}'),
  ('MIC-0182', 'Microbiology', 'Bacteriology', 'Meningitis', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 25-year-old man has fever, severe headache, neck stiffness and photophobia for 1 day. CSF shows 2,000 neutrophils/µL, protein 1.8 g/L and glucose 1.2 mmol/L against a blood glucose of 6 mmol/L. Which empirical treatment is appropriate while awaiting culture?', '["Intravenous aciclovir alone", "Oral doxycycline", "Intravenous ceftriaxone with dexamethasone", "Anti-tuberculosis therapy", "Observation with analgesia"]', 2, 2, 'The CSF shows **bacterial meningitis**: **neutrophil predominance**, **high protein** and **low glucose** (CSF:blood glucose ratio below 0.4). In a young adult the likely organisms are **Neisseria meningitidis** and **Streptococcus pneumoniae**, so **ceftriaxone** is given, with **dexamethasone** (given just before or with the first antibiotic dose) to reduce hearing loss and mortality in pneumococcal disease.

## CSF patterns
| Feature | **Bacterial** | **Viral** | **Tuberculous / fungal** |
|---|---|---|---|
| Cells | **Neutrophils**, high | Lymphocytes, moderate | **Lymphocytes** |
| Protein | **High** | Normal or slightly high | **Very high** |
| Glucose | **Low** | Normal | **Low** |
| Onset | Hours | Days | **Weeks** |

## Age and empirical cover
| Group | Organisms | Antibiotics |
|---|---|---|
| Neonate | **GBS, E. coli, Listeria** | Ampicillin + gentamicin/cefotaxime |
| Child and adult | **Pneumococcus, meningococcus**, Hib | **Ceftriaxone** (+ vancomycin where resistance is a concern) |
| Over 50, pregnant, immunosuppressed | Add **Listeria** | Add **ampicillin** |

Do not delay antibiotics for imaging or lumbar puncture when the patient is very ill.

> Neutrophilic CSF with low glucose: ceftriaxone plus dexamethasone now.', '{"0": "Aciclovir treats herpes encephalitis, which gives a lymphocytic CSF with normal glucose.\n\n**Would be correct if** he had **confusion and seizures** with lymphocytes and red cells in CSF and temporal lobe changes.", "1": "Doxycycline is used for rickettsial and atypical infections, not acute bacterial meningitis.\n\n**Would be correct if** he had a **tick bite with rash and fever** suggesting rickettsial disease.", "3": "TB meningitis develops over weeks with lymphocytes and very high protein.\n\n**Would be correct if** the illness had lasted **weeks** with cranial nerve palsies and a lymphocytic CSF.", "4": "Untreated bacterial meningitis is rapidly fatal.\n\n**Would be correct if** the CSF were normal and the diagnosis were **migraine** or viral illness without meningism."}'),
  ('MIC-0183', 'Microbiology', 'Bacteriology', 'Bone and joint infection', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 7-year-old child has fever and refuses to bear weight on the right leg. There is tenderness over the distal femoral metaphysis and a raised CRP. Blood culture grows Staphylococcus aureus. Why is the metaphysis of a growing child the usual site?', '["The metaphysis has no blood supply", "Sluggish blood flow in metaphyseal capillary loops favours bacterial seeding", "Bacteria enter through the joint capsule", "The growth plate actively attracts neutrophils", "Periosteum is absent in children"]', 1, 1, 'In children, **acute haematogenous osteomyelitis** typically begins in the **metaphysis of long bones** because the **capillary loops there make sharp turns with slow, turbulent flow** and the sinusoidal vessels lack phagocytic lining, so circulating bacteria lodge easily. The growth plate limits spread into the joint in older children, but in infants vessels cross it, so **septic arthritis** often accompanies osteomyelitis.

## Organisms
| Setting | Organism |
|---|---|
| Any age (commonest) | **Staphylococcus aureus** |
| **Sickle cell disease** | **Salmonella** |
| Neonates | GBS, E. coli, S. aureus |
| **Puncture wound through shoe** | **Pseudomonas** |
| Prosthesis | **S. epidermidis** |
| Vertebral, chronic | **Mycobacterium tuberculosis** (Pott disease) |
| Human or animal bite | Mixed, **Pasteurella** (cats) |

## Management
**Blood cultures**, MRI (early changes; X-ray is normal for 10 to 14 days), prolonged antibiotics, drainage of abscess or sequestrum.

**Sequestrum** (dead bone) and **involucrum** (new surrounding bone) mark chronic disease.

> Child''s metaphysis: slow capillary flow lets bacteria settle.', '{"0": "The metaphysis is in fact highly vascular; that is why it is seeded.\n\n**Would be correct if** the question asked why **sequestra** persist, as dead bone loses its blood supply.", "2": "Haematogenous spread, not joint capsule entry, is the usual route in children.\n\n**Would be correct if** the question asked how infection spreads in **penetrating trauma** or after surgery.", "3": "The growth plate does not attract neutrophils; it acts as a relative barrier in older children.\n\n**Would be correct if** the question asked why **infants** develop concurrent septic arthritis, as vessels cross the plate.", "4": "Children have a thick, loosely attached periosteum, which is why subperiosteal abscesses form readily.\n\n**Would be correct if** the question asked why children form **large subperiosteal abscesses**."}'),
  ('MIC-0184', 'Microbiology', 'Bacteriology', 'Sexually transmitted infections', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 26-year-old man has a painless, firm, indurated ulcer on the penis with non-tender inguinal lymphadenopathy for 2 weeks. Dark-field microscopy of exudate shows motile spirochaetes. What is the treatment?', '["Oral azithromycin 1 g as a single dose", "A single intramuscular dose of benzathine penicillin G", "Oral aciclovir for 7 days", "Intramuscular ceftriaxone", "Topical podophyllin"]', 1, 1, 'This is **primary syphilis** with a **chancre**: single, **painless**, **indurated**, clean-based, with painless regional lymphadenopathy. The organism is **Treponema pallidum**, too thin for Gram stain and seen on **dark-field microscopy** or by PCR.

## Treatment
**Benzathine penicillin G 2.4 million units intramuscularly, single dose** for early syphilis (primary, secondary, early latent). Late latent needs 3 weekly doses; neurosyphilis needs IV penicillin. Penicillin allergy: doxycycline (not in pregnancy; pregnant women are **desensitised** and given penicillin).

Warn about the **Jarisch-Herxheimer reaction** (fever, chills, myalgia hours after treatment from released antigens).

## Stages
| Stage | Features |
|---|---|
| **Primary** | **Painless chancre**, 3 weeks after exposure |
| **Secondary** | Weeks to months: rash **including palms and soles**, **condylomata lata**, mucous patches, lymphadenopathy |
| Latent | Asymptomatic, serology positive |
| **Tertiary** | **Gummas**, **cardiovascular** (aortitis), **neurosyphilis** (tabes dorsalis, general paralysis, **Argyll Robertson pupils**) |

## Serology
**Non-treponemal (VDRL, RPR)**: screening and follow-up of activity; **treponemal (TPHA, FTA-ABS)**: confirmation, stays positive for life.

> Painless indurated chancre: single dose of benzathine penicillin G.', '{"0": "Azithromycin is used for chlamydia and sometimes chancroid; syphilis resistance to macrolides is widespread.\n\n**Would be correct if** the diagnosis were **chlamydial urethritis**.", "2": "Aciclovir treats genital herpes, which gives painful vesicles and shallow ulcers.\n\n**Would be correct if** the ulcers were **multiple, painful** and preceded by vesicles.", "3": "Ceftriaxone treats gonorrhoea, which causes urethral discharge rather than an indurated ulcer.\n\n**Would be correct if** he had **purulent urethral discharge** with Gram-negative diplococci.", "4": "Podophyllin treats genital warts caused by HPV.\n\n**Would be correct if** he had **soft cauliflower-like warts** rather than an ulcer."}'),
  ('MIC-0185', 'Microbiology', 'Bacteriology', 'Gastrointestinal infection', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 30-year-old man has dyspepsia and epigastric pain. Endoscopy shows a duodenal ulcer and biopsy shows curved Gram-negative rods in the antral mucus layer that are urease positive. How does the organism survive gastric acid?', '["Urease converts urea to ammonia, buffering the local acid", "It forms heat-resistant spores", "It has an acid-resistant waxy mycolic acid coat", "It lives entirely inside parietal cells", "It secretes an exotoxin that destroys acid-producing cells immediately"]', 0, 0, '**Helicobacter pylori** is a curved, **flagellated**, Gram-negative rod that lives in the **gastric mucus layer**. Its **urease** splits urea into **ammonia and carbon dioxide**, raising the local pH and protecting the organism. Urease is also the basis of the **urea breath test** and the rapid urease (CLO) test.

## Disease associations
| Condition | Link |
|---|---|
| **Duodenal ulcer** | Over 90% of cases |
| Gastric ulcer | About 70% |
| **Chronic antral gastritis** | Typical |
| **Gastric adenocarcinoma** | Through atrophic gastritis and intestinal metaplasia |
| **Gastric MALT lymphoma** | Often regresses after eradication |

## Diagnosis and treatment
| Test | Note |
|---|---|
| **Urea breath test**, stool antigen | Non-invasive, confirm eradication (stop PPI first) |
| Biopsy with rapid urease or histology | At endoscopy |
| Serology | Cannot distinguish past from present infection |

Treatment: **triple therapy** (PPI + amoxicillin + clarithromycin) or quadruple therapy with bismuth, for 14 days.

> H. pylori urease buffers acid; it also drives the breath test.', '{"1": "H. pylori does not form spores.\n\n**Would be correct if** the organism were **Clostridium** or **Bacillus**.", "2": "Mycolic acid coats belong to mycobacteria.\n\n**Would be correct if** the organism were **Mycobacterium tuberculosis**, which can cause gastric or peritoneal disease.", "3": "H. pylori lives in the mucus layer and attaches to surface epithelium, not inside parietal cells.\n\n**Would be correct if** the question asked about an **obligate intracellular** organism such as Chlamydia.", "4": "Its toxins (CagA, VacA) injure epithelium over time but are not how it survives acid.\n\n**Would be correct if** the question asked which factors promote **ulceration and cancer risk**."}'),
  ('MIC-0186', 'Microbiology', 'Bacteriology', 'Surgical infection', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 55-year-old diabetic man has rapidly spreading pain, swelling and dusky discolouration of the thigh after a minor wound, with crepitus and pain far out of proportion to the skin findings. He is hypotensive. What is the most important immediate step?', '["Elevation of the limb and oral antibiotics", "A CT scan before any intervention", "Urgent surgical exploration and debridement with broad-spectrum antibiotics", "Topical antiseptic dressings", "Await culture results before treatment"]', 2, 2, 'This is **necrotising fasciitis** (here with gas, suggesting a mixed or clostridial infection). The key is **urgent surgical exploration and radical debridement**, together with **resuscitation** and **broad-spectrum antibiotics**. Delay greatly increases mortality; imaging must not postpone surgery in an unstable patient.

## Clinical clues
- **Pain out of proportion** to skin signs
- Rapid progression, **dusky skin, bullae, crepitus, anaesthesia** of the overlying skin
- Systemic toxicity, hypotension
- "Dishwater" fluid and loss of fascial resistance at surgery

## Types
| Type | Organisms |
|---|---|
| **Type I (polymicrobial)** | Anaerobes + enterobacteria; **diabetes**, perineum (Fournier gangrene) |
| **Type II** | **Group A Streptococcus** (± S. aureus); healthy young patients, may have toxic shock |
| **Gas gangrene** | **Clostridium perfringens** (alpha toxin, a lecithinase) |

## Antibiotics
**Piperacillin-tazobactam or a carbapenem + clindamycin** (clindamycin reduces toxin production) **+ vancomycin**; IVIG is considered in streptococcal toxic shock.

> Necrotising fasciitis: operate now, resuscitate, broad antibiotics with clindamycin.', '{"0": "Oral antibiotics and elevation treat simple cellulitis and would be fatal here.\n\n**Would be correct if** he had **uncomplicated cellulitis** with no systemic toxicity, crepitus or disproportionate pain.", "1": "Imaging may support the diagnosis but must not delay surgery in an unstable patient.\n\n**Would be correct if** the diagnosis were **uncertain and the patient stable**, where CT or MRI may help.", "3": "Dressings cannot treat deep fascial necrosis.\n\n**Would be correct if** the problem were a **superficial wound** needing simple care.", "4": "Waiting for cultures delays life-saving treatment.\n\n**Would be correct if** the question asked when to **narrow** antibiotics, which is guided by culture results later."}'),
  ('MIC-0187', 'Microbiology', 'Bacteriology', 'Ear, nose and throat infection', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 6-year-old has fever, sore throat, tender anterior cervical nodes and tonsillar exudate, with no cough or runny nose. A rapid antigen test for group A Streptococcus is positive. Apart from symptom relief, what is the main reason to give penicillin?', '["To prevent acute rheumatic fever", "To prevent post-streptococcal glomerulonephritis", "To prevent infectious mononucleosis", "To eradicate carriage permanently in the whole family", "To prevent scarlet fever only"]', 0, 0, 'Treating **group A streptococcal pharyngitis** with **penicillin** (or amoxicillin; a macrolide if allergic) within 9 days prevents **acute rheumatic fever**. It also shortens symptoms, reduces spread and prevents suppurative complications (**peritonsillar abscess**, otitis media, sinusitis).

Antibiotics do **not** reliably prevent **post-streptococcal glomerulonephritis**, which can follow throat or skin infection.

## Centor criteria (modified)
Fever, **tonsillar exudate**, **tender anterior cervical nodes**, **absence of cough**, age. More criteria mean higher likelihood of streptococcal infection and justify testing.

## Group A Streptococcus
| Property | Detail |
|---|---|
| Haemolysis | **Beta**, **bacitracin sensitive**, PYR positive |
| Key antigen | **M protein** (antiphagocytic, used for typing) |
| Toxins | **Streptolysin O** (immunogenic: **ASO titre**), pyrogenic exotoxins |
| Suppurative | Pharyngitis, impetigo, erysipelas, cellulitis, necrotising fasciitis |
| **Non-suppurative** | **Rheumatic fever**, **post-streptococcal glomerulonephritis** |

> Treat strep throat to prevent rheumatic fever.', '{"1": "Antibiotics do not reliably prevent post-streptococcal glomerulonephritis.\n\n**Would be correct if** the question asked which complication **cannot** be prevented by treating the sore throat.", "2": "Infectious mononucleosis is viral (EBV) and is not prevented by antibiotics; amoxicillin can even cause a rash in it.\n\n**Would be correct if** the question asked why **amoxicillin should be avoided** when mononucleosis is suspected.", "3": "Treatment clears the current infection, but carriage can recur and routine family treatment is not recommended.\n\n**Would be correct if** there were **repeated rheumatic fever** in a household, where screening may be considered.", "4": "Scarlet fever is one manifestation, but the key reason for treatment is to prevent rheumatic fever.\n\n**Would be correct if** the question asked which rash is caused by **pyrogenic exotoxin** in strep throat."}'),
  ('MIC-0188', 'Microbiology', 'Bacteriology', 'Typhoid and enteric', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A food handler recovered from typhoid fever a year ago but her stool repeatedly grows Salmonella Typhi. She is asymptomatic. Where does the organism most often persist, and what is the main public health concern?', '["Kidney; she will develop chronic pyelonephritis", "Lung; she will relapse with pneumonia", "Bone marrow; she will become anaemic", "Gallbladder; she can transmit infection through food she prepares", "Spleen; she needs splenectomy"]', 3, 3, 'About 1 to 5% of people recovering from typhoid become **chronic carriers**, with the organism persisting in the **gallbladder** (especially with **gallstones**), shed intermittently in **stool**. Because **humans are the only reservoir**, carriers who handle food are an important source of outbreaks.

## Management of chronic carriage
- **Exclude from food handling** and from direct patient care until cleared
- **Prolonged antibiotics** (for example ciprofloxacin or azithromycin, depending on susceptibility)
- **Cholecystectomy** if gallstones are present and treatment fails
- Clearance confirmed by repeated negative stool cultures

Chronic carriage is associated with a higher risk of **gallbladder carcinoma**.

## Specimen yield by week of illness
| Week | Best specimen |
|---|---|
| 1 | **Blood** |
| 2 | Blood, **urine** |
| 3 onward | **Stool** |
| Any time | **Bone marrow** (most sensitive, especially after antibiotics) |

> Typhoid carriers harbour the organism in the gallbladder and can infect others through food.', '{"0": "Urinary carriage occurs occasionally (notably with schistosomiasis) but is not the usual site, and chronic pyelonephritis is not the concern.\n\n**Would be correct if** the patient had co-existing **urinary schistosomiasis**, which predisposes to urinary Salmonella carriage.", "1": "Typhoid does not persist in the lung.\n\n**Would be correct if** the organism were **Mycobacterium tuberculosis**, which can reactivate in the lung apices.", "2": "Bone marrow culture is useful for diagnosis but marrow is not the carriage site, and anaemia is not the main issue.\n\n**Would be correct if** the question asked which specimen is **most sensitive for diagnosis**.", "4": "The spleen enlarges during acute illness but is not the carriage site and splenectomy is not indicated.\n\n**Would be correct if** the question asked about a cause of **splenomegaly** in acute enteric fever."}'),
  ('MIC-0189', 'Microbiology', 'Bacteriology', 'Antibacterial drugs', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 7-year-old child with a severe respiratory infection should not receive doxycycline or ciprofloxacin as first choice. What is the main reason for avoiding each in children?', '["Both cause irreversible deafness", "Both cause aplastic anaemia", "Tetracyclines stain teeth and affect bone growth; fluoroquinolones may damage cartilage and tendons", "Both are inactivated by gastric acid in children", "Both cause kernicterus"]', 2, 2, '**Tetracyclines (including doxycycline)** chelate **calcium** and deposit in growing **teeth and bone**, causing **permanent discolouration** and enamel hypoplasia; they are generally avoided under 8 years (short courses may be acceptable for rickettsial disease, where benefit outweighs risk). **Fluoroquinolones** cause **cartilage and tendon damage** in animal studies, with **tendinopathy and arthropathy** reported in humans, so they are reserved for specific indications in children.

## Drugs needing care in children and pregnancy
| Drug | Problem |
|---|---|
| **Tetracyclines** | Teeth and bone, maternal hepatotoxicity |
| **Fluoroquinolones** | Cartilage, tendons |
| **Aminoglycosides** | **Fetal ototoxicity** |
| **Sulfonamides** (near term) | **Kernicterus** (displace bilirubin) |
| **Chloramphenicol** | **Grey baby syndrome**; aplastic anaemia |
| **Metronidazole** | Avoided in the first trimester by convention |
| **Trimethoprim** | Folate antagonist: avoid in the first trimester |

## Safe in pregnancy
**Penicillins**, **cephalosporins**, **erythromycin (not estolate)**, azithromycin, nitrofurantoin (avoid at term), clindamycin.

> Tetracyclines harm teeth and bone; fluoroquinolones harm cartilage and tendons.', '{"0": "Deafness is associated with aminoglycosides, not these two drugs.\n\n**Would be correct if** the drugs were **gentamicin or streptomycin**.", "1": "Aplastic anaemia is the classic risk of chloramphenicol.\n\n**Would be correct if** the drug were **chloramphenicol**.", "3": "Both drugs are well absorbed orally; absorption is reduced by milk and antacids, which is a dosing issue rather than a safety one.\n\n**Would be correct if** the question asked why they should not be taken **with milk or antacids**.", "4": "Kernicterus is a risk with sulfonamides near term.\n\n**Would be correct if** the drug were **co-trimoxazole** given to a neonate or near delivery."}'),
  ('MIC-0190', 'Microbiology', 'Bacteriology', 'Zoonoses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'After urban flooding, a sanitation worker develops high fever, severe calf and thigh myalgia, conjunctival redness without discharge, jaundice and acute kidney injury. Which organism is most likely and what is the treatment?', '["Salmonella Typhi; azithromycin", "Hepatitis A virus; supportive care", "Plasmodium falciparum; artesunate", "Dengue virus; fluids only", "Leptospira interrogans; intravenous penicillin or ceftriaxone"]', 0, 4, 'This is **leptospirosis (Weil disease)**. The spirochaete **Leptospira interrogans** is shed in **rodent urine** and enters through **skin abrasions or mucosa** during contact with **contaminated flood water**. It causes **fever, severe myalgia, conjunctival suffusion**, and in severe disease **jaundice with acute kidney injury** and pulmonary haemorrhage.

## Key points
| Aspect | Detail |
|---|---|
| Classic triad | **Fever + jaundice + renal failure** (Weil disease) |
| Distinctive signs | **Conjunctival suffusion** (redness without exudate), **calf tenderness** |
| Laboratory | Raised bilirubin with **modest transaminase rise**, raised creatinine, **thrombocytopenia**, raised CK |
| Diagnosis | PCR early; **microscopic agglutination test** (paired sera); culture is slow |
| Treatment | **IV penicillin G or ceftriaxone** (severe); **doxycycline** (mild) |
| Prevention | Rodent control, protective footwear, **doxycycline prophylaxis** for high-risk exposure |

A **Jarisch-Herxheimer** reaction can follow treatment.

> Flood exposure + fever + myalgia + conjunctival suffusion + jaundice and AKI = leptospirosis.', '{"0": "Typhoid causes stepwise fever and abdominal symptoms, not severe myalgia with conjunctival suffusion and early renal failure.\n\n**Would be correct if** he had **2 weeks of stepwise fever**, relative bradycardia and positive blood culture for Salmonella Typhi.", "1": "Hepatitis A causes jaundice with very high transaminases and does not cause severe myalgia and renal failure.\n\n**Would be correct if** transaminases were **in the thousands** with an outbreak of jaundice from contaminated water and no renal failure.", "2": "Malaria can cause jaundice and renal failure but shows parasites on blood film and lacks conjunctival suffusion and calf tenderness.\n\n**Would be correct if** the **blood film showed ring forms** with a high parasite count.", "3": "Dengue causes retro-orbital pain, rash and plasma leakage rather than jaundice with renal failure and conjunctival suffusion.\n\n**Would be correct if** he had **thrombocytopenia with rising haematocrit** and warning signs after the fever settled."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0191', 'Microbiology', 'Virology', 'Respiratory viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 68-year-old man had influenza a week ago and was improving when he suddenly deteriorated with high fever, purulent sputum and a new cavitating consolidation. Which organism most likely caused this secondary infection?', '["Staphylococcus aureus", "Mycoplasma pneumoniae", "Pneumocystis jirovecii", "Legionella pneumophila", "Respiratory syncytial virus"]', 0, 0, 'Influenza damages respiratory epithelium and impairs mucociliary clearance, so **secondary bacterial pneumonia** is common. **Staphylococcus aureus** is classically responsible for post-influenza pneumonia with **rapid deterioration, cavitation and empyema**; **Streptococcus pneumoniae** and **Haemophilus influenzae** are also frequent.

## Pattern of illness
```flow
Influenza -> improving -> sudden second deterioration with purulent sputum -> secondary bacterial pneumonia
```

## Pneumonia clues
| Clue | Organism |
|---|---|
| **Post-influenza, cavitation** | **S. aureus** |
| Rust-coloured sputum, lobar | **S. pneumoniae** |
| **Currant jelly** sputum, alcohol, diabetes | **Klebsiella** |
| Young adults, walking pneumonia, **cold agglutinins** | **Mycoplasma** |
| Air conditioning or water systems, **hyponatraemia**, diarrhoea | **Legionella** |
| Bird contact | **Chlamydia psittaci** |
| HIV with low CD4, dry cough, desaturation | **Pneumocystis** |

Treatment of staphylococcal pneumonia: **cloxacillin** (MSSA) or **vancomycin/linezolid** (MRSA).

> Sudden second deterioration after influenza with cavitation = Staphylococcus aureus.', '{"1": "Mycoplasma causes a gradual ''walking pneumonia'' in young people, not sudden cavitating disease after influenza.\n\n**Would be correct if** a **young adult** had weeks of dry cough with patchy infiltrates and a positive cold agglutinin test.", "2": "Pneumocystis affects severely immunosuppressed patients with a dry cough and diffuse ground-glass shadowing.\n\n**Would be correct if** the patient had **HIV with CD4 below 200** and exertional desaturation.", "3": "Legionella is linked to contaminated water systems, with diarrhoea, confusion and hyponatraemia, and is not a classic post-influenza complication.\n\n**Would be correct if** there were an outbreak linked to **cooling towers** with low sodium and raised liver enzymes.", "4": "RSV mainly affects infants, and a viral cause would not produce purulent sputum with cavitation.\n\n**Would be correct if** the patient were an **infant with wheeze and crackles** in winter."}'),
  ('MIC-0192', 'Microbiology', 'Virology', 'Antiviral drugs', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A patient with chronic hepatitis B is treated with tenofovir disoproxil fumarate for several years. Which adverse effects should be monitored?', '["Optic neuritis and red-green colour blindness", "Pulmonary fibrosis and thyroid dysfunction", "Peripheral neuropathy and pancreatitis as the main risks", "Aplastic anaemia", "Renal tubular dysfunction and reduced bone mineral density"]', 0, 4, '**Tenofovir disoproxil fumarate (TDF)** is a nucleotide analogue that inhibits the HBV polymerase (reverse transcriptase) and is also used in HIV treatment and pre-exposure prophylaxis. Long-term use can cause **proximal renal tubular dysfunction** (a Fanconi-like picture with phosphate wasting) and **reduced bone mineral density**. Monitoring includes **creatinine, estimated GFR, urine protein and phosphate**. **Tenofovir alafenamide (TAF)** achieves lower plasma levels and has less renal and bone effect.

## Hepatitis B antivirals
| Drug | Note |
|---|---|
| **Tenofovir (TDF/TAF)** | High potency, **very low resistance**; first line |
| **Entecavir** | High potency, low resistance; avoid as monotherapy if lamivudine resistant |
| Lamivudine | High resistance over time |
| **Pegylated interferon alfa** | Finite course; flu-like symptoms, depression, cytopenias, thyroid disease; contraindicated in decompensated cirrhosis |

Treatment suppresses virus but rarely eradicates **cccDNA**, so most patients need long-term therapy; stopping can cause a **flare**.

> Long-term tenofovir: watch kidneys (phosphate wasting) and bone density.', '{"0": "Optic neuritis with colour vision loss is caused by ethambutol.\n\n**Would be correct if** the patient were on **anti-tuberculosis treatment** including ethambutol.", "1": "Pulmonary fibrosis and thyroid problems relate to amiodarone; interferon can affect the thyroid.\n\n**Would be correct if** the question asked about adverse effects of **pegylated interferon** or amiodarone.", "2": "Peripheral neuropathy and pancreatitis are associated with older nucleoside analogues such as stavudine and didanosine.\n\n**Would be correct if** the patient were on **stavudine or didanosine**.", "3": "Aplastic anaemia is the classic risk of chloramphenicol.\n\n**Would be correct if** the drug were **chloramphenicol**."}'),
  ('MIC-0193', 'Microbiology', 'Virology', 'Viral diagnosis', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A hospital laboratory must choose a test to confirm active infection in a patient with suspected COVID-19 whose rapid antigen test is negative but whose symptoms and exposure history are strongly suggestive. Which test is most appropriate?', '["IgG serology", "Blood culture", "Reverse transcription polymerase chain reaction on a nasopharyngeal swab", "Repeat the same rapid antigen test after a month", "Sputum Gram stain"]', 2, 2, '**RT-PCR** on a **nasopharyngeal swab** is the reference test for active SARS-CoV-2 infection: it is far more **sensitive** than rapid antigen tests, which perform best at high viral loads in the first days of symptoms. A negative antigen test in a patient with a strong clinical suspicion should be followed by **PCR**.

## Virological methods
| Method | Detects | Best use |
|---|---|---|
| **PCR / RT-PCR** | **Nucleic acid** | Active infection; most sensitive; also resistance genes |
| **Antigen tests** | Viral protein | Rapid screening; less sensitive |
| **IgM serology** | Recent antibody | Recent infection (after a window) |
| **IgG serology** | Past antibody | Past infection or vaccination; **not** for acute diagnosis |
| Viral culture | Live virus | Research, reference laboratories |
| Electron microscopy | Particles | Rarely used |

Remember that **PCR can stay positive after recovery** because it detects fragments of nucleic acid rather than live virus.

> Suspected acute viral infection with a negative antigen test: do PCR.', '{"0": "IgG shows past infection or vaccination and may be negative early in illness.\n\n**Would be correct if** the question asked about a **seroprevalence survey** or evidence of past infection.", "1": "Blood cultures detect bacteria and fungi, not respiratory viruses.\n\n**Would be correct if** the patient were suspected of **bacterial sepsis**.", "3": "Repeating an insensitive test a month later cannot diagnose current illness.\n\n**Would be correct if** the question asked about **paired serology** weeks apart to show a rise in antibody titre.", "4": "A Gram stain identifies bacteria, not viruses.\n\n**Would be correct if** the patient had **purulent sputum** suggesting bacterial pneumonia."}'),
  ('MIC-0194', 'Microbiology', 'Virology', 'Herpesviruses', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'An 11-month-old infant has 3 days of high fever with few other signs. The fever then settles abruptly and a fine pink maculopapular rash appears on the trunk. He had one brief febrile seizure. Which virus is responsible?', '["Measles virus", "Rubella virus", "Parvovirus B19", "Enterovirus", "Human herpesvirus 6"]', 0, 4, 'This is **roseola infantum (exanthem subitum, sixth disease)** caused by **human herpesvirus 6** (occasionally HHV-7). The pattern is characteristic: **3 to 5 days of high fever in a well-looking infant**, then the fever **drops as the rash appears**. It is a common cause of **febrile seizures**.

## Childhood exanthems
| Disease | Agent | Clue |
|---|---|---|
| First (measles) | Measles virus | **Koplik spots**, rash spreads down, unwell |
| Second (scarlet fever) | Group A Strep | **Sandpaper rash**, strawberry tongue |
| Third (rubella) | Rubella virus | **Postauricular nodes**, mild |
| Fifth (erythema infectiosum) | **Parvovirus B19** | **Slapped cheek**, lacy limb rash |
| **Sixth (roseola)** | **HHV-6** | **Fever first, rash as fever falls** |
| Chickenpox | VZV | Itchy vesicles in different stages |

Management is **supportive**; the illness is self-limiting.

> High fever then rash as the fever breaks = roseola (HHV-6).', '{"0": "Measles causes cough, coryza, conjunctivitis and Koplik spots, with the rash appearing while the child is still febrile and unwell.\n\n**Would be correct if** the infant had **Koplik spots** and a rash spreading from the face while fever continued.", "1": "Rubella causes a mild rash with postauricular lymphadenopathy, without the striking 3-day high fever pattern.\n\n**Would be correct if** the child had **postauricular and occipital nodes** with a mild rash.", "2": "Parvovirus B19 gives bright red cheeks followed by a lacy rash, usually in older children.\n\n**Would be correct if** a **school-aged child** had slapped-cheek appearance.", "3": "Enteroviruses cause various rashes and hand, foot and mouth disease but not this classic fever-then-rash sequence.\n\n**Would be correct if** the child had **vesicles on palms, soles and mouth**."}'),
  ('MIC-0195', 'Microbiology', 'Virology', 'Hepatitis viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A man with chronic hepatitis B and cirrhosis is enrolled in a surveillance programme. Which combination is used to screen him for hepatocellular carcinoma?', '["Annual chest X-ray", "Serum HBsAg every 6 months", "Colonoscopy every 5 years", "Ultrasound of the liver every 6 months, with or without serum alpha-fetoprotein", "Serum ferritin every 3 months"]', 3, 3, 'Patients with **cirrhosis**, and selected patients with chronic hepatitis B without cirrhosis (family history, older age, high viral load), are screened for **hepatocellular carcinoma (HCC)** with **abdominal ultrasound every 6 months**, often with **alpha-fetoprotein**. AFP alone is neither sensitive nor specific enough.

## Why hepatitis B causes HCC
| Mechanism | Detail |
|---|---|
| **Chronic inflammation and regeneration** | Cirrhosis, accumulated mutations |
| **Integration of viral DNA** | Insertional effects on host genes |
| **HBx protein** | Interferes with p53 and transcription |

HBV can cause HCC **even without cirrhosis**, unlike hepatitis C where cirrhosis is usually present first.

## Reducing risk
**Vaccination** (the first anti-cancer vaccine in practice), **antiviral suppression**, avoiding alcohol, treating co-infections, reducing **aflatoxin** exposure.

> Cirrhosis: 6-monthly ultrasound (with or without AFP) for HCC.', '{"0": "A chest X-ray screens for lung disease, not liver cancer.\n\n**Would be correct if** the question asked about staging to look for **lung metastases** after a cancer was found.", "1": "HBsAg confirms infection but does not detect tumours.\n\n**Would be correct if** the question asked how to confirm **chronic infection** (HBsAg persisting beyond 6 months).", "2": "Colonoscopy screens for colorectal cancer.\n\n**Would be correct if** the question asked about screening in **ulcerative colitis** or at average risk from age 45 to 50.", "4": "Ferritin relates to iron overload, which is a different cause of liver disease.\n\n**Would be correct if** the question asked about screening for **haemochromatosis**."}'),
  ('MIC-0196', 'Microbiology', 'Parasitology', 'Malaria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A pregnant woman at 24 weeks in a malarious area is found to have a very high parasite load with placental sequestration on later examination. Which feature of Plasmodium falciparum explains sequestration in the placenta?', '["Merozoites invade trophoblast cells directly", "Infected red cells express PfEMP1, which binds chondroitin sulfate A on placental endothelium", "Hypnozoites persist in the placenta", "Gametocytes multiply in the placental villi", "The parasite forms a capsule that blocks the spiral arteries"]', 1, 1, '**Plasmodium falciparum** places the variant surface protein **PfEMP1** on infected red cells. Different PfEMP1 variants bind different receptors, giving **cytoadherence** and **sequestration** in deep tissue, which is why peripheral films may underestimate the burden.

| Receptor | Site | Consequence |
|---|---|---|
| **CSA (chondroitin sulfate A)** | **Placenta** | **Placental malaria**: low birth weight, maternal anaemia, prematurity |
| **ICAM-1** | Brain endothelium | **Cerebral malaria** |
| CD36 | Wide distribution | Microvascular obstruction |

**Rosetting** (binding to uninfected red cells) adds to obstruction. Antigenic variation of PfEMP1 (the **var** gene family) helps the parasite evade immunity, and immunity to CSA-binding variants builds with successive pregnancies, so **first pregnancies** are most affected.

## Prevention in pregnancy
**Insecticide-treated nets**, intermittent preventive treatment where recommended, prompt treatment of illness. **Artemisinin combinations** are used in the second and third trimesters.

> PfEMP1 binding CSA explains placental malaria.', '{"0": "Merozoites invade red blood cells, not trophoblast.\n\n**Would be correct if** the question asked which cells **merozoites** infect during the blood stage.", "2": "Hypnozoites are dormant liver forms of P. vivax and P. ovale and do not occur in falciparum or the placenta.\n\n**Would be correct if** the question asked why **vivax** malaria relapses.", "3": "Gametocytes are the sexual forms taken up by mosquitoes; they do not multiply in the placenta.\n\n**Would be correct if** the question asked which stage **transmits** infection to the mosquito.", "4": "Plasmodium has no capsule, and the obstruction is caused by adherent infected red cells.\n\n**Would be correct if** the question asked about an **encapsulated bacterium** resisting phagocytosis."}'),
  ('MIC-0197', 'Microbiology', 'Parasitology', 'Intestinal protozoa', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A laboratory receives a stool sample and is asked to distinguish Entamoeba histolytica from the non-pathogenic Entamoeba dispar on microscopy. Which finding on examination of a trophozoite supports E. histolytica?', '["Ingested red blood cells within the trophozoite", "Four nuclei in the cyst", "Presence of a single nucleus", "Large size over 20 µm", "Presence of flagella"]', 0, 0, '**E. histolytica** and **E. dispar** are **morphologically identical**, so microscopy alone cannot separate them. The one microscopic clue favouring **E. histolytica** is a trophozoite containing **ingested red blood cells (erythrophagocytosis)**, which reflects tissue invasion. Definitive distinction needs **stool antigen detection or PCR**.

## Entamoeba histolytica
| Stage | Features |
|---|---|
| **Trophozoite** | Motile, invasive, may contain **red cells**; killed quickly outside the body |
| **Cyst** | **Four nuclei**, infective form, resistant in water |

| Clinical form | Features |
|---|---|
| Asymptomatic carriage | Commonest |
| **Amoebic colitis** | Bloody diarrhoea, **flask-shaped ulcers**, caecum and sigmoid |
| **Liver abscess** | Right lobe, **anchovy sauce** pus, serology positive |
| Rare | Amoeboma, pleuropulmonary, pericardial spread |

Treatment: **metronidazole** for invasive disease plus a **luminal agent** to clear cysts; luminal agent alone for asymptomatic cyst passers.

> Trophozoite with ingested red cells suggests invasive E. histolytica.', '{"1": "A four-nucleate cyst is typical of the species but is identical in E. dispar.\n\n**Would be correct if** the question asked how to distinguish **Entamoeba histolytica cysts from Entamoeba coli**, which has eight nuclei.", "2": "A single nucleus is seen in trophozoites of both species.\n\n**Would be correct if** the question asked about a feature of the **trophozoite stage** in general.", "3": "Size overlaps between the two species and varies with the stage.\n\n**Would be correct if** the question asked how to separate **trophozoites from cysts** by size.", "4": "Entamoeba has no flagella; it moves with pseudopodia.\n\n**Would be correct if** the organism were **Giardia** or Trichomonas, which are flagellates."}'),
  ('MIC-0198', 'Microbiology', 'Parasitology', 'Nematodes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A mass deworming programme for school-aged children in a district aims to reduce soil-transmitted helminth infection. Which drug and interval are recommended, and why are these worms targeted in children?', '["Praziquantel weekly, because tapeworms cause seizures", "Albendazole or mebendazole every 6 to 12 months, because worm burden causes anaemia, malnutrition and poor school performance", "Ivermectin once in a lifetime, because filariasis is the main soil-transmitted worm", "Metronidazole monthly, because amoebiasis is soil transmitted", "No treatment, because the worms are harmless"]', 1, 1, 'WHO recommends **preventive chemotherapy** with a single dose of **albendazole (400 mg)** or **mebendazole (500 mg)**, given **once or twice a year** depending on local prevalence, to preschool and school-aged children in endemic areas. **Soil-transmitted helminths** (**Ascaris**, **hookworms**, **Trichuris**) cause **iron deficiency anaemia**, **protein-energy malnutrition**, growth faltering and impaired cognitive development and school attendance.

## Soil-transmitted helminths
| Worm | Route | Main harm |
|---|---|---|
| **Ascaris lumbricoides** | Ingested eggs | Obstruction, malnutrition |
| **Hookworm** | **Skin penetration** | **Iron deficiency anaemia** |
| **Trichuris trichiura** | Ingested eggs | Dysentery, **rectal prolapse** |
| Strongyloides | Skin | Autoinfection, hyperinfection |

## Complementary measures
**Sanitation and safe water**, hygiene education, footwear; deworming alone does not prevent reinfection.

Albendazole is avoided in the **first trimester** of pregnancy; it is given to pregnant women after the first trimester in highly endemic areas.

> School deworming: albendazole or mebendazole once or twice yearly, plus sanitation.', '{"0": "Praziquantel targets schistosomes and tapeworms and is not given weekly; neurocysticercosis is treated individually, not by mass weekly dosing.\n\n**Would be correct if** the programme were for **schistosomiasis** in an endemic area, where annual praziquantel is used.", "2": "Ivermectin is used in mass programmes for onchocerciasis and lymphatic filariasis, which are vector-borne rather than soil-transmitted, and is given annually.\n\n**Would be correct if** the programme targeted **onchocerciasis** with annual ivermectin.", "3": "Amoebiasis spreads through contaminated food and water and is not treated by mass chemotherapy.\n\n**Would be correct if** the question asked about treating an individual with **amoebic dysentery**.", "4": "Heavy worm burdens clearly harm growth, haemoglobin and learning.\n\n**Would be correct if** the question asked about **very light infections in adults**, where individual benefit is small."}'),
  ('MIC-0199', 'Microbiology', 'Mycology', 'Candida', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 52-year-old man with poorly controlled diabetes has an itchy, red, macerated rash in the groin folds with small satellite pustules at the edge. Skin scrapings show budding yeasts with pseudohyphae. What is the treatment?', '["Oral terbinafine for 12 weeks", "Topical steroid alone", "Oral metronidazole", "Topical azole or nystatin with keeping the area dry and improving glycaemic control", "Topical antibacterial only"]', 3, 3, 'This is **cutaneous candidiasis (candidal intertrigo)**, favoured by **moisture, obesity, diabetes and antibiotics**. **Satellite pustules** at the edge distinguish it from dermatophyte infection, which has a raised scaly active border and central clearing.

## Management
- **Topical azole** (clotrimazole, miconazole) or **nystatin**
- **Keep the area dry**, loose clothing, treat sweating
- **Improve glycaemic control** (recurrent candidiasis may be the first sign of diabetes)
- Oral fluconazole for extensive or resistant disease

## Candida vs dermatophyte in skin folds
| Feature | **Candida** | **Tinea cruris** |
|---|---|---|
| Edge | Macerated, **satellite pustules** | **Raised scaly** advancing edge |
| Centre | Uniformly red | Often clears |
| Microscopy | **Budding yeasts + pseudohyphae** | **Septate hyphae** |
| Scrotum | Often involved | Usually spared |

> Moist red rash with satellite pustules and pseudohyphae = candidal intertrigo.', '{"0": "Terbinafine is mainly for dermatophytes and nail infections; it is less effective against Candida.\n\n**Would be correct if** scrapings showed **septate hyphae** of a dermatophyte or the problem were onychomycosis.", "1": "Topical steroid alone suppresses inflammation but allows the yeast to spread.\n\n**Would be correct if** the diagnosis were **inverse psoriasis** or irritant dermatitis with no organism found.", "2": "Metronidazole treats anaerobes and protozoa, not Candida.\n\n**Would be correct if** the patient had **bacterial vaginosis** or an anaerobic infection.", "4": "Antibacterials do not treat yeast and may worsen overgrowth.\n\n**Would be correct if** the rash were **erythrasma** (Corynebacterium minutissimum), which responds to topical or oral erythromycin."}'),
  ('MIC-0200', 'Microbiology', 'Immunology', 'Tuberculosis testing', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 30-year-old man who has never had tuberculosis has an interferon gamma release assay that is positive, a normal chest X-ray and no symptoms. What does this result indicate and what is the usual management?', '["Active pulmonary tuberculosis; start four-drug therapy", "Previous BCG vaccination only; no further action", "Non-tuberculous mycobacterial colonisation; no treatment ever", "Latent tuberculosis infection; consider preventive therapy such as isoniazid or rifampicin-based regimens", "Immunodeficiency; start immunoglobulin"]', 3, 3, 'A positive **interferon gamma release assay (IGRA)** with **no symptoms, normal imaging and negative microbiology** indicates **latent tuberculosis infection**: immune memory to **M. tuberculosis** antigens without active disease. **Preventive treatment** is offered to those at higher risk of progression (HIV, before **anti-TNF** therapy or transplant, silicosis, close contacts, children), using regimens such as **isoniazid for 6 to 9 months**, **rifampicin for 4 months**, or **weekly isoniazid plus rifapentine for 12 weeks**.

## IGRA vs tuberculin skin test
| Feature | **IGRA** | **Tuberculin skin test** |
|---|---|---|
| Basis | **IFN-γ release** to ESAT-6, CFP-10 | **Type IV hypersensitivity** induration at 48 to 72 hours |
| **BCG cross-reaction** | **No** | **Yes** |
| Visits | One | Two |
| Limitation | Cannot separate latent from active; cost | Reader variability, boosting |

Both can be **falsely negative** in advanced HIV, malnutrition, overwhelming (miliary) TB, measles and corticosteroid use (**anergy**).

> Positive IGRA with normal imaging and no symptoms = latent TB: consider preventive therapy.', '{"0": "Active disease requires symptoms, radiographic changes or microbiological confirmation; treating latent infection with four drugs is inappropriate.\n\n**Would be correct if** he had **cough, weight loss and an abnormal chest X-ray** with a positive GeneXpert.", "1": "IGRAs use antigens absent from BCG, so vaccination does not cause a positive result.\n\n**Would be correct if** the test were a **tuberculin skin test** with mild induration in a BCG-vaccinated person.", "2": "IGRA antigens are specific to M. tuberculosis complex, not most non-tuberculous mycobacteria.\n\n**Would be correct if** the question asked about a patient with **Mycobacterium avium** isolated from sputum without disease.", "4": "A positive IGRA shows a functioning cell-mediated response, not immunodeficiency.\n\n**Would be correct if** the patient had **recurrent infections with low immunoglobulins**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Microbiology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'MIC-0181' AND 'MIC-0200';

INSERT INTO question_counters (prefix, n) VALUES ('MIC', 200) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 200);
