-- PGET Paper I and FCPS Part 1: Microbiology, Virology, 20 questions (MIC-0121 to MIC-0140).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0121', 'Microbiology', 'Virology', 'Hepatitis viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 45-year-old man found anti-HCV positive during blood donation screening has detectable HCV RNA. He has no cirrhosis. He is started on a 12-week pan-genotypic oral regimen of sofosbuvir with velpatasvir. What is the target of sofosbuvir?', '["NS3/4A protease", "NS5A replication complex protein", "Reverse transcriptase", "NS5B RNA-dependent RNA polymerase", "Viral neuraminidase"]', 3, 3, '**Hepatitis C** is a **flavivirus** with **+ssRNA**. Pakistan has one of the world''s highest HCV burdens, mostly from **unsafe injections and reuse of syringes**. **Direct-acting antivirals (DAAs)** cure over 95%.

## DAA classes
| Target | Drugs ("-buvir, -asvir, -previr") |
|---|---|
| **NS5B polymerase** | **Sofosbuvir** (nucleotide analogue) |
| **NS5A** | Velpatasvir, daclatasvir, ledipasvir |
| **NS3/4A protease** | Glecaprevir, grazoprevir |

**Sustained virological response (SVR12)**: undetectable RNA 12 weeks after therapy = cure.

## HCV facts
- **Anti-HCV** shows exposure; **HCV RNA** confirms current infection
- About 75% become **chronic**; cirrhosis and **HCC**
- Extrahepatic: **mixed cryoglobulinaemia**, membranoproliferative GN, porphyria cutanea tarda, lichen planus
- **No vaccine** (high variability of envelope proteins)

