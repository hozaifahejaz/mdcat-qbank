-- PGET Paper I and FCPS Part 1: Microbiology, Immunology, 20 questions (MIC-0001 to MIC-0020).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0001', 'Microbiology', 'Immunology', 'Immunoglobulins', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A newborn is protected against measles for the first few months of life by antibodies from the mother. Which immunoglobulin class crosses the placenta?', '["IgM", "IgG", "IgA", "IgE", "IgD"]', 1, 1, '**IgG** is the only immunoglobulin actively transported across the placenta, by the **neonatal Fc receptor (FcRn)** on syncytiotrophoblast. This gives **natural passive immunity** for about 3–6 months.

## Immunoglobulin classes
| Class | Structure | Key features |
|---|---|---|
| **IgG** | Monomer | **Most abundant** in serum; **crosses placenta**; opsonises; secondary response; 4 subclasses |
| **IgM** | **Pentamer** (J chain) | **First** in primary response; best at **complement activation**; B-cell receptor; does not cross placenta |
| **IgA** | Dimer in secretions (J chain + secretory component) | **Mucosal** immunity; **breast milk** (colostrum); most produced overall |
| **IgE** | Monomer | Binds **mast cells and basophils**; allergy (type I), **helminths** |
| **IgD** | Monomer | On naive B cells with IgM |

**Clinical use**: a raised specific **IgM** in a newborn indicates **congenital infection** (the baby made it, since IgM cannot cross).

