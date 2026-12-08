-- PGET Paper I and FCPS Part 1: Microbiology, Virology, 20 questions (MIC-0061 to MIC-0080).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0061', 'Microbiology', 'Virology', 'Hepatitis viruses', 'hard', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 30-year-old man had acute hepatitis B diagnosed 4 months ago. His jaundice has resolved. Repeat tests now show HBsAg negative, anti-HBs negative and HBeAg negative. Which marker is most useful to confirm recent hepatitis B infection at this stage?', '["IgG anti-HBc", "HBV DNA", "Anti-HBe alone", "HBsAg repeated after 2 weeks", "IgM anti-HBc"]', 0, 4, 'This is the **window period** of acute hepatitis B: **HBsAg has cleared** but **anti-HBs has not yet appeared**. The only marker reliably positive is **IgM anti-HBc**, which marks **recent (acute) infection**.

## Serological markers
| Marker | Meaning |
|---|---|
| **HBsAg** | Current infection (acute or chronic) |
| **Anti-HBs** | Immunity (recovery or vaccine) |
| **HBeAg** | High replication, high infectivity |
| **Anti-HBe** | Lower replication |
| **IgM anti-HBc** | **Acute / recent** infection; **window period** |
| **IgG anti-HBc** | Past or chronic infection (lifelong) |

## Typical patterns
| Situation | HBsAg | Anti-HBs | Anti-HBc |
|---|---|---|---|
| Acute | + | − | IgM |
| **Window** | − | − | **IgM** |
| Recovered | − | + | IgG |
| Chronic | + (>6 months) | − | IgG |
| Vaccinated | − | + | − |

```flow
Infection -> HBsAg rises -> IgM anti-HBc -> HBsAg falls -> WINDOW (only IgM anti-HBc) -> anti-HBs appears -> immune
```

