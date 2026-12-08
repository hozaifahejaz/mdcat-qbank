-- PGET Paper I and FCPS Part 1: Pathology, Neoplasia, 20 questions (PAT-0061 to PAT-0080).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0061', 'Pathology', 'Neoplasia', 'Benign versus malignant', 'easy', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'Which single feature proves that a tumour is malignant?', '["Large size", "Rapid growth", "Presence of mitoses", "Lack of a capsule", "Metastasis to a distant site"]', 0, 4, '**Metastasis** is the one feature that **unequivocally** marks a tumour as malignant. Other features favour malignancy but can occur in benign lesions (benign tumours can be large, grow fast, show mitoses or lack a capsule).

## Benign versus malignant
| Feature | Benign | Malignant |
|---|---|---|
| Differentiation | Well differentiated | Well to poorly; **anaplasia** (pleomorphism, high N:C ratio, hyperchromasia, atypical mitoses) |
| Growth | Slow, expansile | Faster, **infiltrative** |
| Capsule | Often | Usually none |
| **Invasion** | No | **Yes** |
| **Metastasis** | **Never** | **Possible** (proves malignancy) |

Exceptions: **basal cell carcinoma** and most **gliomas** invade but **rarely metastasise**.

> Metastasis = malignant, always.', '{"0": "Size alone does not show malignancy; lipomas and leiomyomas can be very large.\n\n**Would be correct if** the question asked about a feature that **raises suspicion**, such as an adrenal mass > 4 cm.", "1": "Some benign tumours grow fast (e.g. fibroadenoma in pregnancy).\n\n**Would be correct if** the question asked about a feature **more common** in malignant tumours.", "2": "Normal dividing tissues and benign tumours have mitoses; **atypical** mitoses are more worrying.\n\n**Would be correct if** the option said **atypical (tripolar) mitoses**, which favour malignancy.", "3": "Some benign tumours lack a capsule (e.g. haemangioma).\n\n**Would be correct if** the question asked about a feature that **favours** malignancy without proving it."}'),
  ('PAT-0062', 'Pathology', 'Neoplasia', 'Oncogenes and translocations', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A boy has a rapidly growing jaw mass. Histology shows sheets of medium-sized lymphocytes with a ''starry sky'' appearance. Which translocation and gene are involved?', '["t(9;22), BCR-ABL", "t(8;14), MYC", "t(14;18), BCL2", "t(11;14), cyclin D1", "t(15;17), PML-RARA"]', 1, 1, '**Burkitt lymphoma**: **t(8;14)** moves **MYC** (chromosome 8) next to the **immunoglobulin heavy chain** promoter (chromosome 14), so MYC is over-expressed. MYC is a **transcription factor** that drives growth, so the tumour has a very high proliferation (**Ki-67 ~100%**). Macrophages eating dead tumour cells look like stars in a dark sky. **African (endemic)** form affects the **jaw**, linked to **EBV**; sporadic form affects the **abdomen** (ileocaecal).

## Translocations to know
| Translocation | Gene | Tumour |
|---|---|---|
| **t(8;14)** | **MYC** | **Burkitt** |
| **t(9;22)** | **BCR-ABL** (tyrosine kinase) | **CML**, some ALL |
| **t(14;18)** | **BCL2** | **Follicular** lymphoma |
| **t(11;14)** | **Cyclin D1** | **Mantle cell** lymphoma |
| **t(15;17)** | **PML-RARA** | **Acute promyelocytic leukaemia (M3)**, treated with ATRA |
| **t(11;22)** | **EWS-FLI1** | **Ewing sarcoma** |
| **t(X;18)** | SSX-SS18 | Synovial sarcoma |

> Burkitt: t(8;14), MYC, starry sky, EBV.', '{"0": "t(9;22) is the Philadelphia chromosome.\n\n**Would be correct if** the patient had **CML** with a very high white count and splenomegaly.", "2": "t(14;18) gives follicular lymphoma, a slow tumour of older adults.\n\n**Would be correct if** an older adult had **painless widespread lymph nodes** with follicles on biopsy.", "3": "t(11;14) is mantle cell lymphoma.\n\n**Would be correct if** an older man had lymphoma with **cyclin D1** positive, CD5 positive cells.", "4": "t(15;17) is acute promyelocytic leukaemia.\n\n**Would be correct if** a patient had **DIC** and promyelocytes with **Auer rods**."}'),
  ('PAT-0063', 'Pathology', 'Neoplasia', 'Tumour suppressor genes', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A child has bilateral retinoblastomas. Later in adolescence he develops osteosarcoma. What explains this pattern?', '["Two new somatic mutations of RB in one retinal cell", "An inherited germline RB mutation, so only one more ''hit'' is needed in any cell", "Activation of the RAS oncogene", "Amplification of HER2", "A defect in DNA mismatch repair"]', 1, 1, '**Knudson two-hit hypothesis**: tumour suppressor genes need **both alleles** inactivated. In **familial** retinoblastoma, every cell already carries **one mutant RB** (first hit, inherited). A single somatic second hit is enough, so tumours are **bilateral, multiple and early**, and other tumours follow, especially **osteosarcoma**. In **sporadic** cases, both hits must occur in one cell: **unilateral**, later.

**RB protein** holds **E2F** and blocks the **G1 → S** transition. Phosphorylation by **cyclin D–CDK4/6** releases E2F so the cell divides.

## Tumour suppressors
| Gene | Function | Syndrome / tumours |
|---|---|---|
| **RB** | G1/S brake | Retinoblastoma, osteosarcoma |
| **TP53** | Guardian of genome: arrest, repair, apoptosis | **Li-Fraumeni** (sarcomas, breast, brain, adrenal, leukaemia) |
| **APC** | Degrades β-catenin | **FAP**, colon cancer |
| **BRCA1/2** | DNA double-strand repair | Breast, ovary, prostate, pancreas |
| **NF1** | RAS GTPase activator | Neurofibromatosis 1 |
| **VHL** | Degrades HIF | Renal clear cell carcinoma, haemangioblastoma |
| **WT1** | | Wilms tumour |
| **PTEN** | Inhibits PI3K/AKT | Cowden, endometrial |

> Inherited RB → bilateral retinoblastoma + osteosarcoma (one more hit needed).', '{"0": "Two somatic hits in one cell give **sporadic**, unilateral retinoblastoma.\n\n**Would be correct if** the child had a **single tumour in one eye** and no family history.", "2": "RAS is an oncogene (one allele is enough) and not linked to retinoblastoma.\n\n**Would be correct if** the question asked about mutations common in **pancreatic** and colorectal cancer.", "3": "HER2 amplification occurs in some breast cancers.\n\n**Would be correct if** the question asked about breast cancer treated with **trastuzumab**.", "4": "Mismatch repair defects cause Lynch syndrome.\n\n**Would be correct if** the family had **right-sided colon** and endometrial cancers at young ages."}'),
  ('PAT-0064', 'Pathology', 'Neoplasia', 'p53', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A 30-year-old woman with breast cancer has a brother with a sarcoma and a mother with an adrenal carcinoma. Which gene is most likely mutated in the family?', '["BRCA2", "APC", "TP53 (Li-Fraumeni syndrome)", "RET", "NF2"]', 2, 2, '**Li-Fraumeni syndrome**: germline **TP53** mutation. Many cancers at **young ages**: **S**arcomas, **B**reast, **B**rain, **L**eukaemia, **A**drenal cortex (**SBLA**).

## What p53 does
```flow
DNA damage → ATM/ATR kinases → p53 stabilised
→ p21 (CDK inhibitor) → G1 arrest → time to repair
→ if repair fails → BAX ↑ → apoptosis (or senescence)
Loss of p53 → damaged cells keep dividing → mutations pile up
```

p53 is the **most commonly mutated gene** in human cancer. Viral proteins inactivate it: **HPV E6** (degrades p53), **HPV E7** (binds RB).

> Young sarcoma + breast + brain + adrenal in one family = Li-Fraumeni (TP53).', '{"0": "BRCA2 gives breast, ovarian, prostate and pancreatic cancer, not sarcoma and adrenal carcinoma.\n\n**Would be correct if** the family had **male breast cancer**, ovarian and pancreatic cancers.", "1": "APC mutation causes familial adenomatous polyposis.\n\n**Would be correct if** the family had **hundreds of colonic polyps** in their teens.", "3": "RET causes MEN 2.\n\n**Would be correct if** the family had **medullary thyroid carcinoma** and phaeochromocytoma.", "4": "NF2 causes bilateral vestibular schwannomas.\n\n**Would be correct if** the patient had **bilateral acoustic neuromas** and meningiomas."}'),
  ('PAT-0065', 'Pathology', 'Neoplasia', 'DNA repair defects', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A child develops severe sunburn, freckling and multiple skin cancers before age 10. Which DNA repair system is defective?', '["Mismatch repair (Lynch syndrome)", "Homologous recombination (BRCA)", "Base excision repair", "Non-homologous end joining", "Nucleotide excision repair (xeroderma pigmentosum)"]', 0, 4, '**UV light** creates **pyrimidine (thymine) dimers**. These are removed by **nucleotide excision repair (NER)**. In **xeroderma pigmentosum** (autosomal recessive), NER fails, so sun-exposed skin develops **basal cell carcinoma, squamous cell carcinoma and melanoma** at very young ages.

## DNA repair and disease
| Repair system | Fixes | Disease |
|---|---|---|
| **Nucleotide excision** | **UV dimers**, bulky lesions | **Xeroderma pigmentosum** |
| **Mismatch repair** | Replication errors | **Lynch syndrome (HNPCC)**: colon, endometrium; **microsatellite instability** |
| **Homologous recombination** | Double-strand breaks | **BRCA1/2**, **Fanconi anaemia**, Bloom |
| **Non-homologous end joining** | Double-strand breaks | Ataxia-telangiectasia (ATM, related), some SCID |
| **Base excision** | Oxidised, deaminated bases | MUTYH polyposis |

> UV skin cancers in a child = XP = nucleotide excision repair.', '{"0": "Mismatch repair defects cause colon and endometrial cancer, not skin cancers from sun.\n\n**Would be correct if** a family had **right-sided colon cancer** under 50 and endometrial cancer.", "1": "Homologous recombination defects cause breast and ovarian cancer.\n\n**Would be correct if** the patient had **BRCA1** mutation with triple-negative breast cancer.", "2": "Base excision repair fixes small base damage.\n\n**Would be correct if** the question asked about **MUTYH-associated polyposis**.", "3": "Non-homologous end joining joins broken DNA ends.\n\n**Would be correct if** the question asked about repair used in **V(D)J recombination** of lymphocytes."}'),
  ('PAT-0066', 'Pathology', 'Neoplasia', 'Chemical carcinogens', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A farmer in a region where groundnuts are stored in damp conditions develops hepatocellular carcinoma. Which carcinogen is most likely, and which gene does it typically mutate?', '["Vinyl chloride; KRAS", "Asbestos; BRCA1", "Benzene; APC", "Aflatoxin B1 from Aspergillus flavus; TP53", "Nitrosamines; RET"]', 3, 3, '**Aflatoxin B1** from *Aspergillus flavus* contaminates stored **grains and groundnuts** in warm humid regions. It causes a characteristic **TP53 mutation (codon 249, G→T)** and acts **synergistically with hepatitis B** to cause **hepatocellular carcinoma**.

## Carcinogens and cancers
| Agent | Cancer |
|---|---|
| **Aflatoxin** | **Hepatocellular carcinoma** |
| **Vinyl chloride** | **Angiosarcoma of liver** |
| **Asbestos** | **Mesothelioma**, lung carcinoma (more with smoking) |
| **Aromatic amines** (aniline dyes), **cyclophosphamide** | **Bladder** urothelial carcinoma |
| **Benzene** | **AML** |
| **Arsenic** | Skin SCC, lung, angiosarcoma of liver |
| **Nitrosamines** (smoked fish) | **Stomach** cancer |
| **Tobacco** | Lung, oral, larynx, oesophagus, pancreas, bladder, kidney, cervix |
| **Betel nut (paan)**, gutka | **Oral SCC** (common in South Asia) |

Chemical carcinogenesis: **initiation** (mutation, irreversible) then **promotion** (proliferation, reversible).

> Aflatoxin → HCC (p53 codon 249).', '{"0": "Vinyl chloride causes liver **angiosarcoma**.\n\n**Would be correct if** the patient worked in **PVC plastic manufacture** and had a vascular liver tumour.", "1": "Asbestos causes mesothelioma and lung cancer.\n\n**Would be correct if** the patient worked in **shipyards** and had pleural plaques.", "2": "Benzene causes leukaemia.\n\n**Would be correct if** the patient worked in **rubber or petroleum** industries and developed AML.", "4": "Nitrosamines are linked to stomach cancer.\n\n**Would be correct if** the patient ate many **smoked and salted foods** and had gastric adenocarcinoma."}'),
  ('PAT-0067', 'Pathology', 'Neoplasia', 'Oncogenic viruses', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'How does high-risk human papillomavirus (types 16 and 18) cause cervical carcinoma?', '["It inserts next to MYC and activates it", "It encodes a viral cyclin", "It activates RAS directly", "It causes chronic inflammation only", "Viral E6 degrades p53 and E7 binds RB, removing two cell-cycle brakes"]', 0, 4, 'High-risk HPV integrates into host DNA and makes two oncoproteins:
- **E6** binds **p53** and marks it for **degradation**
- **E7** binds **RB**, releasing **E2F** → cells enter S phase

Without p53 and RB, cells proliferate and accumulate mutations → **CIN** → **squamous cell carcinoma** (and adenocarcinoma) of the cervix; also **anal, penile, vulval** and **oropharyngeal** cancers. Vaccine prevents infection.

## Oncogenic viruses
| Virus | Cancer |
|---|---|
| **HPV 16, 18** | Cervix, anus, oropharynx |
| **EBV** | **Burkitt**, **nasopharyngeal carcinoma**, Hodgkin, post-transplant lymphoma |
| **HBV, HCV** | **Hepatocellular carcinoma** |
| **HTLV-1** | **Adult T cell leukaemia/lymphoma** (Tax protein) |
| **HHV-8** | **Kaposi sarcoma**, primary effusion lymphoma |
| **Merkel cell polyomavirus** | Merkel cell carcinoma |

> HPV: E6 → p53, E7 → RB.', '{"0": "Insertion beside MYC is how some retroviruses act in animals; in humans MYC activation by translocation is seen in Burkitt.\n\n**Would be correct if** the question asked about **insertional mutagenesis** by slow-transforming retroviruses.", "1": "A viral cyclin is made by HHV-8.\n\n**Would be correct if** the question asked how **HHV-8** drives Kaposi sarcoma.", "2": "HPV does not activate RAS directly.\n\n**Would be correct if** the question asked about **KRAS** mutations in pancreatic adenocarcinoma.", "3": "Inflammation-driven cancer is how HBV/HCV, H. pylori and others partly act.\n\n**Would be correct if** the question asked how ***H. pylori*** causes gastric cancer."}'),
  ('PAT-0068', 'Pathology', 'Neoplasia', 'Tumour markers', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A young man has a testicular mass. Serum alpha-fetoprotein (AFP) is very high and hCG is normal. Which tumour component is most likely?', '["Pure seminoma", "Choriocarcinoma", "Leydig cell tumour", "Yolk sac (endodermal sinus) tumour", "Lymphoma of the testis"]', 3, 3, '**AFP** is made by **yolk sac** elements (and fetal liver). A very high AFP means a **non-seminomatous** germ cell tumour with **yolk sac** component (Schiller-Duval bodies). **Pure seminoma never raises AFP**; if AFP is high, treat as non-seminoma.

## Germ cell tumour markers
| Tumour | AFP | hCG |
|---|---|---|
| **Seminoma** | **Normal** | Normal or mildly ↑ |
| **Yolk sac** | **↑↑** | Normal |
| **Choriocarcinoma** | Normal | **↑↑** |
| **Embryonal carcinoma** | Variable | Variable |
| LDH | Bulk of disease | |

## Other markers
| Marker | Tumour |
|---|---|
| **AFP** | HCC, yolk sac |
| **CEA** | Colorectal (follow-up), others |
| **CA-125** | Ovarian (epithelial) |
| **CA 19-9** | Pancreas |
| **PSA** | Prostate |
| **Calcitonin** | Medullary thyroid |
| **β2-microglobulin** | Myeloma, lymphoma |

Markers are best for **monitoring** treatment and recurrence, not for screening (except PSA, debated).

> High AFP in testis = yolk sac element; pure seminoma never raises AFP.', '{"0": "Pure seminoma does not make AFP.\n\n**Would be correct if** AFP were **normal** with mildly raised hCG and a uniform tumour with fried-egg cells.", "1": "Choriocarcinoma makes **hCG**, not AFP.\n\n**Would be correct if** hCG were **very high** with gynaecomastia and early lung metastases.", "2": "Leydig cell tumours make androgens or oestrogens, not AFP.\n\n**Would be correct if** a boy had **precocious puberty** or a man had gynaecomastia with Reinke crystals.", "4": "Testicular lymphoma occurs in older men and does not raise AFP.\n\n**Would be correct if** the patient were **over 60** with a testicular mass and normal markers."}'),
  ('PAT-0069', 'Pathology', 'Neoplasia', 'Grading and staging', 'easy', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'Which factor has the greatest influence on the prognosis of most solid cancers?', '["Grade (degree of differentiation)", "Patient''s sex", "Number of mitoses alone", "Stage (size, nodal spread and distant metastasis)", "Colour of the tumour"]', 3, 3, '**Staging** describes **how far the cancer has spread**: **TNM** (**T**umour size and local invasion, **N**odes, **M**etastasis). It is the **most important prognostic factor** for most solid tumours and guides treatment.

**Grading** describes **how differentiated** the cells look (well, moderately, poorly) and mitotic activity. It matters, but less than stage.

## Compare
| | Grade | Stage |
|---|---|---|
| Measures | **How abnormal** the cells look | **How far** it has spread |
| Based on | Microscopy | Imaging, surgery, pathology |
| Prognostic weight | Less | **Greater** |

Mnemonic: **S**tage = **S**pread.

> Stage beats grade for prognosis.', '{"0": "Grade matters but usually less than stage.\n\n**Would be correct if** the question asked about prognosis in tumours where grade dominates, such as **soft tissue sarcomas** or brain gliomas.", "1": "Sex is not a major prognostic factor for most cancers.\n\n**Would be correct if** the question asked about the **incidence** of sex-specific cancers.", "2": "Mitotic count is part of grading only.\n\n**Would be correct if** the question asked about scoring **GIST** malignancy risk.", "4": "Colour is not prognostic.\n\n**Would be correct if** the question asked about a **black** lesion suggesting melanoma."}'),
  ('PAT-0070', 'Pathology', 'Neoplasia', 'Routes of metastasis', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'Which tumour typically spreads by the bloodstream rather than the lymphatics, as most sarcomas do, even though it is a carcinoma?', '["Breast carcinoma", "Squamous cell carcinoma of the skin", "Renal cell carcinoma", "Papillary thyroid carcinoma", "Gastric adenocarcinoma"]', 2, 2, 'As a rule, **carcinomas spread by lymphatics** and **sarcomas by blood**. Exceptions among carcinomas that prefer the **blood**:

## Carcinomas that spread by blood
| Tumour | Path |
|---|---|
| **Renal cell carcinoma** | Invades **renal vein → IVC** → lung, bone (cannonball lung metastases) |
| **Hepatocellular carcinoma** | **Hepatic / portal vein** |
| **Follicular thyroid carcinoma** | Blood → bone, lung (papillary goes to nodes) |
| **Choriocarcinoma** | Blood → **lungs** early |

## Other routes
- **Seeding** across cavities: ovarian carcinoma (peritoneum), **Krukenberg** tumour, brain tumours via CSF.
- Common metastatic sites: **liver and lung** (most common overall), **bone** (prostate, breast, lung, kidney, thyroid), **brain** (lung, breast, melanoma, kidney, colon).

> Carcinoma → lymph; RCC, HCC, follicular thyroid, choriocarcinoma → blood.', '{"0": "Breast carcinoma mainly spreads to **axillary nodes** first.\n\n**Would be correct if** the question asked about the tumour where **sentinel node biopsy** is routine.", "1": "Skin SCC spreads to regional nodes, rarely.\n\n**Would be correct if** the question asked about a skin cancer that metastasises **less** than melanoma.", "3": "Papillary thyroid carcinoma spreads by **lymphatics** to neck nodes.\n\n**Would be correct if** the question asked about a thyroid cancer presenting with **cervical lymph node** metastasis.", "4": "Gastric carcinoma spreads to nodes (Virchow node) and peritoneum.\n\n**Would be correct if** the question asked about a cancer with a **left supraclavicular** lymph node."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0071', 'Pathology', 'Neoplasia', 'Paraneoplastic syndromes', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A smoker with a central lung mass has confusion, serum sodium 118 mmol/L and inappropriately concentrated urine. Which tumour type is most likely?', '["Small cell carcinoma", "Squamous cell carcinoma", "Adenocarcinoma", "Carcinoid tumour", "Mesothelioma"]', 0, 0, '**Small cell lung carcinoma** is a neuroendocrine tumour that often secretes hormones. **ADH (SIADH)** → water retention → **hyponatraemia** with concentrated urine. It also makes **ACTH** (Cushing syndrome) and triggers **Lambert-Eaton** antibodies.

## Paraneoplastic syndromes
| Syndrome | Cause | Typical tumour |
|---|---|---|
| **SIADH** | ADH | **Small cell lung** |
| **Cushing** | ACTH | **Small cell lung**, carcinoid |
| **Hypercalcaemia** | **PTHrP** | **Squamous cell lung**, renal, breast |
| Hypercalcaemia | Calcitriol | **Lymphomas** |
| **Polycythaemia** | EPO | **Renal cell carcinoma**, HCC, cerebellar haemangioblastoma |
| **Lambert-Eaton** | Anti-Ca2+ channel | Small cell lung |
| **Trousseau** (migratory thrombophlebitis) | Mucin, tissue factor | **Pancreatic** adenocarcinoma |
| **Acanthosis nigricans** | Growth factors | **Gastric** adenocarcinoma |
| **Hypertrophic osteoarthropathy** | | Lung adenocarcinoma |
| **Dermatomyositis** | | Ovary, lung |

> Lung cancer + low sodium = small cell (SIADH). Lung cancer + high calcium = squamous (PTHrP).', '{"1": "Squamous cell lung cancer typically makes **PTHrP** (hypercalcaemia).\n\n**Would be correct if** the patient had a central cavitating mass with **high calcium** and low PTH.", "2": "Adenocarcinoma is peripheral and linked to hypertrophic osteoarthropathy and clubbing.\n\n**Would be correct if** a **non-smoking woman** had a peripheral lung mass with an EGFR mutation.", "3": "Lung carcinoid may cause Cushing syndrome but rarely SIADH, and the setting fits small cell better.\n\n**Would be correct if** a young patient had a **polypoid bronchial mass** with wheeze and haemoptysis.", "4": "Mesothelioma is pleural, linked to asbestos, not SIADH.\n\n**Would be correct if** a **shipyard worker** had a pleural effusion and pleural thickening."}'),
  ('PAT-0072', 'Pathology', 'Neoplasia', 'Immunohistochemistry', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A poorly differentiated tumour in a lymph node is positive for S-100 and HMB-45 and negative for cytokeratin and CD45. What is its origin?', '["Carcinoma", "Melanoma", "Lymphoma", "Leiomyosarcoma", "Germ cell tumour"]', 1, 1, '**Immunohistochemistry** uses antibodies against cell proteins to find the origin of poorly differentiated tumours.

## Markers
| Marker | Cell type / tumour |
|---|---|
| **Cytokeratin** | **Epithelium** (carcinomas) |
| **Vimentin** | Mesenchyme (sarcomas), also many others |
| **Desmin** | **Muscle** (leiomyo-, rhabdomyosarcoma) |
| **CD45 (LCA)** | **Leukocytes** (lymphoma) |
| **S-100** | **Melanoma**, nerve sheath tumours, Langerhans cells |
| **HMB-45, Melan-A, SOX10** | **Melanoma** |
| **GFAP** | **Astrocytes** (glioma) |
| **Chromogranin, synaptophysin** | **Neuroendocrine** (carcinoid, small cell) |
| **PSA** | Prostate |
| **TTF-1** | Lung adenocarcinoma, thyroid |
| **CD117 (c-KIT)** | **GIST** |
| **CD31, CD34** | Vascular tumours |

> S-100 + HMB-45 = melanoma.', '{"0": "Carcinomas are **cytokeratin positive**.\n\n**Would be correct if** the tumour were **cytokeratin positive** and S-100 negative.", "2": "Lymphomas are **CD45 positive**.\n\n**Would be correct if** the tumour expressed **CD45** and B or T cell markers.", "3": "Leiomyosarcoma is **desmin** and smooth muscle actin positive.\n\n**Would be correct if** the tumour were **desmin positive** spindle cells.", "4": "Germ cell tumours express PLAP, OCT3/4 and others.\n\n**Would be correct if** the tumour were **OCT3/4 positive** in a young man with a testicular mass."}'),
  ('PAT-0073', 'Pathology', 'Neoplasia', 'Cancer cachexia', 'easy', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A man with advanced pancreatic cancer loses 15 kg with muscle wasting despite eating reasonably well. Which mediator is mainly responsible?', '["Insulin excess", "Thyroxine excess", "Tumour necrosis factor (and IL-1, IL-6) acting on appetite and metabolism", "Aldosterone", "Glucagon deficiency"]', 2, 2, '**Cancer cachexia** is loss of **fat and muscle** with weakness, anorexia and anaemia. It is driven by cytokines from host macrophages and the tumour: **TNF** (once called "cachectin"), **IL-1**, **IL-6**, and tumour factors such as **proteolysis-inducing factor**. They suppress **appetite** (hypothalamus), increase **basal metabolic rate**, break down muscle (**ubiquitin-proteasome**) and fat. Feeding alone does not reverse it.

> Cancer cachexia: TNF, IL-1, IL-6.', '{"0": "Insulin excess causes weight gain and hypoglycaemia.\n\n**Would be correct if** the patient had an **insulinoma** with fasting hypoglycaemia.", "1": "Thyroxine excess causes weight loss, but is not the cause here.\n\n**Would be correct if** the patient had **Graves disease** with tremor and tachycardia.", "3": "Aldosterone retains salt and water.\n\n**Would be correct if** the patient had **Conn syndrome** with hypertension and hypokalaemia.", "4": "Glucagon deficiency is not the mechanism of cachexia.\n\n**Would be correct if** the question asked about a **glucagonoma**, where glucagon excess causes weight loss and necrolytic migratory erythema."}'),
  ('PAT-0074', 'Pathology', 'Neoplasia', 'Hallmarks of cancer', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'Normal somatic cells stop dividing after about 60 divisions because their chromosome ends shorten. Which enzyme do most cancer cells reactivate to become immortal?', '["Topoisomerase II", "DNA ligase", "Reverse transcriptase of HIV", "Telomerase", "Helicase"]', 3, 3, '**Telomeres** (TTAGGG repeats) shorten with each division, eventually triggering **senescence** (Hayflick limit). **Telomerase** (a **reverse transcriptase** carrying its own RNA template) adds repeats back. It is active in germ cells and stem cells. About **85–90% of cancers** reactivate telomerase → **limitless replicative potential**.

## Hallmarks of cancer
| Hallmark | Example |
|---|---|
| Self-sufficient growth signals | **RAS**, HER2, MYC |
| Insensitivity to growth inhibitors | **RB**, p53 loss |
| **Evasion of apoptosis** | **BCL-2** ↑ |
| **Limitless replication** | **Telomerase** |
| **Sustained angiogenesis** | **VEGF** |
| **Invasion and metastasis** | **E-cadherin** loss |
| Altered metabolism | **Warburg effect** (aerobic glycolysis) |
| Evasion of immune system | **PD-L1** |
| Genomic instability | DNA repair defects |
| Tumour-promoting inflammation | Chronic hepatitis, IBD |

> Immortality = telomerase.', '{"0": "Topoisomerase II relieves DNA supercoils; it is a drug target, not the immortality enzyme.\n\n**Would be correct if** the question asked about the target of **etoposide** and doxorubicin.", "1": "DNA ligase joins DNA fragments during replication and repair.\n\n**Would be correct if** the question asked which enzyme seals **Okazaki fragments**.", "2": "HIV reverse transcriptase copies viral RNA, not telomeres.\n\n**Would be correct if** the question asked about an enzyme blocked by **zidovudine**.", "4": "Helicase unwinds DNA.\n\n**Would be correct if** the question asked which enzyme is defective in **Bloom** or **Werner** syndrome."}'),
  ('PAT-0075', 'Pathology', 'Neoplasia', 'Invasion and metastasis', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'Carcinoma cells at the invasive edge of a tumour detach from each other. Loss of which adhesion molecule mainly allows this?', '["Fibronectin receptor (integrin) overexpression", "Collagen type IV", "Laminin", "Desmin", "E-cadherin"]', 0, 4, 'Epithelial cells are held together by **E-cadherin** (zonula adherens). Cancer cells often **lose E-cadherin** (mutation, silencing, or **epithelial-mesenchymal transition**), so they can **detach**.

## Steps of invasion and metastasis
```flow
1. Detachment: E-cadherin lost
2. Attachment to basement membrane (laminin, fibronectin via integrins)
3. Degradation of matrix: matrix metalloproteinases (MMPs, type IV collagenase)
4. Migration (autocrine motility factors)
5. Intravasation → circulate (with platelets) → extravasation → new colony with angiogenesis (VEGF)
```

**Lobular breast carcinoma** classically loses E-cadherin (CDH1), causing single-file infiltration. Germline **CDH1** mutation → **hereditary diffuse gastric cancer** (signet ring cells).

> Detachment = loss of E-cadherin; matrix breakdown = MMPs.', '{"0": "Integrins help cells **attach** to matrix, a later step.\n\n**Would be correct if** the question asked how tumour cells **bind** laminin and fibronectin in the basement membrane.", "1": "Type IV collagen is the basement membrane **target** that MMPs degrade.\n\n**Would be correct if** the question asked which matrix protein **MMP-2 and MMP-9** break down.", "2": "Laminin is a basement membrane protein that tumour cells bind.\n\n**Would be correct if** the question asked about the matrix protein tumour cells use for **attachment**.", "3": "Desmin is a muscle intermediate filament.\n\n**Would be correct if** the question asked about an IHC marker for **rhabdomyosarcoma**."}'),
  ('PAT-0076', 'Pathology', 'Neoplasia', 'Adenoma-carcinoma sequence', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'In the classic sequence from normal colonic mucosa to adenocarcinoma, which mutation typically occurs first?', '["Loss of APC", "Mutation of TP53", "Mutation of KRAS", "Loss of SMAD4", "Amplification of HER2"]', 0, 0, 'The **adenoma-carcinoma (chromosomal instability)** sequence in colorectal cancer:

```flow
Normal mucosa → APC lost (β-catenin accumulates) → at-risk epithelium
→ KRAS mutation → adenoma grows
→ SMAD4 / 18q lost → late adenoma
→ TP53 lost → carcinoma (invasion)
```

Mnemonic: **AK-53** (APC, KRAS, p53).

**Second pathway**: **microsatellite instability** from mismatch repair loss (Lynch, MLH1 methylation): **right-sided**, mucinous, lymphocyte-rich tumours; **serrated** polyps (BRAF, CIMP).

**FAP**: germline **APC** mutation → hundreds to thousands of polyps → **100%** cancer by about 40 → prophylactic colectomy.

> Colon cancer: APC first, KRAS, then p53 last.', '{"1": "p53 loss is a **late** event, at the step to invasive carcinoma.\n\n**Would be correct if** the question asked which mutation marks the **transition to carcinoma**.", "2": "KRAS mutation is an intermediate step in adenoma growth.\n\n**Would be correct if** the question asked which mutation helps a **small adenoma enlarge**.", "3": "SMAD4 loss is a later event.\n\n**Would be correct if** the question asked about a gene often lost in **pancreatic** cancer (DPC4) and late adenomas.", "4": "HER2 amplification is a minor event in colon cancer, more typical of breast and gastric cancer.\n\n**Would be correct if** the question asked about **trastuzumab-sensitive** breast cancer."}'),
  ('PAT-0077', 'Pathology', 'Neoplasia', 'Dysplasia and carcinoma in situ', 'easy', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A cervical biopsy shows atypical cells occupying the full thickness of the epithelium, with an intact basement membrane. How is this classified?', '["Invasive squamous cell carcinoma", "Carcinoma in situ (CIN 3 / HSIL)", "Squamous metaplasia", "Mild dysplasia (CIN 1)", "Hyperplasia"]', 1, 1, '**Dysplasia** is disordered growth with **atypia** (pleomorphism, hyperchromasia, high N:C ratio, loss of polarity, mitoses above the basal layer). Graded by thickness:

## Cervical intraepithelial neoplasia
| Grade | Extent | Bethesda |
|---|---|---|
| **CIN 1** | Lower **1/3** | LSIL |
| **CIN 2** | Up to **2/3** | HSIL |
| **CIN 3 / carcinoma in situ** | **Full thickness**, basement membrane intact | HSIL |
| **Invasive carcinoma** | Breaks through **basement membrane** | |

Because CIS does not cross the basement membrane, it **cannot metastasise**, and removal (LEEP, cone biopsy) is curative. Low-grade dysplasia may regress.

> Full thickness, basement membrane intact = carcinoma in situ.', '{"0": "Invasion requires breaking through the basement membrane.\n\n**Would be correct if** nests of atypical cells were seen **below the basement membrane** in the stroma.", "2": "Metaplasia is a change of cell type without atypia.\n\n**Would be correct if** the biopsy showed mature **squamous epithelium** replacing columnar cells at the transformation zone.", "3": "CIN 1 involves only the lower third.\n\n**Would be correct if** atypia were limited to the **lower third**, often with koilocytes.", "4": "Hyperplasia is more cells without atypia.\n\n**Would be correct if** the epithelium were thicker with **normal-looking** maturing cells."}'),
  ('PAT-0078', 'Pathology', 'Neoplasia', 'Tumour nomenclature', 'easy', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A child has a disorganised mass of mature cartilage, smooth muscle and bronchial epithelium within the lung, all tissues normally found in the lung. What is this lesion called?', '["Choristoma", "Teratoma", "Hamartoma", "Carcinoma", "Sarcoma"]', 2, 2, 'A **hamartoma** is a disorganised overgrowth of **mature tissues native to that site**. It is a malformation, not a true tumour. **Pulmonary hamartoma** (coin lesion with "popcorn" calcification, cartilage) is the classic example.

## Names to know
| Term | Meaning | Example |
|---|---|---|
| **Hamartoma** | Disorganised **native** tissue | Lung hamartoma, Peutz-Jeghers polyp |
| **Choristoma (heterotopia)** | Normal tissue in the **wrong place** | Pancreatic rest in the stomach, Meckel gastric mucosa |
| **Teratoma** | Germ cell tumour with tissues from **all three germ layers** | Ovarian dermoid cyst (hair, teeth) |
| **Carcinoma** | Malignant **epithelial** tumour | |
| **Sarcoma** | Malignant **mesenchymal** tumour | |

Misleading names: **melanoma, lymphoma, mesothelioma, seminoma** are malignant despite "-oma".

> Native tissue, disorganised = hamartoma; wrong place = choristoma.', '{"0": "A choristoma is normal tissue in a **foreign** site.\n\n**Would be correct if** the lesion were **pancreatic tissue in the stomach wall**.", "1": "A teratoma contains tissues from all three germ layers, often foreign to the site.\n\n**Would be correct if** an ovarian mass contained **hair, teeth and skin**.", "3": "Carcinoma is malignant and epithelial with atypia and invasion.\n\n**Would be correct if** the lesion were an invasive **malignant epithelial** tumour.", "4": "A sarcoma is a malignant mesenchymal tumour.\n\n**Would be correct if** the mass were a **malignant cartilage** tumour (chondrosarcoma) with atypia."}'),
  ('PAT-0079', 'Pathology', 'Neoplasia', 'Gene amplification', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A 2-year-old has an abdominal mass arising from the adrenal medulla with raised urinary catecholamine metabolites. Amplification of which oncogene indicates poor prognosis in this tumour?', '["N-MYC (MYCN)", "HER2 (ERBB2)", "BCR-ABL", "RET", "KIT"]', 0, 0, '**Neuroblastoma** is the most common extracranial solid tumour of childhood, from **neural crest** cells (adrenal medulla, sympathetic chain). Small round blue cells, **Homer Wright rosettes**, raised **VMA and HVA** in urine. Can cause **opsoclonus-myoclonus**.

**MYCN amplification** (many copies, seen as double minutes or homogeneously staining regions) predicts **aggressive** disease and poor prognosis.

## Gene amplification in cancer
| Gene | Tumour |
|---|---|
| **MYCN** | **Neuroblastoma** |
| **HER2 (ERBB2)** | **Breast** (20%), gastric |
| **L-MYC** | Small cell lung |
| **C-MYC** | Many |

> Neuroblastoma: MYCN amplification = bad prognosis.', '{"1": "HER2 amplification is a breast cancer marker.\n\n**Would be correct if** the patient had **breast cancer** eligible for trastuzumab.", "2": "BCR-ABL is a translocation, not an amplification, in CML.\n\n**Would be correct if** the patient had **CML** treated with imatinib.", "3": "RET mutations cause MEN 2 and medullary thyroid cancer.\n\n**Would be correct if** the child had **MEN 2** with medullary thyroid carcinoma.", "4": "KIT mutations drive GIST and mastocytosis.\n\n**Would be correct if** the patient had a **gastrointestinal stromal tumour** treated with imatinib."}'),
  ('PAT-0080', 'Pathology', 'Neoplasia', 'Tumour immunity', 'moderate', 'BRS Pathology Ch. 6; Robbins Basic Pathology (neoplasia)', 'A melanoma patient is treated with a monoclonal antibody that blocks PD-1 on T cells. Why does this help?', '["It releases a brake that tumour cells use (PD-L1) to switch off cytotoxic T cells", "It directly kills tumour cells by complement", "It blocks VEGF to stop angiogenesis", "It inhibits BRAF signalling", "It increases tumour MHC class I expression"]', 0, 0, 'Tumours evade immunity by expressing **PD-L1**, which binds **PD-1** on activated T cells and **inhibits** them (an immune checkpoint). **Anti-PD-1** (pembrolizumab, nivolumab) or **anti-PD-L1** antibodies remove the brake, letting **CD8 cytotoxic T cells** kill the tumour. **Anti-CTLA-4** (ipilimumab) works earlier, at T cell priming.

## Ways tumours escape immunity
| Mechanism | Example |
|---|---|
| **Checkpoint ligands** | **PD-L1** |
| Loss of **MHC class I** | Hides from CD8 T cells (NK cells may still kill) |
| Immunosuppressive cytokines | **TGF-β**, IL-10 |
| Regulatory T cells | Suppress responses |

**Side effects** of checkpoint inhibitors: **immune-related** colitis, hepatitis, pneumonitis, thyroiditis, hypophysitis.

> Anti-PD-1: releases the T cell brake.', '{"1": "Complement-mediated killing is how some antibodies (e.g. rituximab) act, not anti-PD-1.\n\n**Would be correct if** the question asked how **rituximab** kills CD20-positive B cells.", "2": "VEGF is blocked by **bevacizumab**.\n\n**Would be correct if** the question asked about a drug that stops **angiogenesis** in colorectal cancer.", "3": "BRAF is blocked by **vemurafenib**, a different drug.\n\n**Would be correct if** the melanoma had **BRAF V600E** mutation and was given a kinase inhibitor.", "4": "Anti-PD-1 does not raise MHC I.\n\n**Would be correct if** the question asked about **interferon-gamma**, which increases MHC expression."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0061' AND 'PAT-0080';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 80) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 80);
