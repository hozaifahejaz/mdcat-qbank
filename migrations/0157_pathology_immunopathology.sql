-- PGET Paper I and FCPS Part 1: Pathology, Immunopathology, 20 questions (PAT-0041 to PAT-0060).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0041', 'Pathology', 'Immunopathology', 'Type I hypersensitivity', 'easy', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'Minutes after a penicillin injection, a patient develops wheeze, urticaria and hypotension. Which mechanism is responsible?', '["IgG binds antigens on red cells and activates complement", "Immune complexes deposit in vessel walls", "Allergen cross-links IgE on mast cells, releasing histamine and other mediators", "Sensitised CD4 T cells release cytokines after 48 hours", "Cytotoxic T cells kill antibody-coated cells"]', 2, 2, '**Type I (immediate) hypersensitivity**: on first exposure, **Th2** cells (IL-4) make B cells switch to **IgE**, which coats **mast cells and basophils** (FcεRI). On re-exposure, the allergen **cross-links** IgE → **degranulation**.

```flow
Immediate (minutes): histamine, tryptase → vasodilation, permeability, bronchospasm, urticaria
Late phase (2–24 h): leukotrienes, prostaglandins, eosinophils (IL-5) → ongoing inflammation
```

## The four types
| Type | Mechanism | Examples |
|---|---|---|
| **I** | **IgE**, mast cells | **Anaphylaxis**, asthma, hay fever, urticaria |
| **II** | **IgG/IgM vs cell or matrix antigens** | **Haemolytic transfusion reaction**, **Goodpasture**, **myasthenia**, **Graves**, ITP, rheumatic fever |
| **III** | **Immune complexes** deposit | **SLE**, **serum sickness**, **Arthus reaction**, post-streptococcal GN, PAN |
| **IV** | **T cells** (delayed) | **Tuberculin test**, **contact dermatitis**, type 1 diabetes, MS, transplant rejection |

**Serum tryptase** rises in anaphylaxis (mast cell marker). Treatment: **IM adrenaline**.

