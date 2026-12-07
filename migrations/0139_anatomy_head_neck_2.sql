-- PGET Paper I and FCPS Part 1: Anatomy, Head and neck, 20 questions (ANA-0121 to ANA-0140).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0121', 'Anatomy', 'Head and neck', 'Blow-out fracture of the orbit', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A boxer is punched in the eye. Afterwards he has double vision when looking up, cannot move the injured eye upwards fully, and the skin of his cheek and upper lip on that side is numb. Which part of the orbit is broken?', '["Roof of the orbit, into the anterior cranial fossa", "Lateral wall, through the zygomatic bone", "Medial wall, into the ethmoid air cells", "Floor of the orbit, into the maxillary sinus", "Optic canal at the orbital apex"]', 3, 3, 'A blow from something larger than the orbital rim (a fist, a ball) raises the pressure inside the orbit and breaks its **weakest wall**: the thin **floor**, over the **maxillary sinus**. This is a **blow-out fracture**.

## What the floor fracture damages
| Structure | Result |
|---|---|
| **Inferior rectus** (and fat) trapped in the crack | Eye cannot look **up**: double vision on upward gaze |
| **Infraorbital nerve** (V2) in its groove and canal in the floor | **Numb cheek, side of nose, upper lip and upper teeth/gum** |
| Orbital contents fall into the sinus | Sunken eye (enophthalmos) |
| Blood in the maxillary sinus | ''Teardrop'' sign on X-ray or CT |

## Thin walls of the orbit
```flow
? Which wall breaks? | Floor (over maxillary sinus): commonest blow-out; inferior rectus, infraorbital nerve | Medial wall (lamina papyracea over ethmoid cells): second commonest; medial rectus trapped, air in the orbit after nose-blowing
```

