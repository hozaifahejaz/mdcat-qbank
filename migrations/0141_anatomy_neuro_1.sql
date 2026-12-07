-- PGET Paper I and FCPS Part 1: Anatomy, Neuroanatomy, 20 questions (ANA-0161 to ANA-0180).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0161', 'Anatomy', 'Neuroanatomy', 'Brown-Séquard syndrome', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A man is stabbed in the back, cutting the right half of his spinal cord at T10. Below the injury, what will he have?', '["Left leg weakness and loss of vibration sense; loss of pain and temperature in the right leg", "Right leg weakness and loss of vibration sense; loss of pain and temperature in the left leg", "Weakness and loss of all sensation in both legs", "Right leg weakness only, with normal sensation", "Loss of pain and temperature in both legs only, with normal power"]', 1, 1, 'A **hemisection** of the cord (**Brown-Séquard syndrome**) gives a mixed pattern because the tracts **cross at different levels**.

## Where each tract crosses
| Tract | Carries | Crosses | Loss after right hemisection |
|---|---|---|---|
| **Corticospinal** (lateral) | Voluntary movement | **Medulla** (pyramidal decussation) | **Right** (same side) weakness, upper motor neuron signs |
| **Dorsal columns** | Vibration, joint position, fine touch | **Medulla** (internal arcuate fibres) | **Right** (same side) |
| **Spinothalamic** | Pain and temperature | **Spinal cord**, within 1 to 2 segments of entry | **Left** (opposite side), starting 1 to 2 segments below the injury |

## At the level of the cut
- A narrow band of **all sensation lost** and lower motor neuron weakness on the **same side** (damaged dorsal horn and root entry).

```flow
Right half of the cord cut at T10
? Below the cut | Same side (right): weak, spastic, brisk reflexes, upgoing toe; lost vibration and position sense | Opposite side (left): lost pain and temperature
```

