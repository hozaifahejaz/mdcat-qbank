-- PGET Paper I and FCPS Part 1: Physiology, Cell physiology, 20 questions (PHS-0001 to PHS-0020).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0001', 'Physiology', 'Cell physiology', 'Secondary active transport', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Isolated small-intestinal epithelial cells are treated with ouabain. After some minutes, uptake of glucose from the lumen falls sharply, although the luminal glucose transporter itself is not touched by the drug. What best explains the fall?', '["Direct block of GLUT2 on the basolateral membrane", "Loss of the inward Na+ gradient that drives Na+-glucose cotransport", "Lack of ATP for the luminal glucose carrier", "Depletion of insulin-dependent GLUT4 carriers", "Low Na+ concentration in the intestinal lumen"]', 1, 1, 'Glucose enters the enterocyte by **Na+-glucose cotransport (SGLT1)**, a form of **secondary active transport**. Glucose moves **uphill**, powered by Na+ moving **downhill** into the cell. That Na+ gradient is kept up by the **Na+-K+ ATPase** on the basolateral membrane. **Ouabain** blocks the pump, so intracellular Na+ rises, the gradient collapses, and glucose uptake stops.

```flow
Ouabain blocks Na+-K+ ATPase (basolateral)
Intracellular Na+ rises
Inward Na+ gradient falls
SGLT1 loses its driving force
Glucose uptake from the lumen falls
```

## Types of membrane transport
| Type | Direction | Carrier | Energy | Example |
|---|---|---|---|---|
| Simple diffusion | Downhill | No | None | O2, CO2, steroids |
| Facilitated diffusion | Downhill | Yes | None | GLUT4 in muscle and fat |
| Primary active | Uphill | Yes | **ATP directly** | Na+-K+ ATPase, SERCA, H+-K+ ATPase |
| Secondary active (cotransport) | One solute uphill | Yes | **Na+ gradient** | SGLT1, NKCC2 |
| Secondary active (exchange) | Opposite directions | Yes | **Na+ gradient** | Na+-Ca2+ exchanger, Na+-H+ exchanger |

