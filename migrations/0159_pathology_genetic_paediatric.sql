-- PGET Paper I and FCPS Part 1: Pathology, Genetic and paediatric disorders, 20 questions (PAT-0081 to PAT-0100).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0081', 'Pathology', 'Genetic and paediatric disorders', 'Marfan syndrome', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A tall young man with long fingers, a high-arched palate and upward dislocation of the lenses dies suddenly of aortic dissection. Which protein is defective?', '["Type I collagen", "Type III collagen", "Elastin", "Dystrophin", "Fibrillin-1"]', 0, 4, '**Marfan syndrome** (autosomal dominant, **FBN1** on chromosome 15) affects **fibrillin-1**, the scaffold for **elastic fibres**. Fibrillin also holds **TGF-β** inactive; its loss frees TGF-β, which further weakens tissues (basis for trying losartan).

## Features
| System | Feature |
|---|---|
| **Skeletal** | Tall, long limbs (**arachnodactyly**), arm span > height, pectus, scoliosis, joint laxity |
| **Eye** | **Ectopia lentis (upward and outward)** |
| **Heart and vessels** | **Cystic medial degeneration** of aorta → **aortic root dilation**, **dissection**, aortic regurgitation; **mitral valve prolapse** |

Compare **homocystinuria**: similar body shape but lens dislocates **downward**, intellectual disability, **thrombosis**.

