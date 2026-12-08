-- PGET Paper I and FCPS Part 1: Pathology, Haemodynamic disorders, 20 questions (PAT-0021 to PAT-0040).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0021', 'Pathology', 'Haemodynamic disorders', 'Oedema', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A child with nephrotic syndrome has generalised oedema. Which change in Starling forces is the main cause?', '["Rise in capillary hydrostatic pressure from heart failure", "Lymphatic obstruction", "Increased capillary permeability from inflammation", "Rise in interstitial oncotic pressure from tumour", "Fall in plasma oncotic pressure from loss of albumin"]', 0, 4, 'Fluid movement across capillaries follows **Starling forces**. In **nephrotic syndrome**, heavy proteinuria (> 3.5 g/day) lowers serum **albumin**, so **plasma oncotic pressure falls** and fluid stays in the interstitium. Sodium retention by the kidney adds to it. The oedema is a **transudate** (low protein).

## Causes of oedema
| Mechanism | Examples | Fluid |
|---|---|---|
| **↑ hydrostatic pressure** | **Heart failure**, DVT, cirrhosis (portal), fluid overload | Transudate |
| **↓ oncotic pressure** | **Nephrotic syndrome**, cirrhosis, **kwashiorkor**, protein-losing enteropathy | Transudate |
| **Lymphatic obstruction** | **Filariasis**, breast cancer surgery/radiation, tumour | Lymphoedema (protein-rich) |
| **↑ permeability** | **Inflammation**, burns, sepsis | **Exudate** (protein > 3 g/dL, cells) |
| Sodium retention | Renal failure, RAAS activation | Transudate |

