-- PGET Paper I and FCPS Part 1: Physiology, Central nervous system, 20 questions (PHS-0161 to PHS-0180).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0161', 'Physiology', 'Central nervous system', 'Muscle spindle and stretch reflex', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Tapping the patellar tendon briefly stretches the quadriceps, which then contracts. Which receptor and afferent fibre start this reflex, and how many synapses does it have?', '["Golgi tendon organ, group Ib afferent; disynaptic", "Muscle spindle (intrafusal fibres), group Ia afferent; monosynaptic", "Pacinian corpuscle, Aβ afferent; polysynaptic", "Free nerve endings, C fibre; polysynaptic", "Muscle spindle, group II afferent; polysynaptic"]', 1, 1, 'The **stretch (myotatic) reflex**: stretch of **muscle spindles** (intrafusal fibres, parallel to extrafusal fibres) excites **group Ia** afferents, which synapse **directly** on **α motor neurons** of the same muscle (**monosynaptic**). Through an interneuron, they also **inhibit the antagonist** (reciprocal inhibition). **γ motor neurons** adjust spindle sensitivity so it keeps signalling as the muscle shortens.

## Spindle vs Golgi tendon organ
| | Muscle spindle | Golgi tendon organ |
|---|---|---|
| Position | **Parallel** to muscle fibres | **In series**, in tendon |
| Senses | **Length** (stretch) | **Tension** |
| Afferent | **Ia** (and II) | **Ib** |
| Reflex | Stretch reflex: **contract** same muscle | Inverse myotatic: **relax** same muscle |
| Synapses | **Monosynaptic** | Disynaptic (inhibitory interneuron) |

Reflex roots: ankle **S1**, knee **L3–L4**, biceps C5–C6, triceps C7.