> Poison the Na+-K+ pump and every Na+-coupled transporter slows with it.', '{"0": "GLUT2 carries glucose **out** of the cell into blood by facilitated diffusion. Ouabain does not block it, and blocking exit would not stop entry this quickly.\n\n**Would be correct if** the question asked how glucose **leaves** the enterocyte to reach the blood.", "2": "SGLT1 does not use ATP itself. Its energy comes **indirectly** from the Na+ gradient, which is why it is called secondary active transport.\n\n**Would be correct if** the transporter were a **primary active** pump, such as the H+-K+ ATPase of parietal cells.", "3": "GLUT4 is the insulin-dependent carrier of **skeletal muscle and adipose tissue**, not the gut. Intestinal absorption does not need insulin.\n\n**Would be correct if** the question asked why glucose uptake falls in **muscle and fat** in type 1 diabetes.", "4": "Ouabain does not change the Na+ outside the cell. It works by raising Na+ **inside** the cell, which flattens the gradient from the other side.\n\n**Would be correct if** the cells were bathed in a **Na+-free luminal solution**; SGLT1 would also stop."}'),
  ('PHS-0002', 'Physiology', 'Cell physiology', 'Facilitated diffusion', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In skeletal muscle, glucose uptake rises as plasma glucose rises but then levels off at high concentrations. It moves only from high to low concentration, needs no ATP, and is slowed by galactose. Which transport mechanism is this?', '["Facilitated diffusion", "Simple diffusion", "Primary active transport", "Na+-coupled cotransport", "Endocytosis"]', 0, 0, 'Muscle takes up glucose through **GLUT4** by **facilitated diffusion**. It is **carrier-mediated** (so it saturates, is stereospecific and shows competition) but **passive** (downhill, no metabolic energy).

## Features of carrier-mediated transport
| Feature | Meaning | Clue in the stem |
|---|---|---|
| **Saturation** | Rate plateaus at Tm when all carriers are busy | Uptake levels off |
| **Stereospecificity** | D-glucose carried, L-glucose not | |
| **Competition** | Similar molecules compete for the carrier | Galactose slows uptake |

```flow
? Does it saturate? | No: simple diffusion | Yes: carrier-mediated
? Uphill or downhill? | Downhill, no energy: facilitated diffusion | Uphill using ATP: primary active | Uphill using Na+ gradient: secondary active
```

> Saturates but needs no energy: facilitated diffusion. GLUT4 in muscle and fat needs insulin to reach the membrane.', '{"1": "Simple diffusion does **not saturate** and shows no competition, because no carrier is involved. Its rate rises in a straight line with the gradient.\n\n**Would be correct if** the solute were small and lipid-soluble, like **O2 or CO2**.", "2": "Primary active transport moves solutes **uphill** using ATP directly. Glucose here moves only downhill and needs no ATP.\n\n**Would be correct if** the transporter were the **Na+-K+ ATPase** or **SERCA**.", "3": "Na+-glucose cotransport moves glucose **uphill**, as in the gut and early proximal tubule. Muscle has no SGLT carrier for uptake.\n\n**Would be correct if** the cell were an **intestinal or proximal tubule** cell absorbing glucose against its gradient.", "4": "Endocytosis takes in large particles or fluid in vesicles. It does not show the simple saturation and sugar competition of a carrier.\n\n**Would be correct if** the cell were taking up **LDL** by receptor-mediated endocytosis."}'),
  ('PHS-0003', 'Physiology', 'Cell physiology', 'Tonicity and osmosis', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Normal red cells (osmolarity about 300 mOsm/L) are placed in a 300 mOsm/L solution of urea. Urea crosses the red cell membrane freely. What happens to the cells?', '["They keep a normal volume", "They shrink (crenate)", "They swell and lyse", "They shrink and then return to normal", "They swell slightly and then return to normal"]', 2, 2, 'The urea solution is **isosmotic** but **hypotonic**. Tonicity depends on **effective osmoles**: solutes that cannot cross the membrane. Urea''s **reflection coefficient (σ) is near 0**, so it diffuses into the cell, adds to the intracellular osmoles, and water follows. The cell keeps swelling until it **lyses**.

```flow
Urea enters the red cell (σ ≈ 0)
Intracellular osmoles rise
Water enters by osmosis
Cell swells and lyses
```

## Isosmotic is not the same as isotonic
| Solution (300 mOsm/L) | σ | Effect on red cells |
|---|---|---|
| NaCl 150 mM | ≈ 1 | **Isotonic**: no change |
| Sucrose 300 mM | 1 | **Isotonic**: no change |
| **Urea 300 mM** | **≈ 0** | **Hypotonic**: swell, lyse |
| NaCl 200 mM (400 mOsm) | ≈ 1 | Hypertonic: shrink |

Effective osmotic pressure: **π = g × C × σ × RT**.

> A solute that crosses freely is an ineffective osmole. Urea at 300 mOsm/L acts like pure water to a red cell.', '{"0": "Volume stays normal only if the solute **cannot cross** (σ = 1), like NaCl or sucrose at 300 mOsm/L.\n\n**Would be correct if** the solution were **isotonic** saline or sucrose.", "1": "Cells shrink in a **hypertonic** solution of an impermeant solute, as water leaves them.\n\n**Would be correct if** the cells were placed in **NaCl at 400 mOsm/L** or more.", "3": "Shrinking then recovering happens when a solution is hyperosmotic but the extra solute slowly enters, as with **hypertonic urea added on top of isotonic saline**.\n\n**Would be correct if** the cells were placed in **isotonic saline plus extra urea**.", "4": "Urea keeps diffusing in, so there is no point at which the cell recovers. Recovery needs regulatory volume decrease, which cannot keep up here.\n\n**Would be correct if** the solution contained mostly **impermeant** solute with only a little urea."}'),
  ('PHS-0004', 'Physiology', 'Cell physiology', 'Nernst potential and hyperkalaemia', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient with acute kidney injury has a serum K+ of 7.5 mmol/L. What happens to the resting membrane potential of skeletal muscle and myocardial cells?', '["It becomes more negative (hyperpolarised), because more K+ is pumped into cells", "It does not change, because the Na+-K+ pump corrects it", "It becomes less negative, because Na+ permeability rises", "It becomes more negative, because the Cl- equilibrium potential shifts", "It becomes less negative (depolarised), because the K+ equilibrium potential becomes less negative"]', 0, 4, 'The resting membrane potential is close to the **K+ equilibrium potential**, because at rest the membrane is most permeable to K+. The **Nernst equation** gives:

**E(K) = −61 × log([K+]in / [K+]out)**

Raising [K+]out lowers the ratio, so E(K) becomes **less negative**, and the cell **depolarises**.

## Effect of plasma K+
| | Hyperkalaemia | Hypokalaemia |
|---|---|---|
| E(K) | Less negative | More negative |
| Resting potential | **Depolarised** | Hyperpolarised |
| Early effect | More excitable | Less excitable |
| Later effect | **Na+ channels inactivate** → weakness, arrhythmia | Weakness, U waves |
| ECG | **Peaked T**, wide QRS, sine wave | Flat T, U wave |

```flow
High plasma K+
E(K) less negative
Resting potential depolarised
Sustained depolarisation closes Na+ inactivation gates (accommodation)
Fewer Na+ channels available → weakness, arrhythmia
```

> Resting potential follows K+. High K+ depolarises; very high K+ makes cells unexcitable.', '{"0": "High K+ makes E(K) less negative, not more. The cell does not hyperpolarise.\n\n**Would be correct if** the patient had **hypokalaemia**, for example from diuretics or vomiting.", "1": "The pump contributes only a few millivolts directly. It cannot stop the shift caused by a changed K+ gradient.\n\n**Would be correct if** the question asked about a change in plasma **Na+**, which barely affects the resting potential.", "2": "The depolarisation comes from the changed K+ gradient, not from more Na+ permeability. Na+ permeability actually falls later as inactivation gates close.\n\n**Would be correct if** the question asked about the **upstroke of an action potential**, where Na+ conductance rises.", "3": "Cl- is near equilibrium at rest in most cells and is not changed by plasma K+.\n\n**Would be correct if** the question asked about opening **GABA-A** Cl- channels, which can hyperpolarise neurons."}'),
  ('PHS-0005', 'Physiology', 'Cell physiology', 'Ion conductance and membrane potential', 'hard', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A neuron has a resting potential of −70 mV. Equilibrium potentials are: Na+ +65 mV, K+ −85 mV, Cl- −90 mV, Ca2+ +120 mV. A transmitter opens Cl- channels only. Which way does the membrane potential move?', '["Towards +65 mV (depolarisation)", "Towards −85 mV, because K+ follows Cl-", "Towards 0 mV, because Cl- is an anion", "No change, because Cl- is always at equilibrium", "Towards −90 mV (hyperpolarisation)"]', 0, 4, 'When the conductance to an ion rises, the membrane potential moves **towards that ion''s equilibrium potential**. This is the **chord conductance** idea:

**Vm = (gK/gT)E(K) + (gNa/gT)E(Na) + (gCl/gT)E(Cl) + (gCa/gT)E(Ca)**

Here E(Cl) is −90 mV, more negative than −70 mV, so opening Cl- channels **hyperpolarises** the cell. This produces an **IPSP**, as with **GABA-A** and **glycine** receptors.

## Which way does the potential move?
| Channel opened | Moves towards | Result |
|---|---|---|
| Na+ | +65 mV | Depolarisation (EPSP, upstroke) |
| Ca2+ | +120 mV | Depolarisation |
| K+ | −85 mV | Hyperpolarisation |
| **Cl-** | **−90 mV** | **Hyperpolarisation (IPSP)** |

> Open a channel and the membrane heads for that ion''s equilibrium potential.', '{"0": "+65 mV is E(Na). The potential moves there only when **Na+** channels open.\n\n**Would be correct if** the transmitter opened **Na+ channels**, as glutamate (AMPA) or ACh (nicotinic) do.", "1": "Cl- and K+ channels are separate. Opening Cl- channels moves the potential towards E(Cl), not E(K).\n\n**Would be correct if** the transmitter opened **K+ channels**, as GABA-B or M2 muscarinic receptors do.", "2": "The charge of the ion does not make the potential head to zero. It heads to that ion''s own equilibrium potential.\n\n**Would be correct if** the transmitter opened a **non-selective cation** channel, whose reversal potential is near 0 mV, like the nicotinic receptor at the end-plate.", "3": "Cl- is often near equilibrium, but here E(Cl) (−90 mV) differs from the resting potential (−70 mV), so there is a driving force.\n\n**Would be correct if** E(Cl) **equalled the resting potential**; then opening Cl- channels would only clamp the potential (shunting inhibition)."}'),
  ('PHS-0006', 'Physiology', 'Cell physiology', 'Fick''s law of diffusion', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In pulmonary fibrosis the alveolar-capillary membrane thickens to twice its normal width. If the area and partial pressure difference stay the same, how does O2 diffusion across it change?', '["It falls to half", "It falls to a quarter", "It doubles", "It does not change", "It falls to two-thirds"]', 0, 0, '**Fick''s law**: flux is proportional to **area × permeability × concentration difference**, and **inversely proportional to thickness**.

**J = (D × A × ΔC) / T**

Doubling thickness halves diffusion.

## What changes diffusion?
| Factor | Effect | Clinical example |
|---|---|---|
| **↑ Thickness** | ↓ Diffusion | **Fibrosis**, pulmonary oedema |
| ↓ Area | ↓ Diffusion | **Emphysema**, lung resection |
| ↑ Partial pressure gradient | ↑ Diffusion | Breathing high O2 |
| ↑ Solubility | ↑ Diffusion | CO2 diffuses ~20× faster than O2 |
| ↑ Molecular size | ↓ Diffusion | |

> Diffusion is directly proportional to area and gradient, and inversely to thickness.', '{"1": "A quarter would need thickness to rise four times, or an inverse-square relation. Fick''s law is a simple inverse relation.\n\n**Would be correct if** thickness rose **fourfold**, or thickness doubled **and** area halved.", "2": "Diffusion doubles if **area** doubles or the gradient doubles, not if thickness doubles.\n\n**Would be correct if** the question asked about doubling the **partial pressure difference**, for example breathing extra O2.", "3": "Thickness is part of Fick''s law, so a change in it changes diffusion.\n\n**Would be correct if** the gas were **perfusion-limited** (like N2O) under resting conditions, where uptake depends on blood flow.", "4": "Two-thirds would mean thickness rose by only half. Diffusion falls in direct proportion to the rise in thickness.\n\n**Would be correct if** the membrane were **1.5 times** its normal thickness."}'),
  ('PHS-0007', 'Physiology', 'Cell physiology', 'Gap junctions', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'An action potential spreads quickly from one ventricular muscle cell to the next, so the whole ventricle contracts almost together. Which intercellular connection allows this?', '["Tight junctions (zonula occludens)", "Gap junctions made of connexins", "Desmosomes (macula adherens)", "Hemidesmosomes", "Adherens junctions (zonula adherens)"]', 1, 1, '**Gap junctions** are channels made of **connexins** (six connexins form a connexon). They join the cytoplasm of neighbouring cells and let **ions and current** pass, so cells are **electrically coupled**. In the heart they lie in the **intercalated discs** and make the myocardium a **functional syncytium**.

## Cell junctions
| Junction | Protein | Job | Example |
|---|---|---|---|
| **Gap** | **Connexin** | **Electrical coupling, small molecules pass** | Cardiac muscle, smooth muscle |
| Tight | Claudin, occludin | Seal between cells | Renal distal tubule ("tight"), proximal tubule ("leaky") |
| Adherens | Cadherin + actin | Belt-like adhesion | Epithelium |
| Desmosome | Cadherin + keratin | Spot adhesion, resists pull | Skin, heart (pemphigus vulgaris) |
| Hemidesmosome | Integrin | Cell to basement membrane | Skin (bullous pemphigoid) |

> Gap junctions = connexins = electrical coupling.', '{"0": "Tight junctions seal the space between cells and control paracellular leak. They do not pass current between cytoplasms.\n\n**Would be correct if** the question asked what controls **paracellular permeability**, for example the leaky proximal tubule.", "2": "Desmosomes give **mechanical strength**, holding cells together under strain. They do not pass ions.\n\n**Would be correct if** the question asked which junction is attacked in **pemphigus vulgaris**.", "3": "Hemidesmosomes anchor cells to the **basement membrane** through integrins.\n\n**Would be correct if** the question asked about **bullous pemphigoid**.", "4": "Adherens junctions form an adhesion belt linked to actin, not an electrical channel.\n\n**Would be correct if** the question asked which junction uses **E-cadherin linked to actin**, which is lost in diffuse gastric cancer."}'),
  ('PHS-0008', 'Physiology', 'Cell physiology', 'Gs protein and cholera toxin', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man with profuse rice-water diarrhoea has Vibrio cholerae infection. The toxin keeps a G protein permanently active in the intestinal cells. Which change inside the cell drives the diarrhoea?', '["Persistently low cAMP, which closes Na+ channels", "Persistently high cAMP, which opens CFTR Cl- channels", "High IP3, which releases Ca2+ from the ER", "High cGMP, which relaxes smooth muscle", "Activation of a receptor tyrosine kinase"]', 1, 1, '**Cholera toxin** ADP-ribosylates the **α subunit of Gs**, blocking its GTPase. Gs stays switched on, **adenylyl cyclase** keeps making **cAMP**, and **PKA** opens **CFTR Cl- channels**. Cl- pours into the lumen, Na+ and water follow, giving watery diarrhoea.

```flow
Cholera toxin ADP-ribosylates Gs α
Gs cannot hydrolyse GTP (stays on)
Adenylyl cyclase → high cAMP
PKA opens CFTR Cl- channels
Cl-, Na+ and water secreted into the gut
```

## G proteins and their messengers
| G protein | Enzyme | Messenger | Example receptors | Toxin |
|---|---|---|---|---|
| **Gs** | ↑ Adenylyl cyclase | ↑ **cAMP** | β1, β2, D1, H2, V2 | **Cholera** (keeps Gs on) |
| Gi | ↓ Adenylyl cyclase | ↓ cAMP | α2, M2, D2 | **Pertussis** (blocks Gi) |
| Gq | Phospholipase C | **IP3, DAG, Ca2+** | α1, M1, M3, H1, V1 | |

> Cholera turns Gs on; pertussis turns Gi off. Both raise cAMP.', '{"0": "Low cAMP would reduce secretion, not cause diarrhoea. Cholera toxin raises cAMP.\n\n**Would be correct if** the toxin activated **Gi**, which lowers cAMP (no common toxin does this).", "2": "IP3 and Ca2+ come from **Gq** and phospholipase C, not Gs.\n\n**Would be correct if** the receptor were Gq-coupled, such as the **M3** receptor in gut glands or the α1 receptor on vessels.", "3": "cGMP is the messenger of **heat-stable E. coli toxin** (via guanylyl cyclase C), of NO and of ANP.\n\n**Would be correct if** the diarrhoea came from **heat-stable enterotoxigenic E. coli (ST)**.", "4": "Receptor tyrosine kinases (insulin, growth factors) do not use G proteins.\n\n**Would be correct if** the question asked about the signalling of **insulin** or **EGF**."}'),
  ('PHS-0009', 'Physiology', 'Cell physiology', 'Gq protein signalling', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Phenylephrine contracts vascular smooth muscle by acting on α1 receptors. Which intracellular pathway does it use?', '["Gq → phospholipase C → IP3 and DAG → Ca2+ release", "Gs → adenylyl cyclase → cAMP → PKA", "Gi → inhibition of adenylyl cyclase → fall in cAMP", "Soluble guanylyl cyclase → cGMP → PKG", "JAK-STAT pathway"]', 0, 0, 'α1 receptors couple to **Gq**. Gq activates **phospholipase C**, which splits **PIP2** into **IP3** and **DAG**. **IP3** releases Ca2+ from the sarcoplasmic reticulum; **DAG** activates **protein kinase C**. Ca2+ binds **calmodulin**, activates **myosin light chain kinase**, and the muscle contracts.

```flow
Phenylephrine → α1 receptor
Gq activates phospholipase C
PIP2 → IP3 + DAG
IP3 releases Ca2+ from SR; DAG activates PKC
Ca2+-calmodulin activates MLCK
Vasoconstriction
```

## Receptor to G protein
| G protein | Receptors |
|---|---|
| **Gq** | **α1**, H1, V1, M1, M3 |
| Gi | α2, M2, D2 |
| Gs | β1, β2, D1, H2, V2 |

> α1 = Gq = IP3/DAG = Ca2+ = contraction.', '{"1": "Gs and cAMP in vascular smooth muscle cause **relaxation**, as with β2 agonists.\n\n**Would be correct if** the drug were a **β2 agonist** such as salbutamol.", "2": "Gi lowers cAMP and is used by α2 receptors, not α1.\n\n**Would be correct if** the drug were an **α2 agonist** such as clonidine.", "3": "cGMP and PKG cause **relaxation**; this is the pathway of nitric oxide and nitrates.\n\n**Would be correct if** the drug were **nitroglycerin** or sodium nitroprusside.", "4": "JAK-STAT is used by cytokine receptors and some hormones (growth hormone, prolactin, erythropoietin).\n\n**Would be correct if** the drug were **erythropoietin** or growth hormone."}'),
  ('PHS-0010', 'Physiology', 'Cell physiology', 'Nitric oxide and cGMP', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Acetylcholine relaxes a blood vessel only when the endothelium is intact. If the endothelium is scraped off, ACh no longer relaxes it. Which second messenger, made in the smooth muscle, causes the relaxation?', '["cAMP made by adenylyl cyclase", "cGMP made by soluble guanylyl cyclase", "IP3 made by phospholipase C", "DAG made by phospholipase C", "Ca2+ released by ryanodine receptors"]', 1, 1, 'ACh acts on **endothelial M3 receptors**, raising endothelial Ca2+ and activating **nitric oxide synthase**. **NO** diffuses into the smooth muscle and activates **soluble guanylyl cyclase**, which makes **cGMP**. cGMP activates **PKG**, which lowers Ca2+ and activates myosin light chain phosphatase, so the muscle **relaxes**. Without endothelium there is no NO, and ACh acting on smooth muscle M3 receptors may even constrict.

```flow
ACh → endothelial M3 → ↑ Ca2+
eNOS: L-arginine → NO
NO diffuses into smooth muscle
Soluble guanylyl cyclase → cGMP
PKG → ↓ Ca2+, myosin dephosphorylated → relaxation
```

## Guanylyl cyclase types
| Type | Activator | Example drugs |
|---|---|---|
| **Soluble** (cytoplasm) | **NO** | Nitrates, nitroprusside; **sildenafil** blocks cGMP breakdown (PDE5) |
| Membrane (receptor) | **ANP, BNP** | Nesiritide |

> Endothelium-dependent relaxation = NO = cGMP.', '{"0": "cAMP relaxes smooth muscle when β2 receptors are stimulated, which does not need endothelium.\n\n**Would be correct if** the drug were a **β2 agonist** that relaxes the vessel even without endothelium.", "2": "IP3 releases Ca2+ and causes **contraction** of smooth muscle.\n\n**Would be correct if** the question asked how ACh acts on **endothelium-stripped** smooth muscle M3 receptors, causing contraction.", "3": "DAG activates protein kinase C, which supports **contraction**.\n\n**Would be correct if** the question asked which PIP2 product activates **PKC**.", "4": "Ca2+ release would contract the muscle, not relax it.\n\n**Would be correct if** the question asked about **skeletal muscle excitation-contraction coupling**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0011', 'Physiology', 'Cell physiology', 'Na+-K+ ATPase', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'With each cycle the Na+-K+ ATPase hydrolyses one ATP. How many ions does it move, and in which direction?', '["3 Na+ out of the cell and 2 K+ into the cell", "H+ out of the cell in exchange for K+ into the cell", "3 Na+ into the cell and 2 K+ out of the cell", "1 Na+ out of the cell and 1 K+ into the cell", "3 Na+ out of the cell and 1 Ca2+ into the cell"]', 0, 0, 'The **Na+-K+ ATPase** is a **primary active** transporter. Each ATP moves **3 Na+ out** and **2 K+ in**, both against their gradients. Because one net positive charge leaves per cycle, the pump is **electrogenic** and adds a few mV of negativity inside the cell.

## What the pump does
| Job | Why it matters |
|---|---|
| Keeps intracellular Na+ low, K+ high | Sets up the gradients for the resting potential |
| Powers secondary active transport | SGLT1, NKCC2, Na+-Ca2+ and Na+-H+ exchangers |
| **Controls cell volume** | Blocking it lets Na+ and water in; cells swell |

Inhibitors: **ouabain**, **digoxin** (cardiac glycosides) bind the extracellular K+ site.

> 3 out, 2 in, 1 ATP: "3 Na+ out, 2 K+ in".', '{"1": "Exchanging H+ for K+ is the job of a different P-type pump. The Na+-K+ ATPase does not carry H+.\n\n**Would be correct if** the question asked about the **H+-K+ ATPase** (proton pump) of gastric parietal cells, blocked by omeprazole.", "2": "Na+ moves out and K+ moves in. The reverse direction would be the passive leak of these ions down their gradients.\n\n**Would be correct if** the question asked which way the ions move **passively** through open channels during an action potential.", "3": "A 1:1 exchange would be electroneutral, but the pump is electrogenic.\n\n**Would be correct if** the question asked about the **Na+-H+ exchanger**, which swaps one Na+ for one H+.", "4": "Na+-Ca2+ exchange is secondary active, swapping **3 Na+ in for 1 Ca2+ out**, and uses no ATP.\n\n**Would be correct if** the question asked about the **Na+-Ca2+ exchanger** (NCX) in cardiac muscle, with directions reversed."}'),
  ('PHS-0012', 'Physiology', 'Cell physiology', 'Digoxin and Na+-Ca2+ exchange', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Digoxin increases the force of contraction of the failing heart. Which chain of events explains this?', '["β1 receptors stimulated → cAMP rises → L-type Ca2+ channels phosphorylated", "Na+-Ca2+ exchanger directly stimulated → more Ca2+ enters", "Phosphodiesterase inhibited → cAMP rises → more Ca2+ influx", "Na+-K+ ATPase inhibited → intracellular Na+ rises → less Ca2+ leaves by Na+-Ca2+ exchange → more Ca2+ stored and released", "Troponin C sensitised to Ca2+"]', 3, 3, 'Digoxin blocks the **Na+-K+ ATPase**, so intracellular Na+ rises. The **Na+-Ca2+ exchanger** depends on the inward Na+ gradient to push Ca2+ out. With a smaller gradient, **less Ca2+ is removed**, more is taken up into the **sarcoplasmic reticulum**, and more is released with each beat, so contraction is stronger (**positive inotropy**).

```flow
Digoxin blocks Na+-K+ ATPase
Intracellular Na+ rises
Na+ gradient falls → Na+-Ca2+ exchanger removes less Ca2+
More Ca2+ stored in SR
More Ca2+ released per beat → stronger contraction
```

## Ways to raise contractility
| Drug | Mechanism |
|---|---|
| **Digoxin** | **Na+-K+ ATPase block → less Ca2+ extrusion** |
| Dobutamine | β1 → Gs → cAMP → PKA |
| Milrinone | PDE3 inhibition → cAMP stays high |
| Levosimendan | Sensitises troponin C to Ca2+ |

> Digoxin works through the Na+-Ca2+ exchanger, not through receptors or cAMP.', '{"0": "This is how **β1 agonists** raise contractility, not digoxin.\n\n**Would be correct if** the drug were **dobutamine** or adrenaline.", "1": "Digoxin does not act on the exchanger directly. It reduces the exchanger''s driving force by raising intracellular Na+.\n\n**Would be correct if** the exchanger were running in **reverse mode** (Ca2+ in, Na+ out), which happens only with very high intracellular Na+.", "2": "PDE inhibition raises cAMP. That is how **milrinone** works.\n\n**Would be correct if** the drug were **milrinone** or another PDE3 inhibitor.", "4": "Sensitising troponin C is the action of **levosimendan**.\n\n**Would be correct if** the drug were **levosimendan**."}'),
  ('PHS-0013', 'Physiology', 'Cell physiology', 'Resting membrane potential', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A nerve cell has a resting membrane potential of −70 mV. Which feature is mainly responsible for this value?', '["High resting permeability to Na+", "Direct electrogenic effect of the Na+-K+ pump", "Large negative intracellular proteins pumped out", "Active transport of Cl- into the cell", "High resting permeability to K+ through leak channels"]', 0, 4, 'At rest the membrane has many open **K+ leak channels**, so it is far more permeable to **K+** than to Na+. K+ diffuses out down its gradient, leaving **negative charge** inside, and the potential settles close to **E(K)** (about −90 mV). A small Na+ leak pulls it up to about −70 mV.

## Contributors to the resting potential
| Factor | Contribution |
|---|---|
| **K+ leak (high permeability)** | **Main factor**: brings potential near E(K) |
| Small Na+ leak | Makes it slightly less negative than E(K) |
| Na+-K+ pump (electrogenic) | Adds only a few mV directly; mainly keeps the gradients |
| Intracellular anions (proteins, phosphates) | Cannot leave; underlie Donnan effect |

**Goldman equation**: the potential is a weighted average of equilibrium potentials, weighted by permeability.

> Resting potential is a K+ potential, because the membrane at rest is mostly K+-permeable.', '{"0": "If Na+ permeability were high, the potential would move towards E(Na), around +65 mV.\n\n**Would be correct if** the question asked about the **peak of the action potential**.", "1": "The pump''s direct electrogenic effect is only a few millivolts. Its main role is to keep the gradients, not to set the potential directly.\n\n**Would be correct if** the question asked what **maintains the ion gradients** in the long run.", "2": "Intracellular proteins are not pumped out; they stay inside. They help create the Donnan distribution but are not the main cause of −70 mV.\n\n**Would be correct if** the question asked which ions **cannot cross** the membrane and stay trapped inside.", "3": "Cl- is usually passively distributed and is not the main determinant of resting potential.\n\n**Would be correct if** the question asked about **immature neurons**, where NKCC1 loads Cl- into the cell and GABA depolarises."}'),
  ('PHS-0014', 'Physiology', 'Cell physiology', 'Receptor tyrosine kinases', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Insulin binds its receptor on a muscle cell. Which event happens first inside the cell?', '["Activation of Gs and a rise in cAMP", "Release of Ca2+ by IP3", "Autophosphorylation of tyrosine residues on the receptor''s β subunits", "Binding of the hormone-receptor complex to DNA", "Opening of a ligand-gated ion channel"]', 2, 2, 'The **insulin receptor** is a **receptor tyrosine kinase** made of two α and two β subunits. Insulin binds the **α subunits** outside the cell. This activates the **tyrosine kinase** of the **β subunits**, which **autophosphorylate**. They then phosphorylate **insulin receptor substrates (IRS)**, starting the **PI3K-Akt** pathway (GLUT4 moves to the membrane) and the **MAP kinase** pathway (growth).

```flow
Insulin binds α subunits
β subunits autophosphorylate tyrosines
IRS proteins phosphorylated
PI3K → Akt → GLUT4 to membrane, glycogen synthesis
Ras → MAP kinase → growth
```

## Hormone receptor types
| Type | Examples |
|---|---|
| **Tyrosine kinase** | **Insulin, IGF-1, EGF, PDGF** |
| JAK-STAT (tyrosine kinase-associated) | **Growth hormone, prolactin**, erythropoietin, cytokines |
| G protein (cAMP) | ACTH, TSH, LH, FSH, glucagon, PTH, ADH (V2) |
| G protein (IP3/Ca2+) | GnRH, TRH, oxytocin, ADH (V1) |
| Guanylyl cyclase (cGMP) | ANP, BNP, NO |
| **Intracellular (nuclear)** | **Steroids, thyroid hormone**, vitamin D |

> Insulin uses a receptor tyrosine kinase, not a G protein.', '{"0": "Gs and cAMP are used by hormones like **glucagon**, which works opposite to insulin.\n\n**Would be correct if** the hormone were **glucagon** acting on the liver.", "1": "IP3 and Ca2+ come from Gq receptors.\n\n**Would be correct if** the hormone were **oxytocin**, GnRH, TRH or ADH at V1 receptors.", "3": "Binding to DNA is how **steroid and thyroid hormones** act, after entering the cell.\n\n**Would be correct if** the hormone were **cortisol** or **T3**.", "4": "Ligand-gated channels are used by fast transmitters (ACh at nicotinic receptors, GABA-A, glutamate).\n\n**Would be correct if** the signal were **ACh at the neuromuscular junction**."}'),
  ('PHS-0015', 'Physiology', 'Cell physiology', 'Intracellular steroid receptors', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Cortisol produces its effects hours after it reaches a cell, and the effect is blocked by drugs that stop protein synthesis. What is the main mechanism of action?', '["It binds a surface G protein-coupled receptor and raises cAMP", "It binds a receptor tyrosine kinase on the surface", "It crosses the membrane, binds a cytoplasmic or nuclear receptor and changes gene transcription", "It opens a ligand-gated Ca2+ channel", "It activates membrane guanylyl cyclase"]', 2, 2, '**Steroid hormones** are **lipid-soluble**, so they cross the lipid bilayer by simple diffusion. Cortisol binds the **glucocorticoid receptor** in the cytoplasm; the complex moves to the **nucleus**, binds **hormone response elements** on DNA, and changes **transcription**. New proteins must be made, so the effects are **slow** and blocked by protein synthesis inhibitors.

```flow
Cortisol diffuses across the membrane
Binds glucocorticoid receptor (heat shock proteins released)
Complex enters the nucleus
Binds glucocorticoid response element on DNA
mRNA → new proteins → effect after hours
```

## Lipid-soluble vs water-soluble hormones
| | Steroids, thyroid hormone | Peptides, catecholamines |
|---|---|---|
| Receptor | **Intracellular** | Cell surface |
| Carrier in blood | Binding proteins | Mostly free |
| Speed | Hours | Seconds to minutes |
| Mechanism | **Gene transcription** | Second messengers |

> Lipid-soluble hormone, slow effect, needs protein synthesis: intracellular receptor.', '{"0": "Surface G protein receptors act within seconds to minutes and do not need new protein synthesis for their first effects.\n\n**Would be correct if** the hormone were a peptide such as **ACTH** or glucagon.", "1": "Tyrosine kinase receptors are used by insulin and growth factors.\n\n**Would be correct if** the hormone were **insulin** or IGF-1.", "3": "Ligand-gated channels give effects in milliseconds.\n\n**Would be correct if** the signal were a fast transmitter such as glutamate at **NMDA** receptors, which let Ca2+ in.", "4": "Membrane guanylyl cyclase is the receptor for **ANP and BNP**.\n\n**Would be correct if** the hormone were **atrial natriuretic peptide**."}'),
  ('PHS-0016', 'Physiology', 'Cell physiology', 'Pertussis toxin and Gi', 'hard', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Bordetella pertussis toxin ADP-ribosylates a G protein so that it can no longer be activated by its receptors. Which effect follows in cells whose adenylyl cyclase is normally restrained by α2 and M2 receptors?', '["cAMP falls, because Gs is blocked", "IP3 rises, because Gq is activated", "cGMP rises, because guanylyl cyclase is activated", "cAMP rises, because Gi can no longer inhibit adenylyl cyclase", "cAMP is unchanged, because only Gq is affected"]', 3, 3, '**Pertussis toxin** ADP-ribosylates **Gi α**, locking it in its inactive (GDP-bound) form. Gi can no longer **inhibit adenylyl cyclase**, so the brake is lost and **cAMP rises**. This contributes to the lymphocytosis, insulin release and other effects of whooping cough.

## Toxins that raise cAMP (both end with more cAMP)
| Toxin | Target | Effect on G protein | Result |
|---|---|---|---|
| **Cholera** | **Gs α** | Stays **on** (GTPase blocked) | ↑ cAMP |
| **Pertussis** | **Gi α** | Stays **off** (cannot be activated) | ↑ cAMP |
| Heat-labile E. coli toxin | Gs α | Stays on | ↑ cAMP |
| Anthrax oedema factor | Is an adenylyl cyclase itself | | ↑ cAMP |

```flow
Pertussis toxin ADP-ribosylates Gi α
Gi cannot respond to α2, M2, D2 receptors
Adenylyl cyclase no longer inhibited
cAMP rises
```

> Cholera turns on the accelerator (Gs); pertussis cuts the brake (Gi).', '{"0": "Pertussis toxin acts on Gi, not Gs, and the result is a rise in cAMP.\n\n**Would be correct if** some toxin **inactivated Gs**; then cAMP would fall.", "1": "Pertussis toxin does not act on Gq or phospholipase C.\n\n**Would be correct if** the question asked about stimulating an **α1 or M3** receptor.", "2": "cGMP is controlled by guanylyl cyclases, not by Gi.\n\n**Would be correct if** the toxin were **heat-stable E. coli toxin (ST)**, which activates guanylyl cyclase C.", "4": "Gq is not the target. Gi is, so cAMP changes.\n\n**Would be correct if** the question asked about a Gq-coupled receptor, whose main messengers are **IP3 and DAG**, not cAMP."}'),
  ('PHS-0017', 'Physiology', 'Cell physiology', 'SGLT2 inhibitors', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man with type 2 diabetes starts dapagliflozin. His urine now contains glucose although his blood glucose is lower than before. Which transport step does the drug block?', '["GLUT2 on the basolateral membrane of the proximal tubule", "Na+-K+-2Cl- cotransport in the thick ascending limb", "Na+-Cl- cotransport in the distal convoluted tubule", "Na+-glucose cotransport in the early proximal tubule", "ENaC Na+ channels in the collecting duct"]', 3, 3, '**Dapagliflozin** blocks **SGLT2**, the high-capacity **Na+-glucose cotransporter** of the **early proximal tubule** (S1 segment), which normally reabsorbs about 90% of filtered glucose. This is **secondary active transport** driven by the Na+ gradient. Blocking it lowers the **transport maximum (Tm)** and renal threshold, so glucose appears in urine at normal blood levels.

## Renal transporters and the drugs that block them
| Segment | Transporter | Blocker |
|---|---|---|
| **Early proximal tubule** | **SGLT2** (Na+-glucose) | **Gliflozins** |
| Proximal tubule | Carbonic anhydrase | Acetazolamide |
| Thick ascending limb | NKCC2 (Na+-K+-2Cl-) | Furosemide |
| Distal convoluted tubule | NCC (Na+-Cl-) | Thiazides |
| Collecting duct | ENaC | Amiloride |

> Gliflozins block SGLT2, lower the glucose threshold, and cause glycosuria.', '{"0": "GLUT2 moves glucose out of the tubular cell into blood by facilitated diffusion. Gliflozins do not block it.\n\n**Would be correct if** the question asked how reabsorbed glucose **leaves** the tubular cell. A GLUT2 defect causes **Fanconi-Bickel syndrome**.", "1": "NKCC2 carries Na+, K+ and 2 Cl-, not glucose.\n\n**Would be correct if** the drug were **furosemide**.", "2": "NCC reabsorbs Na+ and Cl- in the distal convoluted tubule.\n\n**Would be correct if** the drug were a **thiazide** such as hydrochlorothiazide.", "4": "ENaC absorbs Na+ in the collecting duct, controlled by aldosterone.\n\n**Would be correct if** the drug were **amiloride** or triamterene."}'),
  ('PHS-0018', 'Physiology', 'Cell physiology', 'CFTR chloride channel', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A child has thick airway mucus, pancreatic insufficiency and a sweat chloride of 80 mmol/L. The defective protein is a membrane channel. What normally opens this channel?', '["Membrane depolarisation", "Binding of acetylcholine", "Phosphorylation by cAMP-dependent protein kinase A, plus ATP binding", "Rise in intracellular Ca2+ alone", "Stretch of the cell membrane"]', 2, 2, '**Cystic fibrosis** is caused by mutations of **CFTR**, an **ATP-gated Cl- channel** (ABC transporter family). It opens when its regulatory domain is **phosphorylated by PKA** (driven by **cAMP**) and ATP binds its nucleotide-binding domains.

## What goes wrong in CF
| Organ | Normal CFTR job | In CF |
|---|---|---|
| **Airway** | Secretes Cl-, water follows, mucus stays thin | Thick mucus, infections (Pseudomonas, S. aureus) |
| **Pancreas** | Cl- exit drives HCO3- secretion | Ducts blocked, insufficiency |
| **Sweat duct** | **Reabsorbs** Cl- (and Na+) | **High sweat Cl-** (> 60 mmol/L diagnostic) |
| Vas deferens | | Absent: male infertility |

Commonest mutation: **ΔF508**, a misfolded protein that is broken down before reaching the membrane.

> CFTR = cAMP/PKA-regulated, ATP-gated Cl- channel. Sweat gland: absorbs Cl-, so CF sweat is salty.', '{"0": "Voltage-gated channels open on depolarisation; CFTR is not voltage-gated.\n\n**Would be correct if** the channel were a **voltage-gated Na+ or Ca2+ channel**.", "1": "ACh opens ligand-gated channels such as the **nicotinic receptor**.\n\n**Would be correct if** the disease were **myasthenia gravis** affecting nicotinic receptors.", "3": "Ca2+ alone opens a different set of Cl- channels (**TMEM16A / anoctamin**), not CFTR.\n\n**Would be correct if** the question asked about **Ca2+-activated Cl- channels**, which are an alternative secretory path in CF airways.", "4": "Stretch opens mechanosensitive channels such as **Piezo**.\n\n**Would be correct if** the question asked about **baroreceptor** or touch receptor channels."}'),
  ('PHS-0019', 'Physiology', 'Cell physiology', 'Aquaporins and ADH', 'moderate', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'After a long fast, ADH increases water reabsorption in the collecting duct. Which cellular change in the principal cells causes this?', '["V1 receptor → IP3 → aquaporin-2 inserted into the basolateral membrane", "ADH enters the nucleus and makes aquaporin-1", "ADH opens ENaC Na+ channels so water follows Na+", "V2 receptor → cAMP → aquaporin-2 inserted into the luminal membrane", "ADH increases the Na+-K+ ATPase so water is pumped"]', 3, 3, 'ADH binds **V2 receptors** on the basolateral side of principal cells. **Gs → adenylyl cyclase → cAMP → PKA** causes vesicles containing **aquaporin-2 (AQP2)** to fuse with the **luminal membrane**. Water enters the cell through AQP2 and leaves through **AQP3 and AQP4** on the basolateral membrane, which are always present.

```flow
ADH → V2 receptor (basolateral)
Gs → cAMP → PKA
AQP2 vesicles fuse with luminal membrane
Water moves from lumen into the hypertonic interstitium
Concentrated urine
```

## Aquaporins in the kidney
| Aquaporin | Site | ADH-regulated? |
|---|---|---|
| AQP1 | Proximal tubule, thin descending limb | No |
| **AQP2** | **Collecting duct, luminal** | **Yes** |
| AQP3, AQP4 | Collecting duct, basolateral | No |

Nephrogenic diabetes insipidus: **V2 receptor** or **AQP2** mutation, or lithium.

> ADH → V2 → cAMP → AQP2 to the luminal membrane.', '{"0": "V1 receptors use Gq and cause **vasoconstriction**; they do not insert water channels.\n\n**Would be correct if** the question asked how ADH (vasopressin) **constricts blood vessels**.", "1": "ADH is a peptide and cannot enter the nucleus. AQP1 is not regulated by ADH.\n\n**Would be correct if** the hormone were a steroid such as **aldosterone**, which acts through a nuclear receptor.", "2": "Opening ENaC is mainly the action of **aldosterone**. ADH''s key effect on water is AQP2.\n\n**Would be correct if** the hormone were **aldosterone**.", "4": "Water is never pumped actively. It moves only by osmosis.\n\n**Would be correct if** the question asked how the **medullary interstitium** is made hypertonic, which involves active NaCl transport in the thick ascending limb."}'),
  ('PHS-0020', 'Physiology', 'Cell physiology', 'Osmolarity', 'easy', 'BRS Physiology Ch. 1; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'What is the osmolarity of a 150 mmol/L CaCl2 solution, assuming complete dissociation?', '["150 mOsm/L", "300 mOsm/L", "600 mOsm/L", "75 mOsm/L", "450 mOsm/L"]', 0, 4, '**Osmolarity = g × C**, where **g** is the number of particles each molecule forms in solution.

CaCl2 → **1 Ca2+ + 2 Cl-** = 3 particles.

**150 mmol/L × 3 = 450 mOsm/L**

## Particles per molecule
| Solute | g | 150 mmol/L gives |
|---|---|---|
| Glucose, urea | 1 | 150 mOsm/L |
| NaCl | 2 | 300 mOsm/L |
| **CaCl2** | **3** | **450 mOsm/L** |
| Na2SO4 | 3 | 450 mOsm/L |

Plasma osmolality estimate: **2 × Na+ + glucose/18 + BUN/2.8** (mg/dL), or **2 × Na+ + glucose + urea** (mmol/L).

> Count the particles: CaCl2 gives three.', '{"0": "150 counts the molecules, not the particles. CaCl2 splits into three.\n\n**Would be correct if** the solute did not dissociate, like **glucose** or urea.", "1": "300 counts two particles per molecule.\n\n**Would be correct if** the solution were **150 mmol/L NaCl**.", "2": "600 would mean four particles per molecule.\n\n**Would be correct if** the solute broke into four ions, such as **Na3PO4** (3 Na+ + PO4 3-) at 150 mmol/L.", "3": "75 halves the concentration, as if particles combined.\n\n**Would be correct if** the solution were **75 mmol/L glucose**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Cell physiology'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0001' AND 'PHS-0020';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 20) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 20);
