-- PGET Paper I and FCPS Part 1: Physiology, Respiratory system, 20 questions (PHS-0061 to PHS-0080).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0061', 'Physiology', 'Respiratory system', 'Lung volumes and capacities', 'easy', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which lung volume or capacity cannot be measured by simple spirometry?', '["Tidal volume", "Vital capacity", "Inspiratory reserve volume", "Expiratory reserve volume", "Functional residual capacity"]', 0, 4, 'A spirometer measures only air that moves in and out. **Residual volume (RV)** never leaves the lungs, so it, and every capacity containing it (**FRC** and **TLC**), needs **helium dilution**, **nitrogen washout** or **body plethysmography**.

## Volumes and capacities
| Measure | Made of | Spirometry? |
|---|---|---|
| Tidal volume (TV) | ~500 mL | Yes |
| IRV, ERV | | Yes |
| **Residual volume (RV)** | Air left after maximal expiration | **No** |
| Vital capacity | TV + IRV + ERV | Yes |
| Inspiratory capacity | TV + IRV | Yes |
| **FRC** | **ERV + RV** | **No** |
| **TLC** | **VC + RV** | **No** |

FRC is the volume at rest, where the inward recoil of the lung balances the outward recoil of the chest wall.

> Anything containing RV (RV, FRC, TLC) needs helium dilution or plethysmography.', '{"0": "Tidal volume is the normal breath, easily measured by spirometry.\n\n**Would be correct if** the question asked which volume is about **500 mL** at rest.", "1": "Vital capacity is the maximal breath out after a maximal breath in; it excludes RV and is measured by spirometry.\n\n**Would be correct if** the question asked which measure falls in **restrictive lung disease** and neuromuscular weakness.", "2": "IRV is air inhaled above a normal breath; spirometry measures it.\n\n**Would be correct if** the question asked which volume is used most in **exercise** to raise tidal volume.", "3": "ERV is air exhaled beyond a normal breath; spirometry measures it.\n\n**Would be correct if** the question asked which volume, added to RV, makes **FRC**."}'),
  ('PHS-0062', 'Physiology', 'Respiratory system', 'Physiological dead space (Bohr)', 'hard', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient has a tidal volume of 500 mL, an arterial PCO2 of 40 mmHg and a mixed expired PCO2 of 30 mmHg. What is his physiological dead space?', '["150 mL", "125 mL", "375 mL", "200 mL", "333 mL"]', 1, 1, '**Bohr equation**: VD = VT × (PaCO2 − PECO2) / PaCO2

= 500 × (40 − 30) / 40 = 500 × 0.25 = **125 mL**

Dead space air contains no CO2, so it **dilutes** expired CO2. The more dilution, the larger the dead space.

## Dead space and ventilation
| Measure | Formula |
|---|---|
| **Physiological dead space** | **VT × (PaCO2 − PECO2) / PaCO2** |
| Anatomical dead space | ~150 mL (~1 mL per lb body weight) in conducting airways |
| Minute ventilation | VT × RR |
| **Alveolar ventilation** | **(VT − VD) × RR** |

Physiological dead space = anatomical + **alveolar dead space** (ventilated, unperfused alveoli, e.g. pulmonary embolism).

> Bohr: dead space fraction = (PaCO2 − PECO2) ÷ PaCO2.', '{"0": "150 mL is the normal **anatomical** dead space estimate, not the result of this calculation.\n\n**Would be correct if** the question asked for the usual **anatomical** dead space of an adult.", "2": "375 mL is the **alveolar** part of the tidal volume (500 − 125).\n\n**Would be correct if** the question asked for the **volume of each breath reaching perfused alveoli**.", "3": "200 mL would need a mixed expired PCO2 of 24 mmHg.\n\n**Would be correct if** PECO2 were **24 mmHg** with the same PaCO2.", "4": "333 mL comes from dividing by PECO2 (30) instead of PaCO2.\n\n**Would be correct if** the dead space fraction were 2/3, for example PECO2 about **13 mmHg** in a large pulmonary embolism."}'),
  ('PHS-0063', 'Physiology', 'Respiratory system', 'Alveolar ventilation', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Two people each have a minute ventilation of 6 L/min. Person A breathes 500 mL × 12/min; person B breathes 250 mL × 24/min. Dead space is 150 mL in both. Which statement is correct?', '["Both have the same alveolar ventilation because minute ventilation is equal", "A''s alveolar ventilation is 4.2 L/min, B''s is 2.4 L/min, so B will retain CO2", "B has higher alveolar ventilation because of faster breathing", "A''s alveolar ventilation is 6 L/min", "B''s alveolar ventilation is 6 L/min minus 150 mL"]', 1, 1, '**Alveolar ventilation = (VT − VD) × RR**. Each breath first fills the dead space.

- A: (500 − 150) × 12 = **4,200 mL/min**
- B: (250 − 150) × 24 = **2,400 mL/min**

Rapid shallow breathing wastes more ventilation on the dead space. Lower alveolar ventilation means **higher PaCO2** (PaCO2 ∝ VCO2 / VA).

```flow
Rapid shallow breathing
Larger share of each breath stays in dead space
↓ Alveolar ventilation
↑ PaCO2 (hypercapnia)
```

> Deep slow breaths ventilate alveoli better than fast shallow ones.', '{"0": "Equal minute ventilation does not mean equal alveolar ventilation, because dead space is subtracted from every breath.\n\n**Would be correct if** dead space were **zero**.", "2": "B breathes faster, but each breath is so small that most of it stays in the dead space.\n\n**Would be correct if** B''s tidal volume stayed the same while the rate rose.", "3": "6 L/min is A''s minute ventilation, not alveolar ventilation.\n\n**Would be correct if** the question asked for A''s **minute ventilation**.", "4": "Dead space is subtracted from **each breath**, not once per minute.\n\n**Would be correct if** the person took only **one breath per minute** (which is not the case)."}'),
  ('PHS-0064', 'Physiology', 'Respiratory system', 'Surfactant and alveolar stability', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A baby born at 29 weeks develops grunting, intercostal recession and a ''ground-glass'' chest X-ray within hours of birth. Lack of which substance explains this, and how does it normally help?', '["Elastin; it increases lung recoil", "Mucus; it traps particles in small airways", "Dipalmitoylphosphatidylcholine; it lowers surface tension, most in small alveoli, preventing collapse", "Sphingomyelin; it lowers surface tension in small alveoli", "Alpha-1 antitrypsin; it protects alveolar walls from elastase"]', 2, 2, '**Neonatal respiratory distress syndrome** is caused by too little **surfactant**, mainly **dipalmitoylphosphatidylcholine (DPPC, lecithin)**, made by **type II pneumocytes** from about 24 weeks, adequate by ~35 weeks. By **Laplace''s law (P = 2T/r)**, small alveoli would need more pressure to stay open and would empty into larger ones. Surfactant **lowers surface tension**, more so as alveoli shrink, so small alveoli do not collapse. It also **raises compliance**.

```flow
Prematurity → too little surfactant
↑ Surface tension
Small alveoli collapse (atelectasis), ↓ compliance
↑ Work of breathing, hypoxaemia, ground-glass X-ray
```

## Surfactant facts
| Point | Detail |
|---|---|
| Made by | **Type II pneumocytes** (lamellar bodies) |
| Main component | **DPPC (lecithin)** |
| Fetal maturity test | **Lecithin:sphingomyelin ratio > 2** |
| Speeds production | **Maternal corticosteroids** (betamethasone) |
| Delays production | **Maternal diabetes** (fetal insulin) |

> Surfactant lowers surface tension, keeps small alveoli open and makes lungs compliant.', '{"0": "Elastin gives lung **recoil**, not alveolar stability against surface tension.\n\n**Would be correct if** the question asked what is destroyed in **emphysema**, lowering recoil.", "1": "Mucus traps particles and is cleared by cilia; it does not prevent alveolar collapse.\n\n**Would be correct if** the question asked about **cystic fibrosis** or the mucociliary escalator.", "3": "Sphingomyelin is not the active surfactant. Its level in amniotic fluid stays fairly constant through pregnancy, so it serves as the reference in the L:S ratio.\n\n**Would be correct if** the question asked which lipid is the **denominator of the lecithin:sphingomyelin ratio**.", "4": "Alpha-1 antitrypsin deficiency causes **panacinar emphysema** and liver disease in adults, not RDS at birth.\n\n**Would be correct if** a young non-smoker had **basal emphysema** and liver cirrhosis."}'),
  ('PHS-0065', 'Physiology', 'Respiratory system', 'Obstructive vs restrictive spirometry', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 60-year-old smoker has FEV1 1.2 L (45% predicted), FVC 2.8 L (80% predicted), and TLC 120% predicted. What pattern is this?', '["Restrictive: low FVC and low TLC", "Normal: FVC above 80% predicted", "Restrictive: FEV1/FVC is high", "Mixed obstructive and restrictive: both FEV1 and TLC are low", "Obstructive: FEV1/FVC 43%, raised TLC from air trapping"]', 0, 4, 'FEV1/FVC = 1.2 / 2.8 = **43%** (normal > 70%). That is **obstruction**: air cannot get out fast. Air trapping and hyperinflation raise **TLC, RV and FRC**. This fits **COPD**.

## Spirometry patterns
| | Obstructive | Restrictive |
|---|---|---|
| Examples | **COPD, asthma**, bronchiectasis | **Fibrosis**, sarcoidosis, obesity, neuromuscular, kyphoscoliosis |
| FEV1 | ↓↓ | ↓ |
| FVC | ↓ or normal | ↓↓ |
| **FEV1/FVC** | **< 70%** | **Normal or ↑** |
| TLC | **↑** (hyperinflation) | **↓** |
| RV | ↑↑ | ↓ |

```flow
? FEV1/FVC < 0.7? | Yes: obstruction → check reversibility (asthma vs COPD) | No: check TLC → low TLC = restriction
```

> Low FEV1/FVC with high TLC = obstruction with air trapping.', '{"0": "TLC is **raised**, not reduced, so this is not restriction.\n\n**Would be correct if** TLC were **below 80%** predicted with a normal or high FEV1/FVC, as in pulmonary fibrosis.", "1": "FVC alone is not enough; the FEV1/FVC ratio is very low.\n\n**Would be correct if** FEV1 were also near normal (FEV1/FVC > 70%).", "2": "The ratio here is low (43%), not high.\n\n**Would be correct if** the ratio were **above 80%** with low volumes, as in fibrosis.", "3": "TLC is high, so restriction is not present.\n\n**Would be correct if** a patient had COPD **plus** obesity or fibrosis, with low ratio **and** low TLC."}'),
  ('PHS-0066', 'Physiology', 'Respiratory system', 'Airway resistance', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Where in the normal respiratory tree is most of the airway resistance found?', '["Terminal bronchioles", "Respiratory bronchioles", "Alveolar ducts", "Medium-sized bronchi", "The trachea alone"]', 3, 3, 'Although each small airway is narrow, there are **huge numbers in parallel**, so their total resistance is small. The **medium-sized bronchi** (around generations 4–8) give the **most resistance**.

## Airway resistance facts
| Factor | Effect on resistance |
|---|---|
| **Medium bronchi** | **Highest share of total** |
| Small airways | Low total (many in parallel), "silent zone" of early disease |
| ↑ Lung volume | ↓ Resistance (airways pulled open) |
| Sympathetic (β2) | Bronchodilation, ↓ R |
| Parasympathetic (M3) | Bronchoconstriction, ↑ R |
| ↑ Gas density (deep diving) | ↑ R; helium-O2 lowers it |

> Most resistance: medium-sized bronchi. Small airways are many and in parallel.', '{"0": "Terminal bronchioles are very numerous and in parallel, so their combined resistance is low.\n\n**Would be correct if** the question asked about the resistance of a **single** airway, which is highest for the narrowest.", "1": "Respiratory bronchioles are part of the respiratory zone with very large total cross-section.\n\n**Would be correct if** the question asked where **gas exchange begins**.", "2": "Alveolar ducts have negligible resistance.\n\n**Would be correct if** the question asked which structures are part of the **respiratory zone**.", "4": "The trachea contributes, but less than the medium bronchi together.\n\n**Would be correct if** the question asked where **turbulent flow** is most likely at rest."}'),
  ('PHS-0067', 'Physiology', 'Respiratory system', 'Alveolar gas equation and A-a gradient', 'hard', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'At sea level on room air, a patient has PaO2 60 mmHg and PaCO2 40 mmHg. Using a respiratory quotient of 0.8 and inspired PO2 of 150 mmHg, what is the A-a gradient, and what does it suggest?', '["10 mmHg; pure hypoventilation", "40 mmHg; high altitude", "0 mmHg; anaemia", "90 mmHg; carbon monoxide poisoning", "40 mmHg; impaired gas exchange such as V/Q mismatch, shunt or diffusion problem"]', 0, 4, '**Alveolar gas equation**: PAO2 = PIO2 − PaCO2/R = 150 − 40/0.8 = 150 − 50 = **100 mmHg**

**A-a gradient** = PAO2 − PaO2 = 100 − 60 = **40 mmHg** (normal ≈ 5–15 mmHg, rises with age).

A **raised gradient** means O2 is not getting from alveoli to blood properly.

## Causes of hypoxaemia
| Cause | A-a gradient | Corrects with 100% O2? |
|---|---|---|
| Hypoventilation | **Normal** | Yes |
| High altitude (low PIO2) | **Normal** | Yes |
| **V/Q mismatch** | **↑** | Yes |
| **Diffusion limitation** | **↑** | Yes |
| **Right-to-left shunt** | **↑** | **No** |

```flow
Hypoxaemia → calculate A-a gradient
? Normal or raised? | Normal: hypoventilation or low inspired O2 | Raised: V/Q mismatch, diffusion problem or shunt → give 100% O2; no improvement = shunt
```

> A-a gradient up = lung problem; normal gradient = ventilation or altitude.', '{"0": "Pure hypoventilation raises PaCO2 and keeps the gradient **normal**. Here PaCO2 is normal and the gradient is 40.\n\n**Would be correct if** PaCO2 were high (e.g. 80 mmHg in opioid overdose) with a normal gradient.", "1": "High altitude lowers PIO2 but leaves the gradient **normal**.\n\n**Would be correct if** the gradient were normal and inspired PO2 were low (at altitude).", "2": "Anaemia lowers O2 **content**, not PaO2, and the gradient stays normal.\n\n**Would be correct if** the patient had a normal PaO2 with low haemoglobin.", "3": "CO poisoning does not lower PaO2; it lowers O2 saturation and content.\n\n**Would be correct if** the question asked about a patient with normal PaO2 but low measured **SaO2** and cherry-red skin."}'),
  ('PHS-0068', 'Physiology', 'Respiratory system', 'Oxygen-haemoglobin dissociation curve', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'During heavy exercise, muscle capillary blood becomes warmer, more acidic and higher in CO2. How does this change the O2-haemoglobin dissociation curve, and why does it help?', '["Shifts left (↓ P50), so haemoglobin holds O2 more tightly", "Shifts right, so haemoglobin loads more O2 in the muscle", "No shift; only the amount of haemoglobin changes", "Shifts right (↑ P50), so haemoglobin unloads more O2 to the muscle", "Shifts left, so more O2 is delivered to the muscle"]', 3, 3, 'A **right shift** means lower affinity (**higher P50**), so Hb gives up more O2 at the same PO2. This is the **Bohr effect** at work in active tissues.

## Causes of right and left shift
| Right shift (↓ affinity, unload) | Left shift (↑ affinity, hold) |
|---|---|
| ↑ **CO2** | ↓ CO2 |
| ↑ **H+** (↓ pH) | ↓ H+ (alkalosis) |
| ↑ **Temperature** | ↓ Temperature |
| ↑ **2,3-BPG** (altitude, anaemia) | ↓ 2,3-BPG (stored blood) |
| Exercise | **Fetal Hb (HbF)**, **CO**, methaemoglobin |

Memory aid for right shift: **"CADET, face right!"** = CO2, Acid, 2,3-DPG, Exercise, Temperature.

> Right shift = release O2 where it is needed (hot, acidic, high-CO2 tissue).', '{"0": "A left shift increases affinity and would make unloading **harder**.\n\n**Would be correct if** the blood were **cold and alkalotic**, or contained HbF or CO.", "1": "A right shift helps **unloading**, not loading. Loading happens in the lungs.\n\n**Would be correct if** the question asked about the lungs, where **less CO2 and H+** shift the curve left and help loading.", "2": "CO2, H+ and temperature change Hb''s affinity, so the curve does shift.\n\n**Would be correct if** the patient had **anaemia** without other changes: the curve shape is unchanged, but O2 content falls.", "4": "A left shift **reduces** delivery to tissues.\n\n**Would be correct if** the question asked how **fetal blood** takes O2 from maternal blood across the placenta (left-shifted HbF)."}'),
  ('PHS-0069', 'Physiology', 'Respiratory system', 'Carbon monoxide poisoning', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A family is found drowsy in a closed room with a coal heater. Pulse oximetry reads 98% and arterial PO2 is 100 mmHg, yet the patients are hypoxic. Why?', '["CO lowers alveolar PO2", "CO causes a right-to-left shunt", "CO blocks O2 diffusion across the alveolar membrane", "CO binds Hb with high affinity, lowering O2 content and shifting the curve left; PaO2 is unaffected", "CO increases 2,3-BPG so Hb cannot carry O2"]', 3, 3, '**Carbon monoxide** binds haemoglobin about **200–250 times** more strongly than O2, forming **carboxyhaemoglobin**. This lowers **O2 content**, and the remaining sites hold O2 more tightly (**left shift**), so delivery falls further. **PaO2** (dissolved O2) is normal. **Standard pulse oximeters cannot tell COHb from oxyHb**, so they read falsely high. CO also blocks **cytochrome c oxidase**.

```flow
CO → carboxyhaemoglobin
↓ O2 content + left shift (poor unloading)
Tissue hypoxia despite normal PaO2 and SpO2
Treat: 100% O2 (half-life COHb ~4–5 h → ~1 h); hyperbaric O2 if severe
```

## PaO2 vs O2 content
| Condition | PaO2 | SaO2 | O2 content |
|---|---|---|---|
| **CO poisoning** | **Normal** | **↓ (true value)** | **↓** |
| Anaemia | Normal | Normal | ↓ |
| High altitude | ↓ | ↓ | ↓ |
| Methaemoglobinaemia | Normal | ↓ (oximeter ~85%) | ↓ |

> CO: normal PaO2, falsely normal SpO2, low O2 content. Use CO-oximetry.', '{"0": "CO does not change alveolar PO2; the PaO2 is normal.\n\n**Would be correct if** the patients were at **high altitude** or had hypoventilation.", "1": "CO does not create a shunt.\n\n**Would be correct if** the patient had a **congenital heart defect** with right-to-left flow, where 100% O2 does not correct hypoxaemia.", "2": "CO is used to measure diffusing capacity (DLCO), but at poisoning levels it does not block O2 diffusion.\n\n**Would be correct if** the patient had **pulmonary fibrosis** with a thickened membrane.", "4": "CO shifts the curve **left**; raised 2,3-BPG would shift it **right**.\n\n**Would be correct if** the question asked about adaptation to **high altitude or chronic anaemia**."}'),
  ('PHS-0070', 'Physiology', 'Respiratory system', 'Carbon dioxide transport', 'easy', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In what form is most CO2 carried in venous blood?', '["Dissolved in plasma", "Bound to haemoglobin as carbaminohaemoglobin", "As bicarbonate (HCO3-) in plasma", "Bound to plasma albumin", "As carbonic acid"]', 2, 2, 'About **70%** of CO2 is carried as **HCO3-**. In red cells, **carbonic anhydrase** converts CO2 + H2O → H2CO3 → **H+ + HCO3-**. HCO3- leaves the cell in exchange for Cl- (**chloride shift, Hamburger shift**). H+ is buffered by deoxyhaemoglobin.

```flow
CO2 enters red cell
CO2 + H2O → H2CO3 (carbonic anhydrase)
H2CO3 → H+ + HCO3-
HCO3- out to plasma, Cl- in (chloride shift)
H+ buffered by deoxy-Hb (Haldane effect)
```

## CO2 transport
| Form | Share |
|---|---|
| **HCO3-** | **~70%** |
| Carbaminohaemoglobin | ~20–23% |
| Dissolved | ~7–10% |

**Haldane effect**: deoxygenated Hb carries more CO2 and H+. In the lungs, oxygenation releases CO2.

> Most CO2 travels as bicarbonate after the chloride shift.', '{"0": "Dissolved CO2 is only about 7–10%, though it sets PaCO2.\n\n**Would be correct if** the question asked which form **determines PCO2**.", "1": "Carbamino compounds carry about 20%.\n\n**Would be correct if** the question asked which form is linked to Hb amino groups, increased by the **Haldane effect**.", "3": "Plasma proteins carry only a tiny amount as carbamino compounds.\n\n**Would be correct if** the question asked about the main **plasma protein buffer**, not CO2 carriage.", "4": "Carbonic acid exists only briefly before splitting into H+ and HCO3-.\n\n**Would be correct if** the question asked about the **intermediate** formed by carbonic anhydrase."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0071', 'Physiology', 'Respiratory system', 'Regional V/Q differences', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In an upright person, how do ventilation, perfusion and the V/Q ratio at the lung apex compare with the base?', '["Both ventilation and perfusion are lower at the apex, but perfusion falls more, so V/Q is highest at the apex", "Ventilation is higher at the apex, so V/Q is lowest at the apex", "Perfusion is higher at the apex, so V/Q is lowest at the apex", "V/Q is the same everywhere because gravity affects both equally", "The apex has the lowest PAO2 because of its low V/Q"]', 0, 0, 'Gravity affects **blood flow** much more than ventilation. At the **apex**, both are lower than at the base, but perfusion falls **far more**, so **V/Q is high (~3)**. At the **base**, both are higher but perfusion rises more, so **V/Q is low (~0.6)**. Overall average ≈ 0.8.

## Apex vs base (upright)
| | Apex | Base |
|---|---|---|
| Ventilation | ↓ | ↑ |
| Perfusion | ↓↓ | ↑↑ |
| **V/Q** | **High** | **Low** |
| PAO2 | **Highest** | Lowest |
| PACO2 | Lowest | Highest |

Clinical link: **reactivation TB** favours the **apex** (high PO2 suits aerobic Mycobacterium).

## V/Q extremes
| V/Q | Meaning | Example |
|---|---|---|
| **∞** | **Dead space** (ventilated, no flow) | **Pulmonary embolism** |
| **0** | **Shunt** (perfused, no air) | Airway obstruction, pneumonia, ARDS |

> Apex: high V/Q, high PO2. Base: low V/Q.', '{"1": "Ventilation is **lower** at the apex, not higher, and the apical V/Q is the highest, not the lowest.\n\n**Would be correct if** the question asked about a person **lying on one side**, where the dependent lung gets more of both.", "2": "Perfusion is **lowest** at the apex because of gravity.\n\n**Would be correct if** the question asked about the **base** of the lung.", "3": "Gravity affects perfusion much more than ventilation, so V/Q varies.\n\n**Would be correct if** the person were in **zero gravity** (space), where V/Q is more uniform.", "4": "The apex has the **highest** PAO2, because its V/Q is high.\n\n**Would be correct if** the question asked about the **base**, which has the lowest PAO2."}'),
  ('PHS-0072', 'Physiology', 'Respiratory system', 'Pulmonary embolism and dead space', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A large pulmonary embolus blocks blood flow to the right lower lobe, which is still ventilated. What is the V/Q ratio of that region, and how do the alveolar gases there change?', '["V/Q approaches zero; alveolar gas approaches mixed venous blood", "V/Q approaches infinity; alveolar gas approaches inspired air (high PO2, near-zero PCO2)", "V/Q stays normal; only PaO2 falls", "V/Q stays about 0.8; alveolar gas matches arterial values", "V/Q approaches infinity; PACO2 rises above 40 mmHg"]', 1, 1, 'With ventilation but **no perfusion**, the region becomes **dead space**: **V/Q → ∞**. No CO2 is added and no O2 is removed, so alveolar gas resembles **humidified inspired air** (PO2 ≈ 150, PCO2 ≈ 0 mmHg).

## V/Q extremes
| | **V/Q = ∞ (dead space)** | **V/Q = 0 (shunt)** |
|---|---|---|
| Example | **Pulmonary embolism** | Airway obstruction, pneumonia, atelectasis |
| PAO2 | → **150 mmHg** | → **40 mmHg** (mixed venous) |
| PACO2 | → **0 mmHg** | → **46 mmHg** |
| Effect of 100% O2 | Helps (other regions) | **Little help** |

> No blood flow = dead space = alveolar gas like inspired air.', '{"0": "V/Q of zero describes a **shunt**: blood flow with no ventilation.\n\n**Would be correct if** the airway to the lobe were **blocked** (e.g. mucus plug) while blood still flowed.", "2": "The blocked region has a very abnormal V/Q, not a normal one.\n\n**Would be correct if** the question asked about **anaemia**, where V/Q is normal but O2 content falls.", "3": "A V/Q of about 0.8 is the normal average. Here perfusion is absent, so the ratio is far from normal.\n\n**Would be correct if** the question asked about a **normal** lung region, where PAO2 ≈ 100 and PACO2 ≈ 40 mmHg.", "4": "Without blood flow, no CO2 is delivered, so PACO2 falls towards zero.\n\n**Would be correct if** the question asked about a **shunt** region, where PACO2 approaches mixed venous (~46 mmHg)."}'),
  ('PHS-0073', 'Physiology', 'Respiratory system', 'Right-to-left shunt', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient with severe ARDS has a PaO2 of 50 mmHg on room air. On 100% O2 it rises only to 60 mmHg. What is the most likely mechanism of his hypoxaemia?', '["Hypoventilation", "Diffusion limitation", "Right-to-left shunt", "Mild V/Q mismatch", "High altitude"]', 2, 2, 'In a **shunt**, blood passes through unventilated alveoli (or bypasses the lungs) without meeting any alveolar gas. Giving 100% O2 cannot reach that blood, so PaO2 **improves little**. In ARDS, flooded and collapsed alveoli act as a large **intrapulmonary shunt**.

## Response to 100% O2
| Cause | A-a gradient | Response to 100% O2 |
|---|---|---|
| Hypoventilation | Normal | **Good** |
| High altitude | Normal | **Good** |
| V/Q mismatch | ↑ | **Good** |
| Diffusion limitation | ↑ | **Good** |
| **Shunt** | **↑** | **Poor** |

```flow
Hypoxaemia → give 100% O2
? PaO2 rises a lot? | Yes: hypoventilation, altitude, V/Q mismatch or diffusion | No: shunt (ARDS, atelectasis, cyanotic heart disease)
```

> Hypoxaemia that 100% O2 barely corrects = shunt.', '{"0": "Hypoventilation corrects easily with extra O2, and raises PaCO2 with a normal A-a gradient.\n\n**Would be correct if** the patient had **opioid overdose** with high PaCO2 and good response to O2.", "1": "Diffusion limitation improves well with 100% O2 because the alveolar PO2 rises so high.\n\n**Would be correct if** the patient had **interstitial lung fibrosis** with exercise desaturation.", "3": "V/Q mismatch improves well with supplemental O2.\n\n**Would be correct if** the patient had **COPD** or asthma that responded to oxygen.", "4": "Altitude lowers PIO2; adding O2 corrects it fully.\n\n**Would be correct if** the patient were a climber who improved fully with O2 at **high altitude**."}'),
  ('PHS-0074', 'Physiology', 'Respiratory system', 'Hypoxic pulmonary vasoconstriction', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'When a bronchus is blocked by a mucus plug, blood flow to the poorly ventilated segment falls. What is the mechanism, and why is it useful?', '["Low PO2 dilates pulmonary arterioles to improve O2 delivery", "Sympathetic nerves constrict the vessels", "High PCO2 constricts bronchial arteries", "Low alveolar PO2 constricts pulmonary arterioles, diverting blood to well-ventilated lung", "Mechanical compression of capillaries by the plug"]', 3, 3, 'Unlike systemic arterioles, **pulmonary arterioles constrict in response to low alveolar PO2** (**hypoxic pulmonary vasoconstriction**). This sends blood away from poorly ventilated alveoli to well-ventilated ones, keeping **V/Q** matched and limiting hypoxaemia.

## Systemic vs pulmonary response to hypoxia
| Circulation | Response to ↓ PO2 |
|---|---|
| Systemic | **Dilation** (more O2 delivery) |
| **Pulmonary** | **Constriction** (better V/Q matching) |

Problems:
- **Global** hypoxia (altitude, COPD) constricts the whole pulmonary bed → **pulmonary hypertension** → **cor pulmonale**.
- In the **fetus**, hypoxic constriction keeps pulmonary resistance high; the first breath raises PO2, lowers resistance and helps close the ductus.

> Lung vessels constrict to hypoxia; body vessels dilate.', '{"0": "Hypoxia dilates **systemic** arterioles, not pulmonary ones.\n\n**Would be correct if** the question asked about **coronary or skeletal muscle** arterioles.", "1": "Pulmonary vessels have weak sympathetic control; the response is local.\n\n**Would be correct if** the question asked about **skin** vessels in cold or haemorrhage.", "2": "Bronchial arteries are systemic and are not the main site of this response.\n\n**Would be correct if** the question asked about the vessels that bleed in **massive haemoptysis** (bronchial arteries).", "4": "A mucus plug blocks the airway, not the capillaries.\n\n**Would be correct if** the question asked about capillary compression in **zone 1** of the lung, where alveolar pressure exceeds arterial pressure."}'),
  ('PHS-0075', 'Physiology', 'Respiratory system', 'Central chemoreceptors', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Breathing increases when arterial PCO2 rises from 40 to 45 mmHg. Which receptors respond most, and to what?', '["Carotid body receptors, responding to falling PaO2", "Central chemoreceptors, responding directly to H+ in arterial blood", "Aortic baroreceptors, responding to stretch", "Pulmonary stretch receptors (Hering-Breuer reflex)", "Central chemoreceptors in the medulla, responding to H+ in CSF formed from CO2"]', 0, 4, '**Central chemoreceptors** on the ventral surface of the **medulla** drive most of the response to CO2. CO2 crosses the **blood-brain barrier** freely (H+ does not), forms carbonic acid in **CSF**, and the released **H+** stimulates the receptors. CSF has little protein buffer, so pH changes a lot.

```flow
↑ PaCO2
CO2 crosses blood-brain barrier
CO2 + H2O → H+ + HCO3- in CSF
H+ stimulates medullary chemoreceptors
↑ Ventilation → CO2 falls
```

## Chemoreceptors
| | Central | Peripheral (carotid > aortic bodies) |
|---|---|---|
| Responds to | **↑ PCO2 (via CSF H+)** | **↓ PaO2 (< 60 mmHg)**, ↑ PCO2, ↑ H+ |
| Share of CO2 response | **~70–80%** | ~20–30%, faster |
| Afferent | | Carotid: **IX**; aortic: X |
| In chronic CO2 retention | **Adapt** (CSF HCO3- rises) | Hypoxic drive becomes important |

> CO2 drives breathing through CSF H+ at the medulla.', '{"0": "The carotid bodies sense PaO2 mainly when it drops **below about 60 mmHg**; a small CO2 rise works mostly centrally.\n\n**Would be correct if** the stimulus were **hypoxaemia**, for example at high altitude.", "1": "H+ in arterial blood does not cross the blood-brain barrier easily.\n\n**Would be correct if** the question asked about **metabolic acidosis**, which acts mainly via the **peripheral** chemoreceptors.", "2": "Aortic baroreceptors sense **blood pressure**, not CO2.\n\n**Would be correct if** the question asked about blood pressure control via the **vagus**.", "3": "The Hering-Breuer reflex limits inspiration when lungs over-inflate, mainly in infants.\n\n**Would be correct if** the question asked what **stops inspiration** with large tidal volumes."}'),
  ('PHS-0076', 'Physiology', 'Respiratory system', 'High altitude acclimatisation', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A lowlander climbs to 4,500 m. On the first day he hyperventilates. Which set of changes appears over the next few days?', '["Respiratory alkalosis, then renal HCO3- excretion; ↑ 2,3-BPG; ↑ erythropoietin", "Respiratory acidosis, then renal HCO3- retention", "Left shift of the O2 curve from low 2,3-BPG", "Pulmonary vasodilation and lower pulmonary pressure", "Fall in haematocrit from plasma volume expansion"]', 0, 0, 'Low PIO2 lowers PaO2, which stimulates the **peripheral chemoreceptors**. **Hyperventilation** lowers PaCO2, causing **respiratory alkalosis**. Over days the kidneys **excrete HCO3-**, letting ventilation rise further. Red cells make more **2,3-BPG** (right shift), the kidneys release **erythropoietin** (polycythaemia), and pulmonary vessels constrict.

```flow
↓ PIO2 → ↓ PaO2
Peripheral chemoreceptors → hyperventilation
↓ PaCO2 → respiratory alkalosis
Kidneys excrete HCO3- (days)
↑ 2,3-BPG, ↑ EPO → ↑ Hb, hypoxic pulmonary vasoconstriction
```

| Change | Benefit or risk |
|---|---|
| Hyperventilation | ↑ PAO2 |
| ↑ 2,3-BPG | Easier O2 unloading |
| ↑ EPO, ↑ Hb | ↑ O2 content |
| Pulmonary vasoconstriction | **Pulmonary hypertension**, HAPE |
| **Acetazolamide** | Speeds HCO3- loss, prevents **acute mountain sickness** |

> Altitude: hyperventilate → alkalosis → kidney dumps HCO3-.', '{"1": "Hyperventilation lowers CO2, causing **alkalosis**, not acidosis.\n\n**Would be correct if** the patient were **hypoventilating** (COPD, opioids), with renal compensation by HCO3- retention.", "2": "2,3-BPG **rises** at altitude, shifting the curve right.\n\n**Would be correct if** the question asked about **stored bank blood**, which is low in 2,3-BPG.", "3": "Hypoxia **constricts** pulmonary vessels, raising pulmonary pressure.\n\n**Would be correct if** the question asked what **inhaled nitric oxide** or descent does.", "4": "Haematocrit **rises** at altitude, early from plasma loss and later from erythropoiesis.\n\n**Would be correct if** the question asked about **pregnancy**, where plasma volume rises more than red cell mass."}'),
  ('PHS-0077', 'Physiology', 'Respiratory system', 'Diffusion- vs perfusion-limited gas exchange', 'hard', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Carbon monoxide is used to measure the lung''s diffusing capacity (DLCO). Why is CO suitable for this?', '["Its uptake is perfusion-limited: it equilibrates quickly with blood", "Its uptake is diffusion-limited: Hb binds it so avidly that its partial pressure in blood stays near zero", "It does not bind haemoglobin at all", "It diffuses faster than CO2", "It measures airway resistance"]', 1, 1, 'CO binds **haemoglobin** so strongly that its **partial pressure in capillary blood stays near zero**. The alveolar-capillary gradient never disappears, so the amount taken up depends only on how well it **diffuses** across the membrane: **diffusion-limited**. This makes CO ideal for testing **DLCO**.

## Diffusion- vs perfusion-limited gases
| | Diffusion-limited | Perfusion-limited |
|---|---|---|
| Example | **CO**; O2 in fibrosis, exercise, altitude | **N2O**; O2 and CO2 normally |
| Equilibrium along capillary | **Never reached** | Reached early |
| Uptake raised by | Better diffusion (area, thinness) | More blood flow |

## DLCO
| Low DLCO | High DLCO |
|---|---|
| **Emphysema** (↓ area), **fibrosis** (↑ thickness), anaemia, PE | Polycythaemia, alveolar haemorrhage, asthma |

> CO = diffusion-limited = perfect for measuring DLCO.', '{"0": "Perfusion-limited gases equilibrate early; uptake depends on blood flow, not membrane diffusion.\n\n**Would be correct if** the gas were **nitrous oxide**, or O2 in normal resting lungs.", "2": "CO binds Hb very strongly; that is what makes it useful.\n\n**Would be correct if** the gas were an **inert gas** such as helium, used for lung volume measurement.", "3": "CO2 is far more **soluble** and diffuses about 20 times faster than O2. CO''s value is its avid Hb binding, not speed.\n\n**Would be correct if** the question asked which gas diffuses **fastest** across the alveolar membrane (CO2).", "4": "DLCO measures gas transfer across the alveolar membrane, not airflow through the airways.\n\n**Would be correct if** the test were **body plethysmography** or the FEV1/FVC ratio, which reflect airway resistance."}'),
  ('PHS-0078', 'Physiology', 'Respiratory system', 'Anaemia and oxygen content', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A woman with iron-deficiency anaemia (Hb 7 g/dL) has a normal chest. Which pattern of oxygen values is expected?', '["Low PaO2, low SaO2, low O2 content", "Normal PaO2, low SaO2, normal O2 content", "Normal PaO2, normal SaO2, low O2 content", "Normal PaO2, normal SaO2, high O2 content", "Normal PaO2, normal SaO2, normal O2 content"]', 2, 2, '**PaO2** depends on alveolar gas and lung function, not on Hb. **SaO2** depends on PaO2. **O2 content** depends on the **amount of Hb**:

**O2 content = (1.34 × Hb × SaO2) + (0.003 × PaO2)**

With Hb of 7 g/dL, content is about **half normal** despite normal PaO2 and SaO2.

## O2 values in common states
| Condition | PaO2 | SaO2 | O2 content |
|---|---|---|---|
| **Anaemia** | **N** | **N** | **↓** |
| Polycythaemia | N | N | ↑ |
| CO poisoning | N | ↓ | ↓ |
| Hypoxaemia (lung disease, altitude) | ↓ | ↓ | ↓ |

> Anaemia lowers O2 content but leaves PaO2 and saturation normal.', '{"0": "Low PaO2 and SaO2 point to lung disease or low inspired O2.\n\n**Would be correct if** the patient had **pneumonia** or were at **high altitude**.", "1": "Low SaO2 with normal PaO2 means Hb is blocked, as in CO poisoning or methaemoglobinaemia, and content would be low, not normal.\n\n**Would be correct if** the patient had **methaemoglobinaemia** (with low content).", "3": "High O2 content needs **more** haemoglobin, not less.\n\n**Would be correct if** the patient had **polycythaemia** (high Hb) with normal lungs.", "4": "With Hb of 7 g/dL, content cannot be normal.\n\n**Would be correct if** her Hb were **normal** (about 15 g/dL)."}'),
  ('PHS-0079', 'Physiology', 'Respiratory system', 'Pneumothorax and intrapleural pressure', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A stab wound lets air enter the left pleural space. What happens to the left lung and chest wall?', '["Intrapleural pressure becomes atmospheric; the lung collapses inward and the chest wall springs outward", "Intrapleural pressure becomes more negative; the lung over-expands", "The lung and chest wall both collapse inward", "The lung stays inflated because surfactant holds it open", "Intrapleural pressure rises above atmospheric with each breath and the mediastinum shifts to the right"]', 0, 0, 'Normally the lung tends to **recoil inward** and the chest wall tends to **spring outward**. These opposite forces create a **negative intrapleural pressure** (about −5 cmH2O at FRC). When air enters the pleural space, pressure becomes **atmospheric (zero)**. The opposing forces are freed: the **lung collapses** and the **chest wall springs out**.

```flow
Air enters pleural space
Intrapleural pressure → 0 (atmospheric)
Lung recoils inward → collapse
Chest wall recoils outward → hemithorax expands
```

## Pneumothorax types
| Type | Feature |
|---|---|
| Primary spontaneous | Tall thin young men (apical blebs) |
| Secondary | COPD, CF, TB |
| **Tension** | Valve effect, rising pressure, mediastinal shift **away**, ↓ venous return, shock → **needle decompression** |

> Lung pulls in, chest wall springs out; the pleural seal holds them together.', '{"1": "Pressure rises to atmospheric, not more negative, so the lung collapses rather than expands.\n\n**Would be correct if** the question asked about a **deep inspiration**, when intrapleural pressure becomes more negative.", "2": "The chest wall naturally springs **outward**, not inward, when freed.\n\n**Would be correct if** the question asked only about the **lung**, which does collapse inward.", "3": "Surfactant lowers surface tension but cannot keep the lung open once the pleural seal is lost.\n\n**Would be correct if** the question asked what prevents **alveolar collapse** inside an intact lung.", "4": "A simple open wound lets pleural pressure equal atmospheric pressure. Pressure keeps rising only if air can enter but not leave.\n\n**Would be correct if** the wound acted as a **one-way valve** (tension pneumothorax), pushing the mediastinum away to the right and causing hypotension."}'),
  ('PHS-0080', 'Physiology', 'Respiratory system', 'Peripheral chemoreceptors and hypoxic drive', 'moderate', 'BRS Physiology Ch. 4; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which stimulus is sensed by the carotid bodies but not by the central chemoreceptors?', '["A fall in arterial PO2 below about 60 mmHg", "A rise in arterial PCO2", "A fall in CSF pH", "A rise in body temperature", "Stretch of the bronchial walls"]', 0, 0, 'Only the **peripheral chemoreceptors** (mainly the **carotid bodies**, afferent **IX**) sense **hypoxaemia**. Their firing rises sharply when **PaO2 falls below about 60 mmHg**. They also respond to raised PCO2 and to H+ (metabolic acidosis). Central chemoreceptors are **not** stimulated by hypoxia.

## Who senses what?
| Stimulus | Central | Peripheral |
|---|---|---|
| **↓ PaO2** | **No** | **Yes** (< 60 mmHg) |
| ↑ PaCO2 | **Yes** (main) | Yes |
| ↑ Arterial H+ (metabolic acidosis) | Little | **Yes** |
| ↓ CSF pH | **Yes** | No |

Clinical link: in chronic CO2 retainers, the central response adapts, so **hypoxic drive** matters more. High-flow O2 can worsen hypercapnia (mostly by V/Q effects and the Haldane effect, partly by reduced drive). Target **SpO2 88–92%**.

> Only the carotid bodies sense low PaO2.', '{"1": "Both central and peripheral receptors respond to raised PCO2; central ones respond most.\n\n**Would be correct if** the question asked which receptors give **most** of the response to CO2 (central).", "2": "CSF pH is sensed by the **central** chemoreceptors.\n\n**Would be correct if** the question asked what central chemoreceptors actually detect.", "3": "Temperature changes breathing through the hypothalamus, not through chemoreceptors.\n\n**Would be correct if** the question asked why **fever** increases breathing rate.", "4": "Stretch is sensed by **pulmonary stretch receptors** (vagal afferents).\n\n**Would be correct if** the question asked about the **Hering-Breuer** inflation reflex."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Respiratory system'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0061' AND 'PHS-0080';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 80) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 80);