> Window period: HBsAg and anti-HBs both negative; IgM anti-HBc is positive.', '{"0": "IgG anti-HBc shows exposure at some time but cannot date it; it persists for life.\n\n**Would be correct if** the question asked which marker shows **past exposure** in a blood donor, or distinguishes natural infection from vaccination.", "1": "HBV DNA is usually low or undetectable once HBsAg has cleared, so it may miss the infection in the window period.\n\n**Would be correct if** the question asked about **monitoring viral load** in chronic hepatitis B before or during antiviral therapy.", "2": "Anti-HBe appears as replication falls but does not on its own confirm a recent infection.\n\n**Would be correct if** the question asked which marker shows **seroconversion** from HBeAg in chronic hepatitis B, meaning lower infectivity.", "3": "HBsAg has already cleared; repeating it adds nothing and keeps missing the diagnosis.\n\n**Would be correct if** the question asked how to confirm **chronic** infection: HBsAg **persisting beyond 6 months**."}'),
  ('MIC-0062', 'Microbiology', 'Virology', 'HIV', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 24-year-old man presents 2 weeks after unprotected sex with fever, sore throat, generalised lymphadenopathy and a maculopapular rash. An HIV antibody-only test is negative. Which test is most appropriate to diagnose HIV infection now?', '["Repeat antibody-only test today", "HIV RNA (viral load) or p24 antigen-antibody combination test", "Western blot", "CD4 count", "Monospot test"]', 1, 1, 'This is **acute retroviral syndrome**, a mononucleosis-like illness 2 to 4 weeks after exposure. Antibodies may not be detectable yet (**window period**), but **viraemia is very high**. **HIV RNA** and **p24 antigen** appear before antibodies, so a **4th-generation antigen-antibody test** or **viral load** confirms the diagnosis.

## Order of detectable markers
| Marker | Detectable from about |
|---|---|
| **HIV RNA** | 10 days |
| **p24 antigen** | 2 to 3 weeks |
| **Antibodies** (IgM then IgG) | 3 to 6 weeks |

```flow
Exposure -> HIV RNA -> p24 antigen -> antibodies -> 4th-gen test positive
```

## Acute HIV features
Fever, pharyngitis, **rash**, lymphadenopathy, mucocutaneous ulcers, aseptic meningitis. Very infectious stage.

> A negative antibody test in the first weeks does not exclude HIV; use RNA or p24.', '{"0": "Repeating an antibody-only test the same day will still be negative in the window period.\n\n**Would be correct if** the exposure was **more than 3 months** ago and the person was being screened without symptoms.", "2": "Western blot detects antibodies and is even later to turn positive; it is no longer the standard confirmatory test.\n\n**Would be correct if** the question asked about the **older confirmatory test** after a reactive ELISA in an established infection.", "3": "CD4 count stages immune damage and guides prophylaxis but does not diagnose HIV.\n\n**Would be correct if** the question asked when to start **co-trimoxazole prophylaxis** in a known HIV patient.", "4": "The Monospot detects heterophile antibodies of EBV infectious mononucleosis.\n\n**Would be correct if** an adolescent had sore throat, posterior cervical nodes, splenomegaly and **atypical lymphocytes**, with no HIV risk."}'),
  ('MIC-0063', 'Microbiology', 'Virology', 'Enteric viruses', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 10-month-old infant in winter has watery diarrhoea, vomiting and mild fever for 3 days and is moderately dehydrated. The family has not given any vaccines since birth. What is the most likely cause?', '["Norovirus", "Rotavirus", "Enteric adenovirus types 40 and 41", "Shigella", "Enterotoxigenic E. coli"]', 1, 1, '**Rotavirus** is the commonest cause of **severe dehydrating diarrhoea in children under 2**, especially in **winter** and in the **unvaccinated**.

## Rotavirus
- **Reovirus** family: **double-stranded, segmented RNA**, double-layered capsid, **wheel-like** on EM
- Faeco-oral, highly infectious
- **NSP4** acts as an **enterotoxin**; villus damage causes malabsorption
- Diagnosis: **stool antigen ELISA**
- Treatment: **ORS** (low-osmolarity), zinc
- Prevention: **live oral vaccine** (in Pakistan''s EPI); slight risk of **intussusception**

## Viral diarrhoea compared
| Virus | Typical setting |
|---|---|
| **Rotavirus** | Infants, winter |
| **Norovirus** | All ages; outbreaks on ships, hospitals, restaurants |
| **Adenovirus 40/41** | Young children, longer diarrhoea |
| **Astrovirus** | Mild, young children |

> Infant + winter + watery diarrhoea + vomiting = rotavirus.', '{"0": "Norovirus causes outbreaks of vomiting and diarrhoea at all ages, usually short (1 to 3 days).\n\n**Would be correct if** many adults on a **cruise ship or hospital ward** fell ill within a day of each other.", "2": "Enteric adenovirus gives a milder, more prolonged diarrhoea, often with respiratory symptoms.\n\n**Would be correct if** a toddler had **diarrhoea lasting over a week** and the stool tested positive for adenovirus antigen.", "3": "Shigella causes dysentery: small, frequent stools with **blood and mucus**, tenesmus and high fever.\n\n**Would be correct if** the child had **bloody mucoid stools** and abdominal cramps.", "4": "ETEC is a common cause of watery diarrhoea in children in developing countries and travellers, mostly in warm seasons.\n\n**Would be correct if** an adult **traveller** had watery diarrhoea in summer (traveller''s diarrhoea)."}'),
  ('MIC-0064', 'Microbiology', 'Virology', 'Paramyxoviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'An 11-year-old boy shows declining school performance, personality change and then myoclonic jerks over several months. EEG shows periodic complexes and CSF has very high anti-measles antibody titres. He had a rash illness at 1 year of age. What is the diagnosis?', '["Progressive multifocal leukoencephalopathy", "Creutzfeldt-Jakob disease", "Subacute sclerosing panencephalitis", "Acute disseminated encephalomyelitis", "Herpes simplex encephalitis"]', 2, 2, '**SSPE** is a rare, fatal, late complication of **measles**, appearing **years** after infection, mostly in those infected **before age 2**. A defective (**M protein-deficient**) virus persists in neurons.

## Features
- Behavioural and intellectual decline, then **myoclonus**, then coma
- EEG: **periodic complexes** (Radermecker)
- CSF: **very high anti-measles IgG**
- Histology: neuronal intranuclear **inclusion bodies**

## Measles complications
| Timing | Complication |
|---|---|
| Acute | **Pneumonia** (commonest cause of death), otitis media, diarrhoea, **giant-cell pneumonia** (immunocompromised) |
| Days | **Acute post-infectious encephalitis** (autoimmune) |
| Years | **SSPE** |

Prevention: **measles vaccine** (MR/MMR); **vitamin A** reduces severity.

> Myoclonus + dementia years after measles + high CSF measles antibodies = SSPE.', '{"0": "PML is JC virus infection of oligodendrocytes in severe immunosuppression (AIDS, natalizumab).\n\n**Would be correct if** an **AIDS** patient had progressive focal deficits with **white-matter lesions** and JC virus in CSF.", "1": "CJD is a prion disease with rapid dementia and myoclonus, usually in older adults, with 14-3-3 protein in CSF.\n\n**Would be correct if** a **60-year-old** had rapidly progressive dementia, myoclonus and periodic sharp waves, with no measles history.", "3": "ADEM is acute demyelination days to weeks after an infection or vaccination, with a monophasic course.\n\n**Would be correct if** the child had **acute** encephalopathy and multifocal deficits **2 weeks after** a viral illness.", "4": "HSV encephalitis is acute, with fever, confusion and temporal lobe signs.\n\n**Would be correct if** the boy had **fever, seizures and temporal lobe changes** over days, with HSV PCR positive in CSF."}'),
  ('MIC-0065', 'Microbiology', 'Virology', 'Arboviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 22-year-old woman in Lahore during the post-monsoon season has had fever, severe body aches and retro-orbital pain for 4 days. Her fever is now settling, but she has abdominal pain, persistent vomiting and gum bleeding. Haematocrit is rising and platelets are 40,000/µL. What is the best next step?', '["Discharge on paracetamol and oral fluids", "Start ibuprofen for pain", "Give platelet transfusion to all patients with platelets below 50,000/µL", "Start intravenous ceftriaxone", "Admit and give careful intravenous crystalloid with close monitoring"]', 0, 4, 'This is **dengue with warning signs** entering the **critical phase** (around defervescence). Plasma leakage causes **rising haematocrit**; the danger is **shock**. She needs **admission and careful IV crystalloid** guided by haematocrit and vitals.

## Dengue phases
```flow
Febrile (2-7 days) -> Critical (fever falls; plasma leak 24-48 h) -> Recovery (fluid reabsorbed; beware overload)
```

## Warning signs (WHO)
Abdominal pain, **persistent vomiting**, fluid accumulation, **mucosal bleeding**, lethargy, liver enlargement, **rising haematocrit with falling platelets**.

## Virus facts
| Feature | Detail |
|---|---|
| Virus | Flavivirus, 4 serotypes |
| Vector | **Aedes aegypti** (day-biting) |
| Severe disease | Often **second infection with a different serotype** (antibody-dependent enhancement) |
| Early test | **NS1 antigen** (days 1 to 5) |

Avoid **NSAIDs and aspirin**. Platelets only for significant bleeding.

> Fever settling + warning signs = critical phase: admit, IV fluids, monitor haematocrit.', '{"0": "Warning signs mean she is at risk of shock and must not be sent home.\n\n**Would be correct if** she had **uncomplicated dengue** with no warning signs, drinking well and with stable haematocrit.", "1": "NSAIDs worsen bleeding and gastritis in dengue and are avoided.\n\n**Would be correct if** she had a **musculoskeletal injury** without a bleeding tendency; in dengue only paracetamol is used.", "2": "Prophylactic platelet transfusion does not prevent bleeding or shock and can cause fluid overload.\n\n**Would be correct if** she had **significant active bleeding** with very low platelets.", "3": "Dengue is viral; antibiotics do not help unless a bacterial infection is suspected.\n\n**Would be correct if** the fever and signs suggested **enteric fever** or bacterial sepsis rather than dengue."}'),
  ('MIC-0066', 'Microbiology', 'Virology', 'Herpesviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 19-year-old student has fever, severe sore throat with exudates, posterior cervical lymphadenopathy and splenomegaly. He was given amoxicillin and developed a widespread rash. Blood film shows many atypical lymphocytes. Which cells does the causative virus infect through the CD21 receptor?', '["CD4 T lymphocytes", "Neutrophils", "Sensory ganglion neurons", "B lymphocytes", "Erythroid precursors"]', 3, 3, 'This is **infectious mononucleosis** due to **Epstein-Barr virus (EBV)**. EBV enters **B cells** via **CD21** (the C3d complement receptor, CR2). The **atypical lymphocytes** on the film are **reactive CD8 T cells** responding to infected B cells.

## Clinical clues
- Teenager, "kissing disease"
- **Posterior cervical** nodes, exudative pharyngitis, **splenomegaly** (avoid contact sports: rupture risk)
- **Amoxicillin rash** is classic
- **Monospot** (heterophile antibody) positive; EBV VCA IgM for confirmation

## EBV-associated tumours
| Tumour | Setting |
|---|---|
| **Burkitt lymphoma** (t(8;14)) | Endemic African, jaw |
| **Nasopharyngeal carcinoma** | Southern China |
| Hodgkin lymphoma (mixed cellularity) | |
| Post-transplant lymphoproliferative disorder | Immunosuppressed |
| **Oral hairy leukoplakia** | HIV |

> EBV binds CD21 on B cells; atypical lymphocytes are reactive T cells.', '{"0": "CD4 T cells are the target of HIV, which uses CD4 with CCR5 or CXCR4.\n\n**Would be correct if** the question were about the virus of **acute retroviral syndrome** or AIDS.", "1": "Neutrophils are not the target of herpesviruses; they fall or rise non-specifically in viral illness.\n\n**Would be correct if** the question asked about the cell infected by **Anaplasma** (granulocytic anaplasmosis), a tick-borne bacterium.", "2": "Sensory ganglion neurons are the latent site of HSV and varicella-zoster virus.\n\n**Would be correct if** the question asked where **VZV stays latent** before causing shingles.", "4": "Erythroid precursors are infected by parvovirus B19 via the P antigen.\n\n**Would be correct if** a child with **sickle cell disease** had a sudden **aplastic crisis**."}'),
  ('MIC-0067', 'Microbiology', 'Virology', 'Herpesviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 70-year-old man has burning pain along the right side of his forehead, followed by a vesicular rash in the same area. Vesicles are also present on the tip of his nose. Which complication is he at particular risk of?', '["Bell palsy", "Ramsay Hunt syndrome", "Postherpetic glomerulonephritis", "Encephalitis of the temporal lobe", "Herpes zoster ophthalmicus with eye involvement"]', 0, 4, 'Shingles in the **ophthalmic division (V1)** of the trigeminal nerve is **herpes zoster ophthalmicus**. Vesicles on the **tip of the nose (Hutchinson sign)** mean the **nasociliary nerve** is involved, which also supplies the eye, so **keratitis, uveitis and vision loss** are likely. He needs **urgent antiviral therapy** and **ophthalmology review**.

## Varicella-zoster virus
| Feature | Detail |
|---|---|
| Primary infection | **Chickenpox** |
| Latency | **Dorsal root / cranial nerve sensory ganglia** |
| Reactivation | **Shingles**, one dermatome, older or immunocompromised |
| Treatment | **Aciclovir / valaciclovir** within 72 h |
| Complication | **Postherpetic neuralgia** |
| Prevention | Live varicella vaccine; **recombinant zoster vaccine** for older adults |

> Hutchinson sign (vesicles on nasal tip) predicts eye involvement in zoster.', '{"0": "Bell palsy is idiopathic lower motor neurone facial palsy without a dermatomal rash.\n\n**Would be correct if** the patient had **sudden facial weakness** including the forehead with **no vesicles**.", "1": "Ramsay Hunt syndrome is zoster of the **geniculate ganglion**: facial palsy with vesicles in the ear canal.\n\n**Would be correct if** the vesicles were in the **external ear** with facial palsy and hearing loss.", "2": "Glomerulonephritis is not a recognised zoster complication; it follows streptococcal skin or throat infection.\n\n**Would be correct if** the rash had been **impetigo** in a child who later had **cola-coloured urine**.", "3": "Temporal lobe encephalitis is typical of HSV-1, not of dermatomal zoster in an immunocompetent man.\n\n**Would be correct if** the patient had **fever, confusion, seizures** and temporal lobe changes on MRI."}'),
  ('MIC-0068', 'Microbiology', 'Virology', 'Respiratory viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Each year a new influenza vaccine is needed because minor changes appear in the virus surface proteins. Occasionally, a completely new subtype appears, causing a pandemic. What mechanism causes the pandemic?', '["Antigenic drift by point mutations", "Phenotypic mixing", "Complementation", "Antigenic shift by reassortment of genome segments", "Transduction"]', 3, 3, 'Influenza A has a **segmented RNA genome** (8 segments). When **two strains** (for example human and avian) infect the same cell (often a **pig**), segments can **reassort**, producing a virus with a **new haemagglutinin (H) or neuraminidase (N)** to which nobody is immune. This is **antigenic shift**, and it causes **pandemics**.

## Drift vs shift
| Feature | **Antigenic drift** | **Antigenic shift** |
|---|---|---|
| Mechanism | **Point mutations** in H and N genes | **Reassortment** of segments |
| Change | Minor | **Major (new subtype)** |
| Result | **Epidemics**, yearly vaccine update | **Pandemics** |
| Virus | Influenza A and B | **Influenza A only** |

## Surface proteins
- **Haemagglutinin**: binds **sialic acid**, entry
- **Neuraminidase**: release of new virions; target of **oseltamivir**

> Drift = mutations = epidemics; shift = reassortment = pandemics.', '{"0": "Antigenic drift is the gradual point-mutation change behind seasonal epidemics and yearly vaccine updates.\n\n**Would be correct if** the question asked why a **new vaccine is needed each year**.", "1": "Phenotypic mixing is when a virus''s genome is packaged in a coat from another virus; the change is not inherited.\n\n**Would be correct if** progeny showed **another virus''s coat proteins** for one generation only.", "2": "Complementation is when one virus supplies a missing function to a defective virus without genetic exchange.\n\n**Would be correct if** the question asked how **hepatitis D** replicates using the HBsAg of hepatitis B.", "4": "Transduction is gene transfer between bacteria by bacteriophages.\n\n**Would be correct if** the question asked how **diphtheria toxin** or other phage genes reach bacteria."}'),
  ('MIC-0069', 'Microbiology', 'Virology', 'Oncogenic viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A cervical biopsy from a 38-year-old woman shows high-grade intraepithelial neoplasia associated with HPV 16. Which viral protein promotes cancer by inactivating the host retinoblastoma (Rb) protein?', '["E6", "L1", "L2", "E7", "E2"]', 3, 3, 'High-risk **HPV (16, 18)** makes two oncoproteins:
- **E6** binds **p53** and marks it for degradation
- **E7** binds **Rb**, releasing **E2F** and pushing cells through G1/S

Integration of the HPV genome often **disrupts E2**, which normally represses E6 and E7, so their expression rises.

## HPV proteins
| Protein | Role |
|---|---|
| **E6** | Degrades **p53** |
| **E7** | Inactivates **Rb** |
| **E2** | Represses E6/E7 (lost on integration) |
| **L1** | Major capsid protein; **vaccine** made from L1 virus-like particles |
| L2 | Minor capsid protein |

## HPV types
| Types | Disease |
|---|---|
| **6, 11** | Genital warts, laryngeal papillomas |
| **16, 18** | Cervical, anal, oropharyngeal cancer |

Koilocytes (perinuclear halo) are typical in cytology.

> E6 = p53; E7 = Rb ("6 before 7, p before R").', '{"0": "E6 is also oncogenic, but it degrades p53 rather than inactivating Rb.\n\n**Would be correct if** the question asked which HPV protein targets **p53**.", "1": "L1 is the major capsid protein and is not oncogenic.\n\n**Would be correct if** the question asked what the **HPV vaccine** is made from.", "2": "L2 is a minor capsid protein used in entry, not an oncoprotein.\n\n**Would be correct if** the question asked about a **minor structural protein** of the HPV capsid.", "4": "E2 normally represses E6 and E7; its loss after integration helps cancer, but it does not bind Rb.\n\n**Would be correct if** the question asked which gene is **disrupted when HPV integrates** into the host genome."}'),
  ('MIC-0070', 'Microbiology', 'Virology', 'Hepatitis viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A pregnant woman at 30 weeks in a rural area develops jaundice during an outbreak linked to contaminated drinking water. She deteriorates rapidly with encephalopathy and coagulopathy. Which virus is most likely?', '["Hepatitis A virus", "Hepatitis B virus", "Hepatitis E virus", "Hepatitis C virus", "Hepatitis D virus"]', 2, 2, '**Hepatitis E** spreads **faeco-orally**, often in **waterborne outbreaks** after floods. It is usually self-limiting, but in **pregnancy (especially the third trimester)** it causes **fulminant hepatic failure** with high mortality (up to 20 to 25%).

## Hepatitis viruses at a glance
| Virus | Genome | Route | Chronic? | Key point |
|---|---|---|---|---|
| **A** | RNA (picorna) | Faeco-oral | No | Children, mild |
| **B** | **DNA** (partially ds) | Blood, sex, vertical | Yes | Vaccine, HCC |
| **C** | RNA (flavi) | Blood | **Yes (most)** | Cirrhosis, HCC |
| **D** | RNA, defective | Blood | Yes | Needs **HBsAg** |
| **E** | RNA (hepe) | **Faeco-oral, water** | Rarely (immunocompromised) | **Fatal in pregnancy** |

> Pregnant woman + waterborne outbreak + fulminant hepatitis = hepatitis E.', '{"0": "Hepatitis A is also faeco-oral but is not especially dangerous in pregnancy and is usually mild.\n\n**Would be correct if** **children in a school** had mild jaundice after a food-borne outbreak.", "1": "Hepatitis B spreads through blood, sex and birth, not contaminated water.\n\n**Would be correct if** the woman was **HBsAg positive** and the concern was **vertical transmission** to her baby.", "3": "Hepatitis C is blood-borne and usually chronic and silent rather than acute fulminant.\n\n**Would be correct if** she had a history of **unsafe injections** and was found anti-HCV positive with raised ALT.", "4": "Hepatitis D needs hepatitis B to replicate and spreads by blood.\n\n**Would be correct if** a known **HBsAg carrier** had a sudden severe flare from **superinfection**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0071', 'Microbiology', 'Virology', 'Rabies', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 12-year-old boy is bitten on the calf by a stray dog that ran away. The bite has broken the skin and is bleeding. He has never had rabies vaccine. Apart from washing the wound with soap and water for 15 minutes, what is the correct management?', '["Rabies immunoglobulin infiltrated into the wound plus a full course of rabies vaccine", "Rabies vaccine only", "Observe the dog for 10 days before deciding", "Primary suturing of the wound and tetanus toxoid only", "Rabies immunoglobulin only"]', 0, 0, 'A **transdermal bite with bleeding** is a **WHO category III** exposure. In an unvaccinated person this needs **both rabies immunoglobulin (RIG)** and **rabies vaccine**. RIG gives immediate **passive** antibodies while the vaccine induces **active** immunity, which takes about 7 to 10 days.

## WHO exposure categories
| Category | Exposure | Action |
|---|---|---|
| I | Touching, licks on intact skin | None |
| II | Nibbling, minor scratches **without bleeding** | **Vaccine** |
| III | **Bites/scratches that bleed**, licks on broken skin or mucosa, bat contact | **Vaccine + RIG** |

## Key points
- Infiltrate **as much RIG as possible into and around the wound**
- **Avoid primary suturing**; delay if needed, after RIG
- Give tetanus prophylaxis as indicated
- Virus: **rhabdovirus**, bullet-shaped, travels **retrogradely along nerves**; **Negri bodies** in Purkinje cells and hippocampus
- Once symptoms start (hydrophobia, aerophobia), rabies is almost always fatal

> Bleeding bite in an unvaccinated person = wound wash + RIG + vaccine.', '{"1": "Vaccine alone is enough only for category II exposures or for people previously fully vaccinated.\n\n**Would be correct if** the boy had a **minor scratch without bleeding**, or had **completed pre-exposure vaccination**.", "2": "The 10-day observation applies only to a dog that can be watched; treatment still starts immediately and stops if the dog stays healthy.\n\n**Would be correct if** the question asked when PEP may be **stopped**: the **captured** dog remains healthy for 10 days.", "3": "Primary suturing may push virus into deeper tissue; tetanus toxoid alone does not protect against rabies.\n\n**Would be correct if** this were a **clean cut from glass** with no animal involved.", "4": "RIG alone gives short-lived passive protection and must be combined with vaccine.\n\n**Would be correct if** the question asked which component provides **immediate** protection at the wound site."}'),
  ('MIC-0072', 'Microbiology', 'Virology', 'Enteroviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Pakistan uses both oral polio vaccine (OPV) and injectable inactivated polio vaccine (IPV). Which feature explains why OPV is preferred for stopping wild poliovirus transmission in the community?', '["It cannot revert to virulence", "It induces intestinal IgA that blocks virus shedding", "It is safe in immunodeficient children", "It needs no cold chain", "It produces higher serum IgG than IPV"]', 1, 1, '**OPV (Sabin, live attenuated)** replicates in the gut and induces **secretory IgA** in the intestine. This **mucosal immunity** stops the vaccinated child from shedding wild virus, breaking **faeco-oral transmission**. Vaccine virus excreted in stool may also immunise contacts.

## OPV vs IPV
| Feature | **OPV (Sabin)** | **IPV (Salk)** |
|---|---|---|
| Type | Live attenuated | Killed |
| Route | Oral | Injection |
| **Gut IgA** | **Strong** | Weak |
| Serum IgG | Good | **Good** |
| Spread to contacts | Yes | No |
| Risk | **VAPP** and **cVDPV** (reversion) | None |
| Immunodeficient | **Contraindicated** | Safe |

## Poliovirus
Picornavirus, **+ssRNA**, naked. Attacks **anterior horn cells**: asymmetric **flaccid paralysis**, no sensory loss.

> OPV gives gut immunity and interrupts transmission; IPV cannot revert.', '{"0": "OPV can revert to virulence, causing vaccine-associated paralysis and circulating vaccine-derived poliovirus.\n\n**Would be correct if** the question asked about **IPV**, which is killed and cannot revert.", "2": "Live OPV is contraindicated in immunodeficient children because of VAPP risk.\n\n**Would be correct if** the question asked which vaccine is **safe in an immunodeficient child**: IPV.", "3": "OPV is very heat-sensitive and needs a strict cold chain; vaccine vial monitors are used.\n\n**Would be correct if** the question asked about a vaccine **stable without refrigeration**; none of the polio vaccines are.", "4": "Both vaccines produce good serum IgG; IPV is at least as good for serum antibody.\n\n**Would be correct if** the question asked which vaccine gives good **serum** protection against **paralysis** without any risk of reversion."}'),
  ('MIC-0073', 'Microbiology', 'Virology', 'Herpesviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A newborn has low birth weight, microcephaly, hepatosplenomegaly, a petechial rash and sensorineural hearing loss. Cranial ultrasound shows periventricular calcifications. Which congenital infection is most likely?', '["Toxoplasmosis", "Rubella", "Cytomegalovirus", "Congenital syphilis", "Herpes simplex virus"]', 2, 2, '**Congenital CMV** is the **commonest congenital viral infection** and the leading **non-genetic cause of sensorineural hearing loss**. **Periventricular calcifications** are its hallmark.

## TORCH comparison
| Infection | Key features |
|---|---|
| **CMV** | **Periventricular** calcification, microcephaly, **SNHL**, petechiae, chorioretinitis |
| **Toxoplasma** | **Diffuse (cortical/basal ganglia)** calcification, **hydrocephalus**, chorioretinitis |
| **Rubella** | **PDA**, **cataract**, deafness, "blueberry muffin" rash |
| **Syphilis** | Snuffles, rash on palms/soles, hepatosplenomegaly, bone lesions |
| **HSV** | Vesicles, encephalitis, often acquired at birth |

## CMV
- Herpesvirus, **owl''s eye** intranuclear inclusions
- Diagnosis in newborn: **urine or saliva PCR within 3 weeks**
- Treatment for symptomatic babies: **valganciclovir**

> Periventricular calcifications + deafness = congenital CMV.', '{"0": "Toxoplasmosis gives diffuse intracranial calcification and hydrocephalus rather than periventricular calcification.\n\n**Would be correct if** the scan showed **hydrocephalus** with **scattered** calcifications, after maternal exposure to **cat litter**.", "1": "Rubella causes cataracts, heart defects (PDA) and deafness.\n\n**Would be correct if** the baby had **cataracts and a patent ductus arteriosus** with deafness.", "3": "Congenital syphilis causes snuffles, rash on palms and soles and bone lesions.\n\n**Would be correct if** the baby had **bloody nasal discharge**, desquamating palmar rash and periostitis.", "4": "Neonatal HSV is usually acquired at delivery and presents with vesicles or encephalitis in the first weeks.\n\n**Would be correct if** a **2-week-old** had **skin vesicles** and seizures."}'),
  ('MIC-0074', 'Microbiology', 'Virology', 'Herpesviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 40-year-old man presents with 2 days of fever, headache, confusion, odd behaviour and a focal seizure. MRI shows high signal in the left medial temporal lobe. CSF shows lymphocytes and red cells. What should be done immediately?', '["Wait for the CSF HSV PCR result before treating", "Start oral valaciclovir", "Give intravenous ganciclovir", "Start intravenous aciclovir without waiting for the PCR result", "Start corticosteroids alone"]', 3, 3, 'This is **herpes simplex encephalitis** (usually **HSV-1**), the commonest sporadic fatal encephalitis. It targets the **temporal and orbitofrontal lobes**, causing **haemorrhagic necrosis** (hence red cells in CSF). Mortality is about 70% untreated, so **IV aciclovir is started on suspicion**.

## Diagnosis
- **CSF HSV PCR** (gold standard)
- MRI: temporal lobe high signal
- EEG: periodic lateralised discharges

## Aciclovir
```flow
Aciclovir -> phosphorylated by viral thymidine kinase -> host kinases make triphosphate -> inhibits viral DNA polymerase + chain termination
```
| Point | Detail |
|---|---|
| Dose | IV 10 mg/kg 8-hourly, 14 to 21 days |
| Side effect | **Crystal nephropathy**: keep well hydrated |
| Resistance | Loss of thymidine kinase; use **foscarnet** |

> Suspected HSV encephalitis: IV aciclovir now, confirm later.', '{"0": "Delaying treatment while waiting for PCR increases death and disability.\n\n**Would be correct if** the question asked which test **confirms** the diagnosis, which is CSF HSV PCR.", "1": "Oral valaciclovir does not reach adequate brain levels for encephalitis.\n\n**Would be correct if** the question asked about treatment of **recurrent genital herpes** or **shingles**.", "2": "Ganciclovir is used for CMV, which is phosphorylated by the viral UL97 kinase.\n\n**Would be correct if** a transplant patient had **CMV retinitis** or colitis.", "4": "Steroids alone do not treat the virus and may let it spread.\n\n**Would be correct if** the question asked about reducing inflammation in **bacterial meningitis** before antibiotics (dexamethasone)."}'),
  ('MIC-0075', 'Microbiology', 'Virology', 'Respiratory viruses', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'An 8-month-old infant in winter has a runny nose for 2 days, then fast breathing, chest indrawing and widespread wheeze with fine crackles. Which virus is the most common cause?', '["Parainfluenza virus", "Rhinovirus", "Influenza B", "Adenovirus", "Respiratory syncytial virus"]', 0, 4, 'This is **bronchiolitis**, a lower respiratory infection of **infants under 2**, mostly caused by **RSV** in winter.

## RSV
- **Paramyxovirus family** (Pneumoviridae), enveloped, -ssRNA
- **F (fusion) protein** forms **syncytia**
- Diagnosis: rapid antigen or PCR of nasal secretions
- Treatment: **supportive** (oxygen, feeding, suction)
- Prevention: **palivizumab / nirsevimab** (monoclonals against F protein) for high-risk infants

## Respiratory viruses in children
| Syndrome | Main virus |
|---|---|
| **Bronchiolitis** | **RSV** |
| **Croup** (barking cough, stridor) | **Parainfluenza** |
| Common cold | **Rhinovirus** |
| Pharyngoconjunctival fever | **Adenovirus** |

> Infant + winter + wheeze + crackles = RSV bronchiolitis.', '{"0": "Parainfluenza causes croup with a barking cough and inspiratory stridor.\n\n**Would be correct if** a **toddler** had a **barking cough and stridor** worse at night.", "1": "Rhinovirus mainly causes the common cold and can trigger wheeze in older children with asthma.\n\n**Would be correct if** the child only had a **runny nose and sneezing** without lower respiratory signs.", "2": "Influenza B causes flu-like illness with fever and myalgia rather than infant bronchiolitis.\n\n**Would be correct if** an **older child** had high fever, myalgia and cough during a flu season.", "3": "Adenovirus causes pharyngitis with conjunctivitis and sometimes severe pneumonia.\n\n**Would be correct if** a child had **fever, sore throat and conjunctivitis** after a swimming pool outbreak."}'),
  ('MIC-0076', 'Microbiology', 'Virology', 'Hepatitis viruses', 'hard', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Hepatitis B virus has a DNA genome, yet nucleoside analogues such as tenofovir and entecavir, which act on a reverse transcriptase, suppress it. Which step of the HBV life cycle explains this?', '["The genome is copied from a pregenomic RNA template by a viral reverse transcriptase", "HBV integrates using an integrase like HIV", "HBV replicates with host DNA polymerase II only", "The virus has an RNA genome converted to DNA after entry", "HBV uses RNA-dependent RNA polymerase"]', 0, 0, 'HBV is a **hepadnavirus** with a **partially double-stranded circular DNA** genome. In the nucleus it is repaired into **cccDNA** (covalently closed circular DNA), which is transcribed into mRNAs and a **pregenomic RNA**. In the cytoplasm, the viral **polymerase (with reverse transcriptase activity)** copies the pregenomic RNA back into DNA. That RT step is the target of **tenofovir, entecavir and lamivudine**.

```flow
Partial dsDNA enters nucleus -> repaired to cccDNA -> transcribed to pregenomic RNA -> packaged in core -> reverse transcribed to DNA -> new virions
```

## Why cure is hard
**cccDNA** persists in hepatocyte nuclei, so treatment suppresses but rarely eradicates HBV.

## Viruses with reverse transcriptase
| Virus | Genome |
|---|---|
| **Retroviruses (HIV, HTLV)** | ssRNA, integrate via **integrase** |
| **Hepadnavirus (HBV)** | DNA, replicates **through RNA** |

> HBV is a DNA virus that replicates through an RNA intermediate using reverse transcriptase.', '{"1": "HBV has no integrase; integration of HBV DNA fragments is random and not part of normal replication.\n\n**Would be correct if** the question were about **HIV**, which needs integrase (blocked by dolutegravir).", "2": "Host RNA polymerase II transcribes cccDNA, but genome copying needs the viral reverse transcriptase.\n\n**Would be correct if** the question asked which host enzyme **transcribes cccDNA** into mRNA.", "3": "HBV carries DNA in the virion, not RNA.\n\n**Would be correct if** the question described a **retrovirus** such as HIV, whose RNA is converted to DNA after entry.", "4": "RNA-dependent RNA polymerase is used by RNA viruses such as hepatitis C.\n\n**Would be correct if** the question asked about the target of **sofosbuvir** (NS5B polymerase of HCV)."}'),
  ('MIC-0077', 'Microbiology', 'Virology', 'Viral structure', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Some viruses survive well on surfaces, in water and in the gut, and resist bile and detergents, while others are quickly destroyed by soap and alcohol-based hand rub. Which structural feature mainly explains this difference?', '["Single- or double-stranded genome", "Presence or absence of a lipid envelope", "Helical or icosahedral capsid", "Size of the genome", "Segmented or non-segmented genome"]', 1, 1, 'An **envelope** is a lipid bilayer taken from host membranes. It is easily disrupted by **detergents, soap, alcohol, bile and drying**. **Naked (non-enveloped)** viruses have only a protein capsid, which is tougher, so they survive in the environment and pass through the stomach and bile, making **faeco-oral spread** possible.

## Naked vs enveloped
| Feature | **Naked** | **Enveloped** |
|---|---|---|
| Stability | **Resistant** to drying, acid, bile, detergents | Fragile |
| Spread | **Faeco-oral**, fomites | Respiratory droplets, blood, sex, close contact |
| Release | Cell **lysis** | **Budding** |
| Examples | **Picorna** (polio, HAV), **rota**, **noro**, adeno, papilloma, **parvo**, hepatitis E | Herpes, HIV, influenza, measles, HBV, corona, rabies |

Naked viruses (such as norovirus) are less sensitive to alcohol rubs; **soap and water** are better in outbreaks.

> Envelope = fragile; naked capsid = tough and faeco-oral.', '{"0": "Strandedness affects replication strategy, not resistance to detergents.\n\n**Would be correct if** the question asked why **dsRNA rotavirus** must carry its own RNA polymerase into the cell.", "2": "Capsid symmetry is used to classify viruses but does not explain detergent resistance.\n\n**Would be correct if** the question asked about the **shape** seen on electron microscopy.", "3": "Genome size does not determine environmental stability.\n\n**Would be correct if** the question asked which virus has the **largest genome** (poxviruses).", "4": "Segmentation allows reassortment, as in influenza, but does not affect stability.\n\n**Would be correct if** the question asked why influenza A can undergo **antigenic shift**."}'),
  ('MIC-0078', 'Microbiology', 'Virology', 'Parvovirus', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 9-year-old boy with sickle cell disease presents with sudden severe pallor and fatigue. Haemoglobin has fallen from 8 to 3.5 g/dL and the reticulocyte count is nearly zero. His younger sister recently had a red rash on her cheeks. Which virus is responsible?', '["Epstein-Barr virus", "Human herpesvirus 6", "Parvovirus B19", "Rubella virus", "Measles virus"]', 2, 2, '**Parvovirus B19** infects **erythroid precursors** through the **P antigen** and stops red cell production for about a week. In people with **short red cell survival** (sickle cell disease, hereditary spherocytosis, thalassaemia) this causes **transient aplastic crisis** with **reticulocytopenia**.

## Parvovirus B19
- Smallest DNA virus, **single-stranded DNA**, naked
- Spread: respiratory, blood, **vertical**

| Group | Disease |
|---|---|
| Children | **Erythema infectiosum** (fifth disease, **slapped cheek**) |
| Adults (women) | Symmetrical **arthropathy** of small joints |
| Chronic haemolytic anaemia | **Aplastic crisis** |
| Immunocompromised | Chronic red cell aplasia |
| **Fetus** | **Hydrops fetalis** |

Treatment of aplastic crisis: **red cell transfusion**.

> Sickle cell + sudden anaemia + no reticulocytes + slapped-cheek contact = parvovirus B19.', '{"0": "EBV causes infectious mononucleosis and sometimes haemolytic anaemia, but reticulocytes would rise, not fall.\n\n**Would be correct if** the boy had **sore throat, splenomegaly and atypical lymphocytes**.", "1": "HHV-6 causes roseola: high fever for 3 days then a rash as the fever falls, in infants.\n\n**Would be correct if** a **1-year-old** had 3 days of high fever, possibly a febrile seizure, then a rash.", "3": "Rubella causes mild rash with postauricular lymphadenopathy and is dangerous in pregnancy.\n\n**Would be correct if** the sister had a **mild rash with postauricular nodes** and the concern was a pregnant contact.", "4": "Measles causes fever, cough, coryza, conjunctivitis, Koplik spots and a spreading rash.\n\n**Would be correct if** the sister had **Koplik spots** and a rash spreading from the face downward."}'),
  ('MIC-0079', 'Microbiology', 'Virology', 'Paramyxoviruses', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 16-year-old unvaccinated boy had painful swelling of both parotid glands a week ago. He now has fever and a painful, swollen right testis. Which virus is responsible?', '["Mumps virus", "Coxsackie B virus", "Epstein-Barr virus", "Measles virus", "Influenza A virus"]', 0, 0, '**Mumps** (paramyxovirus) causes **parotitis**. After puberty, about a quarter of males develop **orchitis**, usually **unilateral** and 4 to 8 days after parotitis; sterility is uncommon.

## Mumps complications
| Complication | Note |
|---|---|
| **Orchitis** | Post-pubertal males |
| **Aseptic meningitis** | Common, usually benign |
| **Pancreatitis** | Raised amylase |
| Oophoritis | Females |
| **Sensorineural deafness** | Usually unilateral |

## Facts
- Spread: respiratory droplets
- Prevention: **MMR** vaccine
- Raised serum amylase from parotitis

> Parotitis followed by orchitis = mumps.', '{"1": "Coxsackie B can cause orchitis but typically with myocarditis, pericarditis or pleurodynia, not parotitis.\n\n**Would be correct if** the boy had **pleuritic chest pain** (Bornholm disease) or **myocarditis**.", "2": "EBV causes pharyngitis and lymphadenopathy, not typical parotitis with orchitis.\n\n**Would be correct if** he had **exudative tonsillitis**, splenomegaly and atypical lymphocytes.", "3": "Measles causes fever, cough, coryza, conjunctivitis and rash, not parotitis.\n\n**Would be correct if** he had **Koplik spots** followed by a maculopapular rash.", "4": "Influenza causes fever, myalgia and respiratory symptoms, not parotitis and orchitis.\n\n**Would be correct if** he had **sudden fever, myalgia and dry cough** during flu season."}'),
  ('MIC-0080', 'Microbiology', 'Virology', 'Respiratory viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'SARS-CoV-2 enters human cells by binding a host receptor and needs a host protease to prime its spike protein. Which pair is correct?', '["ACE2 receptor and TMPRSS2 protease", "CD4 receptor and furin only", "Sialic acid receptor and neuraminidase", "CD21 receptor and trypsin", "ICAM-1 receptor and cathepsin G"]', 0, 0, 'The **spike (S) protein** of **SARS-CoV-2** binds **ACE2** on respiratory epithelium, type II pneumocytes, endothelium and gut. The host serine protease **TMPRSS2** cleaves S to allow **membrane fusion**.

## Coronavirus facts
| Feature | Detail |
|---|---|
| Genome | **+ssRNA**, the largest RNA virus genome |
| Envelope | Yes; crown-like spikes |
| Receptor | **ACE2** |
| Diagnosis | **RT-PCR** of nasopharyngeal swab; rapid antigen tests |
| Severe disease | Cytokine storm, ARDS, thrombosis; **dexamethasone** for those needing oxygen |

## Viral receptors to remember
| Virus | Receptor |
|---|---|
| **SARS-CoV-2** | **ACE2** |
| **HIV** | **CD4** + CCR5/CXCR4 |
| **EBV** | **CD21** |
| **Influenza** | **Sialic acid** |
| **Rhinovirus** | **ICAM-1** |
| **Rabies** | Acetylcholine receptor |
| **Parvovirus B19** | P antigen |

> SARS-CoV-2: spike binds ACE2, primed by TMPRSS2.', '{"1": "CD4 is the HIV receptor; furin does cleave the SARS-CoV-2 spike but not with CD4.\n\n**Would be correct if** the question asked about **HIV** entry, which uses CD4 with CCR5 or CXCR4.", "2": "Sialic acid is the influenza receptor; neuraminidase is the influenza enzyme for release.\n\n**Would be correct if** the question were about **influenza** entry and release.", "3": "CD21 is the EBV receptor on B cells.\n\n**Would be correct if** the question were about **Epstein-Barr virus** infecting B lymphocytes.", "4": "ICAM-1 is the receptor for most rhinoviruses.\n\n**Would be correct if** the question asked about the **common cold** virus receptor."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Microbiology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'MIC-0061' AND 'MIC-0080';

INSERT INTO question_counters (prefix, n) VALUES ('MIC', 80) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 80);
