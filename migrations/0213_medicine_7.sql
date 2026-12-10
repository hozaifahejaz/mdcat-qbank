-- PGET Paper II and FCPS Part 1: Medicine, Haematology, 20 questions (MED-0121 to MED-0140).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0121', 'Medicine', 'Haematology', 'Iron deficiency anaemia', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old woman with heavy periods is tired. Haemoglobin is 8.6 g/dL, MCV 68 fL, ferritin 6 microgram/L. Coeliac serology is negative. She has no GI symptoms. She is started on ferrous sulfate. When should the haemoglobin be rechecked, and what rise is expected?', '["After 48 hours, expecting normal haemoglobin", "After 6 months only", "No recheck is needed if symptoms improve", "After 2 to 4 weeks, expecting a rise of about 2 g/dL in 3 to 4 weeks", "After 1 week, expecting a rise of 5 g/dL"]', 3, 3, '## Iron deficiency: treat and monitor

```flow
Microcytic anaemia + LOW FERRITIN (under 15 to 30) = iron deficiency
   -> find the CAUSE: menorrhagia, GI loss (endoscopy if men or
      postmenopausal women), coeliac, poor diet, hookworm
   -> ORAL IRON: ferrous sulfate 200 mg once daily or ALTERNATE days
      (better absorbed: hepcidin rises after each dose)
   -> RECHECK Hb at 2 to 4 weeks: expect about 2 g/dL rise in 3 to 4 weeks
      (reticulocytes peak at 7 to 10 days)
   -> continue for 3 months AFTER Hb normalises to replenish stores
   -> IV iron if: intolerance, malabsorption, ongoing losses,
      late pregnancy, CKD, pre-surgery
```

| Microcytic causes | Ferritin | Clue |
|---|---|---|
| Iron deficiency | LOW | High RDW |
| Thalassaemia trait | Normal/high | Very low MCV for Hb, Mentzer index under 13 |
| Anaemia of chronic disease | Normal/high | Low TIBC |
| Sideroblastic | High | Ring sideroblasts |

