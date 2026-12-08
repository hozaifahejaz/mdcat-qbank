-- PGET Paper I and FCPS Part 1: Physiology, Cardiovascular system, 20 questions (PHS-0041 to PHS-0060).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0041', 'Physiology', 'Cardiovascular system', 'SA node pacemaker potential', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Ivabradine slows the heart rate in angina without reducing contractility. It blocks the current responsible for the slow depolarisation of SA node cells between beats. Which current is this?', '["Inward Ca2+ through L-type channels", "Outward K+ through delayed rectifier channels", "If (funny current): inward Na+ through HCN channels opened by hyperpolarisation", "Inward Na+ through fast voltage-gated Na+ channels", "Outward K+ through ACh-activated channels"]', 2, 2, 'Phase 4 of the SA node is the **pacemaker potential**, an unstable resting potential that drifts up to threshold. It is driven mainly by **If**, an **inward Na+ current** through **HCN channels**, which open when the cell **repolarises** (hence "funny"). Late in phase 4, T-type then L-type Ca2+ channels add to it. **Ivabradine** blocks If and slows the rate.

## SA node action potential
| Phase | Current | Notes |
|---|---|---|
| **4** | **If (Na+ in)**, then T-type Ca2+ | **Pacemaker potential**; sets the rate |
| 0 | **L-type Ca2+ in** | Slow upstroke (no fast Na+ channels) |
| 3 | K+ out | Repolarisation |

```flow
? How do autonomic nerves change heart rate? | Sympathetic (β1, cAMP): ↑ If and Ca2+ current → steeper phase 4 → faster | Vagal (M2): ↓ If + ↑ K+ (GIRK) → flatter phase 4, more negative start → slower
```

