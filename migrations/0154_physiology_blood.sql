-- PGET Paper I and FCPS Part 1: Physiology, Blood, 20 questions (PHS-0201 to PHS-0220).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0201', 'Physiology', 'Blood', 'Erythropoietin', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A man with chronic kidney disease has a normocytic anaemia with low reticulocytes. Where is erythropoietin normally made, and what stimulates it?', '["Hepatocytes, in response to iron overload", "Juxtaglomerular cells, in response to low BP", "Bone marrow stromal cells, in response to anaemia only", "Renal tubular epithelium, in response to high PO2", "Peritubular interstitial fibroblasts of the renal cortex, in response to hypoxia via HIF"]', 0, 4, 'About **90%** of adult **erythropoietin (EPO)** is made by **peritubular interstitial fibroblasts** in the renal **cortex** (the liver makes most in the fetus). Low tissue **O2 delivery** stabilises **hypoxia-inducible factor (HIF)**, which switches on the EPO gene. EPO acts on **CFU-E** progenitors (JAK2-STAT5), preventing apoptosis and increasing red cell production. In **CKD**, loss of these cells causes **anaemia of CKD** (treated with **erythropoiesis-stimulating agents**; HIF stabilisers such as roxadustat).

```flow
↓ O2 delivery (anaemia, altitude, lung disease)
HIF-α stabilised in renal interstitial cells
EPO released
Bone marrow: CFU-E survive and mature
↑ Reticulocytes (3–5 days) → ↑ Hb
```

| ↑ EPO | ↓ EPO |
|---|---|
| Anaemia, **high altitude**, hypoxic lung disease | **CKD** |
| **Renal cell carcinoma**, hepatoma (secondary polycythaemia) | **Polycythaemia vera** (low EPO, JAK2 V617F) |