> Key point: in iron deficiency, recheck haemoglobin 2 to 4 weeks after starting iron; a 2 g/dL rise in 3 to 4 weeks shows response, then continue iron for 3 months.', '{"0": "Haemoglobin rises slowly, about 1 g/dL a week at best; it will not be normal in 48 hours.\n\n**Would be correct if** she received a red cell transfusion, when Hb rises about 1 g/dL per unit within a day.", "1": "Waiting 6 months misses non-response, non-adherence or ongoing loss.\n\n**Would be correct if** the question were about checking ferritin AFTER completing treatment to confirm stores have been replenished.", "2": "Symptoms are unreliable; haemoglobin must show a response, or the cause and adherence need review.\n\n**Would be correct if** she had iron deficiency WITHOUT anaemia (normal Hb, low ferritin), where a symptom review and a ferritin check at the end of the course are enough.", "4": "A 5 g/dL rise in a week is impossible with oral iron.\n\n**Would be correct if** she had been transfused 2 to 3 units of red cells."}'),
  ('MED-0122', 'Medicine', 'Haematology', 'Pernicious anaemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 60-year-old woman with vitiligo and hypothyroidism has tiredness and tingling in her feet. Haemoglobin is 8.2 g/dL, MCV 118 fL, B12 is low and folate is also low. Intrinsic factor antibodies are positive. What is the correct treatment order?', '["Start folic acid first and add B12 after 4 weeks", "Oral B12 alone", "Transfuse 2 units to correct the anaemia", "Start IM hydroxocobalamin first (or at the same time), then folic acid", "Folic acid alone"]', 3, 3, '## Megaloblastic anaemia

```flow
Pernicious anaemia: autoantibodies to PARIETAL cells / INTRINSIC FACTOR
   -> no B12 absorption in terminal ileum
   -> megaloblastic anaemia, hypersegmented neutrophils, glossitis
   -> NEUROLOGY: subacute combined degeneration (dorsal columns +
      corticospinal tracts), neuropathy, dementia
   => IM HYDROXOCOBALAMIN 1 mg:
      no neurology: 3 times a week for 2 weeks, then every 3 months
      neurology: alternate days until no further improvement, then every 2 months
   => if B12 and folate BOTH low: give B12 FIRST (or together)
      folate alone can PRECIPITATE subacute combined degeneration
   => watch for HYPOKALAEMIA in the first days (rapid erythropoiesis)
   => lifelong; gastric cancer risk raised
```

Associations: other autoimmune disease (thyroid, vitiligo, type 1 diabetes).

> Key point: when B12 and folate are both low, replace B12 first or together, because folate alone can precipitate subacute combined degeneration of the cord.', '{"0": "Folate first can correct the blood picture while the neurological damage from B12 deficiency progresses.\n\n**Would be correct if** B12 were normal and only folate deficient, as in alcohol excess or pregnancy.", "1": "Oral B12 is absorbed poorly without intrinsic factor (only about 1% passively), so IM is standard, especially with neurology.\n\n**Would be correct if** this were dietary B12 deficiency in a vegan with normal absorption and no neurological signs.", "2": "She is stable; transfusion risks circulatory overload in severe chronic anaemia and does not treat the cause.\n\n**Would be correct if** she had heart failure or angina from very severe anaemia (e.g. Hb under 6), given slowly with diuretic cover.", "4": "Folic acid alone can worsen the neurological lesion of B12 deficiency.\n\n**Would be correct if** she had isolated folate deficiency with a normal B12, as in methotrexate therapy or pregnancy."}'),
  ('MED-0123', 'Medicine', 'Haematology', 'Warm autoimmune haemolytic anaemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman with SLE has jaundice and tiredness. Haemoglobin is 7.1 g/dL, reticulocytes 12%, unconjugated bilirubin and LDH are raised, haptoglobin is undetectable and the film shows spherocytes. Direct antiglobulin test is positive for IgG. What is the first-line treatment?', '["Splenectomy", "Prednisolone 1 mg/kg daily", "Rituximab alone as first-line", "Keep her warm and avoid cold exposure", "Plasma exchange"]', 1, 1, '## Autoimmune haemolytic anaemia

| | WARM | COLD |
|---|---|---|
| Antibody | IgG | IgM (complement) |
| Temperature | 37 °C | Under 37 °C (agglutinates in cold) |
| DAT | IgG +/- C3 | C3 only |
| Causes | Idiopathic, SLE, CLL, lymphoma, methyldopa | Mycoplasma, EBV, lymphoma |
| Site of destruction | SPLEEN (extravascular): spherocytes | Liver/intravascular |
| Treatment | STEROIDS -> rituximab -> splenectomy | Avoid cold, rituximab; steroids don''t work |

```flow
Haemolysis: high retics, unconjugated bilirubin, LDH, low haptoglobin
   -> DAT positive -> autoimmune
   -> warm (IgG) -> PREDNISOLONE 1 mg/kg (response in 2 to 3 weeks)
      + folic acid; treat cause; VTE prophylaxis
   -> relapse/refractory -> RITUXIMAB -> splenectomy
```

> Key point: warm (IgG) autoimmune haemolytic anaemia is treated first with prednisolone; cold agglutinin disease is managed by avoiding cold and with rituximab.', '{"0": "Splenectomy is third-line for steroid- and rituximab-refractory disease.\n\n**Would be correct if** she relapsed despite steroids and rituximab, or this were hereditary spherocytosis with severe haemolysis.", "2": "Rituximab is second-line (or added early in severe cases), not routine first-line alone.\n\n**Would be correct if** this were cold agglutinin disease, where rituximab is the main drug treatment, or warm AIHA relapsing after steroids.", "3": "Avoiding cold is for cold agglutinin disease (IgM, C3-only DAT).\n\n**Would be correct if** an elderly patient with Mycoplasma pneumonia had acrocyanosis and a C3-only DAT.", "4": "Plasma exchange has little role in warm AIHA because IgG is largely extravascular.\n\n**Would be correct if** she had thrombotic thrombocytopenic purpura with schistocytes and low platelets."}'),
  ('MED-0124', 'Medicine', 'Haematology', 'Sickle cell crisis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 19-year-old man with sickle cell disease has severe chest pain, fever 38.4 °C, cough and an oxygen saturation of 89% on air. Chest X-ray shows a new right lower zone infiltrate. Haemoglobin has fallen from 8.4 to 6.2 g/dL. What is the most important specific treatment in addition to analgesia, oxygen, fluids and antibiotics?', '["IV furosemide", "Long-term hydroxycarbamide alone, started today", "Blood transfusion (top-up or exchange)", "High-dose prednisolone", "Restrict analgesia to avoid respiratory depression"]', 2, 2, '## Acute chest syndrome

```flow
Sickle cell disease + new pulmonary infiltrate + one of:
   chest pain, fever, cough, tachypnoea, hypoxia
   (infection, fat embolism, in-situ sickling; often follows a pain crisis)
   => OXYGEN to saturation over 95%
   => ANALGESIA (opioids titrated) + incentive spirometry
   => IV fluids (avoid overload)
   => ANTIBIOTICS: cephalosporin + macrolide (atypicals)
   => TRANSFUSION: top-up if Hb falling;
      EXCHANGE transfusion if severe/worsening hypoxia (target HbS under 30%)
   => escalate early: leading cause of death in adults with SCD
```

| Other crises | Key treatment |
|---|---|
| Vaso-occlusive pain | Opioids within 30 min, fluids |
| Splenic sequestration (children) | Transfusion |
| Aplastic (parvovirus B19) | Transfusion; low reticulocytes |
| Stroke | Exchange transfusion |

Long term: HYDROXYCARBAMIDE (raises HbF), penicillin V, vaccines, folic acid.

> Key point: acute chest syndrome is a sickle emergency treated with oxygen, analgesia, antibiotics and transfusion, exchange transfusion if severe.', '{"0": "Diuretics have no role unless fluid overloaded and may cause dehydration, which promotes sickling.\n\n**Would be correct if** he developed pulmonary oedema from over-transfusion or excessive IV fluids.", "1": "Hydroxycarbamide reduces future crises over months; it does not treat an acute chest syndrome today.\n\n**Would be correct if** after recovery he were being started on long-term prevention for recurrent crises.", "3": "Steroids may reduce hospital stay but increase rebound pain crises and are not standard.\n\n**Would be correct if** he had severe asthma exacerbation alongside, or a different steroid-responsive lung disease.", "4": "Under-treating pain causes splinting and hypoventilation, which worsens acute chest syndrome.\n\n**Would be correct if** he were already drowsy with a low respiratory rate from opioid toxicity, needing a dose reduction or naloxone."}'),
  ('MED-0125', 'Medicine', 'Haematology', 'Beta-thalassaemia major', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 7-year-old boy in Pakistan with beta-thalassaemia major receives transfusions every 3 to 4 weeks. Ferritin is 3,200 microgram/L. He has no cardiac symptoms. What is the most important additional treatment?', '["Oral iron supplements", "Stop transfusions to reduce iron load", "Vitamin C 1 g daily alone", "Venesection", "Iron chelation therapy (e.g. deferasirox or desferrioxamine)"]', 0, 4, '## Beta-thalassaemia major

```flow
No/very little beta-globin -> excess alpha chains precipitate
   -> ineffective erythropoiesis + haemolysis
   -> severe anaemia from 6 months (HbF falls)
   -> marrow expansion: frontal bossing, maxillary hyperplasia,
      "hair-on-end" skull; hepatosplenomegaly
   => REGULAR TRANSFUSION (pre-transfusion Hb 9.5 to 10.5)
   => IRON OVERLOAD (no iron excretion pathway):
      heart (cardiomyopathy: leading cause of death), liver, endocrine
      (diabetes, hypogonadism, hypothyroidism, short stature)
   => CHELATION once ferritin over 1,000 or after 10 to 20 transfusions:
      deferasirox (oral), desferrioxamine (SC infusion), deferiprone
   => monitor: ferritin, cardiac T2* MRI, liver iron
   => cure: HSCT from matched sibling; screening + counselling
      (premarital/antenatal) in carriers
```

> Key point: transfusion-dependent thalassaemia needs iron chelation once ferritin exceeds about 1,000, because iron overload causes the cardiac deaths.', '{"0": "He is already iron overloaded; extra iron is harmful.\n\n**Would be correct if** a child with a microcytic anaemia had iron deficiency with low ferritin (always check before giving iron to a thalassaemia carrier).", "1": "Stopping transfusion leads to severe anaemia, growth failure and bone deformity.\n\n**Would be correct if** this were thalassaemia intermedia with acceptable Hb, where transfusions are given only intermittently.", "2": "Vitamin C increases iron absorption and toxicity if given without chelation.\n\n**Would be correct if** given in a small dose WITH desferrioxamine to enhance iron excretion in a vitamin C-deficient patient.", "3": "Venesection removes iron but he is anaemic and cannot lose blood.\n\n**Would be correct if** he had hereditary haemochromatosis with normal haemoglobin."}'),
  ('MED-0126', 'Medicine', 'Haematology', 'Immune thrombocytopenia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman has a petechial rash on her legs and gum bleeding. Platelets are 12 x 10^9/L; haemoglobin, white cells, clotting and the blood film are otherwise normal. She takes no medicines and has no splenomegaly. HIV and hepatitis C tests are negative. What is the first-line treatment?', '["Platelet transfusion alone", "Immediate splenectomy", "Observation only, recheck in 3 months", "Prednisolone (or dexamethasone), with IVIG added if bleeding is significant", "Plasma exchange"]', 3, 3, '## Immune thrombocytopenia (ITP)

```flow
Isolated low platelets, otherwise normal count and film
   -> exclude: drugs, HIV, HCV, H. pylori, SLE, CLL, pregnancy, pseudothrombocytopenia
   -> antibodies against GPIIb/IIIa -> splenic destruction
   => treat if platelets under 20 to 30 OR bleeding:
      1st: steroids (prednisolone 1 mg/kg or dexamethasone 40 mg x 4 days)
           + IVIG if bleeding or rapid rise needed (e.g. before surgery)
      2nd: thrombopoietin receptor agonists (eltrombopag, romiplostim),
           rituximab, fostamatinib, splenectomy (after 12 months)
   => platelet transfusion only for life-threatening bleeding (with IVIG/steroids)
```

| Children | Adults |
|---|---|
| Acute, post-viral, 80% resolve | Chronic, women |
| Usually observe | Usually treat if under 30 |

> Key point: adult ITP with platelets under 30 or bleeding is treated with steroids, adding IVIG for significant bleeding; transfused platelets are rapidly destroyed.', '{"0": "Transfused platelets are destroyed within hours by the same antibodies.\n\n**Would be correct if** she had life-threatening bleeding such as intracranial haemorrhage, given together with IVIG and steroids.", "1": "Splenectomy is reserved for chronic refractory ITP, usually after 12 months.\n\n**Would be correct if** she had chronic ITP failing steroids, TPO agonists and rituximab.", "2": "Platelets of 12 with mucosal bleeding need treatment.\n\n**Would be correct if** a 5-year-old had a post-viral ITP with only skin bruising (dry purpura), which usually resolves on its own.", "4": "Plasma exchange is for TTP, not ITP.\n\n**Would be correct if** she also had microangiopathic haemolysis (schistocytes), fever, confusion and low ADAMTS13."}'),
  ('MED-0127', 'Medicine', 'Haematology', 'Thrombotic thrombocytopenic purpura', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old woman is confused with a headache and fever. Platelets are 18 x 10^9/L, haemoglobin 7.8 g/dL with many schistocytes, LDH high, reticulocytes raised, creatinine slightly raised, and PT and APTT normal. What is the most urgent treatment?', '["Platelet transfusion", "Heparin infusion", "Antibiotics and observe", "IVIG alone", "Plasma exchange with steroids (and caplacizumab), started urgently"]', 0, 4, '## Microangiopathic haemolytic anaemia (MAHA)

| | TTP | HUS | DIC |
|---|---|---|---|
| Cause | LOW ADAMTS13 (autoantibody) -> ultra-large vWF multimers | Shiga toxin (E. coli O157), or complement (atypical) | Sepsis, trauma, APL, obstetric |
| Main organs | BRAIN, fever | KIDNEY | Everywhere, bleeding |
| PT/APTT | NORMAL | Normal | PROLONGED, low fibrinogen |

```flow
Low platelets + MAHA (schistocytes) + normal clotting
   -> think TTP (PLASMIC score) -> ADAMTS13 sample but DO NOT WAIT
   => urgent PLASMA EXCHANGE (removes antibody, replaces ADAMTS13)
      + methylprednisolone + CAPLACIZUMAB (anti-vWF) + rituximab
   => AVOID PLATELET TRANSFUSION (can fuel thrombosis) unless
      life-threatening bleeding
   untreated mortality about 90%; treated about 10 to 20%
```

> Key point: TTP (MAHA, low platelets, normal clotting, neurological signs) needs urgent plasma exchange; platelet transfusion is avoided.', '{"0": "Platelet transfusion may worsen microthrombosis in TTP.\n\n**Would be correct if** she had life-threatening bleeding, or this were bone marrow failure with platelets under 10 and no consumptive process.", "1": "Heparin does not treat ADAMTS13 deficiency and increases bleeding risk.\n\n**Would be correct if** she had a venous thromboembolism with normal platelets.", "2": "Delay is fatal; fever here is part of TTP, not simple infection.\n\n**Would be correct if** this were a febrile illness without MAHA and with a normal platelet count.", "3": "IVIG is the treatment for ITP, which has no schistocytes or haemolysis.\n\n**Would be correct if** she had isolated thrombocytopenia with a normal film (ITP)."}'),
  ('MED-0128', 'Medicine', 'Haematology', 'Heparin-induced thrombocytopenia', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old man is on treatment-dose unfractionated heparin after cardiac surgery. On day 7 his platelets fall from 230 to 85 x 10^9/L and he develops a new DVT in his left leg. What is the correct management?', '["Switch to enoxaparin", "Stop heparin and give no anticoagulation because platelets are low", "Stop all heparin and start a non-heparin anticoagulant such as argatroban", "Transfuse platelets and continue heparin", "Start warfarin immediately as the only anticoagulant"]', 2, 2, '## HIT: a THROMBOTIC, not bleeding, disorder

```flow
Heparin + PF4 -> IgG antibodies -> activate platelets via Fc receptors
   -> platelets FALL by over 50% (rarely under 20)
   -> 5 to 10 days after starting (earlier if recent exposure)
   -> VENOUS and ARTERIAL THROMBOSIS, skin necrosis at injection sites
   4T score: Thrombocytopenia, Timing, Thrombosis, oTher causes
   => STOP ALL HEPARIN (including flushes; LMWH cross-reacts)
   => start NON-HEPARIN anticoagulant: argatroban, bivalirudin,
      fondaparinux, or a DOAC
   => send anti-PF4 antibodies (+ functional assay)
   => WARFARIN only after platelets recover over 150
      (early warfarin -> protein C falls -> venous limb gangrene)
```

> Key point: HIT causes thrombosis; stop all heparin and start a non-heparin anticoagulant such as argatroban; delay warfarin until platelets recover.', '{"0": "LMWH cross-reacts with HIT antibodies in most patients.\n\n**Would be correct if** platelets had fallen for another reason (e.g. sepsis) and anti-PF4 antibodies were negative, needing ongoing VTE treatment.", "1": "HIT is prothrombotic; stopping anticoagulation leaves a high risk of new thrombosis even without a clot.\n\n**Would be correct if** he had active major bleeding, when a non-heparin anticoagulant would be withheld temporarily.", "3": "Platelets can fuel thrombosis in HIT, and continuing heparin is the main error.\n\n**Would be correct if** he had a dilutional thrombocytopenia with bleeding after major transfusion, unrelated to HIT.", "4": "Warfarin alone early in HIT causes venous limb gangrene through protein C depletion.\n\n**Would be correct if** his platelets had recovered over 150 while on argatroban, overlapping for at least 5 days."}'),
  ('MED-0129', 'Medicine', 'Haematology', 'Disseminated intravascular coagulation', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man with Gram-negative septic shock is oozing from cannula sites. Platelets are 32 x 10^9/L, PT and APTT are prolonged, fibrinogen is 0.8 g/L and D-dimer very high. The film shows schistocytes. What is the cornerstone of management?', '["Platelets and FFP routinely to normalise numbers even without bleeding", "Treat the underlying sepsis, with platelets, FFP and cryoprecipitate given for active bleeding", "Tranexamic acid infusion", "Plasma exchange", "Full-dose heparin in all bleeding patients"]', 1, 1, '## DIC

```flow
Trigger: SEPSIS, trauma, obstetric (abruption, amniotic fluid embolism),
         malignancy (APL, mucin adenocarcinoma), snake bites
   -> tissue factor release -> widespread thrombin generation
   -> microthrombi (organ failure) + CONSUMPTION of platelets and factors
   -> BLEEDING + fibrinolysis
   Lab: low platelets, prolonged PT/APTT, LOW FIBRINOGEN, high D-dimer,
        schistocytes
   => TREAT THE CAUSE (antibiotics, source control, deliver baby)
   => BLEEDING or procedure:
      platelets if under 50, FFP for prolonged PT/APTT,
      CRYOPRECIPITATE/fibrinogen if fibrinogen under 1.5
   => thrombosis-predominant (e.g. purpura fulminans, cancer): heparin
```

> Key point: in DIC the cornerstone is treating the cause; blood products are given for bleeding, not to correct numbers alone.', '{"0": "Blood products without bleeding do not improve outcome and may ''fuel the fire''.\n\n**Would be correct if** he were about to have an invasive procedure such as a central line or surgery.", "2": "Antifibrinolytics are generally avoided in DIC because they may worsen thrombosis.\n\n**Would be correct if** this were trauma within 3 hours or postpartum haemorrhage with hyperfibrinolysis, or acute promyelocytic leukaemia in selected cases.", "3": "Plasma exchange is for TTP, which has normal clotting tests.\n\n**Would be correct if** he had MAHA with low platelets, normal PT/APTT and low ADAMTS13.", "4": "Heparin worsens bleeding in bleeding-dominant DIC.\n\n**Would be correct if** DIC were thrombosis-predominant without bleeding, as in purpura fulminans or chronic cancer-associated DIC."}'),
  ('MED-0130', 'Medicine', 'Haematology', 'Warfarin over-anticoagulation', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 72-year-old woman on warfarin for atrial fibrillation falls and develops an acute subdural haematoma on CT. Her INR is 4.8. What is the immediate reversal?', '["Prothrombin complex concentrate plus IV vitamin K 5 to 10 mg", "Oral vitamin K 1 mg and omit the next dose", "Fresh frozen plasma alone over 4 hours", "Protamine sulfate", "Idarucizumab"]', 0, 0, '## Warfarin reversal

| Situation | Action |
|---|---|
| MAJOR bleed (intracranial, GI with shock) | Stop warfarin; PCC (factors II, VII, IX, X) 25 to 50 units/kg + IV vitamin K 5 to 10 mg |
| INR over 8, minor bleed | IV vitamin K 1 to 3 mg; restart when INR under 5 |
| INR over 8, no bleed | Oral vitamin K 1 to 5 mg |
| INR 5 to 8, no bleed | Withhold 1 to 2 doses, reduce maintenance |

| Anticoagulant | Reversal |
|---|---|
| Warfarin | PCC + vitamin K |
| Heparin (unfractionated) | Protamine |
| Dabigatran | IDARUCIZUMAB |
| Apixaban/rivaroxaban | Andexanet alfa or PCC |

Vitamin K takes 6 to 24 hours; PCC works within minutes. FFP is slower, needs large volumes and gives incomplete reversal.

> Key point: life-threatening bleeding on warfarin is reversed with prothrombin complex concentrate plus IV vitamin K.', '{"1": "Oral low-dose vitamin K is for high INR without major bleeding; it takes up to 24 hours.\n\n**Would be correct if** her INR were 9 with no bleeding.", "2": "FFP is slow, requires large volumes (overload) and reverses incompletely.\n\n**Would be correct if** PCC were unavailable, as is still the case in some hospitals.", "3": "Protamine reverses unfractionated heparin, not warfarin.\n\n**Would be correct if** she were bleeding on an unfractionated heparin infusion.", "4": "Idarucizumab reverses dabigatran only.\n\n**Would be correct if** she were taking dabigatran for atrial fibrillation."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0131', 'Medicine', 'Haematology', 'Chronic myeloid leukaemia', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 48-year-old man has fatigue, weight loss and left upper quadrant discomfort. The spleen is palpable 10 cm below the costal margin. White count is 185 x 10^9/L with neutrophils, myelocytes, basophilia and eosinophilia; blasts are 2%. What test confirms the diagnosis, and what is first-line treatment?', '["JAK2 V617F; venesection", "CD20 on flow cytometry; rituximab", "PML-RARA; all-trans retinoic acid", "BCR-ABL1 by PCR/FISH (Philadelphia chromosome); a tyrosine kinase inhibitor such as imatinib", "Serum protein electrophoresis; bortezomib"]', 3, 3, '## Myeloproliferative neoplasms

| Disease | Mutation | Clue |
|---|---|---|
| CML | BCR-ABL1, t(9;22) | Very high WCC with whole range of myeloid cells, basophilia, huge spleen |
| Polycythaemia vera | JAK2 (95%) | High Hct, itch after bath |
| Essential thrombocythaemia | JAK2, CALR, MPL | Platelets over 450 |
| Myelofibrosis | JAK2, CALR, MPL | Teardrop cells, dry tap, leucoerythroblastic |

```flow
CML
   chronic phase (blasts under 10%) -> accelerated -> BLAST CRISIS
   (behaves like acute leukaemia; 2/3 myeloid, 1/3 lymphoid)
   => TKI: IMATINIB (blocks the ATP pocket of BCR-ABL tyrosine kinase)
      or dasatinib, nilotinib
   => monitor BCR-ABL transcripts (molecular response)
   => transplant for resistance or advanced phase
```

> Key point: CML is confirmed by BCR-ABL1 (Philadelphia chromosome) and treated first with a tyrosine kinase inhibitor such as imatinib.', '{"0": "JAK2 and venesection fit polycythaemia vera, which causes a high haematocrit, not a white count of 185 with myelocytes.\n\n**Would be correct if** he had a haematocrit of 0.58, aquagenic pruritus and a JAK2 mutation.", "1": "CD20 and rituximab fit B-cell lymphoid malignancy like CLL, with mature lymphocytes and smudge cells.\n\n**Would be correct if** an elderly man had lymphocytosis with smudge cells and progressive disease needing treatment.", "2": "PML-RARA is acute promyelocytic leukaemia, with blasts/promyelocytes and DIC.\n\n**Would be correct if** he had Auer rods, abnormal promyelocytes and bleeding with low fibrinogen.", "4": "Paraprotein and bortezomib fit myeloma, which causes bone pain, hypercalcaemia and renal failure rather than leucocytosis.\n\n**Would be correct if** he had back pain, anaemia, hypercalcaemia and a monoclonal band."}'),
  ('MED-0132', 'Medicine', 'Haematology', 'Chronic lymphocytic leukaemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 72-year-old man has a routine blood test showing lymphocytes of 28 x 10^9/L. He is well, with small painless cervical nodes. Haemoglobin and platelets are normal. The film shows small mature lymphocytes and smudge cells; flow cytometry shows CD5, CD19, CD23 positivity. What is the best management now?', '["Watch and wait with regular monitoring", "Immediate chemo-immunotherapy", "Allogeneic stem cell transplant", "Splenectomy", "Imatinib"]', 0, 0, '## CLL

```flow
Clonal B cells (CD5+, CD19+, CD23+, weak surface Ig) over 5 x 10^9/L
   -> often found by chance; smudge cells on film
   -> Binet / Rai staging
   => EARLY, asymptomatic: WATCH AND WAIT (no survival benefit from early treatment)
   => TREAT if ACTIVE disease:
      B symptoms (fever, night sweats, weight loss),
      marrow failure (Hb under 10, platelets under 100),
      massive/progressive nodes or spleen,
      lymphocyte doubling under 6 months,
      autoimmune cytopenia not responding to steroids
   => BTK inhibitors (ibrutinib, acalabrutinib), venetoclax + obinutuzumab;
      check TP53/del(17p) (poor response to chemotherapy)
```

| Complications | |
|---|---|
| Hypogammaglobulinaemia -> infections | |
| Warm AIHA, ITP | |
| Richter transformation (to high-grade lymphoma) | |

> Key point: early asymptomatic CLL is managed by watch and wait; treatment starts only for active disease.', '{"1": "Early treatment of asymptomatic CLL does not improve survival and adds toxicity.\n\n**Would be correct if** he had B symptoms, bulky nodes, or anaemia and thrombocytopenia from marrow infiltration.", "2": "Transplant is reserved for young fit patients with high-risk, relapsed disease.\n\n**Would be correct if** a 50-year-old with TP53-mutated CLL relapsed after targeted therapy.", "3": "Splenectomy is not standard in CLL.\n\n**Would be correct if** he had a massive symptomatic spleen with refractory cytopenias or splenic rupture.", "4": "Imatinib targets BCR-ABL (CML), not CLL.\n\n**Would be correct if** he had CML with the Philadelphia chromosome."}'),
  ('MED-0133', 'Medicine', 'Haematology', 'Acute promyelocytic leukaemia', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old woman has gum bleeding and widespread bruising. White count is 2.1 x 10^9/L, haemoglobin 8.0 g/dL, platelets 18 x 10^9/L. The film shows abnormal promyelocytes with bundles of Auer rods. PT is prolonged and fibrinogen 0.9 g/L. What should be started as soon as the diagnosis is suspected?', '["Imatinib", "Wait for PML-RARA confirmation before any specific treatment", "Heparin as the main treatment for the DIC", "Hydroxycarbamide", "All-trans retinoic acid (ATRA), with aggressive support of coagulation"]', 0, 4, '## Acute promyelocytic leukaemia (AML M3)

```flow
t(15;17) -> PML-RARA fusion -> maturation block at the promyelocyte
   -> promyelocyte granules (tissue factor, annexin II) -> DIC +
      HYPERFIBRINOLYSIS -> early fatal bleeding (intracranial)
   => START ATRA IMMEDIATELY on suspicion (film), do not wait for genetics
      (ATRA differentiates promyelocytes -> bleeding settles)
   => + ARSENIC TRIOXIDE (low/intermediate risk) or chemotherapy
   => support: platelets over 30 to 50, cryoprecipitate for fibrinogen
      over 1.5, FFP
   => watch for DIFFERENTIATION SYNDROME: fever, breathlessness,
      pulmonary infiltrates, weight gain -> dexamethasone
   Cure rates over 90% (best prognosis AML)
```

> Key point: acute promyelocytic leukaemia is a medical emergency; start ATRA as soon as it is suspected and support coagulation, because early deaths are from bleeding.', '{"0": "Imatinib targets BCR-ABL in CML or Ph-positive ALL.\n\n**Would be correct if** she had Philadelphia-positive ALL or CML.", "1": "Most early deaths in APL occur in the first days from haemorrhage; delay is dangerous.\n\n**Would be correct if** the film did not suggest APL and the leukaemia subtype were unclear, when genetic results guide AML therapy.", "2": "APL coagulopathy is bleeding-predominant with hyperfibrinolysis; heparin is not standard.\n\n**Would be correct if** she had a confirmed venous thromboembolism without bleeding and adequate platelets.", "3": "Hydroxycarbamide lowers counts in myeloproliferative disease or hyperleucocytosis but is not APL treatment.\n\n**Would be correct if** she had high-risk essential thrombocythaemia or polycythaemia vera."}'),
  ('MED-0134', 'Medicine', 'Haematology', 'Hodgkin lymphoma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old man has painless rubbery cervical lymphadenopathy, night sweats and itching. He notices pain in the nodes after drinking alcohol. Biopsy shows large binucleate cells with prominent nucleoli that are CD15 and CD30 positive. What is the standard first-line chemotherapy?', '["R-CHOP", "Imatinib", "All-trans retinoic acid", "Bortezomib, lenalidomide and dexamethasone", "ABVD (doxorubicin, bleomycin, vinblastine, dacarbazine)"]', 0, 4, '## Hodgkin versus non-Hodgkin lymphoma

| | Hodgkin | Non-Hodgkin (e.g. DLBCL) |
|---|---|---|
| Age | Bimodal: 20s and over 60 | Older |
| Cells | REED-STERNBERG (CD15+, CD30+) | B cells (CD20+) mostly |
| Spread | Contiguous node groups | Non-contiguous, extranodal |
| Associations | EBV | EBV, HIV, H. pylori (MALT) |
| Treatment | ABVD +/- radiotherapy; BEACOPP for advanced | R-CHOP |

```flow
Hodgkin: staging PET-CT (Ann Arbor; B symptoms = fever, night sweats,
   over 10% weight loss in 6 months)
   -> ABVD (early: 2 to 3 cycles + involved-site RT)
   -> PET-guided escalation; brentuximab (anti-CD30), PD-1 inhibitors
   Long-term risks: second cancers (breast after mediastinal RT),
   bleomycin LUNG fibrosis, doxorubicin CARDIOTOXICITY, infertility
```

Alcohol-induced node pain is rare but classic for Hodgkin.

> Key point: Reed-Sternberg cells (CD15, CD30) mean Hodgkin lymphoma, treated with ABVD with or without radiotherapy.', '{"0": "R-CHOP is for CD20-positive B-cell non-Hodgkin lymphoma such as diffuse large B-cell lymphoma.\n\n**Would be correct if** biopsy showed sheets of large CD20-positive B cells (DLBCL).", "1": "Imatinib targets BCR-ABL in CML.\n\n**Would be correct if** he had CML with splenomegaly and BCR-ABL.", "2": "ATRA treats acute promyelocytic leukaemia.\n\n**Would be correct if** he had APL with Auer rods and DIC.", "3": "This combination is used in multiple myeloma.\n\n**Would be correct if** he had a paraprotein, lytic lesions and over 10% plasma cells in the marrow."}'),
  ('MED-0135', 'Medicine', 'Haematology', 'Multiple myeloma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old man has 3 months of back pain and tiredness. Haemoglobin is 9.1 g/dL, corrected calcium 3.0 mmol/L, creatinine 210 micromol/L, and ESR 110 mm/h. The film shows rouleaux. X-ray shows lytic lesions in the skull. Which test best supports the diagnosis?', '["Serum protein electrophoresis with serum free light chains, then bone marrow biopsy", "Serum alkaline phosphatase alone", "Bone scan (technetium isotope)", "PSA", "JAK2 mutation"]', 0, 0, '## Myeloma: CRAB

| CRAB feature | Mechanism |
|---|---|
| hyperCalcaemia | Osteoclast activation (RANKL, IL-6) |
| Renal failure | Light chain cast nephropathy ("myeloma kidney"), hypercalcaemia, amyloid |
| Anaemia | Marrow infiltration |
| Bone lesions | Lytic "punched out" lesions, fractures |

```flow
Suspect: CRAB, high ESR, rouleaux, recurrent infections
   -> SERUM PROTEIN ELECTROPHORESIS + immunofixation (paraprotein)
   -> SERUM FREE LIGHT CHAINS (and urine Bence Jones protein)
   -> BONE MARROW: clonal plasma cells 10% or more
   -> imaging: whole-body low-dose CT or MRI (skeletal survey older)
   => triplet/quadruplet: bortezomib + lenalidomide + dexamethasone
      (+ daratumumab); autologous transplant if fit
   => bisphosphonate (zoledronic acid), hydration, avoid nephrotoxins
```

Isotope bone scans can be NORMAL because lesions are purely lytic (no osteoblast activity); ALP is usually normal.

> Key point: myeloma is diagnosed by paraprotein (electrophoresis, free light chains) and clonal plasma cells on marrow biopsy; bone scans miss purely lytic lesions.', '{"1": "ALP is usually NORMAL in myeloma because there is little osteoblast activity.\n\n**Would be correct if** suspecting Paget disease or osteoblastic metastases, where ALP is high.", "2": "Bone scans depend on osteoblastic activity and often miss myeloma lesions.\n\n**Would be correct if** looking for osteoblastic metastases from prostate or breast cancer.", "3": "Prostate cancer metastases are usually SCLEROTIC (osteoblastic), not lytic, and do not cause rouleaux.\n\n**Would be correct if** he had lower urinary tract symptoms, a hard irregular prostate and sclerotic spinal lesions.", "4": "JAK2 is for myeloproliferative neoplasms.\n\n**Would be correct if** he had a high haematocrit or platelet count with splenomegaly."}'),
  ('MED-0136', 'Medicine', 'Haematology', 'Tumour lysis syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old man with Burkitt lymphoma begins chemotherapy. 36 hours later his urine output falls. Potassium is 6.4 mmol/L, phosphate 2.9 mmol/L, calcium 1.7 mmol/L, uric acid very high and creatinine has doubled. Which drug most rapidly lowers the uric acid?', '["Allopurinol", "Rasburicase", "Probenecid", "Colchicine", "Febuxostat added to allopurinol"]', 1, 1, '## Tumour lysis syndrome

```flow
Rapid cell death (Burkitt, ALL, AML, high-grade lymphoma; bulky disease)
   -> release of K+, PHOSPHATE, nucleic acids -> URIC ACID
   -> phosphate binds calcium -> HYPOcalcaemia (tetany, arrhythmia)
   -> uric acid + calcium phosphate crystals in tubules -> AKI
   PREVENTION:
      low/intermediate risk: IV fluids + ALLOPURINOL (blocks new uric acid formation)
      HIGH risk: IV fluids + RASBURICASE (recombinant urate oxidase:
         converts EXISTING uric acid to soluble allantoin)
   TREATMENT: aggressive fluids, rasburicase, treat hyperkalaemia,
      dialysis if refractory
   Rasburicase is CONTRAINDICATED in G6PD deficiency (haemolysis,
   methaemoglobinaemia)
```

Do not correct asymptomatic hypocalcaemia: calcium increases calcium phosphate precipitation.

> Key point: established tumour lysis with high uric acid is treated with rasburicase, which breaks down existing uric acid; allopurinol only prevents new formation.', '{"0": "Allopurinol stops NEW uric acid production but does not remove the uric acid already present.\n\n**Would be correct if** this were PREVENTION in a low or intermediate risk patient before starting chemotherapy.", "2": "Uricosurics increase urinary uric acid and would worsen urate nephropathy.\n\n**Would be correct if** a patient with gout who under-excretes urate had normal kidney function and no stones.", "3": "Colchicine treats gout inflammation, not hyperuricaemia, and is toxic in AKI.\n\n**Would be correct if** a patient had an acute gout attack with normal renal function.", "4": "Febuxostat is another xanthine oxidase inhibitor and does not remove existing urate; combining with allopurinol is not standard.\n\n**Would be correct if** a patient intolerant of allopurinol needed TLS prevention or long-term gout control."}'),
  ('MED-0137', 'Medicine', 'Haematology', 'Neutropenic sepsis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old woman receiving chemotherapy for breast cancer, 10 days after her last cycle, has a temperature of 38.6 °C. She feels unwell but blood pressure is normal. Neutrophils are 0.3 x 10^9/L. There is no obvious source. What is the correct management?', '["Blood cultures, then IV piperacillin-tazobactam within 1 hour", "Wait for blood culture results before antibiotics", "Oral amoxicillin and review in 48 hours", "Paracetamol and observe", "Start G-CSF alone without antibiotics"]', 0, 0, '## Neutropenic sepsis

```flow
Neutrophils under 0.5 + temperature over 38 (or signs of sepsis)
   -> treat as an EMERGENCY: "door to needle" under 1 HOUR
   -> cultures (blood: peripheral + line), but do NOT delay antibiotics
   => empirical IV PIPERACILLIN-TAZOBACTAM (anti-Pseudomonas beta-lactam)
      + aminoglycoside if shocked; + vancomycin if line infection/MRSA
   => persistent fever 48 to 72 h -> review; antifungal (Candida,
      Aspergillus) after 4 to 7 days
   => MASCC score: low-risk patients may switch to oral (co-amoxiclav
      + ciprofloxacin) and outpatient care
```

Neutropenic patients may have few signs of infection because neutrophils make the pus and inflammation.

> Key point: neutropenic sepsis needs IV anti-pseudomonal antibiotics such as piperacillin-tazobactam within an hour of presentation.', '{"1": "Delaying antibiotics in neutropenic sepsis increases mortality sharply.\n\n**Would be correct if** she had a fever with a normal neutrophil count and was clinically stable, where cultures guide targeted therapy.", "2": "Amoxicillin does not cover Pseudomonas, and initial treatment should be IV.\n\n**Would be correct if** she had a simple chest infection with a normal neutrophil count and no sepsis.", "3": "Fever in neutropenia can progress to septic shock within hours.\n\n**Would be correct if** she had a mild viral illness with a normal neutrophil count.", "4": "G-CSF may shorten neutropenia but does not treat infection.\n\n**Would be correct if** it were given as PROPHYLAXIS with high-risk chemotherapy regimens to prevent febrile neutropenia."}'),
  ('MED-0138', 'Medicine', 'Haematology', 'Polycythaemia vera', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old man has headaches and itching after hot baths. He is plethoric with splenomegaly. Haematocrit is 0.58, platelets 520 x 10^9/L, white cells 13 x 10^9/L. JAK2 V617F is positive. He had a TIA last year. What is the most appropriate management?', '["Venesection alone, aiming for haematocrit under 0.55", "Imatinib", "Venesection to keep haematocrit under 0.45, low-dose aspirin, and cytoreduction with hydroxycarbamide", "Oral iron for iron deficiency after venesection", "Observation only"]', 2, 2, '## Polycythaemia vera

```flow
JAK2 V617F (about 95%) -> EPO-independent red cell production
   + often high platelets and white cells, splenomegaly
   -> hyperviscosity: headache, dizziness, thrombosis (stroke, MI,
      Budd-Chiari), AQUAGENIC PRURITUS, gout, erythromelalgia
   => ALL: VENESECTION to Hct UNDER 0.45 (CYTO-PV trial)
           + LOW-DOSE ASPIRIN
   => HIGH RISK (age over 60 OR previous thrombosis):
      + CYTOREDUCTION: HYDROXYCARBAMIDE (or interferon-alpha if young)
      ruxolitinib for resistance or intolerance
   => transformation: myelofibrosis, AML
```

| Secondary polycythaemia | EPO |
|---|---|
| Hypoxia (COPD, altitude, smoking), renal tumour, EPO doping | HIGH |
| Polycythaemia vera | LOW |

> Key point: polycythaemia vera is treated with venesection to a haematocrit under 0.45 plus aspirin, adding hydroxycarbamide in high-risk patients (over 60 or previous thrombosis).', '{"0": "A target under 0.55 had more thrombotic events than under 0.45, and he is high-risk so needs cytoreduction.\n\n**Would be correct if** the question were about a low-risk under-60 patient, though even then the target is under 0.45.", "1": "Imatinib targets BCR-ABL in CML.\n\n**Would be correct if** he had CML with very high white cells and the Philadelphia chromosome.", "3": "Iron would fuel red cell production; mild iron deficiency after venesection helps control the counts.\n\n**Would be correct if** this were iron deficiency anaemia from blood loss in a patient without a myeloproliferative disorder.", "4": "He is high-risk with previous TIA; untreated PV carries a high thrombosis risk.\n\n**Would be correct if** this were apparent (relative) polycythaemia from dehydration with normal red cell mass, corrected by fluids."}'),
  ('MED-0139', 'Medicine', 'Haematology', 'Provoked deep vein thrombosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old woman develops a proximal DVT 3 weeks after a knee arthroscopy with a leg in a cast. She has no history of thrombosis, no cancer and normal kidney function. Which anticoagulation plan is most appropriate?', '["Lifelong anticoagulation", "A DOAC such as apixaban or rivaroxaban for 3 months", "Aspirin only", "Low-dose prophylactic LMWH for 2 weeks", "Inferior vena cava filter instead of anticoagulation"]', 1, 1, '## How long to anticoagulate VTE?

| Type | Duration |
|---|---|
| PROVOKED by a major transient factor (surgery, cast, immobility) | 3 MONTHS |
| UNPROVOKED | 3 to 6 months, then consider LONG-TERM if bleeding risk acceptable |
| Active cancer | 6 months+, while cancer active (DOAC or LMWH) |
| Recurrent unprovoked | Long term |
| Antiphospholipid syndrome | WARFARIN long term (not DOACs) |

```flow
DVT confirmed (Wells + D-dimer + compression ultrasound)
   -> DOAC (apixaban, rivaroxaban, edoxaban/dabigatran after LMWH lead-in)
   -> exceptions: pregnancy (LMWH), APS (warfarin),
      severe CKD, interacting drugs
   -> IVC filter only if anticoagulation is contraindicated
```

> Key point: a DVT provoked by surgery or immobilisation is treated with a DOAC for 3 months.', '{"0": "Lifelong treatment is not needed for a provoked first DVT; the bleeding risk outweighs the low recurrence risk.\n\n**Would be correct if** she had recurrent unprovoked VTE or antiphospholipid syndrome.", "2": "Aspirin is not adequate treatment for established DVT.\n\n**Would be correct if** used for VTE prophylaxis after elective hip or knee replacement in selected patients.", "3": "Prophylactic doses are too low to treat an established DVT, and 2 weeks is too short.\n\n**Would be correct if** she were an inpatient needing PREVENTION of VTE during immobility.", "4": "Filters do not treat the clot and increase later DVT; they are for when anticoagulation is impossible.\n\n**Would be correct if** she had an acute proximal DVT and active major bleeding preventing anticoagulation."}'),
  ('MED-0140', 'Medicine', 'Haematology', 'Haemophilia A', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 9-year-old boy has a swollen, painful right knee after minor trauma. He has had recurrent joint bleeds. His maternal uncle had a bleeding disorder. Platelets and PT are normal; APTT is prolonged and corrects with mixing. Factor VIII is 2%. What is the immediate treatment for the bleed?', '["Platelet transfusion", "Vitamin K", "Recombinant factor VIII concentrate", "Aspirin for the pain", "Intramuscular morphine"]', 2, 2, '## Bleeding disorders

| | Platelets | PT | APTT | Bleeding |
|---|---|---|---|---|
| HAEMOPHILIA A (VIII) / B (IX) | Normal | Normal | PROLONGED | Joints, muscles (deep) |
| von Willebrand disease | Normal (function low) | Normal | Normal/prolonged | Mucosal |
| Vitamin K deficiency / warfarin | Normal | PROLONGED | +/- | |
| DIC | LOW | Prolonged | Prolonged | |

```flow
X-linked recessive: affected boys, carrier mothers, maternal uncles
   -> severe (under 1%): spontaneous HAEMARTHROSES -> arthropathy
   => acute bleed: FACTOR VIII concentrate (recombinant) promptly
   => prophylaxis: regular factor VIII or EMICIZUMAB (mimics VIII)
   => mild: DESMOPRESSIN (releases stored VIII and vWF)
   => inhibitors (antibodies to VIII): bypassing agents, emicizumab
   AVOID: IM injections, NSAIDs/aspirin
```

Mixing study: APTT CORRECTS with normal plasma -> factor deficiency; does NOT correct -> inhibitor (e.g. lupus anticoagulant, acquired haemophilia).

> Key point: a haemarthrosis in haemophilia A is treated immediately with factor VIII concentrate; avoid IM injections and aspirin.', '{"0": "His platelets are normal; the defect is a clotting factor.\n\n**Would be correct if** he had severe thrombocytopenia with bleeding, or a platelet function disorder such as Glanzmann thrombasthenia.", "1": "Vitamin K corrects deficiency of factors II, VII, IX and X (prolonged PT), not factor VIII.\n\n**Would be correct if** a newborn without vitamin K prophylaxis had bleeding with a prolonged PT (haemorrhagic disease of the newborn).", "3": "Aspirin impairs platelet function and increases bleeding.\n\n**Would be correct if** he had Kawasaki disease, one of the few paediatric indications for aspirin.", "4": "IM injections cause muscle haematomas in haemophilia.\n\n**Would be correct if** a patient with normal clotting needed analgesia and IV access were not available."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0121' AND 'MED-0140';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 140) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 140);
