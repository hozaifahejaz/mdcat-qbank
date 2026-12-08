-- PGET Paper I and FCPS Part 1: Physiology, Special senses, 20 questions (PHS-0181 to PHS-0200).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0181', 'Physiology', 'Special senses', 'Refractive errors', 'easy', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'A 14-year-old can read his book but cannot see the board in class. His eyeball is longer than normal. Where are distant images focused, and which lens corrects this?', '["Behind the retina; convex (converging) lens", "Lens has lost its elasticity; convex reading lens", "On the retina but blurred in one axis; cylindrical lens", "Light is scattered by a cloudy lens; lens replacement", "In front of the retina; concave (diverging) lens"]', 0, 4, 'In **myopia** (short sight), the eyeball is **too long** or the cornea/lens too strong, so parallel rays from distant objects focus **in front of the retina**. Near objects are clear. A **concave (minus) lens** diverges light so the image moves back onto the retina.

## Refractive errors
| Error | Focus of distant light | Cause | Correction |
|---|---|---|---|
| **Myopia** | **In front of retina** | Long eyeball | **Concave (−)** |
| Hypermetropia | Behind retina | Short eyeball | Convex (+) |
| Astigmatism | Different in different meridians | Uneven corneal curvature | **Cylindrical** |
| **Presbyopia** | Near point recedes | **Lens loses elasticity** with age | Convex reading glasses |