> Only IgG crosses the placenta.', '{"0": "IgM is too large (pentamer) and has no FcRn transport, so it does not cross the placenta.\n\n**Would be correct if** the question asked which antibody in a **newborn''s blood shows congenital infection** such as rubella or CMV.", "2": "IgA protects the infant''s gut through **breast milk**, not across the placenta.\n\n**Would be correct if** the question asked which antibody in **colostrum** protects the baby''s gut.", "3": "IgE does not cross the placenta and mediates allergy and antiparasitic responses.\n\n**Would be correct if** the question asked which antibody binds **mast cells** in hay fever.", "4": "IgD is mainly a B-cell surface receptor with no placental transfer.\n\n**Would be correct if** the question asked which immunoglobulin appears with IgM on **naive B cells**."}'),
  ('MIC-0002', 'Microbiology', 'Immunology', 'Hypersensitivity', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A nurse develops itchy, red, vesicular dermatitis on both hands 48 hours after starting to use a new brand of latex gloves. Patch testing is positive. Which type of hypersensitivity is this?', '["Type IV (delayed, T-cell mediated)", "Type I (IgE-mediated, immediate)", "Type II (antibody against cell-surface antigen)", "Type III (immune complex)", "Type V (stimulating antibody)"]', 0, 0, '**Allergic contact dermatitis** is a **type IV** reaction. Small chemicals (haptens, here rubber accelerators in gloves) bind skin proteins, and sensitised **CD4+ Th1 and CD8+ T cells** cause inflammation **24–72 hours** after exposure. **Patch testing** confirms it.

## Hypersensitivity types
| Type | Mechanism | Timing | Examples |
|---|---|---|---|
| **I** | **IgE** on mast cells | **Minutes** | Anaphylaxis, asthma, hay fever, **latex urticaria** |
| **II** | **IgG/IgM against cell or matrix antigens** | Hours–days | **Haemolytic transfusion reaction**, **Goodpasture**, myasthenia gravis, Graves (stimulating) |
| **III** | **Immune complexes** deposit | Days–weeks | **SLE**, **post-streptococcal GN**, serum sickness, Arthus reaction |
| **IV** | **T cells** (delayed) | **24–72 h** | **Contact dermatitis**, **tuberculin (Mantoux) test**, transplant rejection, type 1 diabetes |

Mnemonic **ACID**: **A**naphylactic, **C**ytotoxic, **I**mmune complex, **D**elayed.

Latex can cause **both** type I (immediate urticaria, anaphylaxis) and type IV (delayed dermatitis); timing tells them apart.

> Delayed rash after 48 h + positive patch test = type IV.', '{"1": "Type I reactions appear within minutes as urticaria, wheeze or anaphylaxis.\n\n**Would be correct if** she developed **hives and wheeze within minutes** of putting on the gloves.", "2": "Type II reactions involve antibodies against cell-surface antigens, such as haemolysis.\n\n**Would be correct if** she had **haemolysis after a mismatched transfusion**.", "3": "Type III reactions come from immune complexes, causing vasculitis, nephritis or arthritis.\n\n**Would be correct if** she had **fever, rash and arthralgia** a week after antivenom (serum sickness).", "4": "Type V (sometimes classified with type II) involves stimulating antibodies, as in Graves disease.\n\n**Would be correct if** she had **hyperthyroidism from TSH receptor antibodies**."}'),
  ('MIC-0003', 'Microbiology', 'Immunology', 'Complement', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 19-year-old man has his second episode of meningococcal meningitis. His CH50 (total haemolytic complement) is very low. Deficiency of which part of the complement system is most likely?', '["C1 esterase inhibitor", "C3", "Terminal components C5-C9 (membrane attack complex)", "Early classical components C1, C2, C4", "Decay-accelerating factor (CD55)"]', 2, 2, '**Recurrent Neisseria infections** (meningococcus, gonococcus) suggest **terminal complement deficiency (C5–C9)**. These form the **membrane attack complex (MAC)**, which lyses Neisseria''s thin outer membrane.

## Complement deficiencies
| Deficiency | Result |
|---|---|
| **C1, C2, C4** (early classical) | **SLE-like** immune complex disease (poor clearance) |
| **C3** | **Severe recurrent pyogenic infections** (no opsonisation), immune complex GN |
| **C5–C9** | **Recurrent Neisseria** infections |
| **C1 esterase inhibitor** | **Hereditary angioedema** (bradykinin; no urticaria; avoid ACE inhibitors) |
| **DAF (CD55) / CD59** | **Paroxysmal nocturnal haemoglobinuria** |
| Factor H, I | Atypical HUS |

## Complement functions
| Component | Role |
|---|---|
| **C3b** | **Opsonisation** |
| **C3a, C5a** | Anaphylatoxins (mast cell release) |
| **C5a** | **Neutrophil chemotaxis** |
| **C5b–9** | **MAC** (lysis) |

**Eculizumab** (anti-C5) used in PNH and aHUS causes the same Neisseria risk: give meningococcal vaccine first.

> Recurrent meningococcal infection = C5–C9 deficiency.', '{"0": "C1 esterase inhibitor deficiency causes hereditary angioedema, not recurrent meningitis.\n\n**Would be correct if** he had **recurrent non-itchy swelling of the face, lips and gut** without urticaria.", "1": "C3 deficiency causes severe recurrent infections with many pyogenic bacteria, not mainly Neisseria.\n\n**Would be correct if** he had **recurrent pneumonia and sepsis** with pneumococcus and Haemophilus from infancy.", "3": "Early classical component deficiency mainly causes SLE-like disease.\n\n**Would be correct if** he had a **lupus-like rash, arthritis and nephritis** with low C4 or C2.", "4": "DAF deficiency (with CD59) causes paroxysmal nocturnal haemoglobinuria.\n\n**Would be correct if** he had **dark morning urine, haemolysis and venous thrombosis**."}'),
  ('MIC-0004', 'Microbiology', 'Immunology', 'Primary immunodeficiency', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 9-month-old boy has recurrent otitis media, pneumonia with Streptococcus pneumoniae and Haemophilus influenzae, and giardiasis since about 6 months of age. Tonsils and lymph nodes are very small. Serum IgG, IgA and IgM are all very low, and CD19+ B cells are absent. T-cell numbers are normal. What is the defect?', '["Selective IgA deficiency", "DiGeorge syndrome", "Severe combined immunodeficiency", "Chronic granulomatous disease", "Bruton tyrosine kinase deficiency (X-linked agammaglobulinaemia)"]', 0, 4, '**X-linked (Bruton) agammaglobulinaemia**: mutation of **BTK**, needed for B-cell maturation in the bone marrow. Pre-B cells cannot become mature B cells, so there are **no B cells, no plasma cells and almost no antibodies**. **Tonsils and lymph nodes are tiny** (no germinal centres).

Infections start after **~6 months**, when maternal IgG wanes.

## Telling primary immunodeficiencies apart
| Disorder | Defect | Infections |
|---|---|---|
| **Bruton XLA** | **BTK**, no B cells | **Encapsulated bacteria**, Giardia, enteroviruses |
| **Selective IgA deficiency** | Low IgA only | Often none; sinopulmonary, Giardia; **anaphylaxis to transfusions** |
| **CVID** | B cells present, poor differentiation | Starts later (teens/adults); autoimmunity, lymphoma |
| **DiGeorge** (22q11) | **Thymic aplasia**, T cells ↓ | Viral, fungal; hypocalcaemia, heart defects |
| **SCID** | T and B absent | All types; thrush, PCP, failure to thrive |
| **CGD** | NADPH oxidase | **Catalase-positive** bacteria and fungi |

**Treatment**: lifelong **IV/subcutaneous immunoglobulin**; avoid **live vaccines** (especially oral polio).

> Boy, infections after 6 months, no B cells, tiny tonsils = Bruton (BTK).', '{"0": "Selective IgA deficiency has normal IgG and IgM and normal B-cell numbers.\n\n**Would be correct if** only **IgA were low** and he had an **anaphylactic transfusion reaction**.", "1": "DiGeorge syndrome affects T cells, with hypocalcaemia and conotruncal heart defects.\n\n**Would be correct if** he had **neonatal tetany, a truncus arteriosus and absent thymic shadow**.", "2": "SCID affects both T and B cells, with severe viral and fungal infections in early infancy.\n\n**Would be correct if** **T cells were also absent** with persistent thrush and Pneumocystis pneumonia.", "3": "CGD is a phagocyte defect with normal antibodies, causing abscesses with catalase-positive organisms.\n\n**Would be correct if** he had **liver abscesses with Staph aureus and Aspergillus pneumonia** and an abnormal DHR test."}'),
  ('MIC-0005', 'Microbiology', 'Immunology', 'Vaccines', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 6-month-old girl with severe combined immunodeficiency awaits a stem cell transplant. Which vaccine in the routine Pakistani EPI schedule must NOT be given to her?', '["Inactivated polio vaccine", "Hepatitis B vaccine", "Pneumococcal conjugate vaccine", "Tetanus toxoid-containing vaccine", "Oral polio vaccine (live attenuated)"]', 0, 4, '**Live attenuated vaccines** contain weakened organisms that can replicate. In severe immunodeficiency they can cause **disease** (e.g. **vaccine-associated paralytic polio**, disseminated BCG). They are **contraindicated** in SCID, and household contacts should get **IPV** instead of OPV.

## Vaccine types
| Type | Examples |
|---|---|
| **Live attenuated** | **BCG, OPV**, **measles/MR/MMR**, rotavirus, **varicella**, yellow fever, oral typhoid (Ty21a) |
| Inactivated (killed) | **IPV**, hepatitis A, rabies, influenza injection |
| **Subunit / recombinant** | **Hepatitis B**, HPV, acellular pertussis |
| **Toxoid** | **Tetanus**, diphtheria |
| **Conjugate** | **Hib**, **pneumococcal (PCV)**, meningococcal, typhoid conjugate (TCV) |

## Live vaccines
| Advantage | Disadvantage |
|---|---|
| Strong cellular and humoral immunity, often one dose | Risk in **immunocompromised** and **pregnancy**; reversion (OPV) |

> No live vaccines (OPV, BCG, MR, rotavirus) in SCID.', '{"0": "IPV is inactivated and safe in immunodeficiency, though the response may be poor.\n\n**Would be correct if** the question asked which polio vaccine is **safe for an immunocompromised child** or contacts.", "1": "Hepatitis B vaccine is a recombinant subunit vaccine, not live.\n\n**Would be correct if** the question asked which vaccine is given **at birth** with BCG and OPV-0 and is safe in immunodeficiency.", "2": "PCV is a conjugate vaccine with no live organisms.\n\n**Would be correct if** the question asked which vaccine gives **T-dependent** protection against pneumococcus in infants.", "3": "Tetanus toxoid is an inactivated toxin.\n\n**Would be correct if** the question asked which vaccine is given to **pregnant women** to prevent neonatal tetanus."}'),
  ('MIC-0006', 'Microbiology', 'Immunology', 'MHC and antigen presentation', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A virus infects a patient''s hepatocytes. Viral proteins made in the cytoplasm are broken down by proteasomes, and the peptides are displayed to cytotoxic T cells. On which molecule are they presented?', '["MHC class I", "MHC class II", "CD1", "CD4", "The B-cell receptor"]', 0, 0, '**Endogenous (cytosolic) antigens**, such as viral or tumour proteins, are cut by the **proteasome**, carried into the ER by **TAP**, loaded onto **MHC class I**, and presented to **CD8+ cytotoxic T cells**. MHC class I is on **all nucleated cells**.

## MHC class I vs class II
| Feature | **MHC I** | **MHC II** |
|---|---|---|
| Genes | HLA-A, B, C | HLA-DP, DQ, DR |
| Found on | **All nucleated cells** (not RBCs) | **Antigen-presenting cells** (dendritic cells, macrophages, B cells) |
| Antigen source | **Intracellular** (viral, tumour) | **Extracellular** (phagocytosed) |
| Loading | ER, via **TAP** | Endosome; invariant chain → CLIP removed |
| Partner chain | **β2-microglobulin** | α and β chains |
| Presents to | **CD8+** T cells | **CD4+** T cells |

Rule of **8**: MHC **I × CD8 = 8**, MHC **II × CD4 = 8**.

**Viral evasion**: some viruses (CMV, HSV) reduce MHC I, but **NK cells** kill cells lacking MHC I ("missing self").

> Viral peptides from the cytoplasm → MHC I → CD8 cells.', '{"1": "MHC class II presents peptides from **phagocytosed** extracellular antigens to CD4 cells.\n\n**Would be correct if** a **macrophage presented bacterial peptides** after engulfing bacteria.", "2": "CD1 presents **lipid** antigens (e.g. mycobacterial lipids) to NKT and some T cells.\n\n**Would be correct if** the antigen were a **mycobacterial glycolipid**.", "3": "CD4 is a co-receptor on helper T cells that binds MHC II; it does not present peptides.\n\n**Would be correct if** the question asked which molecule **HIV gp120 binds**.", "4": "The B-cell receptor binds whole, unprocessed antigen; it is not an MHC.\n\n**Would be correct if** the question asked how **B cells recognise native antigen**."}'),
  ('MIC-0007', 'Microbiology', 'Immunology', 'T-cell subsets', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'In a patient with tuberculosis, macrophages infected with Mycobacterium tuberculosis are activated to kill the bacteria and form granulomas. Which cytokine from which helper T-cell subset is most important?', '["IL-4 from Th2 cells", "Interferon-γ from Th1 cells", "IL-17 from Th17 cells", "IL-10 from regulatory T cells", "IL-5 from Th2 cells"]', 1, 1, '**Th1 cells** (induced by **IL-12** from macrophages) secrete **IFN-γ**, which **activates macrophages** to kill intracellular microbes and drives **granuloma** formation (with TNF-α).

## Helper T-cell subsets
| Subset | Induced by | Main cytokines | Role |
|---|---|---|---|
| **Th1** | **IL-12**, IFN-γ | **IFN-γ**, IL-2 | **Intracellular** pathogens (TB, Leishmania), type IV hypersensitivity |
| **Th2** | **IL-4** | **IL-4, IL-5, IL-13** | **Helminths**, allergy, **IgE** (IL-4), **eosinophils** (IL-5) |
| **Th17** | IL-6, TGF-β, IL-23 | **IL-17**, IL-22 | **Extracellular bacteria and fungi** (neutrophils); autoimmunity |
| **Treg** | TGF-β, IL-2 | **IL-10, TGF-β** | **Suppression**, tolerance (FOXP3) |
| Tfh | IL-6, IL-21 | IL-21 | Germinal centres, class switching |

## Clinical links
- **IL-12/IFN-γ receptor defects**: disseminated **atypical mycobacteria** and Salmonella.
- **Anti-TNF drugs** (infliximab): **reactivation of TB** (screen first).
- **FOXP3 mutation**: IPEX syndrome.

> Macrophage activation in TB = IFN-γ from Th1 cells.', '{"0": "IL-4 from Th2 cells drives IgE class switching and is aimed at helminths and allergy.\n\n**Would be correct if** the question asked how **IgE** is produced in hay fever.", "2": "IL-17 from Th17 cells recruits neutrophils against extracellular bacteria and fungi.\n\n**Would be correct if** the question asked about defence against **chronic mucocutaneous candidiasis**.", "3": "IL-10 from Tregs suppresses macrophages and immune responses.\n\n**Would be correct if** the question asked which cytokine **dampens** inflammation.", "4": "IL-5 from Th2 cells activates eosinophils.\n\n**Would be correct if** the question asked which cytokine drives **eosinophilia** in parasitic infection or asthma (target of mepolizumab)."}'),
  ('MIC-0008', 'Microbiology', 'Immunology', 'Innate immunity', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 3-year-old boy has recurrent abscesses of the skin, lymph nodes and liver caused by Staphylococcus aureus, and has had Aspergillus pneumonia. Neutrophil count is normal. The dihydrorhodamine (DHR) flow cytometry test shows no oxidative burst. Which enzyme is defective?', '["Myeloperoxidase", "NADPH oxidase", "Superoxide dismutase", "Lysozyme", "Adenosine deaminase"]', 1, 1, '**Chronic granulomatous disease (CGD)**: defect of **NADPH oxidase** (commonest form X-linked, gp91phox). Phagocytes cannot make **superoxide**, so the **respiratory burst** fails.

```flow
Normal: NADPH oxidase → O2•- (superoxide)
→ superoxide dismutase → H2O2
→ myeloperoxidase + Cl- → HOCl (bleach) → kills microbes
CGD: no superoxide → no H2O2 from phagocyte
Catalase-NEGATIVE bacteria make their own H2O2 → phagocyte can use it → killed
Catalase-POSITIVE organisms destroy their H2O2 → survive → infections
```

## Catalase-positive organisms in CGD
**S. aureus**, **Aspergillus**, Serratia, Burkholderia cepacia, Nocardia, Klebsiella, Candida.

## Tests
| Test | CGD |
|---|---|
| **DHR flow cytometry** | **No fluorescence** (best) |
| NBT test | Stays yellow (no blue) |

**Treatment**: co-trimoxazole + itraconazole prophylaxis, **IFN-γ**, stem cell transplant.

> No oxidative burst + catalase-positive infections = NADPH oxidase (CGD).', '{"0": "Myeloperoxidase deficiency is common and usually mild; the oxidative burst (DHR) is present, though Candida infections may occur.\n\n**Would be correct if** he had **mild recurrent Candida** infections and DHR testing showed a **normal** burst.", "2": "Superoxide dismutase converts superoxide to H2O2; it is not the defective enzyme in CGD.\n\n**Would be correct if** the question asked which enzyme, mutated in some **familial ALS**, protects neurons from oxidants.", "3": "Lysozyme attacks peptidoglycan in secretions; its absence does not cause CGD.\n\n**Would be correct if** the question asked which enzyme in **tears and saliva** breaks bacterial cell walls.", "4": "ADA deficiency causes SCID with lymphocyte loss, not a phagocyte burst defect.\n\n**Would be correct if** an infant had **absent lymphocytes** and severe infections of all kinds."}'),
  ('MIC-0009', 'Microbiology', 'Immunology', 'Transplant immunology', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 35-year-old man receives a deceased-donor kidney. Within minutes of restoring blood flow, the kidney turns mottled and cyanotic in theatre and stops producing urine. Which process is responsible?', '["Hyperacute rejection from preformed recipient antibodies", "Acute cellular rejection by recipient T cells", "Chronic rejection with vascular intimal fibrosis", "Graft-versus-host disease", "Calcineurin inhibitor toxicity"]', 0, 0, '**Hyperacute rejection** occurs within **minutes to hours**. The recipient already has **preformed antibodies** against donor **ABO** or **HLA** antigens (from pregnancy, transfusion or a previous transplant). They bind the graft endothelium, activate **complement**, and cause thrombosis and ischaemic necrosis (**type II hypersensitivity**). It is prevented by **ABO matching and a crossmatch**.

## Types of graft rejection
| Type | Timing | Mechanism | Pathology |
|---|---|---|---|
| **Hyperacute** | **Minutes–hours** | **Preformed antibodies** (ABO, HLA) | Thrombosis, necrosis |
| **Acute** | **Weeks–months** | **T cells** (cellular) and/or new antibodies | Lymphocyte infiltrate, vasculitis; **reversible** with immunosuppression |
| **Chronic** | **Months–years** | T cells + antibodies | **Intimal fibrosis**, vessel narrowing, interstitial fibrosis |
| **GVHD** | Weeks | **Donor T cells** attack host | Skin rash, diarrhoea, jaundice (bone marrow, liver, transfused blood) |

> Graft fails within minutes = hyperacute rejection (preformed antibodies).', '{"1": "Acute cellular rejection takes days to weeks to develop.\n\n**Would be correct if** creatinine **rose 3 weeks after transplant** with lymphocytic tubulitis on biopsy.", "2": "Chronic rejection develops over months to years with gradual loss of function.\n\n**Would be correct if** function **declined slowly over 3 years** with intimal fibrosis of arteries.", "3": "GVHD occurs when donor T cells attack the host, mainly after bone marrow transplant.\n\n**Would be correct if** a **bone marrow recipient** developed rash, diarrhoea and jaundice.", "4": "Calcineurin inhibitor toxicity (ciclosporin, tacrolimus) develops after days to weeks of drug exposure.\n\n**Would be correct if** creatinine rose with **high tacrolimus levels** weeks after transplant."}'),
  ('MIC-0010', 'Microbiology', 'Immunology', 'Immunological tests', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A child has fever, cough and a recent exposure to tuberculosis. A tuberculin skin test (Mantoux) is read at 72 hours as 15 mm of induration. What type of immune response is the test measuring?', '["Immediate IgE-mediated reaction", "Delayed-type (type IV) hypersensitivity by memory T cells", "Circulating anti-mycobacterial IgG antibodies", "Complement activation by immune complexes", "Natural killer cell activity"]', 1, 1, 'The **Mantoux test** injects **purified protein derivative (PPD)** intradermally. People previously sensitised to mycobacteria have **memory Th1 cells** that recruit macrophages over **48–72 hours**, producing **induration** (type IV hypersensitivity).

## Reading the Mantoux test (induration, not redness)
| Induration | Positive in |
|---|---|
| **≥ 5 mm** | HIV, close contacts, immunosuppressed, fibrotic changes on X-ray |
| **≥ 10 mm** | Most others (e.g. children under 4, health workers, high-prevalence areas) |
| ≥ 15 mm | Everyone |

## False results
| False negative | False positive |
|---|---|
| **HIV**, steroids, malnutrition, **miliary TB**, measles, very young or old, sarcoidosis | **BCG** vaccination, non-tuberculous mycobacteria |

**IGRA** (QuantiFERON, T-SPOT) measures **IFN-γ** release to TB-specific antigens (ESAT-6, CFP-10) and is **not affected by BCG**.

Neither test distinguishes **latent from active** TB.

> Mantoux = type IV delayed hypersensitivity, read at 48–72 h.', '{"0": "An IgE reaction appears within minutes as a wheal and flare.\n\n**Would be correct if** the test were an **allergy skin prick test** read at 15 minutes.", "2": "Circulating antibodies are not measured by the Mantoux test; antibody tests for TB are unreliable.\n\n**Would be correct if** the question asked about **serological tests**, which WHO advises against for TB.", "3": "Immune complex reactions (Arthus) peak at 4–8 hours with oedema and haemorrhage.\n\n**Would be correct if** a **repeat tetanus booster** caused a painful swollen arm within hours.", "4": "NK cells kill virus-infected and tumour cells without prior sensitisation.\n\n**Would be correct if** the question asked which cells kill **cells lacking MHC class I**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0011', 'Microbiology', 'Immunology', 'Hypersensitivity', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Within 5 minutes of an intramuscular injection of ceftriaxone, a 30-year-old woman develops generalised urticaria, lip swelling, wheeze and a blood pressure of 70/40 mmHg. What is the first drug to give, and by which route?', '["Adrenaline 0.5 mg intramuscularly into the anterolateral thigh", "Chlorphenamine 10 mg intravenously", "Hydrocortisone 200 mg intravenously", "Salbutamol nebuliser", "Adrenaline 1 mg intravenously as a rapid bolus"]', 0, 0, 'This is **anaphylaxis** (type I): allergen cross-links **IgE** on **mast cells and basophils**, which release **histamine, tryptase, leukotrienes and prostaglandins**. Vasodilation and leaky capillaries cause **shock**; bronchospasm and airway oedema cause **wheeze and stridor**.

## Treatment (adult)
```flow
Call for help, remove trigger, lie flat (legs raised)
→ IM ADRENALINE 0.5 mg (0.5 mL of 1:1000) into ANTEROLATERAL THIGH
→ repeat every 5 min if no improvement
→ high-flow oxygen + IV fluid bolus (500-1000 mL)
→ refractory: adrenaline infusion by specialist
Then: antihistamine for skin symptoms, steroid not first-line
```

## Adrenaline doses (IM, 1:1000)
| Age | Dose |
|---|---|
| Adult and child > 12 y | **500 µg (0.5 mL)** |
| 6–12 y | 300 µg |
| 6 m–6 y | 150 µg |

**Adrenaline** works on α1 (vasoconstriction), β1 (cardiac output) and β2 (bronchodilation, stops mast cell release).

**Serum mast cell tryptase** (taken soon after, peaks 1–2 h) confirms the diagnosis.

> Anaphylaxis: IM adrenaline 0.5 mg in the thigh, first.', '{"1": "Antihistamines help itching and urticaria but do not reverse shock or airway obstruction.\n\n**Would be correct if** she had **urticaria alone** without airway or circulation problems.", "2": "Steroids act slowly (hours) and are not first-line in anaphylaxis.\n\n**Would be correct if** the question asked about treating **acute severe asthma** or preventing a late-phase reaction.", "3": "Salbutamol can help residual wheeze after adrenaline but does not treat shock.\n\n**Would be correct if** she had **persistent bronchospasm** after adrenaline and stable blood pressure.", "4": "IV bolus adrenaline 1 mg (1:10,000) is for **cardiac arrest**; given to a patient with a pulse it can cause arrhythmias and stroke.\n\n**Would be correct if** she had **gone into cardiac arrest**."}'),
  ('MIC-0012', 'Microbiology', 'Immunology', 'Autoimmunity', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 30-year-old woman has drooping eyelids and double vision that worsen at the end of the day, and difficulty chewing. Her symptoms improve after an injection of a short-acting anticholinesterase. Antibodies against which target cause this disease, and which hypersensitivity type is it?', '["Voltage-gated calcium channels on nerve terminals; type IV", "Myelin basic protein; type IV", "TSH receptor; type III", "Acetylcholine receptor at the neuromuscular junction; type II", "Ganglioside GM1; type III"]', 3, 3, '**Myasthenia gravis**: **IgG antibodies** against the **nicotinic acetylcholine receptor** (or MuSK) on the **postsynaptic membrane**. They block receptors, cause internalisation and **complement-mediated** damage: a **type II** hypersensitivity.

## Myasthenia vs Lambert-Eaton
| Feature | **Myasthenia gravis** | **Lambert-Eaton** |
|---|---|---|
| Antibody target | **Postsynaptic ACh receptor** | **Presynaptic voltage-gated Ca2+ channels** |
| Weakness with use | **Worsens (fatigable)** | **Improves** briefly |
| Eyes | **Ptosis, diplopia** prominent | Less common |
| Reflexes | Normal | **Reduced** |
| Autonomic | No | **Dry mouth**, constipation |
| Association | **Thymoma**, thymic hyperplasia | **Small cell lung cancer** |
| Repetitive stimulation | Decrement | **Increment** |

**Treatment**: pyridostigmine, steroids, azathioprine, **thymectomy**; crisis: IVIG or plasma exchange.

## Antibody-mediated (type II) receptor diseases
| Disease | Effect |
|---|---|
| Myasthenia gravis | **Blocks** ACh receptor |
| **Graves** | **Stimulates** TSH receptor |
| Pemphigus vulgaris | Against desmoglein 3 |

> Fatigable ptosis + antibodies to ACh receptor = myasthenia gravis (type II).', '{"0": "Antibodies to presynaptic calcium channels cause Lambert-Eaton syndrome, which is antibody-mediated (type II), not type IV.\n\n**Would be correct if** a smoker had **proximal weakness improving with exercise, dry mouth and low reflexes**.", "1": "Autoimmunity to myelin involves T cells and antibodies in multiple sclerosis, not the neuromuscular junction.\n\n**Would be correct if** she had **optic neuritis and periventricular white matter lesions**.", "2": "TSH receptor antibodies stimulate the thyroid in Graves disease (type II, not III).\n\n**Would be correct if** she had **hyperthyroidism, diffuse goitre and exophthalmos**.", "4": "Anti-GM1 antibodies are seen in multifocal motor neuropathy and some Guillain-Barré variants.\n\n**Would be correct if** she had **asymmetric weakness of the hands with conduction block** on nerve studies."}'),
  ('MIC-0013', 'Microbiology', 'Immunology', 'Innate immunity', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A tumour cell has lost its surface MHC class I molecules, allowing it to escape cytotoxic T cells. Which cell type is best equipped to kill it, and by which mechanism?', '["CD4+ helper T cells, through direct cytotoxicity", "B cells, through antibody secretion alone", "Neutrophils, through phagocytosis", "Eosinophils, through major basic protein", "Natural killer cells, through loss of inhibitory signals and release of perforin and granzymes"]', 0, 4, '**Natural killer (NK) cells** are innate lymphocytes (**CD16+, CD56+**). They carry **inhibitory receptors (KIR)** that recognise **MHC class I**. When a cell loses MHC I (as viruses and tumours often cause), the "**missing self**" removes inhibition, and NK cells kill using **perforin and granzymes**, which trigger apoptosis.

## NK cells
| Feature | |
|---|---|
| Markers | **CD16** (Fc receptor), **CD56**; no TCR |
| Activation | **Missing MHC I**, stress ligands; **IL-12, IFN-α/β** enhance |
| Killing | **Perforin, granzyme**, Fas ligand |
| **ADCC** | CD16 binds IgG on target cells, then kills |
| Role | Early antiviral defence, tumour surveillance |
| Prior sensitisation | **Not needed** |

## Lymphocyte cytotoxicity compared
| Cell | Needs MHC? |
|---|---|
| **CD8+ T cell** | Recognises peptide **on MHC I** |
| **NK cell** | Kills when **MHC I is absent** |

> MHC I loss → NK cells kill via perforin and granzymes.', '{"0": "CD4+ helper T cells coordinate responses via cytokines and recognise MHC II, not tumour cells lacking MHC I.\n\n**Would be correct if** the question asked which cells **help B cells class-switch** or activate macrophages.", "1": "B cells make antibodies but do not directly kill tumour cells.\n\n**Would be correct if** the question asked which cells make the antibodies that **mark** targets for ADCC.", "2": "Neutrophils phagocytose bacteria and fungi; they do not target MHC-deficient tumour cells.\n\n**Would be correct if** the question asked about killing **pyogenic bacteria** in an abscess.", "3": "Eosinophils release major basic protein to damage **helminths**.\n\n**Would be correct if** the target were a **parasitic worm** coated with IgE."}'),
  ('MIC-0014', 'Microbiology', 'Immunology', 'Immunoglobulins', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A man is tested for hepatitis B. Results: HBsAg negative, anti-HBs positive, anti-HBc IgG positive, anti-HBc IgM negative. How should this be interpreted?', '["Immunity from vaccination only", "Acute hepatitis B infection", "Past infection with recovery and natural immunity", "Chronic hepatitis B infection", "Window period of acute infection"]', 2, 2, '**Anti-HBc** appears only after **natural infection** (the core antigen is not in the vaccine). **Anti-HBs** shows **immunity**. Together, with negative HBsAg and no IgM anti-HBc, they indicate **past infection that has resolved**.

## Hepatitis B serology
| Pattern | HBsAg | Anti-HBs | Anti-HBc IgM | Anti-HBc IgG |
|---|---|---|---|---|
| **Acute infection** | **+** | − | **+** | − |
| **Window period** | − | − | **+** | − |
| **Chronic infection** | **+** (> 6 months) | − | − | **+** |
| **Past infection, immune** | − | **+** | − | **+** |
| **Vaccinated** | − | **+** | − | **−** |
| Never exposed | − | − | − | − |

**HBeAg** = high replication and infectivity; **anti-HBe** = lower infectivity. **HBV DNA** measures viral load.

> Anti-HBs + anti-HBc IgG, no HBsAg = recovered past infection.', '{"0": "Vaccination produces anti-HBs only; anti-HBc stays negative.\n\n**Would be correct if** **anti-HBc were negative** with a positive anti-HBs.", "1": "Acute infection shows a positive HBsAg and IgM anti-HBc.\n\n**Would be correct if** **HBsAg and IgM anti-HBc were positive** in a jaundiced patient.", "3": "Chronic infection shows HBsAg positive for more than 6 months without anti-HBs.\n\n**Would be correct if** **HBsAg were still positive** after 6 months.", "4": "In the window period, HBsAg has gone but anti-HBs has not yet appeared; only IgM anti-HBc is positive.\n\n**Would be correct if** **IgM anti-HBc were the only positive marker**."}'),
  ('MIC-0015', 'Microbiology', 'Immunology', 'Autoimmunity', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 25-year-old man has had low back pain and stiffness for a year, worse in the morning and better with exercise. X-ray shows bilateral sacroiliitis. Which HLA antigen is most strongly associated with this condition?', '["HLA-DR4", "HLA-DR3", "HLA-B27", "HLA-DQ2", "HLA-B51"]', 2, 2, '**Ankylosing spondylitis** is a **seronegative spondyloarthropathy** strongly linked to **HLA-B27** (an MHC class I allele): **~90%** of patients carry it, compared with **~8%** of the general population.

## HLA associations
| HLA | Disease |
|---|---|
| **B27** | **Ankylosing spondylitis**, **reactive arthritis**, psoriatic arthritis, IBD-related arthritis, anterior uveitis |
| **DR4** | **Rheumatoid arthritis**, type 1 diabetes |
| **DR3** | Type 1 diabetes, **SLE**, Graves, coeliac, Addison |
| **DQ2 / DQ8** | **Coeliac disease** (DQ2/8), type 1 diabetes |
| **B51** | **Behçet disease** |
| B5701 | **Abacavir hypersensitivity** (test before use) |
| B1502 | **Carbamazepine SJS/TEN** in South and Southeast Asians |
| DR2 (DR15) | Multiple sclerosis, Goodpasture, narcolepsy |

Mnemonic for B27 ("**PAIR**"): **P**soriatic, **A**nkylosing spondylitis, **I**nflammatory bowel disease, **R**eactive arthritis.

> Inflammatory back pain + sacroiliitis = ankylosing spondylitis, HLA-B27.', '{"0": "HLA-DR4 is linked to rheumatoid arthritis, which affects small joints symmetrically, not the sacroiliac joints.\n\n**Would be correct if** she had **symmetrical small joint arthritis** with anti-CCP antibodies.", "1": "HLA-DR3 is linked to SLE, type 1 diabetes and Graves disease.\n\n**Would be correct if** a young woman had **SLE** or Graves disease.", "3": "HLA-DQ2 is linked to coeliac disease.\n\n**Would be correct if** he had **diarrhoea, iron deficiency and anti-tTG antibodies**.", "4": "HLA-B51 is linked to Behçet disease.\n\n**Would be correct if** he had **recurrent oral and genital ulcers with uveitis**."}'),
  ('MIC-0016', 'Microbiology', 'Immunology', 'Cells of the immune system', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Which cell type is the most effective antigen-presenting cell for activating naive T cells in lymph nodes?', '["Neutrophil", "Plasma cell", "Mast cell", "Dendritic cell", "Red blood cell"]', 3, 3, '**Dendritic cells** capture antigen in tissues (e.g. **Langerhans cells** in skin), mature, migrate through lymphatics to **lymph nodes**, and present peptides on **MHC I and II** with strong **co-stimulation (B7 = CD80/86)**. They are the only APCs that reliably prime **naive** T cells.

## Two-signal activation of T cells
| Signal | Molecules | Without it |
|---|---|---|
| **1** | **TCR** binds peptide-MHC (+ CD4/CD8) | No activation |
| **2** | **CD28** (T cell) binds **B7** (APC) | **Anergy** (tolerance) |

**Drugs**: **abatacept** (CTLA-4-Ig) blocks B7, used in rheumatoid arthritis. **CTLA-4 and PD-1 inhibitors** (ipilimumab, nivolumab) release brakes to treat cancer.

## Professional APCs
| APC | Main role |
|---|---|
| **Dendritic cells** | **Prime naive T cells** |
| Macrophages | Present to effector T cells; phagocytosis |
| B cells | Present to helper T cells for antibody help |

> Dendritic cells prime naive T cells.', '{"0": "Neutrophils phagocytose and kill bacteria but are poor antigen-presenting cells.\n\n**Would be correct if** the question asked which cell **arrives first** at a site of acute bacterial inflammation.", "1": "Plasma cells are terminally differentiated B cells that secrete antibody and do not present antigen.\n\n**Would be correct if** the question asked which cell **secretes large amounts of immunoglobulin**.", "2": "Mast cells release histamine in type I hypersensitivity.\n\n**Would be correct if** the question asked which cell **degranulates** in anaphylaxis.", "4": "Red blood cells lack MHC molecules and cannot present antigen.\n\n**Would be correct if** the question asked which cells **lack MHC class I**."}'),
  ('MIC-0017', 'Microbiology', 'Immunology', 'Immune response', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A health worker receives three doses of hepatitis B vaccine. Compared with the first dose, the response to the booster dose shows a faster rise, a higher peak and predominantly IgG antibodies of higher affinity. What explains this?', '["Increased production of IgM by naive B cells", "Activation of complement by the vaccine", "Innate immune memory in neutrophils", "Memory B and T cells with class switching and affinity maturation", "Passive transfer of antibodies"]', 3, 3, 'The **primary response** is slow (lag ~1–2 weeks), low and mostly **IgM**. It also creates **memory B and T cells**. On re-exposure, the **secondary (anamnestic) response** is **faster, larger, longer-lasting** and mainly **IgG** with **higher affinity**.

## How the secondary response improves
| Process | Where | Effect |
|---|---|---|
| **Class switching** | Germinal centre (needs **CD40-CD40L** and cytokines) | IgM → **IgG, IgA, IgE** |
| **Affinity maturation** | Germinal centre (somatic hypermutation + selection) | Higher-affinity antibody |
| **Memory cells** | Long-lived | Faster, stronger response |

## Primary vs secondary response
| Feature | Primary | **Secondary** |
|---|---|---|
| Lag | 7–14 days | **1–3 days** |
| Peak | Low | **High** |
| Main antibody | **IgM** | **IgG** |
| Affinity | Lower | **Higher** |

**Hyper-IgM syndrome** (CD40L defect): cannot class switch, so high IgM with low IgG, IgA, IgE.

> Boosters work through memory cells, class switching and affinity maturation.', '{"0": "IgM from naive B cells dominates the **primary** response, not the booster response.\n\n**Would be correct if** the question asked about the **first** exposure to an antigen.", "1": "Complement aids antibody function but does not create memory.\n\n**Would be correct if** the question asked how **IgM-coated** bacteria are lysed.", "2": "Neutrophils have no antigen-specific memory.\n\n**Would be correct if** the question asked about **trained innate immunity**, a modest non-specific effect (e.g. after BCG).", "4": "Passive transfer gives immediate but short protection without memory.\n\n**Would be correct if** the health worker received **hepatitis B immunoglobulin** after a needle-stick injury."}'),
  ('MIC-0018', 'Microbiology', 'Immunology', 'Cytokines', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A patient with severe rheumatoid arthritis is started on infliximab. Before treatment, she is screened with an interferon-γ release assay and chest X-ray. Why?', '["Infliximab directly infects macrophages with mycobacteria", "Infliximab raises IFN-γ and causes false-positive tests", "Blocking TNF-α impairs granuloma maintenance and can reactivate latent tuberculosis", "TNF-α blockers cause pulmonary fibrosis", "Infliximab activates complement against lung tissue"]', 2, 2, '**TNF-α** (with IFN-γ) is essential to form and **maintain granulomas** that wall off **latent M. tuberculosis**. Blocking it (**infliximab, adalimumab, etanercept**) can let granulomas break down and **reactivate TB**, often extrapulmonary or disseminated.

## Key cytokines
| Cytokine | Source | Actions |
|---|---|---|
| **TNF-α** | Macrophages | Fever, **cachexia**, septic shock, **granuloma maintenance**, endothelial activation |
| **IL-1** | Macrophages | Fever (pyrogen), acute phase |
| **IL-6** | Macrophages | **Acute phase proteins** (CRP), fever |
| **IL-8** | Macrophages | **Neutrophil chemotaxis** |
| **IL-12** | Macrophages, DCs | **Th1** differentiation, NK activation |
| **IFN-γ** | Th1, NK | **Macrophage activation**, MHC ↑ |
| IL-2 | T cells | T-cell proliferation |
| IL-4 | Th2 | IgE switch, Th2 |
| IL-5 | Th2 | Eosinophils |
| IL-10 | Treg | Anti-inflammatory |

"**Hot T-bone stEAK**": IL-1 fever (**hot**), IL-2 **T** cells, IL-3 **bone** marrow, IL-4 Ig**E**, IL-5 Ig**A** and eosinophils, IL-6 a**K**ute phase.

> Anti-TNF can reactivate latent TB: screen and treat first.', '{"0": "Infliximab is a monoclonal antibody, not an infectious agent.\n\n**Would be correct if** the question asked about **BCG instillation** for bladder cancer, which can rarely cause BCG infection.", "1": "Infliximab does not raise IFN-γ; IGRAs can be falsely negative in immunosuppressed patients, not falsely positive.\n\n**Would be correct if** the question asked why IGRA may be **falsely negative** in patients on steroids.", "3": "Pulmonary fibrosis is linked to methotrexate, amiodarone and bleomycin rather than anti-TNF screening.\n\n**Would be correct if** the drug were **methotrexate** causing pneumonitis.", "4": "Infliximab does not attack lung tissue via complement.\n\n**Would be correct if** the question asked about **Goodpasture syndrome**, where antibodies bind alveolar basement membrane."}'),
  ('MIC-0019', 'Microbiology', 'Immunology', 'Primary immunodeficiency', 'hard', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A newborn has tetany on day 2 with a calcium of 1.6 mmol/L, a cleft palate, low-set ears and a ventricular septal defect with an interrupted aortic arch. Chest X-ray shows no thymic shadow. What is the developmental basis of this condition?', '["Failure of development of the 1st pharyngeal arch", "Mutation of the common γ chain of cytokine receptors", "Absence of Bruton tyrosine kinase", "Failure of development of the 3rd and 4th pharyngeal pouches (22q11 deletion)", "Defective WAS protein in haematopoietic cells"]', 3, 3, '**DiGeorge syndrome (22q11.2 deletion)**: failure of the **3rd and 4th pharyngeal pouches**, which form the **thymus** (3rd) and **parathyroids** (3rd inferior, 4th superior).

## Features: "CATCH-22"
| Letter | Feature |
|---|---|
| **C** | **Cardiac** defects (conotruncal: interrupted aortic arch, truncus arteriosus, tetralogy of Fallot) |
| **A** | **Abnormal facies** (low-set ears, small jaw) |
| **T** | **Thymic hypoplasia** → T-cell deficiency (viral, fungal infections) |
| **C** | **Cleft palate** |
| **H** | **Hypocalcaemia** (absent parathyroids) → tetany |
| **22** | Chromosome **22q11** microdeletion (diagnose by **FISH** or microarray) |

## Primary immunodeficiencies by defect
| Disorder | Gene / defect |
|---|---|
| **DiGeorge** | 22q11 (thymus) |
| X-linked SCID | **IL-2Rγ (common γ chain)** |
| Bruton | **BTK** |
| **Wiskott-Aldrich** | **WAS** (X-linked): eczema, thrombocytopenia (small platelets), infections |
| Ataxia telangiectasia | **ATM** |

Give **irradiated** blood products to avoid GVHD.

> Tetany + conotruncal heart defect + absent thymus = DiGeorge (3rd/4th pouches).', '{"0": "First arch failure causes Treacher Collins or Pierre Robin features (jaw, ear ossicles), not thymic or parathyroid loss.\n\n**Would be correct if** the baby had **mandibular hypoplasia and malformed ears** with normal calcium and thymus.", "1": "Common γ chain mutation causes X-linked SCID with absent T and NK cells, but no heart defects or hypocalcaemia.\n\n**Would be correct if** a boy had **severe infections and absent T cells** with no dysmorphism.", "2": "BTK deficiency causes absent B cells with infections after 6 months, not neonatal tetany.\n\n**Would be correct if** a **boy aged 9 months** had recurrent bacterial infections and no B cells.", "4": "WAS mutation causes Wiskott-Aldrich syndrome: eczema, thrombocytopenia with small platelets and infections.\n\n**Would be correct if** a boy had **eczema, bloody diarrhoea and small platelets**."}'),
  ('MIC-0020', 'Microbiology', 'Immunology', 'Immunological tests', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A blood bank tests a mother''s serum for antibodies against red cell antigens that could harm her Rh-positive fetus. The test incubates her serum with reagent red cells and then adds anti-human globulin. What is this test?', '["Direct antiglobulin (Coombs) test", "Enzyme-linked immunosorbent assay", "Immunofluorescence on tissue", "Complement fixation test", "Indirect antiglobulin (Coombs) test"]', 0, 4, 'The **indirect antiglobulin test (IAT)** detects **free antibodies in serum**. Patient serum is mixed with **reagent red cells**; if antibodies are present they coat the cells, and **anti-human globulin** causes agglutination. It is used for **antenatal antibody screening** and **crossmatching**.

## Coombs tests
| | **Direct (DAT)** | **Indirect (IAT)** |
|---|---|---|
| Detects | Antibody or complement **already on the patient''s red cells** | **Free antibody in serum** |
| Sample | Patient red cells | Patient serum + reagent red cells |
| Uses | **Autoimmune haemolytic anaemia**, **haemolytic disease of the newborn** (baby''s cells), **haemolytic transfusion reaction** | **Antenatal screening**, **crossmatch** |

**Rh prevention**: give **anti-D immunoglobulin** to Rh-negative mothers at 28 weeks and within **72 hours** of delivery of an Rh-positive baby or any sensitising event.

> Free antibody in serum = indirect Coombs; antibody on cells = direct.', '{"0": "The direct test looks for antibody already coating red cells, such as the baby''s cells after birth.\n\n**Would be correct if** the lab tested the **newborn''s red cells** for maternal antibody.", "1": "ELISA detects antigen or antibody in fluid using enzyme-linked reagents, not red cell agglutination.\n\n**Would be correct if** the question asked about screening blood for **HIV antibodies**.", "2": "Immunofluorescence on tissue detects antibodies or complement in biopsy specimens.\n\n**Would be correct if** a kidney biopsy showed **linear IgG** along the basement membrane in Goodpasture disease.", "3": "Complement fixation is an older serology method for some infections.\n\n**Would be correct if** the question asked about older serological diagnosis of **Q fever** or **syphilis (Wassermann)**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Microbiology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'MIC-0001' AND 'MIC-0020';

INSERT INTO question_counters (prefix, n) VALUES ('MIC', 20) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 20);
