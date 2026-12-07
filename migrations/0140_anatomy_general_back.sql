-- PGET Paper I and FCPS Part 1: Anatomy, General anatomy, 20 questions (ANA-0141 to ANA-0160).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0141', 'Anatomy', 'General anatomy', 'Lumbar disc herniation', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A 40-year-old man lifts a heavy box and develops back pain shooting down the back of his leg to the big toe. He has numbness over the top of his foot and weakness of big toe extension. MRI shows a posterolateral disc prolapse. At which disc level, and which nerve root is compressed?', '["L4–L5 disc; L4 root", "L4–L5 disc; L5 root", "L5–S1 disc; L5 root", "L3–L4 disc; L3 root", "L5–S1 disc; S2 root"]', 1, 1, 'In the lumbar spine, each nerve root leaves **below** its own vertebra, high in the intervertebral foramen. A **posterolateral** disc prolapse at **L4–L5** misses the L4 root (already out of the foramen above the disc) and presses on the **L5 root**, which is crossing the disc on its way down.

## Rule for lumbar discs
```flow
Posterolateral prolapse at disc Lx–Ly
Hits the root numbered Ly (the lower one)
Example: L4–L5 disc → L5 root; L5–S1 disc → S1 root
(A far lateral prolapse can hit the root above: L4)
```

## Roots and their signs
| Root | Pain and numbness | Weakness | Reflex |
|---|---|---|---|
| L4 | Front of the knee, inner shin | Knee extension, ankle dorsiflexion | **Knee jerk** |
| **L5** | Outer leg, **top of the foot, big toe** | **Big toe extension** (EHL), foot dorsiflexion, hip abduction | None reliable |
| S1 | Back of calf, **sole and outer foot** | Plantar flexion (tiptoe) | **Ankle jerk** |

## Why posterolateral
The **posterior longitudinal ligament** is narrow and strong in the midline, so the nucleus pulposus bulges out **beside** it.

