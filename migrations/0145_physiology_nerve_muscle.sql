-- PGET Paper I and FCPS Part 1: Physiology, Nerve and muscle, 20 questions (PHS-0021 to PHS-0040).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0021', 'Physiology', 'Nerve and muscle', 'Ionic basis of the action potential', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'During a nerve action potential, what ends the upstroke and starts repolarisation?', '["Activation of the Na+-K+ ATPase pumping Na+ out", "Opening of Cl- channels letting Cl- in", "Closure of K+ leak channels", "Opening of voltage-gated Ca2+ channels", "Closure of Na+ channel inactivation gates and opening of voltage-gated K+ channels"]', 0, 4, 'The upstroke is caused by **voltage-gated Na+ channels** opening (activation gates, **m gates**) and Na+ rushing in. Depolarisation also slowly closes the **inactivation gates (h gates)**. As they close, Na+ entry stops. At the same time **voltage-gated K+ channels** open, K+ leaves, and the membrane **repolarises**. The K+ channels close slowly, causing the **undershoot (hyperpolarising afterpotential)**.

## Phases of the nerve action potential
| Phase | Main event | Potential heads towards |
|---|---|---|
| Resting | K+ leak | E(K) ≈ −90 mV |
| **Upstroke** | **Na+ activation gates open** | E(Na) ≈ +65 mV |
| **Repolarisation** | **Na+ inactivation gates close + K+ channels open** | E(K) |
| Undershoot | K+ conductance still high | Closer to E(K) |

```flow
Threshold reached → Na+ activation gates open (fast)
Na+ influx → upstroke
Inactivation gates close (slow) + K+ channels open
K+ efflux → repolarisation
K+ channels still open → undershoot
```

