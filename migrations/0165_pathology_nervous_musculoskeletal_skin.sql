-- PGET Paper I and FCPS Part 1: Pathology, Systemic pathology, 20 questions (PAT-0201 to PAT-0220).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0201', 'Pathology', 'Systemic pathology', 'Intracranial haemorrhage', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'After a blow to the temple, a young man is briefly unconscious, then talks normally for an hour before rapidly becoming drowsy with a dilated pupil. CT shows a biconvex (lens-shaped) collection that does not cross suture lines. Which vessel is torn?', '["Bridging veins (subdural haematoma)", "Berry aneurysm in the circle of Willis", "Lenticulostriate arteries", "Cavernous sinus", "Middle meningeal artery (epidural haematoma)"]', 0, 4, '**Epidural haematoma**: a **fracture of the temporal bone (pterion)** tears the **middle meningeal artery**. Arterial blood strips the dura from the skull, giving a **biconvex** collection limited by **sutures** (where dura is firmly attached). Classic **lucid interval**, then rapid deterioration and **transtentorial (uncal) herniation** (CN III → dilated pupil). Neurosurgical emergency.

## Intracranial bleeds
| Bleed | Vessel | CT | Setting |
|---|---|---|---|
| **Epidural** | **Middle meningeal artery** | **Biconvex**, stops at sutures | Temporal fracture, lucid interval |
| **Subdural** | **Bridging veins** | **Crescent**, crosses sutures | **Elderly, alcoholics** (brain atrophy), shaken babies; slow onset |
| **Subarachnoid** | **Berry aneurysm** (anterior communicating) | Blood in sulci, cisterns | **Worst headache of life**; ADPKD, Ehlers-Danlos; xanthochromia |
| **Intracerebral** | **Lenticulostriate** (Charcot-Bouchard microaneurysms) | Basal ganglia | **Hypertension** |
| Lobar | Amyloid angiopathy | Cortex | Elderly |