> L4–L5 prolapse → L5 root → big toe weakness and numb top of the foot.', '{"0": "The L4 root leaves through the foramen **above** the L4–L5 disc and is missed by a usual posterolateral prolapse.\n\n**Would be correct if** the disc prolapse were **far lateral** (into the foramen), or if the patient had a weak **knee jerk** and numb inner shin.", "2": "An L5–S1 disc prolapse compresses the **S1** root, not L5.\n\n**Would be correct if** the patient had numbness of the **sole and outer foot** with a lost **ankle jerk**.", "3": "An L3–L4 prolapse usually compresses **L4**. The L3 root gives pain in the front of the thigh.\n\n**Would be correct if** the question asked which disc commonly compresses the **L4** root.", "4": "An L5–S1 prolapse usually affects **S1**, not S2. A large central prolapse can affect several sacral roots (cauda equina syndrome).\n\n**Would be correct if** the patient had **saddle numbness** and urinary retention from a large central prolapse."}'),
  ('ANA-0142', 'Anatomy', 'General anatomy', 'Lumbar puncture', 'easy', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A doctor performs a lumbar puncture on an adult. She finds the line joining the highest points of the iliac crests and inserts the needle in the midline at that level. Which vertebral level is this, and why is it safe?', '["L1 spinous process; the cord ends at T12", "T12 spinous process; the cord ends at L3 in adults", "L4 spinous process (L3–L4 or L4–L5 space); the spinal cord ends at about L1–L2", "S2 spinous process; the dural sac ends at S4", "L2 spinous process; the cord ends at L4"]', 2, 2, 'The **supracristal line** (highest points of the iliac crests) crosses the **L4 spinous process**. The needle goes into the **L3–L4 or L4–L5 space**. The **spinal cord ends at L1–L2** in adults, but the **dural sac continues to S2**, so a needle here enters CSF among the floating **cauda equina** roots without hitting the cord.

## Key levels
| Structure | Adult | Newborn |
|---|---|---|
| **End of the spinal cord** (conus medullaris) | **L1 to L2** | **L3** |
| **End of the dural sac** (subarachnoid space) | **S2** | |
| Supracristal line | **L4 spinous process** | |

## Layers the needle passes through
```flow
Skin and subcutaneous fat
Supraspinous ligament
Interspinous ligament
Ligamentum flavum (a ''give'' is felt)
Epidural space (fat, veins): epidural injection stops here
Dura mater and arachnoid
Subarachnoid space: CSF flows (spinal injection or LP)
```

> Supracristal line = L4: well below the end of the cord at L1–L2.', '{"0": "L1 is too high: the cord in adults ends at **L1–L2**, not T12, so a needle here could hit the conus.\n\n**Would be correct if** the question asked the level of the **transpyloric plane** or the end of the cord in many adults (L1).", "1": "T12 is far too high and the cord does **not** reach L3 in adults (it does in newborns).\n\n**Would be correct if** the question asked where the cord ends in a **newborn** baby (L3).", "3": "S2 is where the **dural sac ends**, not a safe level to reach CSF in the midline.\n\n**Would be correct if** the question asked the level of the **posterior superior iliac spines** and the end of the dural sac.", "4": "The cord ends at L1–L2, not L4. L2 is close to the conus, so too high for a routine LP.\n\n**Would be correct if** the question asked about the level of the **renal hila** or the gonadal arteries."}'),
  ('ANA-0143', 'Anatomy', 'General anatomy', 'Caudal epidural block', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'To give anaesthesia for an operation on the anal region in a child, a needle is passed through a gap at the lower end of the sacrum, felt between two small bony horns. Which opening is this, and into which space is the drug injected?', '["Sacral hiatus; subarachnoid space", "Posterior sacral foramen; subarachnoid space", "Intervertebral foramen L5–S1; epidural space", "Sacral promontory; extradural space", "Sacral hiatus; epidural space"]', 0, 4, 'The **sacral hiatus** is the gap at the lower end of the sacrum where the **laminae of S5 (and often S4) do not fuse**. It lies between the two **sacral cornua** (horns), which can be felt above the natal cleft. A needle through it enters the **epidural (extradural) space** below the end of the dural sac.

## Why it is epidural, not spinal
```flow
Dural sac ends at S2
Below S2 the sacral canal holds only epidural fat, veins and nerve roots (in their dural sleeves)
Needle through the sacral hiatus enters this epidural space
Local anaesthetic bathes the sacral and lower lumbar roots
```

## Uses of caudal block
| Uses | Blocks |
|---|---|
| Surgery on the **anus, perineum, genitals** | Sacral roots (S2 to S5), coccygeal |
| Pain relief in labour (less used now) | |
| Children: hernia repair, circumcision | |

## Landmarks of the sacral hiatus
- Tip of the coccyx, then feel up for the **two sacral cornua**.
- The hiatus is covered by the sacrococcygeal ligament.

> Sacral hiatus between the cornua: caudal epidural, below the end of the dural sac.', '{"0": "The opening is right, but the subarachnoid space ends at **S2**, above the hiatus. A caudal needle normally stays epidural.\n\n**Would be correct if** the question asked what can go wrong if the needle is pushed **too high** into a low-ending dural sac (accidental spinal block).", "1": "The posterior sacral foramina let out the **dorsal rami** of sacral nerves, not a route into CSF.\n\n**Would be correct if** the question asked where the **dorsal rami** of S1 to S4 leave the sacrum.", "2": "The L5–S1 foramen lets out the L5 spinal nerve. It is not reached through the hiatus.\n\n**Would be correct if** the question asked where an **L5 nerve root block** is given.", "3": "The sacral promontory is the front edge of S1, inside the pelvis. It cannot be reached from the back.\n\n**Would be correct if** the question asked which landmark marks the back of the **pelvic inlet**."}'),
  ('ANA-0144', 'Anatomy', 'General anatomy', 'Hangman''s fracture', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'After a high-speed car crash, a driver has a fracture through both pedicles of the second cervical vertebra (axis) from sudden hyperextension of the neck. What is this injury called?', '["Jefferson fracture", "Clay-shoveller''s fracture", "Hangman''s fracture", "Odontoid (dens) fracture", "Burst fracture of a lumbar vertebra"]', 2, 2, 'A **hangman''s fracture** is a fracture through the **pedicles (pars interarticularis) of the axis (C2)**, caused by **hyperextension with traction** (as in judicial hanging or a face hitting the windscreen). The body of C2 can slip forward on C3.

## Fractures of the upper cervical spine
| Fracture | Bone and part | Mechanism |
|---|---|---|
| **Hangman''s** | **C2 pedicles (both sides)** | **Hyperextension** |
| Jefferson | **C1 ring** (front and back arches) | Axial load on top of the head (diving) |
| Odontoid (dens) | **C2 dens** | Flexion or extension; elderly falls |
| Clay-shoveller''s | Spinous process of **C7 or T1** | Muscle pull |

## Why it may not kill
```flow
Both pedicles of C2 break
The spinal canal at C2 is wide
The vertebral body and arch separate, widening the canal further
The cord may escape damage (in car crashes)
In judicial hanging, the added stretch and ligament tears crush the cord at this level
```

> C2 pedicles broken by hyperextension: hangman''s fracture.', '{"0": "A Jefferson fracture breaks the **ring of the atlas (C1)**, from a heavy load on the top of the head, as in diving into shallow water.\n\n**Would be correct if** the diver had a **burst fracture of C1** with the lateral masses pushed outwards.", "1": "A clay-shoveller''s fracture is an avulsion of the **spinous process of C7 or T1**, a stable injury.\n\n**Would be correct if** a labourer felt a sudden pain at the base of the neck while shovelling heavy soil.", "3": "A dens fracture breaks the **peg** of C2 that projects up into C1. It is common in elderly falls.\n\n**Would be correct if** an older person fell and broke the **odontoid process**.", "4": "A burst fracture usually affects the **thoracolumbar** junction from axial loading, such as a fall from height onto the feet.\n\n**Would be correct if** the patient fell from a roof onto his feet and broke **L1**."}'),
  ('ANA-0145', 'Anatomy', 'General anatomy', 'Atlantoaxial instability', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A woman with long-standing rheumatoid arthritis needs a general anaesthetic. The anaesthetist is worried about bending her neck forward during intubation. Rupture or weakening of which ligament could let the dens move backwards and compress the spinal cord?', '["Anterior longitudinal ligament", "Transverse ligament of the atlas", "Ligamentum flavum", "Nuchal ligament", "Supraspinous ligament"]', 1, 1, 'The **dens of C2** is held against the back of the **anterior arch of C1** by the **transverse ligament of the atlas** (part of the cruciform ligament). Rheumatoid arthritis can erode this ligament. When the neck is bent forward, the atlas (with the skull) slides forward on the axis, and the **dens pushes backwards into the spinal cord**.

## Ligaments of the atlantoaxial joint
| Ligament | Role |
|---|---|
| **Transverse ligament of atlas** | **Holds the dens against the anterior arch of C1** |
| Cruciform ligament | Transverse ligament plus upper and lower bands |
| Alar ligaments | Dens to the sides of the foramen magnum; limit rotation |
| Tectorial membrane | Upward continuation of the posterior longitudinal ligament |

## Who is at risk
```flow
? Causes of atlantoaxial instability | Rheumatoid arthritis (inflammation erodes the ligament) | Down syndrome (lax ligament) | Trauma
Neck flexion → C1 slides forward → dens compresses the cord → quadriplegia or sudden death
Check flexion-extension X-rays before surgery
```

> The transverse ligament holds the dens; lose it and flexion drives the dens into the cord.', '{"0": "The anterior longitudinal ligament runs down the **front** of the vertebral bodies and resists **hyperextension**.\n\n**Would be correct if** the question asked which ligament is torn in a **whiplash** hyperextension injury.", "2": "The ligamentum flavum joins the laminae. It gives the ''give'' felt during a lumbar puncture.\n\n**Would be correct if** the question asked which ligament the needle passes just before the **epidural space**.", "3": "The nuchal ligament runs down the back of the neck and gives attachment to muscles. It does not hold the dens.\n\n**Would be correct if** the question asked which ligament is the upward continuation of the **supraspinous ligament** in the neck.", "4": "The supraspinous ligament joins the tips of the spinous processes and limits flexion of the lower spine.\n\n**Would be correct if** the question asked which ligament is the **first** one crossed after the skin in a lumbar puncture."}'),
  ('ANA-0146', 'Anatomy', 'General anatomy', 'Spina bifida', 'easy', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A newborn baby has a sac on her lower back containing spinal cord and nerve roots, covered by a thin membrane. Her legs do not move. What is this defect, and which vitamin given before pregnancy reduces its risk?', '["Spina bifida occulta; folic acid", "Meningocele; vitamin B12", "Meningomyelocele; vitamin A", "Meningomyelocele; folic acid", "Myeloschisis; vitamin D"]', 3, 3, '**Spina bifida** is failure of the **vertebral arches** to fuse, linked to faulty closure of the **neural tube** at about week 4. When the sac contains **both meninges and spinal cord or roots**, it is a **meningomyelocele**. **Folic acid** before conception and in early pregnancy greatly reduces the risk.

## Types of spina bifida, from mildest to worst
| Type | Contents of the defect | Features |
|---|---|---|
| **Occulta** | Bony gap only | Tuft of hair or dimple over the lower back; usually no symptoms |
| Meningocele | **Meninges + CSF** | Sac on the back; nerves often normal |
| **Meningomyelocele** | **Meninges + cord or roots** | **Paralysis** of legs, loss of bladder and bowel control; often hydrocephalus (Chiari II) |
| Myeloschisis (rachischisis) | Open, flat neural tissue | Most severe |

## Screening and prevention
```flow
Folic acid 400 micrograms daily before conception (higher dose, 5 mg, if high risk)
Raised alpha-fetoprotein (AFP) in maternal blood and amniotic fluid
Ultrasound: lemon sign, banana sign (Chiari II)
Deliver by caesarean section to protect the sac
```

> Cord in the sac = meningomyelocele; folic acid prevents neural tube defects.', '{"0": "Spina bifida occulta is only a **bony** defect, often hidden under a tuft of hair, with no sac and usually no weakness.\n\n**Would be correct if** an adult had a **hairy patch** over L5 found by chance on an X-ray.", "1": "A meningocele contains **meninges and CSF only**, so the legs usually work. B12 is not the main preventive vitamin.\n\n**Would be correct if** the sac contained **only CSF and meninges** and the baby moved her legs normally.", "2": "The defect is right, but **vitamin A** in excess can actually **cause** birth defects. Folic acid is the preventive vitamin.\n\n**Would be correct if** the question asked which vitamin in **high doses** is teratogenic (isotretinoin is a vitamin A derivative).", "4": "Myeloschisis is an open, flat plate of neural tissue with **no sac**. Vitamin D does not prevent neural tube defects.\n\n**Would be correct if** the defect were a **flat open neural plate** with no covering."}'),
  ('ANA-0147', 'Anatomy', 'General anatomy', 'Spondylolisthesis', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A 15-year-old fast bowler has low back pain worse on arching backwards. An oblique X-ray of the lumbar spine shows a ''collar'' on the neck of the ''Scottie dog''. A lateral view shows L5 slipped forward on S1. Which part of L5 is broken?', '["Vertebral body", "Spinous process", "Pars interarticularis", "Transverse process", "Lamina only, at the midline"]', 2, 2, 'The **pars interarticularis** is the narrow bridge of bone between the **superior and inferior articular processes**. Repeated **hyperextension** (fast bowlers, gymnasts) can cause a stress fracture: **spondylolysis**. If both sides break, the vertebral body, pedicles and superior articular processes slip **forward**, leaving the lamina and inferior processes behind: **spondylolisthesis**.

## The ''Scottie dog'' on an oblique X-ray
| Part of the dog | Part of the vertebra |
|---|---|
| Nose | Transverse process |
| Eye | Pedicle |
| Ear | Superior articular process |
| Front leg | Inferior articular process |
| **Neck** | **Pars interarticularis** (a ''collar'' = fracture) |

## What happens
```flow
Repeated arching of the back
Stress fracture of both pars interarticularis (usually L5)
Body of L5 slides forward on the sacrum
Back pain, tight hamstrings; a step may be felt in the spinous processes
Severe slip: compression of the L5 or sacral roots
```

> Collar on the Scottie dog''s neck: pars fracture; slip forward = spondylolisthesis.', '{"0": "A vertebral body fracture follows **compression** (osteoporosis, falls), causing wedging, not a forward slip.\n\n**Would be correct if** an older woman had sudden back pain after a minor fall with a **wedged vertebra** on X-ray (osteoporotic collapse).", "1": "A spinous process fracture is usually from a **direct blow** or muscle pull, as in the clay-shoveller''s fracture.\n\n**Would be correct if** the question asked about the fracture of **C7''s spinous process** from heavy shovelling.", "3": "Transverse process fractures follow a **direct blow** or violent muscle pull (psoas). They do not cause a slip.\n\n**Would be correct if** the patient had a blow to the **flank** with a fracture lateral to the vertebral body.", "4": "A midline defect of the lamina is **spina bifida occulta**, a developmental gap, not a stress fracture.\n\n**Would be correct if** the X-ray showed a **gap between the two laminae** at S1 in the midline."}'),
  ('ANA-0148', 'Anatomy', 'General anatomy', 'Tuberculosis of the spine', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A young man from a rural area has had back pain, night sweats and weight loss for months. Examination shows a sharp angular hump in the lower thoracic spine and a swelling in the right groin. Which structure has the infection tracked along to reach the groin?', '["Femoral sheath, along the femoral artery", "Inguinal canal, along the spermatic cord", "Rectus sheath, down to the pubis", "Psoas major sheath, down to the lesser trochanter", "Obturator canal, into the medial thigh"]', 3, 3, '**Pott''s disease (spinal tuberculosis)** destroys the front of the **vertebral bodies and disc**, so the spine collapses forward into a sharp angle (**gibbus**). The pus (a **cold abscess**) can track down the **psoas sheath** and appear in the **groin**, below the inguinal ligament near the **lesser trochanter** (where psoas inserts).

## How Pott''s disease develops
```flow
TB spreads through the blood to the front of a vertebral body (thoracolumbar region most common)
Infection spreads under the anterior longitudinal ligament to the next vertebra and destroys the disc
Front of the bodies collapses: angular kyphosis (gibbus)
Cold abscess (no heat or redness) tracks along fascial planes
? Where it appears | Down the psoas sheath: groin swelling (psoas abscess) | Neck (cervical TB): behind the pharynx (retropharyngeal) | Cord compression: Pott''s paraplegia
```

## Psoas major
| Feature | Detail |
|---|---|
| Origin | Bodies, discs and transverse processes of T12 to L5 |
| Insertion | **Lesser trochanter** of the femur |
| Covering | Psoas fascia, from the spine to the thigh |
| Nerve | L1 to L3 |

> Spinal TB + groin swelling: pus down the psoas sheath.', '{"0": "The femoral sheath holds the femoral vessels and canal. It is not a route from the spine.\n\n**Would be correct if** the question asked where a **femoral hernia** passes (the femoral canal).", "1": "The inguinal canal carries the spermatic cord. It does not connect with the spine.\n\n**Would be correct if** the swelling were an **inguinal hernia** coming through the deep ring.", "2": "The rectus sheath lies in the front abdominal wall, away from the spine.\n\n**Would be correct if** the question asked about a **rectus sheath haematoma** after coughing.", "4": "The obturator canal carries the obturator nerve and vessels to the medial thigh, not pus from the spine.\n\n**Would be correct if** the question asked about a rare **obturator hernia** in a thin elderly woman."}'),
  ('ANA-0149', 'Anatomy', 'General anatomy', 'Whiplash injury', 'easy', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A woman''s stationary car is hit from behind. Her head is thrown backwards and then forwards. She has neck pain and stiffness. Which ligament is most likely strained in the first, backward movement?', '["Posterior longitudinal ligament", "Anterior longitudinal ligament", "Ligamentum flavum", "Supraspinous ligament", "Interspinous ligament"]', 1, 1, 'In a **rear-end collision**, the body is pushed forward and the head lags behind, so the neck is first forced into **hyperextension**. Hyperextension stretches the structures at the **front** of the spine, especially the **anterior longitudinal ligament**. The head then whips forward into flexion.

## Ligaments and the movements they resist
| Ligament | Position | Resists |
|---|---|---|
| **Anterior longitudinal** | **Front of vertebral bodies**, broad and strong | **Hyperextension** |
| Posterior longitudinal | Back of vertebral bodies, inside the canal | Flexion (and holds discs in) |
| Ligamentum flavum | Between laminae; elastic | Flexion; helps straighten back up |
| Supraspinous and interspinous | Between spinous processes | Flexion |

## The whiplash sequence
```flow
Car hit from behind
Body moves forward, head lags: hyperextension (front structures stretched: anterior longitudinal ligament, front neck muscles)
Head recoils forward: hyperflexion (back structures stretched)
Neck pain, stiffness, headache, sometimes dizziness
Head restraints at the right height prevent the hyperextension
```

> Hit from behind: first hyperextension, straining the anterior longitudinal ligament.', '{"0": "The posterior longitudinal ligament lies **behind** the bodies and is stretched by **flexion**, the second phase.\n\n**Would be correct if** the question asked which ligament is strained when the head **whips forward**, or which ligament makes disc prolapses go posterolateral.", "2": "The ligamentum flavum joins the laminae and resists **flexion**. Its thickening can narrow the canal (spinal stenosis).\n\n**Would be correct if** the question asked which yellow, elastic ligament **thickens** in lumbar spinal stenosis.", "3": "The supraspinous ligament runs over the tips of the spinous processes and resists **flexion**.\n\n**Would be correct if** the question asked which ligament is strained when the head is thrown **forward**.", "4": "The interspinous ligament joins adjacent spinous processes and resists **flexion**.\n\n**Would be correct if** the question asked which ligament the LP needle passes through **between** the spinous processes."}'),
  ('ANA-0150', 'Anatomy', 'General anatomy', 'Cauda equina syndrome', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A man with sudden severe low back pain from a large central disc prolapse at L4–L5 develops numbness around his anus and inner thighs, and cannot pass urine. Why are these features present, and how urgent is it?', '["Compression of the spinal cord at L4; elective surgery", "Compression of a single L5 root; physiotherapy", "Compression of the conus medullaris at T10; no treatment needed", "Compression of the femoral nerve; steroid injection", "Compression of the sacral roots (S2 to S5) in the cauda equina; emergency decompression within hours"]', 0, 4, 'Below **L1–L2** the vertebral canal holds the **cauda equina**: the bundle of lumbar and sacral nerve roots. A **large central disc prolapse** compresses many roots at once, including the **sacral roots (S2 to S5)** that supply the **bladder, bowel and saddle area**.

## Red flags of cauda equina syndrome
| Feature | Roots |
|---|---|
| **Saddle anaesthesia** (perineum, buttocks, inner thighs) | **S2 to S5** |
| **Urinary retention** (later overflow incontinence) | **S2 to S4** (parasympathetic to the detrusor) |
| Loss of anal tone, faecal incontinence | S2 to S4 (pudendal) |
| Leg weakness, often both sides | L4 to S1 |
| Erectile dysfunction | S2 to S4 |

## Management
```flow
Suspect: back pain + saddle numbness or bladder change
Urgent MRI of the lumbar spine
Emergency surgical decompression (ideally within 24 to 48 hours, sooner is better)
Delay → permanent bladder, bowel and sexual dysfunction
```

> Saddle numbness + retention = cauda equina compression: emergency.', '{"0": "The **spinal cord** ends at L1–L2 in adults, so an L4–L5 prolapse cannot compress the cord itself. This is also not elective.\n\n**Would be correct if** the question asked about compression **above L1** with upper motor neuron signs (spasticity, brisk reflexes).", "1": "A single L5 root gives pain and weakness in one leg (big toe extension) without bladder or saddle signs.\n\n**Would be correct if** the patient had only **one-sided sciatica** with a weak big toe and normal bladder.", "2": "The conus medullaris is at **L1–L2**, not T10, and its compression is also an emergency.\n\n**Would be correct if** the question asked where the **conus medullaris** ends (L1–L2).", "3": "The femoral nerve (L2 to L4) supplies the front of the thigh. It does not control the bladder or saddle area.\n\n**Would be correct if** the patient had weak **knee extension** and a lost knee jerk from a psoas problem."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0151', 'Anatomy', 'General anatomy', 'Types of nerve injury', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A man''s radial nerve is pressed against the humerus while he sleeps with his arm over a chair back. He wakes with wrist drop, but recovers fully within six weeks. Nerve conduction across the site is blocked, but the nerve below conducts normally. What type of nerve injury is this?', '["Axonotmesis", "Neurotmesis", "Neurapraxia", "Wallerian degeneration of the whole nerve", "Avulsion of the nerve root"]', 2, 2, '**Neurapraxia** is the mildest nerve injury: a **local block of conduction** (often from **demyelination** at the pressure point), with the **axons intact**. There is **no Wallerian degeneration**, so the nerve below still conducts, and recovery is **complete** in days to weeks.

## Seddon''s classification
| Type | What is damaged | Wallerian degeneration | Recovery |
|---|---|---|---|
| **Neurapraxia** | **Myelin only**; axon intact | **No** | **Full, in days to weeks** |
| Axonotmesis | **Axon** cut; sheaths (endoneurium) intact | Yes | Good; regrows about **1 mm per day** along the intact tube |
| Neurotmesis | **Whole nerve** cut (axon and sheaths) | Yes | Poor without **surgical repair** |

## How to tell them apart
```flow
? Nerve conduction below the injury after about 10 days | Normal: neurapraxia (no axon loss) | Absent: axonotmesis or neurotmesis (axon loss)
? If axon loss, does it recover by about 1 mm a day, with Tinel''s sign advancing? | Yes: axonotmesis | No: neurotmesis, explore and repair
```

## Common examples
- **Saturday night palsy** (radial nerve, as here): neurapraxia.
- Crush injury: axonotmesis.
- Clean cut by glass or knife: neurotmesis.

> Pressure palsy that recovers fully in weeks: neurapraxia.', '{"0": "In axonotmesis the **axons are cut**, so the nerve below stops conducting and recovery is slow (about 1 mm per day).\n\n**Would be correct if** recovery took **many months** and the nerve below did not conduct after 10 days, as after a **crush** injury.", "1": "In neurotmesis the whole nerve is divided. Recovery does not happen without **surgical repair**.\n\n**Would be correct if** the radial nerve had been **cut by broken glass**.", "3": "Wallerian degeneration happens **below** the site when the **axon** is cut (axonotmesis or neurotmesis). Here the nerve below conducts normally, so it has not degenerated.\n\n**Would be correct if** the question asked what happens to the **distal part of an axon** after it is cut.", "4": "Root avulsion tears roots from the spinal cord, as in severe brachial plexus injuries. It does not recover.\n\n**Would be correct if** a motorcyclist had a **flail arm** with Horner''s syndrome after a crash (avulsion of C8 and T1)."}'),
  ('ANA-0152', 'Anatomy', 'General anatomy', 'End arteries', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'An elderly man suddenly loses all vision in one eye, without pain. Fundoscopy shows a pale retina with a cherry-red spot at the macula. Why does blockage of this artery cause permanent blindness?', '["The central retinal artery has many anastomoses with the ciliary arteries", "The retina can survive for several days without blood", "The macula has no blood supply of its own", "The central retinal artery is an end artery with no effective anastomoses", "The central retinal artery is a branch of the external carotid"]', 3, 3, 'The **central retinal artery** (from the ophthalmic artery) is an **end artery**: it has **no effective anastomoses**. When it blocks, the inner retina dies within about **90 minutes**.

## The cherry-red spot
```flow
Central retinal artery blocked
Inner retina swells and turns pale (no blood)
The fovea (centre of the macula) has no inner retinal layers
The red choroid behind it still shows through
Pale retina with a cherry-red spot at the centre
```

## End arteries in the body
| Type | Examples |
|---|---|
| **True (anatomical) end arteries** | **Central retinal artery**, **labyrinthine artery**, central (lenticulostriate) branches of brain arteries |
| **Functional end arteries** (anastomoses too small to help in a sudden block) | **Coronary arteries**, renal, splenic, vasa recta of the gut |

## Why this matters
- Blockage of an end artery causes **infarction** of the area it supplies.
- Arteries with good anastomoses (e.g. around joints, the palmar arches) keep tissue alive when one branch blocks.

> Central retinal artery: no backup supply, so a block means a dead retina.', '{"0": "Small connections with the ciliary system exist only near the optic disc, and they are not enough to save the retina.\n\n**Would be correct if** the patient had a **cilioretinal artery** (in about 15% of people) supplying the macula, which can preserve central vision.", "1": "The retina is very sensitive to loss of blood. It is damaged within about **90 minutes**.\n\n**Would be correct if** the question asked about **skeletal muscle**, which tolerates a few hours of ischaemia.", "2": "The macula is supplied from the **choroid** at the fovea, and its outer layers survive, which is why it appears red, but the inner retina around it dies.\n\n**Would be correct if** the question asked why the fovea shows as a **red spot** against the pale retina.", "4": "The central retinal artery comes from the **ophthalmic artery**, a branch of the **internal** carotid.\n\n**Would be correct if** the question asked which artery supplies the **scalp in front of the ear** (superficial temporal, from the external carotid)."}'),
  ('ANA-0153', 'Anatomy', 'General anatomy', 'Compartment syndrome', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A young man has a fractured tibia set in a plaster cast. Hours later he has severe pain in the leg that is much worse when his toes are passively stretched, and the pain is not relieved by strong painkillers. His foot pulses are still present. What is happening, and why are the pulses not reassuring?', '["Compartment syndrome; pressure in the closed fascial compartment rises above capillary pressure before it stops arterial flow", "Deep vein thrombosis; arterial flow is never affected", "Fat embolism; the pulses only disappear in the lungs", "Nerve injury from the fracture; pulses are always normal in nerve injury", "Infection of the fracture; pulses rise with fever"]', 0, 0, 'The limb muscles lie in **closed compartments** of tough deep fascia. Swelling or bleeding raises the pressure inside. When it rises above **capillary pressure**, blood stops flowing through the muscle and nerves, even though the **larger arteries still carry a pulse**. Muscle dies within hours.

## How it develops
```flow
Fracture, crush or tight cast
Swelling and bleeding inside a closed fascial compartment
Pressure rises; veins collapse, so pressure rises further
Capillary flow stops: muscle and nerve ischaemia
Pulse is often still felt until very late (arterial pressure is higher)
```

## Signs (early to late)
| Sign | Notes |
|---|---|
| **Pain out of proportion**, not relieved by painkillers | **Earliest** |
| **Pain on passive stretch** of the muscles in the compartment | Very reliable |
| Tense, swollen compartment | |
| Pins and needles, numbness | Nerve ischaemia |
| Paralysis, pallor, **pulseless** | **Late**: damage may already be permanent |

## Treatment
- Split the cast and dressings down to the skin.
- **Fasciotomy** (open the compartments) if pressure stays high.

## Compartments of the leg
| Compartment | Main nerve |
|---|---|
| **Anterior** (commonest) | Deep peroneal (numb first web space) |
| Lateral | Superficial peroneal |
| Superficial posterior | (Sural branches) |
| Deep posterior | Tibial |

> Pain on passive stretch with pulses present: compartment syndrome. Do not wait for the pulse to go.', '{"1": "A DVT causes calf swelling and aching, often days later. It does not cause severe pain on passive stretch within hours.\n\n**Would be correct if** the patient developed a **warm, swollen calf** a week after surgery, with a positive ultrasound.", "2": "Fat embolism appears 1 to 3 days after a long bone fracture with **breathlessness, confusion and a petechial rash**.\n\n**Would be correct if** the patient became **breathless and confused** with a rash on the chest two days later.", "3": "Nerve injury from the fracture gives numbness and weakness from the start, but not severe pain on passive stretch.\n\n**Would be correct if** the patient had **foot drop** straight after a fracture of the neck of the fibula.", "4": "Infection takes days to develop and does not raise pulses in this way.\n\n**Would be correct if** the patient developed fever and pus at an **open fracture** site several days later."}'),
  ('ANA-0154', 'Anatomy', 'General anatomy', 'Hilton''s law', 'easy', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A child with an infected hip joint complains of pain in the knee. Which principle explains why the hip and knee share nerve supply?', '["Wolff''s law: bone remodels according to the loads on it", "Starling''s law: the heart pumps out what it receives", "Laplace''s law: wall tension rises with radius", "Bell-Magendie law: dorsal roots are sensory and ventral roots are motor", "Hilton''s law: a nerve that supplies a joint also supplies the muscles moving it and the skin over their insertions"]', 0, 4, '**Hilton''s law** says that the **nerve supplying a joint** also supplies the **muscles that move it** and the **skin over the insertions** of those muscles. Because the **obturator and femoral nerves** supply both the **hip and the knee**, hip pain can be felt in the **knee**.

## Nerves of the hip and knee
| Nerve | Hip | Knee |
|---|---|---|
| **Femoral** | Yes | Yes |
| **Obturator** | Yes | Yes (a branch reaches the knee) |
| Sciatic (nerve to quadratus femoris) | Yes | Yes (via tibial and common peroneal) |

## Clinical importance
```flow
Child limps and complains of knee pain
Examine the knee: normal
Examine the HIP: limited, painful movement
? Think of | Septic arthritis, transient synovitis (small child) | Perthes disease (4 to 8 years) | Slipped upper femoral epiphysis (overweight teenager)
```

> Always examine the hip in a child with knee pain: Hilton''s law.', '{"0": "Wolff''s law explains how **bone shape changes with load** (e.g. thicker bones in athletes), not shared nerve supply.\n\n**Would be correct if** the question asked why the **trabeculae** in the femoral neck line up along lines of stress.", "1": "Starling''s law of the heart relates **filling to output**. It has no link to joint nerve supply.\n\n**Would be correct if** the question asked why stroke volume rises when **venous return** increases.", "2": "Laplace''s law relates **wall tension, pressure and radius** (e.g. dilated hearts, aneurysms, alveoli).\n\n**Would be correct if** the question asked why a **dilated ventricle** needs more wall tension to make the same pressure.", "3": "The Bell-Magendie law describes the **sensory dorsal root and motor ventral root**. It does not explain shared joint supply.\n\n**Would be correct if** the question asked which spinal root carries **sensory** fibres into the cord."}'),
  ('ANA-0155', 'Anatomy', 'General anatomy', 'Types of cartilaginous joints', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'Which of the following is a secondary cartilaginous joint (symphysis), with hyaline cartilage covering the bones and fibrocartilage between them, found in the midline and allowing slight movement?', '["Joint between the epiphysis and diaphysis of a growing long bone", "Joint between the first rib and the manubrium", "Sutures of the skull", "Intervertebral disc joint between two vertebral bodies", "Atlanto-occipital joint"]', 3, 3, 'A **secondary cartilaginous joint (symphysis)** has **hyaline cartilage** on each bone surface and a pad of **fibrocartilage** between them. They are **permanent**, mostly in the **midline**, and allow **slight movement**.

## Types of joints
| Type | Joined by | Examples |
|---|---|---|
| Fibrous | Fibrous tissue | **Sutures**, tooth socket (gomphosis), distal tibiofibular (syndesmosis) |
| **Primary cartilaginous (synchondrosis)** | **Hyaline cartilage only**; usually temporary; **no** movement | **Epiphyseal growth plate**, **1st rib to manubrium**, spheno-occipital joint |
| **Secondary cartilaginous (symphysis)** | **Hyaline + fibrocartilage**; permanent; slight movement | **Intervertebral discs**, **pubic symphysis**, manubriosternal joint |
| Synovial | Joint cavity with synovial fluid | Hip, knee, shoulder, **atlanto-occipital**, atlantoaxial |

## Tip
```flow
? Does it have fibrocartilage and sit in the midline? | Yes: secondary cartilaginous (symphysis) | Only hyaline cartilage, often temporary: primary cartilaginous | Synovial cavity: synovial joint
```

> Symphysis = midline + fibrocartilage + slight movement: intervertebral discs and the pubic symphysis.', '{"0": "The growth plate is a **primary** cartilaginous joint (hyaline cartilage only) that **disappears** when growth stops.\n\n**Would be correct if** the question asked for a **temporary** joint that turns to bone in adulthood.", "1": "The first rib meets the manubrium by **hyaline cartilage** only, a **primary** cartilaginous joint with no movement.\n\n**Would be correct if** the question asked which **costal cartilage joint** does not move at all.", "2": "Sutures are **fibrous** joints between skull bones.\n\n**Would be correct if** the question asked for a **fibrous** joint that allows almost no movement in adults.", "4": "The atlanto-occipital joint is a **synovial** (condyloid) joint that allows nodding.\n\n**Would be correct if** the question asked which joint lets you **nod ''yes''**."}'),
  ('ANA-0156', 'Anatomy', 'General anatomy', 'Cleavage (Langer''s) lines of the skin', 'easy', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A surgeon plans an incision on the front of the neck for thyroid surgery. She makes it horizontally, in a skin crease, rather than vertically. Why does this give a neater scar?', '["Horizontal cuts avoid all cutaneous nerves", "Horizontal cuts pass through less subcutaneous fat", "The platysma muscle only runs horizontally", "Skin on the neck has no elastic fibres in the vertical direction", "The incision runs parallel to the cleavage lines, along the direction of collagen fibres in the dermis"]', 0, 4, '**Cleavage (Langer''s) lines** show the direction of the **collagen and elastic fibres** in the **dermis**. A cut **parallel** to them divides few fibres, so the wound edges lie together and heal with a **thin scar**. A cut **across** them divides many fibres, so the wound **gapes** and the scar is wider.

## Direction of cleavage lines
| Area | Lines run |
|---|---|
| Neck, trunk | Mostly **horizontal** (around the body) |
| Limbs | Mostly **along** the limb (lengthways) |
| Face | Follow the wrinkle lines (relaxed skin tension lines) |

## Why it matters
```flow
? Direction of the incision | Parallel to cleavage lines: few fibres cut, edges come together, thin scar | Across cleavage lines: many fibres cut, wound gapes, wide or keloid scar
```

Surgeons also use **skin creases** (Kocher''s collar incision for the thyroid) for the same reason.

> Cut along Langer''s lines for a neat scar.', '{"0": "Horizontal cuts may still cut cutaneous nerves (e.g. the transverse cervical nerve). The reason is collagen direction, not nerve avoidance.\n\n**Would be correct if** the question asked why some incisions follow **dermatomes** to avoid numbness, which is a separate consideration.", "1": "Fat thickness is the same whichever way the cut is made.\n\n**Would be correct if** the question asked why abdominal surgery in **obese** patients risks wound problems.", "2": "Platysma fibres run **vertically and obliquely** from the chest up to the mandible, not horizontally.\n\n**Would be correct if** the question asked which thin muscle lies in the **superficial fascia** of the neck and must be sutured to avoid a puckered scar.", "3": "The skin has elastic fibres in all directions. Cleavage lines show where most collagen fibres run.\n\n**Would be correct if** the question asked why the skin of the elderly **sags**, from loss of elastic fibres."}'),
  ('ANA-0157', 'Anatomy', 'General anatomy', 'Sesamoid bones', 'easy', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'Which of these is the largest sesamoid bone in the body, and what is the main job of sesamoid bones?', '["Patella; it increases the leverage of a tendon and protects it from wear", "Pisiform; it forms part of the carpal tunnel floor", "Patella; it is the main weight-bearing bone of the knee", "Fabella; it stabilises the ankle", "Hyoid bone; it joins the tongue muscles"]', 0, 0, 'A **sesamoid bone** develops **inside a tendon** where it passes over a joint or bony surface. The **patella**, inside the **quadriceps tendon**, is the largest.

## What sesamoid bones do
- **Increase the lever arm** of a tendon, so the muscle works more efficiently (the patella increases the power of knee extension).
- **Protect the tendon** from friction and wear.
- Change the direction of pull.

## Examples
| Sesamoid | Tendon |
|---|---|
| **Patella** | **Quadriceps femoris** |
| Pisiform | Flexor carpi ulnaris |
| Two at the 1st metatarsal head | Flexor hallucis brevis |
| Fabella (in some people) | Lateral head of gastrocnemius |

```flow
? Without the patella (patellectomy) | Quadriceps loses leverage | Knee extension weakens, especially the last part
```

> Patella: the largest sesamoid, a pulley for the quadriceps.', '{"1": "The pisiform is a sesamoid in flexor carpi ulnaris, but it is small and lies on the triquetrum, not in the carpal tunnel floor.\n\n**Would be correct if** the question asked which carpal bone is a **sesamoid in flexor carpi ulnaris** and marks the ulnar canal (Guyon''s).", "2": "The patella does not carry the body''s weight; the **femoral and tibial condyles** do.\n\n**Would be correct if** the question asked which bones form the **weight-bearing** part of the knee.", "3": "The fabella, when present, lies in the lateral head of gastrocnemius behind the **knee**, not the ankle, and it is small.\n\n**Would be correct if** the question asked about a small sesamoid seen behind the knee on a lateral X-ray.", "4": "The hyoid is not a sesamoid. It is a free-floating bone held by muscles and ligaments.\n\n**Would be correct if** the question asked which bone does **not articulate** with any other bone."}'),
  ('ANA-0158', 'Anatomy', 'General anatomy', 'Types of synovial joints', 'easy', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'When a person shakes the head to say ''no'', the main movement occurs at a joint where a peg of bone turns inside a ring formed by bone and ligament. What type of synovial joint is this?', '["Pivot joint (median atlantoaxial joint)", "Hinge joint (atlanto-occipital joint)", "Saddle joint (first carpometacarpal joint)", "Ball and socket joint (hip)", "Plane joint (intercarpal joints)"]', 0, 0, 'The **median atlantoaxial joint** is a **pivot joint**: the **dens** of the axis turns inside a ring formed by the **anterior arch of the atlas** and the **transverse ligament**. This allows **rotation** of the head (saying ''no'').

## Types of synovial joints
| Type | Movement | Examples |
|---|---|---|
| Plane | Gliding | Intercarpal, acromioclavicular |
| Hinge | Flexion and extension (one axis) | Elbow (humero-ulnar), interphalangeal |
| **Pivot** | **Rotation around one axis** | **Median atlantoaxial**, proximal radio-ulnar |
| Condyloid (ellipsoid) | Two axes | Wrist (radiocarpal), metacarpophalangeal, **atlanto-occipital** |
| **Saddle** | Two axes plus some rotation | **First carpometacarpal** (thumb) |
| Ball and socket | Many axes | Hip, shoulder |

```flow
? Head movement | ''Yes'' (nodding): atlanto-occipital joints (condyloid) | ''No'' (turning): atlantoaxial joints (pivot)
```

> ''No'' at the atlantoaxial pivot; ''yes'' at the atlanto-occipital joint.', '{"1": "The atlanto-occipital joint allows **nodding** (''yes''). It is condyloid (ellipsoid), not a simple hinge.\n\n**Would be correct if** the question asked which joint allows **nodding** the head.", "2": "The first carpometacarpal joint is a **saddle** joint that lets the thumb oppose the fingers.\n\n**Would be correct if** the question asked which joint allows **opposition of the thumb**.", "3": "Ball and socket joints move in all directions, like the hip and shoulder.\n\n**Would be correct if** the question asked which joint allows **circumduction** with a deep socket and strong stability.", "4": "Plane joints allow small gliding movements between flat surfaces.\n\n**Would be correct if** the question asked about the small **gliding** joints between carpal bones."}'),
  ('ANA-0159', 'Anatomy', 'General anatomy', 'Motor units', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'Why can the muscles that move the eye make very fine, precise movements, whereas the gastrocnemius makes powerful but coarse movements?', '["Eye muscles have small motor units (few muscle fibres per motor neuron); gastrocnemius has large ones", "Eye muscles have larger muscle fibres", "Eye muscles have no muscle spindles", "Gastrocnemius is supplied by more than one nerve", "Eye muscles are made of smooth muscle"]', 0, 0, 'A **motor unit** is **one motor neuron and all the muscle fibres it supplies**. Muscles needing **fine control** have **small motor units**: each neuron supplies only a few fibres, so force can be changed in tiny steps.

## Motor unit size
| Muscle | Fibres per motor neuron (approximate) | Control |
|---|---|---|
| **Extraocular muscles** | **About 10** | **Very fine** |
| Small hand muscles | About 100 | Fine |
| **Gastrocnemius** | **About 1,000 to 2,000** | **Powerful, coarse** |

## How force is graded
```flow
Weak contraction: small motor units recruited first (size principle)
Stronger contraction: larger motor units added
Firing rate of each unit also rises
```

## Clinical link
In **motor neuron disease** or after nerve injury, surviving neurons sprout to take over orphaned fibres, making **giant motor units** (seen on EMG).

> Fine control = small motor units.', '{"1": "Eye muscle fibres are actually **small**. Precision depends on motor unit size, not fibre size.\n\n**Would be correct if** the question asked why **trained weightlifters** become stronger (muscle fibres get bigger: hypertrophy).", "2": "Eye muscles **do** have muscle spindles, and their presence would help, not explain, fine control.\n\n**Would be correct if** the question asked which receptor senses **muscle stretch**.", "3": "Gastrocnemius is supplied by **one** nerve, the tibial nerve.\n\n**Would be correct if** the question asked about muscles with **dual nerve supply**, such as brachialis, pectineus or adductor magnus.", "4": "Extraocular muscles are **skeletal (striated)** muscles under voluntary control.\n\n**Would be correct if** the question asked about the **sphincter pupillae**, which is smooth muscle inside the eye."}'),
  ('ANA-0160', 'Anatomy', 'General anatomy', 'Blood supply of long bones and osteomyelitis', 'moderate', 'BRS Gross Anatomy Ch. 1 and 7 (back); Moore Clinically Oriented Anatomy; BD Chaurasia (general anatomy and back)', 'A 7-year-old boy has fever and severe pain near the lower end of his femur. Imaging shows acute haematogenous osteomyelitis. In which part of the growing bone does this infection usually begin, and why?', '["Diaphysis, where the nutrient artery enters", "Metaphysis, where looping capillaries slow the blood flow", "Epiphysis, because it has the richest blood supply", "Periosteum, because it has no blood vessels", "Articular cartilage, because it is avascular"]', 1, 1, 'In children, **acute haematogenous osteomyelitis** usually starts in the **metaphysis** of long bones near the **growth plate** (lower femur, upper tibia). Here the end arteries of the **nutrient artery** form **hairpin loops** into wide, **slow-flowing sinusoids**, where bacteria (usually *Staphylococcus aureus*) settle.

## Blood supply of a long bone
| Artery | Supplies |
|---|---|
| **Nutrient artery** | **Diaphysis (shaft) marrow** and inner cortex; ends in the metaphysis |
| Metaphyseal and epiphyseal arteries | Ends of the bone |
| Periosteal arteries | Outer third of the cortex |

The growth plate separates metaphyseal and epiphyseal circulations in children.

## How it spreads
```flow
Bacteria in the blood settle in slow metaphyseal sinusoids
Pus builds up under pressure
? Spread | Through the cortex: lifts the periosteum (subperiosteal abscess) | Dead bone: sequestrum; new bone around it: involucrum | Into the joint where the metaphysis is inside the capsule (hip, shoulder, elbow, ankle): septic arthritis
```

> Children''s osteomyelitis starts in the metaphysis, where blood flow slows in hairpin loops.', '{"0": "The nutrient artery enters the **shaft**, but blood flow there is fast, and infection seldom starts in the diaphysis.\n\n**Would be correct if** the question asked where the **nutrient foramen** is found, directed away from the growing end.", "2": "The epiphysis is separated from the metaphysis by the growth plate in children. It is not the usual starting site.\n\n**Would be correct if** the question asked about **infants under about 18 months**, in whom vessels cross the growth plate and infection may reach the epiphysis and joint.", "3": "The periosteum is very vascular and supplies the outer cortex. Pus lifts it, but infection does not start there.\n\n**Would be correct if** the question asked what forms the **involucrum** (new bone from the lifted periosteum).", "4": "Articular cartilage has no blood vessels, so blood-borne bacteria cannot settle there.\n\n**Would be correct if** the question asked which tissue gets its nutrients from **synovial fluid** by diffusion."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'General anatomy'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0141' AND 'ANA-0160';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 160) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 160);