> Marfan: fibrillin-1, lens up, aortic dissection.', '{"0": "Type I collagen defects cause **osteogenesis imperfecta** (brittle bones, blue sclerae).\n\n**Would be correct if** the child had **multiple fractures**, blue sclerae and deafness.", "1": "Type III collagen defects cause **vascular Ehlers-Danlos syndrome** with arterial and bowel rupture.\n\n**Would be correct if** the patient had **thin translucent skin**, easy bruising and arterial rupture, without tall stature.", "2": "Elastin gene defects cause **supravalvular aortic stenosis** (Williams syndrome).\n\n**Would be correct if** the child had an **elfin face**, hypercalcaemia and a friendly personality.", "3": "Dystrophin defects cause **Duchenne** muscular dystrophy.\n\n**Would be correct if** a boy had **calf pseudohypertrophy** and a positive Gowers sign."}'),
  ('PAT-0082', 'Pathology', 'Genetic and paediatric disorders', 'Familial hypercholesterolaemia', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A 25-year-old man has tendon xanthomas on the Achilles tendons and an LDL cholesterol of 8 mmol/L. His father had an MI at 40. Which protein is most likely defective?', '["Lipoprotein lipase", "Apolipoprotein E", "HMG-CoA reductase", "LDL receptor", "ATP-binding cassette transporter A1"]', 3, 3, '**Familial hypercholesterolaemia** (autosomal dominant, most common severe single-gene lipid disorder) is a defect of the **LDL receptor** (or ApoB-100, or gain of function of PCSK9). Liver cells cannot take up LDL, so **LDL rises** and cells, sensing low cholesterol, make **more** (HMG-CoA reductase is not suppressed).

| Genotype | LDL | Coronary disease |
|---|---|---|
| **Heterozygote** (~1 in 250) | 2–3 × normal | MI in 40s |
| **Homozygote** | 5–6 × normal | **MI in childhood** |

Signs: **tendon xanthomas** (Achilles, extensor tendons of hand), xanthelasma, **corneal arcus** at a young age.

> Tendon xanthomas + high LDL + early MI = LDL receptor defect.', '{"0": "Lipoprotein lipase deficiency raises **chylomicrons and triglycerides**, not LDL.\n\n**Would be correct if** a child had **pancreatitis**, eruptive xanthomas and creamy plasma.", "1": "ApoE defects (E2/E2) cause **dysbetalipoproteinaemia** with remnant particles.\n\n**Would be correct if** the patient had **palmar crease xanthomas** and raised cholesterol and triglycerides.", "2": "HMG-CoA reductase is the target of statins and is not defective here.\n\n**Would be correct if** the question asked which enzyme **statins** inhibit.", "4": "ABCA1 defects cause **Tangier disease** with very low HDL.\n\n**Would be correct if** the patient had **orange tonsils** and very low HDL."}'),
  ('PAT-0083', 'Pathology', 'Genetic and paediatric disorders', 'Lysosomal storage diseases', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'An Ashkenazi Jewish infant develops progressive weakness, an exaggerated startle response and loses milestones. There is a cherry-red spot on the macula but no hepatosplenomegaly. Which enzyme is deficient?', '["Sphingomyelinase (Niemann-Pick disease)", "Glucocerebrosidase (Gaucher disease)", "α-L-iduronidase (Hurler syndrome)", "Hexosaminidase A (Tay-Sachs disease)", "Arylsulfatase A (metachromatic leukodystrophy)"]', 3, 3, '**Tay-Sachs**: **hexosaminidase A** deficiency → **GM2 ganglioside** builds up in neurons (lysosomes swell with "onion skin" whorls). Infants decline from 6 months, with **cherry-red spot**, hyperacusis, blindness, death by 2–4 years. **No hepatosplenomegaly**.

## Lysosomal storage diseases
| Disease | Enzyme | Clues |
|---|---|---|
| **Tay-Sachs** | **Hexosaminidase A** | Cherry-red spot, **no** organomegaly |
| **Niemann-Pick** | **Sphingomyelinase** | Cherry-red spot **+ hepatosplenomegaly**, foam cells |
| **Gaucher** (most common) | **Glucocerebrosidase** | Hepatosplenomegaly, **bone crises**, pancytopenia, "crumpled tissue paper" cells |
| **Fabry** (X-linked) | **α-galactosidase A** | Painful hands/feet, angiokeratomas, renal failure |
| **Krabbe** | Galactocerebrosidase | Globoid cells, optic atrophy |
| **Metachromatic leukodystrophy** | **Arylsulfatase A** | Demyelination |
| **Hurler** | **α-L-iduronidase** | Corneal clouding, coarse face |
| **Hunter** (X-linked) | Iduronate sulfatase | **No** corneal clouding, aggressive |
| **Pompe** | Acid maltase | Cardiomegaly |

> Cherry-red spot without big liver = Tay-Sachs; with big liver = Niemann-Pick.', '{"0": "Niemann-Pick also has a cherry-red spot but with **hepatosplenomegaly** and foam cells.\n\n**Would be correct if** the infant had a **large liver and spleen** with lipid-laden foam cells.", "1": "Gaucher disease has hepatosplenomegaly and bone disease, usually no cherry-red spot.\n\n**Would be correct if** an adult had **splenomegaly**, bone pain and Erlenmeyer flask femurs.", "2": "Hurler syndrome causes corneal clouding and coarse features.\n\n**Would be correct if** a child had **gargoyle-like facies**, corneal clouding and joint stiffness.", "4": "Metachromatic leukodystrophy causes demyelination with ataxia.\n\n**Would be correct if** a toddler lost walking ability with **peripheral neuropathy** and urine sulfatides."}'),
  ('PAT-0084', 'Pathology', 'Genetic and paediatric disorders', 'Cystic fibrosis', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A child has recurrent chest infections, bulky greasy stools and failure to thrive. Sweat chloride is 80 mmol/L. What is the most common mutation, and what does it do?', '["A gating mutation that keeps CFTR permanently open", "ΔF508 in CFTR: the protein misfolds and is degraded before reaching the cell membrane", "A deletion in the dystrophin gene", "Loss of the epithelial sodium channel", "A trinucleotide repeat in FMR1"]', 1, 1, '**Cystic fibrosis** (autosomal recessive, chromosome 7) affects **CFTR**, a **chloride channel** (ATP-gated). The most common mutation, **ΔF508** (loss of phenylalanine at 508), causes **misfolding**: the protein is retained in the ER and **degraded**, so little reaches the membrane.

## Effects
| Tissue | Defect | Result |
|---|---|---|
| **Airways** | Cl− not secreted, **Na+ absorbed more** (ENaC) → dehydrated mucus | **Bronchiectasis**, *Pseudomonas*, *Staph aureus* infection |
| **Pancreas** | Thick secretions block ducts | **Malabsorption**, steatorrhoea, fat-soluble vitamin deficiency, CF-related diabetes |
| **Gut** | | **Meconium ileus** in newborn |
| **Sweat glands** | Cl− **not reabsorbed** | **Salty sweat** (sweat Cl− > 60 mmol/L) |
| **Male tract** | | **Absent vas deferens** → infertility |
| Liver | | Biliary cirrhosis |

**Modulators**: elexacaftor-tezacaftor-ivacaftor (correctors + potentiator).

> CF: ΔF508 misfolding; salty sweat; lungs, pancreas, vas.', '{"0": "Gating mutations (e.g. G551D) keep the channel **closed**, and are treated with ivacaftor; they are not the most common.\n\n**Would be correct if** the question asked about a mutation that reaches the membrane but **fails to open** (ivacaftor-responsive).", "2": "Dystrophin deletions cause Duchenne muscular dystrophy.\n\n**Would be correct if** a boy had **progressive proximal weakness** and a very high CK.", "3": "ENaC is actually **overactive** in CF airways.\n\n**Would be correct if** the question asked about **pseudohypoaldosteronism type 1** (ENaC loss: salt wasting, hyperkalaemia).", "4": "FMR1 repeat causes fragile X syndrome.\n\n**Would be correct if** a boy had **intellectual disability**, large ears and macro-orchidism."}'),
  ('PAT-0085', 'Pathology', 'Genetic and paediatric disorders', 'Trisomy 21', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A baby with Down syndrome is born to a 43-year-old mother. What is the most common cause of trisomy 21?', '["Robertsonian translocation inherited from a parent", "Meiotic non-disjunction, usually in the mother''s first meiotic division", "Mosaicism after fertilisation", "Paternal uniparental disomy", "Microdeletion on chromosome 21"]', 1, 1, 'About **95%** of Down syndrome is from **meiotic non-disjunction**, mostly **maternal meiosis I**; risk rises sharply with **maternal age**. About **4%** are **Robertsonian translocations** (often 14;21, may be inherited; recurrence risk high), and **1%** mosaicism (milder).

## Features of Down syndrome
| System | Feature |
|---|---|
| Face, hands | Flat face, upslanting eyes, epicanthic folds, **single palmar crease**, sandal gap |
| **Heart** (40%) | **Atrioventricular septal defect** (endocardial cushion), VSD |
| **Gut** | **Duodenal atresia** (double bubble), Hirschsprung disease |
| **Blood** | **ALL**, **AML (M7)**, transient myeloproliferative disorder |
| **Brain** | Intellectual disability; **early Alzheimer** (APP on chromosome 21) |
| Other | Hypothyroidism, atlantoaxial instability |

**First-trimester screen**: ↑ nuchal translucency, ↑ hCG, ↓ PAPP-A. **Quad**: ↓ AFP, ↑ hCG, ↓ oestriol, ↑ inhibin A.

> Down syndrome: maternal meiosis I non-disjunction; AVSD, duodenal atresia, leukaemia, early Alzheimer.', '{"0": "Translocation causes only about 4% of cases, and is not linked to maternal age.\n\n**Would be correct if** a **young mother** had a second affected child and a parent carried a balanced 14;21 translocation.", "2": "Mosaicism causes about 1% and gives milder features.\n\n**Would be correct if** karyotype showed **some normal and some trisomic** cells.", "3": "Uniparental disomy causes imprinting disorders.\n\n**Would be correct if** the child had **Prader-Willi syndrome** from maternal disomy of chromosome 15.", "4": "Microdeletions cause other syndromes.\n\n**Would be correct if** the question asked about **22q11 deletion** (DiGeorge) or 7q11 (Williams)."}'),
  ('PAT-0086', 'Pathology', 'Genetic and paediatric disorders', 'Sex chromosome disorders', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A tall 17-year-old boy has small firm testes, gynaecomastia and infertility. Hormone tests show high FSH and LH with low testosterone. What is the karyotype?', '["45,X (Turner syndrome)", "47,XYY", "47,XXY (Klinefelter syndrome)", "46,XX male (SRY translocation)", "46,XY with androgen insensitivity"]', 2, 2, '**Klinefelter syndrome (47,XXY)**: the most common cause of **primary hypogonadism** in males. **Seminiferous tubule dysgenesis** → small firm testes, **azoospermia**; low **inhibin B** → high **FSH**; Leydig dysfunction → low testosterone → high **LH**. Extra X is inactivated as a **Barr body**.

## Compare
| Syndrome | Karyotype | Features |
|---|---|---|
| **Klinefelter** | **47,XXY** | Tall, eunuchoid, **small testes**, gynaecomastia, infertility, ↑ FSH/LH, breast cancer risk ↑ |
| **Turner** | **45,X** | Short, **webbed neck**, **streak ovaries** (primary amenorrhoea), **coarctation**, **bicuspid aortic valve**, horseshoe kidney, lymphoedema at birth |
| **XYY** | 47,XYY | Tall, usually normal fertility, acne |
| **Androgen insensitivity** | 46,XY | **Female phenotype**, testes in abdomen, blind vagina, no uterus |

> Small testes + gynaecomastia + high FSH/LH in tall male = 47,XXY.', '{"0": "Turner syndrome is a female with one X.\n\n**Would be correct if** a **short girl** had primary amenorrhoea, webbed neck and coarctation.", "1": "XYY males are tall but have normal testes and hormones.\n\n**Would be correct if** a tall boy had **severe acne** and normal fertility.", "3": "XX males have small testes too but are usually **short to normal height**, and the clue (tall) favours Klinefelter.\n\n**Would be correct if** karyotype showed **46,XX** with SRY on an X chromosome.", "4": "Androgen insensitivity gives a female appearance.\n\n**Would be correct if** a **phenotypic female** had primary amenorrhoea, no pubic hair and inguinal testes."}'),
  ('PAT-0087', 'Pathology', 'Genetic and paediatric disorders', 'Trinucleotide repeat disorders', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A boy has intellectual disability, a long face, large ears and large testes after puberty. Which genetic mechanism is responsible?', '["Deletion of the paternal 15q11-13 region", "Expansion of a CGG repeat in FMR1 on the X chromosome, silencing the gene by methylation", "Trisomy 13", "A point mutation in the androgen receptor", "Expansion of a CAG repeat in the huntingtin gene"]', 1, 1, '**Fragile X syndrome** is the **most common inherited** cause of intellectual disability (Down syndrome is the most common genetic cause overall). **CGG** repeats in **FMR1** expand (> 200 = full mutation) → **hypermethylation** → no FMRP protein. Repeats expand when passed through **female** meiosis (**anticipation**).

Features: long face, large jaw, **large everted ears**, **macro-orchidism**, autism, mitral valve prolapse. Premutation carriers (55–200): **premature ovarian failure**, **tremor-ataxia (FXTAS)**.

## Trinucleotide repeat disorders
| Disease | Repeat | Inheritance |
|---|---|---|
| **Fragile X** | **CGG** | X-linked |
| **Huntington** | **CAG** | AD (anticipation via **father**) |
| **Myotonic dystrophy** | **CTG** | AD |
| **Friedreich ataxia** | **GAA** | AR |
| Spinocerebellar ataxias | CAG | AD |

> Fragile X: CGG, FMR1, big ears and testes.', '{"0": "Paternal 15q deletion causes **Prader-Willi** syndrome.\n\n**Would be correct if** the child had **hypotonia**, hyperphagia, obesity and hypogonadism.", "2": "Trisomy 13 causes severe defects and early death.\n\n**Would be correct if** a newborn had **cleft lip, polydactyly** and holoprosencephaly (Patau).", "3": "Androgen receptor mutations cause androgen insensitivity; CAG expansion of the AR gene causes **Kennedy disease**.\n\n**Would be correct if** a phenotypic female had **46,XY** karyotype.", "4": "CAG expansion in huntingtin causes **Huntington disease**.\n\n**Would be correct if** an adult had **chorea**, behaviour change and caudate atrophy."}'),
  ('PAT-0088', 'Pathology', 'Genetic and paediatric disorders', 'Genomic imprinting', 'hard', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A child has a happy demeanour with inappropriate laughter, severe intellectual disability, seizures and ataxia. Genetic testing shows a deletion at 15q11-13. On which parental chromosome is the deletion?', '["Maternal chromosome 15 (Angelman syndrome)", "Paternal chromosome 15 (Prader-Willi syndrome)", "Either parent, it makes no difference", "Maternal X chromosome", "Paternal chromosome 21"]', 0, 0, '**Genomic imprinting**: some genes are **silenced** depending on which parent they came from. At **15q11-13**:
- The **maternal** copy of **UBE3A** is the active one in neurons. Lose it → **Angelman** ("happy puppet": laughter, seizures, ataxia, severe ID).
- The **paternal** copies of **SNRPN** and nearby genes are the active ones. Lose them → **Prader-Willi** (hypotonia, **hyperphagia, obesity**, hypogonadism, mild ID).

## Mechanisms
| Syndrome | Missing | Causes |
|---|---|---|
| **Angelman** | **Maternal** UBE3A | Maternal deletion (70%), **paternal UPD**, UBE3A mutation |
| **Prader-Willi** | **Paternal** genes | Paternal deletion (70%), **maternal UPD** (25%) |

Memory aid: **M**aternal deletion → **A**ngelman ("**MA**"); **P**aternal → **P**rader-Willi.

> 15q11-13: maternal loss = Angelman; paternal loss = Prader-Willi.', '{"1": "Paternal deletion gives **Prader-Willi**.\n\n**Would be correct if** the child had **hypotonia at birth**, then hyperphagia and obesity.", "2": "Imprinting means the parent of origin **does** matter.\n\n**Would be correct if** the gene were **not imprinted**, as with most autosomal genes.", "3": "The X chromosome is not involved.\n\n**Would be correct if** the question asked about **Rett syndrome** (MECP2 on X) in girls with hand-wringing.", "4": "Chromosome 21 is not the site.\n\n**Would be correct if** the question asked about **Down syndrome**."}'),
  ('PAT-0089', 'Pathology', 'Genetic and paediatric disorders', 'Mitochondrial inheritance', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A family tree shows that a disease is passed by affected mothers to all their children, but never by affected fathers. Severity varies widely between siblings. What is the pattern and an example disease?', '["X-linked recessive; haemophilia A", "X-linked dominant; vitamin D-resistant rickets", "Autosomal dominant; Huntington disease", "Mitochondrial inheritance; Leber hereditary optic neuropathy", "Autosomal recessive; sickle cell anaemia"]', 3, 3, '**Mitochondrial DNA** comes only from the **egg**, so **all children of an affected mother** may be affected, and **no children of an affected father**. Cells carry a mix of normal and mutant mitochondria (**heteroplasmy**), so severity **varies**.

Organs most dependent on oxidative phosphorylation suffer: **nerve, muscle, eye**.

## Examples
| Disease | Features |
|---|---|
| **LHON** | Sudden bilateral **visual loss** in young men |
| **MELAS** | Myopathy, encephalopathy, lactic acidosis, stroke-like episodes |
| **MERRF** | Myoclonic epilepsy, **ragged red fibres** |
| Kearns-Sayre | Ophthalmoplegia, retinitis, heart block |

## Compare patterns
| Pattern | Clue |
|---|---|
| **X-linked recessive** | Males affected; **no male-to-male** transmission |
| **X-linked dominant** | Affected father → **all daughters** affected, no sons |
| **Mitochondrial** | Affected mother → **all children** at risk; father → none |

> Mother to all, father to none, variable = mitochondrial.', '{"0": "X-linked recessive mainly affects **sons** of carrier mothers, not all children.\n\n**Would be correct if** only **boys** were affected and carrier mothers were well.", "1": "In X-linked dominant inheritance, affected **fathers** pass it to **all daughters**.\n\n**Would be correct if** an affected father had **all daughters affected** and no affected sons.", "2": "Autosomal dominant traits pass from **either parent** to half the children.\n\n**Would be correct if** an affected **father** also passed it to his son.", "4": "Autosomal recessive diseases appear in siblings of unaffected carrier parents.\n\n**Would be correct if** two **unaffected carriers** had a 1 in 4 chance of an affected child."}'),
  ('PAT-0090', 'Pathology', 'Genetic and paediatric disorders', 'Duchenne muscular dystrophy', 'easy', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A 5-year-old boy has difficulty climbing stairs, uses his hands to push up from the floor and has enlarged calves. CK is very high. What is the genetic defect?', '["In-frame deletion in dystrophin giving a shortened but partly functional protein", "CTG repeat expansion in DMPK", "Mutation of SMN1 causing loss of anterior horn cells", "Mutation of FBN1", "Frameshift deletion in the dystrophin gene on the X chromosome, giving no functional dystrophin"]', 0, 4, '**Duchenne muscular dystrophy** (X-linked recessive, Xp21): **frameshift** deletions in the huge **dystrophin** gene → **no dystrophin**, which normally links actin to the sarcolemma (via the dystroglycan complex). Muscle fibres tear and die, replaced by **fat and fibrous tissue**.

## Duchenne versus Becker
| | Duchenne | Becker |
|---|---|---|
| Mutation | **Frameshift** | **In-frame** |
| Dystrophin | **Absent** | Reduced, abnormal |
| Onset | **< 5 years** | Teens |
| Course | Wheelchair by ~12, death 20s–30s (**dilated cardiomyopathy**, respiratory failure) | Milder, longer survival |

Signs: **Gowers sign** (proximal weakness), **calf pseudohypertrophy** (fat), very high **CK**, waddling gait.

> Gowers + calves + very high CK in a boy = Duchenne (frameshift, no dystrophin).', '{"0": "In-frame deletions cause the milder **Becker** dystrophy, starting in the teens.\n\n**Would be correct if** a **15-year-old** had milder proximal weakness and some dystrophin on biopsy.", "1": "CTG expansion in DMPK causes **myotonic dystrophy**.\n\n**Would be correct if** the patient could not **release a handshake**, with cataracts and frontal balding.", "2": "SMN1 mutation causes **spinal muscular atrophy**, with normal or mildly raised CK and tongue fasciculations.\n\n**Would be correct if** a **floppy infant** had tongue fasciculations and absent reflexes.", "3": "FBN1 mutation causes Marfan syndrome.\n\n**Would be correct if** the boy were **tall** with lens dislocation and aortic root dilation."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0091', 'Pathology', 'Genetic and paediatric disorders', 'Neonatal respiratory distress syndrome', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A baby born at 29 weeks to a diabetic mother develops grunting, nasal flaring and cyanosis within hours. The lungs at autopsy show eosinophilic membranes lining the alveolar ducts. What is the cause?', '["Meconium aspiration", "Congenital diaphragmatic hernia", "Deficiency of surfactant made by type II pneumocytes", "Group B streptococcal pneumonia", "Transient tachypnoea from retained lung fluid"]', 2, 2, '**Neonatal RDS (hyaline membrane disease)**: immature **type II pneumocytes** make too little **surfactant** (dipalmitoyl phosphatidylcholine, **lecithin**). Surface tension stays high, **alveoli collapse** at each breath (atelectasis), hypoxia damages epithelium, protein leaks and forms **hyaline membranes**.

## Risk factors
| Increases risk | Why |
|---|---|
| **Prematurity** (< 34 weeks) | Surfactant matures ~34–35 weeks |
| **Maternal diabetes** | Fetal **insulin** inhibits surfactant production |
| **Caesarean** without labour | No stress cortisol surge |
| Male sex | |

**Assess maturity**: amniotic **lecithin:sphingomyelin ratio > 2** = mature.
**Prevention**: **antenatal corticosteroids** (betamethasone) 24–48 h before delivery. **Treatment**: surfactant, CPAP.

**Complications**: bronchopulmonary dysplasia, retinopathy of prematurity (oxygen toxicity), intraventricular haemorrhage, **necrotising enterocolitis**, PDA.

> Preterm + diabetic mother + hyaline membranes = surfactant deficiency.', '{"0": "Meconium aspiration affects **post-term** babies.\n\n**Would be correct if** a **42-week** baby was born through thick green liquor with respiratory distress.", "1": "Diaphragmatic hernia gives a scaphoid abdomen and bowel in the chest.\n\n**Would be correct if** the X-ray showed **bowel loops in the left chest** with lung hypoplasia.", "3": "GBS pneumonia can mimic RDS but shows bacteria and neutrophils, not mainly hyaline membranes from immaturity.\n\n**Would be correct if** the mother had **prolonged rupture of membranes** and fever, and the baby was septic.", "4": "Transient tachypnoea is mild and resolves within a day.\n\n**Would be correct if** a **term baby by caesarean section** had mild tachypnoea that settled in 24 hours."}'),
  ('PAT-0092', 'Pathology', 'Genetic and paediatric disorders', 'Phenylketonuria', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A fair-haired child with eczema, a musty body odour and intellectual disability was missed on newborn screening. Which enzyme is deficient, and which amino acid becomes essential?', '["Homogentisate oxidase; phenylalanine becomes essential", "Tyrosinase; tyrosine becomes essential", "Cystathionine β-synthase; cysteine becomes essential", "Branched-chain ketoacid dehydrogenase; leucine becomes essential", "Phenylalanine hydroxylase; tyrosine becomes essential"]', 0, 4, '**Phenylketonuria** (autosomal recessive): **phenylalanine hydroxylase** deficiency (or its cofactor **tetrahydrobiopterin, BH4**). Phenylalanine accumulates and is converted to **phenylketones** (musty, "mousy" odour). Brain damage → **intellectual disability**, seizures. Less tyrosine → less **melanin** (fair hair, blue eyes, eczema). **Tyrosine becomes essential**.

```flow
Phenylalanine → phenylalanine hydroxylase (+BH4) → tyrosine
Tyrosine → dopa → dopamine → noradrenaline → adrenaline
Tyrosine → melanin (tyrosinase)
PKU: phenylalanine ↑ → phenylketones (phenylpyruvate, phenylacetate) → brain damage
```

**Treatment**: low-phenylalanine diet, **avoid aspartame**, tyrosine supplement. **Maternal PKU**: high phenylalanine in pregnancy → microcephaly, heart defects in the baby.

> PKU: phenylalanine hydroxylase; tyrosine essential; musty odour.', '{"0": "Homogentisate oxidase deficiency is **alkaptonuria** (dark urine, ochronosis).\n\n**Would be correct if** the patient''s **urine turned black on standing** and had dark ear cartilage.", "1": "Tyrosinase deficiency causes **albinism** without intellectual disability.\n\n**Would be correct if** the child had **no pigment** in skin, hair and eyes but normal development.", "2": "Cystathionine synthase deficiency causes **homocystinuria**.\n\n**Would be correct if** the child had **downward lens dislocation**, marfanoid habitus and thrombosis.", "3": "BCKD deficiency is **maple syrup urine disease**.\n\n**Would be correct if** the newborn''s urine smelled **sweet like burnt sugar** with poor feeding and seizures."}'),
  ('PAT-0093', 'Pathology', 'Genetic and paediatric disorders', 'Teratogens', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'Exposure to a teratogen is most likely to cause major structural malformations during which period of pregnancy?', '["Weeks 0 to 2 after fertilisation", "Weeks 20 to 30", "Weeks 3 to 8 after fertilisation (organogenesis)", "The last 4 weeks", "Labour"]', 2, 2, 'The **embryonic period (weeks 3–8)** is when organs form, so it is most sensitive to **major malformations**.

## Timing and effect
| Period | Effect of insult |
|---|---|
| **Weeks 0–2** | **All or none**: embryo dies or recovers fully |
| **Weeks 3–8** | **Major structural defects** (organogenesis) |
| Fetal period (week 9 on) | Growth restriction, functional defects (brain), minor malformations |

## Teratogens
| Agent | Defect |
|---|---|
| **Alcohol** | **Fetal alcohol syndrome**: smooth philtrum, thin upper lip, small eyes, microcephaly, ID (most common preventable cause) |
| **Isotretinoin** (vitamin A) | Craniofacial, heart, CNS |
| **Warfarin** | Nasal hypoplasia, stippled epiphyses |
| **Valproate** | **Neural tube defects** |
| **Phenytoin** | Fetal hydantoin syndrome |
| **ACE inhibitors** | Renal damage, oligohydramnios |
| **Tetracyclines** | Teeth staining |
| **Thalidomide** | Phocomelia (limb defects) |
| **Lithium** | Ebstein anomaly |
| **Maternal diabetes** | Caudal regression, heart defects |

> Weeks 3–8 = organogenesis = highest risk of malformation.', '{"0": "Weeks 0–2 follow the **all-or-none** rule.\n\n**Would be correct if** the question asked when an insult usually causes **either loss of the embryo or no harm**.", "1": "Weeks 20–30 are fetal growth; malformations are less likely.\n\n**Would be correct if** the question asked when **ACE inhibitors** cause fetal renal failure and oligohydramnios.", "3": "Late exposure mainly affects growth and function.\n\n**Would be correct if** the question asked about **NSAIDs** closing the ductus arteriosus near term.", "4": "Labour does not cause malformations.\n\n**Would be correct if** the question asked about drugs causing **neonatal respiratory depression** (opioids in labour)."}'),
  ('PAT-0094', 'Pathology', 'Genetic and paediatric disorders', 'Congenital infections', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A newborn has cataracts, a patent ductus arteriosus and sensorineural deafness. The mother had a rash in the first trimester. Which infection is most likely?', '["Rubella", "Cytomegalovirus", "Toxoplasma gondii", "Treponema pallidum", "Herpes simplex virus type 2"]', 0, 0, '**Congenital rubella** triad: **cataracts**, **heart defects** (**PDA**, pulmonary artery stenosis), **sensorineural deafness**. Also "**blueberry muffin**" rash (extramedullary haematopoiesis). Risk is highest in the **first trimester**. Prevented by **MMR** vaccination before pregnancy.

## TORCH infections
| Infection | Classic findings |
|---|---|
| **Toxoplasma** | **Chorioretinitis**, **hydrocephalus**, **diffuse intracranial calcifications** (cats, undercooked meat) |
| **Rubella** | **Cataracts, PDA, deafness** |
| **CMV** (most common) | **Periventricular calcifications**, microcephaly, **deafness**, chorioretinitis |
| **HSV-2** | Vesicles, encephalitis, sepsis (acquired at delivery) |
| **Syphilis** | Snuffles, rash on palms/soles, **Hutchinson teeth**, saddle nose, saber shins |
| Zika | Severe microcephaly |
| Varicella | Limb hypoplasia, skin scars |

> Cataracts + PDA + deafness = rubella.', '{"1": "CMV causes periventricular calcifications and deafness, but not cataracts with PDA.\n\n**Would be correct if** the baby had **microcephaly** and **periventricular** calcifications.", "2": "Toxoplasma causes chorioretinitis, hydrocephalus and diffuse calcifications.\n\n**Would be correct if** the mother owned **cats** and the baby had hydrocephalus.", "3": "Congenital syphilis gives snuffles, rash, bone changes.\n\n**Would be correct if** the baby had **rhinitis (snuffles)**, a desquamating rash and periostitis.", "4": "Neonatal HSV presents with vesicles and encephalitis in the first weeks.\n\n**Would be correct if** a 10-day-old baby had **vesicles** and seizures."}'),
  ('PAT-0095', 'Pathology', 'Genetic and paediatric disorders', 'Small round blue cell tumours', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A 3-year-old has a large abdominal mass arising from the kidney, along with aniridia, genitourinary anomalies and intellectual disability. Which tumour and gene are involved?', '["Neuroblastoma; MYCN amplification", "Renal cell carcinoma; VHL", "Rhabdomyosarcoma; PAX-FOXO1", "Wilms tumour (nephroblastoma); WT1 deletion on 11p13 (WAGR syndrome)", "Hepatoblastoma; APC"]', 3, 3, '**Wilms tumour** is the most common **renal** tumour of childhood (2–5 years): a large flank mass, often with haematuria or hypertension. Histology is **triphasic**: **blastema** (small blue cells), **stroma**, **epithelium** (primitive tubules).

## Syndromes with Wilms tumour
| Syndrome | Gene | Features |
|---|---|---|
| **WAGR** | **WT1** deletion (11p13) | **W**ilms, **A**niridia, **G**enitourinary anomalies, **R**etardation |
| **Denys-Drash** | WT1 mutation | Wilms, gonadal dysgenesis, early nephropathy |
| **Beckwith-Wiedemann** | 11p15 (**WT2**, imprinting) | Macroglossia, organomegaly, hemihypertrophy, omphalocele, neonatal hypoglycaemia |

## Small round blue cell tumours of childhood
Neuroblastoma, **Wilms**, **Ewing**, **rhabdomyosarcoma**, lymphoma, retinoblastoma, medulloblastoma.

## Wilms versus neuroblastoma
| | Wilms | Neuroblastoma |
|---|---|---|
| Crosses midline | Rarely | Often |
| Calcification | Rare | **Common** |
| Urine catecholamines | Normal | **↑ VMA/HVA** |

> Kidney mass + aniridia + GU anomaly + ID = WAGR (WT1).', '{"0": "Neuroblastoma arises from the adrenal or sympathetic chain, with raised catecholamines.\n\n**Would be correct if** the mass were **adrenal**, calcified, crossed the midline, with raised urinary VMA.", "1": "Renal cell carcinoma affects adults.\n\n**Would be correct if** a **60-year-old smoker** had haematuria, flank pain and a mass, or a young adult had VHL disease.", "2": "Rhabdomyosarcoma is a skeletal muscle tumour, often in the head and neck or bladder.\n\n**Would be correct if** a child had a **grape-like vaginal mass** (sarcoma botryoides) or orbital mass.", "4": "Hepatoblastoma arises in the liver.\n\n**Would be correct if** a child with **FAP** or Beckwith-Wiedemann had a liver mass with raised AFP."}'),
  ('PAT-0096', 'Pathology', 'Genetic and paediatric disorders', 'Penetrance and expressivity', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'In a family with neurofibromatosis type 1, everyone with the mutation shows some sign of the disease, but one person has only café-au-lait spots while another has hundreds of neurofibromas and a plexiform tumour. Which genetic principle explains the difference?', '["Variable expressivity", "Incomplete penetrance", "Anticipation", "Genomic imprinting", "Locus heterogeneity"]', 0, 0, '**Variable expressivity**: people with the **same genotype** show the disease with **different severity**. **NF1** is the classic example.

## Genetic terms
| Term | Meaning | Example |
|---|---|---|
| **Variable expressivity** | Same mutation, **different severity** | **NF1**, Marfan |
| **Incomplete penetrance** | Some carriers show **no disease at all** | **BRCA1**, retinoblastoma |
| **Anticipation** | Worse or earlier in each generation | Huntington, fragile X, myotonic dystrophy |
| **Pleiotropy** | One gene, many organ effects | **PKU**, Marfan |
| **Locus heterogeneity** | Different genes, same disease | Albinism, retinitis pigmentosa |
| **Allelic heterogeneity** | Different mutations of one gene | β-thalassaemia |
| **Mosaicism** | Mixed cell lines | McCune-Albright |

## NF1 (chromosome 17, neurofibromin = RAS-GAP)
Café-au-lait spots, **neurofibromas**, **axillary freckling**, **Lisch nodules** (iris hamartomas), optic glioma, phaeochromocytoma, scoliosis.

> Same mutation, different severity = variable expressivity.', '{"1": "Incomplete penetrance means some carriers have **no** features at all.\n\n**Would be correct if** a **BRCA1** carrier lived to 90 without cancer.", "2": "Anticipation means worsening across generations, typical of repeat expansions.\n\n**Would be correct if** **Huntington** disease began earlier in each generation.", "3": "Imprinting depends on parent of origin.\n\n**Would be correct if** the question asked about **Prader-Willi** versus Angelman syndrome.", "4": "Locus heterogeneity means different genes cause one disease.\n\n**Would be correct if** the question asked why **albinism** can result from several different genes."}'),
  ('PAT-0097', 'Pathology', 'Genetic and paediatric disorders', 'Necrotising enterocolitis', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A premature baby on formula feeds develops abdominal distension, bloody stools and bilious vomiting in the second week. X-ray shows gas in the bowel wall. What is the diagnosis?', '["Hirschsprung disease", "Pyloric stenosis", "Necrotising enterocolitis", "Intussusception", "Meconium ileus"]', 2, 2, '**Necrotising enterocolitis** is the most common acquired GI emergency in **premature** babies, usually after **enteral feeding** begins (formula more than breast milk). Immature mucosa, ischaemia and bacteria cause **inflammation and necrosis**, typically in the **terminal ileum and right colon**.

**X-ray**: **pneumatosis intestinalis** (gas in bowel wall), portal venous gas, free air if perforated.

## Neonatal and infant bowel problems
| Condition | Clue |
|---|---|
| **NEC** | Preterm, feeds, bloody stools, **pneumatosis** |
| **Hirschsprung** | Delayed meconium (> 48 h), **no ganglion cells** in rectum, Down syndrome |
| **Pyloric stenosis** | 2–6 weeks, **non-bilious projectile** vomiting, olive mass, hypochloraemic alkalosis |
| **Intussusception** | 6 months–2 years, **currant jelly** stool, sausage mass |
| **Meconium ileus** | **Cystic fibrosis** |
| **Duodenal atresia** | **Double bubble**, bilious vomiting, Down syndrome |

> Preterm + feeds + bloody stool + pneumatosis = NEC.', '{"0": "Hirschsprung causes delayed meconium and constipation.\n\n**Would be correct if** a term baby **failed to pass meconium for 48 hours** and rectal biopsy lacked ganglion cells.", "1": "Pyloric stenosis causes **non-bilious** projectile vomiting.\n\n**Would be correct if** a **4-week-old boy** had projectile vomiting and a palpable olive.", "3": "Intussusception occurs in older infants.\n\n**Would be correct if** a **9-month-old** had colicky pain, a sausage-shaped mass and currant jelly stool.", "4": "Meconium ileus presents at birth with obstruction in CF.\n\n**Would be correct if** a newborn with **cystic fibrosis** had a distended abdomen and no meconium."}'),
  ('PAT-0098', 'Pathology', 'Genetic and paediatric disorders', 'Sudden infant death syndrome', 'easy', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'Which measure most reduces the risk of sudden infant death syndrome (SIDS)?', '["Placing the infant to sleep on its back", "Placing the infant prone to sleep", "Using soft pillows and loose bedding", "Bed-sharing with parents after alcohol", "Keeping the room very warm"]', 0, 0, '**SIDS** is the sudden death of an infant **under 1 year** (peak **2–4 months**) that remains unexplained after full investigation. A vulnerable infant (brainstem arousal immaturity, possibly serotonin pathways) meets a stressor during sleep.

## Risk factors
| Increases risk | Protects |
|---|---|
| **Prone or side sleeping** | **Supine ("back to sleep")** |
| **Maternal smoking** (pregnancy and after) | **Breastfeeding** |
| Soft bedding, pillows, **overheating** | Firm mattress, room-sharing (not bed-sharing) |
| **Bed-sharing**, especially with alcohol or drugs | **Pacifier** at sleep |
| Prematurity, low birth weight | Immunisations |
| Young mother, poverty | |

> Back to sleep, no smoking, breastfeed.', '{"1": "Prone sleeping **increases** risk.\n\n**Would be correct if** the question asked for the most important **risk factor** for SIDS.", "2": "Soft bedding increases risk of suffocation and SIDS.\n\n**Would be correct if** the question asked about a **modifiable risk** to remove from the cot.", "3": "Bed-sharing with an impaired parent greatly increases risk.\n\n**Would be correct if** the question asked about a **high-risk** sleeping arrangement.", "4": "Overheating increases risk.\n\n**Would be correct if** the question asked about environmental factors that **raise** risk."}'),
  ('PAT-0099', 'Pathology', 'Genetic and paediatric disorders', 'Trisomy 18 and 13', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A newborn has clenched fists with overlapping fingers, rocker-bottom feet, a small jaw and a prominent occiput. Which chromosomal disorder is this?', '["Trisomy 13 (Patau syndrome)", "Trisomy 21", "5p deletion (cri du chat)", "45,X", "Trisomy 18 (Edwards syndrome)"]', 0, 4, '**Edwards syndrome (trisomy 18)**: the second most common autosomal trisomy at birth. Most die within the first year.

## Compare trisomies
| | Trisomy 21 | **Trisomy 18** | Trisomy 13 |
|---|---|---|---|
| Hands | Single palmar crease | **Clenched fists, overlapping fingers** | **Polydactyly** |
| Feet | Sandal gap | **Rocker-bottom feet** | Rocker-bottom |
| Head and face | Flat face | **Prominent occiput, micrognathia**, low-set ears | **Cleft lip/palate**, microphthalmia, **holoprosencephaly**, cutis aplasia |
| Heart | AVSD | VSD | VSD |
| Survival | Adulthood | Usually < 1 year | Usually < 1 year |

Screening for trisomy 18: **low** AFP, hCG, oestriol (all low).

**Cri du chat (5p−)**: cat-like cry, microcephaly, VSD.

> Clenched fists with overlapping fingers + rocker-bottom feet = Edwards (18).', '{"0": "Patau syndrome has **polydactyly**, cleft lip and holoprosencephaly.\n\n**Would be correct if** the baby had **extra digits**, cleft lip and a midline brain defect.", "1": "Down syndrome has a flat face and single palmar crease, not clenched fists.\n\n**Would be correct if** the baby had **upslanting eyes**, hypotonia and an AVSD.", "2": "Cri du chat gives a high-pitched cat-like cry.\n\n**Would be correct if** the baby had a **cat-like cry** and microcephaly.", "3": "Turner syndrome gives lymphoedema and webbed neck in girls.\n\n**Would be correct if** a **girl** had puffy hands and feet and a webbed neck at birth."}'),
  ('PAT-0100', 'Pathology', 'Genetic and paediatric disorders', 'Galactosaemia', 'moderate', 'BRS Pathology Ch. 4; Robbins Basic Pathology (genetic and pediatric diseases)', 'A breastfed newborn develops vomiting, jaundice, hepatomegaly, cataracts and E. coli sepsis in the first week. Urine contains reducing substances. Which enzyme is deficient?', '["Galactokinase", "Galactose-1-phosphate uridyltransferase", "Aldolase B", "Lactase", "Glucose-6-phosphatase"]', 1, 1, '**Classic galactosaemia** (autosomal recessive): **galactose-1-phosphate uridyltransferase (GALT)** deficiency. Once milk (lactose = glucose + galactose) starts, **galactose-1-phosphate** builds up in the liver, kidney and brain; **galactitol** in the lens causes **cataracts**. Babies are prone to ***E. coli* sepsis**.

## Galactose disorders
| Enzyme | Severity | Features |
|---|---|---|
| **GALT** (classic) | **Severe** | Vomiting, jaundice, liver failure, **cataracts**, ID, ***E. coli* sepsis** |
| **Galactokinase** | Mild | **Cataracts only** |

**Treatment**: remove **galactose and lactose** (switch to soy formula).

## Compare
| Disease | Enzyme | Trigger |
|---|---|---|
| **Hereditary fructose intolerance** | **Aldolase B** | Fruit, sucrose at weaning; hypoglycaemia |
| **Von Gierke** | G6Pase | Fasting hypoglycaemia |

> Milk → vomiting, jaundice, cataracts, E. coli sepsis = galactosaemia (GALT).', '{"0": "Galactokinase deficiency causes **cataracts alone**, without liver failure or sepsis.\n\n**Would be correct if** a well child had **isolated cataracts** and galactose in the urine.", "2": "Aldolase B deficiency is hereditary fructose intolerance, starting at weaning with fruit.\n\n**Would be correct if** symptoms began when **fruit juice** was introduced.", "3": "Lactase deficiency causes diarrhoea and bloating, not liver failure.\n\n**Would be correct if** an older child had **bloating and diarrhoea** after milk.", "4": "Glucose-6-phosphatase deficiency causes fasting hypoglycaemia.\n\n**Would be correct if** the infant had **hypoglycaemia between feeds**, lactic acidosis and a large liver."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0081' AND 'PAT-0100';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 100) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 100);