> Knee jerk = spindle → Ia → α motor neuron, one synapse.', '{"0": "Golgi tendon organs sense **tension** and cause the muscle to **relax** (inverse myotatic reflex).\n\n**Would be correct if** the question asked what makes a muscle **suddenly give way** under heavy load (clasp-knife).", "2": "Pacinian corpuscles sense **vibration** in skin and deep tissues.\n\n**Would be correct if** the question asked about testing **vibration sense** with a tuning fork.", "3": "Free nerve endings with C fibres carry **pain** and start the **withdrawal** reflex.\n\n**Would be correct if** the question asked about pulling the foot away from a **painful stimulus**.", "4": "Group II spindle afferents signal static length and form polysynaptic connections; the tendon jerk depends on Ia.\n\n**Would be correct if** the question asked which spindle afferents come from **nuclear chain** fibres signalling **static** length."}'),
  ('PHS-0162', 'Physiology', 'Central nervous system', 'Withdrawal and crossed extensor reflex', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man steps on a nail with his right foot. His right leg flexes away while his left leg extends to take his weight. What explains the left leg response?', '["Stretch reflex of the left quadriceps", "Golgi tendon organ reflex in the left leg", "Voluntary corticospinal action only", "Reciprocal inhibition of the left extensors", "Crossed extensor reflex: polysynaptic pathways crossing the spinal cord excite contralateral extensors"]', 0, 4, 'Painful stimuli activate **nociceptors** (Aδ and C fibres). Through **polysynaptic** interneuron chains, they excite **ipsilateral flexors** and inhibit ipsilateral extensors (**withdrawal reflex**). Other interneurons **cross the cord** to excite **contralateral extensors** and inhibit contralateral flexors (**crossed extensor reflex**), keeping balance. These reflexes show **after-discharge** (they outlast the stimulus).

```flow
Nail → nociceptors (Aδ, C) right foot
Spinal interneurons
Right: flexors excited, extensors inhibited → withdrawal
Commissural interneurons cross the cord
Left: extensors excited, flexors inhibited → supports weight
```

> Withdraw one leg, stiffen the other: crossed extensor reflex.', '{"0": "The stretch reflex is monosynaptic and acts on the stretched muscle itself, not across the cord.\n\n**Would be correct if** the question asked about the **knee jerk** in one leg.", "1": "Golgi tendon organs relax a muscle under high tension; they do not produce contralateral extension.\n\n**Would be correct if** the question asked about the **inverse myotatic** reflex.", "2": "The response occurs before conscious action and is a spinal reflex.\n\n**Would be correct if** the question asked about a **planned** movement such as stepping forward.", "3": "Left extensors are **excited**, not inhibited.\n\n**Would be correct if** the question asked about the **right** leg extensors during withdrawal."}'),
  ('PHS-0163', 'Physiology', 'Central nervous system', 'Direct and indirect basal ganglia pathways', 'hard', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Dopamine from the substantia nigra pars compacta helps movement by acting on two striatal pathways. Which statement is correct?', '["D1 receptors inhibit the direct pathway; D2 receptors excite the indirect pathway", "Both D1 and D2 receptors inhibit thalamic output", "D1 receptors excite the direct (pro-movement) pathway; D2 receptors inhibit the indirect (anti-movement) pathway", "Dopamine acts only on the subthalamic nucleus", "D2 receptors excite the direct pathway"]', 2, 2, 'The striatum has two output pathways:
- **Direct** (striatum → GPi/SNr): **disinhibits** the thalamus → **more movement**. Striatal neurons have **D1** receptors (excitatory, Gs).
- **Indirect** (striatum → GPe → subthalamic nucleus → GPi): **increases** GPi inhibition of thalamus → **less movement**. Striatal neurons have **D2** receptors (inhibitory, Gi).

Dopamine **excites direct** and **inhibits indirect**: both **promote movement**. Loss of dopamine (**Parkinson disease**) reduces movement (bradykinesia).

```flow
Direct: cortex → striatum (D1 +) ⊣ GPi ⊣ thalamus → cortex = MORE movement
Indirect: cortex → striatum (D2 −) ⊣ GPe ⊣ STN → GPi ⊣ thalamus = LESS movement
Dopamine: boosts direct, suppresses indirect → net more movement
```

| Lesion | Result |
|---|---|
| SN pars compacta (dopamine loss) | **Parkinsonism** |
| Subthalamic nucleus | **Hemiballismus** (contralateral) |
| Caudate (Huntington) | Loss of indirect pathway neurons → **chorea** |

> D1 = direct = go. D2 = indirect brake, which dopamine releases.', '{"0": "This is the reverse: D1 is excitatory and D2 is inhibitory.\n\n**Would be correct if** the question described the effect of **dopamine antagonists** in reverse (they reduce direct and release indirect pathway activity).", "1": "Dopamine''s net effect is to **disinhibit** the thalamus, promoting movement.\n\n**Would be correct if** the question asked about **GPi output**, which always inhibits the thalamus.", "3": "Dopamine acts mainly on the **striatum**, not just the subthalamic nucleus.\n\n**Would be correct if** the question asked where **deep brain stimulation** is often placed for Parkinson disease (STN or GPi).", "4": "D2 receptors are on the **indirect** pathway neurons, and they are inhibitory.\n\n**Would be correct if** the question asked which receptor is blocked by **antipsychotics**, causing drug-induced parkinsonism."}'),
  ('PHS-0164', 'Physiology', 'Central nervous system', 'Sleep stages and EEG', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'During one sleep stage, the EEG looks like wakefulness (low-voltage fast waves), the eyes move rapidly, skeletal muscles are paralysed except the diaphragm and eye muscles, and dreams occur. Which stage, and which neurotransmitter starts it?', '["Stage N3; serotonin from the raphe", "Stage N2; GABA from the thalamus", "REM sleep; noradrenaline from the locus coeruleus", "REM sleep; acetylcholine from the pontine reticular formation", "Stage N1; histamine from the hypothalamus"]', 3, 3, '**REM (paradoxical) sleep**: **beta-like** EEG, **rapid eye movements** (PPRF), **muscle atonia**, vivid **dreams**, penile/clitoral tumescence, variable pulse and BP. It is switched on by **cholinergic** neurons in the **pons** and switched off by **noradrenaline** (locus coeruleus) and **serotonin** (raphe).

## EEG waves (memory aid "BATS Drink Blood")
| Stage | EEG |
|---|---|
| Awake, eyes open | **Beta** (high frequency, low amplitude) |
| Awake, eyes closed | **Alpha** |
| N1 (light) | **Theta** |
| N2 | **Sleep spindles, K complexes** (teeth grinding) |
| N3 (deep, slow-wave) | **Delta** (sleepwalking, night terrors, bedwetting) |
| **REM** | **Beta-like**, sawtooth waves |

REM increases through the night; **benzodiazepines** reduce N3 and REM; **depression** shortens REM latency; **narcolepsy** has early REM (orexin loss).

> REM: awake-looking EEG, paralysed body, dreams, ACh switches it on.', '{"0": "N3 is deep slow-wave sleep with **delta** waves; serotonin is linked to sleep onset but not REM.\n\n**Would be correct if** the question asked about the stage of **sleepwalking and night terrors**.", "1": "N2 shows **sleep spindles and K complexes**.\n\n**Would be correct if** the question asked which stage takes up **most** of adult sleep time.", "2": "REM is correct, but noradrenaline **suppresses** REM.\n\n**Would be correct if** the question asked which neurons are **silent** during REM (locus coeruleus).", "4": "N1 shows **theta** waves; histamine promotes wakefulness.\n\n**Would be correct if** the question asked why **antihistamines** cause drowsiness."}'),
  ('PHS-0165', 'Physiology', 'Central nervous system', 'Hypothalamic nuclei', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A tumour destroys a hypothalamic nucleus, and the patient develops a huge appetite and obesity. Which nucleus is destroyed?', '["Lateral hypothalamic area (feeding centre)", "Suprachiasmatic nucleus", "Supraoptic nucleus", "Ventromedial nucleus (satiety centre)", "Anterior hypothalamus"]', 3, 3, 'The **ventromedial nucleus** is the **satiety centre** (stimulated by **leptin**). Its destruction causes **hyperphagia and obesity** (e.g. craniopharyngioma). The **lateral hypothalamus** is the **feeding (hunger) centre** (inhibited by leptin); its destruction causes **anorexia** and starvation.

## Hypothalamic nuclei
| Nucleus | Function | Lesion |
|---|---|---|
| **Ventromedial** | **Satiety** | **Hyperphagia, obesity** |
| Lateral | Hunger | Anorexia, weight loss |
| **Suprachiasmatic** | **Circadian rhythm** (melatonin) | Sleep-wake disruption |
| Supraoptic, paraventricular | **ADH, oxytocin** | Diabetes insipidus |
| **Anterior** | **Cooling** (parasympathetic) | Hyperthermia |
| **Posterior** | **Heating** (sympathetic) | Poikilothermia |
| Arcuate | Dopamine, GHRH, POMC/NPY | |
| Mammillary bodies | Memory (Papez) | Wernicke-Korsakoff |

> Ventromedial = full; lateral = hungry. Destroy VMN → obesity.', '{"0": "Destroying the lateral hypothalamus causes **anorexia**, not obesity.\n\n**Would be correct if** the patient **stopped eating** and lost weight.", "1": "The suprachiasmatic nucleus sets **circadian rhythm**.\n\n**Would be correct if** the patient lost the normal **day-night sleep pattern**.", "2": "The supraoptic nucleus makes **ADH**; damage causes **diabetes insipidus**.\n\n**Would be correct if** the patient developed **polyuria and thirst**.", "4": "The anterior hypothalamus controls **heat loss**; damage causes **hyperthermia**.\n\n**Would be correct if** the patient developed uncontrolled **high temperature**."}'),
  ('PHS-0166', 'Physiology', 'Central nervous system', 'Fever mechanism', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'During an infection, why does a patient feel cold and shiver while his temperature is rising?', '["Heat loss mechanisms fail completely", "Pyrogens lower the set point", "Bacterial toxins block sweat glands", "The posterior hypothalamus is destroyed", "Pyrogens raise the hypothalamic set point via PGE2, so normal body temperature is sensed as too cold"]', 0, 4, '**Exogenous pyrogens** (e.g. LPS) stimulate macrophages to release **IL-1, IL-6 and TNF-α** (endogenous pyrogens). These induce **COX-2** in the **organum vasculosum of the lamina terminalis** (OVLT) and hypothalamic endothelium to make **PGE2**, which **raises the set point** in the **anterior hypothalamus**. The body now senses normal temperature as **too cold**: it **shivers**, **vasoconstricts** (pale, cold skin) and seeks warmth until temperature reaches the new set point. When the fever breaks (set point falls), the patient **sweats** and vasodilates.

```flow
LPS → macrophages → IL-1, IL-6, TNF-α
COX-2 → PGE2 in hypothalamus
↑ Set point
Body feels cold → shivering, vasoconstriction → temperature rises
Antipyretics (paracetamol, NSAIDs) ↓ PGE2 → set point falls → sweating
```

| | Fever | Hyperthermia (heat stroke) |
|---|---|---|
| Set point | **Raised** | Normal |
| Cause | Pyrogens | Heat production > loss |
| Antipyretics | **Work** | **Do not work** (cool physically) |

> Fever = raised set point via PGE2; shivering is the body chasing it.', '{"0": "Heat loss mechanisms work; they are simply turned down because the set point is higher.\n\n**Would be correct if** the patient had **heat stroke** with failed sweating.", "1": "A lower set point would make the patient sweat and cool down.\n\n**Would be correct if** the question asked what happens when a fever **breaks** (set point returns to normal).", "2": "Infection does not stop sweating; patients sweat freely when the fever breaks.\n\n**Would be correct if** the patient had **anticholinergic poisoning** (atropine, datura), with hot, dry skin from blocked sweating.", "3": "Posterior hypothalamic damage causes **poikilothermia** (body temperature follows the environment).\n\n**Would be correct if** the patient could not keep warm in a cold room after a hypothalamic lesion."}'),
  ('PHS-0167', 'Physiology', 'Central nervous system', 'Neurotransmitter nuclei', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In Alzheimer disease, loss of which neurons explains the reduced cortical acetylcholine, the basis for using donepezil?', '["Locus coeruleus", "Raphe nuclei", "Ventral tegmental area", "Nucleus basalis of Meynert", "Substantia nigra pars compacta"]', 3, 3, 'The **nucleus basalis of Meynert** (basal forebrain) supplies **acetylcholine** to the cortex. It degenerates early in **Alzheimer disease**. **Acetylcholinesterase inhibitors** (donepezil, rivastigmine, galantamine) boost the remaining ACh.

## Neurotransmitter sources
| Transmitter | Main nucleus | Change in disease |
|---|---|---|
| **Acetylcholine** | **Nucleus basalis of Meynert** | **↓ Alzheimer** |
| Noradrenaline | **Locus coeruleus** (pons) | ↑ Anxiety; ↓ depression |
| Serotonin | **Raphe nuclei** (brainstem) | ↓ Depression, anxiety |
| Dopamine | **VTA** (mesolimbic), **substantia nigra** (nigrostriatal) | ↑ Schizophrenia; ↓ Parkinson |
| GABA | Nucleus accumbens, widespread | ↓ Anxiety, ↓ Huntington |

> Alzheimer: lost ACh from the nucleus basalis of Meynert.', '{"0": "The locus coeruleus makes **noradrenaline** and is involved in arousal and the stress response.\n\n**Would be correct if** the question asked about the source of brain **noradrenaline**.", "1": "Raphe nuclei make **serotonin**.\n\n**Would be correct if** the question asked which neurons are targeted by **SSRIs**'' downstream effects.", "2": "The VTA makes **dopamine** for the mesolimbic and mesocortical pathways.\n\n**Would be correct if** the question asked which pathway is overactive in the **positive symptoms of schizophrenia**.", "4": "The substantia nigra pars compacta makes dopamine for the striatum.\n\n**Would be correct if** the patient had **Parkinson disease**."}'),
  ('PHS-0168', 'Physiology', 'Central nervous system', 'NMDA receptors and long-term potentiation', 'hard', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'During learning, repeated strong stimulation of a hippocampal synapse makes it respond more strongly for hours to days. Which receptor property is key to starting this?', '["AMPA receptors are blocked by Mg2+ at rest", "GABA-A receptors open to depolarise the neuron", "Kainate receptors carry Cl-", "NMDA receptors need both glutamate and depolarisation to expel Mg2+, then let Ca2+ in", "Muscarinic receptors open Na+ channels directly"]', 3, 3, '**Long-term potentiation (LTP)** in the hippocampus is a model of **memory**. The **NMDA receptor** is a **coincidence detector**: at rest, its pore is blocked by **Mg2+**. It opens only when **glutamate binds** *and* the membrane is **depolarised** (by AMPA receptors) enough to expel Mg2+. **Ca2+** then enters, activating **CaMKII** and other kinases, which insert more **AMPA receptors** into the synapse.

```flow
Strong, repeated glutamate release
AMPA receptors depolarise the postsynaptic membrane
Mg2+ expelled from NMDA channel
Ca2+ enters → CaMKII, PKC
More AMPA receptors inserted → stronger synapse (LTP)
```

| Receptor | Ions | Notes |
|---|---|---|
| **AMPA** | Na+, K+ | Fast EPSP |
| **NMDA** | **Na+, K+, Ca2+** | **Mg2+ block**; needs glycine co-agonist; blocked by **ketamine, memantine** |
| GABA-A | Cl- | Inhibitory |

Too much NMDA Ca2+ entry → **excitotoxicity** (stroke, Alzheimer; memantine limits it).

> NMDA: glutamate + depolarisation → Mg2+ out → Ca2+ in → LTP.', '{"0": "AMPA receptors are **not** blocked by Mg2+; they give the fast EPSP that helps unblock NMDA.\n\n**Would be correct if** the question asked which receptors are **inserted** to strengthen the synapse in LTP.", "1": "GABA-A receptors usually **inhibit** mature neurons by letting Cl- in.\n\n**Would be correct if** the question asked about **immature neurons**, where GABA can depolarise.", "2": "Kainate receptors are cation channels, not Cl- channels.\n\n**Would be correct if** the question asked about a **glutamate** receptor subtype involved in some **presynaptic** modulation.", "4": "Muscarinic receptors are G protein-coupled, not ion channels.\n\n**Would be correct if** the question asked about **nicotinic** receptors, which are ligand-gated cation channels."}'),
  ('PHS-0169', 'Physiology', 'Central nervous system', 'Synaptic summation', 'easy', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A single EPSP at a motor neuron is too small to reach threshold. Two EPSPs from the same synapse arriving 2 ms apart do fire the neuron. What is this called?', '["Spatial summation", "Facilitation of the neuromuscular junction", "Temporal summation", "Synaptic fatigue", "Presynaptic inhibition"]', 2, 2, '**Temporal summation**: repeated inputs at the **same synapse** arrive before the earlier EPSP has decayed, so they add up and reach threshold. **Spatial summation**: inputs from **different synapses** arrive at the same time and add up. Summation happens at the **axon hillock**, which has the lowest threshold (most Na+ channels).

| Type | Inputs | Timing |
|---|---|---|
| **Temporal** | **Same synapse** | **Rapid succession** |
| Spatial | **Different synapses** | **Same time** |

EPSPs and IPSPs are **graded** and **decay** with distance and time, unlike all-or-none action potentials.

> Same synapse, quick repeats = temporal summation.', '{"0": "Spatial summation needs inputs from **different synapses** at the same time.\n\n**Would be correct if** two **different** synapses fired together to reach threshold.", "1": "Facilitation is an increase in transmitter release with repeated presynaptic firing; the stem describes postsynaptic summation of potentials.\n\n**Would be correct if** the question asked why the **second** EPP is bigger than the first after paired stimuli (more Ca2+ in the terminal).", "3": "Fatigue would make the response **smaller** with repeated firing.\n\n**Would be correct if** the question asked why a synapse fails after **prolonged high-frequency** firing (transmitter depletion).", "4": "Presynaptic inhibition reduces transmitter release.\n\n**Would be correct if** the question asked how **GABA acting on the presynaptic terminal** reduces EPSP size."}'),
  ('PHS-0170', 'Physiology', 'Central nervous system', 'Cerebral blood flow', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient with raised intracranial pressure after head injury is briefly hyperventilated to a PaCO2 of 30 mmHg. Why does intracranial pressure fall?', '["Low PaCO2 dilates cerebral arterioles", "Low PaCO2 constricts cerebral arterioles, reducing cerebral blood volume", "Low PaO2 constricts cerebral vessels", "Hyperventilation increases CSF absorption directly", "Low PaCO2 increases cerebral metabolism"]', 1, 1, '**Cerebral blood flow** is very sensitive to **PaCO2**: CO2 crosses into brain tissue and lowers pH, dilating arterioles. Low PaCO2 does the opposite: **vasoconstriction**, less **cerebral blood volume**, and lower **intracranial pressure**. This is a temporary rescue measure because too much constriction causes **ischaemia**.

## Cerebral blood flow control
| Factor | Effect |
|---|---|
| **↑ PaCO2** | **Strong vasodilation** (flow roughly doubles from 40 to 80 mmHg) |
| ↓ PaCO2 | Vasoconstriction |
| ↓ PaO2 (< 50 mmHg) | Vasodilation |
| MAP 60–150 mmHg | **Autoregulation** keeps flow constant |
| Sympathetic nerves | Weak effect |

**Cerebral perfusion pressure = MAP − ICP**. **Cushing reflex** (high ICP): hypertension, bradycardia, irregular breathing.

> Blow off CO2 → cerebral vessels constrict → ICP falls.', '{"0": "Low CO2 causes **constriction**, not dilation.\n\n**Would be correct if** PaCO2 **rose**, as in hypoventilation, which raises ICP.", "2": "Low PaO2 **dilates** cerebral vessels, and hyperventilation does not lower PaO2.\n\n**Would be correct if** the question asked about severe **hypoxaemia** causing cerebral vasodilation.", "3": "Hyperventilation does not directly increase CSF absorption.\n\n**Would be correct if** the question asked about **external ventricular drains** or acetazolamide reducing CSF.", "4": "Low PaCO2 does not raise metabolism; it lowers flow.\n\n**Would be correct if** the question asked about **seizures**, where metabolism and flow rise together."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0171', 'Physiology', 'Central nervous system', 'Cutaneous mechanoreceptors', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A tuning fork at 256 Hz placed on the skin is felt as vibration. Which receptor responds best, and how does it adapt?', '["Pacinian corpuscle; rapidly adapting", "Merkel disc; slowly adapting", "Ruffini ending; slowly adapting", "Free nerve ending; non-adapting", "Meissner corpuscle; slowly adapting"]', 0, 0, '**Pacinian corpuscles** (deep dermis, onion-like capsule) are **rapidly adapting** and respond best to **high-frequency vibration** (~200–300 Hz). The capsule filters out sustained pressure, so they signal only changes.

## Skin mechanoreceptors
| Receptor | Adaptation | Detects | Location |
|---|---|---|---|
| **Pacinian corpuscle** | **Rapid** | **Vibration (high frequency)**, deep pressure | Deep dermis |
| Meissner corpuscle | Rapid | Light touch, flutter (low frequency) | Dermal papillae, glabrous skin |
| **Merkel disc** | **Slow** | **Sustained pressure, texture** | Basal epidermis, fingertips |
| Ruffini ending | Slow | **Skin stretch** | Dermis |
| Free nerve endings | Slow | **Pain, temperature** | Everywhere |

All carry signals in **Aβ** fibres (except free endings) via the **dorsal columns**.

> Vibration = Pacinian, rapidly adapting.', '{"1": "Merkel discs are slowly adapting and sense **sustained pressure and texture**.\n\n**Would be correct if** the question asked which receptor helps read **Braille** shapes and edges.", "2": "Ruffini endings sense **stretch** of the skin.\n\n**Would be correct if** the question asked which receptor senses **finger position** through skin stretch.", "3": "Free nerve endings detect **pain and temperature**.\n\n**Would be correct if** the question asked about **pinprick** or temperature testing.", "4": "Meissner corpuscles are **rapidly** adapting and sense **light touch** and low-frequency flutter.\n\n**Would be correct if** the question asked about **light stroking** of the fingertips, with rapid adaptation."}'),
  ('PHS-0172', 'Physiology', 'Central nervous system', 'Referred pain', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man having a myocardial infarction feels pain in his left arm and jaw. What is the basis of this referred pain?', '["Visceral and somatic afferents converge on the same dorsal horn neurons, and the brain attributes the pain to the somatic area", "Cardiac pain fibres enter the spinal cord at T10", "The infarct spreads ischaemia to the arm muscles", "Pain fibres from the heart travel in the phrenic nerve", "The brain cannot detect visceral pain at all"]', 0, 0, '**Convergence-projection theory**: visceral afferents from the heart enter the cord at **T1–T5** (with sympathetic fibres) and synapse on the **same dorsal horn neurons** as somatic afferents from the **T1–T4 dermatomes** (medial arm, chest). The brain is used to signals from the skin, so it **projects** the pain to the somatic area.

## Common referred pain patterns
| Organ | Referred to | Segments |
|---|---|---|
| **Heart** | **Left chest, medial left arm, jaw** | T1–T5 |
| Diaphragm (irritated) | **Shoulder tip** | C3–C5 (phrenic) |
| Gallbladder | Right shoulder blade | T6–T9 (and phrenic) |
| Appendix (early) | **Periumbilical** | T10 |
| Kidney, ureter | Loin to groin | T10–L1 |

> Referred pain: viscera and skin share dorsal horn neurons.', '{"1": "Cardiac afferents enter at **T1–T5**, matching the arm and chest dermatomes; T10 matches the umbilicus.\n\n**Would be correct if** the question asked about **early appendicitis**, felt around the **umbilicus** (T10).", "2": "Arm muscles are not ischaemic in MI.\n\n**Would be correct if** the patient had **peripheral arterial disease** causing arm claudication.", "3": "Cardiac pain afferents travel with **sympathetic** nerves, not the phrenic.\n\n**Would be correct if** the question asked about **pericardial** pain referred to the **shoulder tip** (phrenic).", "4": "Visceral pain is detected but poorly localised.\n\n**Would be correct if** the question asked why visceral pain is **vague** and midline (few afferents, bilateral innervation)."}'),
  ('PHS-0173', 'Physiology', 'Central nervous system', 'Autonomic neurotransmitters', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Sweat glands are innervated by sympathetic nerves. Which neurotransmitter do the postganglionic fibres release onto them, and which receptor does it act on?', '["Noradrenaline on α1 receptors", "Noradrenaline on β2 receptors", "Acetylcholine on nicotinic receptors", "Adrenaline on β1 receptors", "Acetylcholine on muscarinic (M3) receptors"]', 0, 4, 'Most sympathetic postganglionic fibres release **noradrenaline**, but those to **eccrine sweat glands** are **sympathetic cholinergic**: they release **acetylcholine** onto **muscarinic (M3)** receptors. This is why **atropine** and anticholinergic drugs cause **dry, hot skin**.

## Autonomic transmitters
| Synapse | Transmitter | Receptor |
|---|---|---|
| All preganglionic (both systems) | ACh | **Nicotinic (NN)** |
| Parasympathetic postganglionic | ACh | Muscarinic |
| Most sympathetic postganglionic | **Noradrenaline** | α, β |
| **Sweat glands (sympathetic)** | **ACh** | **Muscarinic (M3)** |
| Adrenal medulla (acts as a ganglion) | ACh | Nicotinic → releases adrenaline |
| Renal vessels | Dopamine | D1 |

> Sweat glands: sympathetic nerves, but ACh and muscarinic receptors.', '{"0": "α1 receptors mediate vasoconstriction and pupil dilation. **Apocrine** sweat glands (axilla) respond to adrenergic stimulation, but eccrine glands use ACh.\n\n**Would be correct if** the question asked about **vasoconstriction** in skin vessels.", "1": "β2 receptors relax bronchi and some vessels.\n\n**Would be correct if** the question asked about **bronchodilation**.", "2": "Nicotinic receptors are at **ganglia** and the neuromuscular junction.\n\n**Would be correct if** the question asked about the synapse between **pre- and postganglionic** neurons.", "3": "β1 receptors are on the heart and juxtaglomerular cells.\n\n**Would be correct if** the question asked how adrenaline **raises heart rate** or renin release."}'),
  ('PHS-0174', 'Physiology', 'Central nervous system', 'Gate control theory of pain', 'easy', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'After banging his elbow, a man rubs it and the pain eases. Which mechanism explains this?', '["Aβ touch fibres activate inhibitory interneurons in the dorsal horn, closing the gate on pain transmission", "Rubbing destroys C fibres", "Rubbing releases substance P", "Rubbing blocks Na+ channels in pain fibres", "Rubbing activates descending serotonin pathways only"]', 0, 0, '**Gate control theory (Melzack and Wall)**: large **Aβ** fibres (touch, vibration) excite **inhibitory interneurons** in the **substantia gelatinosa** (lamina II). These reduce the transmission of signals from **Aδ and C** pain fibres to projection neurons. Rubbing, massage and **TENS** use this.

```flow
Rubbing → Aβ fibres → excite inhibitory interneurons (substantia gelatinosa)
Interneurons inhibit dorsal horn projection neurons
Less pain signal up the spinothalamic tract
```

Descending pathways (**periaqueductal grey → raphe → enkephalin interneurons**) also close the gate; opioids act there.

> Touch fibres close the pain gate in the dorsal horn.', '{"1": "Rubbing does not destroy nerve fibres.\n\n**Would be correct if** the question asked about **capsaicin**, which depletes substance P from C fibres with repeated use.", "2": "Substance P **transmits** pain; releasing it would increase pain.\n\n**Would be correct if** the question asked which transmitter C fibres release in the **dorsal horn**.", "3": "Na+ channel block is how **local anaesthetics** work.\n\n**Would be correct if** the drug were **lidocaine**.", "4": "Descending serotonin and noradrenaline pathways do modulate pain, but simple rubbing works mainly through Aβ fibres at the segmental level.\n\n**Would be correct if** the question asked how **tricyclics or SNRIs** help chronic pain."}'),
  ('PHS-0175', 'Physiology', 'Central nervous system', 'Blood-brain barrier and CSF', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'What forms the blood-brain barrier, and which area lacks it so it can sense blood-borne toxins and trigger vomiting?', '["Fenestrated capillaries; choroid plexus", "Astrocyte foot processes alone; hypothalamus", "Arachnoid granulations; pineal gland", "Ependymal cells; cerebellum", "Tight junctions between capillary endothelial cells; area postrema"]', 0, 4, 'The **blood-brain barrier** is formed mainly by **tight junctions between non-fenestrated capillary endothelial cells**, supported by the **basement membrane** and **astrocyte foot processes**. Lipid-soluble substances (O2, CO2, alcohol, anaesthetics) cross; glucose and amino acids need carriers.

**Circumventricular organs** lack the barrier so they can sample blood:
- **Area postrema** (floor of the 4th ventricle): **chemoreceptor trigger zone** for vomiting
- **OVLT**: osmolality, fever (PGE2)
- **Subfornical organ**: thirst (angiotensin II)
- Median eminence, posterior pituitary: hormone release

**CSF** is made mainly by the **choroid plexus** (~500 mL/day) and absorbed by **arachnoid granulations** into the dural venous sinuses.

> BBB = endothelial tight junctions. Area postrema has none, so it detects toxins.', '{"0": "Fenestrated capillaries are **leaky**. The choroid plexus has fenestrated capillaries but a tight epithelial **blood-CSF** barrier.\n\n**Would be correct if** the question asked which structure **makes CSF**.", "1": "Astrocytes help induce the barrier, but the tight junctions are in endothelium. The hypothalamus has some barrier-free regions but is not the vomiting centre.\n\n**Would be correct if** the question asked which cells provide **foot processes** around brain capillaries.", "2": "Arachnoid granulations **absorb CSF**; the pineal gland lacks a barrier but is not linked to vomiting.\n\n**Would be correct if** the question asked where **CSF is absorbed**.", "3": "Ependymal cells line the ventricles.\n\n**Would be correct if** the question asked which cells **line the ventricles and central canal**."}'),
  ('PHS-0176', 'Physiology', 'Central nervous system', 'Narcolepsy', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 20-year-old falls asleep suddenly during the day, collapses with sudden muscle weakness when laughing, and has vivid dreams as he falls asleep. Loss of which neurons causes this?', '["Dopamine neurons in the substantia nigra", "Melatonin cells of the pineal gland", "Orexin (hypocretin) neurons in the lateral hypothalamus", "Histamine neurons of the tuberomammillary nucleus only", "Cholinergic neurons of the nucleus basalis"]', 2, 2, '**Narcolepsy type 1** is caused by loss of **orexin (hypocretin)** neurons in the **lateral hypothalamus**, often autoimmune (HLA-DQB1*06:02). Orexin stabilises wakefulness and suppresses REM. Without it, **REM intrudes** into wakefulness:
- **Excessive daytime sleepiness**
- **Cataplexy**: sudden loss of muscle tone triggered by emotion (REM atonia)
- **Hypnagogic/hypnopompic hallucinations**
- **Sleep paralysis**
- **Short REM latency** (sleep-onset REM on multiple sleep latency test)

Low **CSF orexin** confirms it. Treatment: **modafinil**, stimulants, **sodium oxybate**.

> Daytime sleep + cataplexy = narcolepsy = lost orexin neurons.', '{"0": "Dopamine loss in the nigra causes **Parkinson disease**.\n\n**Would be correct if** the patient had **tremor, rigidity and bradykinesia**.", "1": "Melatonin from the pineal controls circadian timing, not cataplexy.\n\n**Would be correct if** the question asked about **jet lag** treatment.", "3": "Histamine neurons promote wakefulness and are driven by orexin, but the primary loss in narcolepsy is orexin.\n\n**Would be correct if** the question asked why **sedating antihistamines** cause drowsiness.", "4": "Nucleus basalis neurons are lost in **Alzheimer disease**.\n\n**Would be correct if** the patient had progressive **memory loss**."}'),
  ('PHS-0177', 'Physiology', 'Central nervous system', 'Upper motor neuron lesion and spasticity', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'After a stroke affecting the internal capsule, the patient''s arm becomes spastic weeks later with brisk reflexes and an upgoing plantar response. What causes the spasticity?', '["Loss of descending inhibition increases γ and α motor neuron excitability, so stretch reflexes are exaggerated", "Direct damage to α motor neurons in the spinal cord", "Muscle fibrosis from disuse", "Loss of muscle spindles", "Increased Golgi tendon organ activity"]', 0, 0, '**Upper motor neuron** lesions remove descending inhibition (corticoreticular and reticulospinal) of spinal reflex circuits. **γ motor neurons** and **α motor neurons** become hyperexcitable, so **stretch reflexes** are exaggerated: **velocity-dependent** resistance (spasticity), **clasp-knife** response, **hyperreflexia**, **clonus** and **Babinski sign**. Early after the lesion there may be **spinal or cerebral shock** with flaccidity.

## Upper vs lower motor neuron lesions
| Feature | UMN | LMN |
|---|---|---|
| Tone | **↑ (spastic)** | ↓ (flaccid) |
| Reflexes | **↑** | ↓ or absent |
| Plantar | **Upgoing (Babinski)** | Downgoing |
| Wasting | Mild (disuse) | **Marked** |
| Fasciculations | No | **Yes** |

> UMN lesion: brakes off the spinal reflexes → spasticity and brisk reflexes.', '{"1": "Damage to α motor neurons causes a **lower** motor neuron picture: flaccid, wasted, areflexic.\n\n**Would be correct if** the patient had **polio** or motor neuron damage with fasciculations.", "2": "Disuse fibrosis causes contracture, not brisk reflexes or Babinski.\n\n**Would be correct if** the question asked about **fixed contractures** months after paralysis.", "3": "Spindles are intact; their reflex is exaggerated.\n\n**Would be correct if** the question asked about **sensory neuropathy** with loss of stretch reflexes.", "4": "Golgi tendon organ activity helps explain the **clasp-knife** give-way but does not cause spasticity.\n\n**Would be correct if** the question asked why resistance suddenly **gives way** when a spastic limb is moved."}'),
  ('PHS-0178', 'Physiology', 'Central nervous system', 'Brain energy metabolism', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'After a week of total fasting, what does the brain use for most of its energy?', '["Free fatty acids", "Glycogen stored in neurons", "Ketone bodies (β-hydroxybutyrate, acetoacetate)", "Amino acids directly", "Lactate from muscle only"]', 2, 2, 'Normally the brain uses **glucose** almost exclusively (~120 g/day), taken up via **GLUT1** (BBB) and **GLUT3** (neurons) without insulin. **Fatty acids** cannot cross the blood-brain barrier efficiently. In **prolonged starvation**, the liver makes **ketone bodies**, which cross the barrier (monocarboxylate transporters) and can supply about **two-thirds** of brain energy, sparing glucose and therefore muscle protein.

## Fuel in starvation
| Time | Main glucose source | Brain fuel |
|---|---|---|
| Hours | **Liver glycogen** | Glucose |
| 1–3 days | **Gluconeogenesis** (amino acids, lactate, glycerol) | Glucose |
| > 1 week | Gluconeogenesis falls (protein spared) | **Ketones** (+ some glucose) |

**Red cells** always need glucose (no mitochondria).

> Long fasting: the brain switches mainly to ketones.', '{"0": "Long-chain fatty acids cross the blood-brain barrier poorly, so the brain cannot rely on them.\n\n**Would be correct if** the question asked about **heart and skeletal muscle** fuel during fasting.", "1": "Brain glycogen (mainly in astrocytes) is tiny and lasts minutes.\n\n**Would be correct if** the question asked which organ''s glycogen keeps **blood glucose** up in the first day (liver).", "3": "Amino acids are used for **gluconeogenesis** in the liver, not burnt directly by the brain.\n\n**Would be correct if** the question asked about glucose supply in the **first few days** of fasting.", "4": "Lactate can be used by the brain, but it is not the main fuel in prolonged fasting.\n\n**Would be correct if** the question asked about the **Cori cycle** returning lactate to the liver."}'),
  ('PHS-0179', 'Physiology', 'Central nervous system', 'Thermoregulation in cold', 'easy', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man is exposed to cold weather. Which response increases heat production rather than reducing heat loss?', '["Cutaneous vasoconstriction", "Shivering thermogenesis", "Piloerection", "Curling up to reduce surface area", "Reduced sweating"]', 1, 1, 'The **posterior hypothalamus** coordinates responses to cold. They either **produce heat** or **conserve heat**.

| Type | Response |
|---|---|
| **Heat production** | **Shivering**, thyroid hormone (slow), brown fat (non-shivering thermogenesis, mainly infants, UCP1), voluntary activity |
| Heat conservation | **Skin vasoconstriction** (sympathetic α1), piloerection, behaviour (clothes, curling up) |

In heat, the **anterior hypothalamus** triggers sweating and skin vasodilation.

> Shivering makes heat; vasoconstriction keeps it in.', '{"0": "Vasoconstriction **conserves** heat by reducing skin blood flow.\n\n**Would be correct if** the question asked which response **reduces heat loss** most quickly.", "2": "Piloerection traps air and **reduces heat loss** (minor in humans).\n\n**Would be correct if** the question asked about a heat-conserving reflex causing **goosebumps**.", "3": "Curling up is behavioural **conservation**.\n\n**Would be correct if** the question asked about reducing the **surface area** exposed to cold.", "4": "Less sweating reduces **evaporative heat loss**.\n\n**Would be correct if** the question asked about a response that stops **evaporative** cooling."}'),
  ('PHS-0180', 'Physiology', 'Central nervous system', 'Generator (receptor) potentials', 'moderate', 'BRS Physiology Ch. 2; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'When a sensory receptor is stimulated more strongly, the brain receives a stronger signal. How is stimulus intensity encoded in the afferent nerve?', '["Larger action potentials in the afferent fibre", "Larger graded receptor potential → higher frequency of action potentials", "Longer-lasting single action potentials", "Faster conduction velocity in the same fibre", "Opening of chloride channels in the receptor"]', 1, 1, 'A stimulus opens ion channels in the receptor membrane, producing a **graded receptor (generator) potential**. A larger stimulus gives a **larger** generator potential, which drives **more action potentials per second** in the afferent fibre (**frequency coding**). Stronger stimuli also recruit **more receptors** (population coding). Action potentials themselves are **all-or-none**; their size does not change.

```flow
Stimulus → receptor channels open
Graded generator potential (size ∝ stimulus)
Reaches threshold at first node / trigger zone
Action potential frequency ∝ generator potential
Brain reads frequency + number of active fibres = intensity
```

| Adaptation | Example |
|---|---|
| Rapid (phasic) | Pacinian, Meissner, hair follicle |
| Slow (tonic) | Merkel, Ruffini, muscle spindle, nociceptors, baroreceptors |

> Intensity is coded by firing frequency, not action potential size.', '{"0": "Action potentials are **all-or-none**; they do not get bigger.\n\n**Would be correct if** the question asked about the **generator potential**, which is graded.", "2": "Action potential duration is fixed for a given fibre.\n\n**Would be correct if** the question asked about **cardiac** action potentials, whose duration varies with heart rate.", "3": "Conduction velocity is fixed by fibre diameter and myelin.\n\n**Would be correct if** the question asked what makes **Aα** fibres faster than C fibres.", "4": "Most sensory receptors open **cation** channels, causing depolarisation.\n\n**Would be correct if** the question asked about **inhibitory** synapses."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Central nervous system'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0161' AND 'PHS-0180';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 180) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 180);