> Brown-Séquard: same-side weakness and vibration loss, opposite-side pain and temperature loss.', '{"0": "This is the pattern for a **left** hemisection.\n\n**Would be correct if** the **left** half of the cord had been cut.", "2": "Loss of all movement and sensation in both legs follows a **complete** transection of the cord.\n\n**Would be correct if** the whole cord were cut at T10, as in a severe fracture-dislocation.", "3": "Sensation is also lost, because the dorsal columns and spinothalamic tracts are cut too.\n\n**Would be correct if** only the **lateral corticospinal tract** on the right were damaged, an unusual pure motor lesion.", "4": "Loss of pain and temperature on both sides with normal power and dorsal columns fits a central cord lesion such as **syringomyelia**, usually in the neck.\n\n**Would be correct if** the patient had a **cape-like** loss of pain and temperature over both shoulders and arms."}'),
  ('ANA-0162', 'Anatomy', 'Neuroanatomy', 'Lateral medullary (Wallenberg) syndrome', 'hard', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A 65-year-old man has sudden vertigo, vomiting, hoarseness and difficulty swallowing. He has loss of pain and temperature on the left side of his face and the right side of his body, a left Horner''s syndrome and clumsiness of the left arm. Which artery is blocked?', '["Left anterior spinal artery", "Right posterior inferior cerebellar artery", "Left anterior inferior cerebellar artery", "Basilar artery", "Left posterior inferior cerebellar artery (or left vertebral artery)"]', 0, 4, 'This is the **lateral medullary (Wallenberg) syndrome**, from blockage of the **posterior inferior cerebellar artery (PICA)** or the **vertebral artery**. The key is **crossed** sensory loss: **face on the same side**, **body on the opposite side**.

## Structures in the lateral medulla and their signs
| Structure | Sign | Side |
|---|---|---|
| **Spinal trigeminal nucleus and tract** | Loss of pain and temperature in the **face** | **Same** |
| **Spinothalamic tract** | Loss of pain and temperature in the **body** | **Opposite** |
| **Nucleus ambiguus** (IX, X) | **Hoarseness, difficulty swallowing**, lost gag | Same |
| Vestibular nuclei | **Vertigo, vomiting, nystagmus** | |
| Inferior cerebellar peduncle | **Ataxia** of the limbs | Same |
| Descending sympathetic fibres | **Horner''s syndrome** | Same |

## Medial vs lateral medullary syndrome
```flow
? Which part of the medulla? | Medial (anterior spinal artery): opposite-side weakness and loss of vibration/position; tongue deviates to the same side (XII) | Lateral (PICA or vertebral): crossed pain loss, hoarseness, vertigo, same-side Horner''s and ataxia; NO weakness
```

> Crossed pain loss + hoarseness + vertigo + Horner''s = lateral medulla (PICA).', '{"0": "Anterior spinal artery blockage gives the **medial** medullary syndrome: opposite-side **weakness** and loss of vibration sense, with the tongue deviating to the side of the lesion. There is no hoarseness.\n\n**Would be correct if** the patient had **right-sided weakness** with the tongue pointing to the left.", "1": "A **right** PICA block gives **right** face and **left** body loss, right Horner''s and right ataxia.\n\n**Would be correct if** all the same-side signs were on the **right**.", "2": "AICA blockage affects the **lateral pons**: it causes facial paralysis and **deafness** (labyrinthine artery) on the same side, not hoarseness.\n\n**Would be correct if** the patient had sudden **deafness**, facial weakness and vertigo on one side.", "3": "Basilar blockage affects both sides of the pons, causing **quadriplegia**, coma or the ''locked-in'' syndrome.\n\n**Would be correct if** the patient could move only **the eyes up and down** but was awake (locked-in syndrome)."}'),
  ('ANA-0163', 'Anatomy', 'Neuroanatomy', 'Weber syndrome (midbrain)', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A woman has a stroke. Her right eye looks down and out with a drooping lid and a dilated pupil, and her left arm and leg are weak. Where is the lesion?', '["Left medial midbrain", "Right lateral medulla", "Right medial midbrain (basis pedunculi), from a branch of the posterior cerebral artery", "Right internal capsule", "Left medial pons"]', 2, 2, '**Weber syndrome** is a lesion of the **medial (ventral) midbrain**, affecting the **oculomotor nerve fibres** as they pass through and the **cerebral peduncle (corticospinal tract)** next to them. It is usually from a branch of the **posterior cerebral artery**.

## Signs and their cause
| Structure | Sign | Side |
|---|---|---|
| **Oculomotor nerve fibres** | Eye down and out, ptosis, dilated pupil | **Same as lesion** (right) |
| **Corticospinal tract** (crosses lower down, in the medulla) | Weakness of arm and leg | **Opposite** (left) |
| Corticobulbar fibres | Weakness of the lower face and tongue | Opposite |

## ''Crossed'' brainstem syndromes: a cranial nerve on one side, the body on the other
```flow
? Which cranial nerve is weak on the same side? | III: midbrain (Weber) | VI and VII: pons (medial or lateral pontine syndromes) | XII: medulla (medial medullary)
Weakness of the body is on the opposite side in all of them
```

> Same-side III palsy + opposite-side hemiplegia = Weber syndrome (midbrain).', '{"0": "A **left** midbrain lesion would give a **left** III palsy and **right** weakness.\n\n**Would be correct if** the eye signs were on the **left** and the weakness on the right.", "1": "The lateral medulla does not contain III. It gives crossed pain loss, hoarseness and vertigo.\n\n**Would be correct if** the patient had **hoarseness and crossed loss of pain** with no weakness.", "3": "An internal capsule stroke gives weakness of the opposite face, arm and leg, but **no III palsy**.\n\n**Would be correct if** the patient had pure **left-sided weakness** with normal eye movements.", "4": "A medial pons lesion affects **VI** (eye turned in) with opposite weakness.\n\n**Would be correct if** the patient could not turn the eye **outwards** on the side of the lesion, with weakness of the opposite side."}'),
  ('ANA-0164', 'Anatomy', 'Neuroanatomy', 'Internal capsule stroke', 'easy', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A man with poorly controlled high blood pressure suddenly develops weakness of the right side of his face, arm and leg, equally severe, with no loss of speech or vision. Which part of the brain is most likely affected, and which arteries supply it?', '["Left motor cortex; anterior cerebral artery", "Right internal capsule; lenticulostriate arteries", "Left motor cortex; middle cerebral artery, upper division", "Posterior limb of the left internal capsule; lenticulostriate branches of the middle cerebral artery", "Left cerebellum; superior cerebellar artery"]', 3, 3, 'The **posterior limb of the internal capsule** carries the **corticospinal and corticobulbar** fibres in a tightly packed bundle. A small stroke here weakens the **whole opposite side** (face, arm and leg) **equally**, without cortical signs such as aphasia or field loss. This is a **pure motor lacunar stroke**.

## Why the lenticulostriate arteries
| Feature | Detail |
|---|---|
| Origin | Small branches from the **middle cerebral artery** (stem) |
| Type | **End arteries**, thin-walled, at right angles to the parent |
| Damage from | **Long-standing high blood pressure** (lipohyalinosis, microaneurysms) |
| Result | **Lacunar infarcts** or **hypertensive haemorrhage** |

## Telling cortical from capsular strokes
```flow
? Is the weakness equal in face, arm and leg, with no aphasia, neglect or field loss? | Yes: internal capsule (lacunar) | No, face and arm worse than leg, with aphasia (left side): middle cerebral artery cortex | No, leg worse than arm: anterior cerebral artery cortex
```

> Equal face, arm and leg weakness without cortical signs: internal capsule lacune.', '{"0": "Anterior cerebral artery strokes weaken the **leg** more than the arm and face, because the leg area lies on the **medial** surface of the hemisphere.\n\n**Would be correct if** the patient had weakness and numbness mainly of the **opposite leg**.", "1": "A right capsule lesion would weaken the **left** side.\n\n**Would be correct if** the weakness were on the **left** side of the body.", "2": "A cortical MCA stroke weakens the face and arm **more than the leg** and, on the left, usually causes **aphasia**.\n\n**Would be correct if** the patient could not speak properly and the arm was weaker than the leg.", "4": "A cerebellar stroke causes **clumsiness and unsteadiness** on the **same** side, not weakness.\n\n**Would be correct if** the patient had sudden **ataxia** and vomiting with a wide-based gait."}'),
  ('ANA-0165', 'Anatomy', 'Neuroanatomy', 'Aphasias', 'easy', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'After a stroke, a right-handed man speaks fluently but uses wrong and invented words, and he cannot understand what is said to him. He seems unaware of his errors. Which area of the brain is damaged?', '["Broca''s area, in the inferior frontal gyrus of the left hemisphere", "Arcuate fasciculus", "Primary motor cortex for the face", "Wernicke''s area, in the posterior superior temporal gyrus of the left hemisphere", "Right superior temporal gyrus"]', 3, 3, '**Wernicke''s area** (posterior part of the **superior temporal gyrus**, Brodmann area 22) of the **dominant (usually left)** hemisphere is needed to **understand language**. Damage causes **fluent but meaningless speech** with **poor comprehension**: a **receptive (Wernicke''s) aphasia**.

## Types of aphasia
| Type | Lesion | Speech | Comprehension | Repetition |
|---|---|---|---|---|
| **Wernicke''s (receptive)** | **Posterior superior temporal gyrus** | **Fluent, nonsense words** | **Poor** | Poor |
| Broca''s (expressive) | Inferior frontal gyrus (areas 44, 45) | **Non-fluent**, effortful, telegraphic | Good | Poor |
| Conduction | **Arcuate fasciculus** | Fluent | Good | **Poor** (main problem) |
| Global | Large MCA stroke (both areas) | Non-fluent | Poor | Poor |

## Arterial supply
```flow
Left middle cerebral artery
? Division blocked | Upper (superior) division: Broca''s area, motor cortex of face and arm | Lower (inferior) division: Wernicke''s area, often with a field defect
```

> Wernicke''s: words flow but make no sense, and the patient cannot understand. Broca''s: understands but cannot get the words out.', '{"0": "Broca''s aphasia gives **slow, effortful** speech with good understanding. Patients are aware and frustrated.\n\n**Would be correct if** the man **understood** well but spoke in short, broken phrases.", "1": "Damage to the arcuate fasciculus causes **conduction aphasia**: fluent speech, good understanding, but **cannot repeat** phrases.\n\n**Would be correct if** the patient understood well and spoke fluently but **could not repeat** a sentence.", "2": "Damage to the face area of the motor cortex causes **dysarthria** (slurred speech from weak muscles), not aphasia.\n\n**Would be correct if** speech was **slurred** but the words and grammar were correct.", "4": "The right temporal lobe in a right-handed person is usually **non-dominant** for language. Damage may affect the **tone** of speech (prosody).\n\n**Would be correct if** the patient spoke in a **flat tone** and could not tell emotion in others'' voices."}'),
  ('ANA-0166', 'Anatomy', 'Neuroanatomy', 'Visual pathway: optic chiasm', 'easy', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A 35-year-old woman has stopped having periods and leaks milk from her breasts. She keeps bumping into door frames on both sides. Visual field testing shows loss of the outer (temporal) half of the field in both eyes. Where is the lesion?', '["Left optic nerve", "Right optic tract", "Left occipital cortex", "Right Meyer''s loop in the temporal lobe", "Optic chiasm, pressed from below by a pituitary tumour"]', 0, 4, 'At the **optic chiasm**, fibres from the **nasal half of each retina** cross. The nasal retina sees the **temporal (outer)** visual field. A **pituitary tumour** pushing up from below compresses these crossing fibres, causing **bitemporal hemianopia**.

## The visual pathway and its lesions
| Lesion site | Field defect |
|---|---|
| Optic nerve | **Blind in that eye** |
| **Optic chiasm** (centre) | **Bitemporal hemianopia** |
| Optic tract | Opposite **homonymous hemianopia** |
| **Meyer''s loop** (temporal lobe) | Opposite **upper** quadrant (''pie in the sky'') |
| Parietal radiation (Baum''s loop) | Opposite **lower** quadrant |
| Occipital cortex (PCA stroke) | Opposite homonymous hemianopia **with macular sparing** |

## Pituitary tumour signs
```flow
Prolactin-secreting adenoma (prolactinoma)
? Effects | Hormone: high prolactin → no periods, milk production (galactorrhoea), low libido | Mass: presses the chiasm from below → bitemporal field loss, starting in the upper quadrants
```

> Bitemporal hemianopia = optic chiasm = think pituitary.', '{"0": "An optic nerve lesion causes loss of vision in **one eye** only.\n\n**Would be correct if** the patient had loss of all vision in the **left eye** with a relative afferent pupillary defect.", "1": "An optic tract lesion causes **homonymous** hemianopia: the same half of the field (e.g. left) lost in both eyes.\n\n**Would be correct if** the patient lost the **left half** of the field in **both** eyes.", "2": "An occipital lesion also gives homonymous hemianopia, often with **macular sparing**.\n\n**Would be correct if** the patient lost the **right half** of vision in both eyes but kept central vision, after a posterior cerebral artery stroke.", "3": "Meyer''s loop lesions cause an **upper quadrant** loss on the opposite side in both eyes.\n\n**Would be correct if** the patient lost the **upper left quadrant** in both eyes after a right temporal lobe lesion."}'),
  ('ANA-0167', 'Anatomy', 'Neuroanatomy', 'Visual pathway: Meyer''s loop', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'After surgery to remove part of the right temporal lobe for epilepsy, a man notices he cannot see objects in the upper left part of his vision with either eye. Which fibres were cut?', '["Upper fibres of the right optic radiation in the parietal lobe", "Right optic tract", "Crossing fibres at the optic chiasm", "Meyer''s loop of the right optic radiation (fibres from the lower retina)", "Left lateral geniculate body"]', 3, 3, 'Fibres of the **optic radiation** carrying information from the **lower retina** (which sees the **upper** visual field) loop forwards into the **temporal lobe** around the lateral ventricle: **Meyer''s loop**. Damage here causes loss of the **opposite upper quadrant** in both eyes: a **''pie in the sky''** defect.

## The optic radiation
| Part | Route | Retina | Field lost if damaged |
|---|---|---|---|
| **Meyer''s loop** | **Temporal lobe** | **Lower** retina | **Opposite upper quadrant** (''pie in the sky'') |
| Baum''s loop (dorsal part) | **Parietal lobe** | Upper retina | Opposite lower quadrant (''pie on the floor'') |

## Why upper field = lower retina
```flow
Light from the upper part of the scene
Passes through the lens, which turns the image upside down
Lands on the LOWER retina
Lower retinal fibres travel in Meyer''s loop (temporal lobe)
Cut Meyer''s loop: upper field lost on the opposite side
```

> Temporal lobe = upper quadrant (pie in the sky); parietal = lower quadrant.', '{"0": "Parietal radiation fibres carry the **upper** retina, so damage causes loss of the opposite **lower** quadrant.\n\n**Would be correct if** the patient lost the **lower left** quadrant after a right parietal lesion.", "1": "A right optic tract lesion causes loss of the whole **left half** of the field in both eyes, not just a quadrant.\n\n**Would be correct if** the patient lost the **entire left half** of vision in both eyes.", "2": "Chiasm lesions cause **bitemporal** loss in both eyes, not a one-sided quadrant.\n\n**Would be correct if** a pituitary tumour caused loss of the **outer halves** of both fields.", "4": "A left LGB lesion would affect the **right** visual field.\n\n**Would be correct if** the defect were in the **right** half of the field."}'),
  ('ANA-0168', 'Anatomy', 'Neuroanatomy', 'Internuclear ophthalmoplegia', 'hard', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A 28-year-old woman with multiple sclerosis looks to the right. Her right eye moves outwards with jerky nystagmus, but her left eye does not move inwards. When she looks at a near object, both eyes converge normally. Which structure is damaged?', '["Right medial longitudinal fasciculus", "Left oculomotor nerve", "Right abducens nucleus", "Left medial longitudinal fasciculus", "Right paramedian pontine reticular formation"]', 3, 3, 'Looking to one side needs the **abducens nucleus** on that side to move its own eye **out** and, through the **medial longitudinal fasciculus (MLF)**, to tell the **opposite oculomotor nucleus** to move the other eye **in**. A lesion of the MLF breaks this link: **internuclear ophthalmoplegia (INO)**.

## Horizontal gaze to the right
```flow
Right paramedian pontine reticular formation (PPRF, gaze centre)
Right abducens nucleus
? Two outputs | Right abducens nerve → right lateral rectus: right eye moves OUT | Interneurons cross and run up the LEFT MLF → left oculomotor nucleus → left medial rectus: left eye moves IN
```

## INO: features
| Feature | Explanation |
|---|---|
| Eye on the side of the MLF lesion fails to move in | Message from the opposite abducens nucleus does not arrive |
| Other eye moves out with nystagmus | |
| **Convergence is normal** | Convergence does not use the MLF, so **medial rectus and III are intact** |

- Young adult, often **both sides**: **multiple sclerosis**.
- Older adult, one side: **stroke**.

> The eye that fails to move in names the side of the MLF lesion; normal convergence proves III is fine.', '{"0": "A right MLF lesion would stop the **right** eye moving in when looking **left**.\n\n**Would be correct if** the **right** eye failed to move in on looking to the left.", "1": "A left III palsy would also stop convergence and would cause ptosis and a dilated pupil.\n\n**Would be correct if** the left eye could not move in **even on convergence**, with a drooping lid.", "2": "A right abducens nucleus lesion causes **gaze palsy**: neither eye can look to the right.\n\n**Would be correct if** **both** eyes failed to look to the right.", "4": "A right PPRF lesion also causes **gaze palsy to the right**: neither eye can look right.\n\n**Would be correct if** the patient could not move **either** eye to the right, with vertical movements normal."}'),
  ('ANA-0169', 'Anatomy', 'Neuroanatomy', 'Occipital lobe and macular sparing', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'An elderly man has a stroke and loses the left half of the visual field in both eyes, but his central vision is preserved. Which artery is most likely blocked?', '["Left posterior cerebral artery", "Right middle cerebral artery", "Right posterior cerebral artery", "Right anterior cerebral artery", "Right ophthalmic artery"]', 2, 2, 'The **visual cortex** lies around the **calcarine sulcus** of the **occipital lobe** and is supplied mainly by the **posterior cerebral artery (PCA)**. A right PCA stroke causes **left homonymous hemianopia**. Central vision is often kept (**macular sparing**) because the large macular area at the **occipital pole** also gets blood from the **middle cerebral artery**.

## Why the macula is spared
```flow
Macula represented at the occipital pole (large area)
Occipital pole supplied by both the PCA and branches of the MCA
PCA blocked: the rest of the visual cortex dies
MCA branches keep the macular area alive
Half-field lost, but central vision kept
```

## Arteries of the cerebral hemisphere
| Artery | Supplies | Stroke signs |
|---|---|---|
| Anterior cerebral | Medial frontal and parietal lobes | Opposite **leg** weakness |
| Middle cerebral | Lateral surface, Broca and Wernicke (left) | Opposite face and arm weakness, aphasia |
| **Posterior cerebral** | **Occipital lobe**, lower temporal lobe, thalamus | **Opposite homonymous hemianopia with macular sparing** |

> Half-field loss with central vision kept: posterior cerebral artery.', '{"0": "A left PCA stroke would cause loss of the **right** half of the field.\n\n**Would be correct if** the patient lost the **right** half of vision in both eyes.", "1": "Right MCA strokes cause left-sided weakness and neglect. If they affect the optic radiation, macular sparing is unusual.\n\n**Would be correct if** the patient also had **left face and arm weakness** and ignored the left side.", "3": "The anterior cerebral artery does not supply the visual pathway.\n\n**Would be correct if** the patient had weakness of the **left leg**.", "4": "Blockage of the ophthalmic artery affects **one eye** only.\n\n**Would be correct if** the patient lost vision in the **right eye only**."}'),
  ('ANA-0170', 'Anatomy', 'Neuroanatomy', 'Cerebellar lesions', 'easy', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A man has a tumour in the right cerebellar hemisphere. Which signs would you expect, and on which side?', '["Weakness of the left arm with brisk reflexes", "Intention tremor, past-pointing and clumsy rapid alternating movements of the right arm", "Intention tremor of the left arm", "Resting tremor of the right hand", "Loss of vibration sense in the right leg"]', 1, 1, 'Each **cerebellar hemisphere** controls the **same side** of the body. Its output crosses twice (cerebellum to the opposite thalamus and cortex, then the corticospinal tract crosses back), so signs are **ipsilateral**.

## Signs of a cerebellar hemisphere lesion (DANISH)
| Letter | Sign |
|---|---|
| D | **Dysdiadochokinesia**: clumsy rapid alternating movements |
| A | **Ataxia**: unsteady, wide-based gait; falls towards the lesion |
| N | **Nystagmus** |
| I | **Intention tremor** (worse near the target), past-pointing |
| S | **Slurred** (scanning) speech |
| H | **Hypotonia** |

## Why the signs are on the same side
```flow
Right cerebellar hemisphere
Crosses to the left thalamus and left motor cortex
Left corticospinal tract crosses back in the medulla
Controls the RIGHT side of the body
```

## Midline vs hemisphere
| Lesion | Main problem |
|---|---|
| Vermis (midline) | **Truncal ataxia**: unsteady sitting and walking (e.g. alcohol) |
| Hemisphere | **Limb ataxia** on the same side |

> Cerebellum works on its own side: right lesion, right-sided clumsiness.', '{"0": "Weakness with brisk reflexes is an **upper motor neuron** sign, from a lesion of the corticospinal pathway, not the cerebellum.\n\n**Would be correct if** the lesion were in the **right motor cortex or internal capsule**.", "2": "Cerebellar signs are on the **same** side, so a right lesion affects the **right** arm.\n\n**Would be correct if** the tumour were in the **left** cerebellar hemisphere.", "3": "A **resting** tremor (pill-rolling, better on movement) is from the **basal ganglia** (Parkinson''s disease), not the cerebellum.\n\n**Would be correct if** the patient had a slow, shuffling gait and stiffness from loss of substantia nigra neurons.", "4": "Loss of vibration sense comes from the **dorsal columns** or peripheral nerves.\n\n**Would be correct if** the patient had **sensory ataxia** with a positive Romberg test (worse with eyes shut)."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0171', 'Anatomy', 'Neuroanatomy', 'Parkinson''s disease and the substantia nigra', 'easy', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A 68-year-old man has a slow, shuffling walk, a pill-rolling tremor of the right hand at rest, stiffness of his limbs and a mask-like face. Loss of which neurons explains these signs?', '["Dopamine-producing neurons of the substantia nigra pars compacta", "GABA neurons of the caudate nucleus", "Neurons of the subthalamic nucleus", "Purkinje cells of the cerebellum", "Upper motor neurons of the motor cortex"]', 0, 0, '**Parkinson''s disease** is caused by loss of the **dopamine neurons of the substantia nigra pars compacta**, which project to the **striatum** (caudate and putamen). Less dopamine tips the basal ganglia towards **less movement**.

## Basal ganglia: direct and indirect pathways
```flow
Substantia nigra pars compacta releases dopamine onto the striatum
? Dopamine effect | On D1 (direct pathway): excites, increasing movement | On D2 (indirect pathway): inhibits, also increasing movement
Loss of dopamine: both pathways shift towards LESS movement
Result: bradykinesia, rigidity, resting tremor
```

## Features of Parkinson''s disease (TRAP)
| Sign | Description |
|---|---|
| **T**remor | **Resting**, pill-rolling, 4 to 6 per second; better on movement |
| **R**igidity | Lead-pipe; **cogwheel** when combined with tremor |
| **A**kinesia / bradykinesia | Slow to start and do movements; small handwriting; mask face |
| **P**ostural instability | Stooped, shuffling, festinating gait |

Pathology: **Lewy bodies** (alpha-synuclein) in the surviving nigral neurons; the substantia nigra looks **pale**.

> Loss of black (nigra) dopamine neurons: tremor at rest, rigidity, slowness.', '{"1": "Loss of striatal neurons (caudate) is the hallmark of **Huntington''s disease**, which causes **too much** movement (chorea).\n\n**Would be correct if** the patient had **jerky, dance-like movements** and dementia with a family history.", "2": "Damage to the subthalamic nucleus causes **hemiballismus**: wild flinging movements of the opposite limbs.\n\n**Would be correct if** the patient suddenly developed **violent flinging** of one arm after a small stroke.", "3": "Purkinje cell loss causes **cerebellar** signs: **intention** tremor, ataxia and nystagmus.\n\n**Would be correct if** the tremor got **worse on reaching** for an object, as in chronic alcohol damage.", "4": "Upper motor neuron loss causes **weakness, spasticity and brisk reflexes**, not resting tremor.\n\n**Would be correct if** the patient had weakness with an upgoing plantar response."}'),
  ('ANA-0172', 'Anatomy', 'Neuroanatomy', 'Huntington''s disease', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A 40-year-old man has jerky, dance-like involuntary movements, irritability and worsening memory. His father had the same illness. A brain scan shows enlarged lateral ventricles with flattening of their lateral walls. Which structure has wasted?', '["Caudate nucleus", "Substantia nigra", "Subthalamic nucleus", "Mammillary bodies", "Hippocampus"]', 0, 0, '**Huntington''s disease** is an **autosomal dominant** disorder (CAG repeat expansion in the huntingtin gene on chromosome 4). Neurons of the **striatum**, especially the **caudate nucleus**, die first. The caudate forms the **lateral wall of the lateral ventricle**, so its wasting **enlarges the ventricles** (box-shaped frontal horns).

## Why there is too much movement
```flow
Loss of striatal neurons of the INDIRECT pathway (GABA and enkephalin)
Less brake on the globus pallidus externa
Subthalamic nucleus less active
Thalamus released from inhibition
Excess movement: chorea
```

## Features
| Feature | Detail |
|---|---|
| Inheritance | **Autosomal dominant**, **anticipation** (earlier onset in later generations, especially from the father) |
| Movement | **Chorea**, later rigidity |
| Mind | Depression, irritability, **dementia**, psychosis |
| Imaging | **Atrophy of the caudate**, enlarged lateral ventricles |

> Chorea + dementia + family history + shrunken caudate = Huntington''s.', '{"1": "Substantia nigra loss causes **Parkinson''s disease**: slow movement, rigidity and resting tremor.\n\n**Would be correct if** the patient had a **resting tremor and shuffling gait** rather than chorea.", "2": "Subthalamic damage causes **hemiballismus**, usually one-sided, after a small stroke, and does not run in families.\n\n**Would be correct if** violent **one-sided** flinging movements began suddenly in an older person with diabetes or hypertension.", "3": "The mammillary bodies are damaged in **Wernicke-Korsakoff syndrome** (thiamine deficiency), causing memory loss and confabulation.\n\n**Would be correct if** an alcoholic patient had **memory loss with made-up stories** (confabulation).", "4": "Hippocampal atrophy is typical of **Alzheimer''s disease**, with memory loss but no chorea.\n\n**Would be correct if** an older patient had gradual **memory loss** without movement problems."}'),
  ('ANA-0173', 'Anatomy', 'Neuroanatomy', 'Hemiballismus', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A 70-year-old diabetic woman suddenly develops wild, flinging movements of her left arm and leg. Where is the small stroke most likely to be?', '["Left subthalamic nucleus", "Right putamen", "Right cerebellar hemisphere", "Right motor cortex", "Right subthalamic nucleus"]', 0, 4, '**Hemiballismus** is violent, flinging movement of the limbs on one side. It is caused by a lesion of the **subthalamic nucleus** on the **opposite** side, usually a small stroke.

## How the subthalamic nucleus controls movement
```flow
Subthalamic nucleus (excitatory, glutamate)
Drives the globus pallidus interna (inhibitory to the thalamus)
Thalamus is held back from exciting the motor cortex
Lesion of the subthalamic nucleus: globus pallidus less active
Thalamus released: wild, uncontrolled movements of the opposite side
```

## Movement disorders and their sites
| Disorder | Lesion |
|---|---|
| **Hemiballismus** | **Opposite subthalamic nucleus** |
| Parkinson''s disease | Substantia nigra pars compacta |
| Huntington''s chorea | Caudate (striatum) |
| Wilson''s disease (wing-beating tremor) | Putamen and lenticular nucleus (copper) |
| Intention tremor | Same-side cerebellum |

> Hemiballismus: the subthalamic nucleus on the opposite side.', '{"0": "A left subthalamic lesion would cause flinging of the **right** limbs.\n\n**Would be correct if** the **right** arm and leg were affected.", "1": "Putamen lesions cause other movement problems (e.g. dystonia, Wilson''s disease) and, if large, weakness from the nearby internal capsule.\n\n**Would be correct if** the question asked about **copper deposition** in the lenticular nucleus in Wilson''s disease.", "2": "A cerebellar lesion causes clumsiness on the **same** side, not flinging.\n\n**Would be correct if** the patient had **intention tremor** and ataxia of the right arm.", "3": "A motor cortex lesion causes **weakness** of the opposite side, not extra movement.\n\n**Would be correct if** the patient had sudden **weakness** of the left arm and face."}'),
  ('ANA-0174', 'Anatomy', 'Neuroanatomy', 'Wernicke-Korsakoff syndrome', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A malnourished man with long-term alcohol use is confused, unsteady and has nystagmus. After treatment he cannot form new memories and makes up stories to fill gaps. Which structures are typically damaged?', '["Mammillary bodies and medial dorsal nucleus of the thalamus", "Hippocampus and amygdala only", "Caudate nucleus and putamen", "Cerebellar hemispheres only", "Broca''s area"]', 0, 0, '**Thiamine (vitamin B1) deficiency**, common in alcoholism, damages the **mammillary bodies**, the **medial dorsal nucleus of the thalamus** and areas around the third ventricle and aqueduct.

## Two stages
| Stage | Features | Reversible? |
|---|---|---|
| **Wernicke''s encephalopathy** | **Confusion, ataxia, ophthalmoplegia/nystagmus** | Yes, with urgent thiamine |
| **Korsakoff''s syndrome** | **Anterograde amnesia**, some retrograde loss, **confabulation** | Often permanent |

## The memory circuit (Papez circuit)
```flow
Hippocampus
Fornix
Mammillary bodies  ← damaged in thiamine deficiency
Mammillothalamic tract
Anterior nucleus of the thalamus
Cingulate gyrus
Back to the hippocampus
```

## Treatment tip
Give **thiamine before glucose** in a malnourished or alcoholic patient, because glucose can use up the last thiamine and trigger Wernicke''s.

> Alcohol + confusion, ataxia, eye signs → then amnesia with confabulation: mammillary bodies (thiamine).', '{"1": "The hippocampus is central to memory and is damaged in **Alzheimer''s disease** and herpes encephalitis, but it is not the typical site in thiamine deficiency. The amygdala is linked to fear and emotion.\n\n**Would be correct if** the question asked which structure is damaged in **herpes simplex encephalitis** (medial temporal lobes).", "2": "Damage to the caudate and putamen causes **movement disorders**, such as chorea.\n\n**Would be correct if** the patient had **chorea** and dementia (Huntington''s disease).", "3": "Alcohol damages the **cerebellar vermis**, causing truncal ataxia, but this does not explain amnesia and confabulation.\n\n**Would be correct if** the question asked about the **wide-based unsteady gait** of chronic alcohol use alone.", "4": "Damage to Broca''s area causes **expressive aphasia**, not memory loss.\n\n**Would be correct if** the patient understood speech but spoke in **broken, effortful phrases**."}'),
  ('ANA-0175', 'Anatomy', 'Neuroanatomy', 'CSF flow and hydrocephalus', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A baby''s head is growing too fast. A scan shows the lateral and third ventricles are greatly enlarged, but the fourth ventricle is normal in size. Where is the blockage to CSF flow?', '["Interventricular foramina (of Monro)", "Foramina of Luschka and Magendie", "Arachnoid granulations", "Central canal of the spinal cord", "Cerebral aqueduct (of Sylvius)"]', 0, 4, '**CSF** is made mainly by the **choroid plexus** of the ventricles and flows through narrow channels. A blockage causes the ventricles **above** it to swell: **non-communicating (obstructive) hydrocephalus**. If the lateral and third ventricles are large but the **fourth is normal**, the block is **between the third and fourth ventricles**: the **cerebral aqueduct**.

## Path of CSF
```flow
Choroid plexus of the lateral ventricles
Interventricular foramina (of Monro)
Third ventricle
Cerebral aqueduct (of Sylvius): narrowest point
Fourth ventricle
Median foramen (Magendie) and lateral foramina (Luschka)
Subarachnoid space
Arachnoid granulations → dural venous sinuses (superior sagittal)
```

## Finding the block from the scan
| Ventricles enlarged | Block at |
|---|---|
| One lateral ventricle | That interventricular foramen |
| Both lateral + third | **Cerebral aqueduct** (aqueductal stenosis) |
| All four | Fourth ventricle outlets, or **communicating** (arachnoid granulations, e.g. after meningitis or haemorrhage) |

> Big lateral and third, normal fourth: aqueduct blocked.', '{"0": "A block at the interventricular foramina would enlarge only the **lateral** ventricles, not the third.\n\n**Would be correct if** only the **lateral ventricles** were enlarged (e.g. a colloid cyst of the third ventricle blocking the foramina).", "1": "Blocking the outlets of the fourth ventricle enlarges **all four** ventricles.\n\n**Would be correct if** the **fourth ventricle** were also enlarged, as in Dandy-Walker malformation.", "2": "Failure of absorption at the arachnoid granulations enlarges **all** the ventricles (communicating hydrocephalus).\n\n**Would be correct if** all four ventricles were large after **meningitis** or subarachnoid haemorrhage.", "3": "The central canal is tiny and carries little CSF. Its blockage does not cause hydrocephalus.\n\n**Would be correct if** the question asked about a fluid cavity in the cord: **syringomyelia**."}'),
  ('ANA-0176', 'Anatomy', 'Neuroanatomy', 'Syringomyelia', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A 30-year-old man has painless burns on his hands and has lost pain and temperature sensation over both shoulders and arms in a cape-like area, while touch and vibration are normal. His small hand muscles are wasting. Where is the lesion?', '["Both dorsal columns in the cervical cord", "Both lateral corticospinal tracts", "A cavity in the centre of the cervical spinal cord, damaging the crossing spinothalamic fibres in the anterior white commissure", "The posterior roots of C5 to T1 only", "The anterior spinal artery territory at T4"]', 2, 2, '**Syringomyelia** is a fluid-filled cavity (**syrinx**) in the **centre of the spinal cord**, usually in the **cervical** region and often with a **Chiari I malformation**. It first damages the **spinothalamic fibres crossing in the anterior white commissure**, so pain and temperature are lost on **both sides** at those segments, while the **dorsal columns are spared** (dissociated sensory loss).

## How the signs build up
```flow
Syrinx starts in the centre of the cervical cord
Cuts crossing pain and temperature fibres (anterior white commissure): cape-like loss over shoulders and arms on both sides
Widens into the anterior horns: wasting and weakness of hand muscles (lower motor neuron)
Widens into the lateral columns: spastic legs (upper motor neuron)
May reach the sympathetic centres: Horner''s syndrome
```

## Dissociated sensory loss
| Lost | Kept |
|---|---|
| **Pain, temperature** (spinothalamic, crosses in the cord) | **Touch, vibration, position** (dorsal columns, cross in the medulla) |

> Cape-like loss of pain and temperature with normal touch: syringomyelia.', '{"0": "Dorsal column damage removes **vibration and position sense** and causes sensory ataxia, while pain and temperature are kept.\n\n**Would be correct if** the patient had a **positive Romberg** test and lost vibration sense, as in B12 deficiency or tabes dorsalis.", "1": "Corticospinal damage causes **weakness and spasticity** below the lesion, not cape-like sensory loss.\n\n**Would be correct if** the patient had **spastic weakness** of both legs with brisk reflexes and no sensory loss.", "3": "Posterior root lesions remove **all** types of sensation in their dermatomes, not just pain and temperature.\n\n**Would be correct if** the patient had loss of **all** sensation in the arms with lost reflexes.", "4": "Anterior spinal artery infarction causes **paralysis** and loss of pain and temperature **below** the level, with dorsal columns spared.\n\n**Would be correct if** the patient suddenly became **paraplegic** with loss of pain sensation below T4 but intact vibration."}'),
  ('ANA-0177', 'Anatomy', 'Neuroanatomy', 'Subacute combined degeneration', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A 60-year-old woman with pernicious anaemia has pins and needles in her feet, cannot feel a tuning fork at her ankles, sways when she closes her eyes, has weak legs and upgoing plantar responses. Which parts of the spinal cord are affected?', '["Dorsal columns and lateral corticospinal tracts", "Spinothalamic tracts only", "Anterior horn cells only", "Dorsal roots only", "Central grey matter at the cervical level"]', 0, 0, '**Vitamin B12 deficiency** causes **subacute combined degeneration of the cord**: demyelination of the **dorsal columns** (sensory) and the **lateral corticospinal tracts** (motor). ''Combined'' means both sensory and motor tracts.

## Signs and their tracts
| Tract | Signs |
|---|---|
| **Dorsal columns** | Loss of **vibration and position sense**; **positive Romberg** (sways with eyes closed); sensory ataxia |
| **Lateral corticospinal tracts** | Leg weakness, **upgoing plantars** (Babinski), spasticity |
| Peripheral nerves (also affected) | Pins and needles; ankle jerks may be **absent** |

## Comparing cord syndromes
```flow
? Which tracts? | Dorsal columns only: tabes dorsalis (syphilis) | Dorsal columns + corticospinal: B12 deficiency (subacute combined degeneration) | Corticospinal + anterior horns (no sensory loss): motor neuron disease (ALS) | Crossing spinothalamic fibres: syringomyelia | Front two-thirds of cord: anterior spinal artery
```

> B12 deficiency: dorsal columns + corticospinal tracts (combined).', '{"1": "Spinothalamic damage removes **pain and temperature**, not vibration and position.\n\n**Would be correct if** the patient had **painless burns** with normal vibration sense.", "2": "Anterior horn cell loss causes **lower motor neuron** weakness with wasting and fasciculations, but no sensory loss and no Babinski sign.\n\n**Would be correct if** a child had wasting and fasciculations after **polio**, with normal sensation.", "3": "Dorsal root damage (as in **tabes dorsalis**) causes dorsal column loss and lightning pains, but no corticospinal signs.\n\n**Would be correct if** the patient had **sensory ataxia**, lightning pains and **Argyll Robertson pupils** (syphilis).", "4": "Central cervical grey matter damage is **syringomyelia**, with cape-like loss of pain and temperature.\n\n**Would be correct if** pain and temperature were lost over **both shoulders** with normal vibration."}'),
  ('ANA-0178', 'Anatomy', 'Neuroanatomy', 'Motor neuron disease', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A 55-year-old man has weakness and wasting of his hands with visible muscle twitching, but his legs are stiff with brisk reflexes and upgoing plantar responses. Sensation and bladder function are normal. Which neurons are being lost?', '["Only lower motor neurons", "Only upper motor neurons", "Both upper motor neurons (corticospinal) and lower motor neurons (anterior horn cells)", "Dorsal root ganglion cells", "Cerebellar Purkinje cells"]', 2, 2, '**Amyotrophic lateral sclerosis (ALS)**, the commonest **motor neuron disease**, destroys **both upper motor neurons** (cortex and corticospinal tracts) and **lower motor neurons** (anterior horn cells and motor cranial nerve nuclei). **Sensation, eye movements and bladder** are usually spared.

## Upper vs lower motor neuron signs
| Sign | **Upper** motor neuron | **Lower** motor neuron |
|---|---|---|
| Tone | **Increased** (spastic) | Decreased (flaccid) |
| Reflexes | **Brisk** | Reduced or absent |
| Plantar | **Upgoing** (Babinski) | Downgoing |
| Wasting | Little | **Marked** |
| Fasciculations | No | **Yes** |

## Mixed signs in the same patient = ALS
```flow
Lower motor neuron loss (anterior horns): wasting and fasciculation (e.g. hands, tongue)
Upper motor neuron loss (lateral corticospinal tracts): spasticity, brisk reflexes, Babinski
No sensory loss
Death usually from breathing muscle failure
```

> Wasting and fasciculation plus brisk reflexes and Babinski, with normal sensation: ALS.', '{"0": "Lower motor neuron loss alone gives wasting, fasciculation and **reduced** reflexes, with no Babinski sign.\n\n**Would be correct if** the patient had only **floppy, wasted** muscles with absent reflexes (e.g. spinal muscular atrophy, polio).", "1": "Upper motor neuron loss alone gives spasticity and brisk reflexes **without** wasting or fasciculation.\n\n**Would be correct if** the patient had only **spastic** limbs (primary lateral sclerosis).", "3": "Loss of dorsal root ganglion cells causes **sensory** loss and sensory ataxia.\n\n**Would be correct if** the patient had **loss of position sense** in all limbs with normal power.", "4": "Purkinje cell loss causes **ataxia** and intention tremor.\n\n**Would be correct if** the patient had **clumsiness and slurred speech** without weakness or wasting."}'),
  ('ANA-0179', 'Anatomy', 'Neuroanatomy', 'Anterior spinal artery syndrome', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'During repair of an abdominal aortic aneurysm, a patient''s spinal cord loses part of its blood supply. Afterwards he cannot move his legs and cannot feel pain or temperature below the level of the umbilicus, but he can feel vibration and knows the position of his toes. Which artery is affected?', '["Posterior spinal arteries", "Anterior spinal artery, after loss of the great anterior segmental (Adamkiewicz) artery", "Posterior inferior cerebellar artery", "Vertebral artery in the neck", "Basilar artery"]', 1, 1, 'The **anterior spinal artery** supplies the **front two-thirds** of the cord: the **corticospinal tracts**, **spinothalamic tracts** and **anterior horns**. The **posterior spinal arteries** supply the **dorsal columns**. In the lower thoracic and lumbar cord, the anterior spinal artery depends on the **great anterior segmental artery (of Adamkiewicz)**, from the aorta (usually on the left, T9 to L2). Aortic surgery can cut off this supply.

## What is lost and what is kept
| Structure | Supply | Result |
|---|---|---|
| **Corticospinal tracts** | **Anterior spinal** | **Paralysis** below the level |
| **Spinothalamic tracts** | **Anterior spinal** | **Loss of pain and temperature** below the level |
| Anterior horns | Anterior spinal | Lower motor neuron signs at the level |
| Autonomic fibres | Anterior spinal | Bladder and bowel problems |
| **Dorsal columns** | **Posterior spinal** | **Vibration and position KEPT** |

```flow
Aortic clamping or aneurysm repair
Artery of Adamkiewicz blocked
Anterior spinal artery territory of the lower cord infarcts
Paraplegia + loss of pain and temperature, dorsal columns spared
```

> Paralysed with pain lost but vibration kept: anterior spinal artery.', '{"0": "Posterior spinal artery blockage damages the **dorsal columns**, removing vibration and position sense while power is kept.\n\n**Would be correct if** the patient lost **vibration and position sense** but could still move his legs.", "2": "PICA supplies the **lateral medulla** and cerebellum (Wallenberg syndrome).\n\n**Would be correct if** the patient had vertigo, hoarseness and crossed pain loss of the face and body.", "3": "The vertebral artery gives the anterior spinal artery at the top, but blockage in the neck affects the **brainstem and cervical cord**, not just below the umbilicus.\n\n**Would be correct if** the patient had **brainstem** signs after neck trauma.", "4": "Basilar artery blockage affects the **pons**, causing quadriplegia or ''locked-in'' syndrome.\n\n**Would be correct if** the patient was awake but could only **move the eyes up and down**."}'),
  ('ANA-0180', 'Anatomy', 'Neuroanatomy', 'Tabes dorsalis', 'moderate', 'BRS Neuroanatomy; Snell Clinical Neuroanatomy; BD Chaurasia Vol. 4 (brain and spinal cord)', 'A man with untreated syphilis for many years has a stamping, wide-based walk that is much worse in the dark, sharp stabbing ''lightning'' pains in his legs, and small pupils that constrict when he focuses on a near object but not to light. Which part of the nervous system is mainly damaged?', '["Lateral corticospinal tracts", "Dorsal roots and dorsal columns of the lumbosacral cord", "Anterior horn cells", "Spinothalamic tracts only", "Cerebellar vermis"]', 1, 1, '**Tabes dorsalis** is a late form of **neurosyphilis** (tertiary). It damages the **dorsal roots** and the **dorsal columns** (fasciculus gracilis most), mainly in the **lower** cord.

## Signs and their cause
| Sign | Cause |
|---|---|
| **Sensory ataxia**: stamping, wide-based gait, worse in the dark; **positive Romberg** | Loss of **position sense** (dorsal columns) |
| **Lightning pains** | Irritation of **dorsal roots** |
| Lost ankle and knee reflexes | Afferent limb of the reflex (dorsal root) cut |
| **Argyll Robertson pupils**: small, irregular, react to **accommodation but not light** (''prostitute''s pupil'') | Lesion near the pretectal area |
| Charcot joints (painless destroyed joints) | Loss of pain and position sense |

```flow
? Romberg test | Steady with eyes open, falls with eyes closed: sensory ataxia (dorsal columns, e.g. tabes, B12) | Unsteady with eyes open too: cerebellar ataxia
```

> Neurosyphilis eating the dorsal columns: sensory ataxia, lightning pains, Argyll Robertson pupils.', '{"0": "Corticospinal damage causes **weakness and spasticity**, not sensory ataxia or lightning pains.\n\n**Would be correct if** the patient had spastic weak legs with an upgoing plantar.", "2": "Anterior horn cell loss causes weakness and wasting with fasciculations, with normal sensation.\n\n**Would be correct if** the patient had **wasted, twitching** muscles with no sensory loss.", "3": "Spinothalamic damage removes **pain and temperature**, but does not cause sensory ataxia or a positive Romberg.\n\n**Would be correct if** the patient had **painless burns** with normal balance.", "4": "Vermis damage causes **truncal ataxia** that is present with the eyes **open**, not mainly in the dark.\n\n**Would be correct if** the patient were unsteady **even with eyes open**, as in chronic alcohol use."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'Neuroanatomy'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0161' AND 'ANA-0180';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 180) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 180);
