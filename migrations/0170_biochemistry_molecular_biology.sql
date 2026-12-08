-- PGET Paper I and FCPS Part 1: Biochemistry, Molecular biology, 20 questions (BCH-0081 to BCH-0100).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0081', 'Biochemistry', 'Molecular biology', 'DNA repair', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 7-year-old girl has had severe sunburn after brief sun exposure since infancy. She now has extensive freckling, dry atrophic skin, photophobia and two basal cell carcinomas on her face. Which DNA repair process is defective?', '["Mismatch repair", "Base excision repair", "Homologous recombination repair", "Non-homologous end joining", "Nucleotide excision repair"]', 0, 4, '**Xeroderma pigmentosum** (autosomal recessive): defect of **nucleotide excision repair (NER)**. UV light creates **pyrimidine (thymine) dimers** that distort the helix. NER uses an endonuclease to cut out the damaged stretch of the strand, then DNA polymerase and ligase fill the gap.

## DNA repair pathways
| Damage | Repair | Disease when defective |
|---|---|---|
| **UV pyrimidine dimers**, bulky adducts | **Nucleotide excision repair** | **Xeroderma pigmentosum** (skin cancers in childhood) |
| **Mismatched bases** after replication | **Mismatch repair** (MLH1, MSH2) | **Lynch syndrome** (HNPCC): colon, endometrial cancer |
| Deaminated or oxidised **single bases** | **Base excision repair** (glycosylase, AP endonuclease) | MUTYH polyposis |
| **Double-strand breaks** (accurate) | **Homologous recombination** | **BRCA1/2** breast and ovarian cancer, Fanconi anaemia |
| Double-strand breaks (error-prone) | **Non-homologous end joining** | Ataxia-telangiectasia (ATM, signalling), some SCID |

