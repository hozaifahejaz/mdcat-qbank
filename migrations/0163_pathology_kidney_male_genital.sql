-- PGET Paper I and FCPS Part 1: Pathology, Systemic pathology, 20 questions (PAT-0161 to PAT-0180).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0161', 'Pathology', 'Systemic pathology', 'Minimal change disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 4-year-old boy has generalised oedema and heavy proteinuria after a cold. Light microscopy of the kidney is normal. Which finding on electron microscopy is characteristic?', '["Subepithelial immune complex humps", "Diffuse effacement (fusion) of podocyte foot processes", "Subepithelial spikes and dome deposits", "Mesangial IgA deposits", "Splitting of the glomerular basement membrane (basket weave)"]', 1, 1, '**Minimal change disease** is the most common cause of **nephrotic syndrome in children**. Light microscopy is **normal**; immunofluorescence is negative; EM shows **effacement of podocyte foot processes**. Loss of negative charge allows **selective proteinuria** (mainly albumin). It responds well to **steroids**. Triggers: infections, vaccination, NSAIDs, **Hodgkin lymphoma**.

## Nephrotic syndrome (> 3.5 g/day protein, low albumin, oedema, hyperlipidaemia, hypercoagulability)
| Disease | Key finding | Associations |
|---|---|---|
| **Minimal change** | Normal LM, **foot process effacement** | **Children**, Hodgkin, NSAIDs |
| **FSGS** | **Segmental sclerosis** of some glomeruli | **HIV**, heroin, obesity, sickle cell; **most common in adults** in many populations; steroid-resistant |
| **Membranous** | Thick GBM, **subepithelial spikes and domes**, **anti-PLA2R** | **Adults**; SLE, HBV, solid tumours, drugs (NSAIDs, penicillamine) |
| **Diabetic** | **Kimmelstiel-Wilson nodules**, thick GBM | Diabetes |
| **Amyloid** | Congo red | Myeloma, chronic inflammation |

Hypercoagulability: urinary loss of **antithrombin III** → renal vein thrombosis.

