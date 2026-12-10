-- PGET Paper II and FCPS Part 1: Medicine, Haematology, 20 questions (MED-0361 to MED-0380).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0361', 'Medicine', 'Haematology', 'G6PD deficiency', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old Pakistani man develops dark urine, jaundice and fatigue 3 days after starting primaquine for Plasmodium vivax malaria. Hb has fallen from 140 to 88 g/L; blood film shows bite cells and Heinz bodies. What is the most likely underlying cause?', '["Hereditary spherocytosis", "Warm autoimmune haemolytic anaemia", "Glucose-6-phosphate dehydrogenase deficiency", "Pyruvate kinase deficiency", "Paroxysmal nocturnal haemoglobinuria"]', 2, 2, '## G6PD deficiency

```flow
X-linked; common in South Asia, Middle East, Africa, Mediterranean
 -> low NADPH -> low reduced glutathione
 -> OXIDANT STRESS -> haemoglobin denatures (HEINZ BODIES)
 -> spleen removes them (BITE CELLS) -> acute INTRAVASCULAR haemolysis
Triggers: PRIMAQUINE, dapsone, sulfonamides, nitrofurantoin, rasburicase,
 FAVA BEANS, infection, naphthalene (mothballs)
 -> stop trigger, supportive, transfuse if severe
 -> TEST G6PD BEFORE primaquine/tafenoquine (assay may be falsely normal
    during haemolysis: repeat at 3 months)
```

