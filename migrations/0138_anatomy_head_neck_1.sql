-- PGET Paper I and FCPS Part 1: Anatomy, Head and neck, 20 questions (ANA-0101 to ANA-0120).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0101', 'Anatomy', 'Head and neck', 'Extradural haematoma', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A boy is hit on the side of the head by a cricket ball. He is knocked out briefly, wakes and talks normally, then an hour later becomes drowsy with a dilated pupil on the same side. A CT scan shows a lens-shaped (biconvex) bleed. Which vessel has torn?', '["Bridging (superior cerebral) veins entering the superior sagittal sinus", "Berry aneurysm on the circle of Willis", "Middle meningeal artery, under the pterion", "Lenticulostriate arteries in the internal capsule", "Sigmoid sinus behind the mastoid"]', 2, 2, 'A blow to the **pterion** (where frontal, parietal, temporal and sphenoid bones meet, the thinnest part of the side of the skull) can fracture the bone and tear the **anterior branch of the middle meningeal artery**, which runs in a groove on its inner surface. Arterial blood strips the dura off the skull: an **extradural (epidural) haematoma**.

## Classic course: the lucid interval
```flow
Blow to the temple: brief loss of consciousness
Wakes and talks (lucid interval)
Arterial blood collects between skull and dura
Haematoma enlarges, temporal lobe pushed down (uncal herniation)
Oculomotor nerve stretched: dilated pupil on the same side
Coma; needs urgent surgery (burr hole or craniotomy)
```

## The three common bleeds
| Bleed | Vessel | CT shape | Typical patient |
|---|---|---|---|
| **Extradural** | **Middle meningeal artery** | **Biconvex (lens)**, does not cross suture lines | Young, blow to the temple, lucid interval |
| Subdural | Bridging veins | **Crescent**, crosses sutures | Elderly, alcoholics, shaken babies; slow onset |
| Subarachnoid | Berry aneurysm | Blood in the cisterns and sulci | Sudden ''worst headache of my life'' |