> EPO: renal cortical interstitial cells, switched on by hypoxia via HIF.', '{"0": "The liver makes EPO mainly in the **fetus**; iron does not drive EPO.\n\n**Would be correct if** the question asked which organ makes most EPO **before birth**, or which hormone the liver makes in **iron overload** (hepcidin).", "1": "JG cells make **renin**, not EPO.\n\n**Would be correct if** the question asked which cells respond to **low renal perfusion pressure**.", "2": "Marrow stroma supports haematopoiesis but does not make most EPO.\n\n**Would be correct if** the question asked where EPO **acts** (marrow erythroid progenitors).", "3": "High PO2 **suppresses** EPO.\n\n**Would be correct if** the question asked why EPO falls after a patient returns from **altitude**."}'),
  ('PHS-0202', 'Physiology', 'Blood', 'Haemoglobin F', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'Why does fetal haemoglobin (HbF) have a higher O2 affinity than adult haemoglobin (HbA)?', '["It is made of two α and two δ chains", "Its γ chains bind 2,3-BPG poorly", "It contains Fe3+ instead of Fe2+", "It binds CO2 more strongly", "It lacks a haem group"]', 1, 1, '**HbF** is **α2γ2**. The **γ chains** have serine instead of histidine at position 143, so **2,3-BPG binds weakly**. With less 2,3-BPG stabilising the low-affinity (T) state, HbF has a **higher O2 affinity** (left-shifted curve, P50 ~19 mmHg vs ~27 for HbA). This lets the fetus take O2 from maternal blood across the placenta.

## Haemoglobin types
| Hb | Chains | Notes |
|---|---|---|
| **HbA** | **α2β2** | ~97% of adult Hb |
| HbA2 | α2δ2 | ~2.5%; **raised in β-thalassaemia trait** |
| **HbF** | **α2γ2** | Main fetal Hb; ↑ by **hydroxyurea** in sickle cell |
| HbS | α2βS2 | Glu6Val; polymerises when deoxygenated |
| HbH | β4 | α-thalassaemia (3 genes lost) |
| Hb Barts | γ4 | α-thalassaemia major (hydrops) |

> HbF binds 2,3-BPG poorly → higher O2 affinity → takes O2 from mother.', '{"0": "α2δ2 is **HbA2**, a minor adult haemoglobin, not HbF.\n\n**Would be correct if** the question asked which haemoglobin is **raised in β-thalassaemia trait**.", "2": "Fe3+ haem is **methaemoglobin**, which cannot carry O2.\n\n**Would be correct if** the question asked about **methaemoglobinaemia** (dapsone, nitrites).", "3": "Higher CO2 binding would lower O2 affinity (Bohr/Haldane).\n\n**Would be correct if** the question asked about the **Haldane effect** in adult deoxyhaemoglobin.", "4": "All haemoglobins have four haem groups.\n\n**Would be correct if** the question asked about **apoproteins** without haem (globin alone)."}'),
  ('PHS-0203', 'Physiology', 'Blood', 'Primary haemostasis: platelet adhesion', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A boy has mucosal bleeding since infancy. Platelets are large and slightly low, and they fail to aggregate with ristocetin even after normal plasma is added. Which defect is present?', '["Absent GpIIb/IIIa, so platelets cannot bind fibrinogen (Glanzmann)", "Absent GpIb-IX-V, so platelets cannot bind von Willebrand factor (Bernard-Soulier syndrome)", "Low von Willebrand factor (von Willebrand disease)", "Factor VIII deficiency (haemophilia A)", "Aspirin effect on COX-1"]', 1, 1, 'Platelet **adhesion** to injured vessel wall needs **von Willebrand factor (vWF)** bridging exposed **collagen** to platelet **GpIb**. **Ristocetin** makes vWF bind GpIb in the lab. In **Bernard-Soulier syndrome** (GpIb deficiency), ristocetin aggregation fails and **is not corrected by normal plasma** (the defect is in the platelet). Platelets are **giant** and reduced.

```flow
Vessel injury → collagen exposed
vWF binds collagen; platelet GpIb binds vWF → ADHESION
Platelets activate → release ADP, TXA2 → shape change
GpIIb/IIIa activated → binds fibrinogen → AGGREGATION
Platelet plug (primary haemostasis)
```

## Platelet function disorders
| Disorder | Defect | Ristocetin test | Corrected by normal plasma? |
|---|---|---|---|
| **Bernard-Soulier** | **GpIb** | **Abnormal** | **No** |
| von Willebrand disease | **vWF** | Abnormal | **Yes** |
| **Glanzmann** | **GpIIb/IIIa** | Normal | — (no aggregation with ADP, collagen) |

> Big platelets + no ristocetin response not fixed by plasma = Bernard-Soulier (GpIb).', '{"0": "In Glanzmann thrombasthenia, **ristocetin** agglutination is **normal**; aggregation with ADP, collagen and adrenaline fails. Platelet size is normal.\n\n**Would be correct if** aggregation failed with **ADP and collagen** but ristocetin was normal.", "2": "In vWD, ristocetin response is **corrected by normal plasma** (which supplies vWF).\n\n**Would be correct if** adding **normal plasma** fixed the ristocetin test.", "3": "Haemophilia A causes **deep** bleeding (joints, muscles) with prolonged aPTT, not a platelet defect.\n\n**Would be correct if** the boy had **haemarthroses** and a prolonged aPTT.", "4": "Aspirin blocks **TXA2**; ristocetin response is normal.\n\n**Would be correct if** the patient were taking **aspirin** and aggregation to arachidonic acid failed."}'),
  ('PHS-0204', 'Physiology', 'Blood', 'PT and aPTT', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A patient''s PT is prolonged but aPTT is normal. Which factor is most likely deficient, or which drug is he taking?', '["Factor VIII; heparin", "Factor VII; early warfarin effect", "Factor IX; haemophilia B", "Factor XII; no bleeding", "Factor XIII; normal tests"]', 1, 1, '**PT** tests the **extrinsic** pathway (**factor VII**) plus the common pathway (X, V, II, fibrinogen). **aPTT** tests the **intrinsic** pathway (**XII, XI, IX, VIII**) plus the common pathway. An isolated prolonged PT points to **factor VII**: the vitamin K-dependent factor with the **shortest half-life** (~6 h), so it falls first with **warfarin**, early **vitamin K deficiency** or early **liver disease**.

## Interpreting clotting tests
| PT | aPTT | Likely cause |
|---|---|---|
| **↑** | Normal | **Factor VII** deficiency, **early warfarin**, early liver disease, vitamin K deficiency |
| Normal | **↑** | **VIII, IX, XI, XII** deficiency, **heparin**, lupus anticoagulant, vWD |
| ↑ | ↑ | Common pathway (X, V, II, fibrinogen), **DIC**, severe liver disease, high-dose warfarin |
| Normal | Normal | **Factor XIII** deficiency, platelet disorders, vessel disorders |

Warfarin is monitored by **INR** (PT-based); unfractionated heparin by **aPTT** (or anti-Xa).

> Isolated long PT = factor VII = early warfarin effect.', '{"0": "Factor VIII deficiency or heparin prolongs **aPTT**, not PT.\n\n**Would be correct if** **aPTT** were prolonged with a normal PT.", "2": "Factor IX deficiency prolongs **aPTT**.\n\n**Would be correct if** a boy had haemarthroses with a long **aPTT** and normal PT.", "3": "Factor XII deficiency prolongs **aPTT** but causes **no bleeding**.\n\n**Would be correct if** a very long aPTT were found in a patient with **no bleeding history**.", "4": "Factor XIII deficiency gives **normal** PT and aPTT, with delayed bleeding and poor wound healing.\n\n**Would be correct if** both tests were normal but the **umbilical stump** bled days after birth."}'),
  ('PHS-0205', 'Physiology', 'Blood', 'Vitamin K-dependent factors', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A newborn not given vitamin K at birth bleeds from the umbilicus on day 3. Which proteins are affected, and what does vitamin K do?', '["Factors V and VIII; hydroxylation of proline", "Fibrinogen and factor XIII; cross-linking", "von Willebrand factor; multimer assembly", "Antithrombin; activation by heparin", "Factors II, VII, IX, X and proteins C and S; γ-carboxylation of glutamate residues"]', 0, 4, '**Vitamin K** is a cofactor for **γ-glutamyl carboxylase**, which adds a carboxyl group to glutamate residues on **factors II, VII, IX and X** and **proteins C and S**. The γ-carboxyglutamates bind **Ca2+** and anchor the factors to phospholipid membranes. **Warfarin** blocks **vitamin K epoxide reductase (VKORC1)**, preventing vitamin K recycling.

Newborns have low vitamin K (poor placental transfer, sterile gut, low in breast milk), so **haemorrhagic disease of the newborn** is prevented by an **IM vitamin K injection** at birth.

```flow
Vitamin K (reduced) + γ-glutamyl carboxylase
Glu → Gla on II, VII, IX, X, C, S
Gla binds Ca2+ → factors attach to platelet phospholipid
Vitamin K epoxide → VKORC1 → reduced vitamin K ← blocked by warfarin
```

> Vitamin K carboxylates II, VII, IX, X, C and S ("1972" + C, S).', '{"0": "Factors V and VIII are not vitamin K-dependent; proline hydroxylation is a **vitamin C** reaction (collagen).\n\n**Would be correct if** the question asked about **scurvy** (vitamin C) and collagen hydroxylation.", "1": "Fibrinogen and XIII are made in the liver but are not vitamin K-dependent; XIII cross-links fibrin.\n\n**Would be correct if** the question asked which factor **cross-links fibrin**.", "2": "vWF is made by endothelium and megakaryocytes and is not vitamin K-dependent.\n\n**Would be correct if** the question asked about **von Willebrand disease** type 2A (loss of large multimers).", "3": "Antithrombin is not vitamin K-dependent; heparin enhances its activity.\n\n**Would be correct if** the question asked how **heparin** works."}'),
  ('PHS-0206', 'Physiology', 'Blood', 'Haemophilia A', 'easy', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A 4-year-old boy has recurrent painful swollen knees after minor falls. His maternal uncle had the same. PT, platelet count and bleeding time are normal; aPTT is prolonged. What is the diagnosis?', '["von Willebrand disease, autosomal dominant", "Vitamin K deficiency", "Immune thrombocytopenia", "Haemophilia A (factor VIII deficiency), X-linked recessive", "Factor VII deficiency"]', 3, 3, '**Haemophilia A** (factor VIII deficiency) is **X-linked recessive**, so it affects boys through carrier mothers (here the maternal uncle). It causes **deep bleeding**: **haemarthroses**, muscle haematomas, bleeding after surgery. **aPTT is prolonged**, PT and **bleeding time are normal** (platelets work). Haemophilia B (factor IX, Christmas disease) looks the same and needs factor assays to tell apart.

| | Haemophilia A/B | von Willebrand disease | Platelet disorders |
|---|---|---|---|
| Bleeding type | **Deep (joints, muscles)** | Mucosal | **Mucosal, petechiae** |
| Platelets | Normal | Normal | Low or dysfunctional |
| Bleeding time | Normal | **↑** | **↑** |
| aPTT | **↑** | ↑ or normal | Normal |
| PT | Normal | Normal | Normal |

Treatment: **recombinant factor VIII**, **emicizumab**; **desmopressin** for mild haemophilia A (releases VIII and vWF).

> Boy + haemarthrosis + long aPTT only = haemophilia.', '{"0": "vWD causes **mucosal** bleeding with a prolonged **bleeding time** and is usually autosomal dominant.\n\n**Would be correct if** a girl had **heavy periods and nosebleeds** with a long bleeding time.", "1": "Vitamin K deficiency prolongs **PT** first.\n\n**Would be correct if** the **PT** were prolonged, for example in malabsorption or a newborn without vitamin K.", "2": "ITP causes **low platelets** with petechiae and mucosal bleeding.\n\n**Would be correct if** the child had **petechiae** after a viral illness and a very low platelet count.", "4": "Factor VII deficiency prolongs **PT**, not aPTT.\n\n**Would be correct if** **PT** were prolonged with normal aPTT."}'),
  ('PHS-0207', 'Physiology', 'Blood', 'Natural anticoagulants and factor V Leiden', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A 25-year-old woman on the combined pill has a deep vein thrombosis. Her father had a pulmonary embolism. Testing shows that her factor V is resistant to inactivation. Which protein normally inactivates factor Va?', '["Antithrombin", "Tissue plasminogen activator", "Tissue factor pathway inhibitor", "Activated protein C (with protein S)", "Thrombomodulin alone"]', 3, 3, '**Thrombin** bound to endothelial **thrombomodulin** activates **protein C**. **Activated protein C (APC)**, with **protein S** as cofactor, **cleaves factors Va and VIIIa**, switching off clotting. **Factor V Leiden** (Arg506Gln) makes factor Va **resistant to APC**: the commonest inherited thrombophilia in Europeans. The combined pill adds to the risk.

## Natural anticoagulants
| Protein | Action | Deficiency |
|---|---|---|
| **Protein C + S** | **Inactivate Va and VIIIa** | Thrombosis; **warfarin skin necrosis** (protein C falls first) |
| **Antithrombin** | Inactivates **thrombin (IIa), Xa**, IXa, XIa; **heparin** boosts it ~1,000× | Thrombosis; **heparin resistance** |
| TFPI | Inhibits tissue factor-VIIa-Xa | |
| Thrombomodulin | Turns thrombin into a protein C activator | |

> Factor V Leiden: factor Va resists activated protein C.', '{"0": "Antithrombin inactivates **thrombin and Xa**, not mainly Va.\n\n**Would be correct if** the question asked which protein **heparin** enhances.", "1": "tPA converts plasminogen to plasmin to dissolve clots; it does not inactivate Va.\n\n**Would be correct if** the question asked which enzyme **alteplase** mimics.", "2": "TFPI blocks the tissue factor-VIIa complex, early in the extrinsic pathway.\n\n**Would be correct if** the question asked what **limits the initiation** phase of coagulation.", "4": "Thrombomodulin helps activate protein C but does not itself inactivate Va.\n\n**Would be correct if** the question asked which endothelial receptor lets thrombin **activate protein C**."}'),
  ('PHS-0208', 'Physiology', 'Blood', 'Fibrinolysis', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'Which enzyme breaks down fibrin clots, and what product is measured to detect fibrinolysis of cross-linked fibrin?', '["Plasmin; D-dimer", "Thrombin; fibrinogen", "Antithrombin; prothrombin fragment", "Factor XIIIa; fibrin monomer", "tPA; plasminogen"]', 0, 0, '**Tissue plasminogen activator (tPA)** from endothelium, bound to fibrin, converts **plasminogen → plasmin**. **Plasmin** digests fibrin (and fibrinogen). Breakdown of **cross-linked fibrin** (cross-linked by factor XIIIa) releases **D-dimers**, a marker of recent clot formation and breakdown (DVT, PE, DIC).

```flow
Endothelium releases tPA (and urokinase)
Plasminogen → plasmin (on fibrin surface)
Plasmin digests cross-linked fibrin → D-dimer
Inhibitors: PAI-1 (blocks tPA), α2-antiplasmin (blocks plasmin)
```

| Drug | Effect |
|---|---|
| **Alteplase, tenecteplase** (tPA) | Thrombolysis in stroke, MI, massive PE |
| **Tranexamic acid** | Blocks plasminogen binding to fibrin → **antifibrinolytic** (trauma, PPH, menorrhagia) |

D-dimer has high **sensitivity** but low specificity: a **negative** result helps rule out DVT/PE in low-risk patients.

> Plasmin cuts fibrin; D-dimer shows it has happened.', '{"1": "Thrombin **makes** fibrin from fibrinogen.\n\n**Would be correct if** the question asked which enzyme **converts fibrinogen to fibrin**.", "2": "Antithrombin inhibits thrombin; it does not break down fibrin.\n\n**Would be correct if** the question asked which protein **heparin** activates.", "3": "Factor XIIIa **cross-links** fibrin; it does not break it down.\n\n**Would be correct if** the question asked which factor **stabilises** the clot.", "4": "tPA activates plasminogen; it does not digest fibrin itself, and plasminogen is not the breakdown product.\n\n**Would be correct if** the question asked which enzyme **activates plasminogen**."}'),
  ('PHS-0209', 'Physiology', 'Blood', 'ABO transfusion reaction', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'Minutes after a transfusion starts, a patient develops fever, back pain, hypotension and red urine. The unit was group A; the patient is group O. What is the mechanism?', '["Donor IgE antibodies cause anaphylaxis", "Donor leucocytes release cytokines", "Recipient IgG anti-D causes delayed extravascular haemolysis", "Bacterial contamination of the unit", "The patient''s IgM anti-A antibodies bind donor cells and activate complement, causing intravascular haemolysis"]', 0, 4, 'People of **group O** have natural **anti-A and anti-B** antibodies, mainly **IgM** (formed early in life against gut bacteria antigens). Given group A cells, IgM binds and **fixes complement** strongly, causing **intravascular haemolysis**: fever, rigors, **loin/back pain**, hypotension, **haemoglobinuria**, DIC and acute kidney injury. **Stop the transfusion immediately.**

## Transfusion reactions
| Reaction | Timing | Mechanism |
|---|---|---|
| **Acute haemolytic** | **Minutes** | **ABO IgM, complement, intravascular** |
| Febrile non-haemolytic | 1–6 h | Cytokines from donor leucocytes |
| Allergic/anaphylactic | Minutes | IgE (anaphylaxis in **IgA-deficient** recipients) |
| TRALI | < 6 h | Donor anti-HLA/anti-neutrophil antibodies |
| Delayed haemolytic | **3–10 days** | IgG to minor antigens (Kidd, Rh), **extravascular** |

## ABO
| Group | Antigens | Antibodies |
|---|---|---|
| A | A | Anti-B |
| B | B | Anti-A |
| **AB** | A and B | None (**universal recipient** of cells) |
| **O** | None | Anti-A, anti-B (**universal donor** of cells) |

> ABO-incompatible blood → IgM + complement → intravascular haemolysis within minutes.', '{"0": "Anaphylaxis is caused by IgE, often in **IgA-deficient** recipients, without haemolysis.\n\n**Would be correct if** the patient had **wheeze, urticaria and hypotension** without red urine, and IgA deficiency.", "1": "Donor leucocyte cytokines cause **febrile non-haemolytic** reactions: fever without haemolysis.\n\n**Would be correct if** the patient had **fever and chills only** an hour into a transfusion.", "2": "IgG anti-Rh antibodies cause **delayed**, **extravascular** haemolysis days later.\n\n**Would be correct if** jaundice and falling Hb appeared **a week** after transfusion.", "3": "Bacterial contamination (often platelets) causes fever and shock but not this pattern of incompatible ABO groups.\n\n**Would be correct if** the unit was **ABO-compatible** but grew bacteria, typically a **platelet** unit stored at room temperature."}'),
  ('PHS-0210', 'Physiology', 'Blood', 'Rh haemolytic disease of the newborn', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'An Rh-negative woman is having her second baby. Her first child was Rh-positive and she did not receive anti-D. Why is the second Rh-positive baby at risk while the first was not?', '["IgM anti-D from the first pregnancy crosses the placenta", "The second baby has a different ABO group", "After the first delivery she made IgG anti-D, which crosses the placenta in later pregnancies", "Anti-D destroys the placenta", "Anti-Kell antibodies formed in the first pregnancy"]', 2, 2, 'Fetal Rh-positive red cells enter the mother''s circulation mainly at **delivery** (or bleeding events). She becomes **sensitised**, first making IgM, then **IgG anti-D** with memory. In the **next** Rh-positive pregnancy, **IgG crosses the placenta** (FcRn) and destroys fetal red cells: **haemolytic disease of the fetus and newborn** (anaemia, jaundice, kernicterus, **hydrops fetalis**). The first baby is usually unaffected because sensitisation happens late.

**Prevention**: **anti-D immunoglobulin** at 28 weeks and within **72 hours** after delivery or any sensitising event. It clears fetal cells before the mother''s immune system responds.

| | ABO incompatibility | Rh disease |
|---|---|---|
| Mother | Usually **O** | **Rh-negative** |
| First pregnancy affected? | **Yes** (natural IgG anti-A/B in group O) | **Usually no** |
| Severity | Mild | Can be severe |

> Rh disease: IgG anti-D from earlier sensitisation crosses the placenta.', '{"0": "IgM is too large to cross the placenta.\n\n**Would be correct if** the question asked which antibody class appears **first** after sensitisation.", "1": "ABO incompatibility can occur but does not explain why the **second** Rh-positive baby is at risk.\n\n**Would be correct if** a group O mother had a group A baby with **mild jaundice** in her **first** pregnancy.", "3": "Anti-D targets fetal red cells, not the placenta.\n\n**Would be correct if** the question asked about **antiphospholipid** antibodies, which cause placental thrombosis and miscarriage.", "4": "The stem describes Rh D sensitisation after an Rh-positive birth without anti-D; Kell antibodies are a separate cause.\n\n**Would be correct if** the mother''s antibody screen showed **anti-Kell**, which causes fetal anaemia mainly by suppressing red cell production."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0211', 'Physiology', 'Blood', 'Red cell lifespan and destruction', 'easy', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'What is the normal lifespan of a red blood cell, and where are old red cells mainly removed?', '["About 10 days; in the liver", "About 30 days; in the kidney", "About 120 days; in the bone marrow only", "About 120 days; by macrophages in the spleen", "About 7 days; in the lungs"]', 3, 3, 'Red cells live about **120 days**. With age their membranes become less flexible, and **splenic macrophages** (red pulp cords) remove them as they squeeze through the narrow slits into the sinuses. Haem → **biliverdin → bilirubin**; iron is recycled to transferrin; globin → amino acids.

## Blood cell lifespans
| Cell | Lifespan |
|---|---|
| **Red cell** | **~120 days** |
| **Platelet** | **~7–10 days** |
| Neutrophil | ~1 day in blood |
| Memory lymphocyte | Years |

Shortened survival (haemolysis): **reticulocytosis**, raised **unconjugated bilirubin**, **LDH**, low **haptoglobin**. After splenectomy: **Howell-Jolly bodies**, target cells.

> Red cells: 120 days, cleared by splenic macrophages.', '{"0": "10 days is close to a **platelet''s** lifespan.\n\n**Would be correct if** the question asked about **platelets** (7–10 days).", "1": "Red cells are not removed by the kidney, and 30 days is too short.\n\n**Would be correct if** the question asked about red cell survival in **chronic haemolysis** (shortened).", "2": "The marrow makes red cells; the spleen is the main site of removal.\n\n**Would be correct if** the question asked where red cells are **made** in adults.", "4": "7 days and lungs are both wrong for red cells.\n\n**Would be correct if** the question asked about lifespan of **platelets**, some of which are made in the lungs by megakaryocytes."}'),
  ('PHS-0212', 'Physiology', 'Blood', 'Iron studies', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A woman with heavy periods has a microcytic anaemia. Which pattern of iron studies is expected?', '["High ferritin, low serum iron, low TIBC", "High ferritin, high serum iron, high transferrin saturation", "Low ferritin, low serum iron, high TIBC (transferrin), low transferrin saturation", "Normal ferritin, normal iron, normal TIBC", "Low ferritin, high serum iron, low TIBC"]', 2, 2, 'In **iron deficiency**, iron stores (**ferritin**) are empty, **serum iron** is low, and the liver makes more **transferrin**, so **TIBC rises**. **Transferrin saturation** (iron ÷ TIBC) is very low.

## Iron studies
| Condition | Ferritin | Serum iron | TIBC | Saturation |
|---|---|---|---|---|
| **Iron deficiency** | **↓** | ↓ | **↑** | ↓↓ |
| Anaemia of chronic disease | **↑ or normal** | ↓ | **↓** | ↓ |
| Haemochromatosis | ↑↑ | ↑ | ↓ | **↑↑** |
| Thalassaemia trait | Normal | Normal | Normal | Normal |
| Sideroblastic anaemia | ↑ | ↑ | Normal | ↑ |

Ferritin is an **acute-phase protein**: it rises in inflammation, so a "normal" ferritin does not exclude iron deficiency when CRP is high.

> Iron deficiency: ferritin low, TIBC high.', '{"0": "High ferritin with low iron and low TIBC is **anaemia of chronic disease** (hepcidin traps iron).\n\n**Would be correct if** the patient had **rheumatoid arthritis** or chronic infection.", "1": "High ferritin, iron and saturation suggest **iron overload**.\n\n**Would be correct if** the patient had **hereditary haemochromatosis** or many transfusions.", "3": "Normal iron studies with microcytosis suggest **thalassaemia trait**.\n\n**Would be correct if** the MCV were very low with a **normal ferritin** and raised HbA2.", "4": "Low stores cannot give high serum iron.\n\n**Would be correct if** the question asked about a patient who just took an **iron tablet** before testing (transiently high serum iron), though ferritin would still be low and TIBC high."}'),
  ('PHS-0213', 'Physiology', 'Blood', 'Red cell metabolism and G6PD', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A Pakistani boy develops dark urine and jaundice two days after eating fava beans. A blood film shows bite cells and Heinz bodies. Which pathway in red cells is defective, and what does it normally provide?', '["Glycolysis; ATP for the Na+-K+ pump", "Pentose phosphate pathway; NADPH to keep glutathione reduced", "Rapoport-Luebering shunt; 2,3-BPG", "Krebs cycle; NADH", "Methaemoglobin reductase; NADH to reduce Fe3+"]', 1, 1, 'Red cells lack mitochondria and depend on **glycolysis** for ATP and the **pentose phosphate (hexose monophosphate) pathway** for **NADPH**. **G6PD** is the first enzyme of that pathway. NADPH keeps **glutathione reduced**, which neutralises H2O2. In **G6PD deficiency** (X-linked, common in Pakistan and the Middle East), oxidant stress (**fava beans, primaquine, dapsone, sulfonamides, infection**) oxidises Hb into **Heinz bodies**; splenic macrophages remove them, leaving **bite cells**, and intravascular haemolysis causes dark urine.

```flow
Glucose-6-phosphate → G6PD → NADPH
NADPH → glutathione reductase → reduced glutathione (GSH)
GSH + H2O2 → water (glutathione peroxidase)
G6PD deficiency → oxidant damage → Heinz bodies → bite cells, haemolysis
```

## Red cell metabolic pathways
| Pathway | Product | Defect |
|---|---|---|
| Glycolysis | ATP | **Pyruvate kinase** deficiency (extravascular haemolysis) |
| **Pentose phosphate** | **NADPH** | **G6PD** deficiency |
| Rapoport-Luebering | 2,3-BPG | |
| Methaemoglobin reductase | NADH → Fe2+ | Methaemoglobinaemia |

> Fava beans + Heinz bodies + bite cells = G6PD deficiency (no NADPH).', '{"0": "Glycolysis supplies ATP; its main enzyme defect (pyruvate kinase) gives chronic haemolysis without Heinz bodies or oxidant triggers.\n\n**Would be correct if** the child had **chronic** haemolysis with **echinocytes** and low ATP.", "2": "The Rapoport-Luebering shunt makes **2,3-BPG**, which controls O2 affinity.\n\n**Would be correct if** the question asked how red cells adjust **O2 unloading** at altitude.", "3": "Red cells have **no mitochondria**, so no Krebs cycle.\n\n**Would be correct if** the question asked about **reticulocytes** or other cells with mitochondria.", "4": "Methaemoglobin reductase (cytochrome b5 reductase) uses **NADH** to reduce Fe3+; its lack causes **cyanosis** with chocolate-coloured blood, not haemolysis after fava beans.\n\n**Would be correct if** the child had **slate-grey cyanosis** and SpO2 ~85% unresponsive to oxygen."}'),
  ('PHS-0214', 'Physiology', 'Blood', 'Aspirin and platelets', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A patient stops low-dose aspirin before surgery. Why must it be stopped about 7 days beforehand rather than 1 day?', '["Aspirin has a half-life of 7 days", "Aspirin blocks the ADP receptor reversibly", "Aspirin irreversibly acetylates platelet COX-1, and platelets cannot make new enzyme; recovery needs new platelets", "Aspirin destroys megakaryocytes", "Aspirin permanently blocks GpIIb/IIIa"]', 2, 2, '**Aspirin** **irreversibly acetylates COX-1** (serine 530) in platelets, blocking **thromboxane A2** synthesis. Platelets have **no nucleus**, so they cannot make new COX. The effect lasts for the platelet''s **lifespan (~7–10 days)**; normal function returns as new platelets are made (about 10% per day). Aspirin itself is cleared from plasma within hours.

| Antiplatelet | Target | Reversible? |
|---|---|---|
| **Aspirin** | **COX-1 (TXA2)** | **Irreversible** |
| **Clopidogrel**, prasugrel | **P2Y12 (ADP)** | **Irreversible** |
| Ticagrelor | P2Y12 | Reversible |
| Abciximab, tirofiban | GpIIb/IIIa | |
| Dipyridamole | PDE / adenosine uptake | |

Endothelial cells **can** make new COX, so they keep making **prostacyclin (PGI2)**, which is why low-dose aspirin favours anti-aggregation.

> Aspirin kills platelet COX for the platelet''s whole 7–10 day life.', '{"0": "Aspirin''s plasma half-life is minutes to hours; the long effect comes from irreversible enzyme block.\n\n**Would be correct if** the question asked about a drug with a genuinely long half-life, such as **amiodarone** (weeks).", "1": "Aspirin does not act on the ADP receptor.\n\n**Would be correct if** the drug were **ticagrelor** (reversible P2Y12 blocker).", "3": "Aspirin does not destroy megakaryocytes.\n\n**Would be correct if** the question asked about drugs causing **marrow suppression**, such as chemotherapy.", "4": "Aspirin does not act on GpIIb/IIIa.\n\n**Would be correct if** the drug were **abciximab**."}'),
  ('PHS-0215', 'Physiology', 'Blood', 'Plasma proteins and oedema', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A man with liver cirrhosis has ascites and ankle oedema. His serum albumin is 22 g/L. Why does low albumin cause oedema?', '["Albumin provides most plasma oncotic pressure; when it falls, fluid filters out of capillaries", "Albumin carries sodium into cells", "Albumin raises capillary hydrostatic pressure", "Albumin blocks lymph drainage", "Albumin increases capillary permeability"]', 0, 0, '**Albumin** (made by the **liver**) is the most abundant plasma protein and provides about **75–80%** of **plasma oncotic pressure**. When albumin falls (cirrhosis, nephrotic syndrome, malnutrition), oncotic pressure falls, so the **Starling balance** favours **filtration**, and fluid accumulates in tissues and cavities. In cirrhosis, **portal hypertension** and renal Na+ retention (RAAS) add to ascites.

## Plasma proteins
| Protein | Main role |
|---|---|
| **Albumin** | **Oncotic pressure**; carries bilirubin, fatty acids, Ca2+, drugs, hormones |
| Globulins | Immunoglobulins, transport (transferrin, TBG, ceruloplasmin) |
| **Fibrinogen** | Clotting; raises **ESR** |

> Albumin holds water in vessels; low albumin → oedema.', '{"1": "Albumin does not carry Na+ into cells.\n\n**Would be correct if** the question asked which transporter moves Na+ out of cells (Na+-K+ ATPase).", "2": "Albumin affects **oncotic**, not hydrostatic, pressure.\n\n**Would be correct if** the question asked about **heart failure**, where venous and capillary hydrostatic pressure rise.", "3": "Albumin does not block lymphatics.\n\n**Would be correct if** the question asked about **filariasis** or post-surgical lymphoedema.", "4": "Albumin does not increase permeability; inflammation does.\n\n**Would be correct if** the question asked about oedema in **burns or sepsis**."}'),
  ('PHS-0216', 'Physiology', 'Blood', 'ESR', 'easy', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'Why is the erythrocyte sedimentation rate raised in many inflammatory diseases?', '["Inflammation makes red cells smaller", "Inflammation raises the haematocrit", "Inflammation increases plasma albumin", "Inflammation makes red cells sickle", "Raised fibrinogen and immunoglobulins reduce red cell surface charge repulsion, promoting rouleaux"]', 0, 4, 'Red cells carry a negative surface charge (**zeta potential**) and normally repel each other. **Acute-phase proteins** (especially **fibrinogen**) and **immunoglobulins** neutralise this, so red cells stack into **rouleaux**, which sink faster. ESR therefore rises in inflammation, infection, malignancy, **multiple myeloma** (paraprotein), pregnancy, anaemia and older age.

## ESR
| ↑ ESR | ↓ ESR |
|---|---|
| Inflammation, infection (TB), **temporal arteritis**, **polymyalgia** | **Polycythaemia** |
| **Myeloma**, macroglobulinaemia | **Sickle cell** (abnormal shape prevents rouleaux) |
| Pregnancy, anaemia, CKD | Spherocytosis, **hypofibrinogenaemia** |
| Older age, female sex | Heart failure, high WBC |

> Fibrinogen and globulins → rouleaux → faster sedimentation.', '{"0": "Smaller red cells sink more slowly, and inflammation does not mainly change their size.\n\n**Would be correct if** the question asked why **microcytosis** alone does not raise ESR.", "1": "A higher haematocrit **lowers** ESR (crowded cells sink slowly).\n\n**Would be correct if** the question asked why **polycythaemia** gives a low ESR.", "2": "Albumin usually **falls** in inflammation (negative acute-phase protein), and it does not promote rouleaux.\n\n**Would be correct if** the question asked which protein is a **negative** acute-phase reactant.", "3": "Sickled cells **cannot** form rouleaux, so ESR is low in sickle cell disease.\n\n**Would be correct if** the question asked why ESR is **low** in sickle cell disease."}'),
  ('PHS-0217', 'Physiology', 'Blood', 'Spleen and asplenia', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'After a splenectomy for trauma, a man is advised to have pneumococcal, Hib and meningococcal vaccines. Why is he especially vulnerable to these organisms?', '["The spleen''s macrophages and marginal zone B cells clear encapsulated bacteria and make opsonising IgM", "The spleen makes complement C1", "The spleen makes neutrophils in adults", "The spleen is the main source of T cells", "The spleen produces lysozyme for the airways"]', 0, 0, 'The **spleen** filters blood. Its **macrophages** remove opsonised and poorly opsonised bacteria, and **marginal zone B cells** make rapid **IgM** against **polysaccharide capsules** (T-independent). Without a spleen, **encapsulated bacteria** (**S. pneumoniae, H. influenzae type b, N. meningitidis**, also Salmonella and Klebsiella) can cause **overwhelming post-splenectomy infection**.

## After splenectomy
| Finding | Reason |
|---|---|
| **Howell-Jolly bodies** (nuclear remnants) | Not removed |
| Target cells, Pappenheimer bodies | Not removed |
| Raised platelets | Not pooled/removed |
| **Infection with encapsulated bacteria** | Loss of IgM and macrophage clearance |

Prevention: **vaccines** (pneumococcal, Hib, meningococcal, yearly flu) and often **antibiotic prophylaxis**. Functional asplenia: **sickle cell disease** (autosplenectomy).

> No spleen → no fast IgM against capsules → pneumococcus, Hib, meningococcus.', '{"1": "Complement proteins are made mainly by the **liver**.\n\n**Would be correct if** the question asked about **hereditary complement deficiency** (C5–C9 → Neisseria infections).", "2": "In adults, neutrophils are made in the **bone marrow**.\n\n**Would be correct if** the question asked about **extramedullary haematopoiesis** in myelofibrosis.", "3": "T cells mature in the **thymus**.\n\n**Would be correct if** the question asked which organ is absent in **DiGeorge syndrome**.", "4": "Lysozyme is made by airway glands, tears and neutrophils, not the spleen.\n\n**Would be correct if** the question asked about **innate** antibacterial enzymes in tears and saliva."}'),
  ('PHS-0218', 'Physiology', 'Blood', 'Thrombopoietin and platelet production', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'Where is thrombopoietin mainly made, and why do platelet counts often fall in advanced liver cirrhosis?', '["Kidney; low erythropoietin", "Bone marrow; marrow fibrosis only", "Spleen; the spleen stops making platelets", "Liver; less thrombopoietin and splenic pooling from portal hypertension", "Thymus; T cells destroy platelets"]', 3, 3, '**Thrombopoietin (TPO)** is made mainly by **hepatocytes** at a steady rate. It binds the **c-Mpl** receptor on megakaryocytes and platelets. Platelets bind and remove TPO, so free TPO rises when platelets are low. In **cirrhosis**, the liver makes less TPO, and **portal hypertension** causes **splenomegaly** with **pooling** of platelets (normally ~one-third are in the spleen).

```flow
Hepatocytes make TPO (constant)
TPO → c-Mpl on megakaryocytes → platelet production
Platelets mop up TPO (feedback)
Cirrhosis: ↓ TPO + hypersplenism → thrombocytopenia
```

TPO receptor agonists: **romiplostim**, **eltrombopag** (ITP, before procedures in liver disease).

> TPO from the liver; cirrhosis lowers it and the big spleen traps platelets.', '{"0": "The kidney makes **erythropoietin**, which drives red cells, not platelets.\n\n**Would be correct if** the question asked why **anaemia** occurs in CKD.", "1": "Marrow fibrosis can lower platelets, but TPO is made by the liver, and cirrhosis does not cause marrow fibrosis.\n\n**Would be correct if** the patient had **primary myelofibrosis** with teardrop cells.", "2": "The spleen stores and removes platelets but does not make them in adults.\n\n**Would be correct if** the question asked where about **one-third** of platelets are normally **pooled**.", "4": "The thymus is not involved in platelet production.\n\n**Would be correct if** the question asked about **heparin-induced thrombocytopenia** or ITP (antibody-mediated destruction, not T cells or thymus)."}'),
  ('PHS-0219', 'Physiology', 'Blood', 'Haematocrit and viscosity', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A man with polycythaemia vera has a haematocrit of 62%. Why is he at risk of stroke?', '["Raised haematocrit increases blood viscosity, slowing flow and favouring thrombosis", "Raised haematocrit lowers viscosity", "Polycythaemia increases plasma volume only", "Raised red cells lower blood pressure", "High haematocrit reduces O2 content"]', 0, 0, '**Viscosity** of blood rises steeply as **haematocrit** rises above about 50%. By **Poiseuille''s law**, resistance is proportional to viscosity, so flow slows. Slow, thick blood, together with abnormal platelets in polycythaemia vera, increases **arterial and venous thrombosis** (stroke, MI, Budd-Chiari). Target haematocrit in PV: **< 45%** by **venesection**.

## Polycythaemia
| Type | EPO | Cause |
|---|---|---|
| **Primary (PV)** | **Low** | **JAK2 V617F**; also ↑ WBC and platelets, splenomegaly, itch after bathing |
| Secondary, appropriate | **High** | Hypoxia: COPD, altitude, cyanotic heart disease, smoking |
| Secondary, inappropriate | High | Renal cell carcinoma, hepatoma, cerebellar haemangioblastoma |
| Relative | Normal | Dehydration (↓ plasma volume) |

> High haematocrit → high viscosity → sluggish flow → thrombosis.', '{"1": "Viscosity **rises**, not falls, with haematocrit.\n\n**Would be correct if** the patient were **anaemic** (low haematocrit → low viscosity → flow murmurs).", "2": "PV increases **red cell mass**, not only plasma volume.\n\n**Would be correct if** the question asked about **pregnancy**, where plasma volume rises more than red cells.", "3": "Polycythaemia tends to **raise** BP through higher viscosity and volume.\n\n**Would be correct if** the question asked about **haemorrhage** lowering BP.", "4": "A high haematocrit **raises** O2 content, but delivery can fall if flow slows.\n\n**Would be correct if** the question asked about **anaemia**, which lowers O2 content."}'),
  ('PHS-0220', 'Physiology', 'Blood', 'von Willebrand disease', 'moderate', 'Guyton and Hall Textbook of Medical Physiology (blood cells, haemostasis, immunity); Ganong Review of Medical Physiology', 'A 16-year-old girl has heavy periods and frequent nosebleeds. Platelet count is normal, bleeding time (PFA-100) is prolonged, and aPTT is mildly prolonged. Her mother has the same problem. What is the diagnosis and why is aPTT prolonged?', '["Haemophilia A; factor VIII gene on X chromosome", "Glanzmann thrombasthenia; GpIIb/IIIa absent", "von Willebrand disease; vWF normally carries and protects factor VIII", "Immune thrombocytopenia; antibodies to platelets", "Vitamin K deficiency; low factor VII"]', 2, 2, '**von Willebrand disease** is the **commonest inherited bleeding disorder**, usually **autosomal dominant** (type 1). **vWF** has two jobs: it **anchors platelets** to collagen (via GpIb), and it **carries factor VIII** in plasma, protecting it from breakdown. Low vWF causes **mucosal bleeding** (menorrhagia, epistaxis), a prolonged **bleeding time/PFA-100**, and often a mildly prolonged **aPTT** from low factor VIII.

| Test | vWD |
|---|---|
| Platelet count | Normal (low in type 2B) |
| **Bleeding time / PFA-100** | **↑** |
| **aPTT** | **Normal or ↑** (low VIII) |
| PT | Normal |
| Ristocetin cofactor | **↓** (corrected by normal plasma) |

Treatment: **desmopressin** (releases vWF from Weibel-Palade bodies), tranexamic acid, vWF concentrates.

> Mucosal bleeding + long bleeding time + mildly long aPTT in a woman = von Willebrand disease.', '{"0": "Haemophilia A affects mainly **males**, causes **deep** bleeding, and has a **normal** bleeding time.\n\n**Would be correct if** a **boy** had haemarthroses with a long aPTT and normal bleeding time.", "1": "Glanzmann causes mucosal bleeding with a long bleeding time but a **normal aPTT** (factor VIII unaffected) and autosomal recessive inheritance.\n\n**Would be correct if** aggregation to **ADP and collagen** failed and aPTT were normal.", "3": "ITP has a **low platelet count**.\n\n**Would be correct if** platelets were **very low** with petechiae.", "4": "Vitamin K deficiency prolongs **PT**, not bleeding time.\n\n**Would be correct if** the **PT** were long with normal bleeding time."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Blood'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0201' AND 'PHS-0220';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 220) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 220);