> Phase 4 slope sets the heart rate; If is the main pacemaker current.', '{"0": "L-type Ca2+ current causes the **upstroke (phase 0)** of the SA node, not the slow pacemaker drift.\n\n**Would be correct if** the question asked about the **SA node upstroke**, or the drug were **verapamil**.", "1": "K+ outflow **repolarises** the cell (phase 3). It does not depolarise it.\n\n**Would be correct if** the question asked about SA node **repolarisation**, or the drug were a class III antiarrhythmic.", "3": "SA node cells have few working fast Na+ channels, because their resting potential is too positive and the channels are inactivated.\n\n**Would be correct if** the question asked about **phase 0 of ventricular or Purkinje** cells.", "4": "ACh-activated K+ current (GIRK, IK-ACh) **slows** the heart by hyperpolarising the cell.\n\n**Would be correct if** the question asked how the **vagus** slows the heart."}'),
  ('PHS-0042', 'Physiology', 'Cardiovascular system', 'Conduction velocity in the heart', 'easy', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which part of the cardiac conduction system conducts the impulse most slowly, allowing time for ventricular filling?', '["Purkinje fibres", "Bundle of His", "Atrial muscle", "AV node", "Ventricular muscle"]', 3, 3, 'The **AV node** conducts slowest (about 0.01–0.05 m/s). This **AV delay** lets the atria finish emptying into the ventricles before they contract. It appears on the ECG as most of the **PR interval**. The **Purkinje fibres** conduct fastest (about 2–4 m/s), so the ventricles contract almost together.

## Conduction speeds (fast to slow)
| Tissue | Speed |
|---|---|
| **Purkinje fibres** | **Fastest** (~2–4 m/s) |
| Atrial muscle | ~1 m/s |
| Ventricular muscle | ~1 m/s |
| Bundle of His | ~1 m/s |
| **AV node** | **Slowest** (~0.05 m/s) |

Memory aid: **"Park At Ventura AVenue"** = Purkinje > Atria > Ventricles > AV node.

> AV node = slowest = PR interval. Purkinje = fastest.', '{"0": "Purkinje fibres are the **fastest** conductors in the heart.\n\n**Would be correct if** the question asked which tissue conducts **fastest**.", "1": "The bundle of His conducts quickly, carrying the impulse from the AV node to the bundle branches.\n\n**Would be correct if** the question asked which structure is the **only normal electrical link** between atria and ventricles (with the AV node).", "2": "Atrial muscle conducts at about 1 m/s, far faster than the AV node.\n\n**Would be correct if** the question asked which tissue produces the **P wave**.", "4": "Ventricular muscle conducts at about 1 m/s.\n\n**Would be correct if** the question asked which tissue produces the **QRS complex**."}'),
  ('PHS-0043', 'Physiology', 'Cardiovascular system', 'Fick principle for cardiac output', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man consumes 250 mL O2/min. His arterial O2 content is 0.20 mL O2/mL blood and his pulmonary artery (mixed venous) O2 content is 0.15 mL O2/mL blood. What is his cardiac output?', '["1,250 mL/min", "3,750 mL/min", "7,000 mL/min", "12,500 mL/min", "5,000 mL/min"]', 0, 4, 'The **Fick principle**: O2 taken up by the lungs equals blood flow through the lungs times the difference in O2 content.

**Cardiac output = O2 consumption / (arterial O2 − mixed venous O2)**

= 250 / (0.20 − 0.15) = 250 / 0.05 = **5,000 mL/min**

```flow
O2 consumption: 250 mL/min
Arteriovenous O2 difference: 0.20 − 0.15 = 0.05 mL/mL
Cardiac output = 250 ÷ 0.05 = 5,000 mL/min (5 L/min)
```

## Useful cardiovascular formulas
| Quantity | Formula |
|---|---|
| **Cardiac output** | **SV × HR**, or **VO2 / (CaO2 − CvO2)** |
| Stroke volume | EDV − ESV |
| Ejection fraction | SV / EDV |
| Mean arterial pressure | CO × TPR, or DBP + ⅓ pulse pressure |
| Resistance (Poiseuille) | 8ηl / πr⁴ |

> Fick: CO = O2 used ÷ A-V O2 difference. Use mixed venous blood from the pulmonary artery.', '{"0": "1,250 comes from dividing by 0.20 instead of the A-V difference.\n\n**Would be correct if** mixed venous O2 content were **zero** (impossible in life).", "1": "3,750 has no matching calculation here.\n\n**Would be correct if** the A-V difference were about **0.067 mL/mL** (for example arterial 0.20, venous 0.133).", "2": "7,000 would need an A-V difference of about 0.036 mL/mL.\n\n**Would be correct if** venous O2 content were about **0.164 mL/mL**.", "3": "12,500 would come from dividing 250 by 0.02.\n\n**Would be correct if** the A-V difference were only **0.02 mL/mL**, as in a high-output state."}'),
  ('PHS-0044', 'Physiology', 'Cardiovascular system', 'Poiseuille''s law', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'An arteriole''s radius falls to half its original value with sympathetic stimulation. If other factors stay the same, what happens to its resistance?', '["It doubles", "It increases 16-fold", "It increases 4-fold", "It increases 8-fold", "It halves"]', 1, 1, '**Poiseuille''s law**: R = **8ηl / πr⁴**. Resistance is inversely proportional to the **fourth power of the radius**.

If r halves: R rises by **2⁴ = 16 times**. Flow (at the same pressure) falls to 1/16.

## What changes resistance?
| Factor | Effect on R | Example |
|---|---|---|
| **Radius** | **∝ 1/r⁴** | Arteriolar tone, the main control |
| Length | ∝ l | Usually fixed |
| Viscosity | ∝ η | **Polycythaemia** raises R; anaemia lowers it |

**Arterioles** are the main site of **total peripheral resistance**, because they have small radius and strong smooth muscle.

> Halve the radius, multiply the resistance by 16.', '{"0": "Doubling would apply if resistance were inversely proportional to radius alone, which it is not.\n\n**Would be correct if** the question asked what happens to R when **viscosity or length doubles**.", "2": "Four-fold would be the effect if R depended on r².\n\n**Would be correct if** the question asked about halving the radius when R depended on **cross-sectional area** (r²).", "3": "Eight-fold would be a cubic relation.\n\n**Would be correct if** the radius fell to about **60%** of its original value (1/0.6⁴ ≈ 8).", "4": "Resistance **rises** when a vessel narrows; it does not fall.\n\n**Would be correct if** the radius **increased by about 19%** (1.19⁴ ≈ 2), as in vasodilation."}'),
  ('PHS-0045', 'Physiology', 'Cardiovascular system', 'Velocity and cross-sectional area', 'easy', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In which part of the circulation is the velocity of blood flow lowest?', '["Aorta", "Large arteries", "Capillaries", "Arterioles", "Venae cavae"]', 2, 2, 'Velocity = **flow / total cross-sectional area** (v = Q/A). The same cardiac output passes every level, so velocity is lowest where the **total cross-sectional area** is largest: the **capillaries**. Slow flow gives time for exchange.

## Across the circulation
| Vessel | Total cross-sectional area | Velocity | Role |
|---|---|---|---|
| Aorta | Smallest | **Highest** | |
| **Arterioles** | Moderate | | **Highest resistance**, biggest pressure drop |
| **Capillaries** | **Largest** | **Lowest** | **Exchange** |
| Veins | Moderate | Moderate | **Largest blood volume** (capacitance) |

> Capillaries: largest total area, slowest flow, best exchange.', '{"0": "The aorta has the **smallest** total cross-sectional area, so velocity is **highest** there.\n\n**Would be correct if** the question asked where velocity is **highest**.", "1": "Large arteries have small total cross-sectional area and fast flow.\n\n**Would be correct if** the question asked which vessels are **most compliant** after the aorta (elastic arteries buffering pulse pressure).", "3": "Arterioles have the **highest resistance** and the largest pressure drop, but velocity is lower still in capillaries.\n\n**Would be correct if** the question asked where the **largest fall in pressure** occurs.", "4": "Venae cavae have a small total area, so velocity rises again there.\n\n**Would be correct if** the question asked which vessels hold the **largest blood volume** (veins as a group)."}'),
  ('PHS-0046', 'Physiology', 'Cardiovascular system', 'Frank-Starling mechanism', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient is given a rapid infusion of 1 L of saline. Venous return and left ventricular end-diastolic volume increase. Contractility and heart rate are unchanged. What happens to stroke volume, and why?', '["It decreases, because the ventricle is over-stretched", "It is unchanged, because contractility is unchanged", "It increases, because sympathetic activity raises contractility", "It increases, because greater stretch improves filament overlap and Ca2+ sensitivity", "It decreases, because afterload rises"]', 3, 3, 'The **Frank-Starling law**: the heart pumps what it receives. Greater **end-diastolic volume (preload)** stretches the fibres towards their optimal length. This improves **actin-myosin overlap** and raises **troponin C sensitivity to Ca2+**, so the force of contraction and **stroke volume increase**. This is a change in **preload**, moving **along** the same Starling curve, not a change in contractility.

```flow
? What moves the Starling curve? | Up and left (more contractility): sympathetic, digoxin, inotropes | Down and right (less contractility): heart failure, β-blockers, acidosis | Along the curve: change in preload (EDV)
```

## Preload, afterload, contractility
| Change | Example | Effect on SV |
|---|---|---|
| ↑ Preload | Infusion, venoconstriction | ↑ (along curve) |
| ↑ Afterload | Hypertension, aortic stenosis | ↓ (ESV rises) |
| ↑ Contractility | Sympathetic, inotropes | ↑ (new curve) |

> More filling, more stretch, more stroke volume: Frank-Starling.', '{"0": "A normal heart in the physiological range does not reach the falling limb of the curve; filling raises SV.\n\n**Would be correct if** the patient had a severely **failing, dilated** ventricle near the top of a flat curve, where extra volume adds little or causes oedema.", "1": "SV can rise without any change in contractility, through the length-dependent mechanism.\n\n**Would be correct if** the question asked whether **EDV changed**; if EDV were constant, SV would be unchanged.", "2": "The stem says contractility is unchanged. The rise comes from preload, not sympathetic activity.\n\n**Would be correct if** the patient were given **adrenaline or dobutamine** instead of fluid.", "4": "Afterload is aortic pressure (or wall stress); a modest infusion does not raise it enough to lower SV.\n\n**Would be correct if** the patient had a sudden rise in **aortic pressure**, such as a hypertensive crisis."}'),
  ('PHS-0047', 'Physiology', 'Cardiovascular system', 'Ejection fraction', 'easy', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Echocardiography shows a left ventricular end-diastolic volume of 140 mL and end-systolic volume of 70 mL. Heart rate is 70/min. What are the stroke volume and ejection fraction?', '["SV 70 mL, EF 100%", "SV 70 mL, EF 50%", "SV 105 mL, EF 75%", "SV 140 mL, EF 50%", "SV 70 mL, EF 33%"]', 1, 1, '**Stroke volume = EDV − ESV** = 140 − 70 = **70 mL**.

**Ejection fraction = SV / EDV** = 70 / 140 = **50%**.

Cardiac output = 70 mL × 70/min = **4.9 L/min**.

| Measure | Normal |
|---|---|
| EF | ~55–70% |
| EF in HFrEF | **≤ 40%** |
| EF 41–49% | Mildly reduced |

EF is a measure of **contractility**. An EF of 50% is borderline.

> SV = EDV − ESV; EF = SV ÷ EDV.', '{"0": "EF of 100% would mean the ventricle emptied completely (ESV 0), which never happens.\n\n**Would be correct if** the question asked for the ratio of stroke volume to **end-systolic** volume (70 ÷ 70 = 1).", "2": "This would need an ESV of 35 mL, not 70 mL.\n\n**Would be correct if** the end-systolic volume were **35 mL** (SV 105, EF 75%), as in a hyperdynamic ventricle.", "3": "140 mL is the EDV, not the volume ejected.\n\n**Would be correct if** the question asked for the **end-diastolic volume**.", "4": "33% would be SV divided by (EDV + ESV).\n\n**Would be correct if** EDV were **210 mL** with SV 70 mL."}'),
  ('PHS-0048', 'Physiology', 'Cardiovascular system', 'Pulse pressure in the elderly', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 78-year-old man has a blood pressure of 170/70 mmHg. His stroke volume is normal. What best explains his wide pulse pressure?', '["Increased compliance of the aorta", "Reduced stroke volume", "Increased heart rate", "Reduced compliance of a stiff aorta", "Low total peripheral resistance from arteriolar dilation"]', 3, 3, '**Pulse pressure = systolic − diastolic.** It depends mainly on **stroke volume** and **arterial compliance**. A young elastic aorta stretches to absorb each stroke volume. With age, the aorta becomes **stiff (less compliant)**, so the same stroke volume raises systolic pressure more. Less recoil in diastole lets diastolic pressure fall. Result: **isolated systolic hypertension** with a **wide pulse pressure**.

**Compliance = ΔV / ΔP**; lower compliance → bigger ΔP for the same ΔV.

## Causes of wide pulse pressure
| Cause | Mechanism |
|---|---|
| **Aortic stiffness (age, atherosclerosis)** | **↓ Compliance** |
| **Aortic regurgitation** | ↑ SV + diastolic runoff back to LV |
| Hyperdynamic states (fever, thyrotoxicosis, anaemia, PDA) | ↑ SV, ↓ TPR |

Narrow pulse pressure: **aortic stenosis**, cardiac tamponade, heart failure, shock.

> Stiff aorta = less compliance = higher systolic, lower diastolic.', '{"0": "More compliance would **narrow** the pulse pressure, because the aorta would absorb the stroke volume with a smaller pressure rise.\n\n**Would be correct if** the question asked why a **young person** has a narrow pulse pressure.", "1": "A smaller stroke volume **narrows** the pulse pressure.\n\n**Would be correct if** the patient had **aortic stenosis**, haemorrhage or heart failure with a narrow pulse pressure.", "2": "A faster heart rate shortens diastole and tends to **raise** diastolic pressure, narrowing the pulse pressure.\n\n**Would be correct if** the question asked why diastolic pressure rises in **tachycardia**.", "4": "Low TPR lowers diastolic pressure but is not the usual cause in an elderly man with normal SV; his main problem is a stiff aorta.\n\n**Would be correct if** the patient had **septic shock** or a large AV fistula."}'),
  ('PHS-0049', 'Physiology', 'Cardiovascular system', 'Baroreceptor reflex', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man stands up quickly from lying down. Blood pools in his leg veins and arterial pressure falls briefly. How does the carotid sinus baroreflex respond?', '["Carotid sinus firing falls → less vagal and more sympathetic outflow → ↑ heart rate and vasoconstriction", "Carotid sinus firing rises → more vagal outflow → ↓ heart rate", "Carotid body chemoreceptors fire → hyperventilation", "Aortic arch firing rises → ↓ sympathetic outflow", "ADH secretion falls → more water excreted"]', 0, 0, '**Baroreceptors** in the **carotid sinus** (afferent: **glossopharyngeal IX**) and **aortic arch** (afferent: **vagus X**) are **stretch receptors**. When pressure falls, they fire **less**. The **nucleus tractus solitarius** then lowers **parasympathetic** and raises **sympathetic** outflow: heart rate, contractility, arteriolar and venous constriction all rise, restoring pressure.

```flow
Standing → venous pooling → ↓ venous return → ↓ CO → ↓ BP
Carotid sinus stretch ↓ → fewer impulses in CN IX
Nucleus tractus solitarius
↓ Vagal outflow + ↑ sympathetic outflow
↑ HR, ↑ contractility, ↑ TPR, venoconstriction → BP restored
```

## Baroreceptors vs chemoreceptors
| | Baroreceptors | Chemoreceptors |
|---|---|---|
| Site | Carotid **sinus**, aortic arch | Carotid **body**, aortic body |
| Senses | **Stretch (pressure)** | **↓ PO2**, ↑ PCO2, ↓ pH |
| Main role | Short-term BP control | Breathing |

Failure of this reflex causes **orthostatic hypotension** (autonomic neuropathy, diabetes, Parkinson''s, elderly).

> Low pressure → baroreceptors fire less → sympathetic up.', '{"1": "Carotid sinus firing **rises** when pressure **rises**, slowing the heart.\n\n**Would be correct if** the question asked about **carotid sinus massage** or a sudden rise in BP.", "2": "Carotid **body** chemoreceptors respond to low PO2, not to small falls in pressure on standing.\n\n**Would be correct if** the patient were **hypoxic**, for example at high altitude.", "3": "Aortic baroreceptors fire **less** when pressure falls, and sympathetic outflow **rises**.\n\n**Would be correct if** pressure had **risen**.", "4": "Low pressure, if large, raises ADH to retain water; it does not lower it.\n\n**Would be correct if** the patient had **fluid overload**, when atrial stretch reduces ADH."}'),
  ('PHS-0050', 'Physiology', 'Cardiovascular system', 'Starling forces and oedema', 'hard', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In a capillary, hydrostatic pressure (Pc) is 30 mmHg, interstitial hydrostatic pressure (Pi) is −2 mmHg, plasma oncotic pressure (πc) is 25 mmHg and interstitial oncotic pressure (πi) is 3 mmHg. Assuming a reflection coefficient of 1, what is the net driving pressure?', '["10 mmHg, favouring absorption", "10 mmHg, favouring filtration", "4 mmHg, favouring filtration", "32 mmHg, favouring filtration", "0 mmHg, no net movement"]', 1, 1, '**Starling equation**: net pressure = **(Pc − Pi) − (πc − πi)**

= (30 − (−2)) − (25 − 3)
= 32 − 22 = **+10 mmHg**

A positive value means fluid moves **out** of the capillary (**filtration**).

## Causes of oedema
| Starling change | Clinical example |
|---|---|
| **↑ Pc** | Heart failure, venous obstruction, fluid overload |
| **↓ πc** | Nephrotic syndrome, liver cirrhosis, malnutrition |
| ↑ Permeability (K) | Burns, sepsis, inflammation |
| ↓ Lymph drainage | Filariasis, cancer surgery |

```flow
? Net pressure positive? | Yes: filtration (out of capillary) | No: absorption (into capillary)
```

> Net = (Pc − Pi) − (πc − πi); positive means filtration.', '{"0": "The sign shows direction. A positive result means filtration, not absorption.\n\n**Would be correct if** Pc were low, around **10 mmHg** (as at the venous end), making the net value negative.", "2": "4 mmHg comes from ignoring the negative sign of Pi (using +2 instead of −2) and subtracting wrongly.\n\n**Would be correct if** Pi were **+4 mmHg** with the other values unchanged.", "3": "32 mmHg is only the hydrostatic difference (Pc − Pi). It ignores the oncotic pressures that pull fluid back.\n\n**Would be correct if** the question asked only for the **net hydrostatic pressure**, or plasma and interstitial oncotic pressures were equal.", "4": "The forces are not balanced here.\n\n**Would be correct if** Pc were **20 mmHg** with the other values unchanged."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0051', 'Physiology', 'Cardiovascular system', 'Cardiac cycle phases', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'During one phase of the cardiac cycle, left ventricular pressure rises steeply while ventricular volume stays the same. Which valves are closed and which phase is this?', '["Mitral and aortic both closed: isovolumetric contraction", "Mitral open, aortic closed: rapid filling", "Mitral closed, aortic open: rapid ejection", "Mitral and aortic both closed: isovolumetric relaxation", "Mitral open, aortic closed: atrial systole"]', 0, 0, '**Isovolumetric contraction** starts when the **mitral valve closes** (S1) and ends when the **aortic valve opens**. Both valves are shut, so the ventricle contracts with **no change in volume** while pressure rises steeply. It is the phase of **highest O2 consumption**.

## Phases of the left heart cycle
| Phase | Mitral | Aortic | Volume | Pressure |
|---|---|---|---|---|
| Atrial systole | Open | Closed | Rises (last top-up) | Small rise (a wave) |
| **Isovolumetric contraction** | **Closed (S1)** | **Closed** | **Constant (EDV)** | **Rises steeply** |
| Rapid ejection | Closed | Open | Falls fast | Peaks |
| Reduced ejection | Closed | Open | Falls slowly | Falls |
| Isovolumetric relaxation | Closed | **Closed (S2)** | Constant (ESV) | **Falls steeply** |
| Rapid filling | **Open** | Closed | Rises fast (S3 if abnormal) | Low |

```flow
Mitral closes (S1) → isovolumetric contraction
Aortic opens → ejection
Aortic closes (S2) → isovolumetric relaxation
Mitral opens → filling → atrial systole (S4 if stiff ventricle)
```

> Both valves shut + pressure rising = isovolumetric contraction.', '{"1": "In rapid filling, volume **rises** and pressure stays low.\n\n**Would be correct if** the question asked about the phase where an **S3** is heard.", "2": "In rapid ejection, volume **falls** as blood leaves.\n\n**Would be correct if** the question asked when ventricular and aortic pressures **peak**.", "3": "In isovolumetric relaxation, both valves are shut but pressure **falls** steeply.\n\n**Would be correct if** the stem said pressure was **falling** at constant volume (between S2 and mitral opening).", "4": "In atrial systole, volume rises slightly at end-diastole and pressure rises only a little.\n\n**Would be correct if** the question asked about the phase linked to the **a wave** and **S4**."}'),
  ('PHS-0052', 'Physiology', 'Cardiovascular system', 'Splitting of the second heart sound', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A healthy 20-year-old has a second heart sound that splits during inspiration and becomes single during expiration. What causes the split on inspiration?', '["Less venous return to the right heart delays aortic valve closure", "Inspiration speeds conduction in the right bundle branch", "The mitral valve closes later on inspiration", "More venous return to the right heart delays pulmonary valve closure", "Pulmonary vascular resistance rises on inspiration"]', 3, 3, 'In **inspiration**, negative intrathoracic pressure increases **venous return to the right heart**. The right ventricle ejects a larger volume for longer, so **P2 (pulmonary closure) is delayed**. Pooling of blood in the expanded lungs also slightly reduces left heart filling, so A2 comes a little earlier. Result: **physiological splitting** of S2 on inspiration.

## Types of S2 splitting
| Type | Pattern | Cause |
|---|---|---|
| **Physiological** | **Split on inspiration** | Normal |
| Wide | Split in both phases, wider on inspiration | **RBBB**, pulmonary stenosis (P2 late) |
| **Fixed** | Same in both phases | **ASD** |
| Paradoxical (reversed) | Split on **expiration** | **LBBB**, aortic stenosis (A2 late) |

> Inspiration → more blood to the right heart → P2 late → split S2.', '{"0": "Venous return to the right heart **rises**, not falls, on inspiration; and it is pulmonary (not aortic) closure that is delayed.\n\n**Would be correct if** the question asked about **paradoxical splitting**, where A2 is delayed (LBBB, aortic stenosis).", "1": "Breathing does not change bundle branch conduction. A **delayed** right bundle (RBBB) gives wide splitting.\n\n**Would be correct if** the question asked about **wide splitting** in right bundle branch block.", "2": "Mitral closure is part of **S1**, not S2.\n\n**Would be correct if** the question asked about splitting of the **first heart sound**.", "4": "Pulmonary vascular resistance **falls** as the lungs expand (more capacitance), which also delays P2. A rise would not explain the normal split.\n\n**Would be correct if** the question asked about **pulmonary hypertension**, which gives a **loud P2**."}'),
  ('PHS-0053', 'Physiology', 'Cardiovascular system', 'Pressure-volume loops', 'hard', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient is given dobutamine. On the left ventricular pressure-volume loop, end-diastolic volume stays the same. Which change in the loop is expected?', '["Stroke volume rises and end-diastolic volume rises", "Stroke volume falls and end-systolic volume rises", "The loop is narrower and taller", "Only the diastolic filling curve moves upward", "Stroke volume rises and end-systolic volume falls, with a steeper end-systolic pressure-volume line"]', 0, 4, '**Dobutamine** (β1 agonist) raises **contractility**. On the pressure-volume loop, the **end-systolic pressure-volume relationship (ESPVR)** becomes **steeper**. The ventricle empties more, so **ESV falls** and **SV rises** (the loop is wider), with EDV unchanged.

## Pressure-volume loop changes
| Change | EDV | ESV | SV | Loop shape |
|---|---|---|---|---|
| **↑ Contractility** | Same | **↓** | **↑** | **Wider to the left**; steeper ESPVR |
| ↑ Preload | ↑ | Same | ↑ | Wider to the right |
| ↑ Afterload | Same | ↑ | ↓ | **Taller and narrower** |
| ↓ Compliance (diastolic dysfunction) | ↓ | | | Diastolic curve steeper and higher |

> More contractility pushes the left side of the loop leftwards: ESV down, SV up.', '{"0": "A rise in EDV means **more preload**, which is not the main effect of an inotrope.\n\n**Would be correct if** the patient were given **IV fluids**.", "1": "SV falls and ESV rises when contractility **falls** or afterload rises.\n\n**Would be correct if** the patient were given a **β-blocker** or developed heart failure.", "2": "A narrower, taller loop means **higher afterload**: more pressure is needed, so less is ejected.\n\n**Would be correct if** the patient had **aortic stenosis** or a hypertensive crisis.", "3": "A shift of the diastolic curve reflects a change in **compliance**.\n\n**Would be correct if** the patient had **diastolic dysfunction** such as left ventricular hypertrophy or restrictive cardiomyopathy."}'),
  ('PHS-0054', 'Physiology', 'Cardiovascular system', 'Coronary blood flow', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'When is blood flow through the left coronary artery greatest, and what is the main local controller of coronary flow?', '["During systole; sympathetic vasoconstriction", "During diastole; local metabolites such as adenosine and NO", "During systole; myogenic autoregulation", "During diastole; circulating adrenaline", "Evenly through the cycle; arterial PCO2"]', 1, 1, 'In **systole**, the contracting left ventricle **compresses** intramyocardial vessels, so left coronary flow is lowest. Most flow occurs in **diastole**. Coronary flow is controlled mainly by **local metabolites**: **adenosine**, **NO**, CO2, H+, K+ and **hypoxia**. The heart extracts most O2 even at rest (~70–75%), so extra O2 demand must be met by **more flow**.

## Coronary flow facts
| Feature | Detail |
|---|---|
| Peak LV flow | **Early diastole** |
| Right coronary flow | Less affected by systole (lower RV pressure) |
| O2 extraction at rest | **High** (venous PO2 is low) |
| Main control | **Metabolic (adenosine, NO)** |
| Tachycardia | Shortens diastole → less flow time → **angina** |

```flow
↑ Heart work → ↑ O2 demand
Adenosine, NO, CO2, H+ released
Coronary arterioles dilate → ↑ flow
```

> Left coronary flow is diastolic and metabolically controlled.', '{"0": "LV flow is lowest in systole because of compression. Sympathetic α1 effects are overridden by metabolic dilation.\n\n**Would be correct if** the question asked about **skin** or splanchnic circulation, where sympathetic control dominates.", "2": "Myogenic autoregulation helps keep flow steady but is not the main controller, and systolic flow is low.\n\n**Would be correct if** the question asked about **renal** autoregulation (myogenic + tubuloglomerular feedback).", "3": "Diastole is right, but circulating adrenaline is not the main local controller.\n\n**Would be correct if** the question asked about **skeletal muscle in exercise**, where β2 dilation adds to metabolic control.", "4": "Left coronary flow is not even: systolic compression cuts it sharply. PCO2 is one metabolite among several, not the master control here.\n\n**Would be correct if** the question asked about **cerebral** blood flow, which is not squeezed in systole and is controlled mainly by **arterial PCO2**."}'),
  ('PHS-0055', 'Physiology', 'Cardiovascular system', 'Vagal effect on the heart', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Stimulating the right vagus nerve slows the heart. How does acetylcholine change the SA node cells?', '["Closes K+ channels so the cell depolarises faster", "Increases L-type Ca2+ current, raising the threshold", "Blocks Na+-K+ ATPase in the SA node", "Raises cAMP, slowing phase 4", "Opens K+ channels (IK-ACh) and reduces If, so the cell starts more negative and depolarises more slowly"]', 0, 4, 'ACh acts on **M2 receptors** (Gi). The **βγ subunits** open **K+ channels (IK-ACh / GIRK)**, making the maximum diastolic potential **more negative**. The **α subunit** lowers **cAMP**, which **reduces If** and L-type Ca2+ current. Phase 4 becomes **flatter**, the threshold is reached later, and heart rate falls (**negative chronotropy**). At the AV node it slows conduction (**negative dromotropy**, longer PR).

```flow
Vagus → ACh → M2 receptor (Gi)
βγ: opens GIRK K+ channels → hyperpolarisation
α: ↓ cAMP → ↓ If and ↓ ICa
Flatter phase 4 from a more negative start
Slower heart rate; slower AV conduction
```

| Autonomic effect | SA node (rate) | AV node (conduction) | Ventricle (force) |
|---|---|---|---|
| **Vagal (M2)** | **↓** | **↓** | Little |
| Sympathetic (β1) | ↑ | ↑ | ↑ |

> Vagus: M2 → K+ out, less If → slower heart.', '{"0": "Closing K+ channels and faster depolarisation describes **speeding up**, not slowing.\n\n**Would be correct if** the question asked about some **sympathetic** effects on pacemaker cells.", "1": "ACh **reduces** L-type Ca2+ current; increasing it is a sympathetic effect.\n\n**Would be correct if** the question asked how **noradrenaline** raises heart rate and contractility.", "2": "ACh does not block the Na+-K+ ATPase. Digoxin does, and its vagal effects come through the central nervous system.\n\n**Would be correct if** the question asked about **digoxin''s** direct action on myocytes.", "3": "ACh **lowers** cAMP via Gi. Raised cAMP speeds the heart.\n\n**Would be correct if** the question asked about **β1** stimulation (Gs → cAMP)."}'),
  ('PHS-0056', 'Physiology', 'Cardiovascular system', 'Haemorrhage compensation', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man loses about 1 litre of blood in a road accident. Which set of compensatory changes is expected within minutes?', '["↓ heart rate, vasodilation, ↓ renin", "↑ heart rate, vasodilation, ↓ ADH", "↓ heart rate, venous dilation, ↑ ANP", "No change in heart rate; ↑ ANP and ↓ aldosterone", "↑ heart rate, ↑ contractility, arteriolar and venous constriction, ↑ renin and ADH"]', 0, 4, 'Blood loss lowers venous return, cardiac output and arterial pressure. The **baroreceptor reflex** raises **sympathetic** outflow: **tachycardia**, more **contractility**, **arteriolar constriction** (↑ TPR) and **venoconstriction** (↑ venous return). Sympathetic activity and low renal perfusion raise **renin → angiotensin II → aldosterone**. Low atrial stretch and angiotensin II raise **ADH**. Low capillary pressure draws interstitial fluid into the capillaries.

```flow
Haemorrhage → ↓ venous return → ↓ CO → ↓ BP
Baroreceptors fire less
↑ Sympathetic: ↑ HR, ↑ contractility, ↑ TPR, venoconstriction
↓ Renal perfusion + β1 → renin → angiotensin II → aldosterone
↓ Atrial stretch → ↑ ADH, ↓ ANP
↓ Capillary pressure → fluid shifts into vessels
```

| Hormone | After haemorrhage |
|---|---|
| Renin, angiotensin II, aldosterone | **↑** |
| ADH | **↑** |
| ANP | **↓** |
| Adrenaline | **↑** |

> Haemorrhage: sympathetic up, renin up, ADH up, ANP down.', '{"0": "Slowing, vasodilation and low renin would make shock worse.\n\n**Would be correct if** the question asked about a **vasovagal faint** (sudden vagal bradycardia and vasodilation).", "1": "Tachycardia is right, but vessels constrict and ADH rises.\n\n**Would be correct if** the question asked about **septic shock**, with tachycardia and vasodilation.", "2": "These responses would lower pressure further.\n\n**Would be correct if** the patient had **volume overload**, when ANP rises and the heart slows.", "3": "ANP falls when atria are underfilled, and aldosterone rises.\n\n**Would be correct if** the patient had **heart failure or fluid overload**, which raise ANP and BNP."}'),
  ('PHS-0057', 'Physiology', 'Cardiovascular system', 'ECG intervals', 'easy', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'An ECG shows a PR interval of 0.28 s with every P wave followed by a QRS complex. Which part of the conduction pathway is slowed?', '["The AV node", "The SA node", "The bundle branches", "Ventricular repolarisation", "Atrial depolarisation alone"]', 0, 0, 'The **PR interval** (normal **0.12–0.20 s**) runs from the start of atrial depolarisation to the start of ventricular depolarisation. Most of it is **AV node delay**. A PR above 0.20 s with every P conducted is **first-degree heart block**.

## ECG waves and intervals
| Part | Represents | Normal |
|---|---|---|
| P wave | Atrial depolarisation | < 0.12 s |
| **PR interval** | **Atrial depolarisation + AV node delay** | **0.12–0.20 s** |
| QRS | Ventricular depolarisation | < 0.12 s |
| ST segment | Plateau: ventricles fully depolarised | Isoelectric |
| T wave | Ventricular repolarisation | |
| QT interval | Whole ventricular action potential | < 0.44 s (corrected) |

> Long PR = slow AV node = first-degree block.', '{"1": "SA node problems change **rate or rhythm** (sinus bradycardia, pauses), not the PR interval.\n\n**Would be correct if** the ECG showed **sinus pauses** or sinus bradycardia.", "2": "Bundle branch delay **widens the QRS** (> 0.12 s).\n\n**Would be correct if** the ECG showed a **wide QRS** with RBBB or LBBB pattern.", "3": "Slow ventricular repolarisation **lengthens the QT**.\n\n**Would be correct if** the ECG showed a **long QT**, as with hypokalaemia, hypocalcaemia or some drugs.", "4": "Slow atrial depolarisation alone widens the **P wave** but rarely makes the PR this long.\n\n**Would be correct if** the ECG showed a **broad, notched P wave** from left atrial enlargement (P mitrale)."}'),
  ('PHS-0058', 'Physiology', 'Cardiovascular system', 'Mean arterial pressure', 'easy', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient''s blood pressure is 120/90 mmHg. What is the estimated mean arterial pressure?', '["105 mmHg", "110 mmHg", "100 mmHg", "30 mmHg", "95 mmHg"]', 2, 2, 'At normal heart rates, the heart spends about **two-thirds of the cycle in diastole**, so mean pressure is closer to diastolic pressure.

**MAP ≈ diastolic + ⅓ pulse pressure**

Pulse pressure = 120 − 90 = 30 mmHg
MAP = 90 + 30/3 = 90 + 10 = **100 mmHg**

## Related formulas
| Quantity | Formula |
|---|---|
| Pulse pressure | Systolic − diastolic |
| **MAP** | **DBP + ⅓ PP**, or **CO × TPR** |
| Cerebral perfusion pressure | MAP − intracranial pressure |

> MAP = diastolic + a third of pulse pressure.', '{"0": "105 is the simple average of systolic and diastolic pressure, which overestimates MAP because diastole lasts longer.\n\n**Would be correct if** systole and diastole lasted **equally long**, as at very fast heart rates.", "1": "110 would add two-thirds of the pulse pressure to diastolic.\n\n**Would be correct if** the heart spent **two-thirds of the cycle in systole**, which does not happen.", "3": "30 mmHg is the **pulse pressure**.\n\n**Would be correct if** the question asked for **pulse pressure**.", "4": "95 would add only a sixth of the pulse pressure.\n\n**Would be correct if** the blood pressure were **115/85 mmHg** (85 + 30/3 = 95)."}'),
  ('PHS-0059', 'Physiology', 'Cardiovascular system', 'Law of Laplace', 'moderate', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In dilated cardiomyopathy, the left ventricle is enlarged with a thin wall. Why must each muscle fibre develop more tension to produce the same ventricular pressure?', '["Wall tension is proportional to pressure × radius ÷ wall thickness (Laplace)", "Wall tension is inversely proportional to radius", "Wall tension depends only on pressure", "A larger ventricle has shorter sarcomeres", "Dilated ventricles have more cross-bridges per fibre"]', 0, 0, 'The **law of Laplace** for a sphere: **wall stress (T) = P × r / 2h**, where P is pressure, r radius and h wall thickness. A **dilated** ventricle has a larger radius and often a thinner wall, so each fibre must develop **more tension** (higher **afterload** at the fibre level) to make the same pressure. This raises **myocardial O2 demand**.

## Ventricular remodelling
| Load | Remodelling | Laplace effect |
|---|---|---|
| **Pressure overload** (aortic stenosis, hypertension) | **Concentric hypertrophy** (thicker wall) | ↑ h lowers wall stress |
| **Volume overload** (regurgitation) | **Eccentric hypertrophy** (dilation) | ↑ r raises wall stress |

> Bigger radius, thinner wall → more wall stress (Laplace).', '{"1": "Tension is **directly** proportional to radius, not inversely.\n\n**Would be correct if** the question asked about **pressure inside a sphere** at fixed wall tension: P = 2T/r, so small alveoli need more surfactant.", "2": "Radius and wall thickness also matter, not just pressure.\n\n**Would be correct if** the question compared two ventricles of **identical size and thickness**.", "3": "Dilated ventricles have stretched, not shorter, sarcomeres.\n\n**Would be correct if** the question asked about a **small, underfilled** ventricle (as in haemorrhage).", "4": "Dilation reduces filament overlap at extreme stretch and does not add cross-bridges per fibre.\n\n**Would be correct if** the question asked why stretch **up to optimal length** increases force (Frank-Starling)."}'),
  ('PHS-0060', 'Physiology', 'Cardiovascular system', 'Venous return and mean systemic pressure', 'hard', 'BRS Physiology Ch. 3; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'On a cardiac output-venous return graph, a large IV fluid infusion shifts the venous return curve to the right without changing its slope. What has changed?', '["Total peripheral resistance has decreased", "Myocardial contractility has increased", "Mean systemic filling pressure has increased", "Right atrial pressure has fallen", "Venous compliance has increased"]', 2, 2, 'The **venous return curve** crosses the x-axis at the **mean systemic filling pressure (MSFP)**, the pressure in the circulation when the heart stops. Venous return is driven by **MSFP − right atrial pressure**. More **blood volume** (or venoconstriction) raises MSFP and moves the curve **right in parallel**. The new intersection with the cardiac function curve gives higher CO and right atrial pressure.

## Shifts of the venous return curve
| Change | Venous return curve | Cardiac function curve |
|---|---|---|
| **↑ Blood volume / venoconstriction** | **Parallel shift right (↑ MSFP)** | Unchanged |
| ↓ Blood volume / venodilation | Parallel shift left | Unchanged |
| ↓ TPR (arteriolar dilation) | **Rotates** upward (steeper), MSFP same | Rotates up |
| ↑ Contractility | Unchanged | **Shifts up** |

> Volume changes shift venous return in parallel; TPR changes rotate it.', '{"0": "A fall in TPR **rotates** the venous return curve (steeper slope) without moving its x-intercept.\n\n**Would be correct if** the stem said the curve became **steeper** with the same intercept, as with arteriolar dilation.", "1": "Contractility moves the **cardiac function** curve, not the venous return curve.\n\n**Would be correct if** the stem said the **cardiac output curve shifted upward**, as with an inotrope.", "3": "Right atrial pressure **rises** at the new intersection after an infusion.\n\n**Would be correct if** the patient were given a **venodilator** and atrial pressure fell.", "4": "More venous compliance (venodilation) **lowers** MSFP and shifts the curve **left**.\n\n**Would be correct if** the curve shifted **left**, as with nitrates."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Cardiovascular system'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0041' AND 'PHS-0060';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 60) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 60);
