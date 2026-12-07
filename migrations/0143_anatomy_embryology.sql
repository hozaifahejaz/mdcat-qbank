-- PGET Paper I and FCPS Part 1: Anatomy, Embryology, 20 questions (ANA-0201 to ANA-0220).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0201', 'Anatomy', 'Embryology', 'First pharyngeal arch', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A baby is born with a small lower jaw, underdeveloped cheekbones, malformed outer ears and conductive deafness. Abnormal development of which pharyngeal arch explains these features, and which nerve belongs to it?', '["Second arch; facial nerve (VII)", "Third arch; glossopharyngeal nerve (IX)", "Fourth arch; superior laryngeal nerve (X)", "Sixth arch; recurrent laryngeal nerve (X)", "First arch; mandibular nerve (V3)"]', 0, 4, 'The **first pharyngeal arch** (mandibular arch) forms the **jaws**, the **malleus and incus**, and the **muscles of mastication**, all supplied by **V3**. Failure of **neural crest** cells to migrate into it gives **first arch syndromes**, such as **Treacher Collins syndrome** (mandibulofacial dysostosis).

## Pharyngeal arch derivatives
| Arch | Nerve | Skeleton | Muscles |
|---|---|---|---|
| **1st** | **V3** | **Maxilla, mandible, malleus, incus**, Meckel''s cartilage, sphenomandibular ligament | **Mastication** (temporalis, masseter, pterygoids), mylohyoid, anterior digastric, tensor tympani, tensor veli palatini |
| 2nd | **VII** | **Stapes**, styloid process, lesser horn and upper body of hyoid | **Facial expression**, stapedius, stylohyoid, posterior digastric |
| 3rd | **IX** | Greater horn and lower body of hyoid | **Stylopharyngeus** |
| 4th | **X** (superior laryngeal) | Laryngeal cartilages (thyroid) | Cricothyroid, pharyngeal constrictors, soft palate (except tensor) |
| 6th | **X** (recurrent laryngeal) | Laryngeal cartilages | Intrinsic laryngeal muscles (except cricothyroid) |

```flow
? Which arch? | Chewing muscles and jaw bones: 1st (V3) | Smiling muscles and stapes: 2nd (VII) | Stylopharyngeus: 3rd (IX) | Larynx and pharynx: 4th and 6th (X)
```