> Type I: IgE + mast cells, minutes.', '{"0": "Antibody binding to red cells is **type II**.\n\n**Would be correct if** the patient received **ABO-incompatible** blood.", "1": "Immune complex deposition is **type III**.\n\n**Would be correct if** fever, rash and arthritis appeared **1 to 2 weeks** after antitoxin or certain drugs (serum sickness).", "3": "A 48-hour T cell reaction is **type IV**.\n\n**Would be correct if** the patient had an itchy rash where a **nickel** buckle touched the skin.", "4": "Cytotoxic T cells do not need antibody; **NK cells** kill antibody-coated cells (ADCC).\n\n**Would be correct if** the question asked about **antibody-dependent cell-mediated cytotoxicity** in type II reactions."}'),
  ('PAT-0042', 'Pathology', 'Immunopathology', 'Type II hypersensitivity', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A young man has haemoptysis and acute renal failure. Kidney biopsy shows linear IgG along the glomerular basement membrane. Which type of hypersensitivity is this?', '["Type I: IgE-mediated", "Type III: circulating immune complexes", "Type IV: delayed T cell-mediated", "Type II: antibody against a fixed tissue antigen (type IV collagen)", "Not immune; it is a genetic collagen defect"]', 3, 3, '**Goodpasture (anti-GBM) disease**: IgG against the **α3 chain of type IV collagen** in **glomerular and alveolar basement membranes**. Antibody binds **directly** to a fixed antigen → complement activation and neutrophil injury. Immunofluorescence shows **linear** IgG (antibody lines the membrane evenly).

## Immunofluorescence patterns
| Pattern | Mechanism | Example |
|---|---|---|
| **Linear** | Type II (anti-GBM) | **Goodpasture** |
| **Granular / lumpy-bumpy** | Type III (immune complexes) | **Post-streptococcal GN**, **lupus nephritis** |
| **Pauci-immune** (little or none) | ANCA | **Granulomatosis with polyangiitis**, microscopic polyangiitis |

## Type II mechanisms
1. **Opsonisation and phagocytosis** (haemolytic anaemia, ITP)
2. **Complement and Fc receptor inflammation** (Goodpasture, rheumatic fever)
3. **Receptor dysfunction**: block (**myasthenia gravis**, anti-AChR) or stimulate (**Graves**, anti-TSH receptor)

> Linear IgG on GBM = type II = Goodpasture.', '{"0": "IgE-mediated disease does not damage the GBM.\n\n**Would be correct if** the patient had **asthma** or anaphylaxis.", "1": "Circulating immune complexes give **granular** deposits.\n\n**Would be correct if** biopsy showed **lumpy-bumpy** deposits after a streptococcal sore throat.", "2": "T cell-mediated disease does not deposit IgG.\n\n**Would be correct if** the question asked about **granulomatous** or contact dermatitis reactions.", "4": "A genetic collagen defect does not produce IgG deposits.\n\n**Would be correct if** the patient had **Alport syndrome** (type IV collagen mutation, deafness, eye problems)."}'),
  ('PAT-0043', 'Pathology', 'Immunopathology', 'Type III hypersensitivity', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'Ten days after receiving antivenom made in horses, a man develops fever, urticaria, arthralgia and proteinuria. Serum complement levels are low. What is the mechanism?', '["Anaphylaxis from IgE", "Delayed T cell reaction to the protein", "Antibodies against the patient''s own red cells", "Direct toxicity of the venom", "Serum sickness: immune complexes of antibody and foreign protein deposit in vessels, kidneys and joints"]', 0, 4, '**Serum sickness** is the classic **systemic type III** reaction. The foreign protein (horse serum, some drugs) stays in the blood; after about **1–2 weeks** the patient makes antibodies, forming **immune complexes** that deposit in **vessels, glomeruli and joints**, activate **complement** (C3 falls) and attract neutrophils.

## Type III reactions
| Form | Example |
|---|---|
| **Systemic** | **Serum sickness**, **SLE**, post-streptococcal GN, PAN (hepatitis B) |
| **Local (Arthus)** | Swelling and necrosis at the site of a **booster injection** in a sensitised person; hypersensitivity pneumonitis (farmer''s lung) |

Lesion in vessels: **fibrinoid necrosis** with neutrophils (vasculitis).

> Foreign protein + 1–2 weeks + fever, rash, joints, kidney + low C3 = serum sickness.', '{"0": "Anaphylaxis occurs within minutes, not 10 days.\n\n**Would be correct if** symptoms began **minutes after** the injection.", "1": "Delayed T cell reactions do not lower complement or cause proteinuria this way.\n\n**Would be correct if** the patient had a **tuberculin skin test** reaction at 48 hours.", "2": "Anti-red cell antibodies cause haemolysis.\n\n**Would be correct if** the patient had **autoimmune haemolytic anaemia** with a positive Coombs test.", "3": "Venom toxicity starts at once and is not immune.\n\n**Would be correct if** the question asked about **neurotoxic paralysis** shortly after a cobra bite."}'),
  ('PAT-0044', 'Pathology', 'Immunopathology', 'Type IV hypersensitivity', 'easy', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A health worker has 15 mm of induration at a tuberculin (PPD) test site 48 hours after injection. Which cells mediate this reaction?', '["IgE-coated mast cells", "Sensitised CD4 Th1 cells that release interferon-gamma and recruit macrophages", "Antibodies with complement", "Neutrophils responding to immune complexes", "Eosinophils activated by IL-5"]', 1, 1, 'The **tuberculin reaction** is **delayed-type hypersensitivity (type IV)**. Previously sensitised **CD4 Th1 cells** recognise the antigen presented by APCs, release **IFN-γ** and **TNF**, and recruit and activate **macrophages**. The reaction peaks at **48–72 hours**: firm **induration** from cells and fibrin, not just fluid.

## Type IV
| Variant | Example |
|---|---|
| **CD4 Th1** (DTH) | **Mantoux**, **granulomas** (TB, sarcoid) |
| **CD4 Th17** | Psoriasis, some autoimmunity |
| **CD8 cytotoxic** | **Contact dermatitis** (nickel, poison ivy), **viral hepatitis** injury, **type 1 diabetes**, transplant rejection |

Reading Mantoux: measure **induration** (not redness). False negatives: HIV, steroids, sarcoidosis, miliary TB, measles.

> Delayed (48–72 h), induration, T cells + macrophages = type IV.', '{"0": "Mast cells cause immediate wheals within minutes.\n\n**Would be correct if** the reading were a **skin-prick test** for allergy at 15 minutes.", "2": "Antibody and complement are types II and III.\n\n**Would be correct if** the question asked about tissue damage in **Goodpasture syndrome**.", "3": "Neutrophils with immune complexes give the **Arthus** reaction at 4–8 h.\n\n**Would be correct if** a **booster vaccine** caused local necrosis within hours.", "4": "Eosinophils are recruited in allergic late-phase and parasitic reactions.\n\n**Would be correct if** the question asked about **asthma** or helminth infection."}'),
  ('PAT-0045', 'Pathology', 'Immunopathology', 'Transplant rejection', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'Minutes after the vascular clamps are removed during a kidney transplant, the graft turns blue and mottled. What caused this?', '["Recipient CD8 T cells attacking tubules (acute cellular rejection)", "Chronic vascular intimal fibrosis", "Preformed recipient antibodies against donor antigens (hyperacute rejection)", "Donor T cells attacking recipient tissues", "Ciclosporin toxicity"]', 2, 2, '**Hyperacute rejection** occurs **within minutes** because the recipient already has **antibodies** against donor antigens (**ABO** or HLA; from previous transfusion, pregnancy or transplant). They bind the graft endothelium, activate **complement**, and cause **thrombosis** and **ischaemic necrosis**. It is a **type II** reaction. Prevented by **cross-matching**.

## Types of rejection
| Type | Timing | Mechanism | Pathology |
|---|---|---|---|
| **Hyperacute** | **Minutes** | **Preformed antibodies** | Thrombosis, fibrinoid necrosis |
| **Acute cellular** | **Weeks to months** | **CD8 T cells** (and CD4) | Lymphocytes in interstitium, **tubulitis**, endotheliitis; reversible with drugs |
| **Acute antibody-mediated** | Weeks to months | New donor-specific antibodies | **C4d** in capillaries, vasculitis |
| **Chronic** | **Months to years** | T cells + antibodies | **Intimal fibrosis** (vessel narrowing), interstitial fibrosis, atrophy |
| **GVHD** | Weeks | **Donor T cells vs host** | Skin, gut, liver |

> Minutes, preformed antibody → hyperacute (type II).', '{"0": "Acute cellular rejection takes weeks.\n\n**Would be correct if** creatinine rose **3 weeks** after transplant and biopsy showed **tubulitis**.", "1": "Chronic rejection takes months to years.\n\n**Would be correct if** graft function declined slowly over **years** with intimal thickening.", "3": "Donor T cells attacking the host is **GVHD**.\n\n**Would be correct if** a **bone marrow** recipient developed rash, diarrhoea and jaundice.", "4": "Ciclosporin toxicity occurs over days to weeks of treatment.\n\n**Would be correct if** creatinine rose with **high ciclosporin levels** and arteriolar hyalinosis on biopsy."}'),
  ('PAT-0046', 'Pathology', 'Immunopathology', 'Graft-versus-host disease', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'Four weeks after an allogeneic bone marrow transplant, a patient develops a rash on the palms, profuse diarrhoea and jaundice. What is the cause?', '["Host antibodies destroying the graft", "Reactivation of herpes simplex", "Iron overload from transfusions", "Donor T cells reacting against host antigens (graft-versus-host disease)", "Hyperacute rejection"]', 3, 3, '**GVHD** happens when **immunocompetent donor T cells** are given to a host who cannot reject them (immunosuppressed). Donor T cells see host HLA as foreign and attack, especially:

## Target organs (acute GVHD)
| Organ | Feature |
|---|---|
| **Skin** | Rash, often palms and soles, can blister |
| **Gut** | **Diarrhoea**, bleeding |
| **Liver** | **Jaundice** (bile duct damage) |

**Settings**: bone marrow / stem cell transplant (most common), liver transplant, **non-irradiated blood** given to immunodeficient patients. **Prevention**: irradiate blood products for at-risk patients; immunosuppression.

**Chronic GVHD** resembles **scleroderma** (skin fibrosis, dry eyes and mouth).

**Graft-versus-leukaemia** effect: donor T cells also kill residual leukaemia cells, a benefit.

> Skin + gut + liver after marrow transplant = GVHD (donor T cells).', '{"0": "Host attacking graft is **rejection**, which is uncommon after myeloablative marrow transplant.\n\n**Would be correct if** the patient had a **kidney transplant** failing over weeks.", "1": "HSV causes oral and genital ulcers, not this triad.\n\n**Would be correct if** the patient had painful **mouth ulcers** with vesicles after chemotherapy.", "2": "Iron overload develops over years of transfusion.\n\n**Would be correct if** a patient with **thalassaemia major** developed heart failure and diabetes.", "4": "Hyperacute rejection occurs in minutes, in solid organs.\n\n**Would be correct if** a **kidney graft** turned blue as soon as clamps were released."}'),
  ('PAT-0047', 'Pathology', 'Immunopathology', 'Systemic lupus erythematosus', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A young woman has a malar rash, arthritis, mouth ulcers and proteinuria. Which antibody is most specific for systemic lupus erythematosus?', '["Antinuclear antibody (ANA)", "Anti-double-stranded DNA (and anti-Smith)", "Anti-histone", "Anti-centromere", "Rheumatoid factor"]', 1, 1, '**ANA** is very **sensitive** for SLE (> 95%) and is the best **screening** test, but it is not specific. **Anti-dsDNA** and **anti-Smith (Sm)** are the most **specific**. Anti-dsDNA levels track **disease activity** and **lupus nephritis**. Tissue damage is mainly **type III** (immune complexes) plus some **type II** (cytopenias).

## Autoantibodies
| Antibody | Disease |
|---|---|
| **ANA** | SLE screen (sensitive) |
| **Anti-dsDNA, anti-Sm** | **SLE** (specific) |
| **Anti-histone** | **Drug-induced lupus** (hydralazine, procainamide, isoniazid) |
| **Anti-Ro (SS-A), anti-La (SS-B)** | **Sjögren**; neonatal lupus (heart block) |
| **Anti-Scl-70 (topoisomerase I)** | **Diffuse systemic sclerosis** |
| **Anti-centromere** | **Limited systemic sclerosis (CREST)** |
| **Anti-Jo-1** | Polymyositis, dermatomyositis |
| **Anti-U1 RNP** | Mixed connective tissue disease |
| **Anti-CCP** | **Rheumatoid arthritis** (specific) |
| **Antiphospholipid** | APS |

Lupus features: **Libman-Sacks endocarditis**, **diffuse proliferative GN** (most common and serious, "wire loops"), low C3/C4, hypersensitivity to sun.

> SLE: ANA sensitive; anti-dsDNA, anti-Sm specific.', '{"0": "ANA is sensitive but not specific; it is positive in many diseases and some healthy people.\n\n**Would be correct if** the question asked for the best **screening** test for SLE.", "2": "Anti-histone is typical of drug-induced lupus.\n\n**Would be correct if** the patient developed lupus features while taking **hydralazine** or procainamide.", "3": "Anti-centromere is the marker of limited systemic sclerosis.\n\n**Would be correct if** the patient had **CREST** (calcinosis, Raynaud, oesophageal dysmotility, sclerodactyly, telangiectasia).", "4": "Rheumatoid factor (IgM against IgG Fc) is typical of rheumatoid arthritis, not specific for lupus.\n\n**Would be correct if** the patient had **symmetrical erosive arthritis** of the small hand joints."}'),
  ('PAT-0048', 'Pathology', 'Immunopathology', 'Sjögren syndrome', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A 50-year-old woman complains of dry eyes and a gritty sensation, a dry mouth and bilateral parotid swelling. Lip biopsy shows dense lymphocytic infiltrates around minor salivary glands. Which complication is she at increased risk of?', '["Hepatocellular carcinoma", "Squamous cell carcinoma of the oesophagus", "Glioblastoma", "B cell (MALT-type marginal zone) lymphoma", "Medullary thyroid carcinoma"]', 3, 3, '**Sjögren syndrome** is autoimmune destruction of **lacrimal and salivary glands** by **CD4 T cells and B cells**: **dry eyes** (keratoconjunctivitis sicca), **dry mouth** (xerostomia), dental caries, parotid swelling. Antibodies: **anti-Ro (SS-A), anti-La (SS-B)**, ANA, rheumatoid factor. **Primary** or **secondary** (with rheumatoid arthritis, SLE).

Chronic B cell stimulation raises the risk of **B cell non-Hodgkin lymphoma** about **40-fold**, typically **marginal zone (MALT) lymphoma** of the parotid. Warning signs: persistent unilateral parotid enlargement, low C4, cryoglobulins.

## Tests
| Test | Finding |
|---|---|
| **Schirmer test** | Low tear production |
| **Lip biopsy** | Focal lymphocytic sialadenitis |
| Anti-Ro/La | Positive; anti-Ro in pregnancy → **congenital heart block** in baby |

> Sjögren: dry eyes + dry mouth + anti-Ro/La; risk of B cell lymphoma.', '{"0": "HCC risk comes from cirrhosis, hepatitis B/C.\n\n**Would be correct if** the patient had **chronic hepatitis B** or cirrhosis.", "1": "Oesophageal SCC is linked to smoking, alcohol and achalasia.\n\n**Would be correct if** the patient had **achalasia** or Plummer-Vinson syndrome.", "2": "Glioblastoma is not linked to Sjögren.\n\n**Would be correct if** the question asked about the most common **malignant primary brain tumour** in adults.", "4": "Medullary thyroid cancer comes from C cells, linked to MEN 2.\n\n**Would be correct if** the patient had a **RET** mutation with phaeochromocytoma."}'),
  ('PAT-0049', 'Pathology', 'Immunopathology', 'Systemic sclerosis', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A woman has Raynaud phenomenon, tight shiny skin on the fingers, difficulty swallowing and small calcium deposits under the skin. Anti-centromere antibody is positive. What is the main mechanism of tissue damage?', '["Excess collagen deposition (fibrosis) driven by activated fibroblasts, with small-vessel damage", "Immune complex vasculitis of medium arteries", "Granulomatous inflammation", "Amyloid deposition in the skin", "Antibodies destroying the neuromuscular junction"]', 0, 0, '**Systemic sclerosis (scleroderma)**: **endothelial injury** and immune activation (CD4 T cells, cytokines such as **TGF-β**) activate **fibroblasts**, which lay down **excess collagen**. Small arteries narrow (**Raynaud**), and organs become fibrotic.

## Forms
| | Limited (CREST) | Diffuse |
|---|---|---|
| Skin | Fingers, forearms, face | Widespread, trunk |
| Course | Slow | Rapid organ involvement |
| Antibody | **Anti-centromere** | **Anti-Scl-70 (topoisomerase I)**, anti-RNA polymerase III |
| Key risk | **Pulmonary hypertension** | **Interstitial lung fibrosis**, **renal crisis** |

**CREST**: **C**alcinosis, **R**aynaud, **o**esophageal dysmotility (lower 2/3 smooth muscle → reflux, dysphagia), **S**clerodactyly, **T**elangiectasia.

**Scleroderma renal crisis**: sudden malignant hypertension; treat with **ACE inhibitors**.

> Scleroderma: fibroblasts + collagen; CREST = anti-centromere.', '{"1": "Immune complex vasculitis of medium arteries is **polyarteritis nodosa**.\n\n**Would be correct if** the patient had **hepatitis B**, renal and mesenteric aneurysms and mononeuritis multiplex.", "2": "Granulomas are not the lesion of scleroderma.\n\n**Would be correct if** the patient had **sarcoidosis** with skin plaques and hilar nodes.", "3": "Amyloid does not cause this syndrome.\n\n**Would be correct if** the patient had **waxy skin papules** and periorbital purpura from AL amyloidosis.", "4": "Antibodies to the neuromuscular junction cause **myasthenia gravis**.\n\n**Would be correct if** the patient had **fatigable ptosis** and diplopia."}'),
  ('PAT-0050', 'Pathology', 'Immunopathology', 'Primary immunodeficiency', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A 9-month-old boy has recurrent bacterial pneumonias and otitis media since age 6 months. Serum immunoglobulins of all classes are very low, and no B cells are found in blood. Lymph nodes lack germinal centres. What is the defect?', '["22q11 deletion with thymic aplasia", "BTK (Bruton tyrosine kinase) mutation blocking B cell maturation (X-linked agammaglobulinaemia)", "Adenosine deaminase deficiency", "CD40 ligand deficiency", "Isolated IgA deficiency"]', 1, 1, '**X-linked (Bruton) agammaglobulinaemia**: mutation of **BTK** stops **pre-B cells** maturing to B cells. No B cells → no plasma cells → **all immunoglobulins very low**. Boys are well for the first **6 months** (maternal IgG), then get recurrent **pyogenic bacterial** infections (*Strep pneumoniae*, *H. influenzae*), **enteroviral** infections and *Giardia*. **Avoid live vaccines** (polio). T cells are normal.

## Primary immunodeficiencies
| Disease | Defect | Clue |
|---|---|---|
| **Bruton XLA** | **BTK** | No B cells, all Ig ↓, boys |
| **DiGeorge** | **22q11** deletion | No thymus, **hypocalcaemia**, heart defects, T cells ↓ |
| **SCID** | **IL-2Rγ** (X-linked), **ADA** | No T or B function, thrush, failure to thrive |
| **Hyper-IgM** | **CD40L** | High IgM, low IgG/A/E; Pneumocystis |
| **Wiskott-Aldrich** | **WAS** gene | **Eczema, thrombocytopenia (small platelets), infections** |
| **IgA deficiency** | Unknown | Most common; mucosal infections, **anaphylaxis with transfusion** |
| **CVID** | Various | Adults, low Ig, B cells present |

> No B cells + all Ig low + boy after 6 months = Bruton (BTK).', '{"0": "DiGeorge mainly affects **T cells** and calcium.\n\n**Would be correct if** the baby had **tetany**, a heart defect, abnormal face and no thymic shadow.", "2": "ADA deficiency causes **SCID**, with absent T and B cell function.\n\n**Would be correct if** the infant had severe **viral and fungal** infections, thrush and no thymus.", "3": "CD40L deficiency gives **high IgM**, and B cells are present.\n\n**Would be correct if** IgM were **raised** with low IgG and the child had *Pneumocystis* pneumonia.", "4": "IgA deficiency lowers only IgA, and B cells are normal.\n\n**Would be correct if** the patient had **only low IgA** and an anaphylactic reaction to blood."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0051', 'Pathology', 'Immunopathology', 'HIV pathogenesis', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'Which viral protein of HIV binds CD4 on T helper cells, and which co-receptor is used by the strains that start most infections?', '["gp120; CCR5", "gp41; CD8", "p24; CXCR4 only", "Reverse transcriptase; MHC class I", "Integrase; CD28"]', 0, 0, 'HIV enters cells by **gp120** binding **CD4**, then a **co-receptor**: **CCR5** (on macrophages and memory T cells, **"R5" strains** that start most infections) or **CXCR4** (on T cells, **"X4" strains** that appear later and speed decline). **gp41** then fuses the membranes.

People **homozygous for CCR5 Δ32** are highly resistant to infection. **Maraviroc** blocks CCR5.

```flow
gp120 + CD4 → change shape → binds CCR5 or CXCR4 → gp41 fusion
→ reverse transcriptase makes DNA → integrase inserts into host genome
→ provirus → protease cuts viral proteins → new virions
→ CD4 T cell death → immunodeficiency (AIDS when CD4 < 200/µL)
```

## HIV proteins
| Protein | Role | Test / drug |
|---|---|---|
| **gp120** | Attachment to CD4 | |
| **gp41** | Fusion | **Enfuvirtide** |
| **p24** | Capsid | **Antigen test** (4th-gen with antibody) |
| **Reverse transcriptase** | RNA → DNA | NRTIs, NNRTIs |
| **Integrase** | Inserts DNA | Dolutegravir |
| **Protease** | Matures virions | Protease inhibitors |

> gp120 + CD4 + CCR5 (early) or CXCR4 (late).', '{"1": "gp41 is for fusion, and CD8 is not the receptor.\n\n**Would be correct if** the question asked which protein mediates **membrane fusion** (blocked by enfuvirtide).", "2": "p24 is the capsid antigen; CXCR4 strains appear later.\n\n**Would be correct if** the question asked which antigen is detected in **early infection** by 4th-generation tests.", "3": "Reverse transcriptase copies RNA to DNA inside the cell.\n\n**Would be correct if** the question asked which enzyme is blocked by **tenofovir** and zidovudine.", "4": "Integrase inserts viral DNA into the host genome; CD28 is a T cell co-stimulatory molecule.\n\n**Would be correct if** the question asked which enzyme **dolutegravir** blocks."}'),
  ('PAT-0052', 'Pathology', 'Immunopathology', 'Antibodies against receptors', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A woman has fatigable ptosis and double vision that worsen through the day. Which mechanism causes her weakness?', '["Antibodies against presynaptic calcium channels", "T cells attacking myelin in the CNS", "Immune complexes in muscle vessels", "IgG antibodies block and destroy acetylcholine receptors at the neuromuscular junction (type II)", "Antibodies that stimulate the receptor"]', 3, 3, '**Myasthenia gravis**: **IgG against nicotinic acetylcholine receptors** at the motor end plate. Antibodies **block** the receptor, cross-link it for **internalisation**, and fix **complement** that damages the postsynaptic membrane. Fewer receptors → weakness that **worsens with use** (fatigability), affecting **eye muscles** first. A **type II** reaction. Linked to **thymoma** and **thymic hyperplasia**.

## Antibodies against receptors (type II)
| Disease | Target | Effect |
|---|---|---|
| **Myasthenia gravis** | **ACh receptor** | **Blocks** → weakness |
| **Graves disease** | **TSH receptor** | **Stimulates** → hyperthyroidism |
| **Lambert-Eaton** | **Presynaptic voltage-gated Ca2+ channel** | Less ACh released; improves with use; **small cell lung cancer** |
| **Pernicious anaemia** | **Intrinsic factor**, parietal cells | B12 deficiency |
| Insulin-resistant diabetes | Insulin receptor | Blocks |

> Myasthenia: anti-AChR, fatigable weakness, thymoma.', '{"0": "Anti-calcium channel antibodies cause **Lambert-Eaton syndrome**, where strength improves with repeated effort.\n\n**Would be correct if** a smoker with **small cell lung cancer** had proximal weakness that improved on repeated testing.", "1": "T cells attacking CNS myelin cause **multiple sclerosis**.\n\n**Would be correct if** the patient had **optic neuritis** and plaques on MRI.", "2": "Immune complex vasculitis does not cause fatigable ptosis.\n\n**Would be correct if** the question asked about muscle pain from **polyarteritis nodosa**.", "4": "Stimulating receptor antibodies occur in **Graves disease**.\n\n**Would be correct if** the patient had **hyperthyroidism**, exophthalmos and pretibial myxoedema."}'),
  ('PAT-0053', 'Pathology', 'Immunopathology', 'Complement deficiencies', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A 19-year-old has had two episodes of meningococcal meningitis. Which deficiency is most likely?', '["C1 esterase inhibitor deficiency", "C3 deficiency", "Decay-accelerating factor (CD55) deficiency", "IgE deficiency", "Deficiency of terminal complement components C5 to C9 (membrane attack complex)"]', 0, 4, 'The **membrane attack complex (C5b–C9)** punches holes in thin-walled gram-negative bacteria. Without it, people are prone to **recurrent *Neisseria*** infections (*N. meningitidis*, *N. gonorrhoeae*). The drug **eculizumab** (blocks C5) causes the same risk, so patients are vaccinated.

## Complement deficiencies
| Deficiency | Effect |
|---|---|
| **C1q, C2, C4** (early classical) | **SLE-like** disease (poor clearance of immune complexes) |
| **C3** | Severe **pyogenic** infections, immune complex disease |
| **C5–C9 (MAC)** | Recurrent **Neisseria** |
| **C1 esterase inhibitor** | **Hereditary angioedema** (bradykinin): face, larynx, gut swelling; no urticaria; **ACE inhibitors contraindicated** |
| **DAF (CD55)/CD59** (PIGA mutation) | **Paroxysmal nocturnal haemoglobinuria** |

> Recurrent Neisseria = MAC (C5–C9) deficiency.', '{"0": "C1 inhibitor deficiency causes **hereditary angioedema**, not infections.\n\n**Would be correct if** the patient had recurrent **facial and laryngeal swelling** without itch.", "1": "C3 deficiency causes severe infection with many pyogenic bacteria from childhood, not just Neisseria.\n\n**Would be correct if** the child had recurrent **pneumococcal** and staphylococcal infections plus glomerulonephritis.", "2": "DAF/CD59 deficiency causes complement-mediated haemolysis.\n\n**Would be correct if** the patient had **dark morning urine**, pancytopenia and venous thrombosis (PNH).", "3": "IgE deficiency is not linked to meningococcal disease.\n\n**Would be correct if** the question asked which antibody is **raised** in helminth infection and allergy."}'),
  ('PAT-0054', 'Pathology', 'Immunopathology', 'DiGeorge syndrome', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A newborn has seizures from low calcium, a conotruncal heart defect (truncus arteriosus) and a cleft palate. Chest X-ray shows no thymic shadow. Which embryological structures failed to develop?', '["First pharyngeal arch", "Third and fourth pharyngeal pouches", "Second pharyngeal pouch", "Neural tube", "Mesonephric duct"]', 1, 1, '**DiGeorge syndrome** (**22q11.2 deletion**): the **3rd and 4th pharyngeal pouches** fail to develop. The **3rd pouch** forms the **thymus** and **inferior parathyroids**; the **4th** forms the **superior parathyroids**. Neural crest problems give heart and facial defects.

## CATCH-22
| Letter | Feature |
|---|---|
| **C** | **Cardiac** defects (truncus arteriosus, tetralogy of Fallot, interrupted aortic arch) |
| **A** | **Abnormal face** (low-set ears, small jaw) |
| **T** | **Thymic aplasia** → **T cell deficiency** (viral, fungal infections) |
| **C** | **Cleft palate** |
| **H** | **Hypocalcaemia** (no parathyroids) → tetany, seizures |
| **22** | Chromosome **22q11** deletion |

B cells are present, but antibody responses can be weak without T cell help. Irradiate any blood given (GVHD risk).

> No thymus + low calcium + heart defect = DiGeorge (3rd/4th pouches).', '{"0": "The first arch forms the jaw and malleus/incus.\n\n**Would be correct if** the baby had **Treacher Collins** or Pierre Robin features (small jaw) with normal calcium.", "2": "The second pouch forms the **palatine tonsil**.\n\n**Would be correct if** the question asked about the embryological origin of the **tonsillar fossa**.", "3": "Neural tube defects cause spina bifida and anencephaly.\n\n**Would be correct if** the baby had a **myelomeningocele** with raised maternal AFP.", "4": "The mesonephric duct forms male genital ducts.\n\n**Would be correct if** the question asked about the origin of the **vas deferens** and epididymis."}'),
  ('PAT-0055', 'Pathology', 'Immunopathology', 'Severe combined immunodeficiency', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'An infant has persistent oral thrush, chronic diarrhoea, failure to thrive and Pneumocystis pneumonia. Lymphocyte count is very low and there is no thymic shadow. A purine salvage enzyme is deficient. Why are lymphocytes killed?', '["Lymphocytes cannot express MHC class II", "The BTK enzyme is missing so B cells cannot mature", "The infant lacks NADPH oxidase", "Antibodies destroy lymphocytes", "Adenosine deaminase deficiency lets deoxyadenosine and dATP build up, which is toxic to lymphocytes"]', 0, 4, '**SCID** = absent **T cell** and (functional) **B cell** immunity. The **most common** form is **X-linked**, from a mutation of the **common γ chain (IL-2Rγ)** shared by IL-2, 4, 7, 9, 15, 21 receptors. The second is autosomal recessive **adenosine deaminase (ADA) deficiency**: **dATP** builds up and blocks **ribonucleotide reductase**, so dividing lymphocytes cannot make DNA and die.

## SCID
| Feature | |
|---|---|
| Infections | **Viral, fungal, bacterial, opportunistic** (Candida, Pneumocystis), from early infancy |
| Signs | Failure to thrive, chronic diarrhoea, **no thymic shadow** |
| Danger | **Live vaccines** (BCG, rotavirus), **non-irradiated blood** (GVHD) |
| Treatment | **Bone marrow transplant**; ADA: enzyme replacement, gene therapy |

Screening: **TREC** (T cell receptor excision circles) low in newborn blood spots.

> SCID: no T or B function; ADA deficiency → toxic dATP.', '{"0": "Lack of MHC II is **bare lymphocyte syndrome** type II, not a purine enzyme defect.\n\n**Would be correct if** the question asked about a SCID-like illness with **absent CD4 T cells** and normal purine enzymes.", "1": "BTK deficiency affects only B cells.\n\n**Would be correct if** the boy had only **bacterial** infections after 6 months with absent B cells.", "2": "NADPH oxidase deficiency is CGD, affecting phagocytes.\n\n**Would be correct if** the child had **catalase-positive** infections and an abnormal DHR test.", "3": "Antibodies do not destroy lymphocytes in SCID.\n\n**Would be correct if** the question asked about lymphopenia in **SLE**, where anti-lymphocyte antibodies occur."}'),
  ('PAT-0056', 'Pathology', 'Immunopathology', 'Wiskott-Aldrich syndrome', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A boy has eczema, bloody diarrhoea, recurrent ear infections and a low platelet count with small platelets. What is the most likely diagnosis?', '["Immune thrombocytopenic purpura", "Bernard-Soulier syndrome", "Chédiak-Higashi syndrome", "Hyper-IgE (Job) syndrome", "Wiskott-Aldrich syndrome"]', 0, 4, '**Wiskott-Aldrich syndrome** (X-linked, **WAS** gene, which controls the **actin cytoskeleton** in blood cells). Triad: **W**ATER: **W**iskott-Aldrich, **A**topic dermatitis (eczema), **T**hrombocytopenia (**small platelets**), **E**levated IgA and IgE, **R**ecurrent infections (low IgM, poor response to polysaccharide antigens).

Risk of **autoimmunity** and **lymphoma**. Cured by **stem cell transplant**.

## Thrombocytopenia with platelet size
| Platelets | Condition |
|---|---|
| **Small** | **Wiskott-Aldrich** |
| **Large (giant)** | **Bernard-Soulier**, May-Hegglin, ITP (young platelets) |
| Normal | Glanzmann (normal count, aggregation defect) |

> Eczema + low small platelets + infections in a boy = Wiskott-Aldrich.', '{"0": "ITP has **large** young platelets and no eczema or immune deficiency.\n\n**Would be correct if** a child had isolated **petechiae** after a viral illness.", "1": "Bernard-Soulier has **giant** platelets and no immune deficiency.\n\n**Would be correct if** platelets were **large** and did not agglutinate with ristocetin.", "2": "Chédiak-Higashi gives albinism, neuropathy and giant granules.\n\n**Would be correct if** the child had **silvery hair** and giant granules in neutrophils.", "3": "Job syndrome gives eczema and very high IgE, but platelets are normal.\n\n**Would be correct if** the child had **cold staph abscesses**, retained baby teeth and coarse facies."}'),
  ('PAT-0057', 'Pathology', 'Immunopathology', 'Selective IgA deficiency', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A patient with recurrent sinus infections and coeliac disease has a severe anaphylactic reaction during his first blood transfusion. What underlying immune problem explains this?', '["Selective IgA deficiency with anti-IgA antibodies reacting to IgA in donor blood", "ABO incompatibility", "Bacterial contamination of the blood", "Transfusion-related acute lung injury", "Hyperacute rejection"]', 0, 0, '**Selective IgA deficiency** is the **most common** primary immunodeficiency (~1 in 500). Many people are well; others have **sinopulmonary** and **gastrointestinal** infections (*Giardia*), **autoimmune** disease and **coeliac disease**. Some make **IgG or IgE against IgA**, so transfused plasma (which contains IgA) can trigger **anaphylaxis**. Give **washed** red cells or blood from IgA-deficient donors.

**Note**: in coeliac testing, **IgA anti-tTG** can be falsely negative; use IgG-based tests.

## Transfusion reactions
| Reaction | Timing | Clue |
|---|---|---|
| **Anaphylaxis** | Minutes | **IgA deficiency** |
| **Acute haemolytic** | Minutes | **ABO** mismatch, fever, back pain, haemoglobinuria |
| **Febrile non-haemolytic** | Hours | Cytokines from donor white cells |
| **TRALI** | Within 6 h | Donor anti-HLA/neutrophil antibodies → lung oedema |
| **Delayed haemolytic** | Days | Anamnestic (minor antigens, e.g. Kidd) |

> IgA deficiency + transfusion anaphylaxis.', '{"1": "ABO mismatch causes acute **haemolysis** (fever, back pain, red urine), not isolated anaphylaxis.\n\n**Would be correct if** the patient developed **haemoglobinuria** and DIC after receiving the wrong group.", "2": "Contaminated blood causes fever and septic shock.\n\n**Would be correct if** the patient had **high fever and rigors** from platelets stored at room temperature.", "3": "TRALI causes acute lung oedema, not this background.\n\n**Would be correct if** the patient developed **hypoxia and bilateral infiltrates** within 6 hours.", "4": "Hyperacute rejection applies to organ grafts.\n\n**Would be correct if** a **kidney** graft failed in minutes from preformed antibodies."}'),
  ('PAT-0058', 'Pathology', 'Immunopathology', 'Opportunistic infections in HIV', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A man with HIV has a CD4 count of 40 cells/µL, fever, weight loss and blurred vision with haemorrhagic retinitis. Which infection is most likely?', '["Pneumocystis jirovecii pneumonia", "Oral candidiasis", "Cytomegalovirus retinitis", "Toxoplasma encephalitis", "Herpes zoster"]', 2, 2, '**CMV retinitis** occurs when CD4 falls **below 50/µL**: fluffy white patches with haemorrhage ("**pizza pie**" or "cottage cheese and ketchup"). Untreated, it causes blindness. Treat with **ganciclovir**.

## Infections by CD4 count
| CD4 (/µL) | Infection |
|---|---|
| **< 500** | **Oral thrush**, TB, zoster, Kaposi sarcoma, lymphoma |
| **< 200** | ***Pneumocystis* pneumonia** (start co-trimoxazole prophylaxis), HIV dementia |
| **< 100** | **Toxoplasma** (ring-enhancing brain lesions), **cryptococcal meningitis**, histoplasmosis |
| **< 50** | **CMV retinitis**, **MAC** (Mycobacterium avium complex), primary CNS lymphoma, PML (JC virus) |

> CD4 < 50: CMV retinitis, MAC.', '{"0": "PCP occurs below 200 with cough and hypoxia, not retinitis.\n\n**Would be correct if** the patient had **dry cough, breathlessness**, desaturation on exercise and bilateral ground-glass shadows.", "1": "Oral thrush appears early and does not cause visual loss.\n\n**Would be correct if** the patient had **white plaques** in the mouth with CD4 around 300.", "3": "Toxoplasma causes brain abscesses, not retinitis in AIDS typically.\n\n**Would be correct if** the patient had **seizures** and multiple **ring-enhancing** lesions on CT.", "4": "Zoster causes a painful dermatomal rash.\n\n**Would be correct if** the patient had a **band-like vesicular rash** on one side of the chest."}'),
  ('PAT-0059', 'Pathology', 'Immunopathology', 'Self-tolerance', 'hard', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A child has chronic mucocutaneous candidiasis, hypoparathyroidism and adrenal failure. A mutation in the AIRE gene is found. Why does this cause autoimmunity?', '["Thymic medullary cells fail to show tissue-specific self-antigens, so self-reactive T cells are not deleted", "Regulatory T cells lack FOXP3", "B cells cannot switch class", "Complement cannot clear apoptotic cells", "Fas ligand is absent on lymphocytes"]', 0, 0, '**Central tolerance**: in the thymus, **AIRE** (autoimmune regulator) lets **medullary epithelial cells** express proteins from other tissues (insulin, parathyroid, adrenal proteins). T cells that bind these strongly are **deleted** (negative selection). Without AIRE, self-reactive T cells escape → **APS-1 (APECED)**: **chronic mucocutaneous candidiasis**, **hypoparathyroidism**, **Addison disease**.

## Tolerance and its failures
| Mechanism | Gene | Disease if lost |
|---|---|---|
| **Thymic negative selection** | **AIRE** | **APS-1** |
| **Regulatory T cells** | **FOXP3** | **IPEX** (diarrhoea, eczema, diabetes in infant boys) |
| **Activation-induced death** | **FAS / FASL** | **ALPS** (big nodes, spleen, autoimmune cytopenias) |
| Anergy (no co-stimulation) | **CTLA-4** | CTLA-4 haploinsufficiency; anti-CTLA-4 drugs cause autoimmunity |

> AIRE: thymic deletion fails → candidiasis + hypoparathyroidism + Addison.', '{"1": "FOXP3 loss causes **IPEX**, with enteropathy and eczema.\n\n**Would be correct if** an infant boy had **severe diarrhoea, eczema and type 1 diabetes**.", "2": "Class-switch defects cause **hyper-IgM**, with infections.\n\n**Would be correct if** the child had **high IgM**, low IgG and *Pneumocystis* pneumonia.", "3": "Poor clearance of apoptotic cells (C1q, C4 loss) gives **SLE-like** disease.\n\n**Would be correct if** a child had **lupus** features and absent C1q.", "4": "Fas pathway loss causes **ALPS**.\n\n**Would be correct if** the child had **large lymph nodes**, splenomegaly and autoimmune haemolysis with double-negative T cells."}'),
  ('PAT-0060', 'Pathology', 'Immunopathology', 'Hereditary angioedema', 'moderate', 'BRS Pathology Ch. 5; Robbins Basic Pathology (diseases of the immune system)', 'A woman has recurrent painless swelling of the lips and episodes of severe abdominal pain, with no urticaria or itch. C4 is low between attacks. Which mediator causes the swelling?', '["Histamine from mast cells", "Leukotriene D4", "Bradykinin, because C1 esterase inhibitor is deficient", "Interleukin-5", "Serotonin"]', 2, 2, '**Hereditary angioedema** (autosomal dominant) is **C1 esterase inhibitor** deficiency. C1-INH normally restrains **C1**, **kallikrein** and **factor XIIa**. Without it, kallikrein makes excess **bradykinin** → vessel leak → **swelling** of face, lips, **larynx** (can be fatal) and **gut** (abdominal pain). Because C1 is uncontrolled, it consumes **C4**, so **C4 is low**.

**No urticaria or itch** (not histamine), so antihistamines, steroids and adrenaline work poorly. Treat with **C1-INH concentrate**, **icatibant** (bradykinin B2 receptor blocker), or ecallantide (kallikrein inhibitor). **ACE inhibitors are contraindicated** (ACE breaks down bradykinin).

> No itch, low C4, swelling → hereditary angioedema → bradykinin.', '{"0": "Histamine swelling comes with **urticaria and itch** and responds to antihistamines.\n\n**Would be correct if** the patient had **hives** after eating shellfish.", "1": "LTD4 causes bronchospasm in asthma.\n\n**Would be correct if** the question asked about **aspirin-induced asthma**.", "3": "IL-5 recruits eosinophils.\n\n**Would be correct if** the question asked about **eosinophilia** in asthma or helminths.", "4": "Serotonin causes flushing and diarrhoea in carcinoid.\n\n**Would be correct if** the patient had **carcinoid syndrome** with liver metastases."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0041' AND 'PAT-0060';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 60) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 60);