> Can''t look up + numb cheek after a punch: orbital floor fracture.', '{"0": "Roof fractures are uncommon and can let **CSF leak** or injure the frontal lobe. They do not trap inferior rectus or numb the cheek.\n\n**Would be correct if** the patient had **CSF rhinorrhoea** and bruising of the upper lid after a severe head injury.", "1": "The lateral wall is the **strongest** wall. A zygomatic fracture flattens the cheek and may numb the cheek, but upward gaze is not usually trapped.\n\n**Would be correct if** the cheekbone looked **flattened** and the patient had trouble opening the mouth (zygomatic arch pressing on the coronoid process).", "2": "The medial wall (lamina papyracea) is the **thinnest**, but its fracture traps **medial rectus** and may cause air in the orbit, not numbness of the cheek.\n\n**Would be correct if** the eyelid **puffed up with air** when the patient blew his nose, with trouble looking sideways.", "4": "An optic canal fracture damages the **optic nerve**, causing loss of vision.\n\n**Would be correct if** the patient had **sudden loss of vision** in that eye after the injury."}'),
  ('ANA-0122', 'Anatomy', 'Head and neck', 'Corneal reflex', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'When the cornea of a patient''s right eye is touched with a wisp of cotton, neither eye blinks. When the left cornea is touched, both eyes blink. Which nerve is damaged?', '["Right facial nerve (VII)", "Left facial nerve (VII)", "Right oculomotor nerve (III)", "Right ophthalmic nerve (V1)", "Right optic nerve (II)"]', 3, 3, 'The **corneal reflex** has a **sensory limb (V1)** and a **motor limb (VII)**. Touching one cornea normally makes **both** eyes blink.

## The reflex arc
```flow
Touch the cornea
Afferent: nasociliary branch of the ophthalmic nerve (V1)
Spinal nucleus of the trigeminal nerve in the brainstem
Connections to BOTH facial nuclei
Efferent: facial nerve (VII) to orbicularis oculi on both sides
Both eyes blink
```

## Reading the result
| Touch right cornea | Touch left cornea | Lesion |
|---|---|---|
| **No blink in either eye** | **Both blink** | **Right V1** (afferent) |
| Only left eye blinks | Only left eye blinks | **Right VII** (efferent) |
| Both blink | Both blink | Normal |

> Neither eye blinks from one side: the sensory nerve on that side (V1) is out.', '{"0": "A right VII lesion stops only the **right** eye blinking, whichever cornea is touched. The left eye would still blink when the right cornea is touched.\n\n**Would be correct if** touching **either** cornea made only the **left** eye blink.", "1": "A left VII lesion stops only the **left** eye blinking.\n\n**Would be correct if** touching either cornea made only the **right** eye blink.", "2": "The oculomotor nerve lifts the eyelid (levator palpebrae) and moves the eye. It is not part of the corneal reflex.\n\n**Would be correct if** the question asked which nerve''s loss causes **ptosis** and a dilated pupil.", "4": "The optic nerve carries vision and is the afferent limb of the **pupillary light reflex**, not the corneal reflex.\n\n**Would be correct if** shining a light in the right eye caused **no constriction** of either pupil."}'),
  ('ANA-0123', 'Anatomy', 'Head and neck', 'Pupillary light reflex', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A light is shone into a patient''s left eye: neither pupil constricts. When the light is shone into the right eye, both pupils constrict normally. Where is the lesion?', '["Left oculomotor nerve", "Left optic nerve", "Right optic nerve", "Right oculomotor nerve", "Left Edinger-Westphal nucleus"]', 1, 1, 'The **pupillary light reflex** has an **afferent limb in the optic nerve (II)** and an **efferent limb in the oculomotor nerve (III)**. Each side''s pretectal area connects to **both** Edinger-Westphal nuclei, so light in one eye constricts **both** pupils (direct and consensual).

## The reflex arc
```flow
Light enters one eye
Optic nerve (II) → optic tract (bypasses the lateral geniculate body)
Pretectal nucleus (midbrain)
Both Edinger-Westphal nuclei
Oculomotor nerve (III), parasympathetic fibres
Ciliary ganglion → short ciliary nerves
Sphincter pupillae: both pupils constrict
```

## Working out the lesion
| Light in left eye | Light in right eye | Lesion |
|---|---|---|
| **Neither constricts** | **Both constrict** | **Left optic nerve** (afferent) |
| Only right constricts | Only right constricts | **Left oculomotor** (efferent; left pupil never constricts) |
| Both constrict | Neither constricts | Right optic nerve |

The swinging light test shows an afferent defect as the affected pupil **dilating** when the light moves to it (relative afferent pupillary defect, Marcus Gunn pupil).

> If light in one eye moves neither pupil but the other eye works both, the optic nerve of the first eye is damaged.', '{"0": "A left III lesion leaves the **left** pupil unable to constrict at all, but the **right** pupil would still constrict when the left eye is lit (consensual response through the intact left II).\n\n**Would be correct if** the left pupil stayed large whichever eye was lit, while the right pupil constricted both times.", "2": "A right II lesion would stop the response when the light is in the **right** eye.\n\n**Would be correct if** light in the **right** eye moved neither pupil, but light in the left eye moved both.", "3": "A right III lesion stops the **right** pupil constricting, whichever eye is lit.\n\n**Would be correct if** the right pupil stayed dilated in all tests.", "4": "A left Edinger-Westphal lesion would stop the **left** pupil constricting, like a left III lesion, but the right pupil would still respond.\n\n**Would be correct if** the question asked about a lesion of the **parasympathetic nucleus** supplying the left pupil."}'),
  ('ANA-0124', 'Anatomy', 'Head and neck', 'Glaucoma and the drainage of aqueous humour', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'An elderly woman with a painful red eye, blurred vision and haloes around lights has a very high intraocular pressure. The angle between the iris and cornea is closed. Through which channel does aqueous humour normally drain into the veins?', '["Central retinal vein at the optic disc", "Hyaloid canal through the vitreous", "Scleral venous sinus (canal of Schlemm) at the corneoscleral junction", "Vortex veins at the equator of the eye", "Nasolacrimal duct into the inferior meatus"]', 2, 2, '**Aqueous humour** is made by the **ciliary processes** in the posterior chamber. It flows through the pupil into the anterior chamber and drains through the **trabecular meshwork** at the **iridocorneal angle** into the **canal of Schlemm**, then into the veins.

## Flow of aqueous humour
```flow
Ciliary processes make aqueous (posterior chamber)
Through the pupil
Anterior chamber
Iridocorneal angle: trabecular meshwork
Scleral venous sinus (canal of Schlemm)
Aqueous veins → episcleral veins
```

## Two main types of glaucoma
| Feature | **Angle-closure** | Open-angle |
|---|---|---|
| Problem | Iris blocks the angle | Meshwork drains poorly; angle open |
| Onset | **Sudden, painful** red eye, haloes, nausea | **Silent**, slow loss of side vision |
| Risk | Long-sighted, older, dim light dilates the pupil | Age, family history |
| Avoid | **Drugs that dilate the pupil** (atropine-like) | |
| Treatment | Pilocarpine (constricts the pupil, opens the angle), laser hole in the iris | Drops to reduce production or increase outflow |

> Aqueous: made by the ciliary processes, drained by the canal of Schlemm.', '{"0": "The central retinal vein drains the **retina**. Its blockage causes sudden painless loss of vision with retinal haemorrhages.\n\n**Would be correct if** the patient had **painless** loss of vision with a ''stormy sunset'' retina.", "1": "The hyaloid canal is a remnant of the fetal hyaloid artery inside the vitreous. It does not drain aqueous.\n\n**Would be correct if** the question asked about a remnant of the **fetal artery** that supplied the lens.", "3": "Vortex veins drain the **choroid** into the ophthalmic veins.\n\n**Would be correct if** the question asked which veins drain the **choroid**.", "4": "The nasolacrimal duct drains **tears** from the eye surface into the nose.\n\n**Would be correct if** the question asked why the **nose runs** when someone cries."}'),
  ('ANA-0125', 'Anatomy', 'Head and neck', 'Cavernous sinus', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A patient with an aneurysm of the internal carotid artery inside the cavernous sinus first develops inability to turn the right eye outward. Why is this nerve usually the first to be affected?', '["The abducens nerve is the thickest nerve in the sinus", "The abducens nerve crosses to the opposite side inside the sinus", "The abducens nerve lies outside the sinus, above it", "The abducens nerve carries parasympathetic fibres that are sensitive to pressure", "The abducens nerve runs through the middle of the sinus, next to the artery, while the other nerves lie in its lateral wall"]', 0, 4, 'In the **cavernous sinus**, the **internal carotid artery** and the **abducens nerve (VI)** run **through the middle** of the sinus. The other nerves are protected in its **lateral wall**. So a carotid aneurysm or thrombosis in the sinus usually damages **VI first**.

## Contents of the cavernous sinus
| Position | Structures (top to bottom in the lateral wall) |
|---|---|
| **Lateral wall** | **III** (oculomotor), **IV** (trochlear), **V1** (ophthalmic), **V2** (maxillary) |
| **Through the sinus** | **Internal carotid artery** with its sympathetic plexus, **VI** (abducens) |

## VI palsy
```flow
Lateral rectus paralysed
Medial rectus unopposed
Eye turned inwards (convergent squint)
Double vision side by side, worse looking towards the affected side
```

## Other causes of VI palsy
- **Raised intracranial pressure** (long course over the petrous apex): a ''false localising sign''.
- Diabetes, Gradenigo''s syndrome (petrous apex infection from otitis media).

> In the cavernous sinus, VI swims with the carotid; III, IV, V1 and V2 stay in the wall.', '{"0": "The abducens is not thicker than the others. Its position, not its size, puts it at risk.\n\n**Would be correct if** the question asked which nerve in the sinus is the **thinnest** (the trochlear nerve).", "1": "The abducens does not cross. The **trochlear** nerve is the one that crosses to the other side, in the midbrain.\n\n**Would be correct if** the question asked which cranial nerve **crosses** before leaving the brainstem.", "2": "The abducens passes **through** the sinus, not above it.\n\n**Would be correct if** the question asked about the **optic chiasm**, which lies above and in front of the sinuses.", "3": "The parasympathetic fibres to the pupil travel with **III**, not VI. VI is purely motor.\n\n**Would be correct if** the question asked which nerve in the lateral wall carries fibres to the **sphincter pupillae**."}'),
  ('ANA-0126', 'Anatomy', 'Head and neck', 'Maxillary sinus', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'After an upper first molar tooth is pulled out, a patient finds that drinks come out through his nose. Why can this happen, and why does an infected maxillary sinus drain poorly when the patient stands?', '["The roots of the lower molars lie in the sinus, and its ostium opens into the inferior meatus", "The sinus floor is formed by the hard palate, and its ostium opens into the sphenoethmoidal recess", "The upper canine root is in the sinus, and its ostium opens into the superior meatus", "The roots of the upper molars lie just below the floor of the sinus, and its ostium opens high on the medial wall into the middle meatus", "The sinus has no bony floor, and it drains through the nasolacrimal duct"]', 3, 3, 'The roots of the **upper premolars and molars** (especially the **first molar**) lie just under the **floor of the maxillary sinus**, sometimes covered only by mucosa. Pulling one can open a hole between mouth and sinus: an **oroantral fistula**. The sinus opening (**ostium**) is **high on the medial wall**, so the sinus drains badly when upright.

## Paranasal sinuses and where they drain
| Sinus | Drains into |
|---|---|
| **Maxillary** | **Middle meatus** (hiatus semilunaris), high up |
| Frontal | Middle meatus (via frontonasal duct to the hiatus) |
| Anterior and middle ethmoidal | Middle meatus (ethmoidal bulla, hiatus) |
| Posterior ethmoidal | **Superior meatus** |
| Sphenoidal | **Sphenoethmoidal recess** |
| (Nasolacrimal duct) | **Inferior meatus** |

## Clinical links
```flow
? Problem | Toothache in upper molars with sinus pain: shared superior alveolar nerves (V2) | Sinus washout: a hole is made through the inferior meatus or canine fossa, low down, so pus drains | Drinks through the nose after extraction: oroantral fistula
```

> Upper molars sit under the maxillary sinus; its door is high, so it drains poorly upright.', '{"0": "Lower molars sit in the **mandible**, far from the sinus. The inferior meatus receives the **nasolacrimal duct**.\n\n**Would be correct if** the question asked which teeth are close to the **inferior alveolar nerve** in the mandibular canal.", "1": "The hard palate forms the floor of the **nasal cavity**, not the sinus. The sphenoethmoidal recess drains the **sphenoid** sinus.\n\n**Would be correct if** the question asked where the **sphenoidal sinus** drains.", "2": "The canine root can reach towards the sinus, but the molars are the usual problem. The superior meatus drains the **posterior ethmoidal** cells.\n\n**Would be correct if** the question asked where the **posterior ethmoidal air cells** drain.", "4": "The sinus has a bony floor (the alveolar process), and the nasolacrimal duct carries **tears**, not sinus mucus.\n\n**Would be correct if** the question asked which duct opens under the **inferior concha**."}'),
  ('ANA-0127', 'Anatomy', 'Head and neck', 'Ethmoid sinusitis and orbital cellulitis', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A child with a cold develops a red, swollen eyelid, painful eye movements and a bulging eye. CT shows infection spreading from a sinus into the orbit through its medial wall. Which sinus is the source?', '["Maxillary sinus, through the orbital floor", "Frontal sinus, through the orbital roof", "Sphenoidal sinus, through the optic canal", "Mastoid air cells, through the petrous temporal bone", "Ethmoidal air cells, through the lamina papyracea"]', 0, 4, 'The **ethmoidal air cells** are separated from the orbit only by the **paper-thin lamina papyracea** (orbital plate of the ethmoid), with small holes for vessels. In children, ethmoid sinusitis is the **commonest cause of orbital cellulitis**.

## Walls of the orbit and their neighbours
| Wall | Bone | Neighbour |
|---|---|---|
| **Medial** | **Ethmoid (lamina papyracea)**, lacrimal, frontal, sphenoid | **Ethmoidal cells**, nasal cavity |
| Floor | Maxilla, zygomatic, palatine | **Maxillary sinus** |
| Roof | Frontal, lesser wing of sphenoid | **Anterior cranial fossa**, frontal sinus |
| Lateral | Zygomatic, greater wing of sphenoid | Temporal fossa, middle cranial fossa |

## Preseptal vs orbital cellulitis
```flow
? Is the infection behind the orbital septum? | No (preseptal): swollen lid, eye moves normally, vision normal | Yes (orbital): painful or limited eye movement, bulging eye, reduced vision → urgent IV antibiotics, CT, may need drainage
Untreated orbital cellulitis can spread backwards to the cavernous sinus or brain
```

> Paper-thin medial wall: ethmoid sinusitis spreads to the orbit.', '{"0": "The maxillary sinus lies **below** the orbit. Spread through the floor is possible but uncommon compared with the ethmoid.\n\n**Would be correct if** the question asked which sinus lies **under the orbital floor** and is entered in a blow-out fracture.", "1": "The frontal sinus is small in young children and lies **above** the orbit. Its infection can cause an abscess in the upper lid or forehead (Pott''s puffy tumour).\n\n**Would be correct if** a teenager had a **boggy swelling of the forehead** after frontal sinusitis.", "2": "The sphenoidal sinus lies at the **back**, near the optic nerves and cavernous sinus. Its infection is uncommon and can damage vision.\n\n**Would be correct if** the patient had **loss of vision** or cavernous sinus signs from deep sinus disease.", "3": "The mastoid air cells are behind the ear and do not touch the orbit.\n\n**Would be correct if** the question asked which air cells spread infection to the **sigmoid sinus** or the **cerebellum**."}'),
  ('ANA-0128', 'Anatomy', 'Head and neck', 'Middle ear and its walls', 'hard', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A child with chronic middle ear infection develops weakness of one side of the face. Which wall of the middle ear has the facial nerve canal in it, and what other structure in that wall can be damaged?', '["Lateral wall; the tympanic membrane only", "Roof; the temporal lobe", "Medial wall; the lateral semicircular canal (causing vertigo)", "Floor; the internal jugular vein", "Anterior wall; the internal carotid artery"]', 2, 2, 'The **facial nerve** runs in its bony canal along the **medial wall** of the middle ear, just above the **oval window** and below the bulge of the **lateral semicircular canal**. Infection can wear through this thin bone and cause **facial palsy**, or erode the semicircular canal and cause **vertigo**.

## Walls of the middle ear and their dangers
| Wall | Key features | Spread of infection gives |
|---|---|---|
| **Roof (tegmen tympani)** | Thin bone | **Meningitis, temporal lobe abscess** |
| **Floor** | Thin bone over the jugular bulb | Jugular vein involvement |
| **Medial** | Promontory (cochlea), **oval and round windows**, **facial canal**, bulge of the **lateral semicircular canal** | **Facial palsy**, **vertigo**, labyrinthitis |
| **Lateral** | **Tympanic membrane** | Perforation, discharge |
| **Anterior** | **Internal carotid artery**, opening of the auditory tube | Rarely, carotid erosion |
| **Posterior** | Aditus to the **mastoid antrum**; facial canal (descending part) | **Mastoiditis**, sigmoid sinus thrombosis, cerebellar abscess |

```flow
Middle ear infection
? Which way does it spread? | Up through the roof: temporal lobe abscess, meningitis | Back into the mastoid: mastoiditis → sigmoid sinus thrombosis, cerebellar abscess | Inward through the medial wall: facial palsy, vertigo
```

> The facial nerve runs along the medial wall, between the oval window below and the lateral semicircular canal above.', '{"0": "The lateral wall is the eardrum. Perforation causes discharge and hearing loss but not facial palsy.\n\n**Would be correct if** the question asked which wall is crossed by the **chorda tympani** (it runs across the inner surface of the eardrum).", "1": "Spread through the roof causes **temporal lobe abscess** or meningitis, not facial palsy.\n\n**Would be correct if** the child had headache, fever and **confusion or speech problems** from a temporal lobe abscess.", "3": "The floor overlies the jugular bulb. It does not carry the facial nerve.\n\n**Would be correct if** the question asked which wall separates the middle ear from the **internal jugular vein**.", "4": "The anterior wall has the internal carotid artery and the opening of the auditory tube, but not the facial canal.\n\n**Would be correct if** the question asked which wall has the **opening of the auditory tube**."}'),
  ('ANA-0129', 'Anatomy', 'Head and neck', 'Trigeminal neuralgia', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A 60-year-old woman has sudden, stabbing, electric-shock pains in her right cheek and upper lip lasting seconds, set off by brushing her teeth or a breeze on her face. Examination is normal. Which division of which nerve is involved?', '["Ophthalmic division (V1) of the trigeminal nerve", "Maxillary division (V2) of the trigeminal nerve", "Mandibular division (V3) of the trigeminal nerve", "Buccal branch of the facial nerve", "Great auricular nerve (C2, C3)"]', 1, 1, '**Trigeminal neuralgia** causes brief, severe, electric-shock pains in the area of one or more **divisions of the trigeminal nerve**, often set off by light touch (trigger zones). The **cheek and upper lip** belong to **V2 (maxillary)**. V2 and V3 are most often involved.

## Skin areas of the trigeminal nerve
| Division | Area of skin | Exits the skull through |
|---|---|---|
| **V1 Ophthalmic** | Forehead, upper eyelid, **tip and bridge of nose**, cornea | Superior orbital fissure |
| **V2 Maxillary** | **Cheek, lower eyelid, side of nose, upper lip, upper teeth** | **Foramen rotundum** |
| **V3 Mandibular** | **Lower lip, chin, lower jaw, lower teeth**, front of ear, temple | Foramen ovale |

The **angle of the jaw** is supplied by the **great auricular nerve** (C2, C3), not the trigeminal.

## Causes and treatment
```flow
? Cause | Usually: a blood vessel (often the superior cerebellar artery) pressing on the nerve root | Younger patient or both sides: think of multiple sclerosis
First-line drug: carbamazepine
If drugs fail: microvascular decompression of the nerve root
```

> Electric shocks in the cheek and upper lip: V2.', '{"0": "V1 supplies the **forehead, upper eyelid and the bridge and tip of the nose**, not the cheek.\n\n**Would be correct if** the pain struck the **forehead and around the eye**.", "2": "V3 supplies the **lower lip, chin and lower jaw**.\n\n**Would be correct if** the pains were in the **lower lip and chin**, or set off by chewing.", "3": "The facial nerve''s branches are **motor** to facial muscles. They carry no sensation from the skin.\n\n**Would be correct if** the patient could not **puff out the cheek or whistle** (buccinator).", "4": "The great auricular nerve supplies skin over the **angle of the jaw**, parotid and ear lobe.\n\n**Would be correct if** the pain or numbness were over the **angle of the mandible** and ear lobe."}'),
  ('ANA-0130', 'Anatomy', 'Head and neck', 'Piriform recess and the internal laryngeal nerve', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A fish bone sticks in the side of a man''s throat, in the recess beside the opening of the larynx. Removing it damages the nerve that runs just under the mucosa there. What will he notice afterwards?', '["Loss of sensation above the vocal cords, so food and drink enter the larynx without coughing", "Hoarse voice from paralysis of one vocal cord", "Loss of high pitch from paralysis of cricothyroid", "Inability to swallow because the pharyngeal constrictors are paralysed", "Loss of taste on the front two-thirds of the tongue"]', 0, 0, 'The **piriform recess (fossa)** lies on each side of the laryngeal inlet. The **internal laryngeal nerve** runs **just under its mucosa** after piercing the **thyrohyoid membrane**. It carries **sensation from the larynx above the vocal cords**, which drives the protective **cough reflex**.

## Laryngeal nerves
| Nerve | Type | Supplies |
|---|---|---|
| **Internal laryngeal** (from superior laryngeal) | **Sensory** (+ secretomotor) | Mucosa **above the vocal cords**, piriform recess, epiglottis |
| External laryngeal | Motor | Cricothyroid |
| Recurrent laryngeal | Motor + sensory | All other intrinsic muscles; mucosa **below** the cords |

## Why this matters
```flow
Internal laryngeal nerve damaged
Upper larynx numb
Food or fluid touching the inlet does not trigger a cough
Aspiration into the airway: choking, chest infection
```

## Local anaesthetic tip
Placing anaesthetic-soaked pledgets in the piriform recesses numbs the upper larynx for examination (blocking the internal laryngeal nerve).

> Piriform recess: the internal laryngeal nerve lies just under the lining; damage removes the cough guard above the cords.', '{"1": "A hoarse voice comes from **recurrent laryngeal** damage, a nerve that runs in the tracheo-oesophageal groove, not in the piriform recess.\n\n**Would be correct if** the nerve were damaged in **thyroid surgery** near the inferior thyroid artery.", "2": "Loss of high pitch comes from **external laryngeal** damage near the superior thyroid artery.\n\n**Would be correct if** the nerve were damaged while tying the **superior thyroid artery**.", "3": "The pharyngeal constrictors are supplied by the **pharyngeal plexus (vagus)**. One small nerve injury in the recess does not paralyse them.\n\n**Would be correct if** the patient had a **vagus nerve** lesion at the jugular foramen.", "4": "Taste on the front of the tongue is carried by the **chorda tympani** (VII).\n\n**Would be correct if** the **lingual nerve** (carrying chorda tympani fibres) were damaged in the floor of the mouth."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0131', 'Anatomy', 'Head and neck', 'Retropharyngeal space and spread of infection', 'hard', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A child with a retropharyngeal abscess develops chest pain and fever, and a CT shows the infection has tracked down into the posterior mediastinum. Between which fascial layers did it travel?', '["Between the investing layer and the skin", "Inside the carotid sheath", "Between the pretracheal fascia and the thyroid capsule", "Between the buccopharyngeal (visceral) fascia in front and the alar/prevertebral fascia behind", "Inside the prevertebral fascia, between it and the vertebral bodies only"]', 3, 3, 'The **retropharyngeal space** lies **behind the pharynx and oesophagus** (buccopharyngeal fascia) and **in front of the alar and prevertebral fascia**. It runs from the **base of the skull** to the **upper mediastinum**, so pus here can spread downwards into the chest.

## Spaces behind the pharynx (front to back)
| Layer or space | Extends |
|---|---|
| Pharynx and buccopharyngeal fascia | |
| **Retropharyngeal space** | Skull base to about **T2 / upper mediastinum** |
| Alar fascia | |
| **''Danger space''** | Skull base to the **diaphragm** (whole posterior mediastinum) |
| Prevertebral fascia | |
| Prevertebral space | Skull base to coccyx (along the spine; e.g. tuberculous ''cold'' abscess) |

## How it happens in children
```flow
Throat or ear infection
Retropharyngeal lymph nodes (present in young children, shrink with age) form an abscess
Swelling behind the pharynx: difficulty swallowing, stiff neck, noisy breathing
Spread down the space (or into the danger space) to the mediastinum: mediastinitis
```

> Pus behind the pharynx can slide straight down into the chest.', '{"0": "Infection between the investing fascia and the skin stays **superficial** in the neck and does not reach the mediastinum easily.\n\n**Would be correct if** the question asked about a **superficial neck abscess** or cellulitis.", "1": "Infection in the carotid sheath can spread along the vessels, but a retropharyngeal abscess lies in front of the prevertebral fascia, not inside the sheath.\n\n**Would be correct if** the question asked about spread along the **internal jugular vein** (e.g. Lemierre''s syndrome).", "2": "Spread in the pretracheal space can also reach the **anterior** mediastinum, but it starts in front of the trachea, not behind the pharynx.\n\n**Would be correct if** the infection began from the **thyroid or trachea** and went into the anterior mediastinum.", "4": "Pus in the prevertebral space usually comes from the **vertebrae** (e.g. tuberculosis) and may track down to the psoas or axilla.\n\n**Would be correct if** an adult with **spinal tuberculosis** had a cold abscess behind the prevertebral fascia."}'),
  ('ANA-0132', 'Anatomy', 'Head and neck', 'Ludwig''s angina', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'Several days after a lower molar tooth becomes infected, a man has a hard, painful swelling under his chin and jaw on both sides, his tongue is pushed upwards and he is drooling and breathing noisily. Which spaces are infected, and what is the immediate danger?', '["Submandibular, sublingual and submental spaces; airway obstruction", "Parotid space only; facial nerve palsy", "Masseteric space; inability to open the mouth only", "Peritonsillar space; deviation of the uvula only", "Buccal space; swelling of the cheek only"]', 0, 0, '**Ludwig''s angina** is a fast-spreading cellulitis of the **floor of the mouth**, involving the **submandibular, sublingual and submental spaces** on both sides. It usually starts from a **lower molar** infection.

## Why lower molars cause it
| Tooth roots | Relation to mylohyoid line | Infection spreads to |
|---|---|---|
| **Second and third molars** | **Below** the mylohyoid attachment | **Submandibular space** |
| Front teeth and premolars | Above it | Sublingual space |

The submandibular and sublingual spaces connect around the **back edge of mylohyoid**, so infection passes between them.

## Why it is dangerous
```flow
Floor of the mouth swells, but the mandible and deep fascia do not stretch
Tongue pushed up and back
Swelling spreads down to the larynx (oedema of the glottis)
Airway obstruction: drooling, stridor, unable to lie flat
Secure the airway first (awake fibre-optic intubation or tracheostomy); then IV antibiotics and drainage
```

> Ludwig''s angina: lower molar infection, swollen floor of mouth, tongue pushed up, airway at risk.', '{"1": "Parotid infection causes swelling in **front of the ear** and over the angle of the jaw, not the floor of the mouth.\n\n**Would be correct if** an elderly, dehydrated patient had a **painful swelling in front of the ear** with pus at the parotid duct opening.", "2": "Masseteric space infection causes **trismus** (difficulty opening the mouth) and swelling over the angle of the jaw, but not the floor of the mouth.\n\n**Would be correct if** the main problem were **trismus** with a swollen jaw angle after a wisdom tooth infection.", "3": "A peritonsillar abscess (quinsy) pushes the **uvula to the opposite side** and causes a ''hot potato'' voice.\n\n**Would be correct if** the patient had a **severe one-sided sore throat** with the uvula pushed away.", "4": "Buccal space infection swells the **cheek**, usually from an upper tooth.\n\n**Would be correct if** the swelling were in the **cheek** above the lower jaw."}'),
  ('ANA-0133', 'Anatomy', 'Head and neck', 'Carotid sinus and carotid body', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'An elderly man faints whenever he wears a tight collar or turns his head sharply. Pressing over the bifurcation of his common carotid artery causes his heart rate to drop sharply. Which nerve carries the afferent signal from the receptors here?', '["Vagus nerve, superior laryngeal branch", "Hypoglossal nerve", "Ansa cervicalis", "Phrenic nerve", "Glossopharyngeal nerve (carotid sinus nerve)"]', 0, 4, 'The **carotid sinus** (a dilation at the start of the internal carotid artery) contains **baroreceptors** that sense **stretch from blood pressure**. Its afferent nerve is the **carotid sinus nerve**, a branch of the **glossopharyngeal nerve (IX)**. In **carotid sinus hypersensitivity**, light pressure sets off too strong a reflex: slow heart and low blood pressure, causing fainting.

## The baroreceptor reflex
```flow
Pressure on the carotid sinus (or rising blood pressure)
Afferent: carotid sinus nerve (IX)
Nucleus of the solitary tract (medulla)
Efferent: vagus nerve (X) to the heart; less sympathetic outflow
Heart rate falls, blood vessels relax, blood pressure falls
```

## Carotid sinus vs carotid body
| Feature | **Carotid sinus** | Carotid body |
|---|---|---|
| Position | Wall of the start of the internal carotid | Small body in the fork of the bifurcation |
| Senses | **Stretch (blood pressure)** | **Low O2, high CO2, low pH** |
| Afferent nerve | **IX** (some X) | **IX** (some X) |
| Effect when stimulated | Slows heart, lowers BP | Increases breathing |

## Uses
- **Carotid sinus massage** can stop some fast heart rhythms (SVT).
- Avoid it in older people with carotid bruits (risk of stroke).

> Carotid sinus and body both report through IX; the vagus answers.', '{"0": "The vagus is the **efferent** (output) side of this reflex. Its superior laryngeal branch supplies the larynx.\n\n**Would be correct if** the question asked which nerve **slows the heart** in response to the reflex.", "1": "The hypoglossal nerve loops near the carotid bifurcation but is motor to the tongue.\n\n**Would be correct if** the question asked which nerve is at risk in **carotid endarterectomy**, causing the tongue to deviate.", "2": "The ansa cervicalis lies on the carotid sheath and supplies the **strap muscles**.\n\n**Would be correct if** the question asked which nerve supplies **sternohyoid and omohyoid**.", "3": "The phrenic nerve runs on scalenus anterior to the diaphragm. It plays no part in the baroreceptor reflex.\n\n**Would be correct if** the question asked which nerve could be blocked by mistake during an **interscalene block**, causing breathlessness."}'),
  ('ANA-0134', 'Anatomy', 'Head and neck', 'Giant cell (temporal) arteritis', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A 72-year-old woman has a new headache over her temples, pain in her jaw when she chews, and a tender, thickened artery in front of her ear. Why is she at risk of sudden blindness?', '["The superficial temporal artery supplies the retina directly", "The maxillary artery supplies the optic nerve", "The facial artery supplies the eyeball", "The inflamed temporal artery presses on the optic nerve", "The same inflammation affects the ophthalmic artery branches (posterior ciliary arteries) that supply the optic nerve"]', 0, 4, '**Giant cell (temporal) arteritis** inflames medium and large arteries, especially branches of the **external carotid** and the **ophthalmic artery**. The **posterior ciliary arteries** (from the ophthalmic) supply the head of the **optic nerve**. If they block, the optic nerve dies: **sudden, permanent loss of vision**.

## Arteries and symptoms
| Artery affected | Parent | Symptom |
|---|---|---|
| **Superficial temporal** | External carotid | **Temple headache, tender, thick, pulseless artery** |
| Maxillary (to masseter, temporalis) | External carotid | **Jaw claudication** (pain on chewing) |
| **Posterior ciliary, central retinal** | **Ophthalmic (internal carotid)** | **Sudden blindness** |

## Urgent management
```flow
Older patient with new temple headache, jaw pain, tender artery
Check ESR / CRP (raised)
Start high-dose steroids AT ONCE (do not wait for biopsy) to protect the other eye
Temporal artery biopsy within about 2 weeks (skip lesions may give a false negative)
```

> New temple headache + jaw claudication in an older patient: steroids now, to save the sight.', '{"0": "The retina is supplied by the **central retinal artery**, a branch of the **ophthalmic** artery. The superficial temporal artery supplies the scalp.\n\n**Would be correct if** the question asked which artery is **biopsied** to confirm the diagnosis.", "1": "The maxillary artery supplies the muscles of chewing and the deep face. Its involvement explains **jaw claudication**, not blindness.\n\n**Would be correct if** the question asked why the patient has **pain on chewing**.", "2": "The facial artery supplies the face and lips, not the eyeball.\n\n**Would be correct if** the question asked which artery gives the **superior labial** branch to Kiesselbach''s plexus.", "3": "The temporal artery lies on the outside of the skull, far from the optic nerve.\n\n**Would be correct if** the question asked which artery can be **felt pulsating** in front of the ear."}'),
  ('ANA-0135', 'Anatomy', 'Head and neck', 'Torticollis', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A baby holds her head tilted to the right with her chin turned up and to the left. A firm lump is felt in a muscle on the right side of her neck. Which muscle is shortened?', '["Right sternocleidomastoid", "Left sternocleidomastoid", "Right trapezius", "Right scalenus anterior", "Left splenius capitis"]', 0, 0, '**Congenital torticollis** is usually caused by fibrosis (a ''tumour'') in **sternocleidomastoid**, often after a difficult birth. A shortened right sternocleidomastoid **tilts the head to the right** and **turns the face to the left** (and slightly up).

## Actions of sternocleidomastoid
| Acting | Effect |
|---|---|
| **One side** | **Tilts the head to the same side**; **turns the face to the opposite side** |
| Both sides | Flex the neck; with the head fixed, lift the sternum (accessory breathing) |

Nerve supply: **spinal accessory nerve (XI)** (motor), with C2 and C3 (sensory).

## Testing
```flow
Ask the patient to turn the chin to the LEFT against your hand
The RIGHT sternocleidomastoid stands out
Weakness suggests a right accessory nerve lesion before it enters the muscle
```

## Treatment of infant torticollis
- Gentle stretching exercises (most cases settle).
- Surgery to release the muscle if it persists, to avoid a lopsided face (plagiocephaly).

> Sternocleidomastoid tilts the head to its own side and turns the face away.', '{"1": "A shortened **left** sternocleidomastoid would tilt the head to the **left** and turn the chin to the **right**.\n\n**Would be correct if** the head were tilted to the **left** with the chin turned to the right.", "2": "Trapezius lifts and rotates the shoulder and can pull the head back, but it does not produce this tilt with the chin turned away.\n\n**Would be correct if** the problem were a **drooping shoulder** and weak shrug.", "3": "Scalenus anterior flexes the neck slightly and lifts the first rib. A lump in it is not the cause of infant torticollis.\n\n**Would be correct if** the question asked which muscle lies between the **subclavian vein in front and subclavian artery behind**.", "4": "Splenius capitis turns the face to the **same** side and extends the head. It is not the usual cause of congenital torticollis.\n\n**Would be correct if** the question asked which back-of-neck muscle **turns the face to its own side**."}'),
  ('ANA-0136', 'Anatomy', 'Head and neck', 'Subdural haematoma', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A 78-year-old man who drinks heavily has become more confused and drowsy over three weeks. He remembers a minor fall a month ago. A CT scan shows a crescent-shaped collection over one hemisphere that crosses the suture lines. Which vessels have bled, and into which space?', '["Middle meningeal artery, into the space between skull and dura", "Bridging (superior cerebral) veins, into the space between dura and arachnoid", "Berry aneurysm, into the space between arachnoid and pia", "Lenticulostriate arteries, into the brain substance", "Superior sagittal sinus, into the subarachnoid space"]', 1, 1, '**Bridging veins** cross from the surface of the brain to the **superior sagittal sinus**. In older people the brain **shrinks**, stretching these veins, so a small knock can tear them. Blood collects slowly between the **dura and arachnoid**: a **subdural haematoma**.

## Why it is crescent-shaped and crosses sutures
- The dura stays attached to the skull, so the blood spreads freely **over the brain surface** under it.
- It is not limited by the **sutures** (unlike an extradural bleed, where the dura is stuck to the skull at the sutures).

## Who gets it
```flow
? Risk factors | Brain shrinkage: old age, chronic alcohol use | Anticoagulants or bleeding problems | Shaken babies (with retinal haemorrhages)
Slow venous bleeding
Symptoms build over days to weeks: headache, confusion, fluctuating drowsiness
```

## Comparing the bleeds
| | Extradural | **Subdural** | Subarachnoid |
|---|---|---|---|
| Vessel | Middle meningeal **artery** | **Bridging veins** | Berry aneurysm |
| Space | Skull–dura | **Dura–arachnoid** | Arachnoid–pia |
| CT | Lens, stops at sutures | **Crescent, crosses sutures** | Blood in sulci and cisterns |
| Speed | Hours (lucid interval) | **Days to weeks** (chronic) | Sudden |

> Old, drinking, slowly confused after a minor fall: subdural from bridging veins.', '{"0": "Middle meningeal artery bleeding gives an **extradural** haematoma: lens-shaped, stopping at sutures, usually within hours.\n\n**Would be correct if** a young man had a blow to the **temple**, a lucid interval, then rapid decline with a lens-shaped bleed.", "2": "A burst berry aneurysm gives a **subarachnoid** haemorrhage with sudden severe headache, not slow confusion.\n\n**Would be correct if** the patient had a sudden **''thunderclap'' headache** and neck stiffness.", "3": "Lenticulostriate bleeding is inside the brain (intracerebral), typically from **high blood pressure**, causing sudden weakness of one side.\n\n**Would be correct if** a patient with long-standing **hypertension** suddenly developed hemiplegia.", "4": "Superior sagittal sinus injury is rare and usually follows a **depressed skull fracture** in the midline.\n\n**Would be correct if** the question asked which sinus the **bridging veins drain into**."}'),
  ('ANA-0137', 'Anatomy', 'Head and neck', 'Subarachnoid haemorrhage and the circle of Willis', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A 40-year-old woman has a sudden, explosive headache while lifting a heavy box, followed by vomiting and a stiff neck. CT shows blood in the basal cisterns. Where is the most common site of the aneurysm that caused this?', '["Junction of the anterior communicating and anterior cerebral arteries", "Middle meningeal artery", "Basilar artery at its tip", "Vertebral artery at the foramen magnum", "Posterior inferior cerebellar artery"]', 0, 0, 'A **subarachnoid haemorrhage** without trauma is usually from a ruptured **berry (saccular) aneurysm** on the **circle of Willis**. These form at **branching points**, where the wall is weakest. The **anterior communicating artery** is the commonest site.

## Common sites of berry aneurysms
| Site | Approximate share | Can press on |
|---|---|---|
| **Anterior communicating artery** | **About 30 to 35%** | Optic chiasm (visual field loss) |
| **Posterior communicating / internal carotid junction** | About 30% | **Oculomotor nerve** (painful III palsy, dilated pupil) |
| Middle cerebral bifurcation | About 20% | |
| Basilar tip and vertebrobasilar | About 5 to 10% | |

## The circle of Willis
```flow
? Front (internal carotid system) | Internal carotid → anterior cerebral (joined by the anterior communicating) and middle cerebral | Posterior communicating joins the internal carotid to the posterior cerebral
? Back (vertebrobasilar system) | Two vertebral arteries → basilar → two posterior cerebral arteries
```

## Risk factors
Smoking, high blood pressure, **adult polycystic kidney disease**, connective tissue disorders (Ehlers-Danlos, Marfan), family history.

> Thunderclap headache + blood in the cisterns: berry aneurysm, most often at the anterior communicating artery.', '{"1": "The middle meningeal artery is outside the brain, between the skull and dura. Its tear causes an **extradural** bleed after head injury.\n\n**Would be correct if** the bleed followed a blow to the **temple** and was lens-shaped on CT.", "2": "The basilar tip is a recognised site but accounts for a **small share** of aneurysms.\n\n**Would be correct if** the question asked about the commonest site in the **posterior circulation**.", "3": "Vertebral artery problems at the foramen magnum are more often **dissections** after neck trauma.\n\n**Would be correct if** a young patient had neck pain and a brainstem stroke after **neck manipulation**.", "4": "PICA aneurysms are uncommon. Blockage of PICA causes the **lateral medullary (Wallenberg) syndrome**.\n\n**Would be correct if** the patient had vertigo, hoarseness, and loss of pain on one side of the face and the opposite side of the body."}'),
  ('ANA-0138', 'Anatomy', 'Head and neck', 'Muscles of the larynx', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'After a neck operation, a man has severe difficulty breathing because both vocal cords lie close to the midline and will not move apart. Paralysis of which muscle, the only one that opens the vocal cords, explains this?', '["Lateral cricoarytenoid", "Cricothyroid", "Posterior cricoarytenoid", "Transverse arytenoid", "Thyroarytenoid"]', 2, 2, 'The **posterior cricoarytenoid** is the **only muscle that abducts (opens) the vocal cords**. It pulls the muscular process of the arytenoid backwards, turning the vocal process **outwards**. If both are paralysed (as in **bilateral recurrent laryngeal nerve injury**), the cords lie near the midline and the airway is blocked.

## Intrinsic muscles of the larynx
| Muscle | Action on the vocal cords | Nerve |
|---|---|---|
| **Posterior cricoarytenoid** | **Abducts (opens)**: the only one | Recurrent laryngeal |
| Lateral cricoarytenoid | Adducts (closes) | Recurrent laryngeal |
| Transverse and oblique arytenoids | Adduct (close the back of the glottis) | Recurrent laryngeal |
| Thyroarytenoid (vocalis) | Relaxes and shortens; fine control | Recurrent laryngeal |
| **Cricothyroid** | **Tenses and lengthens** (raises pitch) | **External laryngeal** |

## Recurrent laryngeal nerve injury
```flow
? One or both nerves? | One: cord lies near the midline, hoarse voice, airway usually fine | Both: cords near the midline on both sides, stridor and airway obstruction, may need a tracheostomy
```

> Posterior cricoarytenoid: the only muscle that lets air in.', '{"0": "Lateral cricoarytenoid **closes** the vocal cords, the opposite of what is needed.\n\n**Would be correct if** the question asked which muscle **adducts** the cords by turning the vocal process inwards.", "1": "Cricothyroid **tenses** the cords and raises pitch. It is supplied by the external laryngeal nerve and does not open the airway.\n\n**Would be correct if** a singer **lost her high notes** after thyroid surgery.", "3": "The transverse arytenoid draws the arytenoids together, **closing** the back of the glottis.\n\n**Would be correct if** the question asked which **unpaired** intrinsic muscle closes the posterior glottis.", "4": "Thyroarytenoid (with vocalis) **relaxes and shortens** the cords for low pitch and fine voice control.\n\n**Would be correct if** the question asked which muscle **lowers pitch** by relaxing the vocal cords."}'),
  ('ANA-0139', 'Anatomy', 'Head and neck', 'Pharyngeal pouch', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'An elderly man brings back undigested food hours after eating, has bad breath and a gurgling swelling in the left side of his neck. A barium swallow shows a pouch at the back of the junction of the pharynx and oesophagus. Through which weak area did it form?', '["Gap between the superior and middle constrictors", "Killian''s dehiscence, between the thyropharyngeal and cricopharyngeal parts of the inferior constrictor", "Gap between the middle and inferior constrictors", "Piriform recess, through the thyrohyoid membrane", "Below cricopharyngeus, at the start of the oesophagus"]', 1, 1, 'A **pharyngeal pouch (Zenker''s diverticulum)** is a pulsion pouch of mucosa that pushes out **backwards** through **Killian''s dehiscence**: a weak triangle between the **thyropharyngeus** (oblique fibres) and **cricopharyngeus** (horizontal fibres) of the **inferior constrictor**.

## How it forms
```flow
Cricopharyngeus fails to relax properly when swallowing
Pressure rises in the lower pharynx
Mucosa bulges through the weak spot above cricopharyngeus (Killian''s dehiscence)
Pouch fills with food, usually hanging to the LEFT
Regurgitation of old food, bad breath, gurgling neck lump, aspiration
```

## Parts of the inferior constrictor
| Part | Fibres | Role |
|---|---|---|
| Thyropharyngeus | Oblique, from thyroid cartilage | Pushes food down |
| **Killian''s dehiscence** | **Weak gap between them** | **Site of pouch** |
| Cricopharyngeus | Horizontal, from cricoid | **Upper oesophageal sphincter** |

## Warning
Passing an endoscope blindly can **perforate** the pouch.

> Old food coming back + gurgling left neck lump: pharyngeal pouch through Killian''s dehiscence.', '{"0": "The gap between the superior and middle constrictors transmits the **stylopharyngeus** and **glossopharyngeal nerve**.\n\n**Would be correct if** the question asked which gap the **glossopharyngeal nerve** passes through to reach the tongue.", "2": "The gap between the middle and inferior constrictors transmits the **internal laryngeal nerve** and superior laryngeal vessels.\n\n**Would be correct if** the question asked where the **internal laryngeal nerve** enters the pharynx.", "3": "The piriform recess lies inside the pharynx beside the larynx. A lateral pouch here (a laryngocele) is different and is rare.\n\n**Would be correct if** the question asked where a **fish bone** commonly lodges.", "4": "A pouch **below** cricopharyngeus (Killian-Jamieson area) is much rarer and lies to the side, not at the back.\n\n**Would be correct if** the question asked about a **rare lateral diverticulum** of the upper oesophagus."}'),
  ('ANA-0140', 'Anatomy', 'Head and neck', 'Submandibular duct stone and the lingual nerve', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A man''s swelling under his jaw gets bigger and painful at mealtimes. A stone is felt in the duct under the tongue. When the surgeon opens the floor of the mouth to remove it, which nerve must be protected, and how does it relate to the duct?', '["Hypoglossal nerve, which wraps around the duct twice", "Inferior alveolar nerve, which runs inside the duct", "Lingual nerve, which loops under the submandibular duct from lateral to medial", "Chorda tympani, which runs above the duct on the hyoglossus only", "Facial nerve, which lies beside the duct opening"]', 2, 2, 'Stones form most often in the **submandibular gland and duct (Wharton''s duct)** because its saliva is thicker and the duct runs **uphill**. In the floor of the mouth the **lingual nerve** makes a **double crossing** with the duct: it runs **lateral** to the duct, **hooks under it**, and ends **medial** to it.

## The lingual nerve and the duct
```flow
Lingual nerve lies lateral to the submandibular duct
Passes below the duct
Turns up on its medial side
Supplies the front two-thirds of the tongue (with chorda tympani fibres)
Cutting it causes numbness and loss of taste on the front of the tongue
```

## Why the submandibular gland gets most stones
| Feature | Submandibular | Parotid |
|---|---|---|
| Saliva | **Thicker, more mucus, more calcium** | Watery (serous) |
| Duct direction | **Uphill** to the floor of the mouth | Level, across the cheek |
| Share of stones | **About 80%** | About 10 to 20% |

## Nerves in the floor of the mouth
| Nerve | Relation | Supplies |
|---|---|---|
| **Lingual** | **Hooks under the duct** | Sensation (and taste via VII fibres) of the front tongue |
| Hypoglossal | Lower, on hyoglossus, below the duct | Tongue muscles |

> Swelling at mealtimes = duct stone; watch the lingual nerve looping under Wharton''s duct.', '{"0": "The hypoglossal nerve runs **lower** on hyoglossus, below the duct, and does not wrap around it.\n\n**Would be correct if** the question asked which nerve lies **below the duct** on hyoglossus and moves the tongue.", "1": "The inferior alveolar nerve runs **inside the mandible**, in the mandibular canal, not in the duct.\n\n**Would be correct if** the question asked which nerve is blocked to numb the **lower teeth**.", "3": "Chorda tympani fibres join the lingual nerve in the infratemporal fossa and travel **inside** it. They do not run separately in the floor of the mouth.\n\n**Would be correct if** the question asked which nerve carries **taste fibres** that join the lingual nerve.", "4": "The facial nerve is not in the floor of the mouth.\n\n**Would be correct if** the question asked which nerve passes through the **parotid gland**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'Head and neck'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0121' AND 'ANA-0140';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 140) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 140);
