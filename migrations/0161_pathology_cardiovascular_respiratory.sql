-- PGET Paper I and FCPS Part 1: Pathology, Systemic pathology, 20 questions (PAT-0121 to PAT-0140).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0121', 'Pathology', 'Systemic pathology', 'Atherosclerosis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'Which event most directly turns a stable coronary atherosclerotic plaque into an acute coronary syndrome?', '["Gradual calcification of the plaque", "Thickening of the fibrous cap by smooth muscle cells", "Formation of a fatty streak in the intima", "Rupture or erosion of a thin fibrous cap, exposing thrombogenic contents and forming a thrombus", "Medial calcification (Mönckeberg sclerosis)"]', 3, 3, 'Atherosclerosis develops over decades:

```flow
Endothelial injury (smoking, hypertension, LDL, diabetes) → LDL enters intima → oxidised
→ monocytes enter → macrophages eat oxidised LDL → foam cells → fatty streak
→ PDGF, cytokines → smooth muscle cells migrate, make collagen → fibrous cap over a necrotic lipid core → fibrofatty plaque
→ cap thins (macrophage MMPs) → rupture → tissue factor + collagen exposed → thrombus → ACS
```

## Stable versus vulnerable plaque
| Stable | Vulnerable |
|---|---|
| **Thick** fibrous cap | **Thin** cap |
| Small lipid core | **Large lipid core** |
| Few inflammatory cells | Many **macrophages**, T cells |
| Causes **stable angina** | Causes **unstable angina, MI, sudden death** |

Most MIs come from plaques that were **not** severely narrowing before rupture. **Statins** stabilise plaques.

Most common sites: **abdominal aorta** > coronary > popliteal > carotid.