> Sun sensitivity + childhood skin cancers = xeroderma pigmentosum (NER).', '{"0": "Mismatch repair defects cause Lynch syndrome with colorectal and endometrial cancers, not sun sensitivity.\n\n**Would be correct if** a 40-year-old had **right-sided colon cancer with microsatellite instability** and a family history of endometrial cancer.", "1": "Base excision repair fixes single damaged bases (deamination, oxidation), not bulky UV dimers.\n\n**Would be correct if** the question asked how cells repair **cytosine deaminated to uracil**, or about **MUTYH-associated polyposis**.", "2": "Homologous recombination fixes double-strand breaks; BRCA defects cause breast and ovarian cancer.\n\n**Would be correct if** a woman had **early breast and ovarian cancer** with a strong family history.", "3": "Non-homologous end joining repairs double-strand breaks and V(D)J recombination; defects cause radiosensitivity and immunodeficiency.\n\n**Would be correct if** a child had **SCID with extreme radiosensitivity** (Artemis or DNA ligase IV defect)."}'),
  ('BCH-0082', 'Biochemistry', 'Molecular biology', 'DNA repair', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 42-year-old man has right-sided colon cancer. His mother had endometrial cancer at 48 and his uncle had colon cancer at 45. Tumour testing shows microsatellite instability and loss of MLH1 and PMS2 proteins. Which process is defective?', '["Nucleotide excision repair", "Base excision repair", "Homologous recombination", "Mismatch repair", "Telomere maintenance"]', 3, 3, '**Lynch syndrome (hereditary non-polyposis colorectal cancer, HNPCC)**: autosomal dominant germline mutation in a **mismatch repair** gene (**MLH1, MSH2, MSH6, PMS2**). Errors made by DNA polymerase during replication, especially in short repeated sequences, are not corrected, causing **microsatellite instability**.

## Lynch syndrome
| Feature | |
|---|---|
| Colon cancer | **Right-sided**, younger age, few polyps |
| Other cancers | **Endometrium** (commonest extracolonic), ovary, stomach, urinary tract |
| Tumour test | **Microsatellite instability**, loss of MMR protein staining |
| **Amsterdam criteria** | 3 relatives, 2 generations, 1 under 50 ("3-2-1") |

## Contrast: familial adenomatous polyposis
| | **Lynch** | **FAP** |
|---|---|---|
| Gene | **MMR genes** | **APC** |
| Polyps | Few | **Hundreds to thousands** |
| Pathway | Microsatellite instability | Chromosomal instability |

> MSI + right colon + endometrial cancer in family = mismatch repair defect (Lynch).', '{"0": "NER defects cause xeroderma pigmentosum with skin cancers from UV light.\n\n**Would be correct if** a child had **severe sunburn, freckling and early skin cancers**.", "1": "Base excision repair defects (MUTYH) cause recessive polyposis with multiple adenomas.\n\n**Would be correct if** he had **dozens of adenomas** with biallelic MUTYH mutations and no dominant family pattern.", "2": "Homologous recombination defects (BRCA1/2) mainly cause breast, ovarian, prostate and pancreatic cancers.\n\n**Would be correct if** the family had **early breast and ovarian cancer**.", "4": "Telomere defects cause dyskeratosis congenita with marrow failure, nail dystrophy and leukoplakia.\n\n**Would be correct if** a young patient had **marrow failure, reticulate pigmentation and nail dystrophy**."}'),
  ('BCH-0083', 'Biochemistry', 'Molecular biology', 'DNA replication', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'During DNA replication, the lagging strand is synthesised as short Okazaki fragments, each started by an RNA primer. After the primers are removed and the gaps filled, which enzyme seals the remaining nicks in the sugar-phosphate backbone?', '["Primase", "Helicase", "Topoisomerase II", "DNA ligase", "Telomerase"]', 3, 3, '**DNA ligase** forms the final **phosphodiester bond** between adjacent fragments, using ATP (in humans).

## Enzymes of DNA replication
| Enzyme | Job | Clinical link |
|---|---|---|
| **Helicase** | Unwinds the double helix | **Bloom, Werner** syndromes (RecQ helicases) |
| Single-strand binding protein | Keeps strands apart | |
| **Topoisomerase I** | Cuts **one** strand to relieve supercoils | **Irinotecan, topotecan** |
| **Topoisomerase II** (gyrase in bacteria) | Cuts **both** strands | **Etoposide**, anthracyclines; **fluoroquinolones** (bacterial gyrase) |
| **Primase** | Lays down **RNA primer** | |
| DNA polymerase δ / ε (III in bacteria) | Synthesis 5''→3'' with 3''→5'' **proofreading** | |
| RNase H / pol I (bacteria) | Remove primers and fill gaps | |
| **DNA ligase** | **Seals nicks** | |
| **Telomerase** | Extends chromosome ends | Active in cancer and stem cells |

> Ligase links Okazaki fragments.', '{"0": "Primase makes the short RNA primers that start each fragment; it does not seal nicks.\n\n**Would be correct if** the question asked which enzyme **starts each Okazaki fragment**.", "1": "Helicase unwinds the double helix at the replication fork.\n\n**Would be correct if** the question asked which enzyme **separates the two strands** (defective in Bloom syndrome).", "2": "Topoisomerase II cuts both strands to relieve supercoiling and is targeted by etoposide and fluoroquinolones.\n\n**Would be correct if** the question asked which enzyme **ciprofloxacin** inhibits in bacteria.", "4": "Telomerase adds repeats to chromosome ends using its own RNA template.\n\n**Would be correct if** the question asked which enzyme **prevents chromosome shortening** in stem and cancer cells."}'),
  ('BCH-0084', 'Biochemistry', 'Molecular biology', 'DNA replication', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Most human somatic cells lose a little DNA from the ends of their chromosomes with each division and eventually stop dividing. Cancer cells avoid this. Which property describes the enzyme that maintains chromosome ends in cancer cells?', '["A DNA-dependent RNA polymerase", "A reverse transcriptase that carries its own RNA template", "An RNA-dependent RNA polymerase", "A DNA-dependent DNA polymerase that needs no template", "An endonuclease that removes RNA primers"]', 1, 1, '**Telomerase** is a **ribonucleoprotein reverse transcriptase**. Its protein part (**TERT**) copies its own **RNA template** to add **TTAGGG** repeats to the 3'' end of chromosomes.

```flow
Lagging strand cannot be completed at the chromosome end (end-replication problem)
→ telomeres shorten each division
→ critically short telomeres → senescence or apoptosis (Hayflick limit)
Telomerase (TERT + RNA template) → adds TTAGGG repeats → unlimited division
```

## Where telomerase is active
| Cells | Activity |
|---|---|
| Germ cells, stem cells, activated lymphocytes | Active |
| Most somatic cells | Low or absent |
| **~90% of cancers** | **Reactivated** (immortality) |

**Dyskeratosis congenita**: telomerase defects → marrow failure, nail dystrophy, leukoplakia, pulmonary fibrosis.

> Telomerase = reverse transcriptase with its own RNA template.', '{"0": "A DNA-dependent RNA polymerase transcribes genes into RNA (RNA polymerase I, II, III).\n\n**Would be correct if** the question asked about the enzyme **α-amanitin** blocks (RNA polymerase II).", "2": "RNA-dependent RNA polymerases are used by RNA viruses such as hepatitis C and influenza to copy their genomes.\n\n**Would be correct if** the question asked which enzyme **sofosbuvir** inhibits in hepatitis C.", "3": "No DNA polymerase extends chromosomes without a template; telomerase uses its own RNA as template.\n\n**Would be correct if** the question asked about **terminal deoxynucleotidyl transferase (TdT)**, which adds random nucleotides in V(D)J recombination and marks lymphoblasts.", "4": "Primer removal is done by RNase H and DNA polymerase I in bacteria; it does not lengthen telomeres.\n\n**Would be correct if** the question asked how **RNA primers are removed** from Okazaki fragments."}'),
  ('BCH-0085', 'Biochemistry', 'Molecular biology', 'Transcription', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A family is admitted 12 hours after eating wild mushrooms. After severe vomiting and diarrhoea they seem to improve, but over the next 2 days they develop rising transaminases and acute liver failure. The toxin inhibits which enzyme?', '["RNA polymerase I", "RNA polymerase II", "DNA polymerase δ", "Elongation factor 2", "Peptidyl transferase of the 60S subunit"]', 1, 1, '**Amanita phalloides** (death cap) contains **α-amanitin**, which inhibits **RNA polymerase II**, so **mRNA synthesis stops**. The liver is hit hardest because it takes up the toxin through enterohepatic circulation.

## Eukaryotic RNA polymerases
| Polymerase | Makes | α-amanitin |
|---|---|---|
| **I** | **rRNA** (28S, 18S, 5.8S) in the nucleolus | Resistant |
| **II** | **mRNA**, most snRNA, miRNA | **Very sensitive** |
| **III** | **tRNA**, 5S rRNA | Moderately sensitive |

Mnemonic: polymerases I, II, III make rRNA, mRNA, tRNA ("**R**ead **M**y **T**ext").

## Inhibitors of gene expression
| Agent | Target |
|---|---|
| **α-Amanitin** | **RNA pol II** |
| Rifampicin | Bacterial RNA polymerase |
| Actinomycin D | DNA (intercalates), blocks transcription |
| **Diphtheria toxin**, Pseudomonas exotoxin A | **EF-2** (translation) |
| Shiga toxin, ricin | **60S** rRNA |

> Death cap mushroom → α-amanitin → RNA polymerase II → liver failure.', '{"0": "RNA polymerase I makes rRNA and is resistant to α-amanitin.\n\n**Would be correct if** the question asked which polymerase makes **rRNA in the nucleolus**.", "2": "DNA polymerase δ replicates DNA; α-amanitin does not inhibit it.\n\n**Would be correct if** the question asked which enzyme synthesises the **lagging strand** in human DNA replication.", "3": "EF-2 is inactivated by diphtheria toxin and Pseudomonas exotoxin A, which ADP-ribosylate it.\n\n**Would be correct if** the patient had **pharyngitis with a grey pseudomembrane** and myocarditis.", "4": "Shiga toxin and ricin damage the 60S ribosomal subunit and stop translation.\n\n**Would be correct if** a child had **bloody diarrhoea followed by haemolytic uraemic syndrome**."}'),
  ('BCH-0086', 'Biochemistry', 'Molecular biology', 'RNA processing', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 30-year-old woman has a malar rash, arthritis and proteinuria. Among her antibodies is anti-Smith (anti-Sm), which is highly specific for her disease. Anti-Sm antibodies are directed against proteins of which cellular structure?', '["Double-stranded DNA", "Histones of the nucleosome", "Small nuclear ribonucleoproteins (snRNPs) of the spliceosome", "Centromere proteins", "Topoisomerase I"]', 2, 2, '**Anti-Smith** antibodies target the core proteins of **snRNPs**, the components of the **spliceosome** that remove **introns** from pre-mRNA. Anti-Sm is **highly specific for SLE**.

## Pre-mRNA processing (eukaryotes, in the nucleus)
| Step | Detail |
|---|---|
| **5'' cap** | 7-methylguanosine cap: protects mRNA, needed for translation |
| **Splicing** | Spliceosome (**snRNPs**) removes **introns** (GU...AG), joins exons |
| **3'' poly-A tail** | After the AAUAAA signal; protects mRNA, helps export |

## Autoantibodies to know
| Antibody | Disease |
|---|---|
| **Anti-dsDNA**, **anti-Sm** | **SLE** (specific) |
| **Anti-U1 RNP** | **Mixed connective tissue disease** |
| **Anti-histone** | **Drug-induced lupus** |
| **Anti-centromere** | **Limited scleroderma (CREST)** |
| **Anti-Scl-70** (topoisomerase I) | **Diffuse systemic sclerosis** |

**Splice-site mutations** cause some **β-thalassaemias**.

> Anti-Sm = snRNPs of the spliceosome = SLE.', '{"0": "Anti-dsDNA is also SLE-specific and tracks nephritis activity, but it binds DNA, not snRNP proteins.\n\n**Would be correct if** the question asked which antibody **correlates with lupus nephritis activity**.", "1": "Anti-histone antibodies are typical of drug-induced lupus.\n\n**Would be correct if** she had lupus features while taking **hydralazine, procainamide or isoniazid**.", "3": "Anti-centromere antibodies are typical of limited scleroderma (CREST).\n\n**Would be correct if** she had **calcinosis, Raynaud phenomenon, sclerodactyly and telangiectasia**.", "4": "Anti-topoisomerase I (anti-Scl-70) is typical of diffuse systemic sclerosis.\n\n**Would be correct if** she had **widespread skin thickening and interstitial lung disease**."}'),
  ('BCH-0087', 'Biochemistry', 'Molecular biology', 'Mutations', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'In sickle cell disease, a single base change (GAG → GTG) in codon 6 of the β-globin gene replaces glutamic acid with valine. What type of mutation is this?', '["Silent mutation", "Missense mutation", "Nonsense mutation", "Frameshift mutation", "Splice-site mutation"]', 1, 1, 'A **missense mutation** is a point mutation that changes a codon so it codes for a **different amino acid**. In sickle cell disease, hydrophobic **valine** replaces charged **glutamate**, so deoxygenated HbS polymerises.

## Types of mutation
| Mutation | Effect | Example |
|---|---|---|
| **Silent** | Same amino acid (third-base wobble) | |
| **Missense** | Different amino acid | **Sickle cell** (Glu→Val), HbC (Glu→Lys) |
| **Nonsense** | **Stop codon** (UAA, UAG, UGA) → truncated protein | Some β⁰-thalassaemias, some DMD |
| **Frameshift** | Insertion/deletion not a multiple of 3 | **Duchenne muscular dystrophy**, Tay-Sachs (common variant) |
| In-frame deletion | Loses amino acids, frame kept | **Cystic fibrosis ΔF508**, **Becker** MD |
| **Splice-site** | Abnormal intron removal | **β-thalassaemia**, some cancers |

Severity is usually: silent < missense < nonsense, frameshift.

> Sickle cell: point mutation, missense, Glu6Val.', '{"0": "A silent mutation changes the codon but not the amino acid; here valine replaces glutamate.\n\n**Would be correct if** GAG changed to **GAA**, which still codes for glutamate.", "2": "A nonsense mutation creates a stop codon and a truncated protein.\n\n**Would be correct if** the codon had changed to **UAG, UAA or UGA**, as in some β⁰-thalassaemias.", "3": "A frameshift needs an insertion or deletion that is not a multiple of three, altering all downstream codons.\n\n**Would be correct if** a **single base were deleted**, as in many cases of Duchenne muscular dystrophy.", "4": "Splice-site mutations alter intron-exon junctions and cause abnormal mRNA processing.\n\n**Would be correct if** the mutation were at a **GT...AG intron boundary**, as in many β⁺-thalassaemias."}'),
  ('BCH-0088', 'Biochemistry', 'Molecular biology', 'Mutations', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 40-year-old man has chorea, irritability and memory decline. His father developed similar symptoms at 52 and his grandfather at 60. Genetic testing shows an expanded CAG repeat in the HTT gene. Why do symptoms begin earlier in each generation?', '["The trinucleotide repeat expands further when passed on, especially through the father", "Each generation has a new point mutation in the same gene", "Mitochondrial heteroplasmy increases with each generation", "Genomic imprinting silences the maternal allele", "Incomplete penetrance decreases in later generations"]', 0, 0, '**Anticipation**: earlier onset and greater severity in successive generations. It occurs in **trinucleotide repeat disorders**, because the unstable repeat **expands during gametogenesis**. In **Huntington disease**, expansion is greatest in **spermatogenesis** (paternal transmission).

## Trinucleotide repeat disorders
| Disease | Repeat | Inheritance | Expands mainly via |
|---|---|---|---|
| **Huntington disease** | **CAG** (polyglutamine) | AD | **Father** |
| **Fragile X** | **CGG** | X-linked | **Mother** |
| **Myotonic dystrophy** | **CTG** | AD | Mother (congenital form) |
| **Friedreich ataxia** | **GAA** | **AR** | — |
| Spinocerebellar ataxias | CAG | AD | |

Huntington: **> 40 CAG repeats** = full penetrance; caudate atrophy; GABA and ACh fall in the striatum.

> Anticipation = repeat expansion. Huntington expands through the father; fragile X through the mother.', '{"1": "A new point mutation in each generation would be extremely unlikely and would not explain progressively earlier onset.\n\n**Would be correct if** the question were about a **de novo** mutation in a child of unaffected parents, such as many cases of achondroplasia.", "2": "Mitochondrial heteroplasmy causes variable expression in maternally inherited disorders, not transmission from father to son.\n\n**Would be correct if** the disease passed **only through the mother**, as in MELAS or Leber optic neuropathy.", "3": "Imprinting silences one parental allele (Prader-Willi, Angelman) but does not cause anticipation.\n\n**Would be correct if** the phenotype depended on **which parent passed on a 15q11-13 deletion**.", "4": "Penetrance does not change across generations; Huntington with > 40 repeats is fully penetrant.\n\n**Would be correct if** the question asked about a disease where **some carriers never show symptoms**, such as BRCA1 or hereditary haemochromatosis."}'),
  ('BCH-0089', 'Biochemistry', 'Molecular biology', 'Nucleotide metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 2-year-old boy has delayed motor development, writhing movements, and has started biting his lips and fingers. His nappies contain orange sand-like crystals. Serum uric acid is high. Which enzyme is deficient?', '["Xanthine oxidase", "Adenosine deaminase", "Uridine monophosphate synthase", "Hypoxanthine-guanine phosphoribosyltransferase", "Glucose-6-phosphatase"]', 3, 3, '**Lesch-Nyhan syndrome** (X-linked recessive): near-total deficiency of **HGPRT**, the **purine salvage** enzyme that recycles hypoxanthine and guanine back to IMP and GMP.

```flow
HGPRT absent
→ hypoxanthine and guanine not salvaged → degraded → URIC ACID ↑ (gout, stones, orange crystals)
→ PRPP not used → PRPP ↑ → de novo purine synthesis ↑ → even more uric acid
→ neurological damage (basal ganglia) → dystonia, choreoathetosis, SELF-MUTILATION
```

## Purine disorders
| Disorder | Enzyme | Features |
|---|---|---|
| **Lesch-Nyhan** | **HGPRT** (X-linked) | **Self-mutilation**, dystonia, hyperuricaemia |
| **ADA deficiency** | **Adenosine deaminase** | **SCID** |
| Gout (primary) | Mostly under-excretion; rarely PRPP synthetase overactivity | |
| Von Gierke | G6Pase | Secondary hyperuricaemia |

**Treatment**: **allopurinol** (reduces uric acid, but **not** the neurological features).

> HGPRT: "He''s Got Purine Recovery Trouble": self-mutilation + gout in a boy.', '{"0": "Xanthine oxidase deficiency causes **low** uric acid with xanthine stones.\n\n**Would be correct if** the child had **very low serum uric acid and xanthine stones**.", "1": "Adenosine deaminase deficiency causes severe combined immunodeficiency, not hyperuricaemia.\n\n**Would be correct if** an infant had **recurrent severe infections, thrush and absent lymphocytes**.", "2": "UMP synthase deficiency is a pyrimidine disorder with orotic aciduria and megaloblastic anaemia.\n\n**Would be correct if** a child had **megaloblastic anaemia not responding to B12 or folate** and orotic acid crystals.", "4": "Glucose-6-phosphatase deficiency raises uric acid but causes fasting hypoglycaemia and hepatomegaly, not self-mutilation.\n\n**Would be correct if** the child had **hypoglycaemia, lactic acidosis and a large liver**."}'),
  ('BCH-0090', 'Biochemistry', 'Molecular biology', 'Nucleotide metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'An infant has recurrent severe pneumonia, chronic diarrhoea, persistent oral thrush and failure to thrive. Lymphocyte counts are very low and there is no thymic shadow on chest X-ray. Toxic deoxyadenosine metabolites are high in red cells. Which enzyme is deficient?', '["Hypoxanthine-guanine phosphoribosyltransferase", "Purine nucleoside phosphorylase", "Ribonucleotide reductase", "Thymidylate synthase", "Adenosine deaminase"]', 0, 4, '**Adenosine deaminase (ADA) deficiency** (autosomal recessive) is a common cause of **severe combined immunodeficiency (SCID)**. Without ADA, **deoxyadenosine** and **dATP** accumulate. dATP inhibits **ribonucleotide reductase**, so DNA synthesis stops in rapidly dividing lymphocytes.

```flow
ADA absent → deoxyadenosine ↑ → dATP ↑ in lymphocytes
→ ribonucleotide reductase inhibited → no dNTPs → no DNA synthesis
→ T and B cells die → SCID
```

## SCID causes
| Cause | Inheritance | Cells |
|---|---|---|
| **IL-2Rγ (common γ chain)** | **X-linked** (commonest) | T−, B+, NK− |
| **ADA deficiency** | AR | T−, B−, NK− |
| RAG1/2 | AR | T−, B−, NK+ |
| PNP deficiency | AR | T cells mainly, with neurology |

**Treatment**: haematopoietic stem cell transplant, enzyme replacement (PEG-ADA), **gene therapy** (ADA-SCID was the first). Avoid live vaccines and give irradiated blood.

> SCID with toxic deoxyadenosine = ADA deficiency.', '{"0": "HGPRT deficiency (Lesch-Nyhan) causes hyperuricaemia and self-mutilation, not immunodeficiency.\n\n**Would be correct if** the boy had **self-biting, dystonia and orange urate crystals**.", "1": "PNP deficiency mainly affects T cells and is accompanied by neurological problems and low uric acid; deoxyguanosine rather than deoxyadenosine accumulates.\n\n**Would be correct if** an infant had **T-cell deficiency with spasticity and very low uric acid**.", "2": "Ribonucleotide reductase is the enzyme **inhibited** by dATP in ADA deficiency, not the deficient one.\n\n**Would be correct if** the question asked which enzyme **hydroxyurea** inhibits.", "3": "Thymidylate synthase makes dTMP and is inhibited by 5-fluorouracil.\n\n**Would be correct if** the question asked for the target of **5-fluorouracil**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0091', 'Biochemistry', 'Molecular biology', 'Translation', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Translation of almost every human mRNA starts at the same codon, which also sets the reading frame. What is this start codon, and which amino acid does it carry in human cytosolic proteins?', '["AUG, coding for N-formylmethionine", "UAG, coding for tryptophan", "AUG, coding for methionine", "GUG, coding for valine", "UGA, coding for selenocysteine"]', 2, 2, 'Eukaryotic translation starts at **AUG**, read by the initiator tRNA carrying **methionine**. The 40S subunit scans from the 5'' cap to the first AUG in a good context (Kozak sequence).

## Prokaryotes vs eukaryotes
| Feature | Prokaryotes | **Eukaryotes** |
|---|---|---|
| Ribosome | **70S** (30S + 50S) | **80S** (40S + 60S) |
| First amino acid | **N-formylmethionine** (fMet) | **Methionine** |
| Start recognition | Shine-Dalgarno sequence | 5'' cap scanning |
| Coupled with transcription | Yes | No |

**fMet** peptides from bacteria (and mitochondria) are **chemotactic for neutrophils**.

## Special codons
| Codon | Meaning |
|---|---|
| **AUG** | Start + methionine |
| **UAA, UAG, UGA** | **Stop** |
| UGA (with a special signal) | Selenocysteine |

> Start codon AUG = methionine (fMet in bacteria).', '{"0": "N-formylmethionine starts translation in **bacteria** and mitochondria, not in the human cytosol.\n\n**Would be correct if** the question asked about protein synthesis in **bacteria**.", "1": "UAG is a stop codon; tryptophan is coded by UGG.\n\n**Would be correct if** the question asked for a **stop codon** (amber).", "3": "GUG codes for valine and can rarely act as a start codon in bacteria.\n\n**Would be correct if** the question asked for a **valine codon**, such as the one created by the sickle mutation.", "4": "UGA is normally a stop codon; it codes for selenocysteine only with a special downstream signal.\n\n**Would be correct if** the question asked how **selenocysteine** is placed in glutathione peroxidase."}'),
  ('BCH-0092', 'Biochemistry', 'Molecular biology', 'Genetic code', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Many point mutations in the third position of a codon do not change the amino acid in the protein. Which feature of the genetic code explains this?', '["Universality", "Non-overlapping reading", "Unambiguity", "Absence of punctuation (commaless code)", "Degeneracy, with wobble at the third base"]', 0, 4, 'The code is **degenerate (redundant)**: 61 sense codons code for only 20 amino acids, so most amino acids have **more than one codon**. These usually differ at the **third base**, where pairing with the tRNA anticodon is less strict (**wobble**). So many third-position changes are **silent mutations**.

## Features of the genetic code
| Feature | Meaning |
|---|---|
| **Degenerate** | Several codons → one amino acid (only **Met** and **Trp** have one codon) |
| **Unambiguous** | Each codon → only one amino acid |
| **Universal** | Same in nearly all organisms (exceptions: **mitochondria**, some protozoa) |
| **Non-overlapping**, commaless | Read in consecutive triplets from a fixed start |

> Third-base change, same amino acid = degeneracy (wobble).', '{"0": "Universality means the same code is used by nearly all organisms; it does not explain silent mutations.\n\n**Would be correct if** the question asked why a **human gene can be expressed in bacteria** to make recombinant insulin.", "1": "Non-overlapping means each base belongs to only one codon.\n\n**Would be correct if** the question asked why a single point mutation changes **only one amino acid**, not three.", "2": "Unambiguity means each codon specifies only one amino acid, the opposite of what explains silent changes.\n\n**Would be correct if** the question asked why **one codon cannot code for two different amino acids**.", "3": "The commaless nature means there are no spacers between codons, which is why insertions cause frameshifts.\n\n**Would be correct if** the question asked why a **single-base insertion** alters all downstream amino acids."}'),
  ('BCH-0093', 'Biochemistry', 'Molecular biology', 'Post-translational modification', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 1-year-old child has coarse facial features, gingival hyperplasia, restricted joint movement and severe developmental delay. Lysosomal enzyme levels are very high in plasma but low inside fibroblasts, which contain many inclusions. What processing step fails?', '["Hydroxylation of proline residues in the endoplasmic reticulum", "Ubiquitination of misfolded proteins", "Addition of mannose-6-phosphate to lysosomal enzymes in the Golgi apparatus", "Cleavage of the signal peptide in the endoplasmic reticulum", "γ-Carboxylation of glutamate residues"]', 2, 2, '**I-cell disease (mucolipidosis II)**: deficiency of **N-acetylglucosamine-1-phosphotransferase** in the **cis-Golgi**. Lysosomal enzymes are not tagged with **mannose-6-phosphate**, so they are **secreted** instead of being sent to lysosomes.

```flow
Lysosomal enzyme made on RER → Golgi
Phosphotransferase absent → no mannose-6-phosphate tag
→ not recognised by M6P receptor → secreted into blood (plasma levels HIGH)
→ lysosomes empty of enzymes → undigested material → inclusion (I) cells
```

## Protein targeting
| Signal | Destination |
|---|---|
| N-terminal **signal peptide** (SRP) | Rough ER → secretion or membrane |
| **Mannose-6-phosphate** | **Lysosome** |
| KDEL | Stays in ER |
| Nuclear localisation signal | Nucleus |

I-cell disease is like a severe Hurler syndrome but earlier onset, without corneal clouding, and with high plasma enzymes.

> High plasma lysosomal enzymes + inclusions = I-cell disease (no mannose-6-phosphate).', '{"0": "Failure of proline hydroxylation (vitamin C deficiency) weakens collagen and causes scurvy.\n\n**Would be correct if** the child had **bleeding gums, perifollicular haemorrhage and painful subperiosteal bleeds**.", "1": "Ubiquitination targets proteins for proteasomal destruction, not lysosomal delivery.\n\n**Would be correct if** the question asked how **misfolded cytosolic proteins** are marked for degradation.", "3": "Signal peptide cleavage directs proteins into the ER; lysosomal enzymes here are made and secreted normally.\n\n**Would be correct if** a defect stopped proteins **entering the ER at all**.", "4": "γ-Carboxylation needs vitamin K and activates clotting factors II, VII, IX and X.\n\n**Would be correct if** a newborn had **bleeding from vitamin K deficiency**."}'),
  ('BCH-0094', 'Biochemistry', 'Molecular biology', 'Molecular techniques', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A boy with suspected muscular dystrophy has a muscle biopsy. The laboratory separates the muscle proteins by gel electrophoresis, transfers them to a membrane and probes with a labelled antibody against dystrophin. What is this technique?', '["Western blot", "Southern blot", "Northern blot", "Polymerase chain reaction", "Fluorescence in situ hybridisation"]', 0, 0, 'A **Western blot** detects a specific **protein** using an **antibody** after size separation by gel electrophoresis. It shows both **presence** and **size** (absent dystrophin in Duchenne; reduced or truncated in Becker).

## Blotting: what is detected
| Technique | Detects | Probe |
|---|---|---|
| **Southern** | **DNA** | DNA probe |
| **Northern** | **RNA** | DNA/RNA probe |
| **Western** | **Protein** | **Antibody** |
| Southwestern | DNA-binding proteins | DNA probe |

Mnemonic: **SNoW DRoP** (Southern DNA, Northern RNA, Western Protein).

## Other techniques
| Technique | Use |
|---|---|
| **PCR** | Amplifies DNA; detects infection, mutations |
| **FISH** | Fluorescent probe on chromosomes: microdeletions (DiGeorge), translocations |
| **ELISA** | Detects antigen or antibody in fluid |
| Karyotype | Numerical and large structural chromosome changes |

> Protein + antibody = Western blot.', '{"1": "Southern blot detects DNA sequences with a DNA probe.\n\n**Would be correct if** the lab were looking for a **DNA deletion or restriction pattern** with a labelled DNA probe.", "2": "Northern blot detects RNA, showing gene expression.\n\n**Would be correct if** the lab measured **dystrophin mRNA** levels.", "3": "PCR amplifies DNA sequences; it does not use antibodies on a membrane.\n\n**Would be correct if** the lab **amplified the dystrophin gene exons** to look for deletions.", "4": "FISH uses fluorescent DNA probes on chromosomes or nuclei.\n\n**Would be correct if** the lab were looking for a **22q11 microdeletion** in suspected DiGeorge syndrome."}'),
  ('BCH-0095', 'Biochemistry', 'Molecular biology', 'Molecular techniques', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'In the polymerase chain reaction, the reaction mix is repeatedly heated to about 94 °C, cooled to about 55 °C and warmed to about 72 °C. Why must the DNA polymerase used be heat-stable (for example, Taq polymerase)?', '["It must bind the primers to the template at 94 °C", "It must cut the DNA at specific sequences before amplification", "It must make an RNA copy of the DNA first", "It must survive the repeated high-temperature denaturation step that separates the DNA strands", "It must join the amplified fragments together"]', 3, 3, 'PCR amplifies a target DNA sequence exponentially through repeated cycles. Each cycle starts by **heating to ~94 °C** to separate the strands. An ordinary polymerase would be destroyed. **Taq polymerase** (from *Thermus aquaticus*, a hot-spring bacterium) survives.

```flow
1. Denaturation ~94 °C → strands separate
2. Annealing ~55 °C → primers bind flanking sequences
3. Extension ~72 °C → Taq polymerase extends primers
Repeat 25–35 cycles → ~2^n copies
```

## PCR variants
| Variant | Use |
|---|---|
| **RT-PCR** | RNA → cDNA (reverse transcriptase) then PCR: **viral RNA** (HIV load, SARS-CoV-2) |
| Real-time (quantitative) PCR | Measures amount during amplification |
| Multiplex PCR | Several targets at once (e.g. DMD exon deletions) |

> Taq survives the 94 °C denaturation step.', '{"0": "Primers bind at the lower **annealing** temperature (~55 °C), not at 94 °C.\n\n**Would be correct if** the question asked what happens in the **annealing** step.", "1": "Cutting DNA at specific sequences is done by **restriction endonucleases**, not the polymerase.\n\n**Would be correct if** the question asked about **restriction fragment length polymorphism** (RFLP) analysis.", "2": "Making an RNA copy is transcription; RT-PCR does the reverse (RNA to DNA) using reverse transcriptase.\n\n**Would be correct if** the question asked which enzyme makes **cDNA from viral RNA** before PCR.", "4": "Joining fragments is the job of **DNA ligase**, used in cloning, not PCR.\n\n**Would be correct if** the question asked how a gene is **inserted into a plasmid vector**."}'),
  ('BCH-0096', 'Biochemistry', 'Molecular biology', 'Epigenetics', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 4-year-old boy had poor feeding and hypotonia as a baby. He now eats constantly and is obese, with small hands and feet, hypogonadism and mild learning difficulty. Testing shows a deletion at chromosome 15q11-q13 on the copy inherited from his father. What is the genetic mechanism?', '["Genomic imprinting: the maternal copy of the region is normally silenced", "Anticipation from trinucleotide repeat expansion", "Mitochondrial inheritance", "Uniparental disomy of the paternal chromosome 15", "X-linked recessive inheritance"]', 0, 0, '**Prader-Willi syndrome**: loss of **paternal** gene expression from **15q11-q13**. In this region the **maternal** genes are normally **silenced by methylation (imprinting)**, so if the paternal copy is deleted, nothing is expressed.

## Prader-Willi vs Angelman
| | **Prader-Willi** | **Angelman** |
|---|---|---|
| Missing expression | **Paternal** | **Maternal** (UBE3A) |
| Causes | **Paternal deletion** (70%), **maternal UPD** (25%) | **Maternal deletion**, **paternal UPD**, UBE3A mutation |
| Features | Neonatal hypotonia, **hyperphagia, obesity**, hypogonadism, small hands/feet | **Happy puppet**: laughter, seizures, ataxia, severe ID |

Mnemonic: **P**rader-Willi = **P**aternal missing; **A**ngelman = **M**aternal missing ("Angel Mother").

**Epigenetics**: heritable changes in expression **without changes in DNA sequence** (DNA methylation, histone modification).

> Paternal 15q deletion + obesity + hypotonia = Prader-Willi (imprinting).', '{"1": "Anticipation from repeat expansion occurs in Huntington disease, fragile X and myotonic dystrophy.\n\n**Would be correct if** symptoms appeared **earlier in each generation** with an expanded repeat.", "2": "Mitochondrial disorders pass only through the mother and affect energy-hungry tissues.\n\n**Would be correct if** he had **lactic acidosis, myopathy and stroke-like episodes** inherited from his mother (MELAS).", "3": "Paternal uniparental disomy of 15 would give two paternal copies and cause **Angelman**, not Prader-Willi.\n\n**Would be correct if** the child had **happy demeanour, seizures and ataxia** with two paternal chromosome 15s.", "4": "X-linked recessive disease would not involve chromosome 15.\n\n**Would be correct if** the defect were on the **X chromosome**, as in Duchenne muscular dystrophy or haemophilia."}'),
  ('BCH-0097', 'Biochemistry', 'Molecular biology', 'Nucleotide metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A patient receiving high-dose methotrexate for osteosarcoma is given folinic acid (leucovorin) 24 hours later to prevent severe mucositis and marrow suppression. Which enzyme does methotrexate inhibit?', '["Thymidylate synthase", "Ribonucleotide reductase", "Dihydrofolate reductase", "Dihydroorotate dehydrogenase", "Inosine monophosphate dehydrogenase"]', 2, 2, '**Methotrexate** inhibits **dihydrofolate reductase (DHFR)**, which regenerates **tetrahydrofolate (THF)** from dihydrofolate. Without THF, cells cannot make **dTMP** (thymidine) or purines, so DNA synthesis stops.

```flow
dUMP + N5,N10-methylene-THF → (thymidylate synthase) → dTMP + DHF
DHF → (DHFR) → THF  ✗ blocked by methotrexate
→ THF ↓ → dTMP ↓ + purines ↓ → DNA synthesis stops
Folinic acid (leucovorin) is already reduced → bypasses DHFR → rescues normal cells
```

## Drugs acting on nucleotide synthesis
| Drug | Target |
|---|---|
| **Methotrexate**, trimethoprim (bacterial), pyrimethamine (protozoal) | **DHFR** |
| **5-Fluorouracil** | **Thymidylate synthase** |
| **Hydroxyurea** | **Ribonucleotide reductase** |
| **Leflunomide** | **Dihydroorotate dehydrogenase** |
| **Mycophenolate**, ribavirin | **IMP dehydrogenase** |
| 6-Mercaptopurine, azathioprine | Purine synthesis (via HGPRT activation) |

> Methotrexate → DHFR; rescue with folinic acid.', '{"0": "Thymidylate synthase is inhibited by 5-fluorouracil, whose toxicity is **worsened**, not rescued, by folinic acid.\n\n**Would be correct if** the drug were **5-fluorouracil** in colorectal cancer.", "1": "Ribonucleotide reductase is inhibited by hydroxyurea.\n\n**Would be correct if** the drug were **hydroxyurea** used in sickle cell disease to raise HbF.", "3": "Dihydroorotate dehydrogenase is inhibited by leflunomide in rheumatoid arthritis.\n\n**Would be correct if** the drug were **leflunomide**.", "4": "IMP dehydrogenase is inhibited by mycophenolate, which suppresses lymphocytes.\n\n**Would be correct if** the drug were **mycophenolate mofetil** after a kidney transplant."}'),
  ('BCH-0098', 'Biochemistry', 'Molecular biology', 'Gene expression', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Histone deacetylase inhibitors such as vorinostat are used in some lymphomas to reactivate silenced tumour-suppressor genes. What is the effect of increasing histone acetylation on chromatin?', '["Chromatin opens into euchromatin, increasing transcription", "Chromatin condenses into heterochromatin, reducing transcription", "DNA bases become methylated, silencing genes", "Histones are degraded, releasing free DNA", "DNA strands break, triggering apoptosis directly"]', 0, 0, 'Acetylation of **lysine** residues on histone tails removes their **positive charge**, so histones bind negatively charged DNA less tightly. Chromatin relaxes into **euchromatin**, and transcription factors can reach the DNA.

## Chromatin modifications
| Change | Effect on chromatin | Transcription |
|---|---|---|
| **Histone acetylation** (HATs) | **Opens** (euchromatin) | **↑** |
| **Histone deacetylation** (HDACs) | Closes (heterochromatin) | ↓ |
| **DNA methylation** (CpG islands) | Closes | **↓** (imprinting, X inactivation, tumour suppressor silencing) |
| Histone methylation | Either, depends on site | ↑ or ↓ |

## Heterochromatin vs euchromatin
| | Heterochromatin | Euchromatin |
|---|---|---|
| Appearance | Dense, dark | Light, open |
| Activity | Silent | **Active** |
| Example | **Barr body** (inactive X) | Active genes |

Mnemonic: **acetylation activates**, **methylation mutes** (DNA).

> More histone acetylation = open chromatin = more transcription.', '{"1": "Condensation into heterochromatin results from **deacetylation**, the process vorinostat blocks.\n\n**Would be correct if** the question asked about the effect of **histone deacetylase activity**.", "2": "DNA methylation is a separate silencing mark made by DNA methyltransferases.\n\n**Would be correct if** the drug were a **DNA methyltransferase inhibitor** such as azacitidine, or the question asked about imprinting.", "3": "Acetylation does not degrade histones; nucleosomes remain.\n\n**Would be correct if** the question asked about **apoptotic DNA fragmentation** into nucleosome-sized ladders.", "4": "Acetylation does not break DNA strands.\n\n**Would be correct if** the drug were a **topoisomerase II poison** such as etoposide, which leaves double-strand breaks."}'),
  ('BCH-0099', 'Biochemistry', 'Molecular biology', 'Mutations', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Two brothers in different families both have deletions in the dystrophin gene. One loses walking by age 10; the other is still walking at 30 with milder weakness. Muscle biopsy in the milder case shows reduced but present dystrophin. What best explains the difference?', '["The severe case is heterozygous; the milder case is homozygous", "The milder case has a trinucleotide repeat expansion", "The severe case inherited the deletion from his father", "The milder case has mitochondrial heteroplasmy", "The severe case has a frameshift deletion; the milder case has an in-frame deletion"]', 0, 4, 'Both **Duchenne (DMD)** and **Becker (BMD)** muscular dystrophy are X-linked and caused by **dystrophin** gene mutations, usually **deletions**. Severity depends on the **reading frame**, not the size of the deletion.

| | **Duchenne** | **Becker** |
|---|---|---|
| Mutation | **Frameshift** (or nonsense) | **In-frame** deletion |
| Dystrophin | **Absent** | **Reduced / shorter but working** |
| Onset | 2–5 years (Gowers sign) | Adolescence or later |
| Wheelchair | ~12 years | Often 30s or later |
| Death | 20s–30s (cardiorespiratory) | Middle age |

```flow
Frameshift deletion → all downstream codons wrong → early stop → no dystrophin → Duchenne
In-frame deletion (multiple of 3) → shortened but partly working dystrophin → Becker
```

**Exon-skipping drugs** (eteplirsen) try to turn a Duchenne frameshift into a Becker-like in-frame deletion.

> Duchenne = frameshift (no dystrophin). Becker = in-frame (some dystrophin).', '{"0": "Boys have one X chromosome, so they are hemizygous, not heterozygous or homozygous.\n\n**Would be correct if** the question asked about a **carrier mother** (heterozygous) with mild symptoms.", "1": "Dystrophinopathies are not trinucleotide repeat disorders.\n\n**Would be correct if** the milder disease were **myotonic dystrophy**, with a CTG repeat and myotonia.", "2": "Boys inherit their X chromosome from their mother; a father cannot pass an X-linked deletion to a son.\n\n**Would be correct if** the question were about an **autosomal dominant** disease passed from father to son.", "3": "Heteroplasmy applies to mitochondrial DNA, not the X-linked dystrophin gene.\n\n**Would be correct if** the disease were a **mitochondrial myopathy** inherited from the mother."}'),
  ('BCH-0100', 'Biochemistry', 'Molecular biology', 'Nucleotide metabolism', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 6-month-old infant has megaloblastic anaemia that does not respond to vitamin B12 or folic acid, along with failure to thrive. Urine contains large amounts of orotic acid, but blood ammonia is normal. Which treatment is specific for this condition?', '["Hydroxocobalamin injections", "Oral uridine (uridine triacetate)", "Sodium benzoate", "Allopurinol", "Low-protein diet with arginine"]', 1, 1, '**Hereditary orotic aciduria**: autosomal recessive deficiency of **UMP synthase** (orotate phosphoribosyltransferase + OMP decarboxylase). Pyrimidine synthesis stops at orotic acid, so DNA synthesis fails in dividing marrow cells: **megaloblastic anaemia** that does not respond to B12 or folate.

```flow
Glutamine + CO2 → (CPS-II, cytosol) → carbamoyl phosphate
→ ... → dihydroorotate → (DHODH) → OROTIC ACID
→ (UMP synthase) → UMP  ✗ blocked
→ orotic acid ↑ in urine, pyrimidines ↓ → megaloblastic anaemia
Uridine → UMP by salvage → bypasses the block and switches off CPS-II
```

## Orotic aciduria: two causes
| | **UMP synthase deficiency** | **OTC deficiency** |
|---|---|---|
| Ammonia | **Normal** | **High** |
| Anaemia | **Megaloblastic** | No |
| Pathway | Pyrimidine synthesis | Urea cycle |
| Treatment | **Uridine** | Protein restriction, ammonia scavengers |

> Megaloblastic anaemia not fixed by B12/folate + orotic acid + normal ammonia = UMP synthase deficiency → uridine.', '{"0": "Hydroxocobalamin treats B12 deficiency, which the stem has excluded.\n\n**Would be correct if** the anaemia responded to B12 and **methylmalonic acid** were raised.", "2": "Sodium benzoate lowers ammonia in urea cycle defects; ammonia here is normal.\n\n**Would be correct if** orotic aciduria came with **high ammonia** (OTC deficiency).", "3": "Allopurinol lowers uric acid; it can itself cause mild orotic aciduria by inhibiting OMP decarboxylase.\n\n**Would be correct if** the child had **hyperuricaemia** from Lesch-Nyhan syndrome.", "4": "A low-protein diet with arginine treats urea cycle disorders.\n\n**Would be correct if** the child had **hyperammonaemia** from a urea cycle defect."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Biochemistry', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BCH-0081' AND 'BCH-0100';

INSERT INTO question_counters (prefix, n) VALUES ('BCH', 100) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 100);