> Sofosbuvir = NS5B polymerase; "-asvir" = NS5A; "-previr" = protease.', '{"0": "NS3/4A protease is the target of ''-previr'' drugs such as glecaprevir.\n\n**Would be correct if** the drug were **glecaprevir** or grazoprevir.", "1": "NS5A is the target of ''-asvir'' drugs such as velpatasvir and daclatasvir.\n\n**Would be correct if** the question asked about the target of **velpatasvir**, the other drug in the combination.", "2": "HCV has no reverse transcriptase; that is the target of HBV and HIV nucleoside analogues.\n\n**Would be correct if** the drug were **tenofovir** for hepatitis B or HIV.", "4": "Neuraminidase is an influenza enzyme blocked by oseltamivir.\n\n**Would be correct if** the question asked about treatment of **influenza**."}'),
  ('MIC-0122', 'Microbiology', 'Virology', 'HIV', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A man has had repeated high-risk exposures to HIV for many years but remains uninfected. Genetic testing shows he is homozygous for a 32-base-pair deletion in a host gene. Which viral step is blocked?', '["Fusion mediated by gp41 with CXCR4", "Reverse transcription of viral RNA", "Integration of proviral DNA", "Attachment of gp120 to the CCR5 co-receptor during entry", "Cleavage of gag-pol polyprotein by protease"]', 3, 3, 'HIV entry needs **gp120 to bind CD4** and then a **co-receptor**: **CCR5** (on macrophages and memory T cells; **R5 strains** dominate early infection) or **CXCR4** (on T cells; **X4 strains**, later). **gp41** then mediates **fusion**.

People **homozygous for CCR5-Δ32** lack functional CCR5 and are **highly resistant** to R5 HIV. Heterozygotes progress more slowly.

## HIV life cycle and drug targets
```flow
gp120 binds CD4 -> binds CCR5/CXCR4 (maraviroc) -> gp41 fusion (enfuvirtide) -> reverse transcription (NRTIs, NNRTIs) -> integration (integrase inhibitors: dolutegravir) -> transcription -> protease cleaves gag-pol (protease inhibitors) -> budding
```

## HIV genes
| Gene | Product |
|---|---|
| **env** | **gp120, gp41** |
| **gag** | **p24** capsid, matrix |
| **pol** | Reverse transcriptase, integrase, protease |

> CCR5-Δ32 homozygotes resist R5 HIV entry; maraviroc blocks CCR5.', '{"0": "The deletion affects CCR5, not CXCR4; gp41 fusion still works if a co-receptor is bound.\n\n**Would be correct if** the question asked about the drug **enfuvirtide**, which blocks gp41-mediated fusion.", "1": "Reverse transcription happens after entry and is not affected by the CCR5 deletion.\n\n**Would be correct if** the question asked about the target of **tenofovir** or efavirenz.", "2": "Integration is blocked by integrase inhibitors, not by a host receptor deletion.\n\n**Would be correct if** the question asked about the target of **dolutegravir**.", "4": "Protease acts late in virion maturation.\n\n**Would be correct if** the question asked about the target of **lopinavir** or darunavir."}'),
  ('MIC-0123', 'Microbiology', 'Virology', 'Hepatitis viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A man known to be a chronic HBsAg carrier for 10 years, with stable liver tests, suddenly develops severe acute hepatitis. HBV DNA is low. Which test is most likely to explain the flare?', '["IgM anti-HAV", "Anti-HDV antibody or HDV RNA", "Anti-HBs", "HBeAg", "Anti-HEV IgG"]', 1, 1, '**Hepatitis D (delta)** is a **defective RNA virus** that needs **HBsAg** from HBV for its envelope. It infects only people with HBV:

| Pattern | Description | Outcome |
|---|---|---|
| **Co-infection** | HBV and HDV together | Usually acute, often clears |
| **Superinfection** | HDV in a **chronic HBV carrier** | **Severe flare**, high risk of **fulminant hepatitis** and rapid cirrhosis |

HDV often **suppresses HBV replication**, so HBV DNA may be low. HDV is common in parts of **Pakistan** (especially **Balochistan and Sindh**).

## HDV
- **Circular ssRNA**, replicates with **host RNA polymerase II** (ribozyme activity)
- Prevention: **HBV vaccination** prevents HDV too
- Treatment: pegylated interferon; **bulevirtide** (entry inhibitor)

> Sudden severe flare in a stable HBsAg carrier = HDV superinfection.', '{"0": "Hepatitis A can cause a flare but is less likely in an adult in an endemic area where most are immune since childhood.\n\n**Would be correct if** an **unvaccinated adult** had eaten contaminated food during a hepatitis A outbreak.", "2": "Anti-HBs indicates immunity and would not explain a flare in a carrier.\n\n**Would be correct if** the question asked how to check **response to hepatitis B vaccination**.", "3": "HBeAg shows high HBV replication, but HBV DNA is low here, so HBV reactivation is unlikely.\n\n**Would be correct if** HBV DNA were **very high**, suggesting HBV reactivation (for example during chemotherapy).", "4": "Anti-HEV IgG shows past infection; acute HEV would need IgM or RNA.\n\n**Would be correct if** the question asked about **past exposure** to hepatitis E in a population survey."}'),
  ('MIC-0124', 'Microbiology', 'Virology', 'Paramyxoviruses', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 2-year-old unvaccinated child in Pakistan is admitted with measles. Which supplement given now reduces measles complications and mortality?', '["Vitamin D", "Oral zinc only", "Vitamin A on two consecutive days", "Folic acid", "Vitamin C"]', 2, 2, 'WHO recommends **vitamin A** for **all children with measles** (two doses 24 hours apart, by age; a third dose if eye signs of deficiency). Measles depletes vitamin A, and deficiency raises the risk of **blindness (keratomalacia)**, pneumonia, diarrhoea and death.

## Measles
| Feature | Detail |
|---|---|
| Virus | Paramyxovirus (morbillivirus), -ssRNA, enveloped |
| Spread | **Airborne**, most contagious (R0 12 to 18) |
| Prodrome | **Cough, coryza, conjunctivitis** (3 Cs), high fever |
| Pathognomonic | **Koplik spots** (white spots on buccal mucosa) |
| Rash | Maculopapular, starts **behind ears/face**, spreads down |
| Giant cells | **Warthin-Finkeldey** multinucleated cells |
| Immune effect | **Immune amnesia**: loss of existing memory cells |

Prevention: **MR vaccine** at 9 and 15 months in Pakistan''s EPI.

> Every child with measles gets vitamin A.', '{"0": "Vitamin D is not part of measles management.\n\n**Would be correct if** a child had **rickets** with bowed legs.", "1": "Zinc is given with ORS for diarrhoea, not as the measles-specific supplement.\n\n**Would be correct if** the child had **acute diarrhoea** (zinc for 10 to 14 days).", "3": "Folic acid does not reduce measles complications.\n\n**Would be correct if** the question asked about prevention of **neural tube defects** before conception.", "4": "Vitamin C is not recommended for measles.\n\n**Would be correct if** a child had **scurvy** with bleeding gums."}'),
  ('MIC-0125', 'Microbiology', 'Virology', 'Togaviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A woman had a mild rash illness with postauricular lymphadenopathy at 8 weeks of pregnancy. Her baby is born with bilateral cataracts, a continuous machinery murmur and sensorineural deafness. What is the cause?', '["Congenital cytomegalovirus", "Congenital toxoplasmosis", "Congenital varicella syndrome", "Congenital syphilis", "Congenital rubella syndrome"]', 0, 4, '**Rubella** in the **first trimester** (especially before 12 weeks) causes **congenital rubella syndrome**. The classic triad is **cataracts, deafness and heart defects** (especially **patent ductus arteriosus**, giving a machinery murmur, and pulmonary artery stenosis).

## Other features
Microcephaly, intellectual disability, **"blueberry muffin" rash** (extramedullary haematopoiesis), hepatosplenomegaly, growth restriction.

## Rubella virus
- **Togavirus** (matonavirus), +ssRNA, enveloped
- Mild illness in children: rash, **postauricular and occipital** lymphadenopathy, arthralgia in women
- Prevention: **MR/MMR vaccine**; check immunity before pregnancy; **live vaccine** not given in pregnancy

> First-trimester rubella: cataract + PDA + deafness.', '{"0": "Congenital CMV gives periventricular calcification and deafness but not cataracts with PDA.\n\n**Would be correct if** the baby had **periventricular calcifications** and microcephaly.", "1": "Congenital toxoplasmosis gives chorioretinitis, hydrocephalus and diffuse calcification.\n\n**Would be correct if** the baby had **hydrocephalus and chorioretinitis**.", "2": "Congenital varicella gives limb hypoplasia and zigzag (cicatricial) skin scars.\n\n**Would be correct if** the mother had **chickenpox** in early pregnancy and the baby had a **hypoplastic limb**.", "3": "Congenital syphilis gives snuffles, rash, hepatosplenomegaly and bone changes.\n\n**Would be correct if** the baby had **bloody nasal discharge** and periostitis."}'),
  ('MIC-0126', 'Microbiology', 'Virology', 'Herpesviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A pregnant woman at 20 weeks has had close household contact with a child who has chickenpox. She does not remember having chickenpox and her varicella IgG is negative. What should be offered?', '["Live varicella vaccine immediately", "Termination of pregnancy", "No action needed in the second trimester", "Varicella-zoster immunoglobulin (or aciclovir from day 7 if unavailable)", "Oral prednisolone"]', 3, 3, 'A **non-immune pregnant woman** exposed to varicella is at risk of **severe varicella pneumonia** and, before 20 weeks, **congenital varicella syndrome** (limb hypoplasia, skin scarring, eye and brain defects). Post-exposure options:
- **VZIG** within 10 days of exposure, or
- **Oral aciclovir** from day 7 to 14 after exposure

The **live vaccine is contraindicated** in pregnancy.

## Varicella in pregnancy and newborn
| Timing | Risk |
|---|---|
| **< 20 weeks** | **Congenital varicella syndrome** (about 1 to 2%) |
| Any time | **Maternal pneumonia** |
| **5 days before to 2 days after delivery** | **Severe neonatal varicella** (no maternal antibody yet): give **VZIG** to the baby |

If she develops chickenpox, give **oral aciclovir** within 24 hours of rash.

> Non-immune pregnant contact: VZIG (or aciclovir); never the live vaccine.', '{"0": "Live attenuated varicella vaccine is contraindicated in pregnancy.\n\n**Would be correct if** a **non-pregnant** non-immune adult was exposed (vaccine within 3 to 5 days can prevent disease).", "1": "Exposure alone does not justify termination; the risk is low and preventable.\n\n**Would be correct if** this question were about a pregnancy with a **confirmed severe fetal anomaly**, a decision for the parents.", "2": "Maternal varicella pneumonia remains a risk at any stage of pregnancy.\n\n**Would be correct if** her **varicella IgG were positive**, showing she is immune.", "4": "Steroids may worsen viral infection and do not prevent varicella.\n\n**Would be correct if** the question asked about **antenatal steroids** for fetal lung maturity before preterm birth."}'),
  ('MIC-0127', 'Microbiology', 'Virology', 'Herpesviruses', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 25-year-old woman develops painful grouped vesicles and shallow ulcers on the vulva with tender inguinal lymphadenopathy, fever and dysuria. A Tzanck smear from the base of a vesicle shows multinucleated giant cells. What is the most likely cause?', '["Treponema pallidum", "Haemophilus ducreyi", "Chlamydia trachomatis serovars L1-L3", "Klebsiella granulomatis", "Herpes simplex virus type 2"]', 0, 4, '**Genital herpes**, mostly **HSV-2** (increasingly HSV-1), causes **painful grouped vesicles** that burst into **shallow painful ulcers**, with tender lymph nodes. Primary attacks often include **fever and dysuria**. The virus then stays latent in the **sacral (lumbosacral) dorsal root ganglia** and recurs.

**Tzanck smear**: **multinucleated giant cells** (HSV or VZV); **PCR of lesion swab** is the test of choice.

Treatment: **aciclovir / valaciclovir**. Risk to the newborn at delivery if the mother has a **primary** outbreak near term (caesarean section).

## Genital ulcers compared
| Cause | Ulcer | Pain |
|---|---|---|
| **HSV** | Multiple, shallow, vesicles first | **Painful** |
| **Syphilis** | Single, clean, **indurated** chancre | **Painless** |
| **Chancroid (H. ducreyi)** | Ragged, purulent, **soft** | **Painful**, buboes |
| **LGV** | Small transient ulcer, large **buboes** | Variable |
| **Donovanosis** | Beefy red, bleeds easily | Painless |

> Painful grouped vesicles + giant cells = genital herpes.', '{"0": "Primary syphilis causes a single painless, indurated chancre.\n\n**Would be correct if** the ulcer were **single, painless and indurated** with painless nodes.", "1": "Chancroid causes painful ragged ulcers with suppurative buboes, but no vesicles or giant cells.\n\n**Would be correct if** the ulcer had **ragged undermined edges** and the Gram stain showed a **''school of fish''** pattern.", "2": "LGV starts with a small painless ulcer followed by large painful inguinal buboes (groove sign).\n\n**Would be correct if** the main finding were **large, matted, suppurating buboes** with a groove sign.", "3": "Donovanosis causes painless, beefy-red, easily bleeding ulcers with Donovan bodies.\n\n**Would be correct if** a biopsy showed **Donovan bodies** inside macrophages."}'),
  ('MIC-0128', 'Microbiology', 'Virology', 'Herpesviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A man with AIDS (CD4 count 30 cells/µL) complains of floaters and blurred vision in one eye. Fundoscopy shows fluffy white retinal necrosis with haemorrhages along the vessels (''pizza pie'' appearance). What is the treatment?', '["Aciclovir", "Amphotericin B", "Ganciclovir or valganciclovir", "Pyrimethamine and sulfadiazine", "Topical steroid eye drops"]', 2, 2, '**CMV retinitis** occurs in AIDS with **CD4 < 50**. It is a full-thickness **necrotising retinitis** with **haemorrhages** ("pizza pie" or "cottage cheese and ketchup"), and can cause blindness.

## Treatment
- **Ganciclovir** (IV) or **valganciclovir** (oral prodrug); intravitreal ganciclovir for sight-threatening lesions
- **Start ART** (with care for immune recovery uveitis)
- Resistance (**UL97** kinase mutation): **foscarnet** or cidofovir

## Ganciclovir vs aciclovir
| Feature | Aciclovir | **Ganciclovir** |
|---|---|---|
| First phosphorylation | **Thymidine kinase** (HSV, VZV) | **UL97 kinase** (CMV) |
| Main use | HSV, VZV | **CMV** |
| Toxicity | Kidney | **Bone marrow suppression** |

> CD4 < 50 + retinal necrosis with haemorrhages = CMV retinitis: ganciclovir.', '{"0": "CMV lacks thymidine kinase, so aciclovir is poorly activated and ineffective.\n\n**Would be correct if** the eye problem were **acute retinal necrosis** from HSV or VZV in an immunocompetent patient.", "1": "Amphotericin B treats fungi such as Candida endophthalmitis.\n\n**Would be correct if** a patient with **candidaemia** had fluffy white vitreous lesions (''string of pearls'').", "3": "Pyrimethamine and sulfadiazine treat Toxoplasma retinochoroiditis, which has marked vitritis (''headlight in fog'').\n\n**Would be correct if** fundoscopy showed a **focal retinochoroiditis next to an old scar** with dense vitritis.", "4": "Steroids alone would worsen a viral retinitis.\n\n**Would be correct if** the patient had **non-infectious anterior uveitis**."}'),
  ('MIC-0129', 'Microbiology', 'Virology', 'Oncogenic viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 35-year-old man with advanced HIV has several purple, raised plaques on his legs and palate. Biopsy shows spindle cells forming slit-like vascular spaces with extravasated red cells. Which virus is responsible?', '["Human papillomavirus 16", "Human herpesvirus 8", "Epstein-Barr virus", "HTLV-1", "Cytomegalovirus"]', 1, 1, '**Kaposi sarcoma** is a vascular tumour caused by **HHV-8 (KSHV)**. Biopsy: **spindle cells** with **slit-like vascular spaces** and red cell extravasation. It is an **AIDS-defining** cancer.

## Types
| Type | Group |
|---|---|
| Classic | Elderly men of Mediterranean/Eastern European origin, legs |
| Endemic | African children and adults |
| **AIDS-associated** | Skin, mouth, gut, lungs |
| Transplant | Immunosuppressed |

HHV-8 also causes **primary effusion lymphoma** and **multicentric Castleman disease**.

Treatment: **ART** (often regression), chemotherapy for extensive disease.

## Oncogenic viruses
| Virus | Cancer |
|---|---|
| **HHV-8** | **Kaposi sarcoma**, primary effusion lymphoma |
| **EBV** | Burkitt, nasopharyngeal, Hodgkin |
| **HPV 16, 18** | Cervical, anal, oropharyngeal |
| **HBV, HCV** | HCC |
| **HTLV-1** | Adult T-cell leukaemia/lymphoma |
| Merkel cell polyomavirus | Merkel cell carcinoma |

> HIV + purple plaques + spindle cells = Kaposi sarcoma (HHV-8).', '{"0": "HPV 16 causes cervical, anal and oropharyngeal squamous cancers.\n\n**Would be correct if** biopsy showed **squamous carcinoma** of the anal canal in an HIV patient.", "2": "EBV causes lymphomas and nasopharyngeal carcinoma, plus oral hairy leukoplakia in HIV.\n\n**Would be correct if** an HIV patient had **white corrugated plaques on the lateral tongue** that did not scrape off.", "3": "HTLV-1 causes adult T-cell leukaemia/lymphoma and tropical spastic paraparesis.\n\n**Would be correct if** a patient had **hypercalcaemia, skin lesions and flower-shaped T cells**.", "4": "CMV causes retinitis, colitis and pneumonitis, not vascular tumours.\n\n**Would be correct if** biopsy of a colonic ulcer showed **owl''s eye inclusions**."}'),
  ('MIC-0130', 'Microbiology', 'Virology', 'Oncogenic viruses', 'hard', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 50-year-old man has lymphadenopathy, skin lesions, lytic bone lesions and hypercalcaemia. Blood film shows lymphocytes with multilobed, flower-shaped nuclei that are CD4 positive. Which virus is responsible?', '["Human T-lymphotropic virus type 1", "HIV-1", "Epstein-Barr virus", "Human herpesvirus 8", "Hepatitis C virus"]', 0, 0, '**Adult T-cell leukaemia/lymphoma (ATL)** is caused by **HTLV-1**, a **retrovirus** that infects **CD4 T cells**. The viral **Tax** protein activates host genes (IL-2, its receptor) and drives proliferation. Typical features: **"flower cells"**, **hypercalcaemia** (PTHrP), skin lesions, lymphadenopathy, hepatosplenomegaly.

## HTLV-1 facts
| Feature | Detail |
|---|---|
| Spread | **Breastfeeding**, sex, blood |
| Endemic | **Japan**, Caribbean, parts of Africa and South America |
| Diseases | **ATL**, **HTLV-1 associated myelopathy / tropical spastic paraparesis**, uveitis |
| Risk | **Strongyloides hyperinfection** |

## HTLV-1 vs HIV
| Feature | HTLV-1 | HIV |
|---|---|---|
| Effect on CD4 cells | **Immortalises** (cancer) | **Kills** |

> Flower cells + hypercalcaemia + CD4 T-cell leukaemia = HTLV-1.', '{"1": "HIV infects CD4 cells but destroys them rather than transforming them.\n\n**Would be correct if** the question asked about a virus causing **progressive CD4 depletion** and opportunistic infections.", "2": "EBV infects B cells and causes B-cell lymphomas.\n\n**Would be correct if** the tumour were a **B-cell Burkitt lymphoma** with a starry-sky pattern.", "3": "HHV-8 causes Kaposi sarcoma and primary effusion lymphoma.\n\n**Would be correct if** an HIV patient had a **lymphomatous effusion** in the pleura without a mass.", "4": "HCV is linked to B-cell non-Hodgkin lymphoma and cryoglobulinaemia, not T-cell leukaemia.\n\n**Would be correct if** an HCV patient had **splenic marginal zone lymphoma** or palpable purpura from cryoglobulins."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0131', 'Microbiology', 'Virology', 'Polyomaviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A patient with multiple sclerosis on natalizumab develops progressive weakness of one arm, visual field loss and cognitive decline over weeks. MRI shows multifocal, non-enhancing white-matter lesions without mass effect. Which virus and which cell type are involved?', '["HSV-1 infecting temporal lobe neurons", "Measles virus infecting neurons", "CMV infecting ependymal cells", "JC virus infecting oligodendrocytes", "HIV infecting microglia"]', 3, 3, '**Progressive multifocal leukoencephalopathy (PML)** is caused by reactivation of **JC polyomavirus**, which infects and destroys **oligodendrocytes**, leading to **demyelination**.

## Risk groups
- **AIDS** (CD4 < 200)
- **Natalizumab**, rituximab, other immunosuppressants
- Haematological cancers, transplant

## Features
- Subacute **focal deficits**, visual loss, cognitive change; **no fever**
- MRI: **multifocal, asymmetric white-matter lesions**, usually **non-enhancing**, **no mass effect**
- CSF **JC virus PCR**
- Histology: enlarged oligodendrocyte nuclei with **ground-glass inclusions**, bizarre astrocytes

## Treatment
**Restore immunity** (stop the drug, start ART). No specific antiviral.

## Polyomaviruses
| Virus | Disease |
|---|---|
| **JC** | **PML** |
| **BK** | **Nephropathy in kidney transplants**, haemorrhagic cystitis in bone marrow transplants |

> Immunosuppressed + non-enhancing white matter lesions = PML (JC virus, oligodendrocytes).', '{"0": "HSV-1 causes acute, febrile, haemorrhagic temporal lobe encephalitis.\n\n**Would be correct if** the patient had **fever, seizures and temporal lobe** changes over days.", "1": "Measles virus causes SSPE years after childhood measles, affecting neurons and glia with myoclonus.\n\n**Would be correct if** a child had **myoclonus and dementia** years after measles.", "2": "CMV causes ventriculoencephalitis in advanced AIDS with periventricular enhancement.\n\n**Would be correct if** MRI showed **periventricular enhancement** in a patient with CD4 below 50.", "4": "HIV-associated neurocognitive disorder causes diffuse, symmetrical changes rather than focal deficits.\n\n**Would be correct if** an HIV patient had **slowly progressive memory and motor slowing** with diffuse symmetrical white-matter change."}'),
  ('MIC-0132', 'Microbiology', 'Virology', 'Enteroviruses', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 3-year-old child in a day-care centre has mild fever, painful oral ulcers and vesicles on the palms, soles and buttocks. Several other children are affected. Which virus is the most common cause?', '["Coxsackievirus A16", "Herpes simplex virus type 1", "Varicella-zoster virus", "Measles virus", "Parvovirus B19"]', 0, 0, '**Hand, foot and mouth disease** is caused mainly by **Coxsackievirus A16** and **enterovirus 71** (EV71 can cause **brainstem encephalitis** and acute flaccid paralysis). Spread is **faeco-oral** and by respiratory droplets; outbreaks occur in **nurseries**.

## Coxsackieviruses
| Group | Diseases |
|---|---|
| **A** | **Hand, foot and mouth disease**, **herpangina** (vesicles on soft palate), conjunctivitis |
| **B** | **Myocarditis**, pericarditis, **pleurodynia (Bornholm disease)**, aseptic meningitis, type 1 diabetes link |

Enteroviruses: **picornaviruses**, +ssRNA, naked, mostly **summer/autumn**; the commonest cause of **viral (aseptic) meningitis**.

> Vesicles on hands, feet and mouth in a toddler = Coxsackie A16.', '{"1": "HSV-1 causes gingivostomatitis with many gum and mouth ulcers but not vesicles on palms and soles.\n\n**Would be correct if** the child had **swollen bleeding gums** with mouth ulcers and fever.", "2": "Chickenpox gives crops of vesicles mostly on the trunk, in different stages, not mainly on palms and soles.\n\n**Would be correct if** the child had **itchy vesicles on the trunk** at different stages.", "3": "Measles gives cough, coryza, conjunctivitis, Koplik spots and a maculopapular rash.\n\n**Would be correct if** the child had **Koplik spots** and a rash spreading downward.", "4": "Parvovirus B19 causes slapped cheek rash and a lacy rash on limbs.\n\n**Would be correct if** the child had **bright red cheeks** followed by a lacy limb rash."}'),
  ('MIC-0133', 'Microbiology', 'Virology', 'Arboviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 30-year-old butcher in Quetta develops sudden high fever, myalgia and headache a few days after slaughtering animals around Eid. He then has bleeding gums, haematemesis and petechiae with very low platelets and raised liver enzymes. What is the diagnosis and the main infection-control measure?', '["Dengue haemorrhagic fever; mosquito nets only", "Leptospirosis; no isolation needed", "Typhoid fever; enteric precautions only", "Brucellosis; airborne isolation", "Crimean-Congo haemorrhagic fever; strict isolation with barrier precautions"]', 0, 4, '**Crimean-Congo haemorrhagic fever (CCHF)** is endemic in **Balochistan** and other parts of Pakistan, with peaks around **Eid ul Adha** when people handle livestock. It is caused by a **nairovirus (bunyavirales)** spread by **Hyalomma ticks** and by **contact with blood of infected animals or patients**.

## Features
- Sudden fever, myalgia, then **haemorrhage** (gums, GI, skin)
- **Thrombocytopenia**, leucopenia, raised **AST/ALT**
- High mortality (10 to 40%)

## Management
- **Strict isolation, barrier precautions (gloves, gowns, masks, eye protection)**; major risk of **nosocomial spread** to health workers
- Supportive care, blood products
- **Ribavirin** used in some guidelines (evidence limited)
- Diagnosis: **RT-PCR**

> Animal handler around Eid + fever + bleeding = CCHF: isolate and protect staff.', '{"0": "Dengue is spread by Aedes mosquitoes and is not linked to animal slaughter; person-to-person spread does not occur.\n\n**Would be correct if** a city resident had fever, retro-orbital pain and **no animal contact** during the post-monsoon season.", "1": "Leptospirosis follows contact with water contaminated by rat urine and causes jaundice and renal failure.\n\n**Would be correct if** a sewer worker or flood victim had **jaundice, AKI and conjunctival suffusion**.", "2": "Typhoid causes stepwise fever and abdominal symptoms, not early haemorrhage after animal contact.\n\n**Would be correct if** the patient had **fever for 2 weeks** with relative bradycardia and positive blood culture for Salmonella Typhi.", "3": "Brucellosis is a chronic undulant fever from raw milk or animal contact, not an acute haemorrhagic illness.\n\n**Would be correct if** a shepherd had **weeks of undulant fever**, sweats and sacroiliitis."}'),
  ('MIC-0134', 'Microbiology', 'Virology', 'Hepatitis viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A pregnant woman is HBsAg positive and HBeAg positive with a high HBV DNA level. What is the best way to prevent infection in her newborn?', '["Elective caesarean section alone", "Avoid breastfeeding", "Hepatitis B vaccine at 6 weeks of age only", "Give the mother interferon during pregnancy", "Hepatitis B vaccine plus hepatitis B immunoglobulin to the baby within 12 hours of birth, and maternal tenofovir in the third trimester"]', 0, 4, '**Vertical transmission** of HBV is highest when the mother is **HBeAg positive or has a high viral load**; up to **90%** of infected newborns become **chronic carriers**.

## Prevention
1. **Maternal tenofovir** from **28 to 32 weeks** if HBV DNA is high
2. **Birth dose of hepatitis B vaccine** plus **HBIG** within **12 hours**
3. Complete the vaccine series
4. Test the baby for **HBsAg and anti-HBs** at 9 to 12 months

**Breastfeeding is allowed** once the baby has received immunoprophylaxis. **Caesarean section is not recommended** just for HBV.

## Age and chronicity
| Age infected | Chance of becoming chronic |
|---|---|
| **Newborn** | **About 90%** |
| Child 1 to 5 years | 25 to 50% |
| **Adult** | **< 5%** |

> Baby of an HBsAg-positive mother: vaccine + HBIG within 12 hours (and maternal tenofovir if viral load is high).', '{"0": "Caesarean section has not been shown to reliably prevent HBV transmission and is not recommended for this reason.\n\n**Would be correct if** the question were about reducing transmission in **HIV with a high viral load near term**.", "1": "Breastfeeding is safe after the baby receives vaccine and HBIG.\n\n**Would be correct if** the mother had **HIV without effective treatment** in a setting where safe formula is available, or **HTLV-1**.", "2": "Delaying the first dose to 6 weeks misses the critical window; the birth dose is essential.\n\n**Would be correct if** the question were about the **routine EPI schedule** for other vaccines starting at 6 weeks.", "3": "Interferon is contraindicated in pregnancy.\n\n**Would be correct if** a **non-pregnant** young adult with chronic HBV was considered for finite treatment."}'),
  ('MIC-0135', 'Microbiology', 'Virology', 'Prions', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 62-year-old woman develops rapidly progressive dementia over 4 months with myoclonus and ataxia. EEG shows periodic sharp wave complexes, CSF 14-3-3 protein and RT-QuIC are positive, and MRI shows cortical ribboning. Which statement about the causative agent is correct?', '["It is a misfolded protein rich in β-sheets that resists standard sterilisation", "It is a slow DNA virus detected by PCR", "It is destroyed by routine autoclaving at 121 °C for 15 minutes", "It provokes a strong antibody and inflammatory response", "It is a bacterial toxin acting on neurons"]', 0, 0, '**Creutzfeldt-Jakob disease (CJD)** is caused by a **prion**: the normal **PrPc** (α-helix rich) changes into the abnormal **PrPsc** (**β-sheet rich**), which is **protease resistant** and converts more normal protein. There is **no nucleic acid** and **no immune or inflammatory response**.

## Pathology
**Spongiform change** (vacuoles) in the cortex and basal ganglia, neuronal loss, gliosis, **no inflammation**.

## Types
| Type | Cause |
|---|---|
| **Sporadic** (commonest) | Spontaneous |
| Familial | **PRNP** mutations (also GSS, fatal familial insomnia) |
| Iatrogenic | **Corneal/dura grafts**, cadaveric growth hormone, surgical instruments |
| **Variant** | Eating BSE-infected beef; younger patients, psychiatric start |
| Kuru | Ritual cannibalism |

## Sterilisation
Standard autoclaving is not enough. Use **prolonged autoclaving at 134 °C** with **sodium hydroxide** or **disposable instruments**.

> Prions: misfolded β-sheet protein, no nucleic acid, no inflammation, resist routine sterilisation.', '{"1": "Prions contain no nucleic acid, so they are not viruses and are not detected by viral PCR.\n\n**Would be correct if** the question were about **JC virus** in PML, a DNA virus found by PCR.", "2": "Routine autoclaving at 121 °C does not reliably inactivate prions.\n\n**Would be correct if** the question asked about sterilising instruments contaminated with **ordinary bacteria or spores**.", "3": "Prions do not provoke antibodies or inflammation; the brain shows no inflammatory infiltrate.\n\n**Would be correct if** the disease were **viral encephalitis**, which shows perivascular lymphocytic cuffing.", "4": "No toxin is involved; the misfolded protein itself spreads the change.\n\n**Would be correct if** the question asked about **tetanus toxin** blocking inhibitory neurotransmitter release."}'),
  ('MIC-0136', 'Microbiology', 'Virology', 'Hepatitis viruses', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Several children at a school in Lahore develop fever, anorexia, nausea and then jaundice after drinking from the same water cooler. ALT is very high. Which test confirms the most likely infection?', '["IgG anti-HAV", "IgM anti-HAV", "HBsAg", "Anti-HCV", "HDV RNA"]', 1, 1, '**Hepatitis A** spreads **faeco-orally** through contaminated food and water. It is common in **children**, usually mild, and **never chronic**. Acute infection is confirmed by **IgM anti-HAV**; IgG shows past infection or vaccination and gives lifelong immunity.

## Hepatitis A
| Feature | Detail |
|---|---|
| Virus | **Picornavirus** (hepatovirus), +ssRNA, naked |
| Incubation | About 4 weeks |
| Shedding | **Highest before jaundice** |
| Course | Self-limiting; children often anicteric |
| Rare | Fulminant hepatitis (older adults, chronic liver disease) |
| Prevention | **Inactivated vaccine**, sanitation, immunoglobulin |

> Outbreak of jaundice in children + contaminated water + IgM anti-HAV = hepatitis A.', '{"0": "IgG anti-HAV persists for life and indicates past infection or vaccination, not acute disease.\n\n**Would be correct if** the question asked how to check **immunity before travel** or vaccination.", "2": "Hepatitis B spreads by blood, sex and birth, not school water coolers.\n\n**Would be correct if** a child had been born to an **HBsAg-positive mother** or had unsafe injections.", "3": "Hepatitis C is blood-borne and rarely causes outbreaks of acute jaundice in schoolchildren.\n\n**Would be correct if** a group had been exposed to **reused syringes** at a clinic.", "4": "HDV needs HBV and is spread by blood.\n\n**Would be correct if** a known **hepatitis B carrier** had a sudden severe flare."}'),
  ('MIC-0137', 'Microbiology', 'Virology', 'Respiratory viruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 70-year-old woman with diabetes presents within 36 hours of sudden fever, myalgia, headache and dry cough during the influenza season. Rapid test is positive for influenza A. Which drug is indicated and what does it inhibit?', '["Oseltamivir, which inhibits neuraminidase and blocks release of new virions", "Amantadine, which inhibits neuraminidase", "Oseltamivir, which blocks viral attachment through haemagglutinin", "Aciclovir, which inhibits viral DNA polymerase", "Ribavirin, which blocks the M2 ion channel"]', 0, 0, '**Oseltamivir** (oral) and **zanamivir** (inhaled) are **neuraminidase inhibitors**. Neuraminidase cleaves **sialic acid** to release new virions from infected cells; blocking it stops spread. They work best within **48 hours**, but are given to **high-risk** or hospitalised patients at any time.

## High-risk groups for antivirals
Age **≥ 65**, pregnancy, chronic heart/lung/kidney/liver disease, **diabetes**, immunosuppression, young children.

## Influenza antivirals
| Drug | Target | Note |
|---|---|---|
| **Oseltamivir / zanamivir** | **Neuraminidase** | A and B |
| **Baloxavir** | Cap-dependent **endonuclease** (PA) | Single dose |
| Amantadine / rimantadine | **M2 ion channel** (uncoating) | Influenza A only; **widespread resistance**, not used |

> Oseltamivir blocks neuraminidase, so new virions cannot be released.', '{"1": "Amantadine blocks the M2 ion channel, not neuraminidase, and most strains are resistant.\n\n**Would be correct if** the statement said amantadine blocks **M2-mediated uncoating** (an older approach no longer recommended).", "2": "Oseltamivir does not block haemagglutinin binding.\n\n**Would be correct if** the question asked which influenza protein **binds sialic acid** for entry: haemagglutinin.", "3": "Aciclovir targets herpesvirus DNA polymerase and has no activity against influenza.\n\n**Would be correct if** the patient had **shingles** or HSV infection.", "4": "Ribavirin is a guanosine analogue that interferes with RNA synthesis; it does not block M2.\n\n**Would be correct if** the question asked about a drug used for **RSV** in some cases or for Lassa fever."}'),
  ('MIC-0138', 'Microbiology', 'Virology', 'HIV', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A woman newly diagnosed with HIV at 16 weeks of pregnancy asks how to protect her baby. Which single measure most reduces the risk of mother-to-child transmission?', '["Elective caesarean section for all HIV-positive women", "Giving the baby BCG at birth", "Starting lifelong antiretroviral therapy to achieve an undetectable viral load", "Starting co-trimoxazole for the mother", "Stopping breastfeeding without treatment"]', 2, 2, 'The key factor in **mother-to-child transmission (PMTCT)** is the **maternal viral load**. Starting **ART** as soon as possible to keep the viral load **undetectable** reduces transmission from about 25 to 45% to **below 1%**.

## Other measures
| Measure | Role |
|---|---|
| **Infant prophylaxis** | Nevirapine ± zidovudine for 6 to 12 weeks |
| **Delivery** | Vaginal if undetectable; **caesarean** if viral load high near term |
| **Breastfeeding** | Where formula is unsafe, breastfeed **while mother is on ART** |
| **Infant testing** | **HIV DNA/RNA PCR** (antibodies come from mother until 18 months) |

Transmission can happen **in utero, during delivery (most)** and **through breastfeeding**.

> PMTCT: maternal ART to undetectable viral load is the most powerful step.', '{"0": "Caesarean section helps only when the viral load is high near delivery; with full suppression, vaginal delivery is safe.\n\n**Would be correct if** her **viral load near term were above 1,000 copies/mL**.", "1": "BCG protects young children against severe forms of TB; it has no effect on HIV transmission.\n\n**Would be correct if** the question asked about protection against **TB meningitis** in an HIV-negative newborn.", "3": "Co-trimoxazole prevents opportunistic infections in the mother but not HIV transmission.\n\n**Would be correct if** her CD4 count were **below 200** and the question asked about **PCP prevention**.", "4": "Stopping breastfeeding without maternal ART leaves transmission in pregnancy and delivery untouched; and unsafe formula feeding raises infant deaths.\n\n**Would be correct if** the question asked about reducing **postnatal** transmission where safe formula is fully available."}'),
  ('MIC-0139', 'Microbiology', 'Virology', 'Enteroviruses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 3-year-old unvaccinated child in a Pakistani district develops fever and then sudden weakness of the left leg. The leg is floppy with absent reflexes, but sensation is normal. Which step is the public health priority?', '["Wait 60 days to see if weakness persists before reporting", "Report as acute flaccid paralysis and send two stool samples 24 hours apart within 14 days of onset", "Send cerebrospinal fluid for bacterial culture only", "Give oral polio vaccine and do nothing else", "Do nerve conduction studies before notifying anyone"]', 1, 1, 'Any child under 15 with **acute flaccid paralysis (AFP)** must be **reported immediately** for **polio surveillance**. **Two stool samples** collected **24 hours apart within 14 days** of onset are sent to the reference laboratory to look for **wild or vaccine-derived poliovirus**. Pakistan remains one of the last countries with **wild poliovirus**.

## Paralytic poliomyelitis
- Virus destroys **anterior horn cells** (lower motor neurone)
- **Asymmetric flaccid paralysis**, areflexia, **no sensory loss**
- Legs more than arms; bulbar polio affects breathing and swallowing
- Most infections (over 90%) are **asymptomatic**

## Causes of AFP
Polio, **Guillain-Barré syndrome** (symmetric, ascending, sensory symptoms), transverse myelitis, traumatic neuritis, EV71.

> AFP in a child: notify and collect 2 stool samples 24 hours apart within 14 days.', '{"0": "Waiting delays detection; the 60-day follow-up is done after reporting to check residual paralysis.\n\n**Would be correct if** the question asked when to do the **follow-up examination** for residual weakness.", "2": "Poliovirus is best isolated from stool, not CSF, and bacterial culture misses it.\n\n**Would be correct if** the child had **fever, neck stiffness and a bulging fontanelle** suggesting bacterial meningitis.", "3": "Vaccinating contacts is part of the response, but the case must be reported and stools collected.\n\n**Would be correct if** the question asked about **mop-up vaccination** after a confirmed case.", "4": "Investigations should not delay notification and stool collection.\n\n**Would be correct if** the question asked how to **distinguish GBS** from polio in a hospital workup."}'),
  ('MIC-0140', 'Microbiology', 'Virology', 'Herpesviruses', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 22-year-old woman gets painful clusters of vesicles at the edge of her lip each time she has a fever or long exposure to strong sunlight. Where does the virus stay between episodes?', '["Dorsal root ganglia of the sacral cord", "Oral epithelial cells", "Trigeminal ganglion", "B lymphocytes", "Salivary gland ductal cells"]', 2, 2, '**Herpes labialis (cold sores)** is due to **HSV-1**. After primary infection (often **gingivostomatitis** in childhood), the virus travels **retrogradely along sensory nerves** and stays **latent in the trigeminal ganglion**. Triggers such as **fever, UV light, stress and menstruation** cause reactivation, and the virus travels back to the lip.

## Latency sites
| Virus | Latent in |
|---|---|
| **HSV-1** | **Trigeminal ganglion** |
| **HSV-2** | **Sacral (lumbosacral) dorsal root ganglia** |
| **VZV** | Dorsal root and **cranial nerve** ganglia |
| **EBV** | **B cells** |
| **CMV** | Monocytes, myeloid progenitors |
| HHV-6/7 | T cells |

Treatment: topical or oral **aciclovir/valaciclovir** started early.

> Recurrent cold sores = HSV-1 latent in the trigeminal ganglion.', '{"0": "Sacral ganglia are the latent site of HSV-2, which causes genital recurrences.\n\n**Would be correct if** the patient had **recurrent genital** vesicles.", "1": "Epithelial cells are where the virus replicates during an outbreak, not where it hides.\n\n**Would be correct if** the question asked where **lytic replication** occurs to form the vesicle.", "3": "B lymphocytes are the latent reservoir of EBV.\n\n**Would be correct if** the question asked about latency of the virus causing **infectious mononucleosis**.", "4": "Salivary glands are a site of CMV and mumps replication, not HSV latency.\n\n**Would be correct if** the question asked where **mumps** replicates to cause parotitis."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Microbiology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'MIC-0121' AND 'MIC-0140';

INSERT INTO question_counters (prefix, n) VALUES ('MIC', 140) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 140);