> ACS = thin-cap plaque ruptures → thrombus.', '{"0": "Calcification is a feature of advanced plaques but does not itself cause sudden occlusion.\n\n**Would be correct if** the question asked what a **coronary calcium score** on CT measures.", "1": "A thick cap makes a plaque **more stable**.\n\n**Would be correct if** the question asked how **statins** reduce the risk of plaque rupture.", "2": "Fatty streaks are the earliest lesion, harmless and reversible.\n\n**Would be correct if** the question asked about the first visible lesion, seen even in **children''s** aortas.", "4": "Mönckeberg sclerosis is medial calcification without narrowing.\n\n**Would be correct if** an elderly patient had **pipestem** calcified arteries on X-ray with normal flow."}'),
  ('PAT-0122', 'Pathology', 'Systemic pathology', 'Myocardial infarction: timing', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A patient dies 2 days after an acute myocardial infarction. Which microscopic finding is most expected in the infarct?', '["Granulation tissue with new vessels", "Dense collagen scar", "Only wavy fibres with no inflammation", "Dense neutrophil infiltrate in necrotic myocytes", "Macrophages full of debris with no neutrophils"]', 3, 3, '## Timeline of MI histology
| Time | Gross | Microscopy | Complications |
|---|---|---|---|
| **0–4 h** | None | Wavy fibres at edges | **Arrhythmia** (VF), sudden death |
| **4–24 h** | Dark mottling | **Coagulative necrosis**, contraction bands (reperfusion) | Arrhythmia |
| **1–3 days** | Yellow-tan centre | **Neutrophils** | **Fibrinous pericarditis** |
| **3–10 days** | Soft yellow, red border | **Macrophages** clear debris; granulation tissue begins at edges | **Free wall rupture** (tamponade), **papillary muscle rupture** (acute MR), **septal rupture** (VSD) — weakest at days 3–7 |
| **10 days–2 weeks** | Red-grey | **Granulation tissue** | |
| **2 weeks–2 months** | Grey-white scar | **Collagen scar** | **Ventricular aneurysm**, mural thrombus, **Dressler syndrome** (autoimmune pericarditis, weeks) |

**Troponin I/T** rises at 2–4 h, peaks ~24 h, stays up 7–10 days. **CK-MB** returns to normal in 2–3 days (useful for re-infarction).

> Day 1–3: neutrophils. Day 3–7: macrophages, rupture risk. Weeks: scar.', '{"0": "Granulation tissue appears from about day 7 to 14.\n\n**Would be correct if** the patient died **10 days to 2 weeks** after the MI.", "1": "A dense scar takes about 2 months.\n\n**Would be correct if** the patient died **months** after the MI.", "2": "Wavy fibres without inflammation are seen in the first few hours.\n\n**Would be correct if** the patient died **within 4 hours** of symptom onset.", "4": "Macrophage-dominated clearing is typical of days 3 to 10, after neutrophils peak.\n\n**Would be correct if** the patient died about **day 5 to 7**, when the wall is softest."}'),
  ('PAT-0123', 'Pathology', 'Systemic pathology', 'Rheumatic heart disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 12-year-old has fever, migratory polyarthritis and a new murmur three weeks after a sore throat. Which lesion in the myocardium is pathognomonic?', '["Vegetations full of bacteria", "Aschoff bodies with Anitschkow (caterpillar) cells", "Non-caseating granulomas", "Fibrinoid necrosis of coronary arteries", "Lymphocytic myocarditis with myocyte necrosis from Coxsackie virus"]', 1, 1, '**Acute rheumatic fever** follows **group A streptococcal pharyngitis** by 2–4 weeks. Antibodies against **M protein** cross-react with heart, joint, brain and skin proteins (**molecular mimicry**, type II hypersensitivity).

**Aschoff bodies**: foci of fibrinoid change with lymphocytes, plasma cells and **Anitschkow cells** (activated macrophages with "**caterpillar**" chromatin) — **pathognomonic**. Pancarditis: **endo-, myo-, pericarditis**.

## Jones major criteria (JONES)
| | |
|---|---|
| **J** | Joints: migratory polyarthritis |
| **O** | ♥ Carditis |
| **N** | **Nodules** (subcutaneous) |
| **E** | **Erythema marginatum** |
| **S** | **Sydenham chorea** |

Plus evidence of strep: **ASO titre**, anti-DNase B.

**Chronic RHD**: **mitral stenosis** (fish-mouth valve, commissural fusion), then aortic. Leading cause of mitral stenosis worldwide; still common in Pakistan. Prevention: **penicillin**.

> Aschoff bodies + Anitschkow cells = rheumatic fever.', '{"0": "Bacterial vegetations indicate **infective endocarditis**.\n\n**Would be correct if** a patient had **fever, a new murmur, splinter haemorrhages** and positive blood cultures.", "2": "Non-caseating granulomas in the heart suggest **cardiac sarcoidosis**.\n\n**Would be correct if** a patient with **sarcoidosis** developed heart block.", "3": "Coronary arteritis with aneurysms in a child suggests **Kawasaki disease**.\n\n**Would be correct if** a **young child** had fever for 5 days, red eyes, strawberry tongue and peeling hands.", "4": "Viral myocarditis gives lymphocytes and myocyte necrosis without Aschoff bodies.\n\n**Would be correct if** a young adult had **heart failure after a flu-like illness**."}'),
  ('PAT-0124', 'Pathology', 'Systemic pathology', 'Infective endocarditis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'An IV drug user has fever and a murmur. Echo shows a vegetation on the tricuspid valve, and there are septic emboli in the lungs. Which organism is most likely?', '["Viridans streptococci", "Streptococcus gallolyticus (bovis)", "Staphylococcus aureus", "Staphylococcus epidermidis", "HACEK organisms"]', 2, 2, '**Staphylococcus aureus** is the most common cause of **acute** infective endocarditis and of endocarditis in **IV drug users**, often on the **tricuspid** valve (right-sided → **septic pulmonary emboli**). It attacks **normal** valves and destroys them quickly.

## Organisms by setting
| Setting | Organism |
|---|---|
| **Acute**, IVDU, normal valve | **Staph aureus** |
| **Subacute**, damaged valve after **dental** work | **Viridans streptococci** (*S. sanguinis*, mutans) |
| **Prosthetic valve** (early), lines | **Staph epidermidis** |
| **Colon cancer** link | ***Strep gallolyticus*** (bovis) — do colonoscopy |
| After GU or GI procedures | **Enterococci** |
| Culture-negative | **HACEK**, *Coxiella*, *Bartonella* |

**Non-infective**: **Libman-Sacks** (SLE, both sides of valve), **marantic** (cancer, small sterile).

**Signs**: Fever, new murmur, **splinter haemorrhages**, **Janeway lesions** (painless palms), **Osler nodes** (painful fingertips), **Roth spots** (retina), glomerulonephritis.

> IVDU + tricuspid + lung emboli = Staph aureus.', '{"0": "Viridans strep cause **subacute** endocarditis on previously damaged (often mitral) valves.\n\n**Would be correct if** fever began weeks after **dental extraction** in someone with rheumatic heart disease.", "1": "*S. gallolyticus* is linked to colon cancer.\n\n**Would be correct if** an elderly patient had endocarditis and a **colonic tumour** on colonoscopy.", "3": "*S. epidermidis* infects prosthetic valves and devices.\n\n**Would be correct if** endocarditis developed weeks after **valve replacement**.", "4": "HACEK organisms cause culture-negative endocarditis.\n\n**Would be correct if** **routine blood cultures stayed negative** despite clear endocarditis."}'),
  ('PAT-0125', 'Pathology', 'Systemic pathology', 'Hypertensive vascular disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A man with a blood pressure of 240/140 mmHg has papilloedema and acute kidney injury. Renal biopsy shows onion-skin thickening of arteriolar walls with fibrinoid necrosis. What is this lesion?', '["Hyaline arteriolosclerosis of benign hypertension", "Atherosclerosis", "Mönckeberg medial calcification", "Amyloid angiopathy", "Hyperplastic arteriolosclerosis of malignant hypertension"]', 0, 4, '## Arteriolosclerosis
| Type | Look | Setting |
|---|---|---|
| **Hyaline** | Pink, glassy, **homogeneous** thickening (plasma proteins leak into wall) | **Benign (chronic) hypertension**, **diabetes**, ageing → nephrosclerosis (granular contracted kidneys) |
| **Hyperplastic** | **Onion-skin** concentric smooth muscle layers, ± **fibrinoid necrosis** (necrotising arteriolitis) | **Malignant hypertension** (> 180/120 with organ damage) |

**Malignant hypertension**: kidneys show **flea-bitten** surface (petechiae); acute kidney injury, papilloedema, encephalopathy, microangiopathic haemolysis. Causes include **scleroderma renal crisis**, renal artery stenosis, uncontrolled essential hypertension.

> Onion skin + fibrinoid necrosis = malignant hypertension.', '{"0": "Hyaline arteriolosclerosis is homogeneous glassy thickening without onion layers.\n\n**Would be correct if** a patient had **long-standing mild hypertension or diabetes** with slowly declining renal function.", "1": "Atherosclerosis affects large and medium arteries, not arterioles.\n\n**Would be correct if** the biopsy showed a **lipid-rich plaque** in a renal artery.", "2": "Mönckeberg sclerosis is medial calcification of muscular arteries.\n\n**Would be correct if** an elderly patient had **ring-like calcification** of the femoral arteries on X-ray.", "3": "Amyloid angiopathy affects cerebral vessels.\n\n**Would be correct if** an elderly patient had **lobar** intracerebral haemorrhages."}'),
  ('PAT-0126', 'Pathology', 'Systemic pathology', 'Aortic dissection', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 55-year-old hypertensive man has sudden tearing chest pain radiating to the back. CT shows a dissection of the ascending aorta. What weakness of the aortic wall underlies most dissections?', '["Atherosclerotic plaque in the intima", "Syphilitic endarteritis of the vasa vasorum", "Giant cell granulomas in the media", "Medial degeneration (cystic medial necrosis) with loss of elastic fibres and smooth muscle", "Fibrinoid necrosis of the intima"]', 3, 3, '**Aortic dissection**: blood enters the **media** through an **intimal tear** and tracks along it. The underlying weakness is **medial degeneration** (cystic medial necrosis): loss of elastic fibres and smooth muscle, pools of mucoid material.

## Risk factors
| Factor | Why |
|---|---|
| **Hypertension** (most common) | Stress on wall, medial ischaemia |
| **Marfan**, Ehlers-Danlos, Loeys-Dietz | Connective tissue defects |
| Bicuspid aortic valve, coarctation, Turner | |
| Pregnancy, cocaine | |

## Stanford classification
| Type | Involves | Treatment |
|---|---|---|
| **A** | **Ascending aorta** | **Surgery** |
| **B** | Descending only | Medical (BP control) |

**Complications**: rupture (into pericardium → **tamponade**), aortic regurgitation, occlusion of branches (stroke, MI, renal, limb). **Widened mediastinum** on X-ray; unequal arm BPs.

> Dissection: hypertension + medial degeneration; type A = surgery.', '{"0": "Atherosclerosis causes **abdominal aortic aneurysms**, and actually may limit dissection spread.\n\n**Would be correct if** the question asked about the cause of an **infrarenal abdominal aortic aneurysm**.", "1": "Syphilitic endarteritis affects the **thoracic** aorta (ascending, arch) causing aneurysm, not typical dissection.\n\n**Would be correct if** the aorta showed **tree-bark** intimal wrinkling and aortic root dilation in tertiary syphilis.", "2": "Granulomas in the aortic media occur in **Takayasu** or **giant cell arteritis**.\n\n**Would be correct if** a **young Asian woman** had weak arm pulses (Takayasu arteritis).", "4": "Fibrinoid necrosis affects small arteries in vasculitis and malignant hypertension.\n\n**Would be correct if** the question asked about **arterioles** in malignant hypertension."}'),
  ('PAT-0127', 'Pathology', 'Systemic pathology', 'Vasculitis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 72-year-old woman has a new temporal headache, jaw pain on chewing and pain and stiffness in the shoulders. ESR is 95 mm/h. Why must treatment start before the biopsy result?', '["The temporal artery may rupture", "It quickly spreads to the kidneys", "It causes coronary aneurysms in days", "It causes lung haemorrhage", "Giant cell arteritis can occlude the ophthalmic artery and cause sudden permanent blindness"]', 0, 4, '**Giant cell (temporal) arteritis**: granulomatous vasculitis of **large and medium arteries**, especially branches of the **carotid** (temporal, **ophthalmic**). Patients are **over 50**, often women. **Polymyalgia rheumatica** in about half.

The **ophthalmic artery** involvement can cause **sudden, permanent visual loss**, so give **high-dose steroids immediately**. Biopsy findings persist for days to weeks after steroids start; lesions are **segmental** (skip lesions), so a long segment is needed.

## Vasculitis by vessel size
| Size | Disease | Clue |
|---|---|---|
| **Large** | **Giant cell arteritis** | > 50, headache, jaw claudication, ESR ↑ |
| Large | **Takayasu** | < 40, Asian women, **pulseless** arms |
| **Medium** | **Polyarteritis nodosa** | **Hepatitis B**, renal and mesenteric aneurysms, spares lungs |
| Medium | **Kawasaki** | Child, **coronary aneurysms** |
| Medium | **Buerger** | Smokers, distal limb gangrene |
| **Small** | **Granulomatosis with polyangiitis** | **c-ANCA (PR3)**: sinuses, lungs, kidneys |
| Small | **Microscopic polyangiitis** | **p-ANCA (MPO)**, no granulomas |
| Small | **Eosinophilic GPA (Churg-Strauss)** | Asthma, eosinophilia, p-ANCA |
| Small | **IgA vasculitis (HSP)** | Child, palpable purpura, arthritis, abdominal pain, nephritis |

> GCA: steroids now to save vision.', '{"0": "Temporal artery rupture is not the danger.\n\n**Would be correct if** the question asked about the risk of an **aortic aneurysm**, a late complication of GCA.", "1": "Renal involvement is typical of small vessel and medium vessel vasculitis, not GCA.\n\n**Would be correct if** the patient had **polyarteritis nodosa** or GPA.", "2": "Coronary aneurysms in children are Kawasaki disease.\n\n**Would be correct if** a **3-year-old** had 5 days of fever, conjunctivitis and a strawberry tongue.", "3": "Lung haemorrhage occurs in GPA, microscopic polyangiitis and Goodpasture.\n\n**Would be correct if** the patient had **haemoptysis**, sinusitis and c-ANCA."}'),
  ('PAT-0128', 'Pathology', 'Systemic pathology', 'Cardiomyopathy', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 17-year-old athlete collapses and dies during a football match. At autopsy the interventricular septum is much thicker than the free wall, and myocytes are disarrayed. What is the diagnosis and usual genetic basis?', '["Dilated cardiomyopathy; titin mutation", "Restrictive cardiomyopathy from amyloid", "Hypertrophic cardiomyopathy; autosomal dominant mutation of a sarcomere protein (e.g. β-myosin heavy chain)", "Arrhythmogenic right ventricular cardiomyopathy; desmosome mutation", "Athlete''s heart (physiological hypertrophy)"]', 2, 2, '**Hypertrophic cardiomyopathy (HCM)**: the most common cause of **sudden cardiac death in young athletes**. **Autosomal dominant** mutations in **sarcomere proteins** (most often **β-myosin heavy chain**, myosin-binding protein C). Features: **asymmetric septal hypertrophy**, **myocyte disarray**, interstitial fibrosis. Systole pulls the mitral leaflet towards the septum (**systolic anterior motion**) → **LV outflow obstruction**.

Death results from **ventricular arrhythmia**.

## Cardiomyopathies
| Type | Feature | Causes |
|---|---|---|
| **Dilated** (most common) | Big floppy ventricles, **systolic** failure | Idiopathic, genetic (**titin**), **alcohol**, myocarditis, doxorubicin, **peripartum**, Chagas |
| **Hypertrophic** | Thick, stiff, **diastolic** failure | Sarcomere mutations; Friedreich ataxia |
| **Restrictive** | Stiff, normal size | **Amyloid**, sarcoid, haemochromatosis, radiation, Löffler |
| **ARVC** | RV fibro-fatty replacement | **Desmosome** mutations |

HCM murmur **louder** with Valsalva and standing (less preload), **softer** with squatting.

> Young athlete sudden death + asymmetric septum + disarray = HCM.', '{"0": "Dilated cardiomyopathy has thin, dilated ventricles.\n\n**Would be correct if** the heart were **enlarged with thin walls** and the patient had systolic failure.", "1": "Restrictive cardiomyopathy has normal wall thickness or symmetric infiltration.\n\n**Would be correct if** the heart showed **Congo red positive** deposits in an older patient.", "3": "ARVC causes sudden death too, but the right ventricle is replaced by fat and fibrous tissue.\n\n**Would be correct if** the **right ventricle** were thin with fibro-fatty replacement.", "4": "Athlete''s heart is symmetric hypertrophy without disarray, and it regresses with rest.\n\n**Would be correct if** the wall thickening were **symmetric** with normal myocyte arrangement."}'),
  ('PAT-0129', 'Pathology', 'Systemic pathology', 'Cardiac tumours', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 45-year-old woman has episodes of breathlessness and syncope that change with posture. Echo shows a pedunculated mass attached to the atrial septum in the left atrium. What is the most likely tumour?', '["Rhabdomyoma", "Atrial myxoma", "Metastatic melanoma", "Angiosarcoma", "Papillary fibroelastoma on the aortic valve"]', 1, 1, '**Myxoma** is the most common **primary cardiac tumour in adults**. ~90% arise in the **left atrium**, attached to the **fossa ovalis** of the atrial septum. Gelatinous, pedunculated; it can move into the mitral valve (**"ball valve"** obstruction → positional syncope, "tumour plop" sound) and **embolise**. It releases **IL-6** → fever, weight loss, raised ESR. Histology: stellate cells in a myxoid (mucopolysaccharide) matrix.

## Cardiac tumours
| Tumour | Notes |
|---|---|
| **Metastases** | Most common cardiac tumours overall (lung, breast, melanoma, lymphoma) |
| **Myxoma** | Most common **primary** in adults; left atrium; Carney complex |
| **Rhabdomyoma** | Most common primary in **children**; **tuberous sclerosis**; ventricles; often regresses |
| **Angiosarcoma** | Most common primary malignant; right atrium |

> Adult + left atrial pedunculated mass on septum = myxoma.', '{"0": "Rhabdomyoma is the childhood tumour, in the ventricles, with tuberous sclerosis.\n\n**Would be correct if** an **infant with tuberous sclerosis** had multiple ventricular masses.", "2": "Metastases are common overall but usually pericardial or myocardial, not a single pedunculated LA mass.\n\n**Would be correct if** a patient with known **melanoma** had multiple myocardial deposits.", "3": "Angiosarcoma usually arises in the right atrium and is aggressive.\n\n**Would be correct if** a malignant **right atrial** mass invaded the pericardium.", "4": "Papillary fibroelastoma is a small frond-like tumour on valves, usually aortic.\n\n**Would be correct if** echo showed a **small mobile frond** on the aortic valve in an elderly patient."}'),
  ('PAT-0130', 'Pathology', 'Systemic pathology', 'Congenital heart disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'An untreated child with a large ventricular septal defect develops cyanosis and clubbing in adolescence. What process has occurred?', '["Eisenmenger syndrome: pulmonary hypertension reverses the shunt to right-to-left", "Closure of the ductus arteriosus", "Development of tetralogy of Fallot", "Infective endocarditis closing the VSD", "Coarctation of the aorta"]', 0, 0, 'A large **left-to-right shunt** (VSD, ASD, PDA) floods the lungs. Over years, pulmonary arterioles undergo **intimal and medial thickening** (plexiform lesions) → **pulmonary hypertension**. When right pressure exceeds left, the shunt **reverses** (right-to-left) → **late cyanosis**, clubbing, polycythaemia: **Eisenmenger syndrome**. It is irreversible; correction must be done earlier.

## Congenital heart disease
| Left-to-right (acyanotic) | Right-to-left (early cyanosis) — the 5 Ts |
|---|---|
| **VSD** (most common) | **Tetralogy of Fallot** (most common cyanotic after infancy) |
| **ASD** (fixed split S2) | **Transposition of great arteries** (most common in newborn) |
| **PDA** (machinery murmur; rubella) | **Truncus arteriosus** (DiGeorge) |
| | **Tricuspid atresia** |
| | **TAPVR** |

**PDA with Eisenmenger**: **differential cyanosis** (toes blue, fingers pink).

> Left-to-right shunt → pulmonary hypertension → reversal = Eisenmenger.', '{"1": "Ductus closure is normal after birth and does not cause late cyanosis.\n\n**Would be correct if** a newborn with **duct-dependent** circulation (e.g. transposition) deteriorated when the duct closed.", "2": "Tetralogy is present from birth, not acquired.\n\n**Would be correct if** a child had **tet spells** relieved by squatting and a boot-shaped heart.", "3": "Endocarditis does not close a VSD.\n\n**Would be correct if** the question asked about a **complication** of a small VSD (jet lesion endocarditis).", "4": "Coarctation causes upper limb hypertension and weak femoral pulses, not cyanosis.\n\n**Would be correct if** a young patient had **radiofemoral delay** and rib notching."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0131', 'Pathology', 'Systemic pathology', 'Emphysema', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 38-year-old non-smoker has emphysema mainly in the lower lobes, along with liver cirrhosis. Liver biopsy shows PAS-positive globules in hepatocytes. What is the mechanism of his lung disease?', '["Smoking-induced centriacinar destruction of respiratory bronchioles", "Mucus gland hypertrophy in large airways", "Interstitial fibrosis from silica", "α1-antitrypsin deficiency leaves neutrophil elastase unopposed, destroying alveolar walls (panacinar emphysema)", "Eosinophilic inflammation with smooth muscle hypertrophy"]', 3, 3, '**α1-antitrypsin (AAT)** from the liver inhibits **neutrophil elastase** in the lung. In AAT deficiency (**PiZZ**), elastase destroys alveolar walls → **panacinar** emphysema, **lower lobes**, at a young age (worse with smoking). The misfolded Z protein gets stuck in hepatocytes (**PAS-positive, diastase-resistant globules**) → **cirrhosis**.

## Types of emphysema
| Type | Pattern | Cause |
|---|---|---|
| **Centriacinar** (most common) | Respiratory bronchioles, **upper lobes** | **Smoking** |
| **Panacinar** | Whole acinus, **lower lobes** | **AAT deficiency** |
| Paraseptal | Distal acinus near pleura, upper lobes | Young adults → **spontaneous pneumothorax** |
| Irregular | Around scars | |

## COPD
| | Emphysema ("pink puffer") | Chronic bronchitis ("blue bloater") |
|---|---|---|
| Lesion | Air space enlargement, wall destruction | **Productive cough ≥ 3 months in 2 years**; mucus gland hyperplasia (**Reid index > 0.4**) |
| Gas | Near normal until late | Hypoxia, hypercapnia, cor pulmonale |
| DLCO | **↓** | Normal |

> Young, lower lobe emphysema + cirrhosis = AAT deficiency (panacinar).', '{"0": "Smoking causes **centriacinar** emphysema in the **upper** lobes.\n\n**Would be correct if** a **60-year-old heavy smoker** had upper lobe emphysema.", "1": "Mucus gland hypertrophy is **chronic bronchitis**.\n\n**Would be correct if** the patient had a **productive cough** most days for 3 months in 2 consecutive years.", "2": "Silicosis causes upper lobe fibrotic nodules.\n\n**Would be correct if** a **stone cutter** or sandblaster had eggshell calcification of hilar nodes.", "4": "Eosinophilic inflammation with smooth muscle hypertrophy is **asthma**.\n\n**Would be correct if** the patient had **reversible** wheeze and Curschmann spirals in sputum."}'),
  ('PAT-0132', 'Pathology', 'Systemic pathology', 'Asthma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'Sputum from a patient with an acute asthma attack contains spiral mucus plugs and bipyramidal crystals. What are the crystals made of?', '["Galectin-10 from eosinophils (Charcot-Leyden crystals)", "Calcium oxalate", "Cholesterol", "Uric acid", "Haemosiderin"]', 0, 0, 'In **asthma**:
- **Curschmann spirals**: whorled **mucus plugs** shed from small airways
- **Charcot-Leyden crystals**: needle or bipyramidal crystals of **galectin-10** (eosinophil protein)
- **Creola bodies**: clusters of shed epithelial cells

## Pathology of allergic asthma
```flow
Allergen → dendritic cell → Th2 cells → IL-4 (IgE), IL-5 (eosinophils), IL-13 (mucus)
IgE on mast cells → early phase: histamine, leukotrienes → bronchospasm
Late phase (hours): eosinophils, major basic protein → epithelial damage
Chronic → airway remodelling: thick basement membrane, smooth muscle hypertrophy, goblet cell hyperplasia
```

Reversible obstruction (FEV1 improves > 12% with bronchodilator).

> Asthma sputum: Curschmann spirals + Charcot-Leyden crystals (eosinophils).', '{"1": "Calcium oxalate crystals form in kidney stones and ethylene glycol poisoning.\n\n**Would be correct if** the question asked about crystals in urine after **antifreeze** ingestion.", "2": "Cholesterol clefts occur in atheroma and old haemorrhage.\n\n**Would be correct if** the question asked about clefts in an **atherosclerotic plaque**.", "3": "Uric acid crystals cause gout.\n\n**Would be correct if** the question asked about **needle-shaped negatively birefringent** crystals in joint fluid.", "4": "Haemosiderin is in heart failure cells, not crystals.\n\n**Would be correct if** the question asked about **heart failure cells** in left heart failure."}'),
  ('PAT-0133', 'Pathology', 'Systemic pathology', 'Bronchiectasis', 'easy', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A man has a chronic cough with large volumes of foul-smelling purulent sputum, recurrent infections and clubbing. CT shows dilated bronchi larger than adjacent arteries extending to the periphery. What is the diagnosis?', '["Chronic bronchitis", "Emphysema", "Asthma", "Lung abscess", "Bronchiectasis"]', 0, 4, '**Bronchiectasis**: permanent **dilation of bronchi** from destruction of muscle and elastic tissue, caused by **infection + obstruction**. On CT: bronchi wider than accompanying artery (**signet ring sign**), **tram tracks**, no tapering.

## Causes
| Group | Examples |
|---|---|
| **Infection** | **TB**, severe pneumonia, measles, pertussis, **ABPA** (central bronchiectasis) |
| **Impaired clearance** | **Cystic fibrosis**, **primary ciliary dyskinesia** (Kartagener: situs inversus, sinusitis, infertility) |
| Obstruction | Tumour, foreign body |
| Immune deficiency | Hypogammaglobulinaemia |
| Others | Rheumatoid arthritis, Young syndrome |

**Complications**: haemoptysis, **AA amyloidosis**, abscess, cor pulmonale. Clubbing is common.

> Copious foul sputum + clubbing + dilated bronchi = bronchiectasis.', '{"0": "Chronic bronchitis gives a productive cough but bronchi are not permanently dilated.\n\n**Would be correct if** a **smoker** had cough with sputum for 3 months in 2 years without dilated bronchi.", "1": "Emphysema destroys alveoli and causes breathlessness, not copious sputum.\n\n**Would be correct if** a thin smoker had **hyperinflated lungs** and bullae.", "2": "Asthma causes episodic reversible wheeze.\n\n**Would be correct if** the patient had **wheeze** triggered by allergens or exercise.", "3": "A lung abscess is a localised cavity with an air-fluid level.\n\n**Would be correct if** an **alcoholic** aspirated and developed a cavity with air-fluid level in the right lower lobe."}'),
  ('PAT-0134', 'Pathology', 'Systemic pathology', 'Acute respiratory distress syndrome', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'Two days after severe pancreatitis, a patient has refractory hypoxaemia and bilateral lung infiltrates with a normal wedge pressure. The lungs at autopsy are heavy and show hyaline membranes lining the alveoli. What is the primary injury?', '["Left ventricular failure raising capillary pressure", "Surfactant deficiency from prematurity", "Bacterial lobar consolidation", "Pulmonary embolism", "Diffuse alveolar damage to capillary endothelium and alveolar epithelium, causing protein-rich leak"]', 0, 4, '**ARDS** = **diffuse alveolar damage**. Neutrophils activated by a systemic insult release proteases and oxygen radicals, injuring **endothelium** and **type I pneumocytes**. Protein-rich fluid leaks; fibrin and dead cells form **hyaline membranes**. Hypoxaemia does not correct with oxygen (**shunt**).

## Causes
**Sepsis** (most common), **severe pneumonia**, **aspiration**, **trauma**, **pancreatitis**, burns, massive transfusion, fat embolism, drowning, drugs.

## Phases
| Phase | Days | Features |
|---|---|---|
| **Exudative** | 1–7 | Oedema, **hyaline membranes** |
| **Proliferative** | 7–21 | **Type II pneumocyte** hyperplasia (repair) |
| Fibrotic | Later | Interstitial fibrosis |

**Diagnosis (Berlin)**: within 1 week of insult, bilateral infiltrates, PaO2/FiO2 ≤ 300, **not explained by heart failure**.

> ARDS: endothelial + epithelial injury → hyaline membranes; not cardiac.', '{"0": "Cardiogenic oedema has a **high** wedge pressure.\n\n**Would be correct if** the wedge pressure were **> 18 mmHg** after an MI.", "1": "Surfactant deficiency of prematurity is **neonatal RDS**.\n\n**Would be correct if** the patient were a **premature newborn**.", "2": "Lobar pneumonia is localised, with neutrophils filling alveoli.\n\n**Would be correct if** the X-ray showed **consolidation of one lobe** with an air bronchogram.", "3": "PE causes hypoxia with a clear chest X-ray usually.\n\n**Would be correct if** the patient had a **swollen leg**, pleuritic pain and a clear X-ray."}'),
  ('PAT-0135', 'Pathology', 'Systemic pathology', 'Pneumonia', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'In untreated lobar pneumococcal pneumonia, the lung on day 3 is red, firm and liver-like, with alveoli full of neutrophils, red cells and fibrin. Which stage is this?', '["Red hepatisation", "Congestion", "Grey hepatisation", "Resolution", "Organisation"]', 0, 0, '## Stages of lobar pneumonia (*Strep pneumoniae*)
| Stage | Day | Gross | Microscopy |
|---|---|---|---|
| **Congestion** | 1–2 | Heavy, red, boggy | Vascular engorgement, alveolar fluid with bacteria |
| **Red hepatisation** | 2–4 | **Red, firm, liver-like** | Alveoli full of **neutrophils, red cells, fibrin** |
| **Grey hepatisation** | 4–8 | Grey-brown, dry | Red cells broken down; **fibrin and neutrophils** remain |
| **Resolution** | 8+ | | Enzymes digest exudate; macrophages clear; architecture restored |

Complications: pleural effusion, **empyema**, abscess, bacteraemia (meningitis, endocarditis), organisation (fibrosis).

## Patterns
| Pattern | Organisms |
|---|---|
| **Lobar** | *Strep pneumoniae* (most common), *Klebsiella* (red currant jelly sputum, alcoholics) |
| **Bronchopneumonia** (patchy) | *Staph aureus*, *H. influenzae*, *Pseudomonas* |
| **Interstitial (atypical)** | *Mycoplasma*, *Chlamydophila*, viruses, *Legionella* |

> Red, firm, liver-like = red hepatisation (day 2–4).', '{"1": "Congestion is the first 1–2 days, with fluid and bacteria but few cells.\n\n**Would be correct if** the lung were **heavy and boggy** with mainly fluid on day 1.", "2": "Grey hepatisation follows, when red cells have broken down.\n\n**Would be correct if** the lung were **grey-brown** and dry on day 6.", "3": "Resolution is the final stage when exudate is cleared.\n\n**Would be correct if** the patient were recovering after **day 8** with clearing exudate.", "4": "Organisation (fibrosis) occurs if the exudate is not cleared.\n\n**Would be correct if** the question asked about a **complication** where fibroblasts grow into exudate."}'),
  ('PAT-0136', 'Pathology', 'Systemic pathology', 'Tuberculosis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A chest X-ray of a child with primary tuberculosis shows a small subpleural lesion in the lower part of the upper lobe and an enlarged hilar lymph node. What is this combination called?', '["Simon focus", "Ghon complex", "Assmann focus", "Rasmussen aneurysm", "Pott disease"]', 1, 1, '**Primary TB**: inhaled bacilli lodge in the **lower part of the upper lobe or upper part of the lower lobe** (subpleural). The lesion = **Ghon focus**. Bacilli drain to **hilar nodes**. **Ghon focus + hilar node = Ghon complex**. It usually heals by fibrosis and calcification (**Ranke complex**).

## Primary versus secondary TB
| | Primary | Secondary (reactivation) |
|---|---|---|
| Who | Not previously infected | Previously sensitised |
| Site | Mid-lung (lower upper / upper lower lobe), hilar nodes | **Apex** of upper lobe (high O2) |
| Lesion | Ghon complex | **Cavitation**, caseous granulomas |
| Spread | Can become **miliary** in children, immunocompromised | Bronchial spread, haemoptysis, **Rasmussen aneurysm** in cavity wall |

**Simon focus**: apical seeding from primary infection, a site of later reactivation. **Pott disease**: spinal TB.

**Pathogenesis**: macrophages present antigen → Th1 → **IFN-γ** → granulomas; **TNF** keeps them intact.

> Ghon focus + hilar node = Ghon complex (primary TB).', '{"0": "A Simon focus is an apical seeding focus from primary infection.\n\n**Would be correct if** the lesion were a **small apical** scar from early bloodborne seeding.", "2": "Assmann focus is an infraclavicular early reactivation lesion.\n\n**Would be correct if** the question asked about an **infraclavicular** lesion in early secondary TB.", "3": "Rasmussen aneurysm is a pulmonary artery aneurysm in a TB cavity wall.\n\n**Would be correct if** a patient with **cavitary TB** had massive haemoptysis.", "4": "Pott disease is spinal TB.\n\n**Would be correct if** the patient had **back pain**, a gibbus and a paravertebral abscess."}'),
  ('PAT-0137', 'Pathology', 'Systemic pathology', 'Pneumoconioses', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A retired shipyard worker has a pleural mass encasing the lung. Biopsy shows a biphasic tumour of epithelioid and spindle cells that is calretinin positive. Which exposure is most likely?', '["Asbestos", "Silica", "Coal dust", "Beryllium", "Cotton dust"]', 0, 0, '**Mesothelioma** is a malignant tumour of the **pleura** (or peritoneum) strongly linked to **asbestos** (latency 25–40 years), even with low exposure. It encases the lung like a rind. Markers: **calretinin, WT1, cytokeratin 5/6, D2-40**; electron microscopy shows **long slender microvilli**.

## Pneumoconioses
| Dust | Occupation | Lesion | Extra risk |
|---|---|---|---|
| **Asbestos** | Shipyards, roofing, insulation, brake linings | **Lower lobe** fibrosis, **pleural plaques** (calcified), **asbestos (ferruginous) bodies** | **Bronchogenic carcinoma** (most common cancer; synergy with smoking), **mesothelioma** |
| **Silica** | Sandblasting, mining, stone cutting, glass | **Upper lobe** nodules, **eggshell** hilar calcification | **TB** (macrophage impairment), lung cancer |
| **Coal** | Coal mining | Upper lobe macules, progressive massive fibrosis | **Caplan** syndrome (with rheumatoid) |
| **Beryllium** | Aerospace, electronics | **Non-caseating granulomas** (sarcoid-like) | Lung cancer |
| Cotton | Textile mills | **Byssinosis** (Monday chest tightness) | |

> Pleural tumour + shipyard + calretinin = mesothelioma (asbestos).', '{"1": "Silica causes upper lobe nodular fibrosis and TB risk, not typically mesothelioma.\n\n**Would be correct if** a **sandblaster** had upper lobe nodules and eggshell calcification.", "2": "Coal dust causes coal workers'' pneumoconiosis.\n\n**Would be correct if** a **coal miner** had black upper lobe macules.", "3": "Beryllium causes granulomatous disease resembling sarcoidosis.\n\n**Would be correct if** an **aerospace worker** had non-caseating granulomas and hilar nodes.", "4": "Cotton dust causes byssinosis.\n\n**Would be correct if** a **textile mill** worker had chest tightness at the start of the work week."}'),
  ('PAT-0138', 'Pathology', 'Systemic pathology', 'Lung cancer', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A heavy smoker has a central lung mass that has cavitated. Biopsy shows keratin pearls and intercellular bridges. His calcium is raised. What is the tumour?', '["Adenocarcinoma", "Small cell carcinoma", "Squamous cell carcinoma", "Large cell carcinoma", "Bronchial carcinoid"]', 2, 2, '**Squamous cell carcinoma**: **central** (main bronchi), strongly linked to **smoking**, may **cavitate**, makes **PTHrP** → hypercalcaemia. Histology: **keratin pearls** and **intercellular bridges** (desmosomes).

## Lung cancer types
| Type | Site | Clues |
|---|---|---|
| **Adenocarcinoma** (most common overall; most in non-smokers, women) | **Peripheral** | Glands, mucin; **EGFR**, **ALK**, KRAS mutations; clubbing, hypertrophic osteoarthropathy |
| **Squamous cell** | **Central** | Keratin, **PTHrP**, cavitation; smoking |
| **Small cell** | **Central** | Neuroendocrine (chromogranin), **SIADH**, **ACTH**, Lambert-Eaton; very aggressive, chemo-sensitive, not surgical |
| **Large cell** | Peripheral | Undifferentiated, poor prognosis |
| **Carcinoid** | Central, polypoid | Young, low grade; rarely carcinoid syndrome |

**Superior sulcus (Pancoast) tumour**: Horner syndrome, shoulder pain, ulnar nerve symptoms. **SVC syndrome**: facial swelling.

Most common cause of "lung tumour" overall: **metastasis**.

> Central + keratin + high calcium = squamous cell carcinoma.', '{"0": "Adenocarcinoma is usually peripheral with glands and mucin.\n\n**Would be correct if** a **non-smoking woman** had a peripheral mass with an EGFR mutation.", "1": "Small cell carcinoma causes SIADH or Cushing, not PTHrP hypercalcaemia, and lacks keratin.\n\n**Would be correct if** the biopsy showed **small blue cells with nuclear moulding** and the patient had low sodium.", "3": "Large cell carcinoma lacks squamous or glandular features.\n\n**Would be correct if** the tumour were **undifferentiated** with large cells and no keratin or mucin.", "4": "Carcinoids are low-grade neuroendocrine tumours, not keratinising.\n\n**Would be correct if** a **young non-smoker** had a polypoid bronchial mass with salt-and-pepper chromatin."}'),
  ('PAT-0139', 'Pathology', 'Systemic pathology', 'Sarcoidosis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A young woman has bilateral hilar lymphadenopathy, erythema nodosum and arthralgia. Serum ACE and calcium are raised. Lymph node biopsy shows non-caseating granulomas with asteroid bodies. Why is calcium raised?', '["Parathyroid hormone excess from an adenoma", "Macrophages in granulomas make 1α-hydroxylase, producing excess calcitriol", "PTHrP from a tumour", "Bone metastases", "Excess vitamin D intake"]', 1, 1, '**Sarcoidosis**: multisystem disease with **non-caseating granulomas** (Th1 driven). Commonest in young adults; more in women and people of African descent.

**Hypercalcaemia**: activated **macrophages express 1α-hydroxylase**, converting 25-OH vitamin D to **1,25-(OH)2 vitamin D (calcitriol)** without normal control → more gut calcium absorption. PTH is suppressed. Same mechanism in TB and some lymphomas.

## Features
| System | Finding |
|---|---|
| **Lungs** | **Bilateral hilar lymphadenopathy**, interstitial disease |
| **Skin** | **Erythema nodosum**, lupus pernio |
| Eye | **Uveitis** |
| Other | Parotid swelling, facial palsy (Heerfordt), arthritis, cardiac conduction block |
| Lab | **ACE ↑**, calcium ↑, hypercalciuria, ↓ CD4 in blood |

**Löfgren syndrome** (good prognosis): **erythema nodosum + bilateral hilar lymphadenopathy + arthritis** (+ fever).

Histology: **asteroid bodies**, **Schaumann bodies** (non-specific).

> Sarcoid: granuloma macrophages make calcitriol → high calcium.', '{"0": "PTH is **suppressed** in sarcoid hypercalcaemia.\n\n**Would be correct if** calcium were high with a **high PTH** and a parathyroid adenoma.", "2": "PTHrP comes from squamous carcinomas.\n\n**Would be correct if** a smoker had a **central lung squamous carcinoma** and low PTH.", "3": "Bone metastases cause osteolytic hypercalcaemia.\n\n**Would be correct if** a patient with **breast cancer** had lytic bone lesions.", "4": "Vitamin D toxicity raises 25-OH vitamin D from supplements.\n\n**Would be correct if** the patient had been taking **high-dose vitamin D** injections."}'),
  ('PAT-0140', 'Pathology', 'Systemic pathology', 'Idiopathic pulmonary fibrosis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 68-year-old man has progressive breathlessness, dry cough, finger clubbing and fine ''velcro'' crackles at the lung bases. Spirometry shows reduced FVC with a normal FEV1/FVC ratio and low DLCO. What pattern of disease is this?', '["Obstructive disease from emphysema", "Asthma with airway remodelling", "Restrictive lung disease from interstitial fibrosis (usual interstitial pneumonia)", "Chronic bronchitis", "Bronchiectasis"]', 2, 2, '**Idiopathic pulmonary fibrosis** shows the **usual interstitial pneumonia (UIP)** pattern: patchy **subpleural and basal** fibrosis, **fibroblastic foci**, and **honeycombing**, with areas of different ages. Repeated **epithelial injury** (often age, smoking, genetics such as telomerase and MUC5B) → abnormal repair driven by **TGF-β**.

## Restrictive versus obstructive
| | **Restrictive** | **Obstructive** |
|---|---|---|
| FEV1 | ↓ | ↓↓ |
| FVC | **↓** | ↓ or normal |
| **FEV1/FVC** | **Normal or ↑** (> 0.7) | **↓** (< 0.7) |
| TLC | **↓** | **↑** (air trapping) |
| Examples | **IPF**, sarcoid, asbestosis, chest wall, neuromuscular, obesity | **COPD**, asthma, bronchiectasis |

Causes of lung fibrosis: **drugs** (amiodarone, **bleomycin**, methotrexate, nitrofurantoin), radiation, connective tissue disease, pneumoconioses.

> Basal velcro crackles + clubbing + restrictive + low DLCO = IPF (UIP).', '{"0": "Emphysema causes obstruction with low FEV1/FVC.\n\n**Would be correct if** the FEV1/FVC were **below 0.7** with hyperinflation.", "1": "Asthma causes reversible obstruction.\n\n**Would be correct if** spirometry improved **> 12% after a bronchodilator**.", "3": "Chronic bronchitis causes obstruction with productive cough.\n\n**Would be correct if** the patient had **sputum** most days and a low FEV1/FVC.", "4": "Bronchiectasis causes obstruction with copious sputum and coarse crackles.\n\n**Would be correct if** the patient produced **large volumes of purulent sputum**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0121' AND 'PAT-0140';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 140) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 140);
