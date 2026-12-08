-- PGET Paper I and FCPS Part 1: Pathology, Haematology, 20 questions (PAT-0101 to PAT-0120).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0101', 'Pathology', 'Haematology', 'Megaloblastic anaemia', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 60-year-old woman has a macrocytic anaemia, hypersegmented neutrophils, a smooth red tongue and loss of vibration sense in her feet. Antibodies to intrinsic factor are present. Why does she have neurological signs?', '["Folate deficiency damages myelin directly", "Iron deficiency causes peripheral neuropathy", "Vitamin B12 deficiency raises methylmalonyl-CoA, impairing myelin synthesis (subacute combined degeneration)", "Haemolysis releases neurotoxic bilirubin", "Copper excess damages the spinal cord"]', 2, 2, '**Pernicious anaemia**: autoimmune destruction of **parietal cells** (body and fundus) and antibodies against **intrinsic factor** → **B12 malabsorption** in the terminal ileum.

B12 is a cofactor for two reactions:
```flow
Homocysteine → methionine (methionine synthase, needs B12 + folate) → DNA synthesis
B12 or folate lack → homocysteine ↑ → DNA synthesis slow → megaloblasts, hypersegmented neutrophils
Methylmalonyl-CoA → succinyl-CoA (mutase, needs B12 only)
B12 lack → methylmalonic acid ↑ → abnormal fatty acids in myelin → subacute combined degeneration
```

## B12 versus folate
| | B12 | Folate |
|---|---|---|
| Homocysteine | ↑ | ↑ |
| **Methylmalonic acid** | **↑** | Normal |
| **Neurological signs** | **Yes** (dorsal columns, lateral corticospinal tracts, neuropathy, dementia) | No |
| Stores | **Years** | Months |
| Causes | Pernicious anaemia, gastrectomy, ileal resection or Crohn, *Diphyllobothrium*, vegan diet, metformin | Poor diet, alcohol, pregnancy, methotrexate, phenytoin |

**Never treat B12 deficiency with folate alone**: blood improves, neurological damage progresses. Pernicious anaemia raises **gastric cancer** risk.