> Child + nephrotic + normal LM + foot process effacement = minimal change.', '{"0": "Subepithelial humps are **post-streptococcal GN** (nephritic).\n\n**Would be correct if** the child had **haematuria and hypertension** 2 weeks after a sore throat.", "2": "Spikes and domes are **membranous nephropathy**, mostly in adults.\n\n**Would be correct if** an **adult** had nephrotic syndrome with anti-PLA2R antibodies.", "3": "Mesangial IgA deposits mean **IgA nephropathy**, with haematuria.\n\n**Would be correct if** a young man had **visible haematuria** 1–2 days after an upper respiratory infection.", "4": "Basket-weave GBM splitting is **Alport syndrome**.\n\n**Would be correct if** a boy had haematuria, **sensorineural deafness** and lens abnormalities."}'),
  ('PAT-0162', 'Pathology', 'Systemic pathology', 'Post-streptococcal glomerulonephritis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'Two weeks after impetigo, a 7-year-old has cola-coloured urine, periorbital oedema and hypertension. Serum C3 is low. What is seen on immunofluorescence and electron microscopy?', '["Linear IgG along the GBM", "No immune deposits (pauci-immune)", "Mesangial IgA only", "Normal findings with podocyte effacement", "Granular IgG and C3 (''lumpy-bumpy'') with subepithelial humps"]', 0, 4, '**Post-streptococcal GN** follows **group A strep** pharyngitis (1–3 weeks) or **skin infection** (3–6 weeks) with nephritogenic strains. **Immune complexes** (type III) deposit → **complement activation** (C3 ↓).

## Findings
| Test | Finding |
|---|---|
| LM | **Enlarged hypercellular** glomeruli, neutrophils |
| IF | **Granular** ("lumpy-bumpy") IgG, IgM, **C3** |
| EM | **Subepithelial humps** |
| Blood | **↓ C3**, ↑ **ASO**, anti-DNase B |

Children usually recover; adults may progress to RPGN.

## Nephritic syndrome (haematuria with red cell casts, hypertension, oliguria, mild proteinuria)
| Disease | Clue |
|---|---|
| **PSGN** | After strep, low C3, subepithelial humps |
| **IgA nephropathy** | **1–2 days** after infection (synpharyngitic), mesangial IgA |
| **RPGN** | **Crescents**: anti-GBM (linear), immune complex (granular), **pauci-immune** (ANCA) |
| **MPGN** | **Tram-track** GBM; HCV, C3 nephritic factor |
| **Alport** | Type IV collagen, deafness |

> Haematuria 2 weeks after strep + low C3 + subepithelial humps = PSGN.', '{"0": "Linear IgG is **anti-GBM** (Goodpasture).\n\n**Would be correct if** a young man had **haemoptysis** and rapidly progressive renal failure.", "1": "Pauci-immune means ANCA-associated vasculitis.\n\n**Would be correct if** the patient had **c-ANCA or p-ANCA** with crescentic GN.", "2": "Mesangial IgA is IgA nephropathy, with normal C3.\n\n**Would be correct if** haematuria began **1–2 days** after a sore throat with **normal C3**.", "3": "Podocyte effacement with normal findings is minimal change disease.\n\n**Would be correct if** the child had **nephrotic** oedema without haematuria or hypertension."}'),
  ('PAT-0163', 'Pathology', 'Systemic pathology', 'Rapidly progressive glomerulonephritis', 'hard', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A patient with sinusitis, haemoptysis and rapidly rising creatinine has a kidney biopsy showing crescents in most glomeruli with little immunoglobulin or complement on immunofluorescence. Which antibody is most likely positive?', '["Anti-GBM", "Anti-dsDNA", "c-ANCA (anti-proteinase 3)", "Anti-streptolysin O", "Anti-PLA2R"]', 2, 2, '**RPGN** = loss of kidney function over **days to weeks** with **crescents** (proliferating parietal epithelial cells, macrophages and fibrin in Bowman space).

## Types of RPGN by immunofluorescence
| Type | IF pattern | Diseases |
|---|---|---|
| **I: anti-GBM** | **Linear** IgG | **Goodpasture** (lung + kidney), anti-GBM disease |
| **II: immune complex** | **Granular** | PSGN, **SLE**, IgA, HSP |
| **III: pauci-immune** | **Little or none** | **Granulomatosis with polyangiitis** (**c-ANCA / PR3**), **microscopic polyangiitis** (**p-ANCA / MPO**), EGPA |

**GPA**: upper respiratory tract (**sinusitis**, saddle nose, nasal ulcers), lungs (nodules, haemoptysis), kidneys; **necrotising granulomas**. Treatment: steroids + cyclophosphamide or rituximab.

> Sinus + lungs + crescentic GN + pauci-immune = GPA (c-ANCA).', '{"0": "Anti-GBM disease gives **linear** IgG, not pauci-immune staining, and spares the sinuses.\n\n**Would be correct if** immunofluorescence showed **linear IgG** along the GBM.", "1": "Anti-dsDNA means lupus nephritis, with granular deposits (full house).\n\n**Would be correct if** a young woman with a **malar rash** had full-house immunofluorescence.", "3": "ASO indicates recent strep infection (PSGN), with granular deposits.\n\n**Would be correct if** a child had **haematuria after a sore throat** with low C3.", "4": "Anti-PLA2R is the marker of membranous nephropathy (nephrotic).\n\n**Would be correct if** an adult had **nephrotic syndrome** with subepithelial spikes."}'),
  ('PAT-0164', 'Pathology', 'Systemic pathology', 'IgA nephropathy', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 22-year-old man has visible haematuria one day after starting a sore throat. This has happened twice before. Complement levels are normal. What is the diagnosis?', '["Post-streptococcal glomerulonephritis", "Minimal change disease", "Alport syndrome", "IgA nephropathy (Berger disease)", "Renal cell carcinoma"]', 3, 3, '**IgA nephropathy** is the **most common glomerulonephritis worldwide**. **Mesangial IgA** deposits (abnormal galactose-deficient IgA1 and antibodies against it). Haematuria appears **within 1–2 days** of a mucosal infection (**synpharyngitic**), recurs, and **C3 is normal**. About 20–40% slowly progress to renal failure.

**IgA vasculitis (Henoch-Schönlein purpura)** is the systemic form: children with **palpable purpura** on buttocks and legs, arthritis, abdominal pain (intussusception risk) and IgA nephritis.

## IgA nephropathy versus PSGN
| | IgA nephropathy | PSGN |
|---|---|---|
| Timing | **1–2 days** after infection | **1–3 weeks** after |
| C3 | **Normal** | **Low** |
| Deposits | **Mesangial IgA** | Subepithelial humps |
| Age | Young adults | Children |

> Haematuria 1–2 days after sore throat + normal C3 = IgA nephropathy.', '{"0": "PSGN appears 1–3 weeks after infection with low C3.\n\n**Would be correct if** haematuria began **2 weeks later** with low C3 and raised ASO.", "1": "Minimal change disease causes nephrotic syndrome, not haematuria.\n\n**Would be correct if** a child had **heavy proteinuria and oedema** without haematuria.", "2": "Alport syndrome gives persistent haematuria with deafness and eye problems.\n\n**Would be correct if** the patient had **hearing loss** and a family history of renal failure.", "4": "RCC causes haematuria in older adults, not linked to sore throats.\n\n**Would be correct if** a **60-year-old smoker** had painless haematuria and a renal mass."}'),
  ('PAT-0165', 'Pathology', 'Systemic pathology', 'Diabetic nephropathy', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A man with 20 years of poorly controlled type 1 diabetes has proteinuria. Kidney biopsy shows nodular PAS-positive mesangial lesions and hyaline thickening of both afferent and efferent arterioles. What are the nodules called?', '["Wire loops", "Crescents", "Tram tracks", "Kimmelstiel-Wilson nodules", "Aschoff nodules"]', 3, 3, '**Diabetic nephropathy** is the **leading cause of end-stage renal disease**.

## Changes
| Change | Detail |
|---|---|
| Early | **Hyperfiltration** (↑ GFR), **microalbuminuria** |
| GBM | **Diffuse thickening** |
| Mesangium | **Diffuse** expansion, then **nodular glomerulosclerosis (Kimmelstiel-Wilson)** |
| Arterioles | **Hyaline arteriolosclerosis** of **both afferent and efferent** (efferent is typical of diabetes) |
| Other | **Papillary necrosis**, pyelonephritis |

**Non-enzymatic glycation** of proteins thickens the GBM. Efferent arteriolar sclerosis raises glomerular pressure. **ACE inhibitors / ARBs** reduce intraglomerular pressure and slow progression; **SGLT2 inhibitors** also protect.

## Other glomerular terms
| Term | Disease |
|---|---|
| **Wire loops** | **Lupus nephritis** (subendothelial deposits) |
| **Crescents** | RPGN |
| **Tram tracks** | MPGN |

> Diabetes: Kimmelstiel-Wilson nodules + afferent and efferent hyalinosis.', '{"0": "Wire loops are thickened capillary walls from subendothelial deposits in **lupus**.\n\n**Would be correct if** a woman with **SLE** had diffuse proliferative GN.", "1": "Crescents fill Bowman space in RPGN.\n\n**Would be correct if** creatinine rose over **days** with crescents in most glomeruli.", "2": "Tram tracks are GBM splitting in MPGN.\n\n**Would be correct if** a patient with **hepatitis C** had a double-contoured GBM.", "4": "Aschoff nodules occur in the heart in rheumatic fever.\n\n**Would be correct if** the question asked about **rheumatic myocarditis**."}'),
  ('PAT-0166', 'Pathology', 'Systemic pathology', 'Acute tubular injury', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'After prolonged hypotension during surgery, a patient becomes oliguric. Urine contains muddy brown granular casts, and the fractional excretion of sodium is above 2%. What is the cause?', '["Prerenal azotaemia", "Acute interstitial nephritis", "Post-renal obstruction", "Rapidly progressive glomerulonephritis", "Acute tubular necrosis"]', 0, 4, '**Acute tubular necrosis (ATN)** is the most common cause of **intrinsic acute kidney injury**. Tubular cells die from **ischaemia** (hypotension, shock, surgery) or **toxins** (aminoglycosides, contrast, myoglobin from rhabdomyolysis, cisplatin, ethylene glycol). Dead cells form **muddy brown granular casts** and block tubules.

**Most vulnerable segments**: **proximal straight tubule** and **thick ascending limb** (in the poorly oxygenated medulla).

## AKI types
| | **Prerenal** | **ATN** | Post-renal |
|---|---|---|---|
| Urine Na | **< 20** | **> 40** | > 40 |
| **FeNa** | **< 1%** | **> 2%** | > 2% (late) |
| BUN:creatinine | **> 20** | < 15 | Variable |
| Urine osmolality | **> 500** (concentrated) | < 350 | < 350 |
| Casts | Hyaline | **Muddy brown** | — |

**Phases of ATN**: initiation → **oliguric** (hyperkalaemia, acidosis) → **polyuric** recovery (hypokalaemia risk) → recovery.

## Casts
| Cast | Meaning |
|---|---|
| **Red cell** | Glomerulonephritis |
| **White cell** | **Pyelonephritis**, interstitial nephritis |
| **Muddy brown** | **ATN** |
| **Waxy** | Chronic kidney disease |
| **Fatty (Maltese cross)** | Nephrotic |

> Muddy brown casts + FeNa > 2% = ATN.', '{"0": "Prerenal azotaemia has FeNa < 1% and bland urine.\n\n**Would be correct if** the patient were **dehydrated** with concentrated urine and FeNa < 1%.", "1": "Interstitial nephritis gives white cell casts, eosinophils, fever, rash.\n\n**Would be correct if** AKI followed **a new drug** (penicillin, NSAID, PPI) with rash and eosinophiluria.", "2": "Obstruction causes hydronephrosis on ultrasound.\n\n**Would be correct if** an elderly man with **BPH** had a distended bladder and bilateral hydronephrosis.", "3": "RPGN shows red cell casts and crescents.\n\n**Would be correct if** urine showed **red cell casts** and the patient was ANCA positive."}'),
  ('PAT-0167', 'Pathology', 'Systemic pathology', 'Pyelonephritis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A young woman has fever, loin pain and dysuria. Urine contains white cell casts. What is the most common route of infection, and which organism is usual?', '["Haematogenous spread; Staphylococcus aureus", "Lymphatic spread; Mycobacterium tuberculosis", "Direct spread from the bowel; Bacteroides", "Ascending infection from the bladder; Escherichia coli", "Ascending infection; Neisseria gonorrhoeae"]', 3, 3, '**Acute pyelonephritis** is usually **ascending**: bacteria from bowel flora colonise the perineum → urethra → bladder → up the ureters (especially with **vesicoureteric reflux** or obstruction). ***E. coli*** (with **P fimbriae**) causes ~80%. Others: *Proteus*, *Klebsiella*, *Enterococcus*.

**Haematogenous** spread is less common (Staph aureus in sepsis, endocarditis).

**White cell casts** prove kidney (not just bladder) inflammation. Neutrophils fill tubules and interstitium, sparing glomeruli.

## Risk factors
Female (short urethra), **pregnancy**, **obstruction** (stones, BPH), **reflux**, diabetes, catheters, immunosuppression.

**Chronic pyelonephritis**: coarse asymmetric **corticomedullary scars** with blunted calyces; tubules full of colloid casts (**thyroidisation**).

**Xanthogranulomatous**: foamy macrophages, *Proteus*, staghorn stones.

> Pyelonephritis: ascending E. coli; white cell casts.', '{"0": "Haematogenous spread is less common and usually from Staph aureus bacteraemia.\n\n**Would be correct if** an **IV drug user** with endocarditis developed renal abscesses.", "1": "Renal TB spreads by blood, not lymph, and presents with sterile pyuria.\n\n**Would be correct if** the patient had **sterile pyuria**, haematuria and calcified kidney lesions.", "2": "Direct bowel spread is rare (fistula).\n\n**Would be correct if** a patient with **Crohn disease** had a colovesical fistula with pneumaturia.", "4": "Gonorrhoea causes urethritis, not pyelonephritis.\n\n**Would be correct if** a man had **purulent urethral discharge** with gram-negative diplococci."}'),
  ('PAT-0168', 'Pathology', 'Systemic pathology', 'Polycystic kidney disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 40-year-old has hypertension, haematuria and both kidneys hugely enlarged with many cysts. His father died of a subarachnoid haemorrhage. Which gene is most likely mutated?', '["PKHD1 (fibrocystin)", "VHL", "WT1", "PKD1 (polycystin-1)", "COL4A5"]', 3, 3, '**Autosomal dominant polycystic kidney disease (ADPKD)**: **PKD1** (chromosome 16, ~85%, more severe) or **PKD2** (chromosome 4). Polycystins on primary **cilia** sense flow; their loss lets tubule cells proliferate and secrete fluid into cysts. **Bilateral** large cystic kidneys, presenting in **adults** with pain, haematuria, hypertension, infections, stones and **renal failure** (~50% by 60).

## Extrarenal features
| Feature | |
|---|---|
| **Berry aneurysms** → **subarachnoid haemorrhage** | ~10% |
| **Liver cysts** (most common extrarenal) | |
| **Mitral valve prolapse** | |
| Colonic diverticula, hernias | |

## Compare
| | **ADPKD** | **ARPKD** |
|---|---|---|
| Gene | PKD1/PKD2 | **PKHD1** (fibrocystin) |
| Age | Adults | **Infants** (Potter sequence, oligohydramnios) |
| Liver | Cysts | **Congenital hepatic fibrosis**, portal hypertension |

> Big cystic kidneys + berry aneurysm = ADPKD (PKD1).', '{"0": "PKHD1 causes **autosomal recessive** PKD in infants.\n\n**Would be correct if** a **newborn** had huge kidneys, oligohydramnios and hepatic fibrosis.", "1": "VHL causes renal cysts and **clear cell carcinoma** with haemangioblastomas.\n\n**Would be correct if** the patient had **cerebellar haemangioblastoma** and retinal angiomas.", "2": "WT1 is linked to Wilms tumour.\n\n**Would be correct if** a child had **Wilms tumour with aniridia**.", "4": "COL4A5 causes X-linked Alport syndrome.\n\n**Would be correct if** a boy had haematuria and **deafness**."}'),
  ('PAT-0169', 'Pathology', 'Systemic pathology', 'Renal cell carcinoma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 60-year-old smoker has haematuria, flank pain and a palpable flank mass. Haemoglobin is high. Histology shows nests of cells with clear cytoplasm in a delicate vascular network. Which gene is classically lost?', '["WT1 on chromosome 11p", "TP53 on chromosome 17p", "VHL on chromosome 3p", "RB on chromosome 13q", "APC on chromosome 5q"]', 2, 2, '**Clear cell RCC** (most common type, ~70%) arises from **proximal tubule** cells. **Loss of VHL (3p)** stabilises **HIF**, raising **VEGF** (very vascular tumour) and **EPO** (polycythaemia). Cells are clear because of **lipid and glycogen**.

## Clues
| Feature | |
|---|---|
| Classic triad (uncommon) | **Haematuria, flank pain, mass** |
| Risk factors | **Smoking**, obesity, hypertension, dialysis-related cysts, **VHL disease** |
| Spread | **Renal vein → IVC**, haematogenous to **lung** (cannonball) and **bone** |
| Paraneoplastic | **EPO** (polycythaemia), **PTHrP** (hypercalcaemia), renin, ACTH |
| Left varicocele | Left renal vein obstruction |

## Other renal tumours
| Tumour | Feature |
|---|---|
| Papillary RCC | **MET** (hereditary), trisomy 7, 17 |
| Chromophobe | Plump cells, perinuclear halo |
| **Oncocytoma** | Benign, **central scar**, mitochondria-rich |
| **Angiomyolipoma** | **Tuberous sclerosis** |

> Clear cell RCC: VHL (3p) → HIF ↑ → VEGF, EPO.', '{"0": "WT1 is linked to **Wilms tumour** in children.\n\n**Would be correct if** a **3-year-old** had a large renal mass with WAGR features.", "1": "TP53 is mutated in many cancers but is not the classic RCC gene.\n\n**Would be correct if** the patient had **Li-Fraumeni** syndrome.", "3": "RB is linked to retinoblastoma and osteosarcoma.\n\n**Would be correct if** a child had **bilateral retinoblastoma**.", "4": "APC is linked to colon cancer.\n\n**Would be correct if** a patient had **FAP**."}'),
  ('PAT-0170', 'Pathology', 'Systemic pathology', 'Bladder tumours', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A farmer from an area with schistosomiasis develops a bladder tumour. Which type is most strongly linked to Schistosoma haematobium?', '["Urothelial (transitional cell) carcinoma", "Squamous cell carcinoma", "Adenocarcinoma of the urachus", "Rhabdomyosarcoma", "Small cell carcinoma"]', 1, 1, 'Chronic irritation by ***Schistosoma haematobium*** eggs causes **squamous metaplasia** of the bladder → **squamous cell carcinoma**. Other irritants: **chronic catheters**, **bladder stones**, chronic cystitis.

## Bladder tumours
| Type | Risk factors |
|---|---|
| **Urothelial carcinoma** (> 90%) | **Smoking** (most important), **aromatic amines** (aniline dyes, rubber), **cyclophosphamide** (acrolein), **phenacetin** |
| **Squamous cell** | ***Schistosoma***, chronic irritation |
| **Adenocarcinoma** | **Urachal** remnant (dome), bladder exstrophy |
| **Embryonal rhabdomyosarcoma** | Children (sarcoma botryoides) |

**Urothelial carcinoma**: painless haematuria; **field effect** → multifocal and recurrent; two pathways: papillary low-grade (FGFR3) and flat CIS → invasive (TP53).

> Schistosoma → bladder SCC; smoking → urothelial carcinoma.', '{"0": "Urothelial carcinoma is the most common type overall but is linked mainly to smoking and dyes.\n\n**Would be correct if** a **smoker** or dye worker had painless haematuria.", "2": "Urachal adenocarcinoma arises at the bladder dome.\n\n**Would be correct if** a tumour at the **dome** of the bladder produced mucus in the urine.", "3": "Rhabdomyosarcoma occurs in children.\n\n**Would be correct if** a **young child** had a grape-like mass in the bladder.", "4": "Small cell carcinoma of the bladder is rare and aggressive.\n\n**Would be correct if** biopsy showed **neuroendocrine** small cells."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0171', 'Pathology', 'Systemic pathology', 'Kidney stones', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A woman with recurrent Proteus urinary infections has a large branching stone filling her renal pelvis and calyces. What is the stone made of, and why does it form?', '["Magnesium ammonium phosphate (struvite); urease splits urea to ammonia, making urine alkaline", "Calcium oxalate; hypercalciuria", "Uric acid; acidic urine from gout", "Cystine; defective amino acid reabsorption", "Calcium phosphate; renal tubular acidosis type 1"]', 0, 0, '**Struvite (triple phosphate)** stones form in **alkaline** urine. **Urease-producing** bacteria (***Proteus***, *Klebsiella*, *Staph saprophyticus*) split urea into **ammonia**, raising pH. They grow into large **staghorn calculi**. Treatment: remove stone + treat infection.

## Kidney stones
| Stone | % | Urine pH | Causes | X-ray |
|---|---|---|---|---|
| **Calcium oxalate** | **Most common** (~75%) | Any | **Hypercalciuria**, hyperoxaluria (**Crohn**, ethylene glycol, vitamin C), low citrate, dehydration | Opaque; envelope or dumbbell crystals |
| Calcium phosphate | | **Alkaline** | **RTA type 1**, hyperparathyroidism | Opaque |
| **Struvite** | ~15% | **Alkaline** | **Urease bacteria** | Opaque; **staghorn**; coffin-lid crystals |
| **Uric acid** | ~5% | **Acidic** | **Gout**, **tumour lysis**, myeloproliferative | **Radiolucent** (CT visible) |
| **Cystine** | ~1% | Acidic | **Cystinuria** (COLA transporter defect) | Faint; **hexagonal** crystals |

> Proteus + staghorn = struvite (alkaline urine).', '{"1": "Calcium oxalate stones are the most common overall but are not typically staghorn from infection.\n\n**Would be correct if** a patient with **idiopathic hypercalciuria** passed small opaque stones.", "2": "Uric acid stones form in acidic urine and are radiolucent.\n\n**Would be correct if** a patient with **gout** or after chemotherapy had radiolucent stones.", "3": "Cystine stones come from an inherited transport defect.\n\n**Would be correct if** a child had recurrent stones with **hexagonal** crystals and a positive cyanide-nitroprusside test.", "4": "Calcium phosphate stones occur with alkaline urine in distal RTA.\n\n**Would be correct if** a patient had **non-anion gap acidosis** with alkaline urine and nephrocalcinosis."}'),
  ('PAT-0172', 'Pathology', 'Systemic pathology', 'Benign prostatic hyperplasia', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 70-year-old man has hesitancy, poor stream and nocturia. Rectal exam shows a smooth, rubbery, enlarged prostate. Which hormone and zone are involved?', '["Dihydrotestosterone; transition (periurethral) zone", "Testosterone; peripheral zone", "Oestrogen; central zone", "Prolactin; peripheral zone", "Cortisol; anterior fibromuscular stroma"]', 0, 0, '**BPH** is **hyperplasia** (not a precursor of cancer) of glands and stroma in the **transition zone** around the urethra, so it compresses the urethra early → **obstructive** (hesitancy, weak stream, dribbling) and **irritative** (frequency, nocturia, urgency) symptoms.

**Dihydrotestosterone (DHT)** made from testosterone by **5α-reductase** (type 2) in stromal cells drives growth.

## BPH versus prostate cancer
| | BPH | Prostate adenocarcinoma |
|---|---|---|
| Zone | **Transition** | **Peripheral** (posterior, felt on DRE) |
| DRE | **Smooth, rubbery**, enlarged | **Hard, irregular** nodule |
| Symptoms | Early urinary | Often none until advanced |
| PSA | Mildly ↑ | Often ↑ |

**Treatment**: **α1 blockers** (tamsulosin) relax smooth muscle; **5α-reductase inhibitors** (finasteride) shrink the gland.

Complications: urinary retention, UTI, stones, bladder hypertrophy and diverticula, hydronephrosis.

> BPH: DHT, transition zone, smooth enlargement.', '{"1": "The peripheral zone is where **cancer** arises.\n\n**Would be correct if** the question asked about the zone of origin of **prostate adenocarcinoma**.", "2": "Oestrogen may sensitise but is not the main driver; the central zone is rarely involved.\n\n**Would be correct if** the question asked which zone lies around the **ejaculatory ducts**.", "3": "Prolactin does not drive BPH.\n\n**Would be correct if** the question asked about **galactorrhoea** and hypogonadism from a prolactinoma.", "4": "Cortisol is not involved.\n\n**Would be correct if** the question asked about the non-glandular **anterior fibromuscular** zone, which rarely has disease."}'),
  ('PAT-0173', 'Pathology', 'Systemic pathology', 'Prostate cancer', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'An elderly man with prostate adenocarcinoma has back pain. Spine X-ray shows dense sclerotic lesions. Serum alkaline phosphatase is high. What type of bone metastasis is this?', '["Osteolytic metastasis", "Pathological fracture from osteoporosis", "Paget disease", "Osteomyelitis", "Osteoblastic metastasis"]', 0, 4, 'Prostate cancer spreads to **bone** (via **Batson vertebral venous plexus** to the lumbar spine and pelvis) and is typically **osteoblastic** (sclerotic): tumour cells release factors (endothelin-1, BMPs) that stimulate **osteoblasts** → raised **ALP**.

## Prostate cancer
| Topic | Facts |
|---|---|
| Zone | **Peripheral** |
| Grading | **Gleason score** (two most common patterns added, 2–10) / Grade groups |
| Markers | **PSA**, PSMA |
| Spread | Bone (blastic), nodes, local (seminal vesicles) |
| Treatment | Surgery, radiation, **androgen deprivation** (GnRH agonists, anti-androgens) |

## Bone metastases
| Type | Primary |
|---|---|
| **Osteoblastic** | **Prostate**, breast (some), small cell lung, carcinoid |
| **Osteolytic** | **Kidney**, **thyroid**, **myeloma**, lung, breast |
| Mixed | Breast |

> Prostate → osteoblastic bone metastases, ALP ↑.', '{"0": "Lytic metastases come from kidney, thyroid, myeloma and others.\n\n**Would be correct if** the patient had **renal cell carcinoma** with punched-out lytic bone lesions.", "1": "Osteoporosis thins bone; it does not cause dense lesions.\n\n**Would be correct if** a postmenopausal woman had a **vertebral compression fracture** with thin bones.", "2": "Paget disease causes thick, disorganised bone with very high ALP but no tumour.\n\n**Would be correct if** an elderly man had an **enlarging skull** and bowed tibia.", "3": "Osteomyelitis causes bone destruction with fever.\n\n**Would be correct if** the patient had **fever**, local tenderness and a positive blood culture."}'),
  ('PAT-0174', 'Pathology', 'Systemic pathology', 'Testicular tumours', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 32-year-old man has a painless testicular mass. Histology shows sheets of large uniform cells with clear cytoplasm and central nuclei (''fried egg'' cells), with lymphocytes in fibrous septa. AFP is normal. What is the tumour?', '["Seminoma", "Yolk sac tumour", "Embryonal carcinoma", "Choriocarcinoma", "Leydig cell tumour"]', 0, 0, '**Seminoma** is the most common **testicular germ cell tumour** (peak 30s). Large uniform cells with **clear cytoplasm** (glycogen), central nuclei (**fried egg**), **lymphocytes** in septa, sometimes granulomas. **PLAP, OCT3/4, c-KIT** positive. **AFP is never raised**; hCG may be mildly raised. Very **radio- and chemosensitive**; excellent prognosis.

## Testicular tumours
| Tumour | Features |
|---|---|
| **Seminoma** | Fried egg cells, normal AFP |
| **Embryonal carcinoma** | Painful, haemorrhagic, aggressive |
| **Yolk sac** | **Children** (most common in boys); **Schiller-Duval bodies**, **AFP ↑** |
| **Choriocarcinoma** | **hCG ↑↑**, early blood spread, gynaecomastia, hyperthyroidism |
| **Teratoma** | In adult men **malignant** (unlike ovary) |
| **Leydig cell** | Reinke crystals, androgen or oestrogen |
| **Lymphoma** | **Most common in men > 60** |

Risk: **cryptorchidism**, Klinefelter. Tumours spread to **para-aortic** nodes. Do not biopsy through the scrotum (orchidectomy via inguinal route).

> Fried egg cells + normal AFP = seminoma.', '{"1": "Yolk sac tumours raise **AFP** and show Schiller-Duval bodies.\n\n**Would be correct if** a **young boy** had a testicular mass with very high AFP.", "2": "Embryonal carcinoma is primitive, haemorrhagic and aggressive.\n\n**Would be correct if** the tumour showed **sheets of pleomorphic primitive cells** with necrosis.", "3": "Choriocarcinoma raises **hCG** very high.\n\n**Would be correct if** the man had **gynaecomastia** and very high hCG with haemorrhagic tumour.", "4": "Leydig cell tumours are sex cord-stromal, producing hormones.\n\n**Would be correct if** a **boy** had precocious puberty and a tumour with Reinke crystals."}'),
  ('PAT-0175', 'Pathology', 'Systemic pathology', 'Cryptorchidism', 'easy', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 1-year-old boy has an undescended right testis in the inguinal canal. Why is orchidopexy recommended in early childhood?', '["To prevent prostate cancer", "Because the testis will otherwise produce excess oestrogen", "To prevent hydronephrosis", "Because it causes immediate torsion in all cases", "To reduce the risk of infertility and allow examination for later testicular cancer, which is raised"]', 0, 4, '**Cryptorchidism** (undescended testis) is the most common congenital genitourinary anomaly in boys (more in **premature** babies). Most descend by 3–6 months. If not, **orchidopexy** is done at **6–18 months**.

## Why fix it
| Problem | Detail |
|---|---|
| **Infertility** | Higher temperature damages **germ cells** (seminiferous tubule atrophy); Leydig cells usually spared |
| **Germ cell tumour** | Risk raised **3–5×** (both testes slightly); orchidopexy lets the testis be **examined**, risk not fully removed |
| Torsion, inguinal hernia | More common |

> Undescended testis → infertility + germ cell tumour risk → orchidopexy early.', '{"0": "Cryptorchidism is not linked to prostate cancer.\n\n**Would be correct if** the question asked about the effect of **androgen deprivation** on prostate cancer.", "1": "An undescended testis does not make excess oestrogen.\n\n**Would be correct if** the question asked about a **Leydig or Sertoli cell tumour** producing oestrogen.", "2": "Hydronephrosis is a kidney problem, not related.\n\n**Would be correct if** the question asked about **posterior urethral valves** in boys.", "3": "Torsion risk rises but does not happen in all cases.\n\n**Would be correct if** the question asked about the **bell-clapper** deformity, which predisposes to torsion."}'),
  ('PAT-0176', 'Pathology', 'Systemic pathology', 'Renal papillary necrosis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A patient passes pieces of tissue in the urine with haematuria and flank colic. Which group of conditions classically causes renal papillary necrosis?', '["Minimal change disease and FSGS", "Hypertension and atherosclerosis only", "Diabetes, analgesic (NSAID/phenacetin) abuse, sickle cell disease and acute pyelonephritis with obstruction", "Hepatitis B and C", "Hyperthyroidism and Cushing syndrome"]', 2, 2, '**Renal papillae** have a poor blood supply (vasa recta, low oxygen). **Ischaemic necrosis** of papillae causes sloughed tissue in the urine, colic, haematuria and obstruction.

## Causes (POSTCARDS)
| Letter | Cause |
|---|---|
| **P** | **P**yelonephritis (acute, with obstruction) |
| **O** | **O**bstruction |
| **S** | **S**ickle cell disease or trait |
| **T** | **T**uberculosis |
| **C** | **C**irrhosis, chronic alcohol |
| **A** | **A**nalgesics (NSAIDs, phenacetin) |
| **R** | **R**enal vein thrombosis, transplant rejection |
| **D** | **D**iabetes |
| **S** | **S**ystemic vasculitis |

**Analgesic nephropathy**: NSAIDs reduce **prostaglandin**-mediated vasodilation of medullary vessels; phenacetin metabolites damage cells. Also linked to urothelial carcinoma.

> Papillary necrosis: diabetes, analgesics, sickle cell, pyelonephritis.', '{"0": "Minimal change disease and FSGS cause nephrotic syndrome, not papillary necrosis.\n\n**Would be correct if** the question asked about causes of **nephrotic** syndrome.", "1": "Hypertension and atherosclerosis cause nephrosclerosis and renal artery stenosis.\n\n**Would be correct if** the question asked about causes of **small, granular kidneys**.", "3": "Hepatitis B and C cause membranous and membranoproliferative GN.\n\n**Would be correct if** the question asked about **glomerular** disease with viral hepatitis.", "4": "These endocrine disorders do not cause papillary necrosis.\n\n**Would be correct if** the question asked about causes of **hypertension** or kidney stones (hypercalciuria)."}'),
  ('PAT-0177', 'Pathology', 'Systemic pathology', 'Chronic kidney disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A patient on dialysis has bone pain and raised PTH. Which sequence explains renal osteodystrophy?', '["Phosphate retention and low calcitriol → low calcium → secondary hyperparathyroidism → bone resorption", "Excess calcitriol → hypercalcaemia → suppressed PTH", "Low phosphate → osteomalacia only", "PTH-secreting parathyroid carcinoma", "Vitamin C deficiency"]', 0, 0, 'In **chronic kidney disease**:
```flow
GFR ↓ → phosphate retained → binds calcium, stimulates FGF23
Kidney makes less 1α-hydroxylase → calcitriol ↓ → less gut calcium absorption
Calcium ↓ + phosphate ↑ + calcitriol ↓ → PTH ↑ (secondary hyperparathyroidism)
→ osteitis fibrosa cystica (bone resorption), osteomalacia, adynamic bone, vascular calcification
Long-standing → autonomous PTH (tertiary hyperparathyroidism, high calcium)
```

## Other CKD effects
| Problem | Cause |
|---|---|
| **Anaemia** | **↓ EPO** (normocytic) |
| **Acidosis** | Less acid excretion |
| **Hyperkalaemia** | Less excretion |
| **Hypertension** | Salt, water, renin |
| **Uraemia** | Pericarditis, encephalopathy, platelet dysfunction, pruritus |

> CKD: phosphate ↑, calcitriol ↓ → calcium ↓ → PTH ↑ → renal osteodystrophy.', '{"1": "Calcitriol is **low**, not high, in CKD.\n\n**Would be correct if** the question asked about hypercalcaemia in **sarcoidosis**.", "2": "Phosphate is **high** in CKD.\n\n**Would be correct if** the question asked about **X-linked hypophosphataemic rickets** (FGF23 excess, low phosphate).", "3": "Parathyroid carcinoma causes primary hyperparathyroidism with very high calcium.\n\n**Would be correct if** the patient had **very high calcium and PTH** with a neck mass.", "4": "Vitamin C deficiency causes scurvy with poor collagen.\n\n**Would be correct if** the patient had **bleeding gums**, perifollicular haemorrhages and poor wound healing."}'),
  ('PAT-0178', 'Pathology', 'Systemic pathology', 'Lupus nephritis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A woman with SLE has haematuria, proteinuria and rising creatinine. Biopsy shows proliferation in more than half of the glomeruli with thick ''wire loop'' capillary walls and full-house immunofluorescence. Which class is this?', '["Class I: minimal mesangial", "Class V: membranous", "Class IV: diffuse proliferative lupus nephritis", "Class II: mesangial proliferative", "Class VI: advanced sclerosing"]', 2, 2, '**Lupus nephritis** is a major cause of death in SLE. **Immune complexes** deposit in glomeruli.

## ISN/RPS classes
| Class | Name | Notes |
|---|---|---|
| I | Minimal mesangial | Deposits only |
| II | Mesangial proliferative | Mild |
| III | Focal (< 50% glomeruli) | Nephritic |
| **IV** | **Diffuse (≥ 50%)** | **Most common and most severe**; **subendothelial** deposits → **wire loops**; nephritic + nephrotic |
| **V** | **Membranous** | **Nephrotic**, subepithelial deposits |
| VI | Advanced sclerosing | > 90% sclerosed |

**Full-house** immunofluorescence: IgG, IgA, IgM, C3 and **C1q** all positive (typical of lupus).

**Treatment** for class III/IV: steroids + **mycophenolate** or cyclophosphamide.

> Wire loops + diffuse proliferation = class IV lupus nephritis.', '{"0": "Class I shows only mesangial deposits with normal light microscopy.\n\n**Would be correct if** biopsy showed **deposits without proliferation** and no symptoms.", "1": "Class V is membranous and causes **nephrotic** syndrome.\n\n**Would be correct if** biopsy showed **subepithelial** deposits and thick GBM with heavy proteinuria.", "3": "Class II has mesangial proliferation only.\n\n**Would be correct if** the patient had **mild haematuria** with mesangial hypercellularity.", "4": "Class VI is end-stage sclerosis.\n\n**Would be correct if** **> 90%** of glomeruli were globally sclerosed."}'),
  ('PAT-0179', 'Pathology', 'Systemic pathology', 'Hereditary nephritis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 15-year-old boy has persistent haematuria, progressive renal failure, sensorineural hearing loss and anterior lenticonus. His maternal uncle needed dialysis. Which protein is defective?', '["Fibrillin-1", "Type IV collagen (α5 chain)", "Polycystin-1", "Nephrin", "Dystrophin"]', 1, 1, '**Alport syndrome** (mostly **X-linked**, COL4A5): defective **type IV collagen**, which forms basement membranes of the **glomerulus**, **cochlea** and **lens/eye**.

## Features: "Can''t see, can''t pee, can''t hear high C"
| Organ | Finding |
|---|---|
| Kidney | **Haematuria**, then proteinuria, **renal failure** in young men |
| Ear | **Sensorineural deafness** |
| Eye | **Anterior lenticonus**, retinal flecks |
| EM | **Basket-weave** GBM: thinning, thickening and splitting |

**Thin basement membrane disease** (carriers, COL4A3/4): benign familial haematuria.

**Nephrin** (NPHS1) defects cause **congenital nephrotic syndrome** (Finnish type).

> Haematuria + deafness + eye changes = Alport (type IV collagen).', '{"0": "Fibrillin-1 defects cause Marfan syndrome.\n\n**Would be correct if** the boy were **tall** with lens dislocation and aortic root dilation.", "2": "Polycystin-1 defects cause ADPKD.\n\n**Would be correct if** the patient had **enlarged cystic kidneys** and a berry aneurysm.", "3": "Nephrin defects cause congenital nephrotic syndrome in infants.\n\n**Would be correct if** a **newborn** had massive proteinuria and a large placenta.", "4": "Dystrophin defects cause muscular dystrophy.\n\n**Would be correct if** a boy had **proximal weakness** and calf pseudohypertrophy."}'),
  ('PAT-0180', 'Pathology', 'Systemic pathology', 'Testicular torsion', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 14-year-old boy wakes with sudden severe testicular pain and vomiting. The testis lies high and horizontal, and the cremasteric reflex is absent. What is the cause, and why is it urgent?', '["Epididymitis from Chlamydia; antibiotics are needed within a week", "Twisting of the spermatic cord; venous then arterial occlusion causes haemorrhagic infarction within hours", "Varicocele from left renal vein obstruction", "Hydrocele from a patent processus vaginalis", "Mumps orchitis"]', 1, 1, '**Testicular torsion**: the testis twists on its cord, usually because of a **bell-clapper deformity** (testis not fixed to the scrotal wall). **Veins** are obstructed first (soft walls) → congestion → then **arterial** occlusion → **haemorrhagic infarction**. Salvage is high if untwisted within **6 hours**, poor after 24 hours. It is a **surgical emergency**: explore and fix both testes (orchidopexy).

## Acute scrotum
| | **Torsion** | **Epididymitis** |
|---|---|---|
| Age | Adolescents, neonates | Sexually active men (**Chlamydia, gonorrhoea**); older men (**E. coli**) |
| Onset | **Sudden** | Gradual |
| Cremasteric reflex | **Absent** | Present |
| **Prehn sign** (elevation) | No relief | **Relief** |
| Doppler | **No flow** | Increased flow |

> Sudden pain + high horizontal testis + no cremasteric reflex = torsion; operate now.', '{"0": "Epididymitis comes on gradually, the cremasteric reflex is kept, and elevation relieves pain.\n\n**Would be correct if** a **sexually active** man had gradual pain, urethral discharge and relief on elevation.", "2": "Varicocele is a painless ''bag of worms'', usually left-sided.\n\n**Would be correct if** a young man had a **dull ache** and a scrotal mass that disappeared lying down.", "3": "A hydrocele is a painless fluid collection that transilluminates.\n\n**Would be correct if** a baby had a **painless scrotal swelling** that lit up with a torch.", "4": "Mumps orchitis follows parotitis and is usually after puberty.\n\n**Would be correct if** the boy had **parotid swelling** a few days before testicular pain."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0161' AND 'PAT-0180';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 180) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 180);