> Nephrotic: albumin ↓ → oncotic pressure ↓ → oedema (transudate).', '{"0": "Raised hydrostatic pressure is the cause in heart failure.\n\n**Would be correct if** the patient had **congestive heart failure** with raised JVP and basal crackles.", "1": "Lymphatic obstruction gives non-pitting lymphoedema.\n\n**Would be correct if** the patient had **filariasis** (elephantiasis) or arm swelling after **axillary node dissection**.", "2": "Increased permeability gives a protein-rich exudate.\n\n**Would be correct if** the swelling were around an **infected wound** or after a **burn**.", "3": "Interstitial oncotic pressure is not the driver in nephrotic syndrome.\n\n**Would be correct if** the question asked why **lymphoedema** fluid is protein-rich and pulls more water in."}'),
  ('PAT-0022', 'Pathology', 'Haemodynamic disorders', 'Congestion', 'easy', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A man with longstanding right heart failure dies. His liver has a mottled red and pale cut surface. Which change explains this pattern?', '["Diffuse fatty change from alcohol", "Chronic passive congestion with centrilobular congestion and necrosis (nutmeg liver)", "Portal tract granulomas", "Periportal (zone 1) necrosis from toxins", "Amyloid deposits in the space of Disse"]', 1, 1, 'In **right heart failure**, venous pressure backs up into the **hepatic veins → central veins**. **Centrilobular (zone 3)** sinusoids are congested and red; hepatocytes there are also the most hypoxic, so they undergo atrophy and **necrosis**. The paler **periportal** areas (better oxygenated, often fatty) alternate with red centres: **nutmeg liver**. Long-standing cases can lead to **cardiac sclerosis (cardiac cirrhosis)**.

## Chronic congestion by organ
| Organ | Cause | Finding |
|---|---|---|
| **Liver** | **Right** heart failure | **Nutmeg liver**, centrilobular necrosis |
| **Lung** | **Left** heart failure | Oedema, **heart failure cells** (haemosiderin-laden macrophages), brown induration |
| **Spleen** | Portal hypertension | Congestive splenomegaly |

> Right heart failure → nutmeg liver (zone 3 congestion).', '{"0": "Diffuse fatty change gives a uniform yellow, greasy liver.\n\n**Would be correct if** the patient were a heavy **drinker** with a large yellow liver.", "2": "Portal granulomas suggest sarcoid, TB or primary biliary cholangitis.\n\n**Would be correct if** the patient had **sarcoidosis** or miliary TB.", "3": "Zone 1 necrosis is caused by some toxins reaching periportal cells first.\n\n**Would be correct if** the patient had **phosphorus** or cocaine toxicity, or eclampsia.", "4": "Amyloid gives a waxy, firm, pale liver.\n\n**Would be correct if** the patient had **chronic inflammation** or myeloma with hepatomegaly and proteinuria."}'),
  ('PAT-0023', 'Pathology', 'Haemodynamic disorders', 'Heart failure cells', 'easy', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'Sputum from a patient with mitral stenosis contains macrophages filled with golden-brown pigment that stains blue with Prussian blue. What are these cells, and why do they form?', '["Langhans giant cells from tuberculosis", "Heart failure cells: alveolar macrophages with haemosiderin from red cells leaking into alveoli", "Dust cells containing carbon", "Foam cells from lipid", "Reed-Sternberg cells"]', 1, 1, 'Left atrial or ventricular failure (here **mitral stenosis**) raises **pulmonary venous pressure**. Capillaries leak fluid and **red cells into the alveoli**. **Alveolar macrophages** eat the red cells and break down haemoglobin into **haemosiderin** (iron, Prussian blue positive). These are **heart failure cells (siderophages)**. Over time, fibrosis plus pigment gives **brown induration** of the lungs.

```flow
Left heart failure / mitral stenosis → pulmonary venous pressure ↑
→ alveolar oedema + microhaemorrhages
→ macrophages eat red cells → haemosiderin → heart failure cells
→ chronic: fibrosis + pigment → brown induration
```

> Haemosiderin-laden alveolar macrophages = left heart failure.', '{"0": "Langhans cells are multinucleated giant cells in granulomas.\n\n**Would be correct if** the sputum came from a patient with **tuberculosis**.", "2": "Dust cells carry black carbon, which does not stain with Prussian blue.\n\n**Would be correct if** the patient were a **coal miner** or city dweller with anthracosis.", "3": "Foam cells contain lipid, not iron.\n\n**Would be correct if** the question asked about macrophages in **atherosclerotic plaques** or lipid pneumonia.", "4": "Reed-Sternberg cells are the tumour cells of Hodgkin lymphoma.\n\n**Would be correct if** the specimen were a **lymph node** with owl-eye nucleoli."}'),
  ('PAT-0024', 'Pathology', 'Haemodynamic disorders', 'Virchow triad', 'easy', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A woman develops a deep vein thrombosis after a 14-hour flight. Which component of Virchow triad is mainly responsible?', '["Endothelial injury", "Stasis of blood", "Inherited hypercoagulability", "Thrombocytopenia", "High-velocity turbulent flow"]', 1, 1, '**Virchow triad** lists three factors for thrombosis. A long flight or bed rest causes **stasis**: venous flow slows, activated clotting factors are not washed away, platelets touch the endothelium, and inhibitors do not reach the site.

## Virchow triad
| Factor | Examples |
|---|---|
| **Endothelial injury** (most important in arteries) | Atherosclerosis, **MI**, vasculitis, hypertension, smoking |
| **Abnormal flow** (stasis, turbulence) | **Immobility**, long flights, **AF** (left atrium), aneurysms, heart failure |
| **Hypercoagulability** | **Factor V Leiden**, prothrombin G20210A, protein C/S or antithrombin deficiency; **pregnancy, OCP, cancer**, antiphospholipid syndrome, nephrotic syndrome |

> Venous thrombi: stasis + hypercoagulability. Arterial thrombi: endothelial injury.', '{"0": "Endothelial injury is the key factor for **arterial** thrombi.\n\n**Would be correct if** the patient had a **coronary thrombus** on a ruptured atherosclerotic plaque.", "2": "Inherited causes add risk but are not what the flight causes.\n\n**Would be correct if** the patient had recurrent clots and a **factor V Leiden** mutation.", "3": "Low platelets protect against clotting, except in HIT.\n\n**Would be correct if** the patient developed clots and low platelets 5 to 10 days after starting **heparin** (HIT).", "4": "Turbulent flow damages endothelium in arteries and heart chambers.\n\n**Would be correct if** the question asked about a thrombus at an **arterial bifurcation** or in an aneurysm."}'),
  ('PAT-0025', 'Pathology', 'Haemodynamic disorders', 'Arterial and venous thrombi', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'At autopsy, a thrombus in the aorta shows alternating pale layers of platelets and fibrin and dark layers of red cells. What are these layers called, and what do they tell us?', '["Chicken fat clot; the clot formed after death", "Vegetations; the clot is infected", "Organisation; the clot is weeks old", "Recanalisation; the vessel has reopened", "Lines of Zahn; the thrombus formed in flowing blood before death"]', 0, 4, '**Lines of Zahn** are alternating **pale (platelet + fibrin)** and **dark (red cell)** layers. They form only in **flowing blood**, so they prove the thrombus formed **before death**. A **postmortem clot** has no lines, is gelatinous, with a red "currant jelly" bottom and yellow "chicken fat" top, and is **not attached** to the wall.

## Thrombus versus postmortem clot
| | Antemortem thrombus | Postmortem clot |
|---|---|---|
| Lines of Zahn | **Present** | Absent |
| Attachment | **Attached** to wall | Not attached |
| Texture | Firm, dry, friable | Rubbery, shiny, gelatinous |
| Shape | Fills the vessel imperfectly | Cast of vessel |

## Fates of a thrombus
**Propagation**, **embolisation**, **dissolution** (fibrinolysis), **organisation** (granulation tissue grows in) and **recanalisation** (new channels).

> Lines of Zahn = formed in flowing blood = before death.', '{"0": "Chicken fat and currant jelly layers mark a **postmortem** clot, which has no Zahn lines.\n\n**Would be correct if** the clot were gelatinous, unattached and layered only by gravity.", "1": "Vegetations are thrombi on heart valves, sometimes infected.\n\n**Would be correct if** the thrombus were on a **heart valve** in endocarditis.", "2": "Organisation means granulation tissue has grown into an old thrombus.\n\n**Would be correct if** the thrombus contained **capillaries and fibroblasts** and was weeks old.", "3": "Recanalisation is new channels through an organised thrombus.\n\n**Would be correct if** the old thrombus had **new vascular channels** restoring some flow."}'),
  ('PAT-0026', 'Pathology', 'Haemodynamic disorders', 'Pulmonary embolism', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A man collapses and dies suddenly on the second day after a hip replacement. A large thrombus is found straddling the bifurcation of the pulmonary trunk. Where did it most likely come from?', '["Deep veins of the leg above the knee (femoral, popliteal, iliac)", "Left atrial appendage", "Superficial veins of the calf", "Mesenteric veins", "Carotid artery plaque"]', 0, 0, 'Most pulmonary emboli (> 95%) come from **deep veins of the legs**, especially the **proximal** (popliteal, femoral, iliac) veins. A large one lodges at the bifurcation as a **saddle embolus**, causing acute right heart strain and **sudden death**.

```flow
Leg DVT (stasis after surgery) → embolus → IVC → right atrium → right ventricle → pulmonary artery
Large → saddle embolus → acute cor pulmonale → sudden death
Medium → infarction only if bronchial supply poor (e.g. heart failure)
Small, many → pulmonary hypertension
```

## Notes
- Most PEs are **clinically silent**; only ~10% cause **infarction** because the lung has a **dual supply** (pulmonary + bronchial).
- Lung infarcts are **wedge-shaped** and **haemorrhagic (red)**.
- A venous clot can reach the systemic circulation only through a **patent foramen ovale** or ASD: **paradoxical embolism**.

> Saddle embolus: from proximal leg DVT.', '{"1": "Left atrial clots enter the **systemic** circulation.\n\n**Would be correct if** the patient had **atrial fibrillation** and a stroke or limb ischaemia.", "2": "Superficial vein clots rarely embolise.\n\n**Would be correct if** the question asked about **thrombophlebitis** of varicose veins (painful but low embolic risk).", "3": "Mesenteric veins drain to the portal vein and liver.\n\n**Would be correct if** the question asked about emboli lodging in the **liver** (portal pyaemia).", "4": "Carotid emboli go to the brain.\n\n**Would be correct if** the patient had a **transient ischaemic attack** or amaurosis fugax."}'),
  ('PAT-0027', 'Pathology', 'Haemodynamic disorders', 'Fat embolism', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'Two days after a femoral shaft fracture, a young man becomes breathless and confused and develops a petechial rash over the chest and axillae. What is the diagnosis?', '["Saddle pulmonary embolism from DVT", "Fat embolism syndrome", "Air embolism", "Amniotic fluid embolism", "Septic shock"]', 1, 1, '**Fat embolism syndrome** follows **long bone fractures** (femur, tibia) or extensive soft tissue injury, typically **24 to 72 hours** later. Fat globules from marrow enter torn veins, lodge in lung and brain capillaries; free fatty acids damage endothelium; platelets stick to fat.

## Classic triad
| Feature | Why |
|---|---|
| **Respiratory distress** (hypoxaemia) | Lung capillaries blocked, ARDS-like |
| **Neurological change** (confusion, coma) | Brain microemboli |
| **Petechial rash** (chest, axillae, conjunctivae) | Capillary damage + thrombocytopenia |

Fat droplets can be seen in urine, retina, or with **Oil red O** stain at autopsy.

## Other emboli
| Embolus | Setting |
|---|---|
| **Air** | Neck vein surgery, lines, **decompression sickness** (nitrogen, "the bends", Caisson disease) |
| **Amniotic fluid** | Labour: sudden dyspnoea, shock, **DIC**; fetal squames in maternal lung |
| **Tumour, septic, cholesterol** | Cancer, endocarditis, after angiography |

> Long bone fracture + 1–3 days + hypoxia + confusion + petechiae = fat embolism.', '{"0": "A DVT-derived saddle embolus causes sudden collapse, not a petechial rash.\n\n**Would be correct if** the patient collapsed suddenly after **days of immobility** with leg swelling.", "2": "Air embolism needs air entering veins or rapid decompression.\n\n**Would be correct if** a **diver** surfaced quickly or air entered a **central venous line**.", "3": "Amniotic fluid embolism happens in labour.\n\n**Would be correct if** a **woman in labour** collapsed with shock and DIC.", "4": "Septic shock causes warm peripheries and fever but not this triad after a fracture.\n\n**Would be correct if** the patient had a **gram-negative infection** with fever, hypotension and warm extremities."}'),
  ('PAT-0028', 'Pathology', 'Haemodynamic disorders', 'Infarction', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'Which organ typically develops a red (haemorrhagic) infarct rather than a pale (white) infarct after arterial occlusion?', '["Heart", "Kidney", "Spleen", "Retina after central retinal artery occlusion", "Lung"]', 0, 4, '**Red infarcts** occur where blood still enters the dead area: **dual circulation** (**lung**, liver, small intestine), **loose tissue** that lets blood collect, **venous occlusion** (testicular or ovarian torsion), or **reperfusion** after an occluded artery reopens.

**Pale (white) infarcts** occur in **solid organs with end-arterial supply**: **heart, kidney, spleen**.

## Red versus pale
| Red (haemorrhagic) | Pale (anaemic) |
|---|---|
| **Lung**, **small bowel**, liver | **Heart**, **kidney**, **spleen** |
| Venous occlusion (**torsion**) | End arteries, solid tissue |
| Reperfusion | |

Most infarcts are **wedge-shaped** with the apex at the occluded vessel. Necrosis is **coagulative**, except in the **brain** (liquefactive).

> Dual supply, loose tissue, venous block, reperfusion → red infarct.', '{"0": "Heart infarcts are pale because coronaries are end arteries in solid tissue.\n\n**Would be correct if** the question asked about an infarct that became **red after reperfusion** (thrombolysis or PCI).", "1": "Kidney infarcts are pale, wedge-shaped.\n\n**Would be correct if** the question asked about a **pale** infarct from an embolus from the left heart.", "2": "Spleen infarcts are pale.\n\n**Would be correct if** the question asked about a pale infarct in a patient with **sickle cell** disease or endocarditis.", "3": "Central retinal artery occlusion gives a **pale**, swollen retina with a cherry-red spot at the fovea.\n\n**Would be correct if** the question asked about a patient with **sudden painless loss of vision** and a pale retina with a cherry-red spot."}'),
  ('PAT-0029', 'Pathology', 'Haemodynamic disorders', 'Shock', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A woman with pyelonephritis becomes hypotensive with warm, flushed peripheries and a bounding pulse. Which haemodynamic pattern fits early septic shock?', '["Low systemic vascular resistance, high cardiac output, low wedge pressure", "High systemic vascular resistance, low cardiac output, high wedge pressure", "High systemic vascular resistance, low cardiac output, low wedge pressure", "Normal resistance, normal output, high wedge pressure", "Low resistance, low output, high wedge pressure"]', 0, 0, 'In **septic shock**, bacterial products (**LPS/endotoxin** from gram-negative organisms) trigger **TNF, IL-1**, **nitric oxide** and other mediators → **widespread vasodilation** and leaky capillaries. **SVR falls**, the heart pumps more (**high output**), skin is **warm**. Filling (wedge) pressure is low because blood pools in dilated vessels.

## Types of shock
| Type | Cause | CO | SVR | Wedge (PCWP) | Skin |
|---|---|---|---|---|---|
| **Hypovolaemic** | Bleeding, burns, vomiting | ↓ | **↑** | **↓** | Cold |
| **Cardiogenic** | MI, arrhythmia, tamponade | **↓** | ↑ | **↑** | Cold |
| **Septic (early)** | Infection | **↑** | **↓** | ↓ | **Warm** |
| **Neurogenic** | Spinal cord injury | ↓ | ↓ | ↓ | Warm, **bradycardia** |
| **Anaphylactic** | IgE, histamine | ↓ | ↓ | ↓ | Warm, wheeze |

## Stages
Non-progressive (compensated) → progressive (**lactic acidosis**, tissue hypoxia) → irreversible (organ failure, **acute tubular necrosis**, DIC).

> Septic shock: SVR ↓, CO ↑, warm skin.', '{"1": "High SVR, low output and high wedge is **cardiogenic** shock.\n\n**Would be correct if** the patient had a large **anterior MI** with cold peripheries and pulmonary oedema.", "2": "High SVR, low output and low wedge is **hypovolaemic** shock.\n\n**Would be correct if** the patient had a **ruptured ectopic pregnancy** or major bleeding.", "3": "Normal output and resistance do not describe shock.\n\n**Would be correct if** the question asked about a patient with isolated **left heart failure** at rest without shock.", "4": "Low SVR with high wedge does not fit early sepsis.\n\n**Would be correct if** the question asked about **late septic shock** with septic cardiomyopathy (output falls)."}'),
  ('PAT-0030', 'Pathology', 'Haemodynamic disorders', 'Disseminated intravascular coagulation', 'hard', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A woman with placental abruption oozes blood from IV sites. Platelets are low, PT and aPTT are prolonged, fibrinogen is low and D-dimer is high. The film shows schistocytes. What is happening?', '["Immune thrombocytopenic purpura", "Thrombotic thrombocytopenic purpura from ADAMTS13 deficiency", "Disseminated intravascular coagulation: widespread clotting consumes platelets and factors, with secondary fibrinolysis", "Haemophilia A", "Vitamin K deficiency"]', 2, 2, '**DIC** is a **consumptive coagulopathy**. A trigger releases **tissue factor** (placenta, amniotic fluid, tumour) or damages endothelium (sepsis). Clotting starts all over the microcirculation, **using up** platelets and factors (fibrinogen, V, VIII). Fibrinolysis breaks down clots → **D-dimer** and FDPs. The patient both **clots** (microthrombi, organ damage, schistocytes) and **bleeds**.

```flow
Trigger (obstetric, sepsis, trauma, cancer, snake bite) → tissue factor / endothelial injury
→ widespread thrombin → microthrombi → schistocytes, organ ischaemia
→ platelets + factors consumed → PT ↑, aPTT ↑, fibrinogen ↓, platelets ↓ → bleeding
→ plasmin → FDPs, D-dimer ↑
```

## Compare
| | Platelets | PT/aPTT | Fibrinogen | Schistocytes |
|---|---|---|---|---|
| **DIC** | ↓ | **↑ / ↑** | **↓** | Yes |
| **TTP / HUS** | ↓ | **Normal** | Normal | Yes |
| **ITP** | ↓ | Normal | Normal | No |

Causes ("STOP Making New Thrombi"): **S**epsis, **T**rauma, **O**bstetric (abruption, amniotic fluid embolism, retained dead fetus), **P**ancreatitis, **M**alignancy (**APL, M3**; mucin-secreting adenocarcinoma), **N**ephrotic, **T**ransfusion reaction.

> DIC: low platelets + long PT/aPTT + low fibrinogen + high D-dimer.', '{"0": "ITP lowers platelets but clotting times and fibrinogen are normal and there are no schistocytes.\n\n**Would be correct if** a child had **petechiae after a viral illness** with isolated thrombocytopenia.", "1": "TTP gives schistocytes and low platelets, but PT and aPTT are **normal**.\n\n**Would be correct if** the patient had **fever, confusion, renal impairment**, low platelets and normal clotting times.", "3": "Haemophilia A prolongs aPTT only, with normal platelets and PT.\n\n**Would be correct if** a boy had **haemarthroses** and an isolated long aPTT.", "4": "Vitamin K deficiency prolongs PT (then aPTT), but platelets and fibrinogen are normal.\n\n**Would be correct if** the patient were on **long-term antibiotics** with malabsorption or a newborn without vitamin K."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0031', 'Pathology', 'Haemodynamic disorders', 'Antiphospholipid syndrome', 'hard', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A 30-year-old woman has had three miscarriages and a DVT. Her aPTT is prolonged and does not correct when mixed with normal plasma. What is the most likely diagnosis?', '["Haemophilia A", "von Willebrand disease", "Vitamin K deficiency", "Antiphospholipid syndrome (lupus anticoagulant)", "Factor XII deficiency"]', 3, 3, '**Antiphospholipid syndrome (APS)**: antibodies against phospholipid-binding proteins (**β2-glycoprotein I**, prothrombin). **In the test tube** they bind the phospholipid reagent and **prolong the aPTT** (hence "lupus anticoagulant"), and a **mixing study does not correct** because an inhibitor is present. **In the body** they cause **thrombosis** (venous and arterial) and **recurrent miscarriage** (placental thrombosis).

## Diagnosis
| Clinical | Laboratory (twice, 12 weeks apart) |
|---|---|
| Venous or arterial **thrombosis** | **Lupus anticoagulant** |
| **Pregnancy loss** (recurrent early, or late fetal death, pre-eclampsia) | **Anticardiolipin** antibodies |
| | **Anti-β2-glycoprotein I** |

Associated with **SLE** (secondary) but often primary. May cause a **false-positive VDRL**. Treated with heparin then warfarin; **heparin + aspirin** in pregnancy.

## Mixing study
| Result | Meaning |
|---|---|
| **Corrects** | **Factor deficiency** (haemophilia, vitamin K) |
| **Does not correct** | **Inhibitor** (lupus anticoagulant, factor VIII antibody) |

> Long aPTT that does not correct + clots + miscarriages = APS.', '{"0": "Haemophilia A causes bleeding, and the aPTT corrects on mixing.\n\n**Would be correct if** a **boy** had haemarthroses and an aPTT that **corrected** with normal plasma.", "1": "von Willebrand disease causes mucosal bleeding, not clots.\n\n**Would be correct if** a woman had **menorrhagia and gum bleeding** with a long bleeding time.", "2": "Vitamin K deficiency mainly prolongs PT, causes bleeding, and corrects on mixing.\n\n**Would be correct if** the patient were on **warfarin** or had fat malabsorption with bleeding.", "4": "Factor XII deficiency prolongs aPTT without bleeding, but it corrects on mixing and does not cause miscarriage and DVT.\n\n**Would be correct if** an **incidental long aPTT** that corrected on mixing were found before surgery in a well person."}'),
  ('PAT-0032', 'Pathology', 'Haemodynamic disorders', 'Heparin-induced thrombocytopenia', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'Seven days after starting unfractionated heparin, a patient''s platelets fall from 250,000 to 90,000/µL, and he develops a new arterial thrombosis. What is the mechanism?', '["Heparin directly destroys platelets in the spleen", "Heparin inhibits thrombopoietin", "IgG antibodies against heparin-platelet factor 4 complexes activate platelets", "Heparin activates antithrombin excessively", "Dilution of platelets by IV fluids"]', 2, 2, '**HIT type 2** is immune. **IgG** forms against complexes of **heparin + platelet factor 4 (PF4)**. The antibody-coated complexes bind platelet **Fc receptors**, **activating** platelets → platelet consumption (low count) **and** thrombosis (venous and arterial). It is a **prothrombotic** state, not a bleeding one.

## Recognise it
| Feature | Typical |
|---|---|
| Timing | **5–10 days** after starting heparin (sooner if recent exposure) |
| Platelet fall | **> 50%** |
| Complication | **Thrombosis**, skin necrosis at injection sites |
| More common with | **Unfractionated heparin** (vs LMWH) |

**Treatment**: **stop all heparin** (including flushes), start a **non-heparin anticoagulant** (argatroban, fondaparinux, DOAC). Do **not** start warfarin alone or give platelets.

> HIT: anti-PF4/heparin IgG → platelet activation → low platelets + clots.', '{"0": "Splenic destruction of antibody-coated platelets is **ITP**, which causes bleeding.\n\n**Would be correct if** the question asked about **immune thrombocytopenic purpura** after a viral infection.", "1": "Heparin does not affect thrombopoietin.\n\n**Would be correct if** the question asked about low platelets from reduced **thrombopoietin** in **cirrhosis**.", "3": "Heparin works by activating antithrombin; too much causes bleeding, not low platelets with clots.\n\n**Would be correct if** the question asked about **bleeding** from heparin overdose (reversed by protamine).", "4": "Dilution lowers platelets mildly and does not cause clots.\n\n**Would be correct if** the question asked about thrombocytopenia after **massive transfusion** of stored red cells."}'),
  ('PAT-0033', 'Pathology', 'Haemodynamic disorders', 'Haemorrhage terms', 'easy', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A patient with severe thrombocytopenia has many pinpoint (1–2 mm) red spots on the legs that do not blanch on pressure. What are they?', '["Purpura", "Ecchymoses", "Petechiae", "Haematoma", "Telangiectasia"]', 2, 2, 'Bleeding into the skin is named by size.

## Skin haemorrhages
| Term | Size | Typical cause |
|---|---|---|
| **Petechiae** | **1–2 mm** | **Low platelets**, platelet dysfunction, raised venous pressure |
| **Purpura** | **3–10 mm** (up to 1 cm) | Vasculitis (**HSP**), platelet disorders, scurvy |
| **Ecchymoses** (bruises) | **> 1 cm** | Trauma, coagulation factor disorders |
| **Haematoma** | A collection forming a mass | Trauma, haemophilia (deep), anticoagulants |
| **Telangiectasia** | Dilated small vessels that **blanch** | Hereditary haemorrhagic telangiectasia, liver disease |

**Platelet disorders** → petechiae, mucosal bleeding, bleeding immediately after cuts. **Factor disorders** → deep bleeding (joints, muscle), delayed bleeding after surgery.

Bruise colour changes: red-blue (Hb) → green (**biliverdin**) → yellow-brown (**bilirubin, haemosiderin**).

> 1–2 mm non-blanching = petechiae = think platelets.', '{"0": "Purpura are larger (3 mm to 1 cm).\n\n**Would be correct if** a child had **palpable purpura** on the buttocks and legs (Henoch-Schönlein purpura).", "1": "Ecchymoses are bruises over 1 cm.\n\n**Would be correct if** the patient had **large bruises** after minor bumps from warfarin or haemophilia.", "3": "A haematoma is a localised mass of blood.\n\n**Would be correct if** the patient had a **swelling full of clotted blood** after an injection or trauma.", "4": "Telangiectasias are dilated vessels and **blanch**.\n\n**Would be correct if** the patient had **spider angiomas** in liver disease or lip lesions with nosebleeds (HHT)."}'),
  ('PAT-0034', 'Pathology', 'Haemodynamic disorders', 'Systemic thromboembolism', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A 70-year-old man with atrial fibrillation suddenly develops a cold, pale, pulseless right leg. Where did the embolus most likely come from?', '["A deep vein thrombosis of the right leg", "A thrombus on the tricuspid valve", "A thrombus in the right atrium", "A mural thrombus in the left atrial appendage", "A thrombus in the portal vein"]', 3, 3, 'About **80% of systemic (arterial) emboli** come from **intracardiac mural thrombi**. In **atrial fibrillation**, the left atrium does not contract, blood **stagnates** in the **left atrial appendage** and clots. Pieces travel to the **legs (most common, ~75%)**, **brain**, intestine, kidney and spleen.

## Sources of arterial emboli
| Source | Setting |
|---|---|
| **Left atrium** | **AF**, mitral stenosis |
| **Left ventricle** | After **MI** (akinetic wall), dilated cardiomyopathy, aneurysm |
| **Valves** | Infective or non-bacterial endocarditis, prosthetic valves |
| **Aorta** | Atheroma, aneurysm |
| **Veins** (rare) | **Paradoxical** through a patent foramen ovale or ASD |

**Acute limb ischaemia, 6 Ps**: pain, pallor, pulselessness, paraesthesia, paralysis, perishingly cold.

> AF → left atrial appendage clot → systemic embolus (legs, brain).', '{"0": "A leg DVT embolises to the **lungs**, not the leg arteries.\n\n**Would be correct if** the embolus reached the systemic circulation through a **patent foramen ovale** (paradoxical embolism).", "1": "Tricuspid valve thrombi go to the **lungs**.\n\n**Would be correct if** the patient were an **IV drug user** with tricuspid endocarditis and septic lung emboli.", "2": "Right atrial thrombi go to the **lungs**.\n\n**Would be correct if** the question asked about the source of a **pulmonary** embolus in a patient with a central line.", "4": "Portal vein clots stay in the liver.\n\n**Would be correct if** the patient had **portal hypertension** and ascites after portal vein thrombosis."}'),
  ('PAT-0035', 'Pathology', 'Haemodynamic disorders', 'Decompression sickness', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A diver surfaces rapidly from 40 metres and develops joint pain, itchy skin and later breathlessness. What gas forms bubbles in his tissues and blood?', '["Oxygen", "Carbon dioxide", "Nitrogen", "Carbon monoxide", "Helium from the atmosphere"]', 2, 2, 'At depth, high pressure dissolves extra **nitrogen** in blood and tissues (especially fat). On **rapid ascent**, pressure falls and nitrogen comes out as **bubbles** (like opening a fizzy drink). Bubbles block vessels and activate platelets and complement.

## Decompression sickness
| Form | Features |
|---|---|
| **The bends** | Joint and muscle pain |
| **The chokes** | Bubbles in lung vessels: breathlessness, cough |
| Skin | Itching, mottling |
| Neurological | Paralysis, confusion |
| **Chronic (Caisson disease)** | **Avascular necrosis** of femoral and humeral heads |

**Treatment**: **hyperbaric oxygen** chamber (recompression), then slow decompression.

Other air emboli: air entering **neck veins** during surgery or central line insertion (> 100 mL can be fatal), chest trauma.

> Rapid ascent → nitrogen bubbles → bends, chokes; treat with recompression.', '{"0": "Oxygen is used by tissues and does not stay as bubbles.\n\n**Would be correct if** the question asked about **oxygen toxicity** in divers breathing high-pressure oxygen (seizures).", "1": "CO2 is very soluble and quickly exhaled.\n\n**Would be correct if** the question asked which gas is used to inflate the abdomen in **laparoscopy** (CO2 embolism is rare because it dissolves fast).", "3": "CO poisons haemoglobin but does not form bubbles.\n\n**Would be correct if** a patient were found in a closed room with a **gas heater** and had headache and confusion.", "4": "Helium is added in deep-diving mixtures to reduce narcosis; it is not in normal air at significant levels.\n\n**Would be correct if** the diver had breathed **heliox**, where helium can also form bubbles on fast ascent."}'),
  ('PAT-0036', 'Pathology', 'Haemodynamic disorders', 'Amniotic fluid embolism', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'During labour, a woman suddenly becomes cyanotic, hypotensive and has a seizure, then bleeds from all puncture sites. At autopsy, what is found in the maternal pulmonary capillaries?', '["Fetal squamous cells, lanugo hair, fat and mucin", "Fat globules from bone marrow", "Nitrogen bubbles", "Thrombus from leg veins", "Tumour cells from the placenta"]', 0, 0, '**Amniotic fluid embolism** is rare but has high mortality. Amniotic fluid enters the maternal circulation through tears in the placental membranes or uterine veins. It contains **fetal squames, lanugo hair, vernix (fat) and mucin** from fetal gut, plus **tissue factor**.

```flow
Amniotic fluid enters maternal veins → pulmonary vessels
→ sudden hypoxia, cyanosis, shock (pulmonary vasospasm + anaphylactoid reaction)
→ tissue factor → DIC → bleeding
→ seizures, coma
```

At autopsy: **fetal squamous cells and lanugo hair** in maternal pulmonary capillaries.

> Labour + sudden shock + DIC → amniotic fluid embolism.', '{"1": "Marrow fat comes from fractures.\n\n**Would be correct if** the patient had a **femur fracture** 2 days earlier.", "2": "Nitrogen bubbles mean decompression sickness.\n\n**Would be correct if** the patient were a **diver** who ascended quickly.", "3": "Leg thrombi cause PE, usually in the days after delivery, not with immediate DIC during labour.\n\n**Would be correct if** the woman collapsed **10 days after a caesarean section** with a swollen leg.", "4": "Trophoblast can embolise, but it does not cause this acute syndrome.\n\n**Would be correct if** the question asked about lung metastases of **choriocarcinoma**."}'),
  ('PAT-0037', 'Pathology', 'Haemodynamic disorders', 'Endothelial anticoagulant properties', 'hard', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'Healthy endothelium normally prevents clotting. Which endothelial product binds thrombin and changes it so it activates protein C instead of making fibrin?', '["von Willebrand factor", "Tissue factor", "Plasminogen activator inhibitor-1", "Endothelin", "Thrombomodulin"]', 0, 4, '**Thrombomodulin** on endothelium binds **thrombin**. Bound thrombin no longer cleaves fibrinogen; instead it activates **protein C**, which (with **protein S**) inactivates **factors Va and VIIIa**.

## Endothelium: anti-clotting versus pro-clotting
| Anti-thrombotic (normal) | Pro-thrombotic (when injured) |
|---|---|
| **PGI2 and NO**: block platelet aggregation, vasodilate | **von Willebrand factor**: platelet adhesion |
| **ADPase**: breaks down ADP | **Tissue factor**: starts extrinsic pathway |
| **Thrombomodulin**: protein C activation | **PAI-1**: blocks fibrinolysis |
| **Heparin-like molecules**: help antithrombin | Endothelin: vasoconstriction |
| **tPA**: fibrinolysis | |

> Thrombomodulin turns thrombin from a clotter into an anticoagulant.', '{"0": "von Willebrand factor helps platelets **stick** to collagen.\n\n**Would be correct if** the question asked which endothelial product mediates **platelet adhesion** via GPIb.", "1": "Tissue factor **starts** clotting via factor VII.\n\n**Would be correct if** the question asked which molecule initiates the **extrinsic pathway** after injury.", "2": "PAI-1 **inhibits** fibrinolysis, favouring clots.\n\n**Would be correct if** the question asked which molecule blocks **tPA**.", "3": "Endothelin is a vasoconstrictor.\n\n**Would be correct if** the question asked about a peptide causing **vasoconstriction** in pulmonary hypertension (blocked by bosentan)."}'),
  ('PAT-0038', 'Pathology', 'Haemodynamic disorders', 'Compensated shock', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'A man loses 1 litre of blood in a road accident. His pulse is 120/min, skin is cold and clammy, and blood pressure is just maintained. Which response mainly keeps his pressure up?', '["Release of histamine causing vasodilation", "Increased nitric oxide production", "Vagal stimulation slowing the heart", "Baroreceptor-driven sympathetic activation causing tachycardia and vasoconstriction", "Release of atrial natriuretic peptide"]', 3, 3, 'In the **non-progressive (compensated) stage** of hypovolaemic shock, low pressure is sensed by **baroreceptors** (carotid sinus, aortic arch). **Sympathetic** output rises → **tachycardia**, stronger contraction, **vasoconstriction** of skin, gut and kidney (cold, clammy skin) to save blood for **brain and heart**. **RAAS** and **ADH** retain fluid.

```flow
Blood loss → BP ↓ → baroreceptors fire less → sympathetic ↑
→ HR ↑, contractility ↑, arteriolar constriction (skin, gut, kidney) → BP kept up
→ renin → angiotensin II + aldosterone → Na+ and water retained
→ ADH → water retained, vasoconstriction
If loss continues → progressive shock: tissue hypoxia, lactic acidosis, arterioles dilate → irreversible
```

## Classes of haemorrhage (approx.)
| Loss | Signs |
|---|---|
| < 15% | Minimal |
| 15–30% | **Tachycardia**, narrow pulse pressure |
| 30–40% | **Hypotension**, confusion, low urine |
| > 40% | Life-threatening |

> Compensation = baroreceptors → sympathetic → tachycardia + vasoconstriction.', '{"0": "Histamine vasodilation would worsen shock.\n\n**Would be correct if** the question asked about the cause of hypotension in **anaphylaxis**.", "1": "Nitric oxide dilates vessels and lowers pressure.\n\n**Would be correct if** the question asked about vasodilation in **septic shock**.", "2": "Vagal stimulation slows the heart, which would lower output.\n\n**Would be correct if** the question asked about **vasovagal syncope** (fainting with bradycardia).", "4": "ANP is released with **high** atrial pressure and causes salt loss.\n\n**Would be correct if** the question asked about a hormone released in **volume overload** or heart failure."}'),
  ('PAT-0039', 'Pathology', 'Haemodynamic disorders', 'Ischaemia and collateral supply', 'moderate', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'Why does occlusion of a branch of the splenic or renal artery reliably produce an infarct, while occlusion of a branch of the radial artery usually does not?', '["Kidney and spleen are less sensitive to hypoxia than the hand", "The radial artery carries more oxygen", "Kidney and spleen have dual blood supply", "Kidney and spleen have end-arterial supply with poor collaterals", "Infarcts only form in organs drained by the portal system"]', 3, 3, 'Whether occlusion causes an infarct depends on:

## Factors that decide infarction
| Factor | Effect |
|---|---|
| **Anatomy of supply** | **End arteries** (kidney, spleen, heart, retina) → infarct; **dual** or **rich anastomoses** (lung, liver, hand, circle of Willis) → often spared |
| **Rate of occlusion** | Slow occlusion lets **collaterals** develop |
| **Tissue vulnerability** | **Neurons** (3–5 min) > **myocytes** (20–30 min) > fibroblasts |
| **Blood oxygen** | Anaemia, hypoxaemia, heart failure make infarction more likely |

The **hand** has **palmar arches** linking radial and ulnar arteries, so one artery can be lost (Allen test checks this before radial cannulation).

> End arteries + sudden occlusion + sensitive tissue = infarct.', '{"0": "Kidney cells are actually more hypoxia-sensitive than skin of the hand.\n\n**Would be correct if** the question asked why **skeletal muscle** and fibroblasts survive ischaemia longer than renal tubules.", "1": "Blood oxygen content is the same in all arteries.\n\n**Would be correct if** the question compared arterial and **venous** blood oxygen.", "2": "Dual supply **protects** against infarction; kidney and spleen do not have it.\n\n**Would be correct if** the question asked about the **lung or liver**.", "4": "Portal drainage has nothing to do with infarction.\n\n**Would be correct if** the question asked which organs drain into the **portal vein** (spleen, gut, pancreas)."}'),
  ('PAT-0040', 'Pathology', 'Haemodynamic disorders', 'Hyperaemia versus congestion', 'easy', 'BRS Pathology Ch. 3; Robbins Basic Pathology (haemodynamic disorders, thromboembolism and shock)', 'Which statement correctly distinguishes active hyperaemia from passive congestion?', '["Hyperaemia is arteriolar dilation with bright red tissue; congestion is impaired venous outflow with blue-red tissue", "Hyperaemia is always due to heart failure; congestion is always due to exercise", "Both mean bleeding into tissue", "Hyperaemia causes cyanosis; congestion causes redness", "Congestion only occurs in the lungs"]', 0, 0, 'Both mean **more blood in a tissue**, but for opposite reasons.

## Compare
| | Hyperaemia (active) | Congestion (passive) |
|---|---|---|
| Cause | **Arteriolar dilation**: more blood **in** | **Reduced venous outflow**: blood **cannot get out** |
| Colour | **Bright red** (oxygenated) | **Blue-red** (deoxygenated, **cyanosis**) |
| Examples | Exercise, **inflammation**, blushing, menopause flush | **Heart failure**, DVT, venous obstruction, cirrhosis |
| Chronic effect | None | Hypoxia, atrophy, fibrosis, haemorrhage (nutmeg liver, heart failure cells) |

> Hyperaemia = more in (red); congestion = can''t get out (blue).', '{"1": "Heart failure causes **congestion**, and exercise causes **hyperaemia**: this is the wrong way round.\n\n**Would be correct if** the labels were swapped: exercise → hyperaemia; heart failure → congestion.", "2": "Neither term means bleeding; that is **haemorrhage**.\n\n**Would be correct if** the question asked about **haemorrhage**, where blood leaves the vessels.", "3": "Congestion causes cyanosis; hyperaemia causes redness.\n\n**Would be correct if** the terms were swapped.", "4": "Congestion occurs in many organs (liver, spleen, legs).\n\n**Would be correct if** the question asked about **left heart failure**, where congestion is mainly in the lungs."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0021' AND 'PAT-0040';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 40) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 40);