> B12 lack → methylmalonic acid ↑ → myelin damage.', '{"0": "Folate deficiency does **not** cause neurological damage, and methylmalonic acid stays normal.\n\n**Would be correct if** the question asked about macrocytosis in an **alcoholic** with poor diet and no neurological signs.", "1": "Iron deficiency causes microcytic, not macrocytic, anaemia.\n\n**Would be correct if** the patient had a **microcytic** anaemia with koilonychia and restless legs.", "3": "Bilirubin damages the brain only in newborns (kernicterus).\n\n**Would be correct if** a **newborn** with severe haemolytic jaundice developed kernicterus.", "4": "Copper **deficiency**, not excess, can mimic B12 myelopathy.\n\n**Would be correct if** the question asked about a myelopathy after **gastric bypass** or zinc excess with low copper."}'),
  ('PAT-0102', 'Pathology', 'Haematology', 'Hereditary spherocytosis', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A child has anaemia, jaundice, splenomegaly and gallstones. The film shows small round red cells without central pallor. MCHC is raised and the eosin-5-maleimide (EMA) binding test is low. What is the defect?', '["Abnormal β-globin causing polymerisation", "Deficiency of glucose-6-phosphate dehydrogenase", "Loss of GPI-anchored complement inhibitors", "Warm IgG autoantibodies", "Defects in red cell membrane skeleton proteins such as spectrin or ankyrin"]', 0, 4, '**Hereditary spherocytosis** (usually **autosomal dominant**): defects in **spectrin, ankyrin, band 3** or protein 4.2 weaken the link between membrane and cytoskeleton. Bits of membrane are lost, cells become **spheres** (less surface for their volume), lose flexibility and are trapped and destroyed in the **spleen** (**extravascular haemolysis**).

## Clues
| Feature | Finding |
|---|---|
| Film | **Spherocytes** (no central pallor) |
| Indices | **↑ MCHC** |
| Tests | **EMA binding ↓** (flow cytometry), osmotic fragility ↑ |
| **Coombs test** | **Negative** (distinguishes from autoimmune haemolysis) |
| Complications | **Pigment gallstones**, **aplastic crisis with parvovirus B19** |
| Treatment | **Splenectomy** (after vaccination) → Howell-Jolly bodies |

> Spherocytes + ↑ MCHC + Coombs negative + family history = hereditary spherocytosis.', '{"0": "Abnormal β-globin polymerising is **sickle cell disease**.\n\n**Would be correct if** the film showed **sickle cells** and the child had painful crises.", "1": "G6PD deficiency gives episodic **intravascular** haemolysis with bite cells.\n\n**Would be correct if** haemolysis followed **fava beans** or primaquine with Heinz bodies.", "2": "Loss of GPI-anchored proteins (CD55, CD59) is **PNH**.\n\n**Would be correct if** the patient had **pancytopenia**, venous thrombosis and dark morning urine.", "3": "Warm antibodies also cause spherocytes but the **Coombs test is positive**.\n\n**Would be correct if** an adult with **SLE or CLL** had spherocytes and a positive direct Coombs test."}'),
  ('PAT-0103', 'Pathology', 'Haematology', 'Sickle cell disease', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 7-year-old with sickle cell anaemia has recurrent painful crises. Which change in the haemoglobin causes the disease?', '["Glutamic acid replaced by valine at position 6 of β-globin, so deoxygenated HbS polymerises", "Lysine replaced by glutamic acid at position 6", "Reduced synthesis of α-globin chains", "Reduced synthesis of β-globin chains", "Iron in the ferric state"]', 0, 0, '**Sickle cell disease** (autosomal recessive): a point mutation in **β-globin** replaces **glutamic acid with valine at position 6**. When **deoxygenated**, HbS **polymerises** into long fibres → **sickled** cells that block small vessels and haemolyse.

**Triggers of sickling**: hypoxia, **dehydration**, **acidosis**, cold, infection. **HbF** protects (hydroxyurea raises HbF).

## Complications
| Type | Example |
|---|---|
| **Vaso-occlusive** | **Dactylitis** (hand-foot), bone pain, **acute chest syndrome**, **stroke**, priapism, **avascular necrosis** of femoral head |
| **Spleen** | **Autosplenectomy** (by ~5 years) → **encapsulated organisms** (*Strep pneumoniae*), ***Salmonella* osteomyelitis** |
| Haemolysis | Gallstones, jaundice |
| **Crises** | **Aplastic** (parvovirus B19), **splenic sequestration** |
| Kidney | **Papillary necrosis**, isosthenuria |

**Sickle trait (HbAS)**: usually healthy; protects against **falciparum malaria**; risk of renal medullary carcinoma, haematuria.

**HbC**: glutamic acid → **lysine** at position 6.

> HbS: Glu → Val at β6; polymerises when deoxygenated.', '{"1": "Glutamic acid to **lysine** is **HbC**, which is milder.\n\n**Would be correct if** the film showed **target cells** and HbC crystals.", "2": "Reduced α-globin synthesis is **α-thalassaemia**.\n\n**Would be correct if** the patient had **HbH** (β4) disease or hydrops fetalis with Hb Barts.", "3": "Reduced β-globin synthesis is **β-thalassaemia**.\n\n**Would be correct if** a child had severe microcytic anaemia, **chipmunk face** and raised HbF.", "4": "Ferric iron is **methaemoglobin**.\n\n**Would be correct if** the patient had **chocolate-coloured blood** and cyanosis after dapsone or nitrates."}'),
  ('PAT-0104', 'Pathology', 'Haematology', 'Paroxysmal nocturnal haemoglobinuria', 'hard', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A young man has dark urine in the mornings, pancytopenia and a hepatic vein thrombosis. Flow cytometry shows red cells and neutrophils lacking CD55 and CD59. What is the underlying defect?', '["Inherited deficiency of C1 esterase inhibitor", "Autoantibodies against red cells", "Defective spectrin", "Acquired PIGA mutation in a stem cell, so GPI-anchored complement inhibitors are missing", "BCR-ABL fusion gene"]', 3, 3, '**PNH**: an **acquired** mutation of **PIGA** (X-linked) in a **haematopoietic stem cell** stops production of the **GPI anchor**. Proteins that need the anchor are missing, including **CD55 (DAF)** and **CD59 (MIRL)**, which normally protect cells from **complement**.

## Results
| Problem | Why |
|---|---|
| **Intravascular haemolysis** | Complement lyses red cells (worse at night: mild acidosis) → haemoglobinuria |
| **Thrombosis** (unusual sites: **hepatic veins, Budd-Chiari**, mesenteric, cerebral) | Activated platelets; leading cause of death |
| **Pancytopenia** | Linked to **aplastic anaemia** |
| Iron deficiency | Iron lost in urine |

**Diagnosis**: **flow cytometry** for CD55/CD59 (or FLAER). **Treatment**: **eculizumab** (anti-C5; give **meningococcal vaccine**), stem cell transplant.

> PNH: PIGA → no CD55/59 → complement haemolysis + thrombosis + pancytopenia.', '{"0": "C1-INH deficiency causes **hereditary angioedema**, not haemolysis.\n\n**Would be correct if** the patient had recurrent **non-itchy swelling** of the face and larynx.", "1": "Autoantibodies cause **autoimmune haemolytic anaemia** with a positive Coombs test.\n\n**Would be correct if** the **direct Coombs test** were positive.", "2": "Spectrin defects cause hereditary spherocytosis with extravascular haemolysis.\n\n**Would be correct if** a **child** had spherocytes, splenomegaly and a family history.", "4": "BCR-ABL causes CML.\n\n**Would be correct if** the patient had a **very high white count** with splenomegaly."}'),
  ('PAT-0105', 'Pathology', 'Haematology', 'Autoimmune haemolytic anaemia', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'An elderly man recovering from Mycoplasma pneumonia has acrocyanosis and haemolysis that worsen in cold weather. His blood agglutinates at room temperature. What antibody is involved?', '["IgG warm autoantibody", "IgE antibody", "IgM cold agglutinin that fixes complement", "IgA antibody", "Anti-D IgG"]', 2, 2, '**Cold agglutinin disease**: **IgM** antibodies (often against the **I antigen**) bind red cells in **cool peripheries** (< 30 °C), cause **agglutination** (blue fingers, ears, nose) and **fix complement** (C3). Haemolysis is mainly **extravascular** in the liver (C3b-coated cells); some intravascular.

## Warm versus cold
| | **Warm AIHA** | **Cold agglutinin** |
|---|---|---|
| Antibody | **IgG** | **IgM** |
| Temperature | 37 °C | Cold |
| Site of destruction | **Spleen** | Liver (C3b), some intravascular |
| Film | **Spherocytes** | **Agglutination** |
| Direct Coombs | **IgG** (± C3) | **C3 only** |
| Causes | **SLE**, **CLL**, drugs (methyldopa, penicillin), idiopathic | ***Mycoplasma*, EBV**, lymphoma (Waldenström) |
| Treatment | Steroids, rituximab, splenectomy | **Keep warm**, rituximab |

> Cold + Mycoplasma/EBV + agglutination = IgM cold agglutinin.', '{"0": "Warm IgG antibodies act at body temperature and cause spherocytes.\n\n**Would be correct if** a patient with **SLE or CLL** had spherocytes and an IgG-positive Coombs test.", "1": "IgE mediates allergy, not haemolysis.\n\n**Would be correct if** the question asked about **anaphylaxis** to a drug.", "3": "IgA is not the cause of cold agglutinin disease.\n\n**Would be correct if** the question asked about antibodies found in **coeliac disease** (IgA anti-tTG).", "4": "Anti-D IgG crosses the placenta in Rh disease.\n\n**Would be correct if** a **newborn** of an Rh-negative mother had haemolytic disease."}'),
  ('PAT-0106', 'Pathology', 'Haematology', 'Aplastic anaemia', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A young man develops pancytopenia with a hypocellular bone marrow replaced by fat, a few months after an episode of seronegative hepatitis. The spleen is not enlarged. What is the most likely diagnosis and mechanism?', '["Myelofibrosis with marrow fibrosis", "Aplastic anaemia due to T cell-mediated destruction of haematopoietic stem cells", "Acute leukaemia with marrow packed by blasts", "Hypersplenism", "Megaloblastic anaemia"]', 1, 1, '**Aplastic anaemia**: failure of **haematopoietic stem cells** → **pancytopenia** with an **empty, fatty marrow** (biopsy needed). Most cases are **immune**: autoreactive **T cells** (interferon-γ, TNF) attack stem cells. **Spleen is not enlarged**.

## Causes
| Type | Examples |
|---|---|
| **Idiopathic** (most) | T cell-mediated |
| **Drugs** | **Chloramphenicol**, carbamazepine, sulfonamides, gold, chemotherapy (dose-related) |
| **Toxins** | **Benzene**, radiation |
| **Viruses** | **Seronegative hepatitis**, EBV, HIV |
| **Inherited** | **Fanconi anaemia** (DNA repair; short stature, absent thumbs, café-au-lait) |
| Other | PNH |

**Treatment**: **antithymocyte globulin + ciclosporin**, eltrombopag; **stem cell transplant** in young patients.

> Pancytopenia + empty fatty marrow + no splenomegaly = aplastic anaemia.', '{"0": "Myelofibrosis gives a fibrotic marrow, **dry tap**, teardrop cells and **massive splenomegaly**.\n\n**Would be correct if** the patient had a **huge spleen** and teardrop cells on the film.", "2": "Acute leukaemia fills the marrow with blasts (hypercellular).\n\n**Would be correct if** the marrow showed **> 20% blasts**.", "3": "Hypersplenism requires a large spleen.\n\n**Would be correct if** the patient had **portal hypertension** with splenomegaly and pancytopenia.", "4": "Megaloblastic anaemia has a **hypercellular** marrow with megaloblasts.\n\n**Would be correct if** the patient had **macrocytosis** and hypersegmented neutrophils."}'),
  ('PAT-0107', 'Pathology', 'Haematology', 'Thalassaemia', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 2-year-old boy of Pakistani origin has severe anaemia, hepatosplenomegaly and frontal bossing. Haemoglobin electrophoresis shows mostly HbF with almost no HbA. What explains his bone changes?', '["Ineffective erythropoiesis drives marrow expansion in the skull and facial bones", "Iron deposits in bone", "Vitamin D deficiency", "Sickling causing bone infarcts", "Osteoclast tumour"]', 0, 0, '**β-thalassaemia major** (two severely abnormal β genes): little or no β-globin. Excess **α chains** precipitate in red cell precursors, killing them in the marrow (**ineffective erythropoiesis**) and shortening red cell survival. Anaemia → **EPO ↑** → massive **marrow expansion**: "**chipmunk face**", **frontal bossing**, "**hair-on-end**" skull X-ray. **Extramedullary haematopoiesis** enlarges liver and spleen.

## β-thalassaemia
| Type | Features |
|---|---|
| **Minor (trait)** | Mild microcytosis, **↑ HbA2** (> 3.5%), normal ferritin |
| **Major** | Transfusion-dependent from **6 months** (when HbF falls), **HbF ↑↑** |

**Iron overload** from transfusions and increased absorption (low hepcidin) → heart failure, diabetes, liver cirrhosis, hypogonadism: needs **chelation** (desferrioxamine, deferasirox). **Pakistan** has a high carrier rate (~5–7%); premarital screening helps.

## α-thalassaemia
| Genes lost | Result |
|---|---|
| 1 | Silent |
| 2 | Trait |
| 3 | **HbH disease** (β4) |
| 4 | **Hb Barts** (γ4), **hydrops fetalis** |

> β-thal major: ineffective erythropoiesis → marrow expansion → chipmunk face.', '{"1": "Iron overload damages heart, liver and glands, not causing marrow expansion of bones.\n\n**Would be correct if** the question asked why a transfused thalassaemic develops **heart failure** in his teens.", "2": "Vitamin D deficiency causes rickets with bowed legs and a rachitic rosary.\n\n**Would be correct if** the child had **bowed legs**, widened wrists and low phosphate.", "3": "Sickling causes bone infarcts and dactylitis, not frontal bossing from marrow expansion of this degree.\n\n**Would be correct if** the child had **painful swollen hands and feet** (sickle dactylitis).", "4": "Osteoclast tumours (giant cell tumour) occur in young adults at the knee.\n\n**Would be correct if** a **25-year-old** had a lytic **soap-bubble** lesion at the distal femur."}'),
  ('PAT-0108', 'Pathology', 'Haematology', 'Lead poisoning', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A child living in an old house with peeling paint has a microcytic anaemia, abdominal pain and irritability. The film shows basophilic stippling. Which enzymes does lead inhibit?', '["Phenylalanine hydroxylase", "Glucose-6-phosphate dehydrogenase", "δ-aminolevulinic acid dehydratase and ferrochelatase", "Pyruvate kinase", "Uroporphyrinogen decarboxylase only"]', 2, 2, 'Lead inhibits **ALA dehydratase** (→ ALA rises) and **ferrochelatase** (iron cannot enter protoporphyrin → **zinc protoporphyrin** ↑). It also inhibits **rRNA breakdown**, so ribosomes clump as **basophilic stippling**. Result: **microcytic, sideroblastic-type anaemia**.

## Lead poisoning (LEAD)
| Letter | Feature |
|---|---|
| **L** | **Lead lines** on gums (Burton) and **metaphyses** of long bones on X-ray |
| **E** | **Encephalopathy**, **erythrocyte basophilic stippling** |
| **A** | **Abdominal colic**, **anaemia** (sideroblastic) |
| **D** | **Drops**: wrist and foot drop (motor neuropathy) |

Sources: old **paint**, pipes, batteries, some cosmetics (**surma/kohl**), traditional remedies. **Treatment**: **succimer** (children), **EDTA**, dimercaprol.

## Microcytic anaemias
Iron deficiency, **thalassaemia**, anaemia of chronic disease, **sideroblastic** (lead, alcohol, B6 deficiency, ALAS2).

> Lead: ALA dehydratase + ferrochelatase ↓; basophilic stippling.', '{"0": "Phenylalanine hydroxylase deficiency is PKU.\n\n**Would be correct if** a child had **intellectual disability**, fair hair and a musty odour.", "1": "G6PD deficiency causes episodic haemolysis with Heinz bodies.\n\n**Would be correct if** haemolysis followed **fava beans** or an oxidant drug.", "3": "Pyruvate kinase deficiency causes haemolysis from low ATP.\n\n**Would be correct if** a child had chronic **non-spherocytic haemolysis** with echinocytes.", "4": "Uroporphyrinogen decarboxylase deficiency causes **porphyria cutanea tarda**.\n\n**Would be correct if** the patient had **blistering skin** on sun exposure and tea-coloured urine."}'),
  ('PAT-0109', 'Pathology', 'Haematology', 'Acute leukaemias', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 4-year-old has fever, bone pain, pallor, bruising and lymphadenopathy. The marrow is packed with blasts that are TdT positive, CD10 positive and CD19 positive. What is the diagnosis?', '["Acute myeloid leukaemia", "Chronic lymphocytic leukaemia", "Burkitt lymphoma", "Hairy cell leukaemia", "Precursor B cell acute lymphoblastic leukaemia"]', 0, 4, '**ALL** is the most common cancer of **childhood** (peak 2–5 years). **TdT** (in the nucleus) marks **immature lymphoblasts**. **CD10 (CALLA)** and **CD19** mark **B lineage**. Marrow failure → anaemia, infection, bleeding; bone pain; spread to **CNS** and **testes** (sanctuary sites, need CNS prophylaxis). Down syndrome increases risk.

## Prognosis in childhood ALL
| Better | Worse |
|---|---|
| Age 1–10 | < 1 or > 10 years |
| **Hyperdiploidy**, **t(12;21)** | **t(9;22)** (Philadelphia), **MLL (11q23)** rearrangement |
| Low white count | WBC > 50,000 |

**T-ALL**: adolescent boys, **mediastinal (thymic) mass**, CD2, CD3, CD7.

## ALL versus AML
| | ALL | AML |
|---|---|---|
| Age | Children | Adults (median ~65) |
| Marker | **TdT**, CD10, CD19 / CD3 | **Myeloperoxidase**, CD13, CD33, CD117 |
| Clue | | **Auer rods** |

> Child + TdT+ + CD10+ CD19+ blasts = B-ALL.', '{"0": "AML blasts are **myeloperoxidase** positive and may have Auer rods; it is more common in adults.\n\n**Would be correct if** an **older adult** had blasts with **Auer rods** and MPO positivity.", "1": "CLL affects older adults with mature small lymphocytes (TdT negative).\n\n**Would be correct if** a **70-year-old** had a high lymphocyte count with **smudge cells**.", "2": "Burkitt cells are mature B cells (TdT negative) with very high proliferation.\n\n**Would be correct if** the child had a **jaw** or ileocaecal mass with a starry-sky pattern.", "3": "Hairy cell leukaemia affects middle-aged men and is TRAP/CD103 positive.\n\n**Would be correct if** a man had **massive splenomegaly**, pancytopenia and a **dry tap**."}'),
  ('PAT-0110', 'Pathology', 'Haematology', 'Acute promyelocytic leukaemia', 'hard', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 35-year-old woman with bleeding gums and widespread bruising has abnormal promyelocytes with many Auer rods in her marrow. Coagulation tests show DIC. Which treatment targets the molecular defect?', '["Imatinib", "All-trans retinoic acid (ATRA) with arsenic trioxide", "Rituximab", "Hydroxyurea", "Splenectomy"]', 1, 1, '**Acute promyelocytic leukaemia (APL, AML M3)**: **t(15;17)** fuses **PML** with the **retinoic acid receptor α (RARA)**. The fusion protein blocks maturation at the **promyelocyte** stage. Promyelocyte granules release **tissue factor**-like procoagulants → **DIC** (a medical emergency).

**ATRA** (vitamin A derivative) binds the fusion receptor and forces the cells to **mature** into neutrophils; **arsenic trioxide** degrades PML-RARA. Cure rates exceed **90%**.

**Differentiation syndrome**: fever, breathlessness, pulmonary infiltrates as cells mature; treat with steroids.

## Targeted therapy in leukaemia
| Drug | Target | Disease |
|---|---|---|
| **ATRA, arsenic** | **PML-RARA** | **APL** |
| **Imatinib** | **BCR-ABL** | **CML**, Ph+ ALL |
| **Rituximab** | **CD20** | B cell lymphoma, CLL |
| **Ibrutinib** | BTK | CLL |

> APL: t(15;17), Auer rods, DIC → ATRA + arsenic.', '{"0": "Imatinib targets BCR-ABL in CML.\n\n**Would be correct if** the patient had **CML** with the Philadelphia chromosome.", "2": "Rituximab targets CD20 on B cells.\n\n**Would be correct if** the patient had **diffuse large B cell lymphoma** or CLL.", "3": "Hydroxyurea lowers blood counts and raises HbF but does not correct the defect.\n\n**Would be correct if** the patient had **polycythaemia vera** or sickle cell disease.", "4": "Splenectomy does not treat leukaemia.\n\n**Would be correct if** the patient had **hereditary spherocytosis** or refractory ITP."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0111', 'Pathology', 'Haematology', 'Chronic myeloid leukaemia', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 50-year-old man has massive splenomegaly and a white count of 200,000/µL with neutrophils, myelocytes, basophils and few blasts. Leukocyte alkaline phosphatase is low. Which abnormality is present?', '["JAK2 V617F mutation", "t(15;17) PML-RARA", "Deletion 13q14", "t(8;14) MYC", "t(9;22) producing the BCR-ABL tyrosine kinase"]', 0, 4, '**CML** is a **myeloproliferative neoplasm** driven by the **Philadelphia chromosome**, **t(9;22)**, which makes **BCR-ABL**, a **constitutively active tyrosine kinase**. All stages of granulocytes appear in blood, with **basophilia** and massive **splenomegaly**.

## CML versus leukaemoid reaction
| | CML | Leukaemoid reaction (infection) |
|---|---|---|
| **LAP score** | **Low** | **High** |
| Basophils | **↑** | Normal |
| Toxic granulation, Döhle bodies | No | Yes |
| BCR-ABL | **Positive** | Negative |

## Phases
Chronic → accelerated → **blast crisis** (behaves like AML, or ALL in a third).

**Treatment**: **imatinib** (and other tyrosine kinase inhibitors) block the ATP site of BCR-ABL.

> CML: t(9;22), BCR-ABL, basophils, low LAP, imatinib.', '{"0": "JAK2 V617F is found in polycythaemia vera, essential thrombocythaemia and myelofibrosis.\n\n**Would be correct if** the patient had a **high haematocrit**, itching after hot baths and low EPO.", "1": "t(15;17) is acute promyelocytic leukaemia.\n\n**Would be correct if** the marrow had **promyelocytes with Auer rods** and the patient had DIC.", "2": "13q14 deletion is common in CLL (good prognosis).\n\n**Would be correct if** an elderly patient had **CLL** with smudge cells.", "3": "t(8;14) is Burkitt lymphoma.\n\n**Would be correct if** a child had a **jaw** or abdominal mass with a starry-sky pattern."}'),
  ('PAT-0112', 'Pathology', 'Haematology', 'Chronic lymphocytic leukaemia', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 72-year-old man has painless lymphadenopathy and a lymphocyte count of 40,000/µL. The film shows many small mature lymphocytes and smudge cells. Flow cytometry is CD19, CD20 (weak), CD23 and CD5 positive. What is the diagnosis?', '["Mantle cell lymphoma", "Hairy cell leukaemia", "Acute lymphoblastic leukaemia", "Chronic lymphocytic leukaemia / small lymphocytic lymphoma", "Follicular lymphoma"]', 3, 3, '**CLL** is the most common leukaemia in **older adults** in the West. Small mature **B cells** that **aberrantly express CD5** (a T cell marker) and **CD23**. **Smudge cells** are fragile cells crushed during smear preparation.

## Complications
| Problem | Mechanism |
|---|---|
| **Hypogammaglobulinaemia** | Infections (most common cause of death) |
| **Autoimmune haemolytic anaemia** (warm), ITP | Immune dysregulation |
| **Richter transformation** | To **diffuse large B cell lymphoma** |

## CD5-positive B cell neoplasms
| | CLL | Mantle cell |
|---|---|---|
| **CD23** | **+** | − |
| **Cyclin D1** | − | **+** (t(11;14)) |
| Behaviour | Usually slow | More aggressive |

> Elderly + small lymphocytes + smudge cells + CD5+ CD23+ = CLL.', '{"0": "Mantle cell lymphoma is **CD5 positive but CD23 negative** and cyclin D1 positive.\n\n**Would be correct if** the cells were **CD23 negative** and cyclin D1 positive with t(11;14).", "1": "Hairy cell leukaemia cells have hair-like projections and are **CD103, CD11c, TRAP** positive.\n\n**Would be correct if** the patient had **pancytopenia**, massive splenomegaly and no lymphadenopathy.", "2": "ALL blasts are immature (TdT positive), mostly in children.\n\n**Would be correct if** a **child** had TdT-positive blasts in the marrow.", "4": "Follicular lymphoma is CD10 positive and CD5 negative with t(14;18).\n\n**Would be correct if** the node showed **back-to-back follicles** and BCL-2 positivity."}'),
  ('PAT-0113', 'Pathology', 'Haematology', 'Hodgkin lymphoma', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 22-year-old has a painless neck lymph node and a mediastinal mass. Biopsy shows large binucleate cells with prominent ''owl-eye'' nucleoli in a background of lymphocytes and eosinophils, with fibrous bands. The large cells are CD15 and CD30 positive. What is the diagnosis?', '["Diffuse large B cell lymphoma", "Burkitt lymphoma", "Anaplastic large cell lymphoma", "Classical Hodgkin lymphoma, nodular sclerosis type", "Nodular lymphocyte-predominant Hodgkin lymphoma"]', 3, 3, '**Classical Hodgkin lymphoma**: few **Reed-Sternberg cells** (large, binucleate, "**owl-eye**" nucleoli; **CD15+ CD30+**, CD45−) in a large **reactive background** (lymphocytes, eosinophils, plasma cells, histiocytes). RS cells come from germinal centre **B cells**; **EBV** is linked to some types.

## Subtypes
| Type | Features |
|---|---|
| **Nodular sclerosis** (most common) | Young women, **mediastinum**, **collagen bands**, **lacunar cells** |
| **Mixed cellularity** | Older men, EBV, many eosinophils |
| **Lymphocyte-rich** | Best prognosis among classical |
| **Lymphocyte-depleted** | Worst prognosis, elderly, HIV |
| **Nodular lymphocyte-predominant** (not classical) | **Popcorn (L&H) cells**, **CD20+**, CD15−, CD30− |

**B symptoms**: fever, night sweats, weight loss > 10%. Spread is **contiguous** (node to node), unlike NHL. Pel-Ebstein fever, alcohol-induced pain in nodes.

> RS cells CD15+ CD30+; nodular sclerosis = young woman, mediastinum.', '{"0": "DLBCL consists of **sheets** of large B cells that are CD20 positive, not scattered RS cells in a reactive background.\n\n**Would be correct if** the node were **effaced by sheets** of large CD20-positive cells.", "1": "Burkitt shows sheets of medium cells with a starry sky.\n\n**Would be correct if** a child had a **jaw** mass with t(8;14).", "2": "ALCL is CD30 positive but CD15 negative, with ALK fusion often, and is T cell.\n\n**Would be correct if** the cells were **horseshoe-shaped** (hallmark cells), CD30+ and ALK+.", "4": "NLPHL has popcorn cells that are **CD20 positive**, CD15 and CD30 negative.\n\n**Would be correct if** the large cells had **popcorn nuclei** and were CD20 positive."}'),
  ('PAT-0114', 'Pathology', 'Haematology', 'Multiple myeloma', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 68-year-old man has back pain, anaemia, raised creatinine and serum calcium of 3.1 mmol/L. Skull X-ray shows punched-out lytic lesions. Which finding is expected?', '["A monoclonal (M) spike on serum protein electrophoresis and light chains in urine", "Polyclonal increase in gamma globulins", "Raised alkaline phosphatase with osteoblastic lesions", "Low total serum protein", "Philadelphia chromosome"]', 0, 0, '**Multiple myeloma**: a malignant clone of **plasma cells** in the marrow makes a **monoclonal immunoglobulin** (most often **IgG**, then IgA) and/or free **light chains** (**Bence Jones protein** in urine).

## CRAB
| Letter | Feature | Mechanism |
|---|---|---|
| **C** | **Calcium ↑** | **RANKL** (and IL-6) activate **osteoclasts** |
| **R** | **Renal failure** | **Light chain cast nephropathy**, hypercalcaemia, amyloid |
| **A** | **Anaemia** | Marrow replacement |
| **B** | **Bone** lesions | **Punched-out lytic** lesions, fractures; **ALP normal** (no osteoblast activity, bone scan negative) |

Also: **infections** (low normal antibodies), **rouleaux** on the film, high ESR, **AL amyloidosis**, hyperviscosity.

**MGUS**: M protein < 3 g/dL, < 10% plasma cells, no CRAB; 1% per year progress.

> Elderly + CRAB + M spike = myeloma.', '{"1": "A polyclonal rise occurs in chronic inflammation and infection.\n\n**Would be correct if** the patient had **chronic liver disease** or HIV with a broad gamma band.", "2": "Raised ALP with sclerotic lesions suggests **prostate cancer** metastases or Paget disease.\n\n**Would be correct if** an elderly man had **osteoblastic** spine lesions and a high PSA.", "3": "Total protein is usually **high** in myeloma because of the paraprotein.\n\n**Would be correct if** the patient had **nephrotic syndrome** or malnutrition.", "4": "The Philadelphia chromosome is a CML finding.\n\n**Would be correct if** the patient had **CML** with massive splenomegaly."}'),
  ('PAT-0115', 'Pathology', 'Haematology', 'Waldenström macroglobulinaemia', 'hard', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 70-year-old has blurred vision, headaches and nosebleeds. Retinal veins look like sausages. Serum contains a large IgM paraprotein; there are no lytic bone lesions. What causes the symptoms?', '["Hyperviscosity from the large pentameric IgM made by a lymphoplasmacytic lymphoma", "Hypercalcaemia from osteoclast activation", "Light chain cast nephropathy", "Thrombocytopenia from marrow failure only", "Cryoglobulin precipitation in skin vessels only"]', 0, 0, '**Waldenström macroglobulinaemia**: a **lymphoplasmacytic lymphoma** (often **MYD88 L265P** mutation) making **monoclonal IgM**. IgM is a large **pentamer** that greatly raises **blood viscosity**.

## Hyperviscosity
| Feature | Why |
|---|---|
| **Visual blurring**, **"sausage" retinal veins**, retinal haemorrhages | Sluggish flow |
| Headache, confusion, dizziness | Brain |
| **Bleeding** (nose, gums) | IgM coats platelets and factors |

## Waldenström versus myeloma
| | Waldenström | Myeloma |
|---|---|---|
| Paraprotein | **IgM** | **IgG, IgA** |
| Lytic bone lesions | **No** | **Yes** |
| Hypercalcaemia | Rare | Common |
| Nodes, spleen | Often enlarged | Rare |

**Treatment** of hyperviscosity: **plasmapheresis**, then chemotherapy (rituximab, BTK inhibitors).

> IgM spike + hyperviscosity + no bone lesions = Waldenström.', '{"1": "Osteoclast activation and hypercalcaemia are myeloma features, and there are no lytic lesions here.\n\n**Would be correct if** the patient had **IgG** paraprotein with lytic bone lesions and high calcium.", "2": "Cast nephropathy is a myeloma complication from light chains.\n\n**Would be correct if** the patient had **acute kidney injury** with Bence Jones proteinuria.", "3": "Marrow failure may occur but does not cause sausage retinal veins.\n\n**Would be correct if** the question asked about bleeding in **aplastic anaemia**.", "4": "Cryoglobulins cause purpura and vasculitis in the cold, but the visual and headache picture here is hyperviscosity.\n\n**Would be correct if** the patient had **hepatitis C** with palpable purpura and low complement."}'),
  ('PAT-0116', 'Pathology', 'Haematology', 'Polycythaemia vera', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 60-year-old man has a haemoglobin of 20 g/dL, itching after hot showers, splenomegaly and a low serum erythropoietin. What is the most likely mutation?', '["BCR-ABL", "Erythropoietin receptor gain from a renal tumour", "Von Hippel-Lindau loss", "PIGA", "JAK2 V617F"]', 0, 4, '**Polycythaemia vera**: a **myeloproliferative neoplasm**; > 95% carry **JAK2 V617F**, which makes JAK2 active **without EPO**. Red cells (and often white cells and platelets) rise. **EPO is low** (feedback).

## Features
| Feature | Why |
|---|---|
| **Aquagenic pruritus** | **Basophil/mast cell histamine** |
| **Plethora**, headache, blurred vision | **Hyperviscosity** |
| **Thrombosis** (Budd-Chiari, stroke, MI) | Viscosity + platelets |
| **Gout** | High cell turnover → **urate** |
| **Erythromelalgia** | Burning red hands and feet (platelets) |
| Splenomegaly | Extramedullary haematopoiesis |

## Primary versus secondary polycythaemia
| | **PV** | Secondary (hypoxia) | Secondary (tumour) |
|---|---|---|---|
| **EPO** | **↓** | **↑** | **↑** |
| SaO2 | Normal | **↓** (COPD, altitude) | Normal |
| Example | | Smoking, COPD, cyanotic heart disease | **Renal cell carcinoma**, HCC |

**Treatment**: **venesection** (haematocrit < 45%), aspirin, hydroxyurea. Can progress to **myelofibrosis** or AML.

> High Hb + low EPO + itching after bath = PV (JAK2).', '{"0": "BCR-ABL drives CML, with high white cells and basophils.\n\n**Would be correct if** the white count were **very high** with a full myeloid range and basophilia.", "1": "Tumour-driven polycythaemia has **high EPO**.\n\n**Would be correct if** the patient had **haematuria**, a renal mass and raised EPO.", "2": "VHL loss can cause renal carcinoma and cerebellar haemangioblastoma with **high EPO**.\n\n**Would be correct if** the patient had **retinal angiomas** and a cerebellar tumour with polycythaemia.", "3": "PIGA mutations cause PNH with haemolysis.\n\n**Would be correct if** the patient had **dark morning urine** and thrombosis."}'),
  ('PAT-0117', 'Pathology', 'Haematology', 'Primary myelofibrosis', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'An elderly woman has massive splenomegaly, anaemia and a leucoerythroblastic blood film with teardrop red cells. Bone marrow aspiration is a ''dry tap''. What is the mechanism of her splenomegaly?', '["Portal hypertension from cirrhosis", "Marrow fibrosis forces haematopoiesis into the spleen and liver (extramedullary haematopoiesis)", "Splenic infiltration by Gaucher cells", "Splenic infarction from sickling", "Congestion from right heart failure"]', 1, 1, '**Primary myelofibrosis**: a myeloproliferative neoplasm (**JAK2**, **CALR** or **MPL** mutations). Abnormal **megakaryocytes** release **PDGF and TGF-β**, which stimulate **fibroblasts** to lay down **reticulin and collagen** in the marrow. Blood formation moves to the **spleen and liver**.

## Clues
| Feature | Why |
|---|---|
| **Massive splenomegaly** | Extramedullary haematopoiesis |
| **Teardrop cells (dacrocytes)** | Cells squeezed out of fibrotic marrow |
| **Leucoerythroblastic film** | Nucleated red cells + immature white cells released early |
| **Dry tap** | Fibrosis; needs trephine biopsy |

Causes of a leucoerythroblastic film: **myelofibrosis**, **marrow infiltration** (metastatic carcinoma, e.g. breast, prostate), TB, severe sepsis.

> Teardrop cells + dry tap + huge spleen = myelofibrosis.', '{"0": "Portal hypertension enlarges the spleen but does not cause teardrop cells or a dry tap.\n\n**Would be correct if** the patient had **cirrhosis** with ascites and varices.", "2": "Gaucher disease enlarges the spleen with lipid-laden macrophages.\n\n**Would be correct if** the marrow showed **crumpled tissue paper** macrophages.", "3": "Sickle cell disease leads to a **small**, infarcted spleen in adults.\n\n**Would be correct if** the question asked why adults with sickle cell disease have **autosplenectomy**.", "4": "Right heart failure enlarges the liver more than the spleen and does not cause a dry tap.\n\n**Would be correct if** the patient had **raised JVP**, peripheral oedema and nutmeg liver."}'),
  ('PAT-0118', 'Pathology', 'Haematology', 'Hairy cell leukaemia', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A 55-year-old man has pancytopenia and massive splenomegaly without lymphadenopathy. Marrow aspiration is a dry tap. Circulating cells have fine cytoplasmic projections and stain with tartrate-resistant acid phosphatase. Which mutation is typical?', '["JAK2 V617F", "BCR-ABL", "BRAF V600E", "FLT3", "KIT D816V"]', 2, 2, '**Hairy cell leukaemia**: an indolent **B cell** neoplasm of middle-aged **men**. Cells have **hair-like projections**, stain with **TRAP**, and express **CD11c, CD25, CD103** and annexin A1. Almost all have **BRAF V600E**.

Cells infiltrate **marrow** (reticulin fibrosis → **dry tap**) and **red pulp of the spleen** → **massive splenomegaly** and **pancytopenia**. **No lymphadenopathy** (unusual for a lymphoid neoplasm). **Monocytopenia** is characteristic.

**Treatment**: **cladribine** (purine analogue) gives long remissions; BRAF inhibitors in relapse.

## Dry tap
Myelofibrosis, **hairy cell leukaemia**, marrow infiltration by carcinoma.

> Hairy projections + TRAP + spleen + dry tap + BRAF V600E.', '{"0": "JAK2 is found in myeloproliferative neoplasms.\n\n**Would be correct if** the patient had **polycythaemia vera** or myelofibrosis with teardrop cells.", "1": "BCR-ABL is CML, with a very high white count.\n\n**Would be correct if** the white count were **very high** with basophilia.", "3": "FLT3 mutation is found in AML (worse prognosis).\n\n**Would be correct if** the patient had **AML** with a high blast count.", "4": "KIT D816V drives systemic mastocytosis.\n\n**Would be correct if** the patient had **urticaria pigmentosa**, flushing and raised tryptase."}'),
  ('PAT-0119', 'Pathology', 'Haematology', 'Non-Hodgkin lymphoma', 'moderate', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'Which is the most common non-Hodgkin lymphoma in adults, typically presenting as a rapidly enlarging mass of large B cells?', '["Follicular lymphoma", "Diffuse large B cell lymphoma", "Mantle cell lymphoma", "Burkitt lymphoma", "Mycosis fungoides"]', 1, 1, '**Diffuse large B cell lymphoma (DLBCL)** is the **most common NHL** (about a third). Sheets of **large B cells** (CD19, **CD20**), aggressive, often a rapidly growing node or **extranodal** mass (stomach, CNS, skin). It can arise **de novo** or by **transformation** of a low-grade lymphoma (follicular, CLL = Richter). Treated with **R-CHOP**; many are curable.

## NHL to know
| Lymphoma | Key facts |
|---|---|
| **DLBCL** | Most common, aggressive, curable |
| **Follicular** | Most common **indolent**; **t(14;18) BCL2**; incurable but slow |
| **Mantle cell** | **t(11;14) cyclin D1**, CD5+, older men |
| **Burkitt** | **t(8;14) MYC**, starry sky, EBV |
| **MALT (marginal zone)** | ***H. pylori*** (stomach), Sjögren (parotid), Hashimoto (thyroid) |
| **Mycosis fungoides** | **CD4 T cell**, skin; **Sézary syndrome** when in blood (cerebriform cells) |
| **Adult T cell leukaemia/lymphoma** | **HTLV-1**, hypercalcaemia, skin lesions |

> Most common NHL = DLBCL (aggressive); most common indolent = follicular.', '{"0": "Follicular lymphoma is the most common **indolent** NHL and grows slowly.\n\n**Would be correct if** the question asked about a **slowly growing**, waxing and waning lymphoma with t(14;18).", "2": "Mantle cell lymphoma is less common.\n\n**Would be correct if** an **older man** had lymphoma with cyclin D1 and t(11;14).", "3": "Burkitt is very fast-growing but rare in adults.\n\n**Would be correct if** a **child** in Africa had a jaw tumour.", "4": "Mycosis fungoides is a T cell lymphoma of the skin.\n\n**Would be correct if** the patient had **scaly skin patches and plaques** with Pautrier microabscesses."}'),
  ('PAT-0120', 'Pathology', 'Haematology', 'Langerhans cell histiocytosis', 'hard', 'BRS Pathology Ch. 11-12; Robbins Basic Pathology (red cell, white cell and lymphoid disorders)', 'A child has a painful lytic skull lesion. Biopsy shows cells with grooved ''coffee bean'' nuclei that are CD1a, S-100 and langerin positive; electron microscopy shows tennis-racket-shaped granules. What is the diagnosis?', '["Ewing sarcoma", "Osteosarcoma", "Metastatic neuroblastoma", "Langerhans cell histiocytosis", "Multiple myeloma"]', 3, 3, '**Langerhans cell histiocytosis**: clonal proliferation of **Langerhans-type dendritic cells** (often **BRAF V600E**). Cells have **grooved, folded** nuclei, express **CD1a, S-100, langerin (CD207)**, and contain **Birbeck granules** (tennis racket shape on electron microscopy). Eosinophils are common in the background.

## Forms
| Form | Features |
|---|---|
| **Unifocal (eosinophilic granuloma)** | Single **lytic bone** lesion (skull, femur, rib), often older children |
| **Multifocal unisystem (Hand-Schüller-Christian)** | **Skull defects, diabetes insipidus** (pituitary), **exophthalmos** |
| **Multisystem (Letterer-Siwe)** | Infants < 2: rash, hepatosplenomegaly, marrow failure; aggressive |

> CD1a + S-100 + langerin + Birbeck granules = Langerhans cell histiocytosis.', '{"0": "Ewing sarcoma is a small round blue cell tumour with CD99 and t(11;22).\n\n**Would be correct if** the lesion were in a **diaphysis** with onion-skin periosteal reaction.", "1": "Osteosarcoma makes malignant osteoid, usually around the knee in teenagers.\n\n**Would be correct if** a teenager had a **distal femur** tumour with Codman triangle and sunburst pattern.", "2": "Neuroblastoma metastases are small round blue cells with raised catecholamines.\n\n**Would be correct if** a toddler had **raccoon eyes** from orbital metastases and an adrenal mass.", "4": "Myeloma affects older adults with plasma cells.\n\n**Would be correct if** a **70-year-old** had punched-out lesions and an M spike."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0101' AND 'PAT-0120';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 120) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 120);
