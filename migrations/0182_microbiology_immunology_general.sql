-- PGET Paper I and FCPS Part 1: Microbiology, Immunology, 20 questions (MIC-0161 to MIC-0180).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0161', 'Microbiology', 'Immunology', 'Immunodeficiency', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 9-month-old boy has had recurrent pneumonia, otitis media and sinusitis since 6 months of age. Serum IgG, IgA and IgM are all very low and B cells are absent from peripheral blood, while T cells are normal. Which defect explains this?', '["Defective CD40 ligand on T cells", "Bruton tyrosine kinase mutation blocking B-cell maturation", "Adenosine deaminase deficiency", "Failure of the thymus and parathyroids to develop", "Defective NADPH oxidase in phagocytes"]', 1, 1, 'This is **X-linked agammaglobulinaemia (Bruton)**. A mutation in **BTK** stops B cells maturing beyond the pre-B stage, so **B cells and all immunoglobulins are absent**. Symptoms start at about **6 months**, when maternal IgG has waned.

## Features
- Recurrent **encapsulated bacterial** infections (pneumococcus, Haemophilus), **Giardia**, enteroviral infections
- **Absent tonsils and lymph nodes**
- **Avoid live vaccines** (especially OPV)
- Treatment: **regular IVIG** and prompt antibiotics

## Antibody deficiencies compared
| Disorder | Findings |
|---|---|
| **XLA (Bruton)** | **No B cells**, all Ig low, male infants |
| **CVID** | B cells present, Ig low, **later onset**, autoimmunity, lymphoma risk |
| **Selective IgA deficiency** | Commonest; sinopulmonary, GI infections, **anaphylaxis to blood products** |
| **Hyper-IgM (CD40L)** | **High IgM**, low IgG/IgA; Pneumocystis |