> First arch: jaw, malleus, incus, chewing muscles, V3.', '{"0": "The second arch forms the **stapes**, styloid and muscles of facial expression. Its defects do not shape the jaw and cheekbones.\n\n**Would be correct if** the baby had **facial muscle weakness** and a malformed stapes.", "1": "The third arch forms part of the **hyoid** and **stylopharyngeus**.\n\n**Would be correct if** the question asked which arch forms the **greater horn of the hyoid**.", "2": "The fourth arch forms laryngeal cartilages, cricothyroid and the pharyngeal constrictors.\n\n**Would be correct if** the question asked which arch forms **cricothyroid**.", "3": "The sixth arch forms most intrinsic laryngeal muscles.\n\n**Would be correct if** the question asked which arch gives the muscles supplied by the **recurrent laryngeal nerve**."}'),
  ('ANA-0202', 'Anatomy', 'Embryology', 'DiGeorge syndrome', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A newborn has seizures from low calcium, repeated infections, and a heart defect. A chest X-ray shows no thymic shadow. Failure of development of which embryonic structures explains this?', '["First and second pharyngeal clefts", "Third and fourth pharyngeal pouches", "Second pharyngeal arch", "First pharyngeal pouch", "Thyroglossal duct"]', 1, 1, '**DiGeorge syndrome** (22q11.2 deletion) causes failure of the **third and fourth pharyngeal pouches**. These form the **thymus** (3rd) and the **parathyroid glands** (3rd and 4th). Neural crest problems also cause **heart and facial defects**.

## Pharyngeal pouch derivatives
| Pouch | Forms |
|---|---|
| 1st | Middle ear cavity, auditory tube |
| 2nd | Palatine tonsil (crypts) |
| **3rd** | **Thymus** + **inferior parathyroids** |
| **4th** | **Superior parathyroids** + ultimobranchial body (C cells) |

## Features: CATCH-22
```flow
C: Cardiac defects (truncus arteriosus, tetralogy of Fallot, interrupted aortic arch)
A: Abnormal face (low-set ears, small jaw)
T: Thymus absent or small → T-cell deficiency, infections
C: Cleft palate
H: Hypocalcaemia (no parathyroids) → tetany, seizures
22: chromosome 22q11 deletion
```

> No thymus + low calcium + heart defect: DiGeorge, 3rd and 4th pouches.', '{"0": "The first cleft forms the **external ear canal**; the others normally disappear. A persistent second cleft forms a **branchial cyst**.\n\n**Would be correct if** the question asked about a **branchial cyst** at the front of sternocleidomastoid.", "2": "The second arch forms the facial muscles, stapes and part of the hyoid, not the thymus or parathyroids.\n\n**Would be correct if** the baby had **facial palsy** with stapes defects.", "3": "The first pouch forms the **middle ear and auditory tube**.\n\n**Would be correct if** the question asked which pouch forms the **tympanic cavity**.", "4": "The thyroglossal duct marks the descent of the **thyroid**, not the thymus or parathyroids.\n\n**Would be correct if** the baby had a **midline neck cyst** moving with tongue protrusion."}'),
  ('ANA-0203', 'Anatomy', 'Embryology', 'Branchial cyst and fistula', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A 20-year-old has a smooth swelling at the front border of the upper sternocleidomastoid. An abnormal tract from it opens into the throat near the palatine tonsil. Which embryonic structure has persisted?', '["Thyroglossal duct", "Second pharyngeal cleft (cervical sinus), with a fistula to the second pouch", "First pharyngeal cleft", "Third pharyngeal pouch", "Ductus venosus"]', 1, 1, 'During development, the **second arch** grows down over the 2nd, 3rd and 4th clefts, forming a temporary cavity: the **cervical sinus**. If it does not close, a **branchial (lateral cervical) cyst** forms at the **front border of sternocleidomastoid**. A **fistula** may connect it to the **skin** and to the **tonsillar fossa** (2nd pouch).

## Course of a second branchial fistula
```flow
Opening on the skin at the front border of the lower sternocleidomastoid
Up along the carotid sheath
Between the internal and external carotid arteries
Over the hypoglossal and glossopharyngeal nerves
Opens into the tonsillar fossa (2nd pouch)
```

## Neck lumps from embryonic remnants
| Lump | Position | Origin |
|---|---|---|
| **Branchial cyst** | **Front border of sternocleidomastoid**, upper third | **2nd cleft / cervical sinus** |
| Thyroglossal cyst | Midline, near hyoid; moves with tongue | Thyroglossal duct |
| Cystic hygroma | Lower posterior triangle; transilluminates | Lymphatic sacs |
| Dermoid | Midline, under the chin | Trapped ectoderm |

> Lateral neck cyst at the front of sternocleidomastoid opening into the tonsil: second branchial cleft.', '{"0": "The thyroglossal duct gives a **midline** cyst that moves with tongue protrusion.\n\n**Would be correct if** the swelling were in the **midline** near the hyoid.", "2": "First cleft remnants lie near the **ear and angle of the jaw**, close to the parotid and facial nerve.\n\n**Would be correct if** the sinus opened near the **ear canal** or below the angle of the jaw.", "3": "The third pouch forms the **thymus and inferior parathyroids**.\n\n**Would be correct if** the question asked about an **ectopic parathyroid** or thymic cyst in the neck.", "4": "The ductus venosus is a fetal vessel in the liver, not in the neck.\n\n**Would be correct if** the question asked which fetal vessel becomes the **ligamentum venosum**."}'),
  ('ANA-0204', 'Anatomy', 'Embryology', 'Development of the tongue', 'hard', 'BRS Embryology; Langman Medical Embryology', 'Why is the back third of the tongue supplied by the glossopharyngeal nerve for both general sensation and taste, while the front two-thirds is supplied by two different nerves?', '["The whole tongue develops from the 2nd arch", "The front two-thirds develops from the 1st arch (lingual nerve, V3) with taste via the chorda tympani (VII, 2nd arch); the back third from the 3rd arch (IX)", "The back third develops from the 4th arch, supplied by X", "The front two-thirds develops from occipital somites", "The tongue muscles and lining come from the same arch"]', 1, 1, 'The tongue''s **lining** comes from the **pharyngeal arches**, while its **muscles** come from **occipital somites** (hypoglossal nerve). Each part keeps the nerve of the arch it came from.

## Nerves of the tongue and their origin
| Part | Develops from | General sensation | Taste |
|---|---|---|---|
| **Front two-thirds** | **1st arch** (lateral lingual swellings, tuberculum impar) | **Lingual nerve (V3)** | **Chorda tympani (VII)** |
| **Back third** | **3rd arch** (hypobranchial eminence; grows over the 2nd) | **Glossopharyngeal (IX)** | **Glossopharyngeal (IX)** |
| Root near epiglottis | 4th arch | Vagus (internal laryngeal) | Vagus |
| **Muscles** | **Occipital somites** | | Motor: **hypoglossal (XII)**; palatoglossus: vagus |

## Why taste in front comes from VII
```flow
2nd arch (VII) is overgrown by the 3rd arch, so no 2nd-arch lining remains
VII still sends taste fibres forward through the chorda tympani
They join the lingual nerve to reach the front two-thirds
```

The **sulcus terminalis** (V-shaped groove) marks the line between front and back; the **foramen caecum** at its apex is where the thyroid began.

> Front: V3 to feel, VII to taste. Back: IX does both. Muscles: XII.', '{"0": "The 2nd arch contributes almost no lining to the adult tongue; it is overgrown by the 3rd arch.\n\n**Would be correct if** the question asked which arch''s nerve carries **taste** from the front of the tongue (VII).", "2": "The 4th arch forms only the small part near the **epiglottis**, supplied by the vagus.\n\n**Would be correct if** the question asked about sensation from the **root of the tongue near the epiglottis**.", "3": "Occipital somites form the tongue **muscles**, not the lining.\n\n**Would be correct if** the question asked why the tongue **muscles** are supplied by the hypoglossal nerve.", "4": "The lining and the muscles come from **different** sources: arches and somites.\n\n**Would be correct if** the question asked about a structure like the **muscles of mastication**, whose muscles and nerve both come from the 1st arch."}'),
  ('ANA-0205', 'Anatomy', 'Embryology', 'Neural crest derivatives', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A baby has severe constipation since birth and a swollen abdomen. Biopsy of the rectum shows no ganglion cells in the submucosal and myenteric plexuses. Which embryonic cell population failed to migrate into the bowel?', '["Neural tube (neuroectoderm) cells", "Paraxial mesoderm", "Endoderm of the hindgut", "Surface ectoderm", "Neural crest cells"]', 0, 4, 'The ganglion cells of the gut wall (**enteric nervous system**) come from **neural crest cells** that migrate along the gut from top to bottom. If they stop early, the last part of the bowel has **no ganglion cells**, cannot relax, and acts as a blockage: **Hirschsprung disease** (often a **RET** gene mutation; more common in Down syndrome).

## Neural crest derivatives
| Group | Examples |
|---|---|
| **Neurons and glia of the PNS** | Dorsal root ganglia, autonomic ganglia, **enteric plexuses**, Schwann cells |
| Endocrine | **Adrenal medulla** (chromaffin cells), **thyroid C cells** |
| Skin | **Melanocytes** |
| Head and heart | Pharyngeal arch cartilage and bones, odontoblasts, **aorticopulmonary septum** |
| Other | Pia and arachnoid |

## Hirschsprung disease
```flow
Neural crest cells stop migrating before reaching the rectum
Aganglionic segment (always includes the rectum) cannot relax
Bowel above it dilates (megacolon)
Delayed meconium (over 48 hours), distension, vomiting
Rectal biopsy: no ganglion cells; diagnosis confirmed; resect the segment
```

> No ganglion cells in the rectum = neural crest failed to arrive: Hirschsprung.', '{"0": "Neural tube cells form the **brain, spinal cord** and retina, not the enteric plexuses.\n\n**Would be correct if** the question asked which cells form the **motor neurons** of the spinal cord.", "1": "Paraxial mesoderm forms **somites**: skeletal muscle, vertebrae and dermis.\n\n**Would be correct if** the question asked which tissue forms the **vertebrae and back muscles**.", "2": "Hindgut endoderm forms the **lining** of the distal colon and rectum, not its nerve cells.\n\n**Would be correct if** the question asked which germ layer forms the **epithelium of the colon**.", "3": "Surface ectoderm forms the **epidermis**, lens and inner ear.\n\n**Would be correct if** the question asked which germ layer forms the **lens of the eye**."}'),
  ('ANA-0206', 'Anatomy', 'Embryology', 'Tetralogy of Fallot', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A toddler turns blue when crying and squats after running. Echocardiography shows a narrow right ventricular outflow, a ventricular septal defect, an aorta sitting over both ventricles and a thick right ventricle. What developmental error causes this?', '["Failure of the aorticopulmonary septum to spiral", "Failure of the septum primum to fuse with the endocardial cushions", "Persistence of the ductus arteriosus", "Anterior (and upward) displacement of the infundibular (aorticopulmonary) septum", "Failure of the truncus arteriosus to divide at all"]', 3, 3, 'In **tetralogy of Fallot**, abnormal neural crest migration makes the **infundibular part of the aorticopulmonary septum** shift **forwards and upwards**. This one error produces all four features.

## One shift, four defects (PROVe)
```flow
Infundibular septum displaced forward and up
? Results | Pulmonary outflow narrowed: Pulmonary stenosis | Septum no longer meets the muscular septum: VSD | Aorta shifted to sit over the VSD: Overriding aorta | Right ventricle works against stenosis: Right ventricular hypertrophy
```

## Clinical picture
| Feature | Reason |
|---|---|
| **Cyanosis** (''tet spells'') | Right-to-left shunt through the VSD |
| **Squatting** | Raises systemic resistance, pushes more blood into the lungs |
| **Boot-shaped heart** on X-ray | Right ventricular hypertrophy lifts the apex |
| Severity | Depends mostly on the degree of **pulmonary stenosis** |

## Cyanotic heart diseases (the 5 Ts)
Truncus arteriosus, **Transposition**, **Tetralogy**, Tricuspid atresia, Total anomalous pulmonary venous return.

> Tetralogy: one forward shift of the infundibular septum, four defects.', '{"0": "Failure of the septum to **spiral** gives **transposition of the great arteries**: the aorta arises from the right ventricle and the pulmonary trunk from the left.\n\n**Would be correct if** a newborn was deeply blue from birth and survived only because of a PDA or septal defect.", "1": "Failure of the septum primum to meet the endocardial cushions gives an **ostium primum** ASD (an atrioventricular septal defect), common in Down syndrome.\n\n**Would be correct if** a child with **Down syndrome** had an atrial septal defect low down near the AV valves.", "2": "A patent ductus arteriosus gives a **continuous machine-like murmur**, usually without cyanosis at first.\n\n**Would be correct if** a premature baby had a **machinery murmur** and bounding pulses.", "4": "Failure of the truncus to divide at all gives **persistent truncus arteriosus**, one great artery leaving both ventricles.\n\n**Would be correct if** a single large vessel arose from the heart over a VSD, often in DiGeorge syndrome."}'),
  ('ANA-0207', 'Anatomy', 'Embryology', 'Fetal circulation', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'In the fetal circulation, which vessel carries blood with the highest oxygen saturation?', '["Umbilical arteries", "Ductus arteriosus", "Pulmonary artery", "Umbilical vein", "Descending aorta below the ductus"]', 3, 3, 'In the fetus the **placenta**, not the lungs, oxygenates the blood. The **umbilical vein** brings this oxygen-rich blood (about **80%** saturated) back to the fetus.

## Pathway of fetal blood
```flow
Placenta
Umbilical vein (highest O2, about 80%)
Ductus venosus (bypasses the liver sinusoids)
Inferior vena cava (mixes with blood from the lower body)
Right atrium → foramen ovale (most IVC blood streams through) → left atrium → left ventricle → aorta → head and heart (best-oxygenated blood to the brain)
SVC blood → right ventricle → pulmonary trunk → ductus arteriosus → descending aorta
Umbilical arteries (low O2) → back to the placenta
```

## Three fetal shunts and their remnants
| Shunt | Joins | Adult remnant |
|---|---|---|
| **Ductus venosus** | Umbilical vein to IVC | **Ligamentum venosum** |
| **Foramen ovale** | Right atrium to left atrium | **Fossa ovalis** |
| **Ductus arteriosus** | Pulmonary trunk to aorta | **Ligamentum arteriosum** |
| Umbilical vein | | **Ligamentum teres** (round ligament of liver) |
| Umbilical arteries | | **Medial umbilical ligaments** |

> In the fetus, the vein from the placenta carries the best blood.', '{"0": "Umbilical arteries carry **deoxygenated** blood from the fetus back to the placenta.\n\n**Would be correct if** the question asked which vessels carry the **lowest-oxygen** blood away from the fetus.", "1": "The ductus arteriosus carries mostly **SVC blood** (poorly oxygenated) from the pulmonary trunk to the aorta.\n\n**Would be correct if** the question asked which shunt lets blood **bypass the lungs** from the pulmonary trunk.", "2": "The fetal pulmonary artery carries mostly **SVC blood**, low in oxygen, and most of it goes through the ductus.\n\n**Would be correct if** the question asked which vessel''s blood is diverted through the **ductus arteriosus**.", "4": "Below the ductus, aortic blood is **mixed** with low-oxygen ductal blood.\n\n**Would be correct if** the question asked why the **lower body** of the fetus gets less oxygenated blood than the head."}'),
  ('ANA-0208', 'Anatomy', 'Embryology', 'Patent ductus arteriosus', 'easy', 'BRS Embryology; Langman Medical Embryology', 'A premature baby has a continuous ''machinery'' murmur under the left clavicle and bounding pulses. Which drug may close the abnormal vessel, and how does it work?', '["Indomethacin, which blocks prostaglandin synthesis", "Prostaglandin E1, which relaxes the vessel", "Adrenaline, which constricts the vessel", "Digoxin, which slows the heart", "Atropine, which blocks vagal tone"]', 0, 0, 'The **ductus arteriosus** joins the **pulmonary trunk** to the **aorta** in the fetus. It is held open by **prostaglandin E2** (from the placenta) and low oxygen. After birth, rising oxygen and falling prostaglandins close it. In **premature** babies it often stays open: **patent ductus arteriosus (PDA)**.

## Opening and closing the ductus
| Goal | Drug | How |
|---|---|---|
| **Close** a PDA | **Indomethacin** or ibuprofen (NSAIDs) | **Block COX** → less prostaglandin |
| **Keep it open** (e.g. in transposition until surgery) | **Prostaglandin E1** (alprostadil) | Relaxes the duct |

## What happens with a PDA
```flow
After birth, aortic pressure exceeds pulmonary pressure
Blood flows from the aorta into the pulmonary artery (left-to-right shunt)
Continuous machinery murmur; wide pulse pressure, bounding pulses
Long term: lungs overloaded → pulmonary hypertension → shunt reverses (Eisenmenger): cyanosis of the LOWER body only (differential cyanosis)
```

Associated with **prematurity** and **congenital rubella**.

> Close a PDA with indomethacin; keep it open with prostaglandin E1.', '{"1": "Prostaglandin E1 **keeps** the duct **open**, used in duct-dependent heart defects.\n\n**Would be correct if** a newborn with **transposition of the great arteries** needed the duct kept open until surgery.", "2": "Adrenaline is not used to close the ductus.\n\n**Would be correct if** the question asked about the first drug in **anaphylaxis**.", "3": "Digoxin helps heart failure and some arrhythmias but does not close the duct.\n\n**Would be correct if** the question asked about controlling heart rate in **atrial fibrillation**.", "4": "Atropine speeds the heart by blocking the vagus. It has no effect on the ductus.\n\n**Would be correct if** the question asked about treating **symptomatic bradycardia**."}'),
  ('ANA-0209', 'Anatomy', 'Embryology', 'Atrial septal defects', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A 30-year-old woman has a fixed, widely split second heart sound and a soft systolic murmur at the upper left sternal edge. Echo shows a defect in the middle of the atrial septum at the fossa ovalis. What is the most common developmental cause?', '["Ostium primum defect: failure of septum primum to fuse with the endocardial cushions", "Sinus venosus defect near the entry of the superior vena cava", "Failure of the interventricular septum to close", "Patent ductus arteriosus", "Ostium secundum defect: excessive resorption of septum primum or a short septum secundum"]', 0, 4, 'The atrial septum forms from two overlapping walls: **septum primum** and **septum secundum**, leaving the **foramen ovale** as a flap valve. An **ostium secundum ASD** (the **commonest** ASD) lies at the **fossa ovalis** and comes from too much resorption of the septum primum or a short septum secundum.

## Formation of the atrial septum
```flow
Septum primum grows down; gap below it = ostium primum
Septum primum fuses with endocardial cushions (closes ostium primum)
Holes appear in the top of septum primum = ostium secundum
Septum secundum grows down on the right, leaving the foramen ovale
After birth, left atrial pressure rises and pushes septum primum against secundum: foramen closes
```

## Types of ASD
| Type | Site | Cause |
|---|---|---|
| **Ostium secundum** | **Middle (fossa ovalis)** | **Septum primum too resorbed / short secundum** (commonest) |
| Ostium primum | Low, near AV valves | Cushion defect (Down syndrome) |
| Sinus venosus | High, near SVC | Abnormal venous junction; anomalous pulmonary veins |
| Patent foramen ovale | Flap does not seal | Common (about 25%), usually harmless; paradoxical embolus |

## Why the S2 split is fixed
Left-to-right shunt keeps the right ventricle overloaded in both inspiration and expiration, so pulmonary valve closure is always late.

> Mid-septal ASD with fixed split S2: ostium secundum.', '{"0": "An ostium primum defect lies **low** in the septum near the AV valves, often with a cleft mitral valve, and is common in **Down syndrome**.\n\n**Would be correct if** the defect were in the **lower** atrial septum in a child with Down syndrome.", "1": "Sinus venosus defects lie **high**, near the SVC entry, and often have anomalous right pulmonary veins.\n\n**Would be correct if** the defect were at the **junction of the SVC and right atrium**.", "2": "A VSD gives a **harsh pansystolic murmur** at the lower left sternal edge, not a fixed split S2.\n\n**Would be correct if** the echo showed a hole in the **ventricular** septum.", "3": "A PDA gives a **continuous machinery murmur** below the left clavicle.\n\n**Would be correct if** there were a **continuous** murmur with bounding pulses."}'),
  ('ANA-0210', 'Anatomy', 'Embryology', 'Transposition of the great arteries', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A baby of a diabetic mother is deeply blue from the first hours of life. Echo shows the aorta arising from the right ventricle and the pulmonary trunk from the left ventricle. What keeps this baby alive until surgery?', '["The lungs supplying oxygen to the systemic circulation directly", "The umbilical vein, which stays open after birth", "Mixing of blood through a patent ductus arteriosus, foramen ovale or septal defect", "Increased haemoglobin binding to oxygen alone", "Closure of the ductus arteriosus"]', 2, 2, 'In **transposition of the great arteries**, the **aorticopulmonary septum fails to spiral**. The two circulations run **in parallel**: blue blood goes round the body and red blood goes round the lungs. Life depends on **mixing** through a **PDA**, **foramen ovale/ASD** or **VSD**.

## Normal vs transposition
| | Normal | **Transposition** |
|---|---|---|
| Septum | **Spirals** | **Straight** |
| Right ventricle → | Pulmonary trunk | **Aorta** |
| Left ventricle → | Aorta | **Pulmonary trunk** |
| Circulations | In series | **In parallel** (fatal without mixing) |

## Early management
```flow
Deep cyanosis at birth, not improved by oxygen
Prostaglandin E1 to keep the ductus OPEN
Balloon atrial septostomy to enlarge the foramen ovale (more mixing)
Arterial switch operation in the first weeks
```

Risk factor: **maternal diabetes**. X-ray: ''egg on a string''.

> Transposition: septum fails to spiral; survival needs mixing (keep the PDA open with PGE1).', '{"0": "In transposition, oxygenated blood from the lungs returns to the **left** ventricle and goes **back to the lungs**, not to the body.\n\n**Would be correct if** the circulations were in **series**, as in a normal heart.", "1": "The umbilical vein closes after birth (becoming the ligamentum teres) and carries no oxygen once the placenta is gone.\n\n**Would be correct if** the question asked which vessel brings oxygenated blood **before** birth.", "3": "Fetal haemoglobin binds oxygen tightly, but this cannot help if oxygen-rich blood never reaches the body.\n\n**Would be correct if** the question asked why fetal blood can take oxygen from **maternal** blood in the placenta.", "4": "Closure of the ductus **removes** a mixing route and can kill the baby.\n\n**Would be correct if** the question asked what causes a sudden **worsening** of cyanosis in the first days of life."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0211', 'Anatomy', 'Embryology', 'Midgut rotation and malrotation', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A 3-week-old baby suddenly starts vomiting bright green bile. An upper GI contrast study shows the duodenojejunal flexure lying to the right of the midline. What developmental error is present, and what is the urgent danger?', '["Duodenal atresia; perforation", "Pyloric stenosis; dehydration", "Hirschsprung disease; enterocolitis", "Malrotation of the midgut; volvulus with gut ischaemia", "Meckel''s diverticulum; bleeding"]', 3, 3, 'During weeks 6 to 10 the **midgut** herniates into the umbilical cord, **rotates 270° anticlockwise** around the **superior mesenteric artery**, and returns. If rotation is incomplete (**malrotation**), the duodenojejunal flexure lies on the **right**, the caecum lies high, and the mesentery has a **narrow base**, so the gut can twist: **midgut volvulus**.

## Normal rotation
```flow
Week 6: midgut loop herniates into the umbilical cord (physiological hernia)
Rotates 90° anticlockwise while outside
Week 10: returns to the abdomen, rotating a further 180° (total 270°)
Duodenojejunal flexure ends LEFT of the midline; caecum ends in the right iliac fossa
Broad mesentery from DJ flexure to caecum holds the gut steady
```

## Malrotation dangers
| Problem | Effect |
|---|---|
| **Ladd''s bands** (from high caecum across the duodenum) | Duodenal blockage |
| **Narrow mesenteric base** | **Volvulus** → SMA twisted → whole midgut ischaemic |

**Bilious vomiting in a baby = surgical emergency** until proved otherwise.

> Green vomit + DJ flexure on the right: malrotation with risk of volvulus.', '{"0": "Duodenal atresia presents in the **first day** with bilious vomiting and a **''double bubble''** X-ray, often in Down syndrome. The DJ flexure position is not the clue.\n\n**Would be correct if** a newborn with **Down syndrome** vomited bile from day one with a double bubble.", "1": "Pyloric stenosis causes **non-bilious projectile** vomiting at about 2 to 8 weeks, with a palpable ''olive''.\n\n**Would be correct if** the vomit were **milky, not green**, with a hypochloraemic alkalosis.", "2": "Hirschsprung disease causes **delayed meconium** and distension. Enterocolitis is a later danger.\n\n**Would be correct if** the baby had **not passed meconium** in 48 hours.", "4": "Meckel''s diverticulum usually causes **painless rectal bleeding** in toddlers.\n\n**Would be correct if** a 2-year-old passed **dark red blood** without pain."}'),
  ('ANA-0212', 'Anatomy', 'Embryology', 'Omphalocele and gastroschisis', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A newborn has bowel loops lying outside the abdomen through a defect just to the right of a normal umbilical cord. The bowel is not covered by any membrane and looks thickened. What is this, and how does it differ from an omphalocele?', '["Omphalocele: covered by a sac, cord enters the sac", "Umbilical hernia: covered by skin", "Gastroschisis: abdominal wall defect, no covering sac, usually no other anomalies", "Gastroschisis: covered by peritoneum and amnion", "Omphalocele: failure of midgut to rotate only"]', 2, 2, '**Gastroschisis** is a defect of the **abdominal wall**, usually **to the right** of the umbilicus. The bowel is **not covered** by a sac and floats in amniotic fluid, which makes it **thick and matted**.

## Gastroschisis vs omphalocele
| Feature | **Gastroschisis** | Omphalocele (exomphalos) |
|---|---|---|
| Defect | **Abdominal wall, right of the cord** | At the **umbilical ring** |
| Covering | **None** | **Sac** of peritoneum and amnion |
| Cord | Normal, beside the defect | Enters the **sac** |
| Cause | Vascular accident in the wall | **Failure of the gut to return** after the physiological hernia |
| Other anomalies | **Rare** | **Common**: trisomy 13, 18, **Beckwith-Wiedemann**, heart defects |
| Mother | Young | |
| AFP | Raised | Raised |

```flow
? Is the bowel covered by a sac? | No, defect beside a normal cord: gastroschisis (look for bowel damage) | Yes, cord inserts into the sac: omphalocele (look for chromosome and heart defects)
```

> Gastroschisis: bare bowel beside the cord. Omphalocele: bowel in a sac at the cord.', '{"0": "An omphalocele **has** a sac and the cord inserts into it, so it does not match a bare bowel beside a normal cord.\n\n**Would be correct if** the bowel were inside a **shiny membrane** with the cord entering it.", "1": "An umbilical hernia is **covered by skin** and usually closes by itself by about 3 years.\n\n**Would be correct if** a baby had a **skin-covered bulge** at the navel that got bigger on crying.", "3": "Gastroschisis has **no** covering; a peritoneum and amnion sac means omphalocele.\n\n**Would be correct if** the description were of an **omphalocele**.", "4": "An omphalocele is a failure of the gut to **return** to the abdomen, not just a failure to rotate, and it has a sac.\n\n**Would be correct if** the question asked which defect follows failure of the **physiological umbilical hernia** to reduce."}'),
  ('ANA-0213', 'Anatomy', 'Embryology', 'Tracheo-oesophageal fistula', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A mother had too much amniotic fluid in pregnancy. Her newborn baby drools frothy saliva and coughs and turns blue when fed. A tube passed into the oesophagus stops at 10 cm, and the X-ray shows gas in the stomach. What is the most likely defect?', '["Isolated oesophageal atresia without a fistula", "Oesophageal atresia with a distal tracheo-oesophageal fistula", "H-type fistula without atresia", "Duodenal atresia", "Pyloric stenosis"]', 1, 1, 'The trachea and oesophagus develop from the **foregut**, separated by the **tracheo-oesophageal septum**. If the septum deviates, the oesophagus ends blindly (**atresia**) and the lower oesophagus joins the trachea (**fistula**). The **commonest** type (about 85%) is **proximal atresia with a distal fistula**.

## Clues to the type
| Finding | Explanation |
|---|---|
| **Polyhydramnios** | Fetus cannot swallow amniotic fluid |
| Frothy saliva, choking on feeds | Blind upper pouch fills and spills into the larynx |
| Tube stops at about 10 cm | Blind upper oesophageal pouch |
| **Gas in the stomach** | Air enters the stomach **through the distal fistula** from the trachea |

```flow
? Gas in the abdomen on X-ray? | Yes: distal fistula present (commonest type) | No (gasless abdomen): pure atresia without a fistula
```

Associated with the **VACTERL** association (Vertebral, Anal, Cardiac, Tracheo-oesophageal, Renal, Limb).

> Polyhydramnios + frothy drool + tube stuck + gas in stomach: atresia with distal TOF.', '{"0": "Pure atresia without a fistula gives a **gasless** abdomen, since air cannot reach the stomach.\n\n**Would be correct if** the X-ray showed **no gas** in the stomach or bowel.", "2": "An H-type fistula has **no atresia**: a tube passes into the stomach, and the child has repeated chest infections and coughing with feeds, often found later.\n\n**Would be correct if** the tube passed easily and the child had **recurrent pneumonia** over months.", "3": "Duodenal atresia gives bilious vomiting and a ''double bubble'', but a tube passes into the stomach.\n\n**Would be correct if** the X-ray showed a **double bubble** with no distal gas in a baby with Down syndrome.", "4": "Pyloric stenosis appears at about 2 to 8 weeks with projectile non-bilious vomiting.\n\n**Would be correct if** a 4-week-old had **projectile vomiting** and a palpable olive."}'),
  ('ANA-0214', 'Anatomy', 'Embryology', 'Duodenal atresia', 'easy', 'BRS Embryology; Langman Medical Embryology', 'A newborn with Down syndrome vomits bile within hours of birth. An abdominal X-ray shows two large gas bubbles with no gas further down. What developmental process failed?', '["Rotation of the midgut", "Migration of neural crest cells to the rectum", "Recanalisation of the duodenum", "Closure of the vitelline duct", "Fusion of the dorsal and ventral pancreatic buds"]', 2, 2, 'During weeks 5 to 6, the lining of the **duodenum** grows so fast that it **blocks the lumen**. By about week 8 to 10 the lumen opens again (**recanalisation**). Failure gives **duodenal atresia**.

## Findings
| Finding | Reason |
|---|---|
| **Bilious** vomiting (usually) | Block is **below** the ampulla of Vater |
| **''Double bubble''** | Gas in the **stomach** and **dilated first part of the duodenum** |
| No gas beyond | Complete block |
| Polyhydramnios | Fetus cannot absorb swallowed fluid |
| **Down syndrome** | About 30% of cases |

## Other duodenal blockages in newborns
```flow
? Cause of high bowel block | Failed recanalisation: duodenal atresia (double bubble, no distal gas) | Ring of pancreas around the duodenum: annular pancreas (ventral bud split) | Ladd''s bands with malrotation: risk of volvulus
```

> Double bubble + Down syndrome: duodenal atresia from failed recanalisation.', '{"0": "Malrotation can block the duodenum with Ladd''s bands, and some gas often passes further down.\n\n**Would be correct if** the DJ flexure lay on the **right** with risk of volvulus.", "1": "Failed neural crest migration causes **Hirschsprung disease**: delayed meconium and distension.\n\n**Would be correct if** the baby had **not passed meconium** and had a distended abdomen.", "3": "A persistent vitelline duct forms a **Meckel''s diverticulum** or umbilical fistula.\n\n**Would be correct if** **meconium leaked from the umbilicus**.", "4": "Abnormal migration of the ventral bud can form an **annular pancreas**, also causing a double bubble, but the question asks about the commonest cause linked with Down syndrome.\n\n**Would be correct if** surgery found a **ring of pancreatic tissue** encircling the second part of the duodenum."}'),
  ('ANA-0215', 'Anatomy', 'Embryology', 'Critical periods and teratogens', 'easy', 'BRS Embryology; Langman Medical Embryology', 'A woman learns she is pregnant. During which period is the embryo most sensitive to teratogens causing major structural birth defects, and why?', '["Weeks 3 to 8 after fertilisation, during organogenesis", "Weeks 0 to 2, during implantation", "Weeks 12 to 20, during fetal growth", "The last trimester, when the brain grows fastest", "Sensitivity is the same throughout pregnancy"]', 0, 0, 'The **embryonic period** (weeks **3 to 8**) is when the **organs form (organogenesis)**. Teratogens acting then cause **major structural defects**. Before this, the embryo usually either dies or recovers completely (''**all or none**''). After this, damage mostly affects **growth and function**.

## Sensitivity by stage
| Weeks after fertilisation | Stage | Effect of a teratogen |
|---|---|---|
| **0 to 2** | Pre-embryonic (cleavage, implantation) | **All or none**: miscarriage or normal |
| **3 to 8** | **Embryonic: organogenesis** | **Major structural defects** |
| 9 to birth | Fetal | Growth restriction, functional and minor defects (brain, genitalia still sensitive) |

## Common teratogens
| Teratogen | Defect |
|---|---|
| **Alcohol** | Fetal alcohol syndrome (smooth philtrum, thin upper lip, small head) |
| Valproate | Neural tube defects |
| Isotretinoin (vitamin A) | Ear, heart, CNS defects |
| Warfarin | Nasal hypoplasia, bone stippling |
| ACE inhibitors | Kidney damage (2nd/3rd trimester) |
| Thalidomide | Limb defects (phocomelia) |
| Rubella | Cataracts, deafness, PDA |

> Weeks 3 to 8: organs form, so structural defects strike hardest.', '{"1": "Weeks 0 to 2 follow the **all-or-none** rule: either the embryo dies or develops normally.\n\n**Would be correct if** the question asked when a teratogen usually causes **miscarriage or no effect** at all.", "2": "By weeks 12 to 20 the organs have formed. Teratogens mainly affect **growth** and **function**.\n\n**Would be correct if** the question asked about **growth restriction** from a drug taken in mid-pregnancy.", "3": "The brain does grow fast late in pregnancy, so damage then affects function (e.g. learning), not major structures.\n\n**Would be correct if** the question asked about **functional** brain effects of late exposure.", "4": "Sensitivity is **not** the same: it peaks during organogenesis.\n\n**Would be correct if** the question were about a drug that harms the fetus at **any** stage, such as some radiation doses."}'),
  ('ANA-0216', 'Anatomy', 'Embryology', 'Horseshoe kidney', 'easy', 'BRS Embryology; Langman Medical Embryology', 'A CT scan of a girl with Turner syndrome shows that the lower poles of her two kidneys are joined across the midline in front of the aorta. During development, what stopped these kidneys rising to their normal position?', '["The superior mesenteric artery caught the upper poles", "The coeliac trunk blocked their ascent", "The ureters were too short", "The renal arteries failed to form", "The inferior mesenteric artery caught the fused lower poles"]', 0, 4, 'The kidneys form in the **pelvis** (metanephros) and **ascend** to the lumbar region between weeks 6 and 9. In a **horseshoe kidney**, the **lower poles fuse** across the midline. As the joined kidney rises, its isthmus is **caught under the inferior mesenteric artery**, so it stays low (about L3 to L5).

## Facts about horseshoe kidney
| Feature | Detail |
|---|---|
| Fused part | Usually **lower poles** |
| Trapped by | **Inferior mesenteric artery** |
| Associations | **Turner syndrome**, trisomies 13, 18, 21 |
| Problems | Often none; may get **pelvi-ureteric obstruction**, stones, infection (ureters pass over the isthmus) |

## Other kidney development points
```flow
Pronephros (week 4): disappears
Mesonephros: temporary kidney; its duct becomes the vas deferens in males
Metanephros (week 5): permanent kidney
? Two parts | Ureteric bud: ureter, pelvis, calyces, collecting ducts | Metanephric blastema (mesoderm): glomeruli to distal tubules (nephrons)
```

> Horseshoe kidney: fused lower poles caught under the IMA.', '{"0": "The SMA arises higher (L1). The isthmus is low, at the level of the IMA.\n\n**Would be correct if** the question asked which artery crosses the **third part of the duodenum** and the left renal vein.", "1": "The coeliac trunk arises at T12, far above the kidney''s starting point.\n\n**Would be correct if** the question asked which artery supplies the **foregut**.", "2": "Short ureters do not trap the kidney; the ureters grow as it rises.\n\n**Would be correct if** the question asked about a **pelvic kidney** that fails to rise for other reasons.", "3": "As the kidneys rise, they get new arteries at each level from the aorta. Failure of the arteries is not the cause.\n\n**Would be correct if** the question asked why some people have **accessory (extra) renal arteries**."}'),
  ('ANA-0217', 'Anatomy', 'Embryology', 'Potter sequence', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'An ultrasound in pregnancy shows almost no amniotic fluid. The baby is born with a flat face, low-set ears, limb deformities and severe breathing failure, and dies soon after birth. What is the underlying cause?', '["Bilateral renal agenesis, causing oligohydramnios that compresses the fetus and stops lung growth", "Oesophageal atresia, causing polyhydramnios", "Anencephaly, causing polyhydramnios", "Duodenal atresia, causing oligohydramnios", "Tracheo-oesophageal fistula, causing oligohydramnios"]', 0, 0, 'After about week 16, most **amniotic fluid** is **fetal urine**. If both kidneys are missing (**bilateral renal agenesis**) or urine cannot get out, fluid is very low (**oligohydramnios**). The fetus is squeezed in the womb and the **lungs do not grow**: the **Potter sequence**.

## How it develops
```flow
No urine (both kidneys absent, polycystic kidneys, or posterior urethral valves)
Oligohydramnios
? Effects | Compression of the fetus: flat face, low-set ears, receding chin, clubbed feet, limb deformities | No fluid for lung development: pulmonary hypoplasia (cause of death)
```

## Why renal agenesis happens
The **ureteric bud** fails to form or fails to meet the **metanephric blastema**, so no kidney forms.

## Amniotic fluid: too little vs too much
| Oligohydramnios (too little) | Polyhydramnios (too much) |
|---|---|
| **Kidney agenesis**, urinary blockage | **Cannot swallow**: oesophageal or duodenal atresia, anencephaly |
| Placental insufficiency | Maternal diabetes |
| Ruptured membranes | Twin-twin transfusion |

> Too little fluid → squashed face and limbs + small lungs: Potter sequence from absent kidneys.', '{"1": "Oesophageal atresia causes **polyhydramnios** (the fetus cannot swallow), not too little fluid.\n\n**Would be correct if** the pregnancy had **too much** fluid and the baby drooled frothy saliva.", "2": "Anencephaly causes **polyhydramnios** because swallowing is impaired.\n\n**Would be correct if** the scan showed **absent skull vault** and excess fluid.", "3": "Duodenal atresia causes **polyhydramnios**.\n\n**Would be correct if** the baby vomited bile with a **double bubble** after a pregnancy with excess fluid.", "4": "Tracheo-oesophageal fistula with atresia causes **polyhydramnios**.\n\n**Would be correct if** the scan showed **excess** fluid and a small or absent stomach bubble."}'),
  ('ANA-0218', 'Anatomy', 'Embryology', 'Hypospadias', 'easy', 'BRS Embryology; Langman Medical Embryology', 'A newborn boy has his urethral opening on the underside of the penis, partway down the shaft, and the penis is curved downward. Failure of which embryonic structures to fuse causes this?', '["Genital tubercle", "Labioscrotal swellings", "Paramesonephric (Müllerian) ducts", "Urethral (urogenital) folds", "Urorectal septum"]', 3, 3, 'In males, the **urethral folds** fuse along the **underside** of the developing penis to close the **penile (spongy) urethra**. If they fail to fuse completely, the urethra opens on the **ventral (under) surface**: **hypospadias**. It often comes with a downward curve (**chordee**).

## External genitalia: male and female equivalents
| Embryonic structure | Male | Female |
|---|---|---|
| **Genital tubercle** | **Glans and shaft of the penis** | Clitoris |
| **Urethral folds** | **Ventral penis (closes spongy urethra)** | **Labia minora** |
| Labioscrotal swellings | **Scrotum** | **Labia majora** |
| Urogenital sinus | Prostate, bladder, urethra | Bladder, urethra, lower vagina |

Male development needs **DHT** (testosterone converted by 5-alpha reductase).

## Hypospadias vs epispadias
```flow
? Where does the urethra open? | Underside (ventral): hypospadias, failure of urethral folds to fuse (common, about 1 in 250) | Top side (dorsal): epispadias, faulty position of the genital tubercle; often with bladder exstrophy
```

**Do not circumcise** a baby with hypospadias: the foreskin may be needed for repair.

> Underside opening = urethral folds did not fuse: hypospadias.', '{"0": "The genital tubercle forms the glans and shaft. A misplaced tubercle causes **epispadias** (opening on the upper side).\n\n**Would be correct if** the urethra opened on the **upper (dorsal)** surface, often with bladder exstrophy.", "1": "Labioscrotal swellings form the **scrotum**. Their failure to fuse gives a bifid scrotum.\n\n**Would be correct if** the scrotum were **split** in the midline.", "2": "The Müllerian ducts form the **uterus, tubes and upper vagina** in females. In males they regress under AMH.\n\n**Would be correct if** the question asked about a **uterus** found in a boy (persistent Müllerian duct syndrome).", "4": "The urorectal septum divides the cloaca into the **rectum and urogenital sinus**. Its defects cause anorectal malformations and fistulas.\n\n**Would be correct if** a baby had an **imperforate anus** with a fistula to the urethra."}'),
  ('ANA-0219', 'Anatomy', 'Embryology', 'Sex differentiation: AMH and testosterone', 'moderate', 'BRS Embryology; Langman Medical Embryology', 'A 16-year-old girl with normal breasts has never had a period. She has little pubic hair, a short blind-ending vagina and no uterus. Her karyotype is 46,XY and her testosterone is in the male range. What explains her development?', '["Androgen insensitivity: testes make AMH (so Müllerian ducts regress) but tissues cannot respond to testosterone", "5-alpha reductase deficiency: no DHT, but testosterone works", "Turner syndrome: 45,X with streak ovaries", "Congenital adrenal hyperplasia in a 46,XX girl", "Müllerian agenesis (MRKH) in a 46,XX girl"]', 0, 0, 'In **complete androgen insensitivity syndrome (AIS)**, a **46,XY** person has normal **testes**, but the **androgen receptor** does not work.

## What each hormone from the testis does
| Hormone | Made by | Effect | In AIS |
|---|---|---|---|
| **AMH (anti-Müllerian hormone)** | **Sertoli cells** | **Müllerian ducts regress** (no uterus, tubes, upper vagina) | **Works**: no uterus |
| **Testosterone** | **Leydig cells** | Keeps **Wolffian ducts** (epididymis, vas deferens, seminal vesicle) | **No effect**: Wolffian ducts lost |
| DHT | From testosterone (5-alpha reductase) | Male **external** genitalia, prostate | **No effect**: female external genitalia |

Breasts develop because testosterone is converted to **oestrogen** (aromatase). Pubic and axillary hair are sparse (androgen-dependent).

## Comparing causes of primary amenorrhoea
```flow
? Karyotype | 46,XY with testes, female look, no uterus, scant hair: androgen insensitivity (testes removed after puberty: cancer risk) | 46,XX, no uterus, normal hair: Müllerian agenesis (MRKH) | 45,X, short, streak ovaries, no breasts: Turner syndrome
```

> 46,XY, breasts, no uterus, scant hair: AMH worked, androgen receptors did not.', '{"1": "In 5-alpha reductase deficiency, testosterone works (Wolffian ducts form) but DHT is missing: ambiguous genitalia at birth that **virilise at puberty**, and **no breasts**.\n\n**Would be correct if** a child raised as a girl **virilised** at puberty, with a deep voice and growth of the phallus.", "2": "Turner syndrome is **45,X**, with streak ovaries, short stature and usually **no breast development** without treatment, and a uterus is present.\n\n**Would be correct if** the girl were **short**, with a webbed neck and no breasts.", "3": "Congenital adrenal hyperplasia in a 46,XX girl causes **virilisation** with a **normal uterus** and ovaries.\n\n**Would be correct if** a 46,XX baby had **ambiguous genitalia** and salt-wasting.", "4": "MRKH is 46,XX with normal ovaries and hair, but no uterus or upper vagina. Testosterone is normal female.\n\n**Would be correct if** the karyotype were **46,XX** with **normal pubic hair**."}'),
  ('ANA-0220', 'Anatomy', 'Embryology', 'Neural tube closure and anencephaly', 'easy', 'BRS Embryology; Langman Medical Embryology', 'An ultrasound at 14 weeks shows the fetus has no skull vault over the brain. Maternal serum alpha-fetoprotein is very high. Failure of which event causes this?', '["Closure of the caudal (posterior) neuropore around day 27", "Formation of the notochord", "Closure of the cranial (anterior) neuropore around day 25", "Migration of neural crest cells", "Fusion of the palatine shelves"]', 2, 2, 'The **neural tube** closes like a zip from the middle outwards. The **cranial (anterior) neuropore** closes at about **day 25**, and the **caudal (posterior) neuropore** at about **day 27 to 28**. If the cranial end fails to close, the brain does not develop properly and the skull vault does not form: **anencephaly**.

## Neural tube defects
| Defect | Failure | Result |
|---|---|---|
| **Anencephaly** | **Cranial neuropore** | No skull vault, little brain; not compatible with life; **polyhydramnios** (no swallowing) |
| **Spina bifida** (cystica) | **Caudal neuropore** | Meningocele or meningomyelocele in the lower back |
| Encephalocele | Skull defect | Brain tissue through a gap in the skull |

## Screening and prevention
```flow
Folic acid before conception and in early pregnancy
Raised alpha-fetoprotein (AFP) in maternal serum and amniotic fluid; raised acetylcholinesterase in amniotic fluid
Ultrasound: absent skull vault (anencephaly), lemon and banana signs (spina bifida)
```

> No skull vault + high AFP: anencephaly, failure of the cranial neuropore.', '{"0": "Failure of the caudal neuropore causes **spina bifida**, in the lower back, not an absent skull vault.\n\n**Would be correct if** the scan showed a **sac over the lumbar spine**.", "1": "The notochord induces the neural plate and becomes the **nucleus pulposus**. Its failure is not the cause of anencephaly.\n\n**Would be correct if** the question asked what the notochord forms in the adult (the nucleus pulposus).", "3": "Neural crest failure causes problems such as **Hirschsprung disease** or DiGeorge features, not anencephaly.\n\n**Would be correct if** the baby had **no ganglion cells** in the rectum.", "4": "Failure of the palatine shelves to fuse causes **cleft palate**.\n\n**Would be correct if** the baby had a gap in the **roof of the mouth**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'Embryology'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0201' AND 'ANA-0220';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 220) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 220);