> Myopia: long eye, image in front, concave lens.', '{"0": "Focus behind the retina with a convex lens describes **hypermetropia**.\n\n**Would be correct if** the child had trouble with **near** work and a short eyeball.", "1": "Loss of lens elasticity is **presbyopia**, which affects near vision after about 40, not distance vision in a teenager.\n\n**Would be correct if** a **45-year-old** needed to hold books further away to read.", "2": "Uneven blur in one axis is **astigmatism**.\n\n**Would be correct if** the patient saw **lines in one direction** more sharply than others.", "3": "A cloudy lens (cataract) blurs both near and far vision and is not caused by a long eyeball.\n\n**Would be correct if** an older patient had **glare** and gradual blurring with a reduced red reflex."}'),
  ('PHS-0182', 'Physiology', 'Special senses', 'Accommodation', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'When a person shifts gaze from a distant mountain to a book, which changes happen in the eye?', '["Ciliary muscle relaxes, zonules tighten, lens flattens", "Pupils dilate and eyes diverge", "Ciliary muscle contracts, zonules slacken, lens becomes more convex, pupils constrict and eyes converge", "Sympathetic stimulation contracts the ciliary muscle", "The cornea changes its curvature"]', 2, 2, 'The **near response (accommodation reflex)** has three parts: **accommodation**, **miosis** and **convergence**. The **ciliary muscle** (parasympathetic, **CN III** via ciliary ganglion, **M3** receptors) contracts, moving the ciliary body forward and inward. The **zonules slacken**, and the elastic lens becomes **rounder** (more refractive power).

```flow
Near object → blurred image
Visual cortex → Edinger-Westphal nucleus (CN III parasympathetic)
Ciliary muscle contracts → zonules slacken → lens rounder
Sphincter pupillae contracts → miosis (better depth of focus)
Medial recti → convergence
```

| Looking | Ciliary muscle | Zonules | Lens |
|---|---|---|---|
| **Near** | **Contracts** | **Slack** | **Rounder** |
| Far | Relaxed | Tight | Flatter |

**Argyll Robertson pupil** (neurosyphilis): accommodates but does not react to light. **Atropine/cyclopentolate** paralyse accommodation (cycloplegia).

> Near: ciliary contracts, zonules slack, lens bulges.', '{"0": "This describes looking at **far** objects.\n\n**Would be correct if** the person looked **from the book to the mountain**.", "1": "Pupils **constrict** and eyes **converge** for near vision.\n\n**Would be correct if** the question asked about looking into the **distance in dim light**.", "3": "The ciliary muscle is **parasympathetic** (M3).\n\n**Would be correct if** the question asked which system dilates the pupil (sympathetic, **dilator pupillae**).", "4": "The cornea has the most refractive power, but its curvature is fixed.\n\n**Would be correct if** the question asked which structure provides **most** of the eye''s focusing power."}'),
  ('PHS-0183', 'Physiology', 'Special senses', 'Phototransduction', 'hard', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'Light hits a rod photoreceptor. What happens to the rod''s membrane potential and its glutamate release?', '["Rhodopsin opens Na+ channels → depolarisation → more glutamate", "Rhodopsin activates transducin → PDE breaks down cGMP → Na+ channels close → hyperpolarisation → less glutamate", "Light raises cGMP → Na+ channels open → depolarisation", "Light opens K+ channels only, with no change in glutamate", "Light closes Ca2+ channels in the outer segment, increasing glutamate"]', 1, 1, 'In the dark, **cGMP** keeps **cGMP-gated Na+ (cation) channels** open: the **dark current** keeps rods **depolarised** (~−40 mV), releasing **glutamate** continuously. Light converts **11-cis retinal** to **all-trans retinal** in **rhodopsin**, which activates **transducin** (a G protein). Transducin activates **phosphodiesterase (PDE6)**, which **lowers cGMP**. Na+ channels close and the rod **hyperpolarises**, so **glutamate release falls**. Photoreceptors are unusual: light **hyperpolarises** them.

```flow
Light → 11-cis retinal → all-trans retinal (rhodopsin activated)
Transducin (Gt) activated
PDE6 hydrolyses cGMP
cGMP-gated Na+ channels close
Hyperpolarisation → ↓ glutamate release
Bipolar cells respond (ON or OFF)
```

**Vitamin A** (retinal) deficiency → **night blindness** first (rods).

> Light hyperpolarises photoreceptors by lowering cGMP.', '{"0": "Light **closes** Na+ channels; most neurons depolarise when stimulated, but photoreceptors hyperpolarise.\n\n**Would be correct if** the question asked about photoreceptors in the **dark**.", "2": "Light **lowers** cGMP via PDE.\n\n**Would be correct if** the question asked what happens when **light is turned off** (cGMP rises, channels reopen).", "3": "Light reduces glutamate release, and the key channels are cGMP-gated Na+ channels.\n\n**Would be correct if** the question asked about **invertebrate** photoreceptors (which depolarise to light).", "4": "Glutamate release **falls**, not rises.\n\n**Would be correct if** the question asked about **darkness**, when rods release the most glutamate."}'),
  ('PHS-0184', 'Physiology', 'Special senses', 'Rods and cones', 'easy', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'Which statement correctly compares rods and cones?', '["Cones are more sensitive than rods in dim light", "Rods are very sensitive and used for night vision; cones give colour and high acuity, concentrated in the fovea", "Rods are concentrated in the fovea", "Rods give colour vision", "Cones contain rhodopsin and rods contain three photopsins"]', 1, 1, '**Rods** have **rhodopsin**, high sensitivity (many rods converge on one ganglion cell), and work in **dim light (scotopic)**, but give low acuity and no colour. **Cones** (S, M, L photopsins) give **colour** and **high acuity** (little convergence) in bright light (**photopic**). The **fovea** contains only **cones**; rods are densest around 20° from it.

| | Rods | Cones |
|---|---|---|
| Light | **Dim** | **Bright** |
| Sensitivity | **High** | Low |
| Acuity | Low (convergence) | **High** |
| Colour | No | **Yes** (3 types) |
| Fovea | Absent | **Only cones** |
| Pigment | **Rhodopsin** | Photopsins |
| Dark adaptation | Slow (~30 min) | Fast |

> Rods: dim light, no colour. Cones: colour and detail, packed in the fovea.', '{"0": "Rods are far more sensitive in dim light.\n\n**Would be correct if** the question asked which receptors work in **bright daylight**.", "2": "The fovea has **no rods**; only cones.\n\n**Would be correct if** the question asked where **rod density** is highest (about 20° from the fovea).", "3": "Rods do not give colour vision.\n\n**Would be correct if** the question asked which receptor gives **colour** (cones).", "4": "Rods contain rhodopsin; cones contain photopsins.\n\n**Would be correct if** the labels were swapped: **cones** contain three photopsins."}'),
  ('PHS-0185', 'Physiology', 'Special senses', 'Aqueous humour and glaucoma', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'In primary open-angle glaucoma, which statement about aqueous humour is correct, and which drug class increases its outflow?', '["Made by the ciliary body epithelium, drained via the trabecular meshwork and canal of Schlemm; prostaglandin analogues increase uveoscleral outflow", "Made by the lens; β-blockers increase outflow", "Made by the cornea; acetazolamide increases outflow", "Made by the iris; atropine increases outflow", "Made by the retina; pilocarpine reduces production"]', 0, 0, '**Aqueous humour** is secreted by the **non-pigmented ciliary epithelium** (using **carbonic anhydrase** and Na+-K+ ATPase). It flows through the pupil into the anterior chamber and drains mainly via the **trabecular meshwork → canal of Schlemm** (conventional) and partly via the **uveoscleral** route. Raised pressure damages the optic nerve (cupping).

## Glaucoma drugs
| Drug | Action |
|---|---|
| **Prostaglandin analogues** (latanoprost) | **↑ Uveoscleral outflow** (iris darkening, eyelash growth) |
| **β-blockers** (timolol) | ↓ Production |
| α2 agonists (brimonidine) | ↓ Production, ↑ outflow |
| **Carbonic anhydrase inhibitors** (acetazolamide, dorzolamide) | ↓ Production |
| Cholinergics (pilocarpine) | ↑ Trabecular outflow (ciliary contraction opens meshwork) |

**Atropine** and other mydriatics can precipitate **acute angle-closure glaucoma**.

> Aqueous: made by ciliary body, drained via Schlemm''s canal; latanoprost boosts uveoscleral outflow.', '{"1": "The lens does not make aqueous humour, and β-blockers **reduce production** rather than increase outflow.\n\n**Would be correct if** the question asked how **timolol** lowers intraocular pressure.", "2": "The cornea does not make aqueous humour; acetazolamide **reduces production**.\n\n**Would be correct if** the question asked which drug blocks **carbonic anhydrase** in the ciliary body.", "3": "Atropine dilates the pupil and can **block** drainage in narrow angles.\n\n**Would be correct if** the question asked which drug can **precipitate acute angle-closure**.", "4": "The retina does not make aqueous; pilocarpine **increases outflow**.\n\n**Would be correct if** the question asked which drug contracts the ciliary muscle to **open the trabecular meshwork**."}'),
  ('PHS-0186', 'Physiology', 'Special senses', 'Middle ear impedance matching', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'Sound passing from air to the fluid of the inner ear would lose most of its energy by reflection. How does the middle ear overcome this?', '["Outer hair cells amplify sound before it reaches the oval window", "The Eustachian tube adds pressure", "The large tympanic membrane area focused on the small oval window, plus ossicle lever action, raises pressure about 20-fold", "The stapedius muscle amplifies loud sounds", "The round window amplifies sound"]', 2, 2, '**Impedance matching**: air has low impedance, cochlear fluid high. The middle ear increases **pressure** at the oval window:
- **Area ratio**: tympanic membrane (~55 mm²) vs oval window (~3.2 mm²) ≈ **17×**
- **Lever action** of the ossicles ≈ **1.3×**
- Total ≈ **22×** (about 25–30 dB gain)

## Middle ear muscles
| Muscle | Nerve | Effect |
|---|---|---|
| **Stapedius** | **Facial (VII)** | **Dampens** loud sounds; palsy → **hyperacusis** |
| Tensor tympani | Mandibular (V3) | Tenses drum, dampens |

**Eustachian tube** equalises middle ear pressure with the atmosphere.

> Big drum, small window + ossicle lever = pressure gain.', '{"0": "Outer hair cells act **inside** the cochlea, after sound has entered; they do not solve the air-to-fluid problem.\n\n**Would be correct if** the question asked what boosts **basilar membrane** movement (the cochlear amplifier, source of **otoacoustic emissions**).", "1": "The Eustachian tube equalises pressure; it does not amplify sound.\n\n**Would be correct if** the question asked why ears **pop** when flying.", "3": "The stapedius **dampens** loud sounds, protecting the cochlea.\n\n**Would be correct if** the question asked which muscle''s paralysis in **Bell palsy** causes hyperacusis.", "4": "The round window lets fluid move (pressure release); it does not amplify.\n\n**Would be correct if** the question asked which membrane **bulges outward** when the stapes pushes in."}'),
  ('PHS-0187', 'Physiology', 'Special senses', 'Basilar membrane tonotopy', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'An elderly man has difficulty hearing high-pitched sounds and understanding speech in noisy places. Which part of the cochlea is most affected?', '["The base of the cochlea, where the basilar membrane is narrow and stiff", "The apex of the cochlea, where the basilar membrane is wide and floppy", "The helicotrema only", "The round window", "The vestibular aqueduct"]', 0, 0, 'The **basilar membrane** is **narrow and stiff at the base** (near the oval window) and **wide and flexible at the apex**. **High frequencies** vibrate the **base**; **low frequencies** travel to the **apex** (**tonotopy**). **Presbycusis** (age-related hearing loss) damages hair cells at the **base** first, causing **high-frequency** sensorineural loss.

| Region | Basilar membrane | Frequency |
|---|---|---|
| **Base** | **Narrow, stiff** | **High** |
| Apex | Wide, floppy | Low |

Noise damage often shows a dip at **4 kHz**. **Aminoglycosides** and cisplatin damage **basal outer hair cells** first.

> Base = high pitch; presbycusis loses the base first.', '{"1": "The apex codes **low** frequencies.\n\n**Would be correct if** the patient had **low-frequency** loss, as in early **Ménière disease**.", "2": "The helicotrema joins the scala vestibuli and tympani at the apex; it does not sense sound.\n\n**Would be correct if** the question asked where perilymph passes between the two scalae.", "3": "The round window relieves pressure; damage causes conductive or perilymph fistula problems.\n\n**Would be correct if** the question asked about a **perilymph fistula** after barotrauma.", "4": "An enlarged vestibular aqueduct causes congenital hearing loss in children.\n\n**Would be correct if** the patient had **Pendred syndrome** with goitre and deafness."}'),
  ('PHS-0188', 'Physiology', 'Special senses', 'Hair cell transduction', 'hard', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'When stereocilia of cochlear inner hair cells bend towards the tallest stereocilium, the cell depolarises. Which ion carries the depolarising current, and why?', '["Na+, because endolymph is high in Na+", "Ca2+ alone, from the perilymph", "Cl-, entering from endolymph", "K+, because endolymph has a very high K+ concentration and a positive potential", "K+, leaving the cell into perilymph"]', 3, 3, '**Endolymph** (scala media) is unusual: it is **high in K+** (~150 mM) and low in Na+, and has a **+80 mV endocochlear potential** made by the **stria vascularis**. Bending stereocilia towards the tallest one stretches **tip links**, opening **mechanotransduction channels**. **K+ flows into** the hair cell (large electrical and chemical drive), **depolarising** it. Voltage-gated Ca2+ channels open and **glutamate** is released onto auditory nerve fibres.

```flow
Sound → basilar membrane moves
Stereocilia bend towards tallest → tip links open channels
K+ from endolymph enters hair cell (driven by +80 mV)
Depolarisation → Ca2+ entry → glutamate → CN VIII
```

| Fluid | Main cation | Location |
|---|---|---|
| **Endolymph** | **K+** | Scala media, membranous labyrinth |
| Perilymph | Na+ | Scala vestibuli and tympani |

> Hair cells depolarise by letting K+ in from endolymph.', '{"0": "Endolymph is **low** in Na+; it is K+-rich.\n\n**Would be correct if** the question asked about **perilymph**, which resembles ECF (Na+-rich).", "1": "Ca2+ enters through the transduction channel in small amounts and through basolateral channels later, but K+ carries the main current.\n\n**Would be correct if** the question asked what triggers **glutamate release** at the hair cell base.", "2": "Cl- is not the transduction current.\n\n**Would be correct if** the question asked about **inhibitory** neuronal synapses.", "4": "K+ leaves the hair cell through basolateral channels into perilymph to **repolarise** it.\n\n**Would be correct if** the question asked how the hair cell **repolarises**."}'),
  ('PHS-0189', 'Physiology', 'Special senses', 'Rinne and Weber tests', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'A man with a right-sided hearing problem has Weber lateralising to the right ear, and Rinne is negative (bone conduction > air conduction) on the right. What type of hearing loss is this?', '["Right sensorineural hearing loss", "Left conductive hearing loss", "Right conductive hearing loss", "Left sensorineural hearing loss", "Normal hearing"]', 2, 2, 'In **conductive** loss, sound by air is blocked, but bone conduction reaches the cochlea directly, and background noise is masked in that ear. So **Weber lateralises to the affected ear** and **Rinne is negative** (BC > AC) on that side.

## Interpreting tuning fork tests (512 Hz)
| Finding | Weber | Rinne (affected ear) |
|---|---|---|
| Normal | Central | Positive (AC > BC) |
| **Conductive loss** | **To affected ear** | **Negative (BC > AC)** |
| Sensorineural loss | **To normal ear** | Positive (both reduced) |

Causes: conductive (**wax**, otitis media, otosclerosis, perforation); sensorineural (presbycusis, noise, acoustic neuroma, Ménière, aminoglycosides).

> Weber to the bad ear + negative Rinne = conductive loss.', '{"0": "In sensorineural loss, Weber goes to the **good** ear and Rinne stays positive.\n\n**Would be correct if** Weber lateralised to the **left** with a positive right Rinne.", "1": "The findings are on the right side.\n\n**Would be correct if** Weber went to the **left** and Rinne were negative on the **left**.", "3": "Left sensorineural loss would send Weber to the right, but Rinne would be **positive** on the right.\n\n**Would be correct if** right Rinne were **positive** and the left ear had reduced hearing.", "4": "Weber should be central and Rinne positive if hearing were normal.\n\n**Would be correct if** Weber were **central** with positive Rinne on both sides."}'),
  ('PHS-0190', 'Physiology', 'Special senses', 'Ototoxicity', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'A patient on gentamicin for 3 weeks develops tinnitus, high-frequency hearing loss and imbalance. Which cells are damaged?', '["The tympanic membrane", "Ossicles", "Spiral ganglion cells only", "Auditory cortex", "Cochlear outer hair cells (base first) and vestibular hair cells"]', 0, 4, '**Aminoglycosides** enter hair cells through **mechanotransduction channels** and generate **reactive oxygen species**, killing **outer hair cells**, starting at the **base** (high frequencies). Gentamicin is especially **vestibulotoxic** (imbalance, oscillopsia); amikacin and neomycin more **cochleotoxic**. Damage is often **permanent**. Risk increases with high troughs, long courses, kidney impairment, loop diuretics and the **mitochondrial A1555G** mutation.

| Ototoxic drug | Notes |
|---|---|
| **Aminoglycosides** | Permanent; vestibular + cochlear |
| **Loop diuretics** (furosemide) | Stria vascularis; usually reversible |
| Cisplatin | Permanent, high frequency |
| **Aspirin** (high dose) | Tinnitus, reversible |
| Quinine | Cinchonism, tinnitus |

> Aminoglycosides kill outer hair cells from the base: high-frequency loss and imbalance.', '{"0": "The tympanic membrane is not damaged by drugs given systemically.\n\n**Would be correct if** the patient had a **perforation** after otitis media or trauma.", "1": "Ossicles are not affected by aminoglycosides.\n\n**Would be correct if** the patient had **otosclerosis** with stapes fixation.", "2": "Spiral ganglion loss can follow hair cell loss, but the primary target is the hair cells.\n\n**Would be correct if** the question asked about **auditory neuropathy**.", "3": "Cortical damage does not cause high-frequency loss and imbalance together.\n\n**Would be correct if** the patient had bilateral **temporal lobe** strokes (cortical deafness)."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0191', 'Physiology', 'Special senses', 'Semicircular canals and otoliths', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'Which vestibular structure detects angular (rotational) acceleration of the head, and which detects linear acceleration and head tilt?', '["Semicircular canals (cristae) detect rotation; utricle and saccule (maculae) detect linear acceleration and tilt", "Semicircular canals keep signalling during steady rotation at constant speed", "Cochlea detects rotation; saccule detects sound", "Saccule detects rotation; utricle detects sound", "Semicircular canals detect both rotation and gravity equally"]', 0, 0, '**Semicircular canals** (three, at right angles) contain endolymph. When the head **rotates**, the fluid lags, bending the **cupula** of the **crista ampullaris** and its hair cells: **angular acceleration**. The **utricle** (horizontal) and **saccule** (vertical) have **maculae** with **otoliths** (calcium carbonate crystals) on a gel layer; gravity and **linear acceleration** shift them, bending hair cells.

| Structure | Sensor | Detects |
|---|---|---|
| **Semicircular canals** | Crista ampullaris, cupula | **Angular acceleration** |
| **Utricle** | Macula with otoliths | **Horizontal linear acceleration**, tilt |
| **Saccule** | Macula with otoliths | **Vertical linear acceleration** (lifts) |

**BPPV**: otoliths loose in the **posterior semicircular canal** → brief vertigo with head turning (Dix-Hallpike test; Epley manoeuvre).

> Canals = rotation. Utricle and saccule = straight-line acceleration and gravity.', '{"1": "Canals respond to **changes** in rotation. During steady spinning the cupula returns to rest and firing returns to baseline, which is why stopping suddenly causes vertigo.\n\n**Would be correct if** the rotation were **starting or stopping** (angular acceleration).", "2": "The cochlea is for **hearing**, not rotation.\n\n**Would be correct if** the question asked which structure contains the **organ of Corti**.", "3": "The saccule senses vertical linear acceleration, and the utricle is vestibular, not auditory.\n\n**Would be correct if** the question asked which macula senses moving **up and down in a lift**.", "4": "Canals detect rotation; gravity is sensed by the otolith organs.\n\n**Would be correct if** the question asked about **rotation** only."}'),
  ('PHS-0192', 'Physiology', 'Special senses', 'Caloric testing', 'hard', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'In an unconscious patient with an intact brainstem, cold water is irrigated into the right ear. Which way do the eyes move?', '["Slow deviation towards the left ear", "Fast nystagmus towards the right ear", "No movement, because the patient is unconscious", "Pupils dilate without eye movement", "Slow deviation of both eyes towards the right (cold) ear, with no fast phase because the cortex is not working"]', 0, 4, 'Cold water cools the endolymph in the **horizontal canal**, making it sink and producing the same signal as turning the head **away** from that ear (less right vestibular firing). The **vestibulo-ocular reflex** drives a **slow deviation towards the cold ear**. In a **conscious** person, the cortex adds a corrective **fast phase** (nystagmus) **away** from the cold ear: **COWS** (Cold Opposite, Warm Same, named by the fast phase).

In an unconscious patient with an **intact brainstem**, only the slow tonic deviation towards the cold ear is seen. **No movement** suggests **brainstem death** (one of the brainstem death tests).

| Water | Conscious: fast phase | Coma with intact brainstem |
|---|---|---|
| **Cold** | **Away** from irrigated ear | Eyes deviate **towards** irrigated ear |
| Warm | Towards irrigated ear | Eyes deviate away |

> Cold water: eyes drift to the cold ear; in conscious people the fast phase beats away (COWS).', '{"0": "Cold water makes the eyes drift **towards** the irrigated ear, not away.\n\n**Would be correct if** **warm** water were used in a comatose patient with intact brainstem.", "1": "The fast phase needs the cortex. In a conscious person it would beat **away** from the cold ear.\n\n**Would be correct if** **warm** water were used in a **conscious** person (fast phase towards the warm ear).", "2": "With an intact brainstem, the vestibulo-ocular reflex still works in coma.\n\n**Would be correct if** the patient were **brainstem dead**.", "3": "Caloric testing moves the eyes, not the pupils.\n\n**Would be correct if** the question asked about the **pupillary light reflex** (CN II and III)."}'),
  ('PHS-0193', 'Physiology', 'Special senses', 'Taste pathways', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'A man with Bell palsy notices loss of taste on the front of the tongue on the same side. Which nerve normally carries taste from the anterior two-thirds of the tongue, and where do all taste fibres first synapse?', '["Glossopharyngeal nerve; nucleus ambiguus", "Lingual nerve (V3); trigeminal sensory nucleus", "Facial nerve (chorda tympani); nucleus tractus solitarius", "Hypoglossal nerve; hypoglossal nucleus", "Vagus nerve; dorsal motor nucleus"]', 2, 2, 'Taste from the **anterior two-thirds** of the tongue travels in the **chorda tympani** (**facial nerve VII**), which joins the lingual nerve. **Posterior third**: **glossopharyngeal (IX)**. **Epiglottis and pharynx**: **vagus (X)**. All synapse first in the **gustatory (rostral) part of the nucleus tractus solitarius**, then the **VPM thalamus**, then the gustatory cortex (insula and frontal operculum).

## Tongue nerves
| Region | Taste | General sensation | Motor |
|---|---|---|---|
| **Anterior 2/3** | **VII (chorda tympani)** | **V3 (lingual)** | XII |
| Posterior 1/3 | **IX** | IX | XII |
| Epiglottis | X | X | |

Taste receptors: **sweet, umami, bitter** use **G protein-coupled receptors** (gustducin); **salty** uses ENaC; **sour** uses H+ channels (OTOP1).

> Anterior taste: VII (chorda tympani). All taste: NTS → VPM.', '{"0": "IX carries taste from the **posterior third**, and nucleus ambiguus is a **motor** nucleus.\n\n**Would be correct if** the question asked about taste from the **posterior third**, which also goes to the NTS.", "1": "The lingual nerve carries **general sensation** (touch, pain) from the anterior two-thirds.\n\n**Would be correct if** the patient lost **touch and pain**, not taste, after a lower third molar extraction.", "3": "XII is **motor** to tongue muscles.\n\n**Would be correct if** the tongue **deviated** to one side on protrusion.", "4": "The vagus carries taste only from the epiglottis region; its dorsal motor nucleus is parasympathetic motor.\n\n**Would be correct if** the question asked about **parasympathetic** supply to the heart and gut."}'),
  ('PHS-0194', 'Physiology', 'Special senses', 'Olfaction', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'After a fall on the back of the head, a man cannot smell coffee and has clear fluid dripping from his nose. Which statement about olfaction fits?', '["Olfaction relays through the thalamus like other senses", "Olfactory receptor neurons cannot regenerate", "Smell is carried by the trigeminal nerve", "Olfactory receptors are ion channels opened directly by odorants", "Olfactory axons pass through the cribriform plate and can be sheared; receptors use Golf-cAMP signalling"]', 0, 4, '**Olfactory receptor neurons** are bipolar neurons in the nasal olfactory epithelium. Their axons pass through the **cribriform plate** to the **olfactory bulb**. Acceleration-deceleration injury (often a blow to the **back** of the head) can **shear** these fibres → **anosmia**. A cribriform fracture can also leak **CSF (rhinorrhoea)**.

Odorants bind **G protein-coupled receptors** (each neuron expresses one of ~400 types) → **Golf** → adenylyl cyclase → **cAMP** → cyclic nucleotide-gated cation channels open → depolarisation.

Unique features:
- **No thalamic relay** before the cortex (piriform cortex, amygdala, entorhinal cortex)
- Receptor neurons **regenerate** from basal stem cells (~every 30–60 days)

Anosmia causes: **head injury**, viral infection (including COVID-19), **Kallmann syndrome**, early **Parkinson** and **Alzheimer** disease.

> Smell: GPCR-cAMP; no thalamic relay; fibres shear at the cribriform plate.', '{"0": "Olfaction is the only sense that **does not** relay through the thalamus first.\n\n**Would be correct if** the question asked about **taste**, which relays through the VPM thalamus.", "1": "Olfactory neurons **do** regenerate from basal cells throughout life.\n\n**Would be correct if** the question asked about **CNS neurons** in general or **cochlear hair cells** in humans.", "2": "The trigeminal nerve senses irritants (ammonia, pepper), not true smell.\n\n**Would be correct if** the question asked why an anosmic patient can still detect **ammonia** fumes.", "3": "Olfactory receptors are **G protein-coupled**, not ion channels.\n\n**Would be correct if** the question asked about the **salt** taste receptor (ENaC), which is an ion channel."}'),
  ('PHS-0195', 'Physiology', 'Special senses', 'Colour blindness', 'easy', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'A boy cannot tell red from green. His maternal grandfather had the same problem. What is the most likely defect and inheritance?', '["Missing rods; autosomal dominant", "Defective S (blue) cones; X-linked recessive", "Vitamin A deficiency; acquired", "Defective M or L cone opsin genes; X-linked recessive", "Optic nerve damage; mitochondrial"]', 3, 3, '**Red-green colour blindness** is caused by abnormal or missing **L (red)** or **M (green)** cone opsin genes, which lie on the **X chromosome**. It is **X-linked recessive**: affects about **8% of males** and very few females, passed from carrier mothers (here from grandfather → mother → son).

| Type | Cone affected | Gene location | Inheritance |
|---|---|---|---|
| **Protan** (red) | L | **X** | X-linked recessive |
| **Deutan** (green, most common) | M | **X** | X-linked recessive |
| Tritan (blue) | S | Chromosome 7 | Autosomal dominant |

Tested with **Ishihara plates**.

> Red-green colour blindness: X-linked cone opsin defect, mostly in boys.', '{"0": "Rods give dim-light vision, not colour.\n\n**Would be correct if** the patient had **retinitis pigmentosa** with night blindness and tunnel vision.", "1": "Blue (S) cone genes are on chromosome 7, and tritan defects are autosomal and rare.\n\n**Would be correct if** the patient confused **blue and yellow**.", "2": "Vitamin A deficiency causes **night blindness** and xerophthalmia.\n\n**Would be correct if** the child had **night blindness** with Bitot spots.", "4": "Mitochondrial optic neuropathy (Leber) causes **central vision loss** in young men.\n\n**Would be correct if** a young man had sudden **painless bilateral central vision loss**."}'),
  ('PHS-0196', 'Physiology', 'Special senses', 'Pupillary light reflex and RAPD', 'hard', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'In the swinging flashlight test, both pupils constrict when light is shone into the left eye, but both dilate when the light swings to the right eye. Where is the lesion?', '["Right oculomotor nerve (efferent defect)", "Right optic nerve (afferent defect)", "Left optic nerve", "Left oculomotor nerve", "Edinger-Westphal nuclei on both sides"]', 1, 1, 'A **relative afferent pupillary defect (Marcus Gunn pupil)** means less light signal reaches the brainstem from one eye. When light moves to the damaged eye, the **pretectal nuclei** receive a weaker input than a moment before, so **both pupils dilate** (the consensual response is intact). Here the right eye is the weak input: **right optic nerve** (e.g. optic neuritis in MS) or severe retinal disease.

```flow
Light → retina → optic nerve (afferent)
Pretectal nucleus → both Edinger-Westphal nuclei
CN III parasympathetic (efferent) → ciliary ganglion → sphincter pupillae
Afferent lesion: both pupils respond less to light in the bad eye
Efferent lesion: only the affected pupil fails, whichever eye is lit
```

| Lesion | Finding |
|---|---|
| **Optic nerve (afferent)** | **RAPD**: both pupils dilate when light swings to the bad eye |
| **CN III (efferent)** | Affected pupil **dilated** and does not constrict; other pupil normal |

> Both pupils dilate when light hits the bad eye = afferent (optic nerve) defect.', '{"0": "A right CN III lesion leaves the **right pupil dilated** and unreactive, whichever eye is lit; the left still constricts.\n\n**Would be correct if** the right pupil stayed **fixed and dilated** with ptosis and a ''down and out'' eye.", "2": "The response is poor when light is in the **right** eye, so the right afferent pathway is affected.\n\n**Would be correct if** both pupils dilated when the light swung to the **left** eye.", "3": "A left CN III lesion would leave the left pupil large and unreactive.\n\n**Would be correct if** the **left** pupil failed to constrict with light in either eye.", "4": "Bilateral Edinger-Westphal lesions would make both pupils unreactive to light in either eye.\n\n**Would be correct if** **neither** pupil constricted to light from either side."}'),
  ('PHS-0197', 'Physiology', 'Special senses', 'Ménière disease', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'A 45-year-old has attacks lasting hours of rotatory vertigo, roaring tinnitus, aural fullness and fluctuating low-frequency hearing loss in one ear. What is the underlying problem?', '["Excess endolymph (endolymphatic hydrops)", "Loose otoconia in the posterior semicircular canal", "Viral inflammation of the vestibular nerve", "Tumour of the vestibular Schwann cells", "Fixation of the stapes footplate"]', 0, 0, '**Ménière disease** is caused by **endolymphatic hydrops**: too much endolymph (poor absorption by the endolymphatic sac) distends the membranous labyrinth. Attacks of **vertigo (20 min to hours)**, **tinnitus**, **aural fullness** and **fluctuating sensorineural hearing loss**, low frequencies first (apex).

## Causes of vertigo
| Condition | Duration | Hearing | Key feature |
|---|---|---|---|
| **BPPV** | **Seconds**, with head turning | Normal | Dix-Hallpike; Epley |
| Vestibular neuritis | **Days** | **Normal** | After viral illness |
| Labyrinthitis | Days | **Lost** | |
| **Ménière** | **Hours**, recurrent | **Fluctuating low-frequency loss** | Fullness, tinnitus |
| Acoustic neuroma | Slow imbalance | **Unilateral progressive** | CN V, VII signs |

Treatment: low salt, betahistine, diuretics; prochlorperazine for attacks.

> Vertigo for hours + tinnitus + fullness + low-tone loss = Ménière (endolymphatic hydrops).', '{"1": "Loose otoconia cause **BPPV**, with seconds-long vertigo and normal hearing.\n\n**Would be correct if** vertigo lasted **seconds** on rolling over in bed.", "2": "Vestibular neuritis causes **days** of continuous vertigo with **normal hearing**.\n\n**Would be correct if** vertigo followed a cold and lasted **days** without hearing loss.", "3": "A vestibular schwannoma causes slowly progressive **unilateral** hearing loss and imbalance rather than episodic attacks.\n\n**Would be correct if** the patient had **progressive** one-sided hearing loss with a reduced corneal reflex.", "4": "Stapes fixation (otosclerosis) causes **conductive** loss without vertigo attacks.\n\n**Would be correct if** a young woman had progressive **conductive** loss worse in pregnancy."}'),
  ('PHS-0198', 'Physiology', 'Special senses', 'Visual pathway processing: ganglion cells', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'Which retinal cells generate action potentials that travel in the optic nerve?', '["Rods and cones", "Ganglion cells", "Bipolar cells", "Horizontal cells", "Amacrine cells only"]', 1, 1, 'In the retina, **photoreceptors**, **bipolar**, **horizontal** cells and most **amacrine** cells use **graded potentials**. **Ganglion cells** are the first cells to fire **action potentials**, and their axons form the **optic nerve**.

```flow
Photoreceptors (graded, hyperpolarise to light)
Bipolar cells (graded; ON and OFF types)
Horizontal cells (lateral inhibition, surround)
Amacrine cells (timing, motion)
Ganglion cells (action potentials) → optic nerve → LGN → V1
```

| Cell | Signal | Role |
|---|---|---|
| Photoreceptors | Graded | Transduction |
| Bipolar | Graded | Direct path, ON/OFF |
| Horizontal | Graded | **Centre-surround** contrast |
| Amacrine | Mostly graded | Motion, timing |
| **Ganglion** | **Action potentials** | **Output via optic nerve** |

Glaucoma damages **ganglion cell axons** (optic disc cupping).

> Ganglion cells are the retina''s only output neurons that fire action potentials.', '{"0": "Rods and cones use **graded** potentials, not action potentials.\n\n**Would be correct if** the question asked which cells **transduce light**.", "2": "Bipolar cells relay signals with **graded** potentials.\n\n**Would be correct if** the question asked which cells connect **photoreceptors to ganglion cells**.", "3": "Horizontal cells provide **lateral inhibition**.\n\n**Would be correct if** the question asked what creates the **surround** of a ganglion cell''s receptive field.", "4": "Some amacrine cells spike, but they do not form the optic nerve.\n\n**Would be correct if** the question asked which cells help detect **motion direction**."}'),
  ('PHS-0199', 'Physiology', 'Special senses', 'Visual cortex and colour/motion areas', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'After a stroke, a patient can see objects but cannot perceive motion: a pouring stream of tea looks frozen. Which cortical area is damaged?', '["Primary visual cortex V1 on both sides", "Area V4 (colour)", "Fusiform face area", "Area V5 (MT), at the temporo-occipital junction", "Frontal eye field"]', 3, 3, 'Visual information splits into two streams after V1:
- **Dorsal ("where/how") stream** to the parietal lobe: **motion** (**V5/MT**) and spatial position
- **Ventral ("what") stream** to the temporal lobe: **colour (V4)**, **form** and **faces (fusiform)**

Damage to **V5** causes **akinetopsia** (motion blindness).

| Area | Function | Lesion |
|---|---|---|
| V1 (calcarine) | Primary vision | Contralateral **homonymous hemianopia** (macular sparing with PCA stroke) |
| **V4** | Colour | **Cerebral achromatopsia** |
| **V5/MT** | **Motion** | **Akinetopsia** |
| Fusiform gyrus | Faces | **Prosopagnosia** |
| Frontal eye field | Voluntary saccades | Eyes deviate **towards** the lesion |

> Motion blindness = V5 (MT).', '{"0": "Bilateral V1 damage causes **cortical blindness**, not selective motion loss.\n\n**Would be correct if** the patient were **blind** but denied it (Anton syndrome).", "1": "V4 damage causes **loss of colour** vision (achromatopsia).\n\n**Would be correct if** the patient saw the world in **shades of grey**.", "2": "The fusiform face area recognises **faces**.\n\n**Would be correct if** the patient could not recognise **familiar faces** (prosopagnosia).", "4": "The frontal eye field controls voluntary saccades.\n\n**Would be correct if** both eyes **deviated** towards the side of a frontal lesion."}'),
  ('PHS-0200', 'Physiology', 'Special senses', 'Dark adaptation', 'easy', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Ganong Review of Medical Physiology', 'A person walks from bright sunlight into a dark cinema. At first he can see almost nothing, but over 20–30 minutes his vision improves greatly. What mainly explains the slow part of this improvement?', '["Constriction of the pupils", "Bleaching of cone photopigments", "Increased cGMP breakdown in rods", "Regeneration of rhodopsin in rods", "Contraction of the ciliary muscle"]', 3, 3, 'Bright light **bleaches** photopigments. In the dark, **rhodopsin regenerates** (all-trans retinal is recycled to 11-cis retinal through the retinal pigment epithelium). **Cones** recover within about **5–10 minutes**, but rods are more sensitive and take **20–30 minutes** to recover fully. The **pupil dilates** quickly but adds only a small part.

| Change in the dark | Speed | Contribution |
|---|---|---|
| Pupil dilation | Seconds | Small |
| Cone adaptation | ~5–10 min | First phase |
| **Rhodopsin regeneration (rods)** | **~20–30 min** | **Large; rod-cone break then rod phase** |
| Neural adaptation | Fast | Some |

**Vitamin A deficiency** slows rhodopsin regeneration → **night blindness**.

> Slow dark adaptation = rods regenerating rhodopsin.', '{"0": "Pupils **dilate** in the dark; constriction would reduce light.\n\n**Would be correct if** the question asked about moving into **bright light** (light adaptation).", "1": "Cone pigment bleaching happens in bright light; cones recover fast and are not responsible for the slow phase.\n\n**Would be correct if** the question asked about **light adaptation** reducing sensitivity in sunlight.", "2": "More cGMP breakdown happens in **light**, not in the dark.\n\n**Would be correct if** the question asked what happens in rods **when light strikes** them.", "4": "Ciliary contraction is for **near focus**, not adaptation to darkness.\n\n**Would be correct if** the question asked about **accommodation** for reading."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Special senses'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0181' AND 'PHS-0200';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 200) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 200);