> Na+ in for the upstroke; inactivation plus K+ out for the downstroke.', '{"0": "The pump is far too slow to repolarise a single action potential and moves only a tiny fraction of the ions involved. It restores gradients over many impulses.\n\n**Would be correct if** the question asked what **restores the ion gradients** after a long train of impulses.", "1": "Cl- channels are not part of the normal nerve action potential.\n\n**Would be correct if** the question asked about **GABA-A** or glycine **inhibitory** synapses.", "2": "Closing K+ channels would oppose repolarisation, not cause it.\n\n**Would be correct if** the question asked how some transmitters cause **slow excitation**, by closing K+ channels (e.g. M current).", "3": "Ca2+ channels drive the plateau in cardiac ventricular cells and the upstroke in the SA node, not the nerve downstroke.\n\n**Would be correct if** the question asked about the **plateau (phase 2) of the ventricular action potential**."}'),
  ('PHS-0022', 'Physiology', 'Nerve and muscle', 'Refractory periods', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A nerve is given a second stimulus 0.5 ms after the first action potential began. No second action potential occurs, however strong the stimulus. Why?', '["K+ conductance is lower than at rest", "Most Na+ channel inactivation gates are still closed (absolute refractory period)", "The Na+-K+ pump has stopped", "The threshold has fallen below resting potential", "Ca2+ has accumulated inside the axon"]', 1, 1, 'During the **absolute refractory period** no stimulus can fire a second action potential, because the **Na+ inactivation gates are closed** and must reset at negative potentials before the channels can open again. During the **relative refractory period** a stronger than normal stimulus is needed, because some Na+ channels are still inactivated and **K+ conductance is high** (the membrane is near E(K)).

## Refractory periods
| | Absolute | Relative |
|---|---|---|
| Timing | Upstroke and most of repolarisation | End of repolarisation and undershoot |
| Can it fire? | **No, never** | **Yes, with a larger stimulus** |
| Cause | **Na+ inactivation gates closed** | Some Na+ channels still inactivated + high K+ conductance |

Effects: refractory periods **limit firing frequency** and keep conduction **one-way** along the axon.

> Absolute refractory = inactivation gates shut; no stimulus is big enough.', '{"0": "K+ conductance is **higher** than at rest after an action potential, which helps explain the relative refractory period.\n\n**Would be correct if** the stem said K+ conductance was **higher**, and the question asked about the **relative** refractory period.", "2": "The pump is not needed for each action potential, and it has not stopped.\n\n**Would be correct if** the nerve were poisoned for a long time with **ouabain**, slowly losing its gradients.", "3": "A threshold below the resting potential would make the nerve fire spontaneously, not stop it firing.\n\n**Would be correct if** the question asked about **low extracellular Ca2+**, which moves threshold closer to rest and causes tetany.", "4": "Axonal Ca2+ does not control nerve refractoriness.\n\n**Would be correct if** the question asked what triggers **transmitter release** at the nerve terminal."}'),
  ('PHS-0023', 'Physiology', 'Nerve and muscle', 'Conduction velocity', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which nerve fibre conducts impulses fastest?', '["A small-diameter myelinated fibre", "A large-diameter myelinated fibre", "A large-diameter unmyelinated fibre", "A small-diameter unmyelinated fibre", "A fibre with a high membrane capacitance"]', 1, 1, 'Conduction velocity rises with **larger diameter** (lower internal resistance) and with **myelination** (lower capacitance and higher membrane resistance). In myelinated fibres the action potential jumps from node to node: **saltatory conduction**.

## Nerve fibre types
| Fibre | Myelin | Diameter | Speed | Job |
|---|---|---|---|---|
| **Aα (Ia, Ib)** | Yes | **Largest** | **Fastest** (70–120 m/s) | Muscle spindle, Golgi tendon organ, α motor neuron |
| Aβ | Yes | Large | Fast | Touch, pressure |
| Aγ | Yes | Medium | | γ motor neurons |
| Aδ | Yes, thin | Small | 5–30 m/s | **Fast, sharp pain**, cold |
| B | Yes, thin | Small | | Preganglionic autonomic |
| **C** | **No** | **Smallest** | **Slowest** (0.5–2 m/s) | **Slow burning pain**, warmth, postganglionic autonomic |

```flow
? What speeds conduction? | Larger diameter: lower internal resistance | Myelin: lower capacitance, saltatory conduction
```

> Big and myelinated = fast (Aα). Thin and bare = slow (C).', '{"0": "Myelinated but thin fibres such as **Aδ** are slower than large myelinated ones.\n\n**Would be correct if** the question asked which fibre carries **sharp, well-localised pain**.", "2": "A large unmyelinated fibre lacks saltatory conduction. In mammals the large myelinated fibre is far faster.\n\n**Would be correct if** the animal were a **squid**, whose giant unmyelinated axon conducts fast purely by its size.", "3": "Small unmyelinated (C) fibres are the **slowest**.\n\n**Would be correct if** the question asked which fibre is **slowest** or carries **dull burning pain**.", "4": "High capacitance **slows** conduction, because more charge is needed to depolarise each length of membrane. Myelin reduces capacitance.\n\n**Would be correct if** the question asked what happens in **demyelination**, where capacitance rises."}'),
  ('PHS-0024', 'Physiology', 'Nerve and muscle', 'Multiple sclerosis and demyelination', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In multiple sclerosis, demyelinated axons conduct slowly or not at all. Symptoms often worsen with a hot bath (Uhthoff phenomenon). What is the basic reason conduction fails?', '["Na+ channels are destroyed along the whole axon", "Current leaks out across the bare internode, so too little reaches the next node to bring it to threshold", "Myelin is needed to make the action potential at each node", "Demyelinated axons cannot carry K+ currents", "Demyelination increases the internal resistance of the axon"]', 1, 1, 'Myelin raises **membrane resistance** and lowers **capacitance**, so current from one node flows down the axon to the next node with little loss. Without myelin, current **leaks out** and is used to charge the larger capacitance of the bare membrane. Too little reaches the next node, so conduction slows or **blocks**. Bare internodes also have few Na+ channels to regenerate the impulse. Heat shortens Na+ channel opening, reducing the safety factor further.

```flow
Myelin lost from internode
Membrane resistance falls, capacitance rises
Local current leaks out before reaching the next node
Next node fails to reach threshold
Conduction slows or blocks → symptoms (worse with heat)
```

## Demyelinating diseases
| | CNS | PNS |
|---|---|---|
| Cell lost | Oligodendrocyte myelin | Schwann cell myelin |
| Disease | **Multiple sclerosis** | **Guillain-Barré syndrome** |

> Myelin keeps the current in; without it, current leaks and the impulse fails.', '{"0": "Na+ channels at the nodes are not destroyed first. The main problem is current leak. Bare internodes have few Na+ channels to begin with.\n\n**Would be correct if** the question asked about **tetrodotoxin** poisoning, which blocks Na+ channels everywhere.", "2": "Myelin does not make action potentials. They are generated at the **nodes of Ranvier**, which have dense Na+ channels.\n\n**Would be correct if** the question asked **where** action potentials are generated in a myelinated axon.", "3": "K+ currents are not the problem in demyelination.\n\n**Would be correct if** the question asked about **4-aminopyridine (fampridine)**, which blocks exposed K+ channels and can improve conduction in MS.", "4": "Internal resistance depends on axon **diameter**, not myelin. Demyelination lowers membrane resistance.\n\n**Would be correct if** the question asked why **thin** axons conduct slowly."}'),
  ('PHS-0025', 'Physiology', 'Nerve and muscle', 'Neuromuscular junction sequence', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which step at the neuromuscular junction directly triggers the release of acetylcholine from the motor nerve terminal?', '["Na+ entry through nicotinic receptors on the end-plate", "Breakdown of ACh by acetylcholinesterase", "Reuptake of choline into the terminal", "K+ exit from the nerve terminal", "Ca2+ entry through voltage-gated Ca2+ channels in the terminal"]', 0, 4, 'When the action potential reaches the terminal, **voltage-gated Ca2+ channels (P/Q type)** open. Ca2+ entry makes **ACh vesicles fuse** with the membrane (via SNARE proteins such as synaptobrevin and SNAP-25), releasing ACh into the cleft.

```flow
Action potential reaches the terminal
Voltage-gated Ca2+ channels open → Ca2+ enters
Vesicles fuse (SNARE proteins) → ACh released
ACh binds nicotinic receptors → Na+ and K+ flow → end-plate potential
EPP depolarises muscle to threshold → muscle action potential
Acetylcholinesterase breaks down ACh; choline is taken back up
```

## What blocks each step
| Step | Blocker or disease |
|---|---|
| **Ca2+ entry** | **Lambert-Eaton** (antibodies to Ca2+ channels), Mg2+ |
| Vesicle fusion | **Botulinum toxin** (cleaves SNAREs) |
| ACh binding | **Curare**; **myasthenia gravis** (antibodies) |
| ACh breakdown | Neostigmine, organophosphates (inhibit AChE) |
| Choline reuptake | **Hemicholinium** |

> Ca2+ in = ACh out.', '{"0": "Na+ entry through nicotinic receptors happens **after** ACh is released, on the muscle side.\n\n**Would be correct if** the question asked what produces the **end-plate potential**.", "1": "AChE breaks ACh down after it has acted, ending the signal.\n\n**Would be correct if** the question asked what **ends** the action of ACh.", "2": "Choline reuptake is for **resynthesis** of ACh, not release.\n\n**Would be correct if** the question asked which step **hemicholinium** blocks.", "3": "K+ exit repolarises the terminal; it does not release ACh.\n\n**Would be correct if** the question asked what **repolarises** the nerve terminal."}'),
  ('PHS-0026', 'Physiology', 'Nerve and muscle', 'Myasthenia gravis', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 28-year-old woman has drooping eyelids and double vision that worsen through the day and improve after rest. Edrophonium briefly improves her ptosis. What is the basic defect at the neuromuscular junction?', '["Antibodies reduce the number of nicotinic ACh receptors, so the end-plate potential is smaller", "Antibodies block presynaptic Ca2+ channels, so less ACh is released", "Toxin cleaves SNARE proteins, so no ACh is released", "The muscle fibres lack dystrophin", "Muscle ryanodine receptors release too little Ca2+"]', 0, 0, 'In **myasthenia gravis**, antibodies against the **nicotinic ACh receptor** reduce receptor numbers. ACh release is normal, but the **end-plate potential is smaller** and may not reach threshold, especially with repeated firing, so weakness **worsens with use**. **AChE inhibitors** (edrophonium for testing, **pyridostigmine** for treatment) let ACh last longer and act on the remaining receptors.

## Myasthenia gravis vs Lambert-Eaton
| | **Myasthenia gravis** | Lambert-Eaton |
|---|---|---|
| Antibody target | **Postsynaptic nicotinic ACh receptor** | **Presynaptic voltage-gated Ca2+ channel** |
| Muscles | **Ocular first** (ptosis, diplopia), bulbar | Proximal limbs; autonomic symptoms |
| With repeated use | **Weaker** | **Stronger** (Ca2+ builds up) |
| Repetitive nerve stimulation | Decrement | **Increment** |
| Associations | **Thymoma**, thymic hyperplasia | **Small cell lung cancer** |
| AChE inhibitor response | **Good** | Poor |

> Ptosis worse at the end of the day + better with edrophonium = myasthenia gravis (receptor antibodies).', '{"1": "Ca2+ channel antibodies cause **Lambert-Eaton syndrome**, where strength **improves** with repeated effort.\n\n**Would be correct if** the patient were a smoker with **proximal weakness that improves with use** and small cell lung cancer.", "2": "SNARE cleavage is caused by **botulinum toxin**, giving descending flaccid paralysis with dilated pupils.\n\n**Would be correct if** the patient had eaten **home-canned food** and developed sudden descending paralysis.", "3": "Dystrophin loss damages the muscle fibre itself, gives progressive weakness from childhood and raised CK, and does not fluctuate or respond to edrophonium.\n\n**Would be correct if** the patient were a **young boy** with calf pseudohypertrophy and a **Gowers sign** (Duchenne dystrophy).", "4": "Ryanodine receptors act inside the muscle after the end-plate. Edrophonium would not help a ryanodine problem.\n\n**Would be correct if** the question asked about **central core disease** or excitation-contraction coupling defects."}'),
  ('PHS-0027', 'Physiology', 'Nerve and muscle', 'Excitation-contraction coupling in skeletal muscle', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In skeletal muscle, the action potential spreads down the T tubules. Which event directly opens the Ca2+ release channels of the sarcoplasmic reticulum?', '["Ca2+ entering through L-type channels and triggering Ca2+ release", "A voltage-driven change in shape of the dihydropyridine receptor, mechanically linked to the ryanodine receptor", "IP3 binding to receptors on the sarcoplasmic reticulum", "cAMP activating protein kinase A", "Ca2+ binding to troponin C"]', 1, 1, 'In **skeletal muscle**, T-tubule depolarisation changes the shape of the **dihydropyridine receptor (DHPR)**, a voltage sensor. It is **mechanically coupled** to the **ryanodine receptor (RyR1)** of the sarcoplasmic reticulum, which opens and releases Ca2+. Extracellular Ca2+ is **not needed**.

In **cardiac muscle**, Ca2+ entering through the DHPR (L-type channel) **triggers** Ca2+ release from RyR2: **Ca2+-induced Ca2+ release**.

```flow
Action potential down the T tubule
DHPR changes shape (voltage sensor)
RyR1 opens (mechanical link)
Ca2+ released from SR
Ca2+ binds troponin C → tropomyosin moves → cross-bridges form
SERCA pumps Ca2+ back → relaxation
```

## Skeletal vs cardiac coupling
| | Skeletal | Cardiac |
|---|---|---|
| DHPR → RyR link | **Mechanical** | **Ca2+-induced Ca2+ release** |
| Needs extracellular Ca2+? | No | **Yes** |
| RyR type | RyR1 | RyR2 |

RyR1 mutation → **malignant hyperthermia** with volatile anaesthetics and succinylcholine; treat with **dantrolene**.

> Skeletal: DHPR pulls RyR open. Cardiac: Ca2+ opens RyR.', '{"0": "This is **Ca2+-induced Ca2+ release**, the mechanism in **cardiac** muscle.\n\n**Would be correct if** the question asked about **ventricular muscle**.", "2": "IP3 releases Ca2+ from the SR in **smooth muscle** (Gq pathway), not in skeletal muscle coupling.\n\n**Would be correct if** the question asked how **α1 agonists contract smooth muscle**.", "3": "cAMP and PKA modulate cardiac contractility; they do not open RyR1 in skeletal muscle.\n\n**Would be correct if** the question asked how **β1 stimulation** increases cardiac Ca2+ release.", "4": "Ca2+ binding to troponin C happens **after** Ca2+ is released.\n\n**Would be correct if** the question asked what lets the **cross-bridge cycle start**."}'),
  ('PHS-0028', 'Physiology', 'Nerve and muscle', 'Malignant hyperthermia', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'During general anaesthesia with sevoflurane and succinylcholine, a patient develops masseter rigidity, rising end-tidal CO2, tachycardia and a temperature of 40 °C. Which drug acts on the defective protein?', '["Paracetamol, which lowers the hypothalamic set point", "Neostigmine, which inhibits acetylcholinesterase", "Bromocriptine, which stimulates dopamine D2 receptors", "Verapamil, which blocks L-type Ca2+ channels", "Dantrolene, which blocks Ca2+ release through the ryanodine receptor"]', 0, 4, 'This is **malignant hyperthermia**, usually from a mutation of **RyR1** (autosomal dominant). Volatile anaesthetics and succinylcholine make RyR1 release Ca2+ uncontrollably. Muscles contract continuously, burn ATP, and produce **heat, CO2, lactate and K+**. **Dantrolene** blocks Ca2+ release from RyR1.

```flow
Volatile anaesthetic / succinylcholine
Mutant RyR1 leaks Ca2+ from SR
Sustained contraction (rigidity) + high metabolism
↑ CO2, ↑ temperature, ↑ K+, acidosis, rhabdomyolysis
Treatment: stop the trigger, give dantrolene, cool
```

## Hyperthermia syndromes
| Syndrome | Trigger | Treatment |
|---|---|---|
| **Malignant hyperthermia** | **Anaesthetics, succinylcholine** | **Dantrolene** |
| Neuroleptic malignant syndrome | Antipsychotics (D2 block) | Dantrolene, **bromocriptine** |
| Serotonin syndrome | SSRIs, MAOIs, tramadol | **Cyproheptadine** |

> Rigidity + rising CO2 + fever in theatre = malignant hyperthermia = dantrolene.', '{"0": "The set point is normal; heat comes from muscle. Antipyretics do not work.\n\n**Would be correct if** the fever came from **infection** (pyrogens raising the set point).", "1": "Neostigmine reverses non-depolarising block. It would not stop Ca2+ leak.\n\n**Would be correct if** the question asked how to **reverse rocuronium or vecuronium**.", "2": "Bromocriptine is used in **neuroleptic malignant syndrome**, caused by dopamine block.\n\n**Would be correct if** the patient had started **haloperidol** and developed rigidity and fever over days.", "3": "L-type channel blockers do not stop RyR1 release and can be dangerous with dantrolene (hyperkalaemia).\n\n**Would be correct if** the question asked about controlling **supraventricular tachycardia** or rate in AF."}'),
  ('PHS-0029', 'Physiology', 'Nerve and muscle', 'Cross-bridge cycle and rigor', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Several hours after death, the muscles become stiff (rigor mortis). Which step of the cross-bridge cycle is blocked?', '["Myosin cannot detach from actin, because ATP is needed for detachment", "Ca2+ cannot bind troponin C", "Myosin heads cannot hydrolyse ATP to cock themselves", "Tropomyosin cannot move off the actin binding sites", "Phosphate cannot be released for the power stroke"]', 0, 0, 'In the cross-bridge cycle, **binding of ATP** to myosin makes it **release actin**. After death ATP runs out, so myosin stays **locked to actin** in the rigor state, and muscles become stiff. Ca2+ has leaked from the SR, so binding sites are already exposed.

```flow
Rigor: myosin bound to actin (no ATP)
ATP binds → myosin releases actin
ATP hydrolysed → myosin head cocked (ADP + Pi bound)
Myosin binds actin (needs Ca2+ on troponin C)
Pi released → power stroke
ADP released → back to rigor state
```

| Step | Needs |
|---|---|
| **Detachment** | **ATP binding** |
| Cocking the head | ATP hydrolysis |
| Binding actin | Ca2+-troponin C moves tropomyosin |
| Power stroke | Pi release |
| Relaxation | **SERCA** pumps Ca2+ back (uses ATP) |

> No ATP, no detachment: rigor.', '{"1": "Ca2+ binding is not the block; Ca2+ is plentiful after death as the SR leaks.\n\n**Would be correct if** the question asked why muscle **cannot contract** in very low Ca2+.", "2": "Hydrolysis follows detachment. The block is earlier: myosin never lets go.\n\n**Would be correct if** the question asked which step **cocks the myosin head** into its high-energy state.", "3": "Tropomyosin has already moved because Ca2+ is high.\n\n**Would be correct if** the question asked what happens when **Ca2+ is removed** from troponin C (relaxation).", "4": "Pi release triggers the power stroke; it does not need ATP itself.\n\n**Would be correct if** the question asked which event **causes the power stroke**."}'),
  ('PHS-0030', 'Physiology', 'Nerve and muscle', 'Tetanus and summation', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'When a motor nerve is stimulated at a high frequency, the muscle force rises far above that of a single twitch and becomes a smooth sustained contraction. What causes this?', '["Each action potential is larger at high frequency", "More ACh is released per impulse at high frequency", "Ca2+ stays high in the sarcoplasm because there is no time to pump it back between stimuli", "The refractory period of skeletal muscle is longer than the twitch", "Muscle fibres become electrically coupled at high frequency"]', 2, 2, 'One action potential releases a standard amount of Ca2+ and gives a **twitch**. In skeletal muscle the action potential is very short compared with the twitch, so new stimuli can arrive **before Ca2+ is pumped back** by SERCA. Ca2+ stays high, cross-bridges keep cycling, and force **summates** into **tetanus**.

## Why skeletal muscle can be tetanised but cardiac muscle cannot
| | Skeletal | Cardiac |
|---|---|---|
| Action potential | ~2–5 ms | **~250 ms** (long plateau) |
| Twitch | Longer than action potential | About as long as action potential |
| Refractory period | Short | **Long** (covers most of contraction) |
| Tetanus possible? | **Yes** | **No** (heart must relax to fill) |

> High frequency keeps Ca2+ high: summation and tetanus.', '{"0": "Action potentials are all-or-none and do not grow at high frequency.\n\n**Would be correct if** the question asked about graded **end-plate potentials**, which can summate.", "1": "ACh release usually **falls** slightly with repeated high-frequency firing, and each impulse already gives a large safety margin.\n\n**Would be correct if** the patient had **Lambert-Eaton syndrome**, where release rises with repeated stimulation.", "3": "Skeletal muscle has a **short** refractory period, which is why tetanus can occur. A long one would prevent tetanus, as in the heart.\n\n**Would be correct if** the question asked why **cardiac** muscle **cannot** be tetanised.", "4": "Skeletal muscle fibres are not electrically coupled; each is driven by its own motor neuron.\n\n**Would be correct if** the question asked about **unitary (single-unit) smooth muscle** or cardiac muscle, linked by gap junctions."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0031', 'Physiology', 'Nerve and muscle', 'Smooth muscle contraction', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Smooth muscle has no troponin. How does a rise in intracellular Ca2+ start contraction in smooth muscle?', '["Ca2+ binds troponin C on the thin filament", "Ca2+ binds tropomyosin directly and moves it", "Ca2+ activates myosin light chain phosphatase", "Ca2+-calmodulin activates myosin light chain kinase, which phosphorylates myosin", "Ca2+ opens ryanodine receptors that bind actin"]', 3, 3, 'In smooth muscle, Ca2+ binds **calmodulin**. The Ca2+-calmodulin complex activates **myosin light chain kinase (MLCK)**, which **phosphorylates the regulatory light chain of myosin**. Phosphorylated myosin can form cross-bridges with actin. Regulation is on the **thick filament**, not the thin filament.

```flow
Ca2+ enters (L-type channels) or is released (IP3 receptors)
Ca2+ binds calmodulin
Ca2+-calmodulin activates MLCK
Myosin light chain phosphorylated
Cross-bridge cycling → contraction
Myosin light chain phosphatase → relaxation
```

## Skeletal vs smooth muscle
| | Skeletal | Smooth |
|---|---|---|
| Ca2+ binds | **Troponin C** (thin filament) | **Calmodulin** |
| Switch | Tropomyosin moves | **Myosin phosphorylated** by MLCK |
| Ca2+ source | SR only | SR + **extracellular** |
| Speed | Fast | Slow; **latch state** keeps tone cheaply |
| Relaxation | Ca2+ pumped back | Ca2+ falls + **MLC phosphatase** (cGMP helps) |

> Smooth muscle: Ca2+-calmodulin → MLCK → phosphorylated myosin.', '{"0": "Troponin C is the Ca2+ sensor of **skeletal and cardiac** muscle. Smooth muscle has no troponin.\n\n**Would be correct if** the question asked about **skeletal** muscle.", "1": "Ca2+ does not bind tropomyosin in any muscle type. In striated muscle it moves tropomyosin through troponin.\n\n**Would be correct if** the stem asked what **moves** tropomyosin in skeletal muscle (troponin C after binding Ca2+).", "2": "Myosin light chain phosphatase **removes** the phosphate and causes **relaxation**. It is activated by cGMP-PKG, not by Ca2+.\n\n**Would be correct if** the question asked how **nitric oxide** relaxes smooth muscle.", "4": "Ryanodine receptors release Ca2+ from stores; they do not bind actin.\n\n**Would be correct if** the question asked which channel releases Ca2+ from the SR in **skeletal** muscle."}'),
  ('PHS-0032', 'Physiology', 'Nerve and muscle', 'Length-tension relationship', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A skeletal muscle is stretched to different lengths before being stimulated. Active tension is greatest at a middle length and lower when the muscle is either much shorter or much longer. Why is active tension lower at long lengths?', '["Passive tension from connective tissue stops active contraction", "Ca2+ release from the SR falls with stretch", "Thick and thin filaments overlap less, so fewer cross-bridges can form", "Thin filaments overlap each other and collide", "Myosin ATPase activity falls with stretch"]', 2, 2, '**Active tension** depends on how many **cross-bridges** can form, which depends on **overlap** between thick and thin filaments. It is greatest at the **optimal length** (resting length, sarcomere about 2.0–2.2 µm). When stretched, overlap falls and fewer cross-bridges form. When very short, thin filaments **overlap each other** and thick filaments hit the Z lines.

## Length-tension
| Muscle length | Overlap | Active tension |
|---|---|---|
| Very short | Thin filaments overlap each other | Low |
| **Optimal (resting)** | **Maximal useful overlap** | **Maximal** |
| Long | Little overlap | Low |

**Total tension = active + passive.** Passive tension rises with stretch.

In the heart this is the basis of the **Frank-Starling law**: more filling stretches fibres towards optimal length and raises stroke volume.

> Active tension follows filament overlap.', '{"0": "Passive tension **adds** to total tension at long lengths. It does not stop active contraction.\n\n**Would be correct if** the question asked why **total** tension rises at long muscle lengths.", "1": "Ca2+ release does not fall significantly with stretch in skeletal muscle. In cardiac muscle stretch actually **raises** troponin Ca2+ sensitivity.\n\n**Would be correct if** the question asked about a Ca2+ release problem, such as **dantrolene** treatment.", "3": "Thin filaments overlap each other at **short** lengths, not long ones.\n\n**Would be correct if** the question asked why tension falls when the muscle is **very short**.", "4": "Myosin ATPase activity does not change with length; it mainly sets the **speed** of contraction.\n\n**Would be correct if** the question asked why **fast-twitch** fibres shorten faster than slow ones."}'),
  ('PHS-0033', 'Physiology', 'Nerve and muscle', 'Sarcomere bands during contraction', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'When a skeletal muscle fibre contracts and its sarcomeres shorten, which band keeps the same length?', '["I band", "H zone", "A band", "Distance between Z lines", "Sarcomere length"]', 2, 2, 'In the **sliding filament** model, filaments do not shorten; thin filaments **slide over** thick filaments. The **A band** is the length of the **thick filaments**, so it stays the same.

## What changes in contraction?
| Part | Contains | During contraction |
|---|---|---|
| **A band** | **Whole thick filament** (with overlapping thin) | **No change** |
| I band | Thin filaments only | **Shortens** |
| H zone | Thick filaments only | **Shortens** |
| Z to Z (sarcomere) | | Shortens |

```flow
? Does it contain the thick filament end to end? | Yes: A band (constant) | No: I band and H zone shrink
```

> A band is Always the same; the H and I bands shrink.', '{"0": "The I band contains thin filaments only. It **shortens** as thin filaments slide in.\n\n**Would be correct if** the question asked which band **shortens** and contains only **thin** filaments.", "1": "The H zone contains thick filaments only. It **shortens** as thin filaments slide towards the M line.\n\n**Would be correct if** the question asked which zone contains only **thick** filaments.", "3": "Z lines move closer together during contraction.\n\n**Would be correct if** the question asked what **marks the ends** of a sarcomere.", "4": "Sarcomere length **shortens** during contraction; that is what contraction means.\n\n**Would be correct if** the question asked what **does change** in every contraction."}'),
  ('PHS-0034', 'Physiology', 'Nerve and muscle', 'Motor units and recruitment', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'When a person slowly increases grip force, small motor units are activated first and large ones later. What is this principle called, and why are small units recruited first?', '["Size principle: large motor neurons have the lowest threshold", "All-or-none law: every unit fires together", "Frequency coding: all units fire at higher rates together", "Size principle: small motor neurons have the highest input resistance and reach threshold first", "Reciprocal inhibition: large units are inhibited at first"]', 3, 3, 'The **size principle (Henneman)**: as drive increases, **small motor neurons** are recruited first because their small surface gives a **high input resistance**, so a given synaptic current depolarises them more. Small motor units are **slow-twitch, fatigue-resistant** and give fine control. Large, fast, fatigable units join only for strong efforts.

## Fibre types
| | Type I (slow) | Type II (fast) |
|---|---|---|
| Motor unit size | Small | Large |
| Recruited | **First** | Later |
| Colour | Red (myoglobin, mitochondria) | White |
| Metabolism | Oxidative | Glycolytic |
| Fatigue | Resistant | Fatigable |
| Example | Postural muscles (soleus) | Eye muscles, sprinting |

Force is graded by **recruiting more units** and by **raising firing rate**.

> Small units first: size principle.', '{"0": "Large motor neurons have the **lowest** input resistance and need **more** current to reach threshold, so they are recruited last.\n\n**Would be correct if** the question asked which units are recruited **last** for maximal force.", "1": "The all-or-none law applies to a single action potential or motor unit, not to the whole muscle.\n\n**Would be correct if** the question asked about **one motor unit**: once its neuron fires, all its fibres contract.", "2": "Rate coding adds force, but recruitment order follows the size principle.\n\n**Would be correct if** the question asked how force increases **after all units are recruited**.", "4": "Reciprocal inhibition relaxes the **antagonist** muscle during a movement.\n\n**Would be correct if** the question asked why the **triceps relaxes** during a biceps reflex or contraction."}'),
  ('PHS-0035', 'Physiology', 'Nerve and muscle', 'Hypocalcaemia and excitability', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'After a total thyroidectomy, a patient develops tingling around the mouth and carpal spasm when a BP cuff is inflated (Trousseau sign). Why does low plasma Ca2+ cause this?', '["Low Ca2+ hyperpolarises nerves and they fire on rebound", "Low Ca2+ increases ACh release at the neuromuscular junction", "Low extracellular Ca2+ lowers the threshold of Na+ channels, so nerves fire spontaneously", "Low Ca2+ increases Ca2+ release from the muscle SR", "Low Ca2+ blocks K+ channels and prolongs the action potential"]', 2, 2, 'Extracellular Ca2+ **stabilises Na+ channels**; it binds near the channel and raises the voltage needed to open them. When Ca2+ is low, Na+ channels open more easily, the **threshold moves closer to the resting potential**, and peripheral nerves **fire spontaneously**. This causes paraesthesia and **tetany**. Low Ca2+ does **not** increase transmitter release (that needs Ca2+).

```flow
Parathyroid glands removed or damaged
Plasma Ca2+ falls
Na+ channels open at less depolarised potentials
Threshold nearer rest → spontaneous firing of nerves
Perioral tingling, carpopedal spasm, Chvostek and Trousseau signs, long QT
```

## Ca2+ and excitability
| Plasma Ca2+ | Nerve excitability | Features |
|---|---|---|
| **Low** | **Increased** | Tetany, paraesthesia, seizures, **long QT** |
| High | Decreased | Weakness, constipation, confusion, **short QT** |

> Low Ca2+ makes nerves twitchy: threshold drops, tetany follows.', '{"0": "Low Ca2+ does not hyperpolarise nerves. Its effect is on the Na+ channel threshold.\n\n**Would be correct if** the question asked about **anode-break excitation**, where a nerve fires after hyperpolarisation ends.", "1": "ACh release needs Ca2+ entry, so low Ca2+ would **reduce** release. Tetany comes from the nerve firing more often.\n\n**Would be correct if** the question asked about **high Mg2+ or low Ca2+ at the terminal** reducing transmission.", "3": "Skeletal muscle SR release does not depend on extracellular Ca2+, and tetany here starts in the nerves.\n\n**Would be correct if** the question asked about **malignant hyperthermia**.", "4": "Low Ca2+ does prolong the **cardiac** QT, but the nerve tetany is due to a lowered Na+ channel threshold, not K+ channel block.\n\n**Would be correct if** the question asked about **long QT** on the ECG in hypocalcaemia (longer phase 2)."}'),
  ('PHS-0036', 'Physiology', 'Nerve and muscle', 'Botulinum toxin', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'An infant who was given honey develops constipation, a weak cry, poor feeding and floppy limbs. What does the toxin do at the neuromuscular junction?', '["Cleaves SNARE proteins so ACh vesicles cannot fuse and release ACh", "Blocks nicotinic receptors on the end-plate", "Inhibits acetylcholinesterase", "Blocks choline reuptake into the terminal", "Blocks voltage-gated Na+ channels on the axon"]', 0, 0, '**Clostridium botulinum** spores in honey germinate in the infant''s gut and make **botulinum toxin**, a protease that **cleaves SNARE proteins** (SNAP-25, synaptobrevin, syntaxin). ACh vesicles cannot fuse, so **no ACh is released** at the neuromuscular junction or autonomic synapses. This causes **descending flaccid paralysis** with constipation and dilated pupils (**floppy baby syndrome**).

## Toxins and drugs at the neuromuscular junction
| Agent | Action | Effect |
|---|---|---|
| **Botulinum toxin** | **Cleaves SNAREs → no ACh release** | Flaccid paralysis |
| Tetanus toxin | Cleaves synaptobrevin in **inhibitory** interneurons (GABA, glycine) | **Spastic** paralysis |
| α-bungarotoxin, **curare** | Block nicotinic receptor | Flaccid paralysis |
| **Organophosphates** | Inhibit AChE | Excess ACh |
| **Hemicholinium** | Blocks choline reuptake | Depletes ACh |
| Tetrodotoxin | Blocks Na+ channels | No action potentials |

> Botulinum: no ACh release, floppy. Tetanus: no inhibitory release, rigid.', '{"1": "Blocking nicotinic receptors is the action of **curare** and α-bungarotoxin.\n\n**Would be correct if** the question asked about **curare** or a non-depolarising muscle relaxant.", "2": "AChE inhibition causes **too much** ACh: salivation, miosis, bradycardia, fasciculations.\n\n**Would be correct if** the patient had **organophosphate poisoning**.", "3": "Choline reuptake block gradually depletes ACh and is caused by **hemicholinium**.\n\n**Would be correct if** the question asked about **hemicholinium**.", "4": "Na+ channel block is caused by **tetrodotoxin** (puffer fish) and saxitoxin.\n\n**Would be correct if** the child had eaten **puffer fish** or contaminated shellfish."}'),
  ('PHS-0037', 'Physiology', 'Nerve and muscle', 'Curare and the end-plate potential', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A small dose of curare is given to a nerve-muscle preparation. The nerve still fires normally. What happens to the end-plate potential (EPP)?', '["It disappears completely, even at the smallest dose", "It becomes larger and longer", "It is unchanged, but the muscle action potential is blocked", "It reverses sign and hyperpolarises the end-plate", "It becomes smaller, and may fail to reach threshold"]', 0, 4, '**Curare** is a **competitive antagonist** at the nicotinic receptor. It reduces the number of receptors ACh can open, so the **EPP becomes smaller**. Normally the EPP is much larger than needed (**safety factor**), so small doses may not stop contraction. Larger doses make the EPP **subthreshold**, and the muscle does not fire. **AChE inhibitors** (neostigmine) overcome the block by raising ACh.

## Effects on the end-plate potential
| Agent | EPP |
|---|---|
| **Curare** | **Smaller** (dose-dependent) |
| **Neostigmine** | **Larger and longer** |
| Botulinum toxin | Absent (no release) |
| Hemicholinium | Gradually smaller (ACh depleted) |
| Myasthenia gravis | Smaller (fewer receptors) |

> Curare shrinks the EPP; neostigmine can overcome it.', '{"0": "Curare''s block is **graded** and competitive. Small doses only reduce the EPP; the safety factor may keep contraction going.\n\n**Would be correct if** the toxin were **botulinum**, which stops ACh release entirely, or the curare dose were very large.", "1": "A larger, longer EPP is caused by **AChE inhibitors**.\n\n**Would be correct if** the drug were **neostigmine** or an organophosphate.", "2": "Curare acts on the end-plate receptors, so it changes the EPP itself.\n\n**Would be correct if** the drug blocked **muscle Na+ channels** (e.g. tetrodotoxin applied to the muscle).", "3": "The nicotinic channel passes Na+ and K+, so its reversal potential is near 0 mV. Blocking it cannot reverse the EPP.\n\n**Would be correct if** the synapse used **Cl- channels**, like an inhibitory central synapse."}'),
  ('PHS-0038', 'Physiology', 'Nerve and muscle', 'Pain fibres', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man stubs his toe. He feels an immediate sharp, well-localised pain, followed a second later by a dull, burning, poorly localised ache. Which fibres carry the second pain?', '["Thinly myelinated Aδ fibres", "Large myelinated Aβ fibres", "Aα (Ia) fibres", "Unmyelinated C fibres", "B fibres"]', 3, 3, '**Slow, dull, burning pain** is carried by **C fibres**, which are **unmyelinated** and conduct slowly (0.5–2 m/s), so this pain arrives later. **Fast, sharp pain** is carried by **Aδ fibres** (thinly myelinated, about 5–30 m/s).

## First and second pain
| | First pain | Second pain |
|---|---|---|
| Fibre | **Aδ** | **C** |
| Myelin | Thin | **None** |
| Quality | Sharp, pricking, well localised | **Dull, burning, poorly localised** |
| Transmitter | Glutamate | Glutamate + **substance P** |
| Main tract | Neospinothalamic | Paleospinothalamic |

> Sharp and fast = Aδ. Slow and burning = C.', '{"0": "Aδ fibres carry the **first**, sharp, well-localised pain.\n\n**Would be correct if** the question asked about the **immediate sharp** pain.", "1": "Aβ fibres carry **touch, vibration and pressure**, not pain.\n\n**Would be correct if** the question asked which fibres are activated by **rubbing** a hurt area (gate control).", "2": "Aα fibres (Ia, Ib) carry signals from **muscle spindles and Golgi tendon organs**.\n\n**Would be correct if** the question asked about the **stretch reflex** afferent.", "4": "B fibres are **preganglionic autonomic** fibres.\n\n**Would be correct if** the question asked about fibres in the **white rami communicantes**."}'),
  ('PHS-0039', 'Physiology', 'Nerve and muscle', 'Cardiac vs skeletal muscle', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A heart muscle strip contracts normally in a bath with normal Ca2+. When extracellular Ca2+ is removed, contraction stops within a few beats, although action potentials continue. A skeletal muscle in the same Ca2+-free bath keeps contracting. What explains the difference?', '["Cardiac muscle has no sarcoplasmic reticulum", "Skeletal muscle uses calmodulin instead of troponin", "Cardiac action potentials need extracellular Ca2+ for the upstroke", "Cardiac contraction needs Ca2+ entry to trigger Ca2+ release from the SR", "Skeletal muscle releases SR Ca2+ through IP3 receptors instead"]', 3, 3, 'In **cardiac muscle**, Ca2+ entering through **L-type channels** during the plateau triggers a larger release from the SR through **RyR2** (**Ca2+-induced Ca2+ release**). Without extracellular Ca2+, there is no trigger, so contraction stops. **Skeletal muscle** couples the DHPR to RyR1 **mechanically**, so it does not need extracellular Ca2+.

## Ventricular action potential and Ca2+
| Phase | Current |
|---|---|
| 0 Upstroke | **Na+ in** (fast channels) |
| 1 Early repolarisation | Transient K+ out |
| **2 Plateau** | **Ca2+ in (L-type)** balanced by K+ out → triggers SR release |
| 3 Repolarisation | K+ out |
| 4 Rest | K+ leak |

> Cardiac contraction needs outside Ca2+ as a trigger; skeletal does not.', '{"0": "Cardiac muscle has a well-developed SR, which supplies most of the Ca2+ for contraction.\n\n**Would be correct if** the question asked about some **smooth muscles**, which have little SR and rely more on Ca2+ entry.", "1": "Skeletal muscle uses **troponin C**; calmodulin is the Ca2+ sensor of smooth muscle.\n\n**Would be correct if** the question asked about **smooth** muscle.", "2": "The ventricular upstroke is carried by **Na+**, so action potentials continue in a Ca2+-free bath, as the stem says.\n\n**Would be correct if** the question asked about the **SA node**, whose upstroke is carried by Ca2+.", "4": "Skeletal muscle releases Ca2+ through **RyR1**, opened by the DHPR. IP3 receptors are not the main route.\n\n**Would be correct if** the question asked about **smooth muscle**, where Gq agonists release SR Ca2+ through IP3 receptors (pharmacomechanical coupling)."}'),
  ('PHS-0040', 'Physiology', 'Nerve and muscle', 'Lambert-Eaton syndrome', 'hard', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 62-year-old smoker has proximal leg weakness, a dry mouth and absent reflexes. His grip strength improves for a few seconds when he squeezes repeatedly. Repetitive nerve stimulation at high frequency shows an increasing response. What is the mechanism?', '["Antibodies against presynaptic voltage-gated Ca2+ channels reduce ACh release", "Antibodies against nicotinic ACh receptors on the end-plate", "Loss of anterior horn cells", "Demyelination of peripheral motor nerves", "Inhibition of acetylcholinesterase"]', 0, 0, '**Lambert-Eaton myasthenic syndrome (LEMS)** is caused by antibodies against **presynaptic P/Q-type voltage-gated Ca2+ channels**, often as a **paraneoplastic** effect of **small cell lung cancer**. Less Ca2+ enters, so **less ACh is released**. With repeated firing, Ca2+ **builds up** in the terminal and release improves, so strength and the compound muscle action potential **increase** briefly (facilitation). Autonomic terminals are also affected (dry mouth, constipation).

```flow
? Weakness improves or worsens with repeated effort? | Improves: Lambert-Eaton (presynaptic Ca2+ channels) | Worsens: myasthenia gravis (postsynaptic receptors)
```

## Features
| | Lambert-Eaton |
|---|---|
| Muscles | **Proximal**, legs; eyes less involved |
| Reflexes | **Reduced or absent** (return after exercise) |
| Autonomic | Dry mouth, impotence, constipation |
| Nerve stimulation | **Increment at high frequency** |
| Association | **Small cell lung cancer** |
| Treatment | Treat cancer, **3,4-diaminopyridine** (K+ channel block prolongs terminal depolarisation) |

> Better with use + dry mouth + smoker = Lambert-Eaton.', '{"1": "Receptor antibodies cause **myasthenia gravis**, which **worsens** with repeated use and affects the eyes early.\n\n**Would be correct if** the patient had **ptosis and diplopia worse in the evening** and a decremental response.", "2": "Anterior horn cell loss causes weakness with **fasciculations** and wasting, without facilitation.\n\n**Would be correct if** the patient had **motor neuron disease** or polio.", "3": "Demyelination slows conduction and causes areflexia but does not show facilitation with repeated stimulation.\n\n**Would be correct if** the patient had **Guillain-Barré syndrome** after an infection.", "4": "AChE inhibition causes cholinergic excess: salivation, miosis, fasciculations.\n\n**Would be correct if** the patient had **organophosphate poisoning**, which also causes a wet mouth, not a dry one."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Nerve and muscle'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0021' AND 'PHS-0040';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 40) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 40);