> Pterion fracture + lucid interval + lens-shaped bleed = middle meningeal artery.', '{"0": "Bridging veins bleed into the **subdural** space, giving a **crescent-shaped** collection that often builds up slowly.\n\n**Would be correct if** an **elderly** man on aspirin became gradually confused over weeks after a minor fall, with a crescent-shaped bleed on CT.", "1": "A burst berry aneurysm bleeds into the **subarachnoid** space, giving a sudden, severe headache and neck stiffness, usually without injury.\n\n**Would be correct if** the patient had a **sudden ''thunderclap'' headache** while lifting, with blood in the basal cisterns.", "3": "Lenticulostriate arteries cause **hypertensive bleeds** deep in the brain (internal capsule, basal ganglia), giving a stroke.\n\n**Would be correct if** a patient with long-standing **high blood pressure** suddenly developed weakness of one side of the body.", "4": "The sigmoid sinus is venous and lies at the back of the skull. A tear there is uncommon and is not linked to a blow over the temple.\n\n**Would be correct if** the question asked which sinus may become infected (thrombosed) from **mastoiditis**."}'),
  ('ANA-0102', 'Anatomy', 'Head and neck', 'Danger area of the face', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A young man squeezes a boil on the side of his nose. Three days later he has a high fever, severe headache, swelling of both eyelids and double vision. How did the infection reach the brain?', '["Facial artery, through the ophthalmic artery, to the internal carotid", "Lymph vessels of the face to the submandibular nodes and then to the brain", "Maxillary sinus, through its ostium, to the anterior cranial fossa", "Retropharyngeal space down to the mediastinum", "Facial vein, through the superior ophthalmic vein, to the cavernous sinus"]', 0, 4, 'The **facial vein** has **no valves**. It connects with the **superior ophthalmic vein** at the medial corner of the eye, and the ophthalmic vein drains into the **cavernous sinus**. Infection from the **''danger triangle''** (upper lip and side of the nose) can spread backwards and cause **cavernous sinus thrombosis**.

## Route of spread
```flow
Infected boil on the nose or upper lip
Facial vein (no valves, blood can flow backwards)
Angular vein at the medial corner of the eye
Superior ophthalmic vein (also via deep facial vein and pterygoid plexus)
Cavernous sinus
Infection can cross to the opposite cavernous sinus through the intercavernous sinuses
```

## Cavernous sinus thrombosis: signs and their anatomy
| Sign | Reason |
|---|---|
| Swollen eyelids, bulging eye, red conjunctiva | Venous blockage of the orbit |
| **Double vision**, eye cannot move | **III, IV, VI** in the sinus (VI is often first) |
| Numbness of forehead and cheek | **V1 and V2** in the lateral wall |
| Both eyes affected | Spread across the intercavernous sinuses |

> The danger triangle drains through valveless veins into the cavernous sinus.', '{"0": "Infection spreads through **veins**, not arteries. Arterial blood flows **away** from the heart, out to the face.\n\n**Would be correct if** the question asked which artery gives the branches that supply the **orbit and eye**: the ophthalmic artery from the internal carotid.", "1": "Face lymph drains to the submandibular and preauricular nodes, then to the deep cervical nodes. Lymph does not drain into the brain.\n\n**Would be correct if** the question asked where **swollen nodes** would be felt after an infection of the nose.", "2": "The maxillary sinus drains into the middle meatus of the nose. Spread of infection into the skull from sinuses is usually from the **frontal or ethmoid** sinuses.\n\n**Would be correct if** the question asked how **frontal sinusitis** can lead to a brain abscess.", "3": "The retropharyngeal space spreads infection from the **throat** down to the mediastinum, not from the face to the brain.\n\n**Would be correct if** a child with a **retropharyngeal abscess** developed mediastinitis."}'),
  ('ANA-0103', 'Anatomy', 'Head and neck', 'Bell''s palsy', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A man wakes with his right face drooping. He cannot close his right eye or wrinkle his right forehead, sounds are painfully loud in his right ear, and food tastes odd on the front of his tongue. Tear production is normal. Where is the facial nerve lesion most likely to be?', '["In the facial canal, between the geniculate ganglion and the branch to stapedius", "In the parotid gland, after the nerve leaves the stylomastoid foramen", "In the internal auditory meatus, before the geniculate ganglion", "In the motor cortex of the left hemisphere", "In the chorda tympani only, as it crosses the middle ear"]', 0, 0, 'The facial nerve gives off its branches **in order** as it passes through the skull. The pattern of what is lost tells you **where** the lesion is. Here, tears are normal (greater petrosal spared) but stapedius and taste are lost, so the lesion lies **below the geniculate ganglion** and **above the nerve to stapedius**.

## Branches of the facial nerve, top to bottom
```flow
Internal acoustic meatus (with VIII)
Geniculate ganglion → greater petrosal nerve: tears (lacrimal gland), nasal and palatal glands
Facial canal → nerve to stapedius: damps loud sounds
Facial canal → chorda tympani: taste on the front two-thirds of the tongue; submandibular and sublingual saliva
Stylomastoid foramen → posterior auricular, nerves to digastric (posterior belly) and stylohyoid
Parotid gland → 5 branches to the muscles of facial expression (temporal, zygomatic, buccal, marginal mandibular, cervical)
```

## Locating the lesion
| Lesion level | Face weak | Hyperacusis | Taste lost | Dry eye |
|---|---|---|---|---|
| Internal acoustic meatus / above geniculate | Yes | Yes | Yes | **Yes** (+ deafness if VIII hit) |
| **Below geniculate, above stapedius** | **Yes** | **Yes** | **Yes** | **No** |
| Below stapedius, above chorda | Yes | No | Yes | No |
| **Stylomastoid foramen or parotid** | Yes | No | No | No |

## Upper vs lower motor neuron
- **Lower motor neuron** (Bell''s palsy): the **whole half** of the face is weak, including the forehead.
- **Upper motor neuron** (stroke): the **forehead is spared**, because the upper face has cortical supply from both sides.

> Read the branches like a map: tears, stapedius, taste, face.', '{"1": "A lesion in the parotid or at the stylomastoid foramen weakens the face but **spares** hearing and taste, because stapedius and chorda tympani branches have already left.\n\n**Would be correct if** the facial weakness followed **parotid surgery** with normal taste and hearing.", "2": "A lesion in the internal acoustic meatus also damages the **greater petrosal nerve** (dry eye) and often the **vestibulocochlear nerve** (deafness, vertigo).\n\n**Would be correct if** the patient also had a **dry eye and hearing loss**, as with an acoustic neuroma.", "3": "A cortical (upper motor neuron) lesion spares the **forehead**, and does not affect hearing or taste.\n\n**Would be correct if** the patient could **wrinkle the forehead** but had a drooping lower face after a stroke.", "4": "A chorda tympani lesion alone causes loss of taste on the front two-thirds of the tongue and less saliva, with **no facial weakness**.\n\n**Would be correct if** the only problem were **altered taste** after middle ear surgery."}'),
  ('ANA-0104', 'Anatomy', 'Head and neck', 'Parotid gland and Frey''s syndrome', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'Some months after removal of a parotid tumour, a woman notices that the skin in front of her ear becomes red and sweaty whenever she eats. Which nerve''s fibres have regrown into the wrong target?', '["Great auricular nerve", "Facial nerve (motor fibres to facial muscles)", "Chorda tympani", "Auriculotemporal nerve (parasympathetic secretomotor fibres to the parotid)", "Lesser petrosal nerve to the submandibular gland"]', 3, 3, 'This is **Frey''s syndrome (gustatory sweating)**. The **auriculotemporal nerve** carries **parasympathetic** fibres to the **parotid gland**. When it is cut in parotid surgery, the fibres regrow into the **sweat glands and blood vessels of the overlying skin**. Now the signal to make saliva makes the skin sweat and flush.

## Parasympathetic pathway to the parotid
```flow
Inferior salivatory nucleus (medulla)
Glossopharyngeal nerve (IX)
Tympanic branch → tympanic plexus in the middle ear
Lesser petrosal nerve
Otic ganglion (synapse)
Auriculotemporal nerve (branch of V3) carries the fibres
Parotid gland: watery saliva
```

## Structures inside the parotid, deep to superficial
| Depth | Structure |
|---|---|
| Deepest | External carotid artery (divides into maxillary and superficial temporal) |
| Middle | Retromandibular vein |
| **Most superficial** | **Facial nerve** and its 5 branches |

> Parotid surgery + sweating on eating = Frey''s syndrome (auriculotemporal nerve).', '{"0": "The great auricular nerve (C2, C3) supplies the **skin over the parotid** and the ear lobe. Its injury causes **numbness** of the ear lobe, a common minor result of parotid surgery.\n\n**Would be correct if** the patient had **numbness of the ear lobe** after the operation.", "1": "The facial nerve passes through the parotid but does **not** supply it. Injury causes facial weakness, not sweating.\n\n**Would be correct if** the patient could not **close her eye or smile** on that side after surgery.", "2": "The chorda tympani carries parasympathetic fibres to the **submandibular and sublingual** glands and taste from the front of the tongue.\n\n**Would be correct if** the question asked about loss of taste and saliva from the **submandibular** gland.", "4": "The lesser petrosal nerve does carry the parotid fibres, but it goes to the **otic** ganglion for the **parotid**, not to the submandibular gland, and it lies inside the skull, away from the surgery.\n\n**Would be correct if** the question asked which nerve carries parotid fibres from the **tympanic plexus to the otic ganglion**."}'),
  ('ANA-0105', 'Anatomy', 'Head and neck', 'Nerves at risk in thyroidectomy', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'After removal of the thyroid gland, a singer''s voice tires easily and she cannot reach high notes, although her vocal cords move normally on laryngoscopy. Which nerve was injured, and what is its relation to the thyroid?', '["Recurrent laryngeal nerve, running with the inferior thyroid artery", "Internal laryngeal nerve, piercing the thyrohyoid membrane", "External laryngeal nerve, running with the superior thyroid artery", "Ansa cervicalis, on the carotid sheath", "Hypoglossal nerve, above the hyoid bone"]', 2, 2, 'The **external laryngeal nerve** supplies the **cricothyroid** muscle, which **tilts the thyroid cartilage forward** and **tightens the vocal cords** to raise pitch. It runs close to the **superior thyroid artery** and can be caught when that artery is tied.

## Nerves at risk in thyroid surgery
| Nerve | Close to | Supplies | Result of injury |
|---|---|---|---|
| **External laryngeal** | **Superior thyroid artery** (tie the artery close to the gland) | **Cricothyroid** | **Weak, tired voice; loss of high pitch** |
| **Recurrent laryngeal** | **Inferior thyroid artery** (in the tracheo-oesophageal groove) | All other intrinsic laryngeal muscles; sensation **below** the cords | One side: **hoarse voice**; both sides: **stridor and airway obstruction** |
| Internal laryngeal | Thyrohyoid membrane (away from the gland) | Sensation **above** the cords | Loss of cough reflex, aspiration |

## Laryngeal nerves from the vagus
```flow
Vagus nerve
? Branches | Superior laryngeal nerve → internal (sensory above the cords) and external (motor to cricothyroid) | Recurrent laryngeal nerve → all other intrinsic muscles; sensory below the cords
```

> Superior thyroid artery: external laryngeal nerve (pitch). Inferior thyroid artery: recurrent laryngeal nerve (hoarseness).', '{"0": "Recurrent laryngeal injury paralyses the vocal cord on that side, which would be **seen not moving** on laryngoscopy, with a **hoarse** voice.\n\n**Would be correct if** laryngoscopy showed a **fixed vocal cord** and the patient had a hoarse, breathy voice.", "1": "The internal laryngeal nerve is sensory. Injury causes loss of feeling **above the vocal cords** and **choking on fluids**, not loss of pitch.\n\n**Would be correct if** the patient **coughed and choked** when drinking because the larynx above the cords was numb.", "3": "The ansa cervicalis supplies the **strap muscles** (infrahyoid muscles). Its loss has little effect on the voice.\n\n**Would be correct if** the question asked which nerve is sometimes **cut on purpose** when strap muscles are divided for access to a large goitre.", "4": "The hypoglossal nerve supplies the **tongue** and lies above the hyoid, away from the thyroid.\n\n**Would be correct if** the patient''s **tongue deviated** to one side after neck surgery above the hyoid."}'),
  ('ANA-0106', 'Anatomy', 'Head and neck', 'Hypocalcaemia after thyroidectomy', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'Two days after a total thyroidectomy, a woman has tingling around her mouth and in her fingers, and her hand goes into spasm when a blood pressure cuff is inflated on her arm. What is the most likely cause?', '["Injury to both recurrent laryngeal nerves", "Removal of, or damage to the blood supply of, the parathyroid glands", "Too much thyroid hormone released during surgery", "Injury to the external laryngeal nerve", "Damage to the thoracic duct in the left side of the neck"]', 1, 1, 'The **parathyroid glands** sit on the **back of the thyroid lobes**. They may be removed by accident or lose their blood supply (mainly the **inferior thyroid artery**) during thyroidectomy. Less **parathyroid hormone (PTH)** means a low blood calcium.

## Why low calcium causes spasm
```flow
Parathyroids removed or bruised
PTH falls
Less calcium released from bone, less absorbed from gut, more lost in urine
Blood calcium falls
Nerves become over-excitable
? Signs | Tingling around the mouth and in the fingers | Trousseau''s sign: carpal spasm when a cuff is inflated | Chvostek''s sign: facial twitch when the facial nerve is tapped in front of the ear | Severe: tetany, laryngospasm, seizures
```

## The parathyroid glands
| Feature | Superior pair | Inferior pair |
|---|---|---|
| Develops from | **4th** pharyngeal pouch | **3rd** pharyngeal pouch (with the thymus) |
| Position | More constant, at the back of the upper thyroid | More variable; may be low, even in the mediastinum |
| Blood supply | Mostly **inferior thyroid artery** (both pairs) | Inferior thyroid artery |

> Tingling and carpal spasm after thyroidectomy = low calcium from parathyroid damage.', '{"0": "Both recurrent nerves injured causes **stridor and breathing difficulty** (both cords near the midline), not tingling and spasm of the hand.\n\n**Would be correct if** the patient had **noisy breathing and could not speak** right after the tube was removed.", "2": "Release of thyroid hormone can cause a **thyroid storm**: fever, fast heart, agitation. It does not cause tetany.\n\n**Would be correct if** the patient had **high fever, a fast irregular pulse and agitation** soon after surgery for an overactive thyroid.", "3": "External laryngeal injury weakens the **cricothyroid**, causing loss of high pitch and a tired voice.\n\n**Would be correct if** a singer **could not reach high notes** after the operation.", "4": "Thoracic duct injury leaks **chyle** (milky fluid) into the wound or chest. It does not lower calcium.\n\n**Would be correct if** **milky fluid** drained from the wound after left-sided neck surgery."}'),
  ('ANA-0107', 'Anatomy', 'Head and neck', 'Thyroglossal duct cyst', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A 10-year-old girl has a smooth, painless midline swelling just below the hyoid bone. It moves upwards when she sticks out her tongue. What is it, and why does it move with the tongue?', '["Thyroglossal duct cyst; it is tied to the foramen caecum of the tongue by the remains of the duct", "Branchial cyst; it is attached to the sternocleidomastoid", "Dermoid cyst; it is attached to the skin", "Thyroid adenoma; the thyroid moves with the tongue", "Enlarged submental lymph node; it is attached to the mylohyoid"]', 0, 0, 'The thyroid develops from the **floor of the pharynx** at the **foramen caecum** (back of the tongue) and moves down the neck, leaving behind the **thyroglossal duct**. If part of the duct stays open, a **cyst** forms in the **midline**, most often just **below the hyoid**. It stays tied to the tongue, so it **rises on sticking out the tongue**.

## Path of thyroid descent
```flow
Foramen caecum (junction of front two-thirds and back third of tongue)
Down in front of (or through) the body of the hyoid bone
Down in front of the larynx
Thyroid comes to rest in front of the 2nd to 4th tracheal rings
The duct normally disappears; a remnant may form a cyst, a pyramidal lobe, or ectopic (lingual) thyroid
```

## Neck lumps: quick guide
| Lump | Position | Moves with |
|---|---|---|
| **Thyroglossal cyst** | **Midline**, near the hyoid | **Swallowing and tongue protrusion** |
| Thyroid nodule or goitre | Front of neck, lower | **Swallowing only** (inside the pretracheal fascia) |
| Branchial cyst | **Front border of sternocleidomastoid**, upper third | Neither |
| Dermoid cyst | Midline, often under the chin | Neither (attached to skin) |

## Surgery: Sistrunk operation
Remove the cyst, its tract and the **middle part of the hyoid bone**, or it comes back.

> Midline lump that rises when the tongue is put out: thyroglossal cyst.', '{"1": "A branchial cyst lies at the **front border of the sternocleidomastoid**, to the side, not in the midline. It does not move with the tongue.\n\n**Would be correct if** a young adult had a smooth swelling at the **front edge of the upper sternocleidomastoid**.", "2": "A dermoid cyst lies in the midline but does **not** move on tongue protrusion.\n\n**Would be correct if** the midline lump was **under the chin** and did not move with swallowing or the tongue.", "3": "A thyroid swelling moves with **swallowing**, because the gland is enclosed in pretracheal fascia attached to the larynx, but it does **not** move with tongue protrusion.\n\n**Would be correct if** the lump moved on **swallowing only** and sat low in the neck.", "4": "Lymph nodes are not attached to the tongue and do not move on protrusion.\n\n**Would be correct if** the lump was **under the chin** with an infection of the lower lip or tip of the tongue."}'),
  ('ANA-0108', 'Anatomy', 'Head and neck', 'Emergency airway: cricothyrotomy', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A man has severe swelling of the upper airway from an allergic reaction, and a tube cannot be passed through the mouth. A doctor makes an emergency opening into the airway through a membrane felt in the midline of the neck, just below the thyroid cartilage. Which membrane is it?', '["Thyrohyoid membrane", "Membrane between the 3rd and 4th tracheal rings", "Cricothyroid membrane (ligament)", "Cricotracheal ligament", "Quadrangular membrane"]', 2, 2, 'The **cricothyroid membrane** lies between the **lower border of the thyroid cartilage** and the **upper border of the cricoid cartilage**. It is close to the skin, has **few blood vessels**, and lies **below the vocal cords**, so cutting here bypasses the blockage.

## Finding it
```flow
Run a finger down the midline from the chin
Hyoid bone
Thyroid cartilage (Adam''s apple, laryngeal prominence)
Soft dip just below: cricothyroid membrane (cut here)
Firm ring below: cricoid cartilage
Trachea
```

## Cricothyrotomy vs tracheostomy
| Feature | **Cricothyrotomy** | Tracheostomy |
|---|---|---|
| Where | Cricothyroid membrane | 2nd to 4th tracheal rings |
| When | **Emergency** (''can''t intubate, can''t oxygenate'') | Planned, longer-term airway |
| Speed | Fast | Slower |
| Structures at risk | Small cricothyroid arteries | **Thyroid isthmus**, inferior thyroid veins, thyroidea ima artery, brachiocephalic vessels in children |

> Below the Adam''s apple, above the cricoid: cut the cricothyroid membrane.', '{"0": "The thyrohyoid membrane lies **above** the thyroid cartilage, at the level of or above the vocal cords. Opening here (superior laryngotomy) would be above the blockage.\n\n**Would be correct if** the question asked which membrane is pierced by the **internal laryngeal nerve** and superior laryngeal artery.", "1": "This is the site of a **tracheostomy**, a slower, planned operation in which the **thyroid isthmus** may need to be divided.\n\n**Would be correct if** the patient needed a **long-term** airway after prolonged ventilation.", "3": "The cricotracheal ligament joins the cricoid to the first tracheal ring. It is not the usual emergency site.\n\n**Would be correct if** the question asked which ligament joins the **cricoid cartilage to the trachea**.", "4": "The quadrangular membrane lies inside the larynx, forming the **vestibular folds** (false cords). It cannot be reached from the front of the neck.\n\n**Would be correct if** the question asked which membrane forms the **false vocal cords** at its lower edge."}'),
  ('ANA-0109', 'Anatomy', 'Head and neck', 'Accessory nerve in the posterior triangle', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'After a lymph node biopsy in the posterior triangle of the neck, a man cannot shrug his shoulder on that side and cannot raise his arm fully above his head. Turning the head against resistance is normal. Which nerve was injured, and where?', '["Long thoracic nerve, behind the brachial plexus", "Spinal accessory nerve, before it enters sternocleidomastoid", "Suprascapular nerve, above the clavicle", "Dorsal scapular nerve, in levator scapulae", "Spinal accessory nerve, crossing the posterior triangle to trapezius"]', 0, 4, 'The **spinal accessory nerve (XI)** supplies **sternocleidomastoid** first, then crosses the **posterior triangle** very superficially (just under the investing fascia) to reach **trapezius**. It is easy to cut in a lymph node biopsy here. Because sternocleidomastoid was supplied **before** the injury, head turning is normal.

## Course of the accessory nerve
```flow
Leaves the skull through the jugular foramen
Supplies sternocleidomastoid (enters its deep surface)
Comes out at the back border of sternocleidomastoid, about a third of the way down
Crosses the posterior triangle superficially (danger zone for biopsies)
Supplies trapezius
```

## What trapezius does
| Fibres | Action | Loss gives |
|---|---|---|
| Upper | **Shrugging** (elevates the scapula) | Drooping shoulder, weak shrug |
| Upper + lower, with serratus anterior | **Rotates the scapula** to raise the arm above 90° | Cannot fully raise the arm overhead |
| Middle | Pulls the scapula back | Mild winging |

## Level of injury
| Injury site | Sternocleidomastoid | Trapezius |
|---|---|---|
| Jugular foramen or upper neck | Weak | Weak |
| **Posterior triangle** | **Normal** | **Weak** |

> Biopsy in the posterior triangle, weak shrug, normal head turning: XI cut after sternocleidomastoid.', '{"0": "The long thoracic nerve supplies **serratus anterior**. Injury causes **winging of the scapula** when pushing against a wall, but shrugging is normal.\n\n**Would be correct if** the patient''s scapula **stuck out like a wing** when pushing forward, after a mastectomy with axillary clearance.", "1": "The nerve is right, but an injury **before** it enters sternocleidomastoid would also weaken **head turning**, which is normal here.\n\n**Would be correct if** both **shrugging and turning the head** to the opposite side were weak.", "2": "The suprascapular nerve supplies **supraspinatus and infraspinatus**. Injury weakens the start of abduction and lateral rotation, not shrugging.\n\n**Would be correct if** the patient had weak **start of abduction** and **lateral rotation** with wasting above and below the spine of the scapula.", "3": "The dorsal scapular nerve supplies **rhomboids and levator scapulae**. Injury causes mild weakness pulling the scapula back, not loss of shrug or overhead reach.\n\n**Would be correct if** the patient had weak **retraction** of the scapula with its medial border slightly lifted."}'),
  ('ANA-0110', 'Anatomy', 'Head and neck', 'Hypoglossal nerve', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A man with a tumour at the base of the skull is asked to stick out his tongue. It deviates to the right, and the right half of the tongue is wasted and shows fine twitching. Which nerve is damaged?', '["Left hypoglossal nerve", "Right hypoglossal nerve", "Right lingual nerve", "Right glossopharyngeal nerve", "Left corticobulbar fibres to the hypoglossal nucleus"]', 1, 1, 'The **genioglossus** of each side pushes the tongue **forward and towards the opposite side**. When one hypoglossal nerve is damaged, the healthy side pushes the tongue **across to the weak side**: the tongue **points to the side of the lesion**.

## Tongue deviation
```flow
Right hypoglossal nerve damaged
Right genioglossus weak
Left genioglossus works normally and pushes the tongue to the right
Tongue deviates to the RIGHT (side of the lesion)
```

## Lower vs upper motor neuron lesion
| Feature | **Lower motor neuron** (nerve, nucleus) | Upper motor neuron (corticobulbar) |
|---|---|---|
| Deviation | **Towards** the lesion | **Away from** the lesion (towards the weak side, opposite the brain lesion) |
| Wasting | **Yes** | No |
| Fasciculations | **Yes** | No |

## Nerve supply of the tongue
| Function | Front 2/3 | Back 1/3 |
|---|---|---|
| Motor | **Hypoglossal (XII)** for all muscles except palatoglossus (vagus) | |
| General sensation | Lingual (V3) | Glossopharyngeal (IX) |
| Taste | Chorda tympani (VII) | Glossopharyngeal (IX) |

> Lick your wounds: the tongue points to the side of a hypoglossal nerve lesion.', '{"0": "A left hypoglossal lesion would weaken the **left** genioglossus, so the tongue would point to the **left**.\n\n**Would be correct if** the tongue deviated to the **left** with left-sided wasting.", "2": "The lingual nerve carries **sensation and taste** (chorda tympani fibres) from the front of the tongue. It has no motor fibres.\n\n**Would be correct if** the patient had **numbness and loss of taste** on the front of the right tongue, for example after a wisdom tooth removal.", "3": "The glossopharyngeal nerve carries sensation and taste from the **back third** of the tongue and supplies stylopharyngeus. It does not move the tongue.\n\n**Would be correct if** the patient had a lost **gag reflex** on touching the back of the tongue on one side.", "4": "An upper motor neuron lesion causes deviation **without wasting or twitching**, and the tongue points away from the brain lesion.\n\n**Would be correct if** the tongue deviated to the right **without wasting**, after a stroke in the left hemisphere."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0111', 'Anatomy', 'Head and neck', 'Oculomotor nerve palsy', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A 50-year-old woman has a sudden severe headache. Her left eyelid droops, her left pupil is large and does not react to light, and her left eye looks down and out. An aneurysm of which artery is most likely pressing on the nerve?', '["Anterior communicating artery", "Middle cerebral artery", "Basilar artery at its tip", "Ophthalmic artery", "Posterior communicating artery"]', 0, 4, 'The **oculomotor nerve (III)** runs forward between the **posterior cerebral and superior cerebellar arteries**, right beside the **posterior communicating artery**. An aneurysm at the junction of the PCom with the internal carotid presses on the nerve.

## Why the pupil goes first with compression
| Fibres in III | Position in the nerve | Affected by |
|---|---|---|
| **Parasympathetic** (to sphincter pupillae, ciliary muscle) | **Outside (superficial)** | **Compression**: aneurysm, uncal herniation → **dilated pupil** |
| Motor (to eye muscles) | Inside | **Ischaemia**: diabetes, hypertension → eye down and out, **pupil spared** |

## Signs of complete III palsy
```flow
Levator palpebrae superioris paralysed: ptosis
Medial, superior, inferior rectus and inferior oblique paralysed
Lateral rectus (VI) and superior oblique (IV) unopposed: eye turned down and out
Sphincter pupillae paralysed: large, unreactive pupil
Ciliary muscle paralysed: cannot focus on near objects
```

> Painful III palsy with a blown pupil = PCom aneurysm until proved otherwise.', '{"0": "The anterior communicating artery is the **commonest** site of berry aneurysms, but it lies in the midline in front of the optic chiasm, away from III.\n\n**Would be correct if** the aneurysm pressed on the **optic chiasm**, causing a visual field defect, or if the question asked for the **commonest site** overall.", "1": "Middle cerebral aneurysms lie in the lateral sulcus. Rupture causes weakness and speech problems, not a III palsy.\n\n**Would be correct if** the patient had **weakness of the opposite face and arm** with difficulty speaking.", "2": "The basilar tip lies near III''s origin and can compress it, but it is a much less common cause than PCom aneurysm.\n\n**Would be correct if** the question asked about an aneurysm causing **bilateral** III palsy or brainstem signs.", "3": "The ophthalmic artery runs with the optic nerve. Aneurysms here press on the **optic nerve**, causing loss of vision.\n\n**Would be correct if** the patient had **failing vision in one eye** with a pale optic disc."}'),
  ('ANA-0112', 'Anatomy', 'Head and neck', 'Trochlear nerve palsy', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'After a head injury, a man has double vision that is worst when he walks down stairs or reads a book. He tilts his head to the side away from the affected eye to see clearly. Which nerve is damaged?', '["Abducens nerve (VI), supplying lateral rectus", "Oculomotor nerve (III), supplying inferior rectus", "Oculomotor nerve (III), supplying inferior oblique", "Trochlear nerve (IV), supplying superior oblique", "Optic nerve (II)"]', 3, 3, 'The **superior oblique** turns the eye **down when it is turned in** (adducted), and twists it inwards (intorsion). Looking down and in is needed for **reading and walking downstairs**. The **trochlear nerve** is long and thin and is easily injured in head trauma.

## Actions of the eye muscles
| Muscle | Nerve | Main action | Tested by looking |
|---|---|---|---|
| Lateral rectus | **VI** | Abduction | Out |
| Medial rectus | III | Adduction | In |
| Superior rectus | III | Elevation (best when abducted) | Up and out |
| Inferior rectus | III | Depression (best when abducted) | Down and out |
| Inferior oblique | III | Elevation (best when adducted) | Up and in |
| **Superior oblique** | **IV** | **Depression (best when adducted)**, intorsion | **Down and in** |

Memory aid: **LR6 SO4**, all the rest 3.

## Why the head tilts
```flow
Superior oblique weak: eye drifts up and twists outwards (extorsion)
Tilting the head to the opposite side lets the eye line up again
Tilting towards the affected side makes the double vision worse
```

## Trochlear nerve facts
- Only cranial nerve to leave the **back** of the brainstem.
- **Crosses** to the opposite side before leaving.
- Longest course inside the skull, so prone to injury.

> Trouble going down stairs = superior oblique = IV.', '{"0": "VI palsy weakens lateral rectus: the eye turns **in**, with double vision worse looking **to the side**.\n\n**Would be correct if** the eye could not **turn outwards** and the double images were side by side, worse on looking to that side (e.g. raised intracranial pressure).", "1": "Inferior rectus also lowers the eye, but mainly when the eye is turned **out**, and a III lesion usually affects several muscles and the eyelid.\n\n**Would be correct if** the eye could not look **down and out**, with other III signs such as ptosis.", "2": "Inferior oblique **raises** the eye when turned in. Its loss causes trouble looking up and in.\n\n**Would be correct if** the patient had trouble looking **up and in**.", "4": "The optic nerve carries vision. Damage causes **loss of vision**, not double vision.\n\n**Would be correct if** the patient had **reduced sight** in one eye with a defect in the light reflex (relative afferent pupillary defect)."}'),
  ('ANA-0113', 'Anatomy', 'Head and neck', 'Tonsillectomy and the glossopharyngeal nerve', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'After a tonsillectomy, a patient has pain in the ear on the same side when swallowing, and the gag reflex on that side is reduced. Which nerve lies in the tonsil bed and explains both?', '["Vagus nerve (X)", "Mandibular nerve (V3)", "Facial nerve (VII)", "Glossopharyngeal nerve (IX)", "Hypoglossal nerve (XII)"]', 3, 3, 'The **glossopharyngeal nerve** runs in the **tonsil bed** (on the superior constrictor). It carries **sensation from the tonsil, back of the tongue and pharynx**, and also from the **middle ear** (tympanic branch). Pain from the tonsil area is felt in the ear, and damage reduces the **gag reflex**.

## The gag reflex
```flow
Touch the back of the tongue or pharynx
Afferent: glossopharyngeal nerve (IX)
Brainstem (nucleus solitarius → nucleus ambiguus)
Efferent: vagus nerve (X), constrictor muscles of the pharynx and palate
Gagging
```

## Why throat pain is felt in the ear
| Nerve | Supplies in the throat | Also supplies in the ear |
|---|---|---|
| **Glossopharyngeal (IX)** | Tonsil, back third of tongue, oropharynx | **Middle ear** (tympanic nerve) |
| Vagus (X) | Larynx, laryngopharynx | External ear canal (auricular branch) |
| Trigeminal (V3) | Front of tongue, teeth | External ear (auriculotemporal) |

## Tonsil bed and bleeding
- The main artery of the tonsil is the **tonsillar branch of the facial artery**.
- Bleeding after tonsillectomy is often from the **external palatine (paratonsillar) vein**.

> Sore after tonsillectomy, felt in the ear: IX in the tonsil bed.', '{"0": "The vagus is the **motor (efferent)** limb of the gag reflex. Damage weakens the palate and pharynx and makes the uvula deviate to the healthy side.\n\n**Would be correct if** the patient''s **uvula deviated** to the opposite side and the palate did not rise on that side.", "1": "V3 supplies the **front two-thirds** of the tongue and the teeth. It is not in the tonsil bed.\n\n**Would be correct if** pain from a **lower molar tooth** were felt in the ear (auriculotemporal nerve).", "2": "The facial nerve passes through the middle ear and parotid, not the tonsil bed. It carries taste from the **front** of the tongue.\n\n**Would be correct if** the patient had **facial weakness** after parotid surgery.", "4": "The hypoglossal nerve is motor to the tongue. It plays no part in the gag reflex or ear pain.\n\n**Would be correct if** the tongue **deviated** after the operation."}'),
  ('ANA-0114', 'Anatomy', 'Head and neck', 'Epistaxis and Kiesselbach''s area', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A child has a nosebleed after picking his nose. The bleeding point is on the front part of the nasal septum. Which arteries meet at this site?', '["Sphenopalatine, greater palatine, anterior ethmoidal and superior labial arteries", "Posterior ethmoidal, ascending pharyngeal and infraorbital arteries", "Middle meningeal and accessory meningeal arteries", "Superior thyroid and lingual arteries", "Facial and transverse facial arteries"]', 0, 0, 'The front-lower part of the septum is **Kiesselbach''s plexus (Little''s area)**, where several arteries join just under a thin mucosa. It is the site of about **90%** of nosebleeds.

## Arteries forming Kiesselbach''s plexus
| Artery | Comes from | Parent |
|---|---|---|
| **Sphenopalatine** (septal branch) | Maxillary | **External carotid** |
| **Greater palatine** | Maxillary | External carotid |
| **Superior labial** (septal branch) | Facial | External carotid |
| **Anterior ethmoidal** | Ophthalmic | **Internal carotid** |

So both carotid systems feed the area.

## Managing a nosebleed
```flow
Sit forward, pinch the soft part of the nose for 10 to 15 minutes
? Still bleeding? | Front bleeding point seen: cautery (silver nitrate) or anterior pack | Bleeding from far back (older, hypertensive patient): posterior pack; may need tying or embolising the sphenopalatine artery
```

| Feature | **Anterior bleed** | Posterior bleed |
|---|---|---|
| Site | **Kiesselbach''s plexus** | Sphenopalatine area (Woodruff''s plexus) |
| Patient | **Children**, young adults | Older adults, high blood pressure |
| Severity | Usually mild | Can be heavy |

> Little''s area: four arteries meet on the front of the septum.', '{"1": "These arteries supply parts of the nose and face but do not meet on the front of the septum. The posterior ethmoidal supplies the upper back of the nose.\n\n**Would be correct if** the question asked which artery from the ophthalmic supplies the **upper back** of the nasal cavity.", "2": "The meningeal arteries supply the **dura** and skull. Middle meningeal injury causes an **extradural haematoma**.\n\n**Would be correct if** the question asked which artery tears with a fracture at the **pterion**.", "3": "These are neck branches of the external carotid supplying the thyroid and tongue.\n\n**Would be correct if** the question asked which artery runs with the **external laryngeal nerve**.", "4": "The facial artery does contribute through its **superior labial** branch, but the transverse facial artery supplies the cheek and parotid, not the septum.\n\n**Would be correct if** the question asked which arteries supply the **parotid duct and the skin of the cheek**."}'),
  ('ANA-0115', 'Anatomy', 'Head and neck', 'Vagus nerve and the palate', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A patient with a lesion of the right vagus nerve at the jugular foramen is asked to say ''aah''. What happens to the uvula, and what else is likely?', '["Uvula moves to the left; hoarse voice and difficulty swallowing", "Uvula moves to the right; hoarse voice and difficulty swallowing", "Uvula moves to the left; loss of taste on the front of the tongue", "Uvula stays central; tongue deviates to the right", "Uvula moves to the right; weak shrug of the right shoulder only"]', 0, 0, 'The **vagus (X)** supplies the muscles that lift the soft palate (except tensor veli palatini, by V3). When the **right** side is paralysed, the healthy **left** side lifts and pulls the uvula **towards the left**, the healthy side.

## Uvula deviation
```flow
Right vagus damaged
Right levator veli palatini and musculus uvulae weak
Left side lifts normally on saying ''aah''
Uvula pulled to the LEFT (away from the lesion)
```

Compare: the **tongue** goes **towards** a hypoglossal lesion; the **uvula** goes **away from** a vagus lesion.

## Other signs of a vagus lesion at the jugular foramen
| Muscles or areas | Result |
|---|---|
| Pharyngeal constrictors | **Difficulty swallowing**, absent gag on that side (motor limb) |
| Laryngeal muscles (recurrent laryngeal) | **Hoarse voice** |
| Larynx sensation | Coughing and choking on fluids |

At the **jugular foramen**, IX and XI are often involved too (**jugular foramen syndrome**): weak sternocleidomastoid and trapezius, lost taste on the back of the tongue.

> The uvula points away from the bad vagus.', '{"1": "The uvula moves **away** from the weak side, so with a right lesion it goes to the **left**.\n\n**Would be correct if** the **left** vagus were damaged.", "2": "Taste on the front of the tongue is carried by the **chorda tympani** (facial nerve), not the vagus.\n\n**Would be correct if** the patient also had a **facial nerve** lesion in the middle ear.", "3": "A vagus lesion moves the uvula. Tongue deviation is from a **hypoglossal** lesion.\n\n**Would be correct if** the lesion affected the **hypoglossal canal** rather than the jugular foramen.", "4": "Weak shrug alone is from an **accessory nerve** lesion, and the uvula side is wrong.\n\n**Would be correct if** the question asked about an injury to XI in the **posterior triangle**."}'),
  ('ANA-0116', 'Anatomy', 'Head and neck', 'Dislocation of the temporomandibular joint', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A woman yawns widely and cannot close her mouth. The jaw is fixed open and a hollow is felt in front of each ear. In which direction has the head of the mandible dislocated, and how is it put back?', '["Backwards, into the external ear canal; pull the chin forwards", "Upwards, into the middle cranial fossa; open the mouth wider", "Forwards, in front of the articular tubercle; push the chin straight upwards", "Medially, into the infratemporal fossa; push the jaw to the opposite side", "Forwards, in front of the articular tubercle; press the back teeth down and then push the jaw backwards"]', 0, 4, 'When the mouth opens wide, the **head of the mandible** glides forward onto the **articular tubercle** (eminence). If it slides **in front of the tubercle**, the **lateral pterygoid** and the closing muscles (masseter, temporalis, medial pterygoid) go into spasm and lock it there: **anterior dislocation**.

## Normal mouth opening
```flow
First 20 to 25 mm: hinge movement in the lower joint compartment (head rotates)
Further opening: gliding in the upper compartment; head and disc slide forward onto the articular tubercle (pulled by lateral pterygoid)
Too far: head slips in front of the tubercle and locks
```

## Reducing the dislocation
| Step | Reason |
|---|---|
| Thumbs (wrapped) on the **lower molar teeth** | Good grip on the body of the mandible |
| Press **downwards** | Frees the head below the articular tubercle |
| Then push **backwards** | Guides the head back into the mandibular fossa |

## Muscles of the jaw
| Opens the mouth | Closes the mouth |
|---|---|
| **Lateral pterygoid**, digastric, geniohyoid, mylohyoid | Masseter, temporalis, medial pterygoid |

> Yawn, jaw locked open, hollow in front of the ear: anterior dislocation. Down, then back.', '{"0": "Backward dislocation is very rare: the **postglenoid tubercle** and ear canal block it. A blow to the chin with the mouth shut can push the head back and fracture the bony ear canal.\n\n**Would be correct if** the patient had a **blow to the chin** with bleeding from the ear canal.", "1": "Upward dislocation through the thin roof of the mandibular fossa needs great force and causes a fracture into the **middle cranial fossa**. Opening the mouth wider would make an anterior dislocation worse.\n\n**Would be correct if** a severe **upward blow** to the chin drove the head of the mandible into the skull.", "2": "The direction is right, but pushing the chin **upwards** would jam the head further against the tubercle. The jaw must first be pressed **down**.\n\n**Would be correct if** the question asked only for the **direction** of the dislocation.", "3": "The joint capsule and the lateral ligament stop the head moving straight inwards.\n\n**Would be correct if** the question asked where the **lateral pterygoid** pulls the condyle and disc (forward and medially) during opening."}'),
  ('ANA-0117', 'Anatomy', 'Head and neck', 'Layers of the scalp', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A man has a deep cut on his scalp. The wound gapes widely and bleeds heavily. A few days later the infection spreads widely under the scalp and causes swelling of both upper eyelids. Which layer allows this spread, and why do scalp cuts bleed so much?', '["Dense connective tissue; the galea pulls the vessels closed", "Loose areolar tissue; vessels in the dense connective tissue are held open and cannot retract", "Pericranium; it is loosely attached to the skull", "Skin; it has no fat", "Galea aponeurotica; it contains the emissary veins"]', 1, 1, '## The five layers of the scalp: **SCALP**
| Layer | Features | Clinical point |
|---|---|---|
| **S**kin | Thick, many hair follicles and sebaceous glands | Sebaceous cysts |
| **C**onnective tissue (dense) | Holds the **vessels and nerves**; fibres bind them | Vessels **cannot retract or close**: heavy bleeding |
| **A**poneurosis (galea aponeurotica) | Joins frontalis and occipitalis | A cut across it **gapes** (pulled by the muscles) |
| **L**oose areolar tissue | **''Danger layer''**: loose, crossed by **emissary veins** | Blood and pus **spread freely**; infection can reach the **skull and dural sinuses** |
| **P**ericranium | Periosteum of the skull | Bleeding beneath it stays limited by sutures (cephalhaematoma) |

## Why the eyelids swell
```flow
Blood or pus collects in the loose areolar layer
Frontalis has no bony attachment, so the layer runs forward into the eyelids
Fluid tracks into both upper eyelids: ''black eyes''
Spread backwards is stopped where occipitalis attaches to the superior nuchal line
```

## Why this layer is dangerous
**Emissary veins** cross it to join scalp veins with the **intracranial venous sinuses**, so infection can reach the brain.

> Bleeding comes from layer 2, gaping from layer 3, spreading in layer 4.', '{"0": "Dense connective tissue holds the vessels open; it does **not** close them. Infection here stays local because fibres limit spread.\n\n**Would be correct if** the question asked why scalp wounds **bleed** so much, but not where infection spreads.", "2": "The pericranium is attached **firmly at the sutures**, so collections beneath it stay within one bone (cephalhaematoma).\n\n**Would be correct if** a newborn had a swelling **limited to one parietal bone** after a difficult delivery.", "3": "The skin has many sebaceous glands and hair follicles, and the fat is in the dense connective tissue below it. Skin does not allow spread.\n\n**Would be correct if** the question asked where **sebaceous cysts** of the scalp arise.", "4": "The galea is a tough sheet that makes wounds **gape** when cut across. Emissary veins cross the **loose areolar** layer below it.\n\n**Would be correct if** the question asked why a scalp wound **gapes** when the galea is divided."}'),
  ('ANA-0118', 'Anatomy', 'Head and neck', 'Internal jugular vein cannulation', 'moderate', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A doctor places a central line into the right internal jugular vein. She puts the needle at the apex of a triangle at the root of the neck and aims towards the right nipple. Which structures form this triangle?', '["Anterior border of trapezius, posterior border of sternocleidomastoid, and the clavicle", "Both bellies of the digastric and the lower border of the mandible", "Sternal and clavicular heads of sternocleidomastoid, and the clavicle", "Superior belly of omohyoid, sternocleidomastoid, and the midline of the neck", "Scalenus anterior, scalenus medius, and the first rib"]', 2, 2, 'The internal jugular vein runs down **behind the gap between the two heads of sternocleidomastoid**. The triangle formed by the **sternal head**, **clavicular head** and the **clavicle** is the usual landmark for a central venous line.

## Relations of the internal jugular vein in the neck
| Relation | Structure |
|---|---|
| Medial (inside the carotid sheath) | **Common carotid artery** |
| Between and behind | **Vagus nerve** |
| Behind | Sympathetic chain, scalenus anterior, **pleura (dome)** at the root of the neck |
| Ends | Behind the sternal end of the clavicle, joining the **subclavian vein** to form the brachiocephalic vein |

## Complications of the procedure
```flow
? What can go wrong | Needle too medial: carotid artery puncture | Needle too deep or low: pneumothorax (dome of pleura) | Open needle with the patient upright: air embolism | Left side: thoracic duct injury
```

## Why the right side is preferred
- More **direct, straight route** to the SVC.
- The **dome of the pleura** is lower on the right.
- The **thoracic duct** ends on the **left**.

> Apex of the triangle between the two heads of sternocleidomastoid, aim at the same-side nipple.', '{"0": "This is the **posterior triangle** of the neck. The external jugular vein and accessory nerve cross it, but the internal jugular lies in front of it.\n\n**Would be correct if** the question asked about the triangle crossed by the **spinal accessory nerve**.", "1": "This is the **submandibular (digastric) triangle**, containing the submandibular gland and facial vessels.\n\n**Would be correct if** the question asked where the **submandibular gland** lies.", "3": "This is the **muscular triangle** of the neck, which covers the infrahyoid muscles, thyroid and larynx.\n\n**Would be correct if** the question asked which triangle covers the **thyroid gland**.", "4": "This is the **scalene triangle** (interscalene gap) through which the **brachial plexus and subclavian artery** pass.\n\n**Would be correct if** the question asked where an **interscalene block** of the brachial plexus is given, or where a cervical rib compresses the plexus."}'),
  ('ANA-0119', 'Anatomy', 'Head and neck', 'Cleft lip and cleft palate', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A baby is born with a gap in the upper lip just to one side of the midline. The roof of the mouth is normal. Failure of fusion of which embryonic parts causes this?', '["Two lateral palatine shelves", "Maxillary prominence and medial nasal prominence", "Two medial nasal prominences", "Mandibular prominences", "Lateral nasal prominence and maxillary prominence"]', 1, 1, 'The upper lip forms when each **maxillary prominence** grows towards the midline and joins the **medial nasal prominence**. The joined medial nasal prominences form the **philtrum** (intermaxillary segment). If a maxillary prominence fails to fuse with the medial nasal prominence, a **cleft lip** forms on that side, **lateral to the philtrum**.

## Development of the lip and palate
```flow
Week 6 to 7: medial nasal prominences join in the midline (intermaxillary segment: philtrum, primary palate, 4 incisor teeth)
Maxillary prominences grow medially and join the medial nasal prominences: upper lip
Weeks 7 to 10: lateral palatine shelves rise and fuse with each other and with the primary palate: secondary palate
Incisive foramen marks the junction of primary and secondary palate
```

## Types of cleft
| Cleft | Failure of fusion |
|---|---|
| **Cleft lip** (lateral to midline) | **Maxillary + medial nasal prominence** |
| Cleft of the primary palate (in front of the incisive foramen) | Lateral palatine shelves + primary palate |
| Cleft of the secondary palate (behind the incisive foramen) | **Two lateral palatine shelves** |
| Rare midline cleft lip | Two medial nasal prominences |
| Oblique facial cleft | Maxillary + lateral nasal prominence (along the nasolacrimal groove) |

> Cleft lip: maxillary meets medial nasal; cleft palate: palatine shelves.', '{"0": "Failure of the palatine shelves to fuse gives a **cleft of the secondary palate**, but here the palate is normal.\n\n**Would be correct if** the baby had a gap in the **roof of the mouth** behind the incisive foramen.", "2": "Failure of the two medial nasal prominences gives a **midline** cleft lip, which is rare.\n\n**Would be correct if** the cleft were exactly in the **midline** of the upper lip.", "3": "The mandibular prominences form the **lower lip and jaw**. They fuse early, and lower lip clefts are very rare.\n\n**Would be correct if** the defect were in the **lower lip or chin**.", "4": "Failure between the lateral nasal and maxillary prominences gives an **oblique facial cleft** running towards the eye, along the nasolacrimal groove.\n\n**Would be correct if** the cleft ran from the lip **up towards the inner corner of the eye**."}'),
  ('ANA-0120', 'Anatomy', 'Head and neck', 'Auditory tube and otitis media', 'easy', 'BRS Gross Anatomy Ch. 8; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 3 (head and neck)', 'A 2-year-old child gets repeated middle ear infections after colds. Which feature of the auditory (Eustachian) tube in young children makes this more likely?', '["It is longer and more vertical than in adults", "It is closed by the stapedius muscle in children", "It opens into the oropharynx instead of the nasopharynx", "It is shorter, wider and more horizontal than in adults", "It has no cartilage part in children"]', 3, 3, 'The **auditory tube** joins the **middle ear** to the **nasopharynx**. In young children it is **short, wide and nearly horizontal**, so germs from the throat pass easily into the middle ear, and fluid drains poorly.

## Child vs adult tube
| Feature | **Young child** | Adult |
|---|---|---|
| Length | **About 18 mm** | About 36 mm |
| Angle | **Nearly horizontal** (about 10°) | Slopes down at about 45° |
| Width | **Relatively wide** | Narrower |
| Nearby | Large adenoids may block it | Adenoids shrink |

## How otitis media develops
```flow
Cold or sore throat infects the nasopharynx
Germs pass up the short, flat auditory tube
Tube swells and blocks; air in the middle ear is absorbed
Fluid fills the middle ear and becomes infected
Ear pain, fever, bulging red eardrum; may perforate
```

## Muscles that open the tube
- **Tensor veli palatini** (V3) mainly, with levator veli palatini and salpingopharyngeus (X), during **swallowing and yawning**.

> Short, wide, flat tube in toddlers: easy road from throat to middle ear.', '{"0": "A longer, steeper tube is the **adult** pattern and protects the middle ear better.\n\n**Would be correct if** the question asked why **adults** get otitis media less often.", "1": "Stapedius damps the movement of the stapes. It has nothing to do with the auditory tube.\n\n**Would be correct if** the question asked which muscle, supplied by VII, protects the ear from **loud sounds**.", "2": "The tube opens into the **nasopharynx** at all ages, behind the inferior concha.\n\n**Would be correct if** the question asked about the **tonsil**, which lies in the oropharynx.", "4": "Children have a cartilaginous part too. The two-thirds nearest the pharynx are cartilage and the third nearest the middle ear is bone, at all ages.\n\n**Would be correct if** the question asked which part of the tube is **bony**: the part nearest the middle ear."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'Head and neck'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0101' AND 'ANA-0120';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 120) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 120);