> Lucid interval + biconvex = epidural (middle meningeal artery).', '{"0": "Bridging veins give a **crescent-shaped subdural** haematoma that crosses sutures, often slowly.\n\n**Would be correct if** an **elderly alcoholic** had gradual confusion after a minor fall with a crescent on CT.", "1": "A ruptured berry aneurysm causes subarachnoid haemorrhage.\n\n**Would be correct if** the patient had a **sudden thunderclap headache** without trauma.", "2": "Lenticulostriate bleeds are hypertensive intracerebral haemorrhages in the basal ganglia.\n\n**Would be correct if** an older **hypertensive** patient had a putaminal bleed with hemiplegia.", "3": "Cavernous sinus problems cause eye signs (CN III, IV, V1, V2, VI) and are not a typical trauma bleed of this shape.\n\n**Would be correct if** the patient had **proptosis and ophthalmoplegia** after a facial infection (cavernous sinus thrombosis)."}'),
  ('PAT-0202', 'Pathology', 'Systemic pathology', 'Cerebral oedema and herniation', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A man with a large right hemisphere mass develops a dilated right pupil and left-sided weakness, then right-sided weakness as well. Which herniation explains the dilated pupil?', '["Subfalcine herniation compressing the anterior cerebral artery", "Uncal (transtentorial) herniation compressing the oculomotor nerve", "Tonsillar herniation compressing the medulla", "Upward cerebellar herniation", "Central herniation through the foramen magnum only"]', 1, 1, '## Brain herniations
| Type | What moves | Effects |
|---|---|---|
| **Subfalcine (cingulate)** | Cingulate gyrus under the falx | Compresses **ACA** → leg weakness |
| **Uncal (transtentorial)** | Medial temporal lobe (uncus) over the tentorium | **CN III** compression → **ipsilateral dilated pupil**, ptosis; **PCA** compression → occipital infarct; **contralateral cerebral peduncle** squeezed against the tentorium (**Kernohan notch**) → weakness on the **same side** as the lesion (false localising) |
| **Tonsillar** | Cerebellar tonsils through foramen magnum | Medulla compressed → **respiratory and cardiac arrest** |
| Central | Diencephalon down | **Duret haemorrhages** in the pons (stretched paramedian arteries) |

The pupil dilates first because **parasympathetic fibres** run on the **outside** of CN III.

> Uncal herniation: ipsilateral blown pupil (CN III), Duret haemorrhages.', '{"0": "Subfalcine herniation compresses the ACA and does not dilate the pupil.\n\n**Would be correct if** the patient developed **contralateral leg weakness** from ACA compression.", "2": "Tonsillar herniation kills by medullary compression.\n\n**Would be correct if** the patient had sudden **apnoea and bradycardia** after a lumbar puncture with raised pressure.", "3": "Upward herniation follows posterior fossa masses.\n\n**Would be correct if** a **cerebellar mass** pushed tissue up through the tentorial notch.", "4": "Central herniation causes Duret haemorrhages and decerebrate posture, but the early dilated pupil points to uncal herniation.\n\n**Would be correct if** the question asked about the cause of **Duret haemorrhages** in the pons."}'),
  ('PAT-0203', 'Pathology', 'Systemic pathology', 'Brain tumours', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 60-year-old has a rapidly growing tumour crossing the corpus callosum (''butterfly'' lesion). Histology shows pleomorphic astrocytic cells, necrosis with pseudopalisading tumour cells, and microvascular proliferation; IDH is wild type. What is it?', '["Meningioma", "Glioblastoma (WHO grade 4)", "Oligodendroglioma", "Pilocytic astrocytoma", "Medulloblastoma"]', 1, 1, '**Glioblastoma** is the **most common malignant primary brain tumour in adults** and has a very poor prognosis (~15 months). It often crosses the **corpus callosum** (butterfly glioma). Hallmarks: **pseudopalisading necrosis** and **microvascular (glomeruloid) proliferation**; **GFAP** positive. Most are **IDH wild type** (primary); EGFR amplification.

## Brain tumours
| Tumour | Age | Clues |
|---|---|---|
| **Metastases** | Adults | **Most common** brain tumour overall; grey-white junction; lung, breast, melanoma, kidney, colon |
| **Glioblastoma** | Adults | Pseudopalisading necrosis, butterfly |
| **Meningioma** | Adults, women | Dural-based, **psammoma bodies**, whorls; benign; NF2 |
| **Schwannoma** | Adults | Cerebellopontine angle, **Antoni A/B**, **Verocay bodies**, S-100; bilateral in **NF2** |
| **Oligodendroglioma** | Adults | **Fried egg** cells, **chicken-wire** vessels, calcification; **1p/19q codeletion**, IDH mutant |
| **Pilocytic astrocytoma** | **Children** | Cerebellar cyst with mural nodule, **Rosenthal fibres**; benign |
| **Medulloblastoma** | **Children** | Cerebellar vermis, small blue cells, **Homer Wright rosettes**; drop metastases |
| **Ependymoma** | Children | 4th ventricle, **perivascular pseudorosettes**, hydrocephalus |
| **Craniopharyngioma** | Children | Suprasellar, calcified, Rathke pouch |

> Adult + butterfly + pseudopalisading necrosis = glioblastoma.', '{"0": "Meningiomas are dural-based, slow-growing and benign, with psammoma bodies.\n\n**Would be correct if** a woman had a **dural-based** extra-axial mass with whorls and psammoma bodies.", "2": "Oligodendroglioma has fried egg cells and calcification, IDH mutant with 1p/19q loss.\n\n**Would be correct if** a frontal tumour had **calcification** and fried egg cells in a younger adult with seizures.", "3": "Pilocytic astrocytoma is a benign childhood cerebellar tumour.\n\n**Would be correct if** a **child** had a cerebellar cyst with mural nodule and Rosenthal fibres.", "4": "Medulloblastoma is a malignant childhood cerebellar tumour of small blue cells.\n\n**Would be correct if** a **child** had a vermis tumour with Homer Wright rosettes."}'),
  ('PAT-0204', 'Pathology', 'Systemic pathology', 'Multiple sclerosis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 28-year-old woman has had episodes of painful visual loss in one eye and, months later, numbness of the legs. MRI shows periventricular white matter plaques, and CSF shows oligoclonal IgG bands. What is the basic pathology?', '["Loss of dopaminergic neurons in the substantia nigra", "Autoimmune T cell-mediated demyelination of the CNS with relative preservation of axons early", "Viral destruction of oligodendrocytes by JC virus", "Degeneration of upper and lower motor neurons", "Demyelination of peripheral nerves"]', 1, 1, '**Multiple sclerosis**: autoimmune (**Th1, Th17** and B cells) attack on **CNS myelin**, producing **plaques** "**disseminated in time and space**". Typical sites: **periventricular** white matter (Dawson fingers), optic nerves, brainstem, cerebellum, spinal cord. Axons are relatively spared early; later axonal loss causes permanent disability.

## Clues
| Feature | |
|---|---|
| Patients | Young **women**, northern latitudes, low vitamin D, **EBV**, HLA-DR2 |
| Symptoms | **Optic neuritis**, **internuclear ophthalmoplegia** (MLF), sensory loss, weakness, **Lhermitte sign**, **Uhthoff** (worse with heat), bladder problems |
| CSF | **Oligoclonal IgG bands**, raised IgG index |

## Other demyelinating diseases
| Disease | Feature |
|---|---|
| **PML** | **JC virus** kills oligodendrocytes in immunosuppression (HIV, natalizumab) |
| **Central pontine myelinolysis** | **Rapid correction of hyponatraemia** |
| **Guillain-Barré** | **Peripheral** demyelination |
| Leukodystrophies | Inherited (metachromatic, Krabbe, adrenoleukodystrophy) |

> Young woman + optic neuritis + periventricular plaques + oligoclonal bands = MS.', '{"0": "Loss of nigral dopamine neurons is Parkinson disease.\n\n**Would be correct if** an older patient had **resting tremor**, rigidity and bradykinesia.", "2": "JC virus destroys oligodendrocytes in **PML**, in immunosuppressed patients.\n\n**Would be correct if** a patient with **AIDS** or on natalizumab developed progressive multifocal white matter lesions.", "3": "Upper and lower motor neuron degeneration is ALS.\n\n**Would be correct if** the patient had **fasciculations**, wasting and brisk reflexes with no sensory loss.", "4": "Peripheral demyelination is Guillain-Barré or CIDP.\n\n**Would be correct if** the patient had **ascending weakness** with areflexia after diarrhoea."}'),
  ('PAT-0205', 'Pathology', 'Systemic pathology', 'Neurodegenerative diseases', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'An elderly man has resting tremor, rigidity and slow movements. At autopsy the substantia nigra is pale. Which microscopic inclusion is characteristic?', '["Neurofibrillary tangles of tau", "Pick bodies of tau", "Negri bodies", "Hirano bodies only", "Lewy bodies made of α-synuclein"]', 0, 4, '**Parkinson disease**: loss of **dopaminergic neurons** of the **substantia nigra pars compacta** (pale nigra), with **Lewy bodies**: round eosinophilic cytoplasmic inclusions of **α-synuclein**.

## Neurodegenerative inclusions
| Disease | Inclusion / lesion |
|---|---|
| **Parkinson** | **Lewy bodies** (α-synuclein) in nigra |
| **Dementia with Lewy bodies** | Cortical Lewy bodies; visual hallucinations, fluctuations |
| **Alzheimer** | **Neuritic plaques** (Aβ amyloid) + **neurofibrillary tangles** (hyperphosphorylated **tau**); hippocampus, nucleus basalis (ACh ↓) |
| **Frontotemporal dementia (Pick)** | **Pick bodies** (tau), frontal and temporal atrophy, behaviour change |
| **Huntington** | **Caudate atrophy**, CAG repeat, GABA neurons lost |
| **Prion (CJD)** | **Spongiform** change, PrPSc |
| **Rabies** | **Negri bodies** (Purkinje, hippocampus) |

> Parkinson: nigra pale + Lewy bodies (α-synuclein).', '{"0": "Neurofibrillary tangles plus amyloid plaques define Alzheimer disease.\n\n**Would be correct if** the patient had **progressive memory loss** with hippocampal atrophy.", "1": "Pick bodies are found in frontotemporal dementia.\n\n**Would be correct if** a 55-year-old had **personality change** and frontal atrophy.", "2": "Negri bodies are found in rabies.\n\n**Would be correct if** the patient had **hydrophobia** after a dog bite.", "3": "Hirano bodies are non-specific actin inclusions in ageing and Alzheimer.\n\n**Would be correct if** the question asked about eosinophilic rod-shaped inclusions in the **hippocampus** of elderly brains."}'),
  ('PAT-0206', 'Pathology', 'Systemic pathology', 'Meningitis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 19-year-old student has fever, neck stiffness and a non-blanching purpuric rash. CSF shows high neutrophils, high protein and very low glucose. Gram stain shows gram-negative diplococci. What is the organism?', '["Streptococcus pneumoniae", "Listeria monocytogenes", "Haemophilus influenzae type b", "Neisseria meningitidis", "Enterovirus"]', 3, 3, '**Bacterial meningitis** gives a **neutrophilic** CSF with **high protein** and **low glucose**. **Gram-negative diplococci** + **petechial/purpuric rash** = ***Neisseria meningitidis***. Spreads in crowded settings (hostels, Hajj). Can cause **Waterhouse-Friderichsen syndrome** (adrenal haemorrhage, DIC, shock).

## CSF patterns
| | Cells | Protein | Glucose |
|---|---|---|---|
| **Bacterial** | **Neutrophils ↑↑** | ↑ | **↓↓** |
| **Viral** | **Lymphocytes** | Normal or mildly ↑ | **Normal** |
| **TB / fungal** | Lymphocytes | **↑↑** | **↓** |

## Organisms by age
| Age | Organisms |
|---|---|
| **Newborn** | **Group B strep**, ***E. coli***, ***Listeria*** |
| Children, young adults | ***N. meningitidis***, *S. pneumoniae*, (Hib if unvaccinated) |
| **Adults** | ***S. pneumoniae*** (most common) |
| **Elderly, immunosuppressed** | *S. pneumoniae*, ***Listeria*** |

> Gram-negative diplococci + purpuric rash = meningococcus.', '{"0": "Pneumococci are gram-positive diplococci (lancet-shaped).\n\n**Would be correct if** an **adult** after otitis or pneumonia had gram-positive diplococci in CSF.", "1": "Listeria is a gram-positive rod in newborns, elderly and immunosuppressed.\n\n**Would be correct if** a **pregnant woman''s newborn** or an elderly patient had gram-positive rods.", "2": "Hib is a gram-negative coccobacillus, now rare after vaccination.\n\n**Would be correct if** an **unvaccinated** infant had gram-negative coccobacilli.", "4": "Enteroviral meningitis gives a lymphocytic CSF with normal glucose.\n\n**Would be correct if** CSF showed **lymphocytes with normal glucose** in summer."}'),
  ('PAT-0207', 'Pathology', 'Systemic pathology', 'Osteoporosis and osteomalacia', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 70-year-old woman has a vertebral compression fracture after minimal trauma. Serum calcium, phosphate, alkaline phosphatase and PTH are all normal. What is the most likely diagnosis?', '["Osteomalacia", "Paget disease of bone", "Primary hyperparathyroidism", "Postmenopausal osteoporosis", "Multiple myeloma"]', 3, 3, '**Osteoporosis**: reduced bone **mass** with **normal mineralisation**, so **blood tests are normal**. Diagnosis by **DEXA** (T-score ≤ −2.5). After menopause, low **oestrogen** increases **RANKL** and osteoclast activity → **trabecular** bone loss first → **vertebral crush fractures** (kyphosis, height loss), hip and **distal radius (Colles)** fractures.

## Metabolic bone disease
| Disease | Calcium | Phosphate | ALP | PTH |
|---|---|---|---|---|
| **Osteoporosis** | N | N | N | N |
| **Osteomalacia / rickets** (vitamin D lack) | ↓ or N | **↓** | **↑** | **↑** |
| **Primary hyperparathyroidism** | **↑** | ↓ | ↑ | **↑** |
| **Paget disease** | N | N | **↑↑** | N |
| Renal osteodystrophy | ↓ | **↑** | ↑ | ↑↑ |

Other causes of osteoporosis: **steroids**, immobility, hyperthyroidism, smoking, alcohol, heparin.

> Fragility fracture + all bloods normal = osteoporosis.', '{"0": "Osteomalacia has low phosphate, high ALP and high PTH (poor mineralisation).\n\n**Would be correct if** the woman had **bone pain**, proximal weakness, low vitamin D and Looser zones.", "1": "Paget disease raises ALP greatly.\n\n**Would be correct if** an elderly man had an **enlarging skull**, hearing loss and very high ALP.", "2": "Hyperparathyroidism raises calcium and PTH.\n\n**Would be correct if** blood tests showed **high calcium with high PTH**.", "4": "Myeloma causes lytic lesions, anaemia, high calcium and an M spike.\n\n**Would be correct if** she had **anaemia, renal impairment** and a monoclonal band."}'),
  ('PAT-0208', 'Pathology', 'Systemic pathology', 'Bone tumours', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 15-year-old boy has pain and swelling above the knee. X-ray of the distal femoral metaphysis shows bone destruction with a ''sunburst'' pattern and a Codman triangle. Biopsy shows malignant cells making osteoid. What is the tumour?', '["Osteosarcoma", "Ewing sarcoma", "Giant cell tumour", "Chondrosarcoma", "Osteochondroma"]', 0, 0, '**Osteosarcoma**: the most common **primary malignant bone tumour** (excluding myeloma). Peaks in **adolescents** during growth spurts, at the **metaphysis** around the **knee** (distal femur, proximal tibia). Malignant cells make **osteoid**. X-ray: **sunburst** pattern, **Codman triangle** (lifted periosteum). Risk: **RB** mutation (hereditary retinoblastoma), **Li-Fraumeni**, **Paget disease** and radiation in older adults. Spreads to **lungs**.

## Bone tumours by site and age
| Tumour | Age | Site | Clue |
|---|---|---|---|
| **Osteosarcoma** | Teens | **Metaphysis**, knee | Sunburst, Codman |
| **Ewing sarcoma** | Children, teens | **Diaphysis**, pelvis | **Onion-skin**, small round blue cells, **CD99**, **t(11;22)** |
| **Giant cell tumour** | 20–40 | **Epiphysis**, knee | **Soap bubble**, osteoclast-like giant cells |
| **Chondrosarcoma** | Older adults | Pelvis, proximal femur | Malignant cartilage |
| **Osteochondroma** | Teens | Metaphysis | Most common **benign** bone tumour; cartilage-capped bony outgrowth |
| **Osteoid osteoma** | Young | Cortex | Night pain relieved by **NSAIDs** |

> Teen + knee metaphysis + sunburst + osteoid = osteosarcoma.', '{"1": "Ewing sarcoma arises in the diaphysis with an onion-skin reaction and small round cells.\n\n**Would be correct if** a child had a **mid-shaft** lesion with onion-skin periosteum and CD99-positive small round cells.", "2": "Giant cell tumour is epiphyseal in young adults with a soap-bubble look.\n\n**Would be correct if** a **30-year-old** had an epiphyseal lytic soap-bubble lesion at the knee.", "3": "Chondrosarcoma makes malignant cartilage in older adults.\n\n**Would be correct if** a **60-year-old** had a pelvic tumour of malignant cartilage.", "4": "Osteochondroma is a benign cartilage-capped bony outgrowth.\n\n**Would be correct if** a teenager had a **painless bony lump** pointing away from the knee joint."}'),
  ('PAT-0209', 'Pathology', 'Systemic pathology', 'Arthritis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 45-year-old woman has symmetrical swelling of the MCP and PIP joints with morning stiffness lasting 2 hours. Anti-CCP antibodies are positive. What is the main lesion in the joints?', '["Cartilage wear with osteophytes and subchondral sclerosis", "Monosodium urate crystal deposition", "Calcium pyrophosphate deposition in cartilage", "Septic destruction by Staphylococcus aureus", "Pannus: inflamed proliferating synovium that erodes cartilage and bone"]', 0, 4, '**Rheumatoid arthritis**: autoimmune **synovitis**. CD4 T cells, B cells, macrophages and **TNF, IL-6** cause synovial proliferation → **pannus**, which **erodes** cartilage and bone. **Citrullinated** proteins are targets (**anti-CCP**, most specific; smoking increases citrullination). **HLA-DR4**.

## RA versus osteoarthritis
| | **RA** | **OA** |
|---|---|---|
| Mechanism | Autoimmune synovitis, **pannus** | **Cartilage degeneration** (wear) |
| Joints | **MCP, PIP, wrists**, symmetrical; **spares DIP** | **DIP** (Heberden), PIP (Bouchard), **knees, hips**, first CMC |
| Stiffness | **> 1 hour**, improves with use | < 30 min, worse with use |
| X-ray | **Erosions**, juxta-articular osteopenia | **Osteophytes**, joint space narrowing, subchondral **sclerosis and cysts** |
| Deformities | **Ulnar deviation, swan neck, boutonnière** | |
| Systemic | Nodules, lung fibrosis, anaemia, vasculitis, **Felty** (splenomegaly, neutropenia), amyloid | None |

> Symmetrical small joints + long morning stiffness + anti-CCP = RA (pannus).', '{"0": "Cartilage wear with osteophytes is osteoarthritis.\n\n**Would be correct if** an older patient had **DIP nodes**, knee pain worse with use and osteophytes.", "1": "Urate crystals cause gout.\n\n**Would be correct if** a man had a **red, hot big toe** after alcohol with negatively birefringent needles.", "2": "CPPD causes pseudogout, often in the knee of older people.\n\n**Would be correct if** an elderly patient had an acute knee with **rhomboid positively birefringent** crystals and chondrocalcinosis.", "3": "Septic arthritis is usually a single hot joint with fever.\n\n**Would be correct if** one **knee** were hot and swollen with pus and gram-positive cocci in clusters."}'),
  ('PAT-0210', 'Pathology', 'Systemic pathology', 'Gout', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A man has sudden severe pain and redness of the first metatarsophalangeal joint after a feast and alcohol. Joint fluid contains needle-shaped crystals. How do the crystals appear under polarised light?', '["Positively birefringent rhomboid crystals", "Apple-green birefringence after Congo red", "Negatively birefringent (yellow when parallel to the compensator axis)", "Non-birefringent cholesterol plates", "Maltese cross pattern"]', 2, 2, '**Gout**: **monosodium urate** crystals deposit in joints when urate is high. Crystals are **needle-shaped** and **negatively birefringent** (**yellow** when parallel to the slow axis of the red compensator, blue when perpendicular). Neutrophils engulf crystals → **NLRP3 inflammasome** → **IL-1β** → intense inflammation.

## Gout versus pseudogout
| | **Gout** | **Pseudogout (CPPD)** |
|---|---|---|
| Crystal | Monosodium urate | Calcium pyrophosphate |
| Shape | **Needle** | **Rhomboid** |
| Birefringence | **Negative** (yellow parallel) | **Weakly positive** (blue parallel) |
| Joint | **Big toe** (podagra) | **Knee**, wrist |
| X-ray | Punched-out erosions with overhanging edges | **Chondrocalcinosis** |

## Hyperuricaemia
| Overproduction | Underexcretion (most) |
|---|---|
| **Lesch-Nyhan** (HGPRT), **tumour lysis**, myeloproliferative, psoriasis | **Thiazides**, loop diuretics, alcohol, renal failure, low-dose aspirin, ketoacidosis, lead |

**Tophi**: urate deposits with giant cells (ear, olecranon). Treatment: acute — NSAIDs, colchicine, steroids; long term — **allopurinol**, febuxostat.

> Gout: needle-shaped, negatively birefringent urate crystals.', '{"0": "Positively birefringent rhomboid crystals are calcium pyrophosphate.\n\n**Would be correct if** an elderly patient had an acute **knee** with chondrocalcinosis.", "1": "Apple-green birefringence with Congo red is amyloid.\n\n**Would be correct if** the question asked about **amyloid** deposits in tissue.", "3": "Cholesterol crystals are flat notched plates in chronic effusions.\n\n**Would be correct if** fluid came from a long-standing **rheumatoid** effusion.", "4": "Maltese crosses are lipid droplets (nephrotic urine) or some steroid crystals.\n\n**Would be correct if** the question asked about **fatty casts** in nephrotic syndrome."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0211', 'Pathology', 'Systemic pathology', 'Seronegative spondyloarthropathies', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 25-year-old man has low back pain and stiffness that is worse in the morning and improves with exercise. X-ray shows sacroiliitis and a ''bamboo spine''. Which genetic marker is strongly associated?', '["HLA-DR4", "HLA-DR3", "HLA-DQ2", "HLA-B27", "HLA-B51"]', 3, 3, '**Ankylosing spondylitis**: chronic inflammation of the **sacroiliac joints** and spine, especially at **entheses** (ligament insertions). Ossification forms **syndesmophytes** → **bamboo spine**, fused vertebrae. **Rheumatoid factor negative**. ~90% carry **HLA-B27**. IL-17 and TNF are key (anti-TNF drugs work).

## Seronegative spondyloarthropathies (PAIR, HLA-B27)
| Disease | Clues |
|---|---|
| **P**soriatic arthritis | **DIP** joints, **pencil-in-cup**, dactylitis, nail pitting |
| **A**nkylosing spondylitis | Young men, back pain, **anterior uveitis**, **aortic regurgitation**, apical lung fibrosis |
| **I**BD-associated | Crohn, UC |
| **R**eactive arthritis | After **Chlamydia** or GI infection (*Salmonella*, *Shigella*, *Campylobacter*, *Yersinia*): **urethritis, conjunctivitis, arthritis** |

## HLA links
| HLA | Disease |
|---|---|
| **B27** | Spondyloarthropathies |
| **DR4** | **Rheumatoid arthritis**, type 1 DM |
| **DR3** | Type 1 DM, Graves, SLE, coeliac |
| **DQ2/DQ8** | **Coeliac** |
| **B51** | **Behçet** |

> Young man + inflammatory back pain + bamboo spine = ankylosing spondylitis (HLA-B27).', '{"0": "HLA-DR4 is linked to rheumatoid arthritis.\n\n**Would be correct if** the patient had **symmetrical small-joint** arthritis with anti-CCP.", "1": "HLA-DR3 is linked to type 1 diabetes, Graves and SLE.\n\n**Would be correct if** the question asked about **Graves disease** or SLE susceptibility.", "2": "HLA-DQ2 is linked to coeliac disease.\n\n**Would be correct if** the patient had **villous atrophy** with anti-tTG.", "4": "HLA-B51 is linked to Behçet disease.\n\n**Would be correct if** the patient had **oral and genital ulcers** with uveitis."}'),
  ('PAT-0212', 'Pathology', 'Systemic pathology', 'Muscle diseases', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 50-year-old woman has proximal muscle weakness, a heliotrope (violaceous) rash on the eyelids and scaly red papules over the knuckles. Which complication should be screened for?', '["Thymoma", "Hepatitis C", "An underlying malignancy, especially ovarian, lung and gastrointestinal cancer", "Hypothyroidism only", "Small cell lung cancer causing Lambert-Eaton"]', 2, 2, '**Dermatomyositis**: inflammatory myopathy with skin signs: **heliotrope rash**, **Gottron papules** (knuckles), shawl sign, mechanic''s hands. **Complement-mediated** injury to small vessels → **perifascicular atrophy**. CK raised. Antibodies: **anti-Mi-2**, anti-Jo-1 (with interstitial lung disease), anti-TIF1γ (cancer).

**Malignancy** is linked in adults (~15–25%): **ovary**, lung, stomach, colon, pancreas, lymphoma. Screen at diagnosis.

## Inflammatory myopathies
| | Dermatomyositis | Polymyositis | Inclusion body myositis |
|---|---|---|---|
| Skin | **Yes** | No | No |
| Mechanism | **Complement**, CD4, perifascicular | **CD8 T cells** inside fascicles | Degenerative + inflammation |
| Muscles | Proximal | Proximal | **Finger flexors, quadriceps**, > 50 |
| Biopsy | Perifascicular atrophy | Endomysial CD8 cells | **Rimmed vacuoles** |

> Heliotrope + Gottron + proximal weakness = dermatomyositis → look for cancer.', '{"0": "Thymoma is linked to **myasthenia gravis**.\n\n**Would be correct if** the patient had **fatigable** ptosis with anti-AChR antibodies.", "1": "Hepatitis C is linked to cryoglobulinaemia and MPGN, not dermatomyositis.\n\n**Would be correct if** the patient had **palpable purpura** and low C4 with hepatitis C.", "3": "Hypothyroidism can cause myopathy but not these skin signs.\n\n**Would be correct if** the patient had **slow reflexes**, weight gain and raised CK with high TSH.", "4": "Lambert-Eaton is linked to small cell carcinoma, not dermatomyositis skin signs.\n\n**Would be correct if** a smoker had proximal weakness that **improved with repeated effort**."}'),
  ('PAT-0213', 'Pathology', 'Systemic pathology', 'Skin tumours', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 65-year-old farmer has a pearly papule with rolled edges and telangiectasias on the nose that has slowly enlarged and ulcerated. Histology shows nests of basaloid cells with peripheral palisading. How does this tumour usually behave?', '["Metastasises early to lymph nodes", "Locally invasive and destructive but rarely metastasises", "Always regresses spontaneously", "Arises from melanocytes", "Is caused mainly by HPV"]', 1, 1, '**Basal cell carcinoma**: the **most common skin cancer** (and the most common cancer in fair-skinned people). On **sun-exposed** skin (upper face, nose). **Pearly** papule, **rolled** edges, **telangiectasia**, central ulcer (**rodent ulcer**). Nests of **basaloid** cells with **peripheral palisading** and retraction clefts. **Hedgehog pathway (PTCH)** mutations; Gorlin syndrome. Locally destructive, **rarely metastasises**.

## Skin cancers
| Tumour | Clues | Spread |
|---|---|---|
| **BCC** | Pearly, rolled edge, upper face | Rarely |
| **Squamous cell carcinoma** | Scaly, ulcerated, **lower lip**, keratin pearls; **actinic keratosis** precursor; also burns scars (**Marjolin ulcer**), arsenic, immunosuppression, HPV | Sometimes |
| **Melanoma** | **ABCDE**: Asymmetry, Border, Colour, Diameter > 6 mm, Evolution; **BRAF V600E**; **depth (Breslow)** = prognosis | Often |
| **Keratoacanthoma** | Rapid dome with keratin crater; regresses | |
| **Seborrhoeic keratosis** | Benign "stuck-on", horn cysts; sudden many = **Leser-Trélat** (GI cancer) | |

> Pearly papule + palisading basaloid nests = BCC (local, rarely spreads).', '{"0": "Early nodal spread is more typical of melanoma.\n\n**Would be correct if** the lesion were a **melanoma** with deep Breslow thickness.", "2": "BCC does not regress; keratoacanthoma may.\n\n**Would be correct if** the lesion were a **rapidly growing crater** that shrank over weeks (keratoacanthoma).", "3": "Melanocytic origin defines melanoma.\n\n**Would be correct if** the lesion were an **irregular pigmented** lesion of melanocytes.", "4": "HPV is linked to some squamous carcinomas, not BCC.\n\n**Would be correct if** the question asked about **SCC** in immunosuppressed transplant patients."}'),
  ('PAT-0214', 'Pathology', 'Systemic pathology', 'Melanoma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'Which single feature of a primary cutaneous melanoma best predicts the risk of metastasis?', '["Colour of the lesion", "Diameter on the skin surface", "Breslow thickness (depth of invasion in millimetres)", "Patient''s age", "Presence of hair in the lesion"]', 2, 2, '**Melanoma** grows first **radially** (horizontally in the epidermis; low metastatic risk) then **vertically** into the dermis. **Breslow thickness** (from the granular layer to the deepest tumour cell) is the **most important prognostic factor**: deeper tumour reaches lymphatics and vessels.

## Melanoma facts
| Topic | |
|---|---|
| Risk | **Intermittent intense UV** (sunburns), fair skin, many or atypical naevi, family history (**CDKN2A**), xeroderma pigmentosum |
| Mutations | **BRAF V600E** (target for vemurafenib), NRAS, KIT (acral, mucosal) |
| Markers | **S-100, HMB-45, Melan-A, SOX10** |
| Types | **Superficial spreading** (most common), nodular (vertical early), lentigo maligna (elderly face), **acral lentiginous** (palms, soles, nails; most common in darker skin) |
| Treatment | Excision; immunotherapy (anti-PD-1) |

> Melanoma prognosis = Breslow depth.', '{"0": "Colour variation is a warning sign, not the main prognostic factor.\n\n**Would be correct if** the question asked about the **C** in the ABCDE warning signs.", "1": "Surface diameter matters less than depth.\n\n**Would be correct if** the question asked about the **D** (> 6 mm) warning sign.", "3": "Age affects outcome a little but is not the best predictor.\n\n**Would be correct if** the question asked about general **demographic** risk factors.", "4": "Hair in a lesion does not predict behaviour.\n\n**Would be correct if** the question asked about **congenital** naevi, which often contain hair."}'),
  ('PAT-0215', 'Pathology', 'Systemic pathology', 'Blistering skin diseases', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 60-year-old has flaccid blisters that rupture easily, painful oral erosions and a positive Nikolsky sign. Immunofluorescence shows IgG in a ''fishnet'' pattern between keratinocytes. Which protein is targeted?', '["Desmoglein 3 (and 1) in desmosomes: pemphigus vulgaris", "BP180/BP230 in hemidesmosomes: bullous pemphigoid", "Type VII collagen", "Tissue transglutaminase in dermal papillae", "Keratin 5 and 14"]', 0, 0, '**Pemphigus vulgaris**: IgG against **desmoglein 3 (and 1)** in **desmosomes** (type II hypersensitivity) → keratinocytes separate (**acantholysis**) **above the basal layer** (suprabasal; basal cells look like "tombstones"). Blisters are **flaccid**, rupture easily, **oral mucosa** involved, **Nikolsky positive**. Potentially fatal (infection, fluid loss).

## Blistering diseases
| | **Pemphigus vulgaris** | **Bullous pemphigoid** | **Dermatitis herpetiformis** |
|---|---|---|---|
| Target | **Desmoglein** (desmosome) | **BP180/BP230** (hemidesmosome) | **Epidermal transglutaminase** |
| Split | **Intraepidermal** (suprabasal) | **Subepidermal** | Subepidermal at dermal papillae |
| Blisters | **Flaccid** | **Tense** | Itchy vesicles on elbows, knees |
| Mouth | **Yes** | Rare | No |
| Nikolsky | **Positive** | Negative | — |
| IF | **Fishnet** intercellular | **Linear** along basement membrane | **Granular IgA** in papillae |
| Patient | Middle-aged | **Elderly** | **Coeliac** |

> Flaccid blisters + mouth + Nikolsky + fishnet IgG = pemphigus (desmoglein).', '{"1": "Hemidesmosome antibodies cause **bullous pemphigoid** with tense blisters.\n\n**Would be correct if** an **elderly** patient had **tense** blisters, no mouth lesions and **linear** IgG.", "2": "Type VII collagen antibodies cause **epidermolysis bullosa acquisita**.\n\n**Would be correct if** blisters formed at **trauma sites** with scarring and milia.", "3": "Transglutaminase-related IgA in dermal papillae is **dermatitis herpetiformis**.\n\n**Would be correct if** a patient with **coeliac disease** had itchy vesicles on the elbows.", "4": "Keratin 5/14 mutations cause **epidermolysis bullosa simplex**, inherited not autoimmune.\n\n**Would be correct if** a **child** had blisters from birth after minor friction."}'),
  ('PAT-0216', 'Pathology', 'Systemic pathology', 'Psoriasis', 'easy', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A man has well-demarcated red plaques with silvery scales on his elbows and knees; removing a scale causes pinpoint bleeding. Histology shows thickened epidermis with elongated rete ridges, parakeratosis and neutrophil collections in the stratum corneum. What are these neutrophil collections called?', '["Pautrier microabscesses", "Civatte bodies", "Councilman bodies", "Pseudopalisading", "Munro microabscesses"]', 0, 4, '**Psoriasis**: immune disease driven by **Th17 / IL-23** and **TNF** → rapid keratinocyte turnover. Plaques on **extensor** surfaces, scalp, nails (**pitting, onycholysis**). **Auspitz sign**: pinpoint bleeding when scale is removed (thin suprapapillary plates over dilated capillaries). **Koebner** phenomenon: lesions at sites of injury.

## Histology
| Feature | |
|---|---|
| **Acanthosis** with **regular elongation of rete ridges** | |
| **Parakeratosis** (nuclei kept in stratum corneum) | |
| Thin or absent **granular layer** | |
| **Munro microabscesses** (neutrophils in stratum corneum) | |
| Dilated capillaries in dermal papillae | |

Linked to **psoriatic arthritis** (HLA-B27, HLA-Cw6). Treatments: topical steroids, vitamin D analogues, methotrexate, anti-TNF, **anti-IL-17**, anti-IL-23.

## Other microabscesses and bodies
| Term | Disease |
|---|---|
| **Pautrier** | **Mycosis fungoides** (atypical T cells in epidermis) |
| **Civatte** | **Lichen planus** (apoptotic keratinocytes) |
| **Councilman** | Viral hepatitis |

> Psoriasis: parakeratosis + Munro microabscesses + Auspitz sign.', '{"0": "Pautrier microabscesses are lymphocytes of **mycosis fungoides**.\n\n**Would be correct if** the plaques contained **atypical CD4 T cells** in the epidermis.", "1": "Civatte bodies are apoptotic keratinocytes in **lichen planus**.\n\n**Would be correct if** the patient had **purple, polygonal, pruritic** papules with Wickham striae.", "2": "Councilman bodies are apoptotic hepatocytes.\n\n**Would be correct if** the question asked about **viral hepatitis**.", "3": "Pseudopalisading describes necrosis in glioblastoma.\n\n**Would be correct if** the question asked about a **brain tumour** with necrosis."}'),
  ('PAT-0217', 'Pathology', 'Systemic pathology', 'Muscular and neuromuscular disorders', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 5-year-old girl has progressive gait ataxia, absent ankle reflexes, upgoing plantars, pes cavus and later develops hypertrophic cardiomyopathy and diabetes. Which repeat expansion is responsible?', '["GAA repeat in frataxin (Friedreich ataxia)", "CAG repeat in huntingtin", "CTG repeat in DMPK", "CGG repeat in FMR1", "Deletion in SMN1"]', 0, 0, '**Friedreich ataxia** (autosomal recessive, the most common inherited ataxia): **GAA repeat** in **frataxin** (chromosome 9) → less frataxin → **mitochondrial iron** accumulation → oxidative damage.

## Degeneration
| Tract | Result |
|---|---|
| **Spinocerebellar tracts** | **Ataxia** |
| **Dorsal columns** | Loss of position and vibration |
| **Corticospinal tracts** | Weakness, **extensor plantars** |
| **Dorsal root ganglia** / peripheral nerves | **Absent reflexes** |

Other: **pes cavus**, **kyphoscoliosis**, **hypertrophic cardiomyopathy** (most common cause of death), **diabetes**, dysarthria. Onset in childhood or teens.

> Child + ataxia + absent reflexes + up-going plantars + HCM = Friedreich (GAA, frataxin).', '{"1": "CAG in huntingtin causes Huntington disease (chorea, dementia) in adults.\n\n**Would be correct if** an adult had **chorea**, psychiatric change and caudate atrophy.", "2": "CTG in DMPK causes myotonic dystrophy.\n\n**Would be correct if** the patient had **myotonia**, cataracts, frontal balding and heart block.", "3": "CGG in FMR1 causes fragile X syndrome.\n\n**Would be correct if** a boy had **intellectual disability**, large ears and large testes.", "4": "SMN1 deletion causes spinal muscular atrophy (lower motor neuron only).\n\n**Would be correct if** an infant were **floppy** with tongue fasciculations and normal sensation."}'),
  ('PAT-0218', 'Pathology', 'Systemic pathology', 'Neural tube defects', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A baby is born with a sac over the lower back containing meninges and spinal cord, with leg paralysis. Maternal serum AFP was raised in pregnancy. Which nutrient reduces the risk, and which brain malformation often accompanies this defect?', '["Vitamin B12; Dandy-Walker malformation", "Iodine; holoprosencephaly", "Vitamin A; anencephaly only", "Folic acid; Arnold-Chiari type II malformation with hydrocephalus", "Iron; syringomyelia only"]', 3, 3, '**Myelomeningocele** is a **neural tube defect** from failure of the **posterior neuropore** to close (week 4). Meninges and cord protrude → paralysis below the lesion, bladder and bowel dysfunction. **AFP** and acetylcholinesterase leak into amniotic fluid and maternal serum.

**Prevention**: **folic acid** (400 µg/day before conception and in early pregnancy; **5 mg** if high risk, e.g. previous affected child, valproate, diabetes, obesity).

**Arnold-Chiari type II**: cerebellar vermis and **tonsils** herniate through the foramen magnum, with **hydrocephalus** (aqueduct stenosis); nearly always with lumbosacral myelomeningocele.

## Neural tube defects
| Defect | |
|---|---|
| **Spina bifida occulta** | Bone defect only, **tuft of hair**, normal AFP |
| **Meningocele** | Meninges only |
| **Myelomeningocele** | Meninges + cord |
| **Anencephaly** | Anterior neuropore fails; polyhydramnios (no swallowing) |

**Risk factors**: **valproate**, carbamazepine, diabetes, obesity, folate deficiency, low socioeconomic status.

> Folate prevents NTDs; myelomeningocele + Chiari II + hydrocephalus.', '{"0": "B12 matters for neurodevelopment, but folate is the key preventive; Dandy-Walker is a different posterior fossa malformation (cystic 4th ventricle).\n\n**Would be correct if** a baby had a **large posterior fossa cyst** with absent vermis.", "1": "Iodine deficiency causes **cretinism**; holoprosencephaly is linked to SHH and trisomy 13.\n\n**Would be correct if** a baby had **cyclopia** or a single ventricle with trisomy 13.", "2": "Vitamin A excess is **teratogenic**; supplementing it does not prevent NTDs.\n\n**Would be correct if** the question asked about **isotretinoin** causing craniofacial and heart defects.", "4": "Iron prevents anaemia; syringomyelia is linked to Chiari I.\n\n**Would be correct if** an adult had **cape-like loss of pain and temperature** with Chiari I."}'),
  ('PAT-0219', 'Pathology', 'Systemic pathology', 'Hydrocephalus', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'An elderly man has the triad of urinary incontinence, gait apraxia (''magnetic gait'') and dementia. CT shows enlarged ventricles without widened sulci. Lumbar puncture pressure is normal. What is the diagnosis?', '["Normal pressure hydrocephalus", "Alzheimer disease", "Obstructive hydrocephalus from aqueduct stenosis", "Hydrocephalus ex vacuo", "Idiopathic intracranial hypertension"]', 0, 0, '**Normal pressure hydrocephalus**: impaired **CSF absorption** at arachnoid granulations (often after SAH, meningitis, trauma, or idiopathic) → **enlarged ventricles** with intermittently raised pressure. Ventricles stretch **corona radiata** fibres (sacral motor fibres for bladder, leg fibres for gait). Triad: **"wet, wobbly and wacky"**: incontinence, gait apraxia, dementia. Potentially **reversible**: improvement after **large-volume CSF tap**, treated with **ventriculoperitoneal shunt**.

## Hydrocephalus types
| Type | Feature |
|---|---|
| **Non-communicating (obstructive)** | Block in ventricles (aqueduct stenosis, tumour, Chiari II) |
| **Communicating** | Poor absorption (meningitis, SAH) |
| **Normal pressure** | Elderly triad |
| **Ex vacuo** | Big ventricles from **brain atrophy** (Alzheimer, HIV); **wide sulci**; pressure normal; not true hydrocephalus |
| **Idiopathic intracranial hypertension** | Young obese women, headache, papilloedema; **normal or small** ventricles |

> Wet, wobbly, wacky + big ventricles without atrophy = NPH.', '{"1": "Alzheimer disease causes dementia without early incontinence and gait apraxia, with cortical atrophy.\n\n**Would be correct if** the patient had **memory loss first**, with **widened sulci** and hippocampal atrophy.", "2": "Obstructive hydrocephalus raises pressure with headache and vomiting.\n\n**Would be correct if** a child had a **large head** and dilated lateral and third ventricles with a normal fourth.", "3": "Ex vacuo enlargement comes with **widened sulci** from atrophy.\n\n**Would be correct if** CT showed **diffuse cortical atrophy** with large sulci.", "4": "IIH affects young obese women with papilloedema and normal ventricles.\n\n**Would be correct if** a **young obese woman** had headaches, papilloedema and high opening pressure."}'),
  ('PAT-0220', 'Pathology', 'Systemic pathology', 'Prion disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 62-year-old develops rapidly progressive dementia over a few months with startle myoclonus. EEG shows periodic sharp wave complexes, and CSF 14-3-3 protein is positive. Brain shows spongiform change without inflammation. What is the cause?', '["A slow virus infection with inflammation", "Amyloid-β plaques and tau tangles", "Misfolded prion protein (PrPSc) converting normal PrPc into the β-sheet form", "Lewy bodies", "JC virus infection of oligodendrocytes"]', 2, 2, '**Creutzfeldt-Jakob disease**: **prion** disease. Normal **PrPc** (α-helical) is converted by misfolded **PrPSc** (**β-pleated sheet**) into more PrPSc, which resists proteases and accumulates. Neurons die, leaving **vacuoles** (**spongiform** change) without inflammation.

## Clues
| Feature | |
|---|---|
| **Rapidly progressive dementia** (months) | |
| **Startle myoclonus** | |
| EEG | **Periodic sharp wave complexes** |
| CSF | **14-3-3 protein**, RT-QuIC |
| MRI | Cortical ribboning, basal ganglia signal |

## Forms
**Sporadic** (most), **familial** (PRNP mutations; also fatal familial insomnia, GSS), **iatrogenic** (corneal grafts, dura, pituitary growth hormone, instruments), **variant** (bovine spongiform encephalopathy; younger, psychiatric start), **kuru** (cannibalism).

Prions are **not destroyed by standard sterilisation**; need special autoclaving or sodium hydroxide.

> Rapid dementia + myoclonus + spongiform, no inflammation = CJD (PrPSc).', '{"0": "Prions are proteins without nucleic acid, and there is no inflammation.\n\n**Would be correct if** the question asked about **subacute sclerosing panencephalitis** after measles (a slow virus with inflammation).", "1": "Plaques and tangles define Alzheimer disease, which progresses over years.\n\n**Would be correct if** the dementia developed slowly over **years** with hippocampal atrophy.", "3": "Lewy bodies cause Parkinson disease and Lewy body dementia.\n\n**Would be correct if** the patient had **visual hallucinations**, parkinsonism and fluctuating cognition.", "4": "JC virus causes PML in immunosuppressed patients.\n\n**Would be correct if** a patient with **AIDS** had multifocal white matter lesions."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0201' AND 'PAT-0220';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 220) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 220);