> Key point: haemolysis with bite cells and Heinz bodies after primaquine = G6PD deficiency; test before giving oxidant drugs.', '{"0": "Spherocytosis causes chronic haemolysis with spherocytes, not acute oxidant haemolysis.\n\n**Would be correct if** he had lifelong mild jaundice, splenomegaly, gallstones and spherocytes with a negative DAT.", "1": "Warm AIHA shows spherocytes and a positive direct antiglobulin test.\n\n**Would be correct if** he had a positive DAT (IgG) with SLE or CLL.", "3": "PK deficiency causes chronic haemolysis without Heinz bodies or drug triggers.\n\n**Would be correct if** he had lifelong haemolysis with echinocytes and low PK activity.", "4": "PNH causes haemolysis with thrombosis and pancytopenia, not drug-triggered episodes.\n\n**Would be correct if** he had morning dark urine, Budd-Chiari syndrome and CD55/CD59 deficiency on flow cytometry."}'),
  ('MED-0362', 'Medicine', 'Haematology', 'Hereditary spherocytosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 14-year-old girl has had intermittent jaundice since childhood, and her father had his spleen removed. She has splenomegaly. Hb 102 g/L, reticulocytes 9%, MCHC raised, spherocytes on film and a negative direct antiglobulin test. Ultrasound shows gallstones. What is the definitive investigation and long-term treatment?', '["Direct antiglobulin test; prednisolone", "EMA binding test; consider splenectomy (with cholecystectomy) and vaccinations", "Haemoglobin electrophoresis; regular transfusions", "Bone marrow biopsy; chemotherapy", "G6PD assay; avoid fava beans"]', 1, 1, '## Hereditary spherocytosis (HS)

```flow
Autosomal dominant (75%); ANKYRIN, spectrin, band 3 defects
 -> loss of membrane -> SPHEROCYTES -> trapped in spleen
 -> extravascular haemolysis: jaundice, SPLENOMEGALY, PIGMENT GALLSTONES
 -> raised MCHC, negative DAT
 -> EMA (eosin-5-maleimide) binding test REDUCED (osmotic fragility older test)
 -> folic acid; splenectomy if severe (after age 6),
    vaccinate (pneumococcus, Hib, meningococcus), cholecystectomy if stones
 -> parvovirus B19 -> APLASTIC CRISIS
```

> Key point: familial spherocytic anaemia with negative DAT is hereditary spherocytosis; confirm with EMA binding and consider splenectomy.', '{"0": "The DAT is already negative, excluding autoimmune haemolysis.\n\n**Would be correct if** she had spherocytes with a POSITIVE DAT from warm AIHA.", "2": "Electrophoresis diagnoses haemoglobinopathies such as thalassaemia and sickle cell.\n\n**Would be correct if** she had microcytic anaemia with target cells and high HbA2 or HbF.", "3": "There is no evidence of marrow malignancy.\n\n**Would be correct if** she had blasts on the film with pancytopenia.", "4": "G6PD causes episodic oxidant haemolysis with bite cells, not chronic spherocytosis.\n\n**Would be correct if** she had sudden haemolysis after fava beans with Heinz bodies."}'),
  ('MED-0363', 'Medicine', 'Haematology', 'Anaemia of chronic disease', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old woman with active rheumatoid arthritis has Hb 98 g/L, MCV 80 fL. Ferritin is 260 micrograms/L, serum iron low, total iron-binding capacity low and CRP 45 mg/L. What is the most likely cause of her anaemia?', '["Iron deficiency anaemia", "Beta-thalassaemia trait", "Sideroblastic anaemia", "Anaemia of chronic disease (hepcidin-mediated iron blockade)", "Vitamin B12 deficiency"]', 3, 3, '## Iron studies

| | Iron deficiency | Chronic disease | Thal trait | Sideroblastic |
|---|---|---|---|---|
| Ferritin | LOW | NORMAL/HIGH | Normal | High |
| Serum iron | Low | Low | Normal | High |
| TIBC | HIGH | LOW | Normal | Normal/low |
| Other | - | Raised CRP | High HbA2 | Ring sideroblasts |

```flow
Inflammation (IL-6) -> HEPCIDIN up
 -> blocks ferroportin -> iron trapped in macrophages + less gut absorption
 -> normocytic or mildly microcytic anaemia
 -> treat the underlying disease
```

Ferritin is an acute-phase protein, so iron deficiency can coexist if ferritin is under about 100 with inflammation.

> Key point: low iron with low TIBC and normal or high ferritin in inflammation = anaemia of chronic disease.', '{"0": "Iron deficiency gives LOW ferritin and HIGH TIBC.\n\n**Would be correct if** her ferritin were 8 micrograms/L with high TIBC.", "1": "Thalassaemia trait gives a very low MCV with normal iron studies and raised HbA2.\n\n**Would be correct if** her MCV were 64 fL with Hb 120 and normal ferritin.", "2": "Sideroblastic anaemia has HIGH serum iron and ring sideroblasts in the marrow.\n\n**Would be correct if** she drank heavily or took isoniazid, with high iron and ring sideroblasts.", "4": "B12 deficiency causes macrocytosis.\n\n**Would be correct if** her MCV were 118 fL with hypersegmented neutrophils."}'),
  ('MED-0364', 'Medicine', 'Haematology', 'Folate deficiency', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman with epilepsy on phenytoin is 8 weeks pregnant and tired. Hb is 96 g/L, MCV 112 fL, with hypersegmented neutrophils. B12 is normal and red cell folate is low. Which treatment is right?', '["IM hydroxocobalamin only", "Folic acid 5 mg daily", "Oral iron", "Folic acid 400 micrograms and no other changes", "Blood transfusion"]', 1, 1, '## Macrocytic anaemia

```flow
Megaloblastic (hypersegmented neutrophils):
 -> B12 deficiency (pernicious anaemia, vegan, ileal disease) -> NEURO signs
 -> FOLATE deficiency: poor diet, PREGNANCY, haemolysis,
    drugs (PHENYTOIN, methotrexate, trimethoprim), alcohol, coeliac
Non-megaloblastic: alcohol, liver disease, hypothyroidism, reticulocytosis

Treatment
 -> folate deficiency: FOLIC ACID 5 mg daily
 -> ALWAYS check/treat B12 first (folate alone can precipitate SACD)
 -> pregnancy on antiepileptics, BMI 30+, diabetes, previous NTD: 5 mg dose
```

> Key point: folate-deficient megaloblastic anaemia in a pregnant woman on antiepileptics needs folic acid 5 mg daily, once B12 is confirmed normal.', '{"0": "Her B12 is normal; giving B12 alone does not correct folate deficiency.\n\n**Would be correct if** she had low B12 with intrinsic factor antibodies.", "2": "Iron deficiency causes microcytosis, not a high MCV.\n\n**Would be correct if** her MCV were 70 fL with low ferritin.", "3": "400 micrograms is the routine pregnancy dose; on antiepileptics and with deficiency she needs 5 mg.\n\n**Would be correct if** she were a healthy woman planning pregnancy with no risk factors.", "4": "She is stable; replacing folate corrects the anaemia quickly.\n\n**Would be correct if** she had Hb 55 g/L with heart failure."}'),
  ('MED-0365', 'Medicine', 'Haematology', 'Aplastic anaemia', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old man has bruising, gum bleeding and recurrent infections. Hb 70 g/L, WCC 1.2 x10^9/L (neutrophils 0.3), platelets 12 x10^9/L, reticulocytes very low. There is no splenomegaly or lymphadenopathy, and the film shows no blasts. Bone marrow trephine is hypocellular with fat replacing haematopoietic tissue. He has an HLA-matched sibling. What is the best definitive treatment?', '["Antithymocyte globulin and ciclosporin as first choice despite a matched sibling", "Induction chemotherapy for acute leukaemia", "Splenectomy", "Allogeneic stem cell transplant from his sibling", "Regular transfusions only"]', 3, 3, '## Aplastic anaemia

```flow
Immune T-cell attack on stem cells (most), drugs (chloramphenicol,
 carbamazepine, gold), viruses (hepatitis, EBV), PNH, Fanconi anaemia
 -> PANCYTOPENIA + LOW RETICULOCYTES
 -> NO splenomegaly, no blasts
 -> HYPOCELLULAR FAT-FILLED MARROW (trephine)
 -> severe: neutrophils under 0.5, platelets under 20, retics low
 -> YOUNG with MATCHED SIBLING -> ALLOGENEIC STEM CELL TRANSPLANT
 -> otherwise: ATG + CICLOSPORIN + eltrombopag
 -> supportive: transfusion (irradiated), antimicrobial prophylaxis
```

> Key point: severe aplastic anaemia in a young patient with a matched sibling is treated with allogeneic stem cell transplantation.', '{"0": "Immunosuppression is first-line when there is no matched sibling donor or the patient is older.\n\n**Would be correct if** he were 55 or had no HLA-matched sibling.", "1": "The marrow is empty, not full of blasts.\n\n**Would be correct if** the marrow showed over 20% blasts.", "2": "His spleen is normal and not the cause.\n\n**Would be correct if** he had chronic refractory ITP or hereditary spherocytosis.", "4": "Transfusions alone do not cure severe aplasia and lead to iron overload and alloimmunisation.\n\n**Would be correct if** he had mild aplastic anaemia with stable counts not needing urgent treatment."}'),
  ('MED-0366', 'Medicine', 'Haematology', 'Von Willebrand disease', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 19-year-old woman has heavy periods since menarche, frequent nosebleeds and prolonged bleeding after a dental extraction. Platelet count and PT are normal; APTT is mildly prolonged. Von Willebrand factor antigen and activity are low. She needs a tooth removed next week. What is the best prophylaxis?', '["Platelet transfusion", "Vitamin K", "Fresh frozen plasma routinely", "Desmopressin (DDAVP) with tranexamic acid, after a DDAVP trial", "Recombinant factor IX"]', 3, 3, '## Von Willebrand disease (VWD)

```flow
Commonest inherited bleeding disorder, usually autosomal dominant (type 1)
 -> VWF: platelet ADHESION to collagen + CARRIER of factor VIII
 -> MUCOCUTANEOUS bleeding: menorrhagia, epistaxis, gum and dental bleeding
 -> normal platelet count, normal PT, APTT normal or mildly long (low VIII)
 -> low VWF antigen, VWF activity, factor VIII
 -> type 1: DESMOPRESSIN (releases stored VWF) + TRANEXAMIC ACID
 -> type 3 / DDAVP non-responders: VWF-containing factor VIII concentrate
```

| Bleeding pattern | Defect |
|---|---|
| Mucosal, petechiae, immediate | Platelets / VWF |
| Deep (joints, muscles), delayed | Clotting factors (haemophilia) |

> Key point: type 1 von Willebrand disease is covered for procedures with desmopressin plus tranexamic acid.', '{"0": "Her platelets are normal in number; the problem is VWF.\n\n**Would be correct if** she had severe thrombocytopenia (e.g. under 50) before a procedure.", "1": "Vitamin K corrects deficiency of factors II, VII, IX and X, not VWF.\n\n**Would be correct if** she had a prolonged PT from warfarin or malabsorption.", "2": "FFP contains little VWF and is not a first-line treatment.\n\n**Would be correct if** she had DIC with low fibrinogen and bleeding, or no specific concentrate were available.", "4": "Factor IX treats haemophilia B.\n\n**Would be correct if** a boy had haemarthroses with low factor IX."}'),
  ('MED-0367', 'Medicine', 'Haematology', 'Vitamin K deficiency bleeding of the newborn', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 5-day-old exclusively breastfed baby boy born at home has bleeding from the umbilical stump and blood in the stool. Platelets are normal, PT and APTT are both prolonged. The parents declined vitamin K at birth. What is the treatment?', '["Platelet transfusion", "Factor VIII concentrate", "Desmopressin", "Vitamin K (phytomenadione) IV or IM", "Tranexamic acid alone"]', 3, 3, '## Vitamin K deficiency bleeding (haemorrhagic disease of the newborn)

```flow
Newborns: little vitamin K crosses placenta, sterile gut,
 breast milk low in vitamin K
 -> low factors II, VII, IX, X (+ proteins C and S)
 -> PT and APTT PROLONGED, platelets and fibrinogen normal
 -> early (24 h, maternal drugs: phenytoin, warfarin, rifampicin),
    classic (2 to 7 days), late (2 to 12 weeks, intracranial bleeds)
 -> PREVENTION: vitamin K 1 mg IM at birth
 -> TREATMENT: vitamin K IV, FFP if severe bleeding
```

> Key point: bleeding in a breastfed newborn who missed vitamin K, with long PT and APTT, is treated with vitamin K.', '{"0": "His platelets are normal.\n\n**Would be correct if** he had neonatal alloimmune thrombocytopenia with very low platelets.", "1": "Factor VIII treats haemophilia A, which prolongs APTT only.\n\n**Would be correct if** a baby boy had an isolated long APTT and low factor VIII after circumcision bleeding.", "2": "Desmopressin raises VWF and factor VIII, not vitamin K-dependent factors.\n\n**Would be correct if** an adult had mild haemophilia A or type 1 VWD.", "4": "Tranexamic acid does not replace missing clotting factors.\n\n**Would be correct if** a woman had heavy menstrual bleeding with normal clotting."}'),
  ('MED-0368', 'Medicine', 'Haematology', 'Essential thrombocythaemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old woman has a platelet count of 980 x10^9/L on three occasions over 3 months. Hb and WCC are normal, ferritin and CRP are normal, and there is no splenectomy or infection. She has a JAK2 V617F mutation. She had a TIA last year. What is the best treatment?', '["Aspirin plus cytoreduction with hydroxycarbamide", "No treatment", "Venesection", "Imatinib", "Splenectomy"]', 0, 0, '## Essential thrombocythaemia (ET)

```flow
Persistent platelets over 450 -> exclude REACTIVE causes
 (iron deficiency, infection, inflammation, malignancy, post-splenectomy)
 -> mutations: JAK2 (55%), CALR, MPL
 -> risks: THROMBOSIS (and bleeding when platelets over 1,500)
 -> HIGH RISK (age over 60, previous thrombosis, platelets over 1,500)
    -> ASPIRIN + HYDROXYCARBAMIDE (anagrelide or interferon alternatives)
 -> low risk -> aspirin (or observation)
```

> Key point: high-risk essential thrombocythaemia (over 60 or prior thrombosis) needs aspirin and hydroxycarbamide.', '{"1": "She is high risk (over 60 with a previous TIA).\n\n**Would be correct if** she were 35 with no thrombosis history and platelets under 1,000 (CALR, low risk).", "2": "Venesection lowers red cell mass in polycythaemia vera, not platelets.\n\n**Would be correct if** she had polycythaemia vera with haematocrit over 0.45.", "3": "Imatinib treats CML (BCR-ABL).\n\n**Would be correct if** she had the Philadelphia chromosome with high WCC.", "4": "Splenectomy raises platelets further.\n\n**Would be correct if** she had refractory ITP."}'),
  ('MED-0369', 'Medicine', 'Haematology', 'Primary myelofibrosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old man has fatigue, early satiety and weight loss. His spleen is enlarged to the right iliac fossa. Hb 86 g/L, film shows teardrop red cells, nucleated red cells and myelocytes. Bone marrow aspiration is a ''dry tap''. What will the trephine biopsy most likely show?', '["Marrow fibrosis with abnormal megakaryocytes", "Hypocellular fatty marrow", "Over 20% myeloblasts", "Sheets of plasma cells", "Ring sideroblasts"]', 0, 0, '## Primary myelofibrosis

```flow
Myeloproliferative neoplasm (JAK2, CALR, MPL)
 -> megakaryocytes release growth factors -> MARROW FIBROSIS
 -> haematopoiesis moves to spleen and liver (EXTRAMEDULLARY)
 -> MASSIVE SPLENOMEGALY
 -> LEUCOERYTHROBLASTIC film + TEARDROP CELLS (dacrocytes)
 -> DRY TAP on aspiration -> TREPHINE shows fibrosis
 -> JAK inhibitor (ruxolitinib) for spleen/symptoms;
    allogeneic transplant is the only cure
```

Massive splenomegaly causes: CML, myelofibrosis, visceral leishmaniasis (kala-azar), malaria (hyper-reactive), Gaucher.

> Key point: massive splenomegaly, teardrop cells, leucoerythroblastic film and a dry tap = myelofibrosis.', '{"1": "A hypocellular fatty marrow is aplastic anaemia, with no splenomegaly.\n\n**Would be correct if** he had pancytopenia with low reticulocytes and a normal spleen.", "2": "Over 20% blasts is acute leukaemia.\n\n**Would be correct if** the film showed many blasts with Auer rods.", "3": "Plasma cell sheets are myeloma.\n\n**Would be correct if** he had bone pain, high calcium, renal failure and a paraprotein.", "4": "Ring sideroblasts suggest myelodysplasia or sideroblastic anaemia.\n\n**Would be correct if** he had refractory anaemia with dimorphic red cells and no splenomegaly."}'),
  ('MED-0370', 'Medicine', 'Haematology', 'Monoclonal gammopathy of undetermined significance', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 65-year-old man has an IgG paraprotein of 9 g/L found during tests for back strain. Calcium, creatinine and Hb are normal, and a skeletal survey shows no lytic lesions. Free light chain ratio is normal and bone marrow plasma cells are 5%. What is the best management?', '["Start bortezomib-based chemotherapy", "Autologous stem cell transplant", "Radiotherapy to the spine", "Start prednisolone", "Monitor with periodic paraprotein, blood count, calcium and creatinine"]', 0, 4, '## Plasma cell disorders

| | MGUS | Smouldering myeloma | Myeloma |
|---|---|---|---|
| Paraprotein | Under 30 g/L | 30 or more | Any |
| Marrow plasma cells | Under 10% | 10 to 60% | 10% or more |
| End-organ damage (CRAB) | NONE | NONE | YES |

CRAB = hyperCalcaemia, Renal failure, Anaemia, Bone lesions.

```flow
MGUS -> about 1% per year progress to myeloma, amyloid, lymphoma
 -> MONITOR (frequency by risk), no treatment
```

> Key point: MGUS has a small paraprotein, under 10% marrow plasma cells and no organ damage; it is monitored, not treated.', '{"0": "Chemotherapy is for symptomatic myeloma with CRAB features.\n\n**Would be correct if** he had lytic lesions, raised calcium or renal failure from myeloma.", "1": "Transplant is consolidation for fit patients with active myeloma.\n\n**Would be correct if** he were under 70, fit and had responded to induction for myeloma.", "2": "Radiotherapy treats painful bone lesions or plasmacytoma.\n\n**Would be correct if** he had a solitary plasmacytoma of a vertebra.", "3": "Steroids are part of myeloma treatment, not MGUS.\n\n**Would be correct if** he needed treatment for active myeloma or associated hypercalcaemia."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0371', 'Medicine', 'Haematology', 'Acute haemolytic transfusion reaction', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'Ten minutes into a red cell transfusion, a 60-year-old woman develops fever, rigors, back pain, a feeling of doom and hypotension. Her urine turns dark. A bedside check reveals the unit was labelled for another patient. What is the first action?', '["Slow the transfusion and give paracetamol", "Give chlorphenamine and continue", "Stop the transfusion immediately, keep the line open with saline and resuscitate", "Finish the unit quickly, then investigate", "Give IV furosemide and continue"]', 2, 2, '## Transfusion reactions

| Reaction | Timing | Features | Action |
|---|---|---|---|
| ACUTE HAEMOLYTIC (ABO) | Minutes | Fever, back pain, hypotension, dark urine, DIC | STOP, saline, resuscitate, DAT, report |
| Febrile non-haemolytic | During/after | Mild fever only | Slow/stop, paracetamol |
| Allergic | During | Urticaria only | Antihistamine, continue slowly |
| Anaphylaxis (IgA deficiency) | Minutes | Wheeze, hypotension | Stop, adrenaline |
| TRALI | Within 6 h | Hypoxia, bilateral infiltrates, NO overload | Stop, respiratory support |
| TACO | Within 6 h | Pulmonary oedema, HIGH BP, raised JVP | Stop, diuretic |
| Delayed haemolytic | 5 to 10 days | Falling Hb, jaundice | DAT, antibody screen |

> Key point: suspected ABO-incompatible transfusion: stop at once, keep IV access with saline, resuscitate and report.', '{"0": "Paracetamol and slowing are for mild febrile reactions, not ABO incompatibility with shock.\n\n**Would be correct if** she had an isolated rise in temperature of 1 C with stable observations.", "1": "Antihistamines treat urticaria; continuing incompatible blood is fatal.\n\n**Would be correct if** she had itchy hives only with stable observations.", "3": "Every extra millilitre of incompatible blood worsens haemolysis and DIC.\n\n**Would be correct if** there were no reaction and the check confirmed the right patient.", "4": "Diuretics treat fluid overload (TACO), and continuing is unsafe.\n\n**Would be correct if** she were hypertensive with pulmonary oedema and raised JVP from transfusion overload."}'),
  ('MED-0372', 'Medicine', 'Haematology', 'Transfusion-related acute lung injury', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'Two hours after receiving fresh frozen plasma, a 55-year-old man develops sudden breathlessness, hypoxia and fever. BP is 98/60 mmHg, JVP is not raised, and chest X-ray shows new bilateral infiltrates. Echo shows normal left ventricular function. What is the most likely diagnosis?', '["Transfusion-associated circulatory overload (TACO)", "Transfusion-related acute lung injury (TRALI)", "Anaphylaxis", "Bacterial contamination of the unit", "Delayed haemolytic transfusion reaction"]', 1, 1, '## TRALI versus TACO

| | TRALI | TACO |
|---|---|---|
| Mechanism | Donor anti-HLA/HNA antibodies activate recipient neutrophils in lung | Volume overload |
| Risk products | PLASMA-rich (FFP, platelets) from multiparous women | Any, fast or large volume, elderly, HF, CKD |
| BP | LOW | HIGH |
| JVP | Normal | Raised |
| Fever | Often | Uncommon |
| Echo / BNP | Normal | Raised BNP, LV dysfunction |
| Diuretics | No help (may harm) | Help |

> Key point: hypoxia with bilateral infiltrates, hypotension and normal JVP within 6 hours of plasma = TRALI.', '{"0": "TACO causes hypertension, raised JVP and responds to diuretics.\n\n**Would be correct if** an elderly woman with heart failure became breathless with BP 180/100 and raised JVP after 3 units of blood.", "2": "Anaphylaxis gives wheeze, urticaria and angioedema within minutes, not bilateral infiltrates.\n\n**Would be correct if** an IgA-deficient patient collapsed with wheeze and urticaria minutes after starting.", "3": "Bacterial contamination causes high fever, rigors and septic shock, usually with platelets.\n\n**Would be correct if** he had rigors, temperature 40 C and shock during a platelet transfusion.", "4": "Delayed haemolysis occurs 5 to 10 days later with jaundice, not acute lung injury.\n\n**Would be correct if** his Hb fell with jaundice a week after transfusion."}'),
  ('MED-0373', 'Medicine', 'Haematology', 'Anaphylaxis with IgA deficiency', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old woman with coeliac disease and recurrent sinus infections needs a blood transfusion after a postpartum haemorrhage. She has had anaphylaxis during a previous transfusion. Her serum IgA is undetectable and anti-IgA antibodies are present. What blood products should she receive?', '["Standard red cells with chlorphenamine premedication only", "Washed red cells or red cells from IgA-deficient donors", "Irradiated red cells", "CMV-negative red cells", "No transfusion under any circumstances"]', 1, 1, '## Special blood requirements

| Requirement | Who |
|---|---|
| WASHED / IgA-DEFICIENT products | IgA deficiency with ANTI-IgA antibodies; recurrent severe allergic reactions |
| IRRADIATED (prevent TA-GVHD) | Hodgkin lymphoma, purine analogues (fludarabine), stem cell transplant, intrauterine transfusion, HLA-matched or relative donors |
| CMV-NEGATIVE | Pregnancy (elective), intrauterine transfusion, neonates (leucodepletion covers most others) |

Selective IgA deficiency: commonest primary immunodeficiency; linked to coeliac disease (false-negative IgA-tTG), sinopulmonary infections.

> Key point: IgA-deficient patients with anti-IgA antibodies need washed or IgA-deficient blood to prevent anaphylaxis.', '{"0": "Premedication does not prevent IgA-mediated anaphylaxis.\n\n**Would be correct if** she had had only mild urticarial reactions before.", "2": "Irradiation prevents transfusion-associated graft-versus-host disease, not anaphylaxis.\n\n**Would be correct if** she had Hodgkin lymphoma or had taken fludarabine.", "3": "CMV-negative blood protects the fetus or neonate, not against anaphylaxis.\n\n**Would be correct if** she were still pregnant needing elective transfusion.", "4": "She can be transfused safely with the right products after major haemorrhage.\n\n**Would be correct if** she were a Jehovah''s Witness who refused blood with capacity."}'),
  ('MED-0374', 'Medicine', 'Haematology', 'Paroxysmal nocturnal haemoglobinuria', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old man has dark urine on waking, fatigue and abdominal pain. He recently had a hepatic vein thrombosis. Hb 84 g/L, LDH very high, haptoglobin undetectable, DAT negative, and platelets 95 x10^9/L. Which test confirms the diagnosis?', '["Flow cytometry showing loss of CD55 and CD59 on blood cells", "Direct antiglobulin test", "G6PD assay", "Haemoglobin electrophoresis", "Osmotic fragility test"]', 0, 0, '## Paroxysmal nocturnal haemoglobinuria (PNH)

```flow
Acquired PIGA mutation in a stem cell
 -> no GPI anchor -> loss of CD55 (DAF) and CD59 (MIRL)
 -> complement lyses red cells -> INTRAVASCULAR haemolysis
    (dark urine in the morning, high LDH, haemosiderinuria)
 -> THROMBOSIS at unusual sites (hepatic: Budd-Chiari, mesenteric, cerebral)
 -> cytopenias (overlap with aplastic anaemia)
 -> FLOW CYTOMETRY for CD55/CD59 (FLAER)
 -> treat: complement inhibitors (ECULIZUMAB, ravulizumab);
    meningococcal vaccine first; stem cell transplant
```

> Key point: DAT-negative intravascular haemolysis with unusual-site thrombosis and cytopenia = PNH; confirm by flow cytometry.', '{"1": "The DAT is already negative, ruling out immune haemolysis.\n\n**Would be correct if** autoimmune haemolysis were suspected in a patient with CLL.", "2": "G6PD deficiency causes episodic haemolysis after triggers, not thrombosis or cytopenias.\n\n**Would be correct if** he had haemolysis after primaquine with bite cells.", "3": "Electrophoresis diagnoses haemoglobin variants.\n\n**Would be correct if** he had sickle cell disease or thalassaemia suspected.", "4": "Osmotic fragility tests for hereditary spherocytosis.\n\n**Would be correct if** he had lifelong spherocytic anaemia and splenomegaly."}'),
  ('MED-0375', 'Medicine', 'Haematology', 'Beta-thalassaemia trait versus iron deficiency', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old Pakistani woman has a routine blood count before marriage: Hb 112 g/L, MCV 62 fL, red cell count 5.9 x10^12/L, ferritin 85 micrograms/L. She feels well. What is the next investigation?', '["Haemoglobin electrophoresis or HPLC for HbA2", "Start oral iron for 3 months", "Bone marrow aspiration", "Colonoscopy", "Serum vitamin B12"]', 0, 0, '## Microcytosis with normal ferritin

```flow
MCV very low, Hb only mildly low, RBC count HIGH
 -> Mentzer index (MCV / RBC) under 13 -> THALASSAEMIA TRAIT likely
    (62 / 5.9 = 10.5)
 -> over 13 -> iron deficiency likely
 -> HPLC: HbA2 over 3.5% = BETA-THALASSAEMIA TRAIT
    normal HbA2 + normal iron -> consider alpha trait (DNA testing)
 -> no treatment; do NOT give iron unless deficient
 -> PARTNER SCREENING: two carriers -> 25% risk of thalassaemia major
    -> genetic counselling, prenatal diagnosis
```

Premarital thalassaemia screening is promoted (and in some provinces required) in Pakistan.

> Key point: very low MCV with a high red cell count and normal ferritin suggests thalassaemia trait; confirm with raised HbA2 and screen the partner.', '{"1": "Her ferritin is normal; iron would not help and may cause overload.\n\n**Would be correct if** her ferritin were 6 micrograms/L.", "2": "Marrow examination is not needed for a typical carrier picture.\n\n**Would be correct if** she had unexplained pancytopenia or suspected sideroblastic anaemia.", "3": "There is no iron deficiency to explain, and she is young and well.\n\n**Would be correct if** a 60-year-old had iron deficiency anaemia without an obvious cause.", "4": "B12 deficiency causes macrocytosis, not microcytosis.\n\n**Would be correct if** her MCV were 115 fL."}'),
  ('MED-0376', 'Medicine', 'Haematology', 'Antiphospholipid syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old woman has had a DVT, and now a stroke at 34. She has had two miscarriages after 10 weeks. Lupus anticoagulant and anticardiolipin antibodies are positive on two occasions 12 weeks apart, and her APTT is prolonged. What is the recommended long-term anticoagulant?', '["Rivaroxaban", "Aspirin alone", "Apixaban", "No anticoagulation", "Warfarin (target INR 2 to 3)"]', 0, 4, '## Antiphospholipid syndrome (APS)

```flow
Clinical: venous or ARTERIAL thrombosis, or pregnancy morbidity
 (3+ early losses, 1+ late loss, preterm pre-eclampsia)
 + lab: lupus anticoagulant, anticardiolipin, anti-beta2-glycoprotein I,
   positive TWICE at least 12 weeks apart
 -> PARADOXICAL prolonged APTT in vitro, but thrombosis in vivo
 -> long-term WARFARIN (INR 2 to 3)
 -> DOACs AVOIDED, especially triple-positive or arterial events
    (more clots, TRAPS trial)
 -> pregnancy: LMWH + low-dose aspirin (warfarin is teratogenic)
```

> Key point: thrombotic antiphospholipid syndrome is treated with warfarin, not DOACs.', '{"0": "DOACs had more arterial thrombosis than warfarin in high-risk APS.\n\n**Would be correct if** she had a provoked DVT with no antiphospholipid antibodies.", "1": "Aspirin alone does not prevent recurrent venous or arterial events in thrombotic APS.\n\n**Would be correct if** she had antiphospholipid antibodies with no thrombosis (primary prevention) or obstetric APS plus LMWH in pregnancy.", "2": "Apixaban is not recommended in high-risk APS.\n\n**Would be correct if** she had non-valvular AF without APS.", "3": "Recurrent thrombosis risk is high without anticoagulation.\n\n**Would be correct if** she had transiently positive antibodies once with no clinical events."}'),
  ('MED-0377', 'Medicine', 'Haematology', 'Cancer-associated venous thromboembolism', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old man with metastatic colorectal cancer on chemotherapy has a confirmed proximal DVT. He has no gastrointestinal bleeding, platelets 180 x10^9/L and eGFR 70. What is the recommended treatment?', '["Warfarin for 6 weeks", "Aspirin", "A DOAC (e.g. apixaban) or low molecular weight heparin for at least 6 months", "IVC filter alone", "No treatment because life expectancy is limited"]', 2, 2, '## Cancer-associated thrombosis

```flow
Active cancer + VTE
 -> anticoagulate for at least 6 MONTHS, continue while cancer active
 -> DOAC (apixaban, edoxaban, rivaroxaban) or LMWH
    -> prefer LMWH if luminal GI/urothelial tumour with bleeding risk,
       or drug interactions with chemotherapy
 -> warfarin less effective in cancer
 -> IVC filter only if anticoagulation impossible
```

Trousseau syndrome: migratory superficial thrombophlebitis in occult malignancy (pancreas).

> Key point: cancer-associated VTE is treated with a DOAC or LMWH for at least 6 months, continuing while cancer is active.', '{"0": "Warfarin is less effective and hard to control with chemotherapy, and 6 weeks is too short.\n\n**Would be correct if** he had a distal DVT with a transient trigger and no cancer, where 6 weeks of anticoagulation may suffice in some guidance.", "1": "Aspirin is inadequate for treating established VTE.\n\n**Would be correct if** the question were about extended secondary prevention in a patient who refused anticoagulation.", "3": "Filters are only for patients who cannot be anticoagulated.\n\n**Would be correct if** he had active major bleeding with a proximal DVT.", "4": "VTE treatment reduces PE and death even in advanced cancer.\n\n**Would be correct if** he were in the last days of life and had chosen comfort care only."}'),
  ('MED-0378', 'Medicine', 'Haematology', 'Burkitt lymphoma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 9-year-old boy has a rapidly enlarging abdominal mass over 2 weeks. Biopsy shows sheets of medium-sized lymphocytes with a ''starry sky'' appearance and nearly 100% Ki-67. Before chemotherapy, potassium 5.4, urate 0.65 mmol/L and phosphate high. Which translocation is typical, and what complication must be prevented?', '["t(9;22) BCR-ABL; leucostasis", "t(14;18) BCL2; hypercalcaemia", "t(8;14) MYC; tumour lysis syndrome", "t(15;17) PML-RARA; DIC", "t(11;14) cyclin D1; spinal cord compression"]', 2, 2, '## Lymphoma and leukaemia translocations

| Translocation | Gene | Disease |
|---|---|---|
| t(8;14) | MYC | BURKITT |
| t(14;18) | BCL2 | Follicular lymphoma |
| t(11;14) | Cyclin D1 | Mantle cell lymphoma |
| t(9;22) | BCR-ABL | CML (and some ALL) |
| t(15;17) | PML-RARA | Acute promyelocytic leukaemia |

```flow
Burkitt: endemic (Africa, EBV, jaw) / sporadic (abdomen, ileocaecal) / HIV
 -> fastest-growing human tumour
 -> STARRY SKY (macrophages among tumour cells)
 -> TUMOUR LYSIS SYNDROME: high K, PO4, urate; low Ca; AKI
 -> IV fluids + RASBURICASE (or allopurinol) before chemo
```

> Key point: Burkitt lymphoma (MYC, t(8;14)) carries the highest risk of tumour lysis syndrome; prevent it with fluids and rasburicase.', '{"0": "BCR-ABL defines CML; leucostasis occurs with very high white counts.\n\n**Would be correct if** a 50-year-old had massive splenomegaly and WCC 250 x10^9/L.", "1": "t(14;18) is follicular lymphoma, an indolent disease of older adults.\n\n**Would be correct if** a 60-year-old had painless widespread lymphadenopathy for years.", "3": "PML-RARA defines acute promyelocytic leukaemia, which presents with DIC.\n\n**Would be correct if** a young adult had bleeding, low fibrinogen and Auer rods.", "4": "Cyclin D1 translocation is mantle cell lymphoma (and some myeloma).\n\n**Would be correct if** an older man had lymphadenopathy, splenomegaly and bowel polyps (lymphomatous polyposis)."}'),
  ('MED-0379', 'Medicine', 'Haematology', 'Childhood acute lymphoblastic leukaemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 4-year-old boy with Down syndrome has 3 weeks of pallor, bruising, bone pain and fever. He has hepatosplenomegaly and lymphadenopathy. Hb 68 g/L, platelets 22 x10^9/L, WCC 30 x10^9/L, and flow cytometry confirms precursor B-cell ALL. Philadelphia chromosome is negative. Besides systemic chemotherapy, which part of treatment is essential to prevent relapse?', '["Splenectomy", "Radiotherapy to all lymph node areas", "Imatinib", "Allogeneic stem cell transplant in first remission for every child", "CNS-directed therapy with intrathecal chemotherapy"]', 0, 4, '## Acute lymphoblastic leukaemia in children

```flow
Commonest childhood cancer, peak 2 to 5 years
 -> risk factors: DOWN SYNDROME, radiation
 -> marrow failure (anaemia, bleeding, infection), bone pain,
    hepatosplenomegaly, lymph nodes
 -> SANCTUARY SITES: CNS and testes (drugs penetrate poorly)
 -> induction -> consolidation with INTRATHECAL methotrexate (CNS)
    -> maintenance for 2 to 3 years
 -> cure about 90%
```

| Good prognosis | Poor prognosis |
|---|---|
| Age 1 to 10, WCC under 50 | Under 1 or over 10, WCC 50 or more |
| Hyperdiploidy, ETV6-RUNX1 | Philadelphia t(9;22), KMT2A |
| MRD negative after induction | MRD positive |

> Key point: every child with ALL needs CNS-directed intrathecal therapy, because the CNS is a sanctuary site for relapse.', '{"0": "Splenectomy does not treat leukaemia and adds infection risk.\n\n**Would be correct if** a child had chronic ITP failing medical therapy.", "1": "Extended-field nodal radiotherapy is not part of modern ALL treatment.\n\n**Would be correct if** an adult had early-stage Hodgkin lymphoma needing involved-site radiotherapy with chemotherapy.", "2": "Imatinib targets BCR-ABL, which he does not have.\n\n**Would be correct if** he had Philadelphia-positive ALL.", "3": "Transplant in first remission is kept for high-risk disease.\n\n**Would be correct if** he had persistent minimal residual disease after induction or relapsed ALL."}'),
  ('MED-0380', 'Medicine', 'Haematology', 'Waldenstrom macroglobulinaemia', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old man has headaches, blurred vision and nosebleeds. Retinal veins are dilated and tortuous with haemorrhages. He has lymphadenopathy and splenomegaly. There is an IgM paraprotein of 52 g/L, and bone survey is normal. What is the immediate treatment for his symptoms?', '["Blood transfusion", "High-dose IV fluids alone", "Radiotherapy to the spleen", "IV bisphosphonate", "Plasmapheresis (plasma exchange)"]', 0, 4, '## Waldenstrom macroglobulinaemia

```flow
Lymphoplasmacytic lymphoma secreting IgM (MYD88 L265P)
 -> IgM is large pentamer -> HYPERVISCOSITY
    (headache, visual blur, "sausage" retinal veins, bleeding, confusion, HF)
 -> lymphadenopathy, splenomegaly, cold agglutinins, neuropathy
 -> NO lytic bone lesions (unlike myeloma)
 -> HYPERVISCOSITY = EMERGENCY -> PLASMAPHERESIS
 -> then chemo-immunotherapy (rituximab-based) or BTK inhibitor
```

Avoid transfusing before plasmapheresis, which raises viscosity further.

> Key point: symptomatic hyperviscosity from IgM paraprotein is treated urgently with plasmapheresis.', '{"0": "Transfusion increases viscosity and can precipitate heart failure.\n\n**Would be correct if** he had severe symptomatic anaemia after viscosity was reduced.", "1": "Fluids help a little but do not remove IgM.\n\n**Would be correct if** he had hypercalcaemia or dehydration in myeloma.", "2": "Splenic radiotherapy is for painful splenomegaly, not hyperviscosity.\n\n**Would be correct if** he had symptomatic massive splenomegaly unfit for other therapy.", "3": "Bisphosphonates treat hypercalcaemia and bone disease in myeloma.\n\n**Would be correct if** he had myeloma with lytic lesions and high calcium."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0361' AND 'MED-0380';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 380) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 380);