> Male infant, no B cells, all immunoglobulins low = X-linked agammaglobulinaemia.', '{"0": "A CD40 ligand defect gives hyper-IgM syndrome: B cells are present and IgM is high.\n\n**Would be correct if** IgM were **raised** with low IgG and IgA, with Pneumocystis pneumonia.", "2": "Adenosine deaminase deficiency causes severe combined immunodeficiency with absent T cells too.\n\n**Would be correct if** the infant had **absent T cells**, thrush, chronic diarrhoea and failure to thrive.", "3": "Thymic and parathyroid failure describes DiGeorge syndrome: low calcium, cardiac defects, low T cells.\n\n**Would be correct if** the baby had **hypocalcaemic seizures**, a conotruncal heart defect and a small thymus.", "4": "Defective NADPH oxidase causes chronic granulomatous disease with catalase-positive infections.\n\n**Would be correct if** the boy had **recurrent abscesses** with Staph aureus, Serratia and Aspergillus, with a positive DHR test."}'),
  ('MIC-0162', 'Microbiology', 'Immunology', 'Immunodeficiency', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 2-year-old boy has had recurrent abscesses of the skin and liver, pneumonia and lymphadenitis caused by Staphylococcus aureus, Serratia and Aspergillus. A dihydrorhodamine flow cytometry test is abnormal. Which process is defective?', '["Chemotaxis of neutrophils to the site of infection", "Formation of the membrane attack complex", "Class switching of immunoglobulins", "Positive selection of thymocytes", "Production of reactive oxygen species by NADPH oxidase in phagocytes"]', 0, 4, 'This is **chronic granulomatous disease (CGD)**, caused by a defect in **NADPH oxidase**, most often X-linked (**CYBB**, gp91phox). Phagocytes engulf bacteria but cannot make the **respiratory burst** (superoxide, hydrogen peroxide), so **catalase-positive organisms** survive.

## Clues
| Point | Detail |
|---|---|
| Organisms | **Catalase positive**: **S. aureus**, **Serratia**, **Burkholderia cepacia**, **Nocardia**, **Aspergillus** |
| Lesions | Abscesses, **granulomas**, lymphadenitis, obstructive granulomas of gut/bladder |
| Tests | **DHR flow cytometry** (preferred), nitroblue tetrazolium (older) |
| Treatment | Prophylactic **co-trimoxazole + itraconazole**, **interferon gamma**; stem cell transplant |

## Phagocyte disorders
| Disorder | Defect | Clue |
|---|---|---|
| **CGD** | NADPH oxidase | Catalase-positive infections |
| **Chediak-Higashi** | LYST, lysosome fusion | **Albinism**, giant granules, neuropathy |
| **Leucocyte adhesion deficiency** | CD18 integrin | **Delayed cord separation**, no pus, high neutrophil count |
| Myeloperoxidase deficiency | MPO | Mostly mild; Candida |

> Catalase-positive abscesses + abnormal DHR = chronic granulomatous disease.', '{"0": "Defective chemotaxis describes leucocyte adhesion deficiency and some chemotactic defects, with absent pus formation.\n\n**Would be correct if** the child had **delayed umbilical cord separation**, no pus at infection sites and a very high neutrophil count.", "1": "Membrane attack complex failure (C5 to C9) causes recurrent Neisseria infections.\n\n**Would be correct if** the patient had **repeated meningococcal** meningitis.", "2": "Class switching defects cause hyper-IgM syndrome.\n\n**Would be correct if** immunoglobulins showed **high IgM with low IgG and IgA**.", "3": "Failure of thymocyte selection relates to T-cell development disorders, not phagocyte killing.\n\n**Would be correct if** the child had **absent T cells** and severe viral and fungal infection from birth."}'),
  ('MIC-0163', 'Microbiology', 'Immunology', 'Hypersensitivity', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A woman receives a second dose of an intravenous drug and within minutes has urticaria, wheeze, swelling of the lips and a blood pressure of 70/40 mmHg. What is the mechanism and the immediate treatment?', '["IgG and complement-mediated cell lysis; intravenous immunoglobulin", "Immune complex deposition; high-dose steroids", "IgE cross-linking on mast cells releasing histamine; intramuscular adrenaline", "T-cell mediated delayed reaction; oral antihistamine", "Direct complement activation only; intravenous calcium"]', 2, 2, '**Anaphylaxis** is a **type I (immediate) hypersensitivity** reaction: antigen cross-links **IgE bound to FcεRI** on **mast cells and basophils**, which degranulate, releasing **histamine, tryptase, leukotrienes and prostaglandins**. The result is vasodilatation, increased permeability, bronchospasm and shock.

**Immediate treatment: intramuscular adrenaline** (0.5 mg of 1:1000 in the anterolateral thigh), repeated every 5 minutes as needed, with oxygen, fluids and supine positioning. Antihistamines and steroids are **adjuncts only**.

## Hypersensitivity types
| Type | Mechanism | Examples |
|---|---|---|
| **I** | **IgE**, mast cells | Anaphylaxis, atopy, asthma |
| **II** | **IgG/IgM** against cell surface | Autoimmune haemolysis, Goodpasture, myasthenia, **rheumatic fever**, ITP |
| **III** | **Immune complexes** | SLE, post-streptococcal GN, serum sickness, Arthus |
| **IV** | **T cells** (delayed) | **Tuberculin test**, contact dermatitis, graft rejection |

> Anaphylaxis = type I: give IM adrenaline first.', '{"0": "IgG-mediated cell destruction is type II hypersensitivity and develops over hours to days.\n\n**Would be correct if** the patient had **acute haemolysis after a mismatched transfusion**.", "1": "Immune complex disease is type III and appears after days to weeks.\n\n**Would be correct if** she had **fever, rash, arthralgia and proteinuria 7 to 10 days** after a drug or antiserum (serum sickness).", "3": "T-cell mediated reactions take 24 to 72 hours and do not cause shock.\n\n**Would be correct if** she had a **contact rash** or a positive tuberculin reaction.", "4": "Non-immune (pseudoallergic) reactions do occur, but the classic mechanism after re-exposure is IgE; calcium is not the treatment.\n\n**Would be correct if** the question were about **direct mast-cell degranulation by vancomycin** infusion (''red man syndrome''), treated by slowing the infusion."}'),
  ('MIC-0164', 'Microbiology', 'Immunology', 'Vaccines', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A child with leukaemia on chemotherapy needs vaccination advice. Which vaccine is contraindicated while he is immunosuppressed?', '["Inactivated polio vaccine", "Hepatitis B vaccine", "Tetanus toxoid", "Measles-rubella (live attenuated)", "Pneumococcal conjugate vaccine"]', 3, 3, '**Live attenuated vaccines** can cause disseminated disease in immunosuppressed patients and are **contraindicated**. **Inactivated, subunit, toxoid and conjugate vaccines** are safe, though the immune response may be weaker.

## Vaccine types
| Type | Examples |
|---|---|
| **Live attenuated** | **MR/MMR, OPV, BCG, varicella, rotavirus, yellow fever, oral typhoid** |
| **Inactivated (killed)** | **IPV**, hepatitis A, rabies, influenza (injectable) |
| **Toxoid** | **Tetanus, diphtheria** |
| **Subunit / recombinant** | **Hepatitis B (HBsAg)**, acellular pertussis, HPV |
| **Conjugate** (polysaccharide + protein) | **Hib**, **pneumococcal PCV**, meningococcal, **typhoid conjugate** |

Conjugation makes polysaccharides **T-cell dependent**, so they work in **infants under 2** and produce memory.

Also avoid live vaccines in **pregnancy** and in severe primary immunodeficiency; household contacts can still be vaccinated (except OPV in some situations).

> Immunosuppressed: no live vaccines; inactivated and conjugate vaccines are safe.', '{"0": "IPV is killed and safe in immunosuppression; it also replaces OPV in these households.\n\n**Would be correct if** the question asked which polio vaccine is **contraindicated**: the oral live one.", "1": "Hepatitis B vaccine is a recombinant subunit vaccine and is safe.\n\n**Would be correct if** the question asked which vaccine is made from a **single recombinant surface protein**.", "2": "Tetanus toxoid is inactivated and safe.\n\n**Would be correct if** the question asked about a vaccine that works by **neutralising antibodies against a toxin**.", "4": "PCV is a conjugate vaccine and is actually recommended in immunosuppressed children.\n\n**Would be correct if** the question asked which vaccine protects an asplenic child against encapsulated organisms."}'),
  ('MIC-0165', 'Microbiology', 'Immunology', 'Transplantation', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A kidney transplant recipient passes little urine within minutes of the vascular clamps being released; the graft turns mottled and blue. Histology shows neutrophils in glomerular capillaries with fibrin thrombi. What is the mechanism?', '["Recipient T cells responding to donor MHC (acute cellular rejection)", "Chronic vascular fibrosis from repeated injury", "Donor T cells attacking recipient tissues", "Preformed recipient antibodies against donor antigens (hyperacute rejection)", "Calcineurin inhibitor toxicity"]', 3, 3, '**Hyperacute rejection** happens within **minutes to hours**. **Preformed antibodies** (from previous transfusions, pregnancies or transplants, or ABO incompatibility) bind donor endothelium, activate **complement**, and cause **thrombosis and ischaemic necrosis**. The graft must be removed. It is prevented by **ABO matching and crossmatching**.

## Types of rejection
| Type | Timing | Mechanism | Treatment |
|---|---|---|---|
| **Hyperacute** | Minutes to hours | **Preformed antibodies**, complement | Remove graft |
| **Acute cellular** | Days to months | **T cells**, tubulitis, mononuclear infiltrate | Steroids, anti-T-cell therapy |
| Acute antibody-mediated | Days to months | New donor-specific antibodies, C4d staining | Plasma exchange, IVIG |
| **Chronic** | Months to years | Fibrosis, vascular narrowing | Difficult; optimise immunosuppression |
| **Graft versus host** | Weeks | **Donor T cells** attack host | Steroids; seen after marrow transplant |

> Graft fails on the table with thrombosis = hyperacute rejection (preformed antibodies).', '{"0": "Acute cellular rejection takes days to months and shows a mononuclear infiltrate with tubulitis.\n\n**Would be correct if** creatinine rose **2 weeks** after transplant with lymphocytes infiltrating tubules.", "1": "Chronic rejection develops over months to years with fibrosis and vessel narrowing.\n\n**Would be correct if** graft function declined **slowly over years** with interstitial fibrosis.", "2": "Donor T cells attacking the host is graft-versus-host disease, typical after bone marrow transplant.\n\n**Would be correct if** a marrow recipient had **rash, diarrhoea and jaundice** weeks after transplant.", "4": "Calcineurin inhibitor toxicity causes a gradual rise in creatinine with arteriolar hyalinosis, not immediate thrombosis.\n\n**Would be correct if** creatinine rose with **high tacrolimus levels** months after transplant."}'),
  ('MIC-0166', 'Microbiology', 'Immunology', 'Antibodies', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A newborn has measurable IgG against tetanus and measles in the first weeks of life although he has had no vaccines. Which property of IgG explains this?', '["It is the main immunoglobulin in breast milk", "It is the first antibody made in a primary response", "It exists as a pentamer and fixes complement best", "It binds mast cells through FcεRI", "It is the only immunoglobulin transported across the placenta"]', 0, 4, '**IgG** is the only immunoglobulin that crosses the **placenta** (through **FcRn** receptors), giving the newborn **passive immunity** for about 3 to 6 months. This is also why infections start when maternal IgG wanes, and why antibody tests in infants under 18 months (as in HIV) can reflect maternal antibody.

## Immunoglobulin classes
| Class | Features |
|---|---|
| **IgG** | **Most abundant** in serum, **crosses placenta**, opsonises, fixes complement, secondary response |
| **IgM** | **Pentamer**, **first** in primary response, **best complement fixer**, too large to cross placenta (so **IgM in a newborn = intrauterine infection**) |
| **IgA** | **Dimer with secretory piece** in secretions and **breast milk (colostrum)**; mucosal defence |
| **IgE** | Binds **mast cells**, allergy and parasites |
| **IgD** | On naive B cells |

> IgG crosses the placenta; IgA dominates breast milk; IgM in the newborn means infection in utero.', '{"0": "Breast milk is rich in secretory IgA, not IgG.\n\n**Would be correct if** the question asked which immunoglobulin protects the infant **gut mucosa** through colostrum.", "1": "IgM is the first antibody of a primary response.\n\n**Would be correct if** the question asked which antibody indicates a **recent** infection.", "2": "IgM is the pentamer and best complement fixer.\n\n**Would be correct if** the question asked which immunoglobulin is most efficient at **activating complement**.", "3": "IgE binds mast cells and mediates allergy.\n\n**Would be correct if** the question asked which antibody is raised in **atopy and helminth infection**."}'),
  ('MIC-0167', 'Microbiology', 'Immunology', 'Complement', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 16-year-old has had two separate episodes of meningococcal meningitis. Total complement activity (CH50) is very low but C3 and C4 are normal. Which part of the system is most likely deficient?', '["C1 esterase inhibitor", "C3", "Mannose-binding lectin only", "Terminal components C5 to C9 of the membrane attack complex", "Decay accelerating factor (CD55)"]', 3, 3, 'Deficiency of the **terminal complement components (C5 to C9)** prevents formation of the **membrane attack complex**, which is essential for killing **Neisseria**. Patients have **recurrent meningococcal and gonococcal infections**. **CH50** (which tests the whole classical pathway through to lysis) is **very low**, while **C3 and C4** are normal.

Such patients need **meningococcal vaccination** (conjugate and group B).

## Complement deficiencies
| Deficiency | Problem |
|---|---|
| **C5 to C9** | **Recurrent Neisseria** infections |
| **C1, C2, C4** (early classical) | **SLE-like** disease, encapsulated bacteria |
| **C3** | Severe recurrent pyogenic infections, immune complex disease |
| **C1 esterase inhibitor** | **Hereditary angioedema** (no urticaria, no itch; do not use adrenaline alone) |
| **CD55 / CD59** (GPI anchor) | **Paroxysmal nocturnal haemoglobinuria** |
| Factor H / I | Atypical haemolytic uraemic syndrome |

## Functions of complement
**Opsonisation (C3b)**, **chemotaxis (C5a)**, **anaphylatoxins (C3a, C5a)**, **lysis (C5b-9)**, clearance of immune complexes.

> Recurrent Neisseria infection = terminal complement (MAC) deficiency.', '{"0": "C1 esterase inhibitor deficiency causes hereditary angioedema, not Neisseria infection.\n\n**Would be correct if** the patient had **recurrent painless facial and laryngeal swelling** without urticaria.", "1": "C3 deficiency gives severe infections with many organisms, and C3 would be low.\n\n**Would be correct if** **C3 were undetectable** with recurrent pneumococcal and other pyogenic infections.", "2": "Mannose-binding lectin deficiency causes mild infections in infancy and does not reduce CH50, which tests the classical pathway.\n\n**Would be correct if** an infant had **recurrent mild respiratory infections** with a normal CH50.", "4": "CD55 deficiency causes paroxysmal nocturnal haemoglobinuria with haemolysis and thrombosis.\n\n**Would be correct if** the patient had **dark morning urine**, anaemia and venous thrombosis."}'),
  ('MIC-0168', 'Microbiology', 'Immunology', 'Antigen presentation', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A virus-infected epithelial cell is killed by a cytotoxic T lymphocyte. Which combination correctly describes the recognition?', '["Viral peptide on MHC class II recognised by a CD8 T cell", "Viral peptide on MHC class I recognised by a CD4 T cell", "Free viral protein recognised directly by the T-cell receptor", "Viral peptide on MHC class I recognised by a CD8 T cell", "Viral peptide on CD1 recognised by a B cell"]', 3, 3, '**Cytotoxic (CD8) T cells** recognise **endogenous** peptides (8 to 10 amino acids) presented on **MHC class I**, which is on **all nucleated cells**. CD8 binds MHC class I. Killing uses **perforin and granzymes** and **Fas ligand**.

**CD4 helper T cells** recognise **exogenous** peptides on **MHC class II**, found only on **antigen-presenting cells** (dendritic cells, macrophages, B cells).

## MHC summary
| Feature | **MHC class I** | **MHC class II** |
|---|---|---|
| Genes | HLA-A, B, C | **HLA-DP, DQ, DR** |
| Chains | α + **β2 microglobulin** | α + β |
| Peptide source | **Cytosolic (proteasome, TAP)** | **Endosomal (invariant chain, HLA-DM)** |
| Recognised by | **CD8** | **CD4** |
| Cells | All nucleated | **APCs only** |

"**MHC I × CD8 = 8; MHC II × CD4 = 8**" (rule of eight).

Natural killer cells kill cells that have **lost MHC class I** (the "missing self" rule), which some viruses and tumours exploit.

> CD8 + MHC class I = killing infected cells.', '{"0": "CD8 binds MHC class I, not class II.\n\n**Would be correct if** the cell being recognised were an **antigen-presenting cell** and the T cell were **CD4**.", "1": "CD4 binds MHC class II.\n\n**Would be correct if** the peptide were displayed on **MHC class II** by a dendritic cell.", "2": "T-cell receptors recognise processed peptides bound to MHC, not free proteins; only B-cell receptors bind native antigen.\n\n**Would be correct if** the question asked how a **B cell** recognises antigen, or about a **superantigen**, which bypasses the groove.", "4": "CD1 presents lipid antigens to specialised T cells, not to B cells.\n\n**Would be correct if** the question asked how **mycobacterial lipids** are presented."}'),
  ('MIC-0169', 'Microbiology', 'Immunology', 'Autoimmunity', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 30-year-old woman has a malar rash, oral ulcers, joint pains, proteinuria and pancytopenia. Which antibody is most specific for her diagnosis?', '["Antinuclear antibody", "Rheumatoid factor", "Anti-double-stranded DNA", "Anti-mitochondrial antibody", "Anti-centromere antibody"]', 2, 2, 'This is **systemic lupus erythematosus (SLE)**. The **ANA** is the most **sensitive** screening test (positive in over 95%) but is not specific. **Anti-dsDNA** and **anti-Sm** are the most **specific**; anti-dsDNA titres also follow disease activity, especially **lupus nephritis**.

## Autoantibodies
| Antibody | Association |
|---|---|
| **ANA** | SLE (sensitive, not specific) |
| **Anti-dsDNA** | **SLE, nephritis**, activity |
| **Anti-Sm** | SLE (specific) |
| Anti-histone | **Drug-induced lupus** (hydralazine, procainamide, isoniazid) |
| Anti-Ro/La | Sjögren, **neonatal lupus**, congenital heart block |
| **Anti-centromere** | **Limited scleroderma (CREST)** |
| Anti-topoisomerase I (Scl-70) | Diffuse scleroderma |
| **Anti-mitochondrial** | **Primary biliary cholangitis** |
| Anti-CCP | **Rheumatoid arthritis** (specific) |
| Anti-Jo-1 | Polymyositis |

SLE is largely a **type III (immune complex)** disease, with **type II** mechanisms causing the cytopenias.

> ANA screens; anti-dsDNA and anti-Sm confirm SLE.', '{"0": "ANA is sensitive but positive in many conditions and healthy people.\n\n**Would be correct if** the question asked for the best **screening** test.", "1": "Rheumatoid factor is found in rheumatoid arthritis, Sjögren and infections, and is not specific for lupus.\n\n**Would be correct if** the patient had **symmetrical small joint arthritis with erosions**.", "3": "Anti-mitochondrial antibody points to primary biliary cholangitis.\n\n**Would be correct if** she had **itching, fatigue and a raised alkaline phosphatase** with cholestasis.", "4": "Anti-centromere antibody indicates limited scleroderma.\n\n**Would be correct if** she had **Raynaud phenomenon, sclerodactyly, telangiectasia** and calcinosis."}'),
  ('MIC-0170', 'Microbiology', 'Immunology', 'Cytokines', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A patient on a tumour necrosis factor alpha inhibitor for rheumatoid arthritis must be screened before treatment. Which infection is most important to exclude, and why?', '["Hepatitis A, because TNF-α clears enteric viruses", "Latent tuberculosis, because TNF-α maintains granulomas", "Urinary tract infection, because TNF-α is needed for renal defence", "Influenza, because TNF-α blocks viral entry", "Dengue, because TNF-α prevents plasma leakage"]', 1, 1, '**TNF-α** is essential for forming and holding together **granulomas** that contain **Mycobacterium tuberculosis**. Blocking it (infliximab, adalimumab, etanercept) can cause **reactivation of latent TB**, often **extrapulmonary or disseminated**. Screening with **tuberculin skin test or interferon gamma release assay** plus chest X-ray is required, and latent infection is treated before starting.

## Key cytokines
| Cytokine | Main role |
|---|---|
| **IL-1, IL-6, TNF-α** | Fever, acute phase response |
| **IL-2** | T-cell proliferation |
| **IL-4** | Th2, IgE class switching |
| **IL-5** | Eosinophils, IgA |
| **IL-10, TGF-β** | **Anti-inflammatory** |
| **IL-12** | Drives **Th1** |
| **IFN-γ** | Activates **macrophages**; granulomas |
| **IFN-α/β** | Antiviral |
| **IL-8 (CXCL8)** | Neutrophil chemotaxis |

> Before anti-TNF therapy, screen for and treat latent tuberculosis.', '{"0": "Hepatitis A is not a risk of anti-TNF therapy; hepatitis B reactivation is the viral concern.\n\n**Would be correct if** the question asked about screening for **hepatitis B** before immunosuppression (risk of reactivation).", "2": "Urinary infections are not characteristic of anti-TNF therapy.\n\n**Would be correct if** the question asked about **SGLT2 inhibitors** and genital or urinary infections.", "3": "TNF-α does not block viral entry; vaccination is advised but it is not the screening priority.\n\n**Would be correct if** the question asked which **vaccines** to update before starting biologics.", "4": "TNF-α contributes to plasma leakage in dengue rather than preventing it.\n\n**Would be correct if** the question asked which cytokines drive **capillary leak** in severe dengue."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0171', 'Microbiology', 'General microbiology and sterilisation', 'Bacterial structure', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A sputum smear is stained with crystal violet, treated with iodine, decolourised with alcohol and counterstained with safranin. Some bacteria appear purple and others pink. Which cell wall feature makes the purple organisms retain the first dye?', '["A thick peptidoglycan layer that traps the crystal violet-iodine complex", "An outer membrane containing lipopolysaccharide", "A waxy mycolic acid layer", "Absence of any cell wall", "A polysaccharide capsule"]', 0, 0, 'In the **Gram stain**, **crystal violet and iodine** form a large complex inside the cell. **Gram-positive** bacteria have a **thick peptidoglycan** layer with many cross-links that **traps the complex**, so alcohol cannot wash it out and they stay **purple**. **Gram-negative** bacteria have thin peptidoglycan and an **outer membrane** that is dissolved by alcohol, so the complex leaks out and the **safranin counterstain** makes them **pink**.

## Cell wall comparison
| Feature | **Gram positive** | **Gram negative** |
|---|---|---|
| Peptidoglycan | **Thick** | Thin |
| Outer membrane | Absent | **Present (LPS)** |
| Teichoic acid | **Present** | Absent |
| Periplasmic space | Narrow | **Wide** (holds β-lactamases) |
| Endotoxin | No | **Yes (LPS)** |

## Organisms not seen well on Gram stain
**Mycobacteria** (waxy wall: use Ziehl-Neelsen), **Mycoplasma** (no cell wall), **Treponema** (too thin: dark field), **Chlamydia** (intracellular), **Legionella** (poor staining; silver stain).

> Gram positives stay purple because of their thick peptidoglycan.', '{"1": "The outer membrane with LPS is what makes Gram-negative cells lose the dye after alcohol.\n\n**Would be correct if** the question asked why the **pink** organisms were decolourised.", "2": "A mycolic acid layer explains acid-fastness, not Gram positivity, and mycobacteria stain poorly with Gram.\n\n**Would be correct if** the stain were **Ziehl-Neelsen** and the organisms stained red.", "3": "Organisms without a cell wall, such as Mycoplasma, cannot be seen on Gram stain at all.\n\n**Would be correct if** the question asked why **Mycoplasma pneumoniae** is invisible on Gram stain and resists β-lactams.", "4": "A capsule resists phagocytosis and appears as a clear halo on special stains; it does not retain crystal violet.\n\n**Would be correct if** the question asked about the **Quellung reaction** or India ink preparation."}'),
  ('MIC-0172', 'Microbiology', 'General microbiology and sterilisation', 'Bacterial genetics', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A hospital isolate of Klebsiella pneumoniae becomes resistant to several unrelated antibiotic classes at once after acquiring a plasmid from another Gram-negative bacterium through a pilus-mediated process. What is this process called?', '["Conjugation", "Transformation", "Transduction", "Transposition", "Point mutation"]', 0, 0, '**Conjugation** is the transfer of DNA, usually a **plasmid**, from one bacterium to another through a **sex pilus** encoded by the **F (fertility) factor**. Because resistance plasmids (**R plasmids**) often carry genes for several drug classes, a single transfer can make an organism multidrug resistant. This is the main way resistance spreads among **Gram-negative** bacteria in hospitals.

## Gene transfer in bacteria
| Mechanism | Description | Example |
|---|---|---|
| **Conjugation** | **Plasmid** through a **pilus** (cell contact) | **R plasmids**, extended-spectrum β-lactamases |
| **Transformation** | Uptake of **free DNA** from the environment | Pneumococcus, Haemophilus, Neisseria (naturally competent) |
| **Transduction** | DNA carried by a **bacteriophage** | Toxin genes of diphtheria, cholera, Shiga toxin |
| **Transposition** | "Jumping genes" move within or between DNA molecules | Spread of resistance cassettes |

Mutation creates variation within one organism; the processes above move genes **between** organisms (horizontal transfer).

> Plasmid through a pilus = conjugation, the main route of multidrug resistance spread.', '{"1": "Transformation is uptake of naked DNA from the surroundings, with no pilus.\n\n**Would be correct if** the organism took up **free DNA** released by lysed neighbours, as pneumococcus does.", "2": "Transduction needs a bacteriophage to carry the DNA.\n\n**Would be correct if** the new gene came from a **phage**, as with diphtheria or Shiga toxin genes.", "3": "Transposition moves genetic elements within or between DNA molecules in the same cell, not between two bacteria.\n\n**Would be correct if** a resistance gene **jumped from a plasmid onto the chromosome**.", "4": "A point mutation changes existing DNA and usually affects one drug or class.\n\n**Would be correct if** resistance arose to a **single drug**, as with rpoB mutations and rifampicin."}'),
  ('MIC-0173', 'Microbiology', 'General microbiology and sterilisation', 'Bacterial growth', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A culture of Escherichia coli is followed over time. There is an initial period with no increase in numbers, then rapid exponential increase, then a plateau, then decline. In which phase are the bacteria most susceptible to a cell wall active antibiotic such as a penicillin?', '["Lag phase", "Stationary phase", "Death phase", "All phases equally", "Log (exponential) phase"]', 0, 4, '**β-lactams** inhibit the **cross-linking of peptidoglycan**, so they act only on bacteria that are **actively building cell wall**, that is, in the **log (exponential) phase**. Slowly dividing or dormant bacteria (stationary phase, biofilms, latent tuberculosis) are far less susceptible, which is one reason such infections need long treatment or different drugs.

## Bacterial growth curve
```flow
Lag (adaptation, enzyme synthesis) -> Log (exponential division; most drug-sensitive) -> Stationary (nutrients fall, toxic products rise; spores may form) -> Death (decline)
```

| Phase | Features |
|---|---|
| **Lag** | No division; metabolic preparation |
| **Log** | Constant doubling time; **cell wall drugs most effective** |
| **Stationary** | Growth equals death; **sporulation**, toxin production |
| **Death** | Numbers fall |

> Cell wall antibiotics need growing bacteria: log phase.', '{"0": "In lag phase the bacteria are not yet dividing or building much new wall.\n\n**Would be correct if** the question asked when bacteria are **adapting and synthesising enzymes** before division.", "1": "In stationary phase growth has slowed and wall synthesis is minimal, so β-lactams work poorly.\n\n**Would be correct if** the question asked when **spores and many toxins** are produced.", "2": "In death phase numbers are already falling because of nutrient exhaustion and toxic products.\n\n**Would be correct if** the question asked which phase follows stationary phase.", "3": "Susceptibility clearly varies with growth rate for cell wall agents.\n\n**Would be correct if** the drug acted independently of growth, such as a **membrane-disrupting** agent."}'),
  ('MIC-0174', 'Microbiology', 'General microbiology and sterilisation', 'Normal flora', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 70-year-old woman takes a week of broad-spectrum antibiotics for pneumonia and then develops profuse watery diarrhoea with abdominal pain and a raised white cell count. Sigmoidoscopy shows yellowish plaques on the colonic mucosa. Which change best explains why she became ill?', '["Loss of normal colonic flora allowed overgrowth of a toxin-producing organism", "Direct toxic effect of the antibiotic on colonocytes", "An IgE-mediated allergy to the antibiotic", "Invasion of the colon by Salmonella", "Ischaemic injury to the colon"]', 0, 0, 'Broad-spectrum antibiotics (notably **clindamycin, cephalosporins, fluoroquinolones**) suppress the **normal colonic flora** that normally keeps **Clostridioides difficile** in check. The organism then multiplies and produces **toxin A (enterotoxin)** and **toxin B (cytotoxin)**, which disrupt the cytoskeleton and cause **pseudomembranous colitis** (yellow plaques).

## Points
| Aspect | Detail |
|---|---|
| Diagnosis | Stool **toxin EIA plus GDH**, or **PCR**; do not test asymptomatic patients |
| Treatment | **Oral vancomycin** or **fidaxomicin**; stop the inciting antibiotic |
| Severe/fulminant | Oral vancomycin + IV metronidazole; surgery for toxic megacolon |
| Recurrence | Fidaxomicin, **faecal microbiota transplant** |
| Control | **Hand washing with soap and water** (alcohol does not kill spores), contact precautions, sporicidal cleaning |

## Roles of normal flora
Competitive exclusion of pathogens, **vitamin K and B vitamin synthesis**, immune development, bile acid metabolism.

> Antibiotics disturb flora, letting C. difficile overgrow and release toxins.', '{"1": "A direct toxic effect on colonocytes does not produce pseudomembranes or a raised white cell count.\n\n**Would be correct if** the question asked about **erythromycin** causing cramps by acting as a motilin agonist.", "2": "IgE-mediated allergy causes rash, wheeze or anaphylaxis, not pseudomembranous colitis.\n\n**Would be correct if** she had developed **urticaria and wheeze** minutes after a dose.", "3": "Salmonella colitis causes fever and often bloody diarrhoea after food exposure, with no pseudomembranes.\n\n**Would be correct if** she had eaten **contaminated poultry or eggs** and had bloody diarrhoea.", "4": "Ischaemic colitis causes sudden left-sided pain with bloody diarrhoea in those with vascular disease.\n\n**Would be correct if** she had **atrial fibrillation** and sudden abdominal pain out of proportion to signs."}'),
  ('MIC-0175', 'Microbiology', 'General microbiology and sterilisation', 'Laboratory diagnosis', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A patient with suspected infective endocarditis is afebrile at the moment. Which approach to blood cultures gives the best chance of identifying the organism?', '["A single set taken from an existing central line", "One set only, taken after the first antibiotic dose", "Culture of a urine sample instead", "Swab of the skin over the heart", "Three sets from separate venepuncture sites over an hour before antibiotics, with adequate blood volume"]', 0, 4, 'In endocarditis the bacteraemia is **continuous but low grade**, so **three sets** of blood cultures from **separate sites**, each with an adequate **volume of blood** (the single most important factor for yield), taken **before antibiotics**, give the best chance. Waiting for a fever spike is not necessary.

## Principles of blood culture
| Point | Reason |
|---|---|
| **Volume** | Yield rises with each additional millilitre |
| **Separate sites** | Helps separate true infection from skin contaminants |
| **Before antibiotics** | Even one dose can make cultures negative |
| Aerobic + anaerobic bottles | Covers both groups |
| Skin preparation | Chlorhexidine reduces contamination |

A **single positive** culture with a skin organism (coagulase-negative staphylococcus) suggests **contamination**; the same organism in **multiple sets** suggests true infection, especially with a prosthetic device.

**Culture-negative endocarditis**: prior antibiotics, **Coxiella**, **Bartonella**, **HACEK**, Brucella, fungi.

> Three sets, separate sites, enough blood, before antibiotics.', '{"0": "Line cultures alone are more likely to grow contaminants or colonisers.\n\n**Would be correct if** the question were about diagnosing a **catheter-related** bloodstream infection, where paired line and peripheral cultures are compared.", "1": "Taking cultures after antibiotics greatly reduces yield.\n\n**Would be correct if** the patient were in **septic shock**, where antibiotics must not be delayed beyond drawing cultures quickly.", "2": "Urine culture does not diagnose endocarditis, although it may help in a urinary source of bacteraemia.\n\n**Would be correct if** the suspected diagnosis were **pyelonephritis**.", "3": "Skin swabs grow normal skin flora and are of no value here.\n\n**Would be correct if** the question were about a **superficial wound infection** with pus."}'),
  ('MIC-0176', 'Microbiology', 'General microbiology and sterilisation', 'Disinfection', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A flexible endoscope cannot be autoclaved because it is damaged by heat. After thorough cleaning, which process is appropriate to make it safe for the next patient?', '["Wiping with 70% alcohol only", "Soaking in soap and water", "High-level disinfection with glutaraldehyde or peracetic acid", "Ultraviolet light exposure for one minute", "Boiling for 5 minutes"]', 2, 2, 'Heat-sensitive instruments that touch mucous membranes are **semi-critical items** and need **high-level disinfection** after cleaning. Agents include **glutaraldehyde**, **ortho-phthalaldehyde** and **peracetic acid**, which kill bacteria, viruses, fungi and mycobacteria, though not necessarily all spores.

## Spaulding classification
| Category | Contact | Requirement | Example |
|---|---|---|---|
| **Critical** | Sterile tissue, bloodstream | **Sterilisation** | Surgical instruments, implants |
| **Semi-critical** | Mucous membranes | **High-level disinfection** | Endoscopes, laryngoscope blades |
| **Non-critical** | Intact skin | Low-level disinfection | Blood pressure cuffs, stethoscopes |

## Order of resistance to disinfection
```flow
Prions -> bacterial spores -> mycobacteria -> non-enveloped viruses -> fungi -> vegetative bacteria -> enveloped viruses (least resistant)
```

**Cleaning always comes first**: organic material inactivates disinfectants.

> Heat-sensitive endoscope: clean, then high-level disinfection.', '{"0": "Alcohol evaporates quickly, is inactivated by organic matter and does not reliably kill all relevant organisms on a lumened device.\n\n**Would be correct if** the item were a **non-critical** surface such as a stethoscope diaphragm.", "1": "Soap and water is cleaning, which is the essential first step but not disinfection.\n\n**Would be correct if** the question asked about the **first step** before disinfection.", "3": "Ultraviolet light has poor penetration and does not reach internal channels.\n\n**Would be correct if** the question asked about **air or surface** decontamination in an empty room as an adjunct.", "4": "Boiling for a few minutes kills vegetative organisms but not spores and would damage the scope.\n\n**Would be correct if** the question asked about a simple field method for **vegetative organisms** on metal items."}'),
  ('MIC-0177', 'Microbiology', 'General microbiology and sterilisation', 'Antibiotic susceptibility', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A laboratory reports the minimum inhibitory concentration of an antibiotic for a bacterial isolate. What does this value represent?', '["The lowest concentration that prevents visible growth of the organism", "The lowest concentration that kills 99.9% of the organisms", "The concentration achieved in serum after a standard dose", "The diameter of the zone of inhibition on an agar plate", "The concentration that inhibits human cells"]', 0, 0, 'The **minimum inhibitory concentration (MIC)** is the **lowest concentration of a drug that prevents visible growth** after standard incubation. The **minimum bactericidal concentration (MBC)** is the lowest concentration that **kills 99.9%** of the inoculum. For **bactericidal** drugs the MBC is close to the MIC; for **bacteriostatic** drugs it is much higher.

## Susceptibility testing
| Method | Output |
|---|---|
| **Broth microdilution** | **MIC** (reference method) |
| **Disc diffusion (Kirby-Bauer)** | **Zone diameter**, interpreted against standards |
| **E-test** (gradient strip) | MIC |
| Automated systems | MIC |

Results are reported as **susceptible, intermediate or resistant** by comparing the MIC with **breakpoints**, which take into account the concentrations achievable at the site of infection.

## Bactericidal vs bacteriostatic
| Bactericidal | Bacteriostatic |
|---|---|
| β-lactams, **aminoglycosides**, fluoroquinolones, vancomycin, metronidazole, rifampicin | **Macrolides**, **clindamycin**, tetracyclines, co-trimoxazole (static alone), chloramphenicol, linezolid |

Bactericidal drugs are preferred in **endocarditis, meningitis, neutropenia and osteomyelitis**.

> MIC = lowest concentration that stops visible growth.', '{"1": "Killing 99.9% of the inoculum defines the minimum bactericidal concentration.\n\n**Would be correct if** the question asked about the **MBC**.", "2": "Serum levels depend on dose and pharmacokinetics, not on the organism.\n\n**Would be correct if** the question asked about **peak and trough** monitoring of gentamicin or vancomycin.", "3": "Zone diameter is the readout of disc diffusion, which is interpreted but is not itself the MIC.\n\n**Would be correct if** the question described the **Kirby-Bauer** method.", "4": "Toxicity to human cells is unrelated to the MIC; it relates to the therapeutic index.\n\n**Would be correct if** the question asked why **chloramphenicol** or aminoglycosides need careful dosing."}'),
  ('MIC-0178', 'Microbiology', 'General microbiology and sterilisation', 'Bacterial structure', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A soil-contaminated wound becomes infected by an organism that survives for years in soil in a dormant, heat-resistant form containing calcium dipicolinate and very little water. What is this structure?', '["Capsule", "Flagellum", "Endospore", "Pilus", "Glycocalyx biofilm"]', 2, 2, '**Endospores** are dormant forms produced by **Bacillus** and **Clostridium** species when nutrients run out. They contain a **core with little water**, **calcium dipicolinate** and **small acid-soluble proteins**, surrounded by a cortex and a tough **keratin-like coat**. They resist heat, drying, radiation, many disinfectants and boiling, and can survive for years in soil, germinating when conditions improve.

## Spore-forming pathogens
| Organism | Disease |
|---|---|
| **Clostridium tetani** | Tetanus |
| **C. botulinum** | Botulism |
| **C. perfringens** | Gas gangrene, food poisoning |
| **Clostridioides difficile** | Pseudomembranous colitis |
| **Bacillus anthracis** | Anthrax |
| **B. cereus** | Food poisoning |

Spores need **autoclaving** (121 °C, 15 psi, 15 minutes) to be destroyed; alcohol hand rub does **not** kill them, so **soap and water** is used for C. difficile.

## Other surface structures
| Structure | Function |
|---|---|
| **Capsule** | Resists phagocytosis |
| **Flagellum** | Motility |
| **Pilus / fimbria** | Adhesion; **sex pilus** for conjugation |
| **Biofilm** | Adherence to devices, drug tolerance |

> Dormant, heat-resistant form with calcium dipicolinate = endospore.', '{"0": "A capsule is a hydrated polysaccharide layer that resists phagocytosis but gives no heat resistance.\n\n**Would be correct if** the question asked which structure prevents **phagocytosis** of pneumococcus.", "1": "A flagellum provides motility and carries the H antigen.\n\n**Would be correct if** the question asked how **Salmonella** moves or about its H antigen.", "3": "Pili mediate attachment and conjugation.\n\n**Would be correct if** the question asked how **Neisseria gonorrhoeae** attaches to mucosa or how plasmids transfer.", "4": "A biofilm is a community embedded in polysaccharide on surfaces, not a dormant heat-resistant cell.\n\n**Would be correct if** the question asked why infections of **prosthetic joints** are hard to clear."}'),
  ('MIC-0179', 'Microbiology', 'General microbiology and sterilisation', 'Sterilisation', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A clinic needs to sterilise glass syringes, metal instruments and powders that would be spoiled by moisture. Which method is most suitable?', '["Autoclave at 121 °C for 15 minutes", "Hot air oven at 160 °C for 2 hours", "Pasteurisation at 63 °C for 30 minutes", "Filtration through a 0.22 µm membrane", "Boiling for 10 minutes"]', 1, 1, '**Dry heat** in a **hot air oven** (160 °C for 2 hours, or 170 °C for 1 hour) sterilises items that must stay dry or that steam cannot penetrate: **glassware, metal instruments, oils, powders and greases**. Dry heat kills by **oxidation**, which is slower than moist heat, so it needs higher temperatures and longer times.

## Choosing a method
| Item | Method |
|---|---|
| Dressings, media, instruments (steam-tolerant) | **Autoclave** |
| **Glassware, oils, powders** | **Hot air oven** |
| Heat-labile solutions, serum, antibiotics | **Filtration (0.22 µm)** |
| Plastics, endoscopes | **Ethylene oxide**, hydrogen peroxide plasma |
| Disposables in industry | **Gamma irradiation** |
| Milk | **Pasteurisation** (reduces pathogens, not sterilisation) |

**Inspissation** (Koch''s) is used for media such as Lowenstein-Jensen; **tyndallisation** is intermittent steaming.

> Dry items and powders: hot air oven, 160 °C for 2 hours.', '{"0": "Autoclaving uses moist steam and would spoil powders and oils, and steam cannot penetrate them.\n\n**Would be correct if** the items were **dressings, culture media or surgical instruments** that tolerate steam.", "2": "Pasteurisation reduces pathogen numbers in milk but does not sterilise.\n\n**Would be correct if** the question asked how **milk** is made safe while preserving flavour.", "3": "Filtration is for heat-labile liquids and cannot be used for solid instruments or powders.\n\n**Would be correct if** the question asked how to sterilise **serum or an antibiotic solution**.", "4": "Boiling kills vegetative organisms but not spores, so it is disinfection rather than sterilisation.\n\n**Would be correct if** the question asked about a simple method where **only vegetative organisms** matter."}'),
  ('MIC-0180', 'Microbiology', 'General microbiology and sterilisation', 'Infection control', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A nurse sustains a needlestick injury from a hollow-bore needle used on a patient known to be HIV positive with a detectable viral load. Which step is the priority?', '["Squeeze the wound hard to expel blood and apply a strong disinfectant", "Start antiretroviral post-exposure prophylaxis as soon as possible, ideally within hours", "Wait for the nurse''s HIV test result before any treatment", "Give a single dose of zidovudine only if symptoms appear", "Start prophylaxis only if the nurse is still negative at 6 weeks"]', 1, 1, 'After a significant exposure, **antiretroviral post-exposure prophylaxis (PEP)** should begin **as soon as possible**, preferably within **2 hours** and certainly within **72 hours**, and continue for **28 days** (commonly tenofovir/emtricitabine with an integrase inhibitor such as dolutegravir).

## Immediate steps
1. **Wash** the site with soap and water; do **not** squeeze or use caustic agents
2. Assess the exposure and the source patient
3. **Baseline tests**: HIV, hepatitis B and C in the exposed person
4. **Start PEP** without waiting for results
5. **Hepatitis B**: vaccine ± immunoglobulin if not immune
6. Follow-up testing (for example at 6 weeks and 4 to 6 months) and counselling

## Approximate risk per percutaneous exposure
| Virus | Risk |
|---|---|
| **Hepatitis B** (HBeAg positive) | Up to about **30%** |
| **Hepatitis C** | About **3%** |
| **HIV** | About **0.3%** |

There is **no PEP for hepatitis C**: early detection and treatment instead.

> Needlestick from an HIV-positive source: wash, report, baseline tests, start PEP within hours.', '{"0": "Squeezing and caustic agents damage tissue and do not reduce transmission.\n\n**Would be correct if** the question asked which actions are **not** recommended after a sharps injury.", "2": "Waiting for results delays PEP past the window in which it works best.\n\n**Would be correct if** the source patient''s status were **unknown and low risk**, where testing may guide the decision quickly.", "3": "Monotherapy after symptoms appear is not prophylaxis and is ineffective.\n\n**Would be correct if** the question asked about historical practice, which has been replaced by three-drug regimens.", "4": "Prophylaxis must start within hours to days, not after weeks.\n\n**Would be correct if** the question asked when **follow-up testing** is done."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Microbiology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'MIC-0161' AND 'MIC-0180';

INSERT INTO question_counters (prefix, n) VALUES ('MIC', 180) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 180);
