-- PGET Paper II and FCPS Part 1: Medicine, Nephrology, 20 questions (MED-0061 to MED-0080).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0061', 'Medicine', 'Nephrology', 'Hyperkalaemia emergency', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 64-year-old man with stage 4 chronic kidney disease was started on spironolactone for heart failure two weeks ago. He feels weak. His potassium is 7.4 mmol/L and the ECG shows tall peaked T waves, a widened QRS and loss of P waves. What is the first drug to give?', '["Intravenous insulin with glucose", "Calcium resonium (sodium polystyrene sulfonate) orally", "Intravenous furosemide", "Intravenous sodium bicarbonate", "10 mL of 10% calcium gluconate intravenously over 5 to 10 minutes"]', 0, 4, '## Hyperkalaemia with ECG changes: three jobs in order

| Job | Drug | Onset | Lowers K+? |
|---|---|---|---|
| 1. PROTECT the heart | IV calcium gluconate (or chloride) | 1 to 3 min | No |
| 2. SHIFT K+ into cells | Insulin 10 units + glucose 25 g; nebulised salbutamol | 15 to 30 min | Yes, temporarily |
| 3. REMOVE K+ from the body | Binders (patiromer, sodium zirconium cyclosilicate), loop diuretic if passing urine, DIALYSIS | Hours | Yes |

```flow
K+ 6.5 or more, OR any ECG change
   -> IV calcium gluconate first (repeat if ECG unchanged after 5 min)
   -> insulin-glucose (check glucose hourly: hypoglycaemia risk)
   -> + salbutamol nebuliser
   -> stop the cause (spironolactone, ACEi, trimethoprim, K+ supplements)
   -> remove K+: binder / diuretic / dialysis if refractory or anuric
```

Calcium raises the threshold potential and stabilises the myocardium within minutes, buying time. It does not change the serum potassium.

> Key point: with ECG changes, calcium comes first to protect the heart; insulin-glucose then shifts potassium; only removal (binders, dialysis) lowers total body potassium.', '{"0": "Insulin-glucose is essential and works within 15 to 30 minutes, but it does not protect the myocardium immediately. With a wide QRS, the heart must be stabilised first.\n\n**Would be correct if** the potassium were 6.6 mmol/L with a NORMAL ECG, when shifting potassium is the first drug step.", "1": "Oral resins act over hours to days, cause constipation and colonic necrosis, and do nothing for an arrhythmia now.\n\n**Would be correct if** this were mild chronic hyperkalaemia (5.6 mmol/L) in an outpatient, where a binder (preferably patiromer or sodium zirconium cyclosilicate) lets an ACE inhibitor continue.", "2": "A loop diuretic removes potassium only if the kidneys respond, and it is slow. In stage 4 CKD the effect is small.\n\n**Would be correct if** the patient were fluid overloaded with preserved urine output and moderate hyperkalaemia after the cardiac membrane had been stabilised.", "3": "Bicarbonate helps shift potassium only in significant metabolic acidosis, and the effect is weak and slow.\n\n**Would be correct if** the patient also had severe metabolic acidosis (pH under 7.2 with low bicarbonate) adding to the hyperkalaemia."}'),
  ('MED-0062', 'Medicine', 'Nephrology', 'Prerenal AKI versus acute tubular necrosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old woman has had diarrhoea for four days. Her creatinine has risen from 80 to 210 micromol/L. Urine sodium is 10 mmol/L, fractional excretion of sodium is 0.4%, urine osmolality is 640 mOsm/kg and urine microscopy is bland. What is the most likely diagnosis?', '["Acute tubular necrosis", "Prerenal acute kidney injury", "Acute interstitial nephritis", "Rapidly progressive glomerulonephritis", "Obstructive (postrenal) acute kidney injury"]', 1, 1, '## Reading the urine in AKI

| Test | Prerenal | Acute tubular necrosis |
|---|---|---|
| Urine sodium | Under 20 mmol/L | Over 40 mmol/L |
| FENa | Under 1% | Over 2% |
| Urine osmolality | Over 500 (concentrated) | Around 300 (isosthenuric) |
| Urea : creatinine | High | Normal |
| Microscopy | Bland, hyaline casts | Muddy brown granular casts |

```flow
Low perfusion (diarrhoea, bleeding, heart failure, NSAID/ACEi)
   -> tubules INTACT -> avidly reabsorb sodium and water
   -> low urine Na, FENa under 1%, concentrated urine
   => restore volume -> creatinine falls within 24 to 72 h
   (if perfusion stays low -> ischaemic ATN: tubules can no longer
    conserve sodium -> FENa rises)
```

Caveat: diuretics raise FENa even in prerenal states; use fractional excretion of UREA (under 35% = prerenal) instead.

> Key point: a concentrated urine with FENa under 1% and bland sediment means the tubules are working: prerenal AKI, treat with fluids.', '{"0": "Damaged tubules cannot reabsorb sodium or concentrate urine, so FENa is over 2% and osmolality near 300, often with muddy brown casts.\n\n**Would be correct if** the same woman had remained hypotensive for days and now had urine sodium 60 mmol/L, FENa 3% and granular casts.", "2": "AIN shows white cells, white cell casts and sometimes eosinophils in the urine, usually after a new drug.\n\n**Would be correct if** she had started a PPI or penicillin 10 days ago and had fever, rash, sterile pyuria and white cell casts.", "3": "RPGN gives an active sediment with dysmorphic red cells and red cell casts, often with proteinuria.\n\n**Would be correct if** she had haemoptysis, red cell casts and positive anti-GBM or ANCA antibodies.", "4": "Obstruction is found on ultrasound as hydronephrosis; the urine indices are not typically this pattern and diarrhoea gives no reason for it.\n\n**Would be correct if** an elderly man had a palpable bladder, prostatic enlargement and bilateral hydronephrosis on ultrasound."}'),
  ('MED-0063', 'Medicine', 'Nephrology', 'Indications for urgent dialysis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man with acute tubular necrosis after sepsis has passed 150 mL of urine in 24 hours. He is breathless with bilateral crackles and oxygen saturation of 86% despite high-flow oxygen. He has had two doses of IV furosemide 120 mg with no response. Potassium is 5.6 mmol/L, pH 7.29 and urea 28 mmol/L. What is the next step?', '["A third, larger dose of IV furosemide with metolazone", "Urgent renal replacement therapy (haemofiltration or dialysis)", "Intravenous sodium bicarbonate infusion", "Insulin-glucose infusion and repeat potassium in 4 hours", "Wait for renal recovery while restricting fluid to 500 mL per day"]', 1, 1, '## Urgent dialysis: "AEIOU"

| Letter | Indication (when REFRACTORY to medical treatment) |
|---|---|
| A | Acidosis: pH under 7.15 to 7.2 |
| E | Electrolytes: K+ over 6.5 or rising despite treatment |
| I | Intoxication: dialysable toxin (lithium, methanol, ethylene glycol, salicylate) |
| O | Overload: pulmonary oedema not responding to diuretics |
| U | Uraemia: pericarditis, encephalopathy, bleeding |

```flow
Oliguric AKI + pulmonary oedema
   -> high-dose loop diuretic trial
      -> response: continue
      -> NO response -> RENAL REPLACEMENT THERAPY
         (CVVHF if haemodynamically unstable; intermittent HD if stable)
```

His potassium and pH do not yet demand dialysis on their own, but diuretic-resistant pulmonary oedema with hypoxia does.

> Key point: fluid overload causing hypoxia that does not respond to diuretics is an indication for urgent renal replacement therapy.', '{"0": "He has already failed high-dose loop diuretic. Further escalation in anuric ATN delays definitive treatment while he is hypoxic.\n\n**Would be correct if** he were still passing urine and had partly responded, as diuretic resistance in heart failure is often overcome by adding a thiazide like metolazone.", "2": "Bicarbonate adds sodium and volume, worsening pulmonary oedema, and his acidosis (pH 7.29) is not severe.\n\n**Would be correct if** he had severe metabolic acidosis (pH under 7.1) with no fluid overload while awaiting dialysis.", "3": "A potassium of 5.6 does not need insulin-glucose, and it does nothing for the hypoxia.\n\n**Would be correct if** his potassium were 6.8 with ECG changes, as a temporising step while dialysis is arranged.", "4": "Fluid restriction cannot remove the fluid already in his lungs; he is hypoxic now.\n\n**Would be correct if** he were oliguric but euvolaemic with no indication for dialysis, waiting for ATN to recover."}'),
  ('MED-0064', 'Medicine', 'Nephrology', 'Rhabdomyolysis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old labourer is found collapsed after working in 45 °C heat. His urine is dark brown. Dipstick is strongly positive for blood but microscopy shows no red cells. Creatine kinase is 85,000 U/L, potassium 5.9 mmol/L and creatinine 190 micromol/L. What is the most important initial treatment?', '["Intravenous mannitol as the first-line treatment", "Restrict fluids to avoid pulmonary oedema", "Aggressive intravenous isotonic crystalloid aiming for urine output of 200 to 300 mL per hour", "Intravenous calcium gluconate to correct the hypocalcaemia", "Immediate haemodialysis to remove myoglobin"]', 2, 2, '## Rhabdomyolysis

```flow
Muscle breakdown (crush, heat, seizures, statins, cocaine, exertion)
   -> myoglobin released
      -> haem pigment: tubular toxicity + cast obstruction + vasoconstriction
      -> AKI
   -> K+, phosphate, urate released; CALCIUM deposits in muscle
      -> hyperkalaemia, hyperphosphataemia, early HYPOcalcaemia
   Dipstick "blood" +++ but NO red cells on microscopy = myoglobin
   => EARLY, LARGE-VOLUME isotonic fluid (0.9% saline or balanced)
      target urine 200 to 300 mL/h until CK falls under 5,000
```

| Problem | Management |
|---|---|
| Pigment AKI | IV fluids (key) |
| Hyperkalaemia | Standard protocol |
| Hypocalcaemia | Treat ONLY if symptomatic or severe hyperkalaemia |
| Compartment syndrome | Fasciotomy |

> Key point: in rhabdomyolysis the treatment that protects the kidney is early, generous isotonic fluid; bicarbonate and mannitol have no proven benefit.', '{"0": "Mannitol has no proven benefit, and in an oliguric patient it can cause volume overload and hyperosmolality. It is not first-line.\n\n**Would be correct if** the question were about lowering raised intracranial pressure, for example after head injury, where mannitol is a standard osmotic agent.", "1": "He is volume depleted from heat and the pigment needs to be flushed; restricting fluid makes AKI worse.\n\n**Would be correct if** he had already established anuric AKI with pulmonary oedema, when fluids are stopped and dialysis is used.", "3": "Early hypocalcaemia comes from calcium deposited in damaged muscle. Giving calcium increases deposition and rebound HYPERcalcaemia later.\n\n**Would be correct if** he had tetany or seizures from low calcium, or hyperkalaemia with ECG changes needing membrane protection.", "4": "Myoglobin is not efficiently removed by conventional dialysis, and he does not yet meet dialysis criteria.\n\n**Would be correct if** fluids failed and he developed refractory hyperkalaemia, severe acidosis or anuric fluid overload."}'),
  ('MED-0065', 'Medicine', 'Nephrology', 'Contrast-associated AKI', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old diabetic man with an eGFR of 28 mL/min/1.73 m2 needs a contrast CT of the abdomen for suspected malignancy. He takes metformin, ramipril and atorvastatin. Which measure has the best evidence for reducing contrast-associated kidney injury?', '["Oral N-acetylcysteine the day before and day of the scan", "Prophylactic haemodialysis immediately after contrast", "Intravenous furosemide after the scan to flush the contrast", "Cancelling the CT because contrast is contraindicated below eGFR 30", "Intravenous isotonic fluid before and after the scan, with the lowest necessary contrast dose"]', 0, 4, '## Reducing contrast-associated AKI

| Measure | Evidence |
|---|---|
| IV isotonic saline (or bicarbonate) before and after | Recommended in high-risk patients (eGFR under 30) |
| Lowest contrast volume, iso- or low-osmolar agent | Recommended |
| Avoid repeated scans within 48 to 72 h | Recommended |
| Withhold NSAIDs; consider holding diuretics | Sensible |
| Metformin | Withhold at contrast time and for 48 h if eGFR under 30 or AKI (lactic acidosis risk), restart once creatinine stable |
| N-acetylcysteine | No benefit (PRESERVE trial) |
| Prophylactic dialysis | No benefit, possible harm |

```flow
Contrast needed + eGFR under 30
   -> is it essential? (yes: suspected cancer)
   -> IV isotonic fluid, minimal low-osmolar contrast
   -> hold metformin 48 h
   -> recheck creatinine at 48 to 72 h
```

> Key point: if contrast is needed, give it: IV isotonic fluids and the smallest dose are the measures that work; acetylcysteine and dialysis do not.', '{"0": "Large trials (PRESERVE) showed no reduction in AKI, dialysis or death with N-acetylcysteine.\n\n**Would be correct if** the question were about paracetamol overdose, where N-acetylcysteine is the antidote.", "1": "Prophylactic dialysis does not prevent contrast AKI and exposes the patient to risks of a line and dialysis.\n\n**Would be correct if** he were already on maintenance haemodialysis with fluid overload, and his scheduled session simply came after the scan to remove the excess volume.", "2": "Diuretics given to ''flush'' contrast increased AKI in trials by causing volume depletion.\n\n**Would be correct if** he developed pulmonary oedema from fluid overload, when a loop diuretic treats the congestion.", "3": "Low eGFR is not an absolute contraindication. Missing a cancer diagnosis is a bigger harm, and the risk is reduced with precautions.\n\n**Would be correct if** an equally good test without contrast existed, such as non-contrast MRI or ultrasound, for the question being asked."}'),
  ('MED-0066', 'Medicine', 'Nephrology', 'Membranous nephropathy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old man has had leg swelling for two months. Urine protein is 8 g/day, serum albumin 21 g/L and cholesterol 9.2 mmol/L. Urine microscopy shows no red cell casts. Anti-PLA2R antibody is strongly positive. He now has sudden left flank pain and haematuria. What complication is most likely?', '["Renal cell carcinoma", "Acute pyelonephritis", "Ureteric calculus from hypercalciuria", "Renal vein thrombosis", "Crescentic transformation to rapidly progressive glomerulonephritis"]', 3, 3, '## Membranous nephropathy

| Feature | Detail |
|---|---|
| Who | Commonest primary nephrotic syndrome in non-diabetic ADULTS (Caucasians) |
| Marker | Anti-PLA2R antibodies (about 70% of primary cases) |
| Biopsy | Thickened GBM, subepithelial deposits, "spike and dome" on silver stain |
| Secondary causes | Hepatitis B, SLE (class V), solid tumours (lung, colon), drugs (gold, penicillamine, NSAIDs) |

```flow
Heavy proteinuria -> loss of antithrombin III, protein C/S
   + raised liver synthesis of fibrinogen and clotting factors
   -> HYPERCOAGULABLE state
   -> renal vein thrombosis (most with MEMBRANOUS), DVT, PE
   => sudden flank pain, haematuria, rising creatinine, raised LDH
   => anticoagulate; consider prophylaxis if albumin under 20 to 25 g/L
```

> Key point: membranous nephropathy (anti-PLA2R) is the nephrotic syndrome most associated with renal vein thrombosis; sudden flank pain and haematuria suggests it.', '{"0": "RCC can cause haematuria and flank pain, but it develops slowly and does not explain the abrupt onset in a hypercoagulable nephrotic patient.\n\n**Would be correct if** a smoker had painless haematuria, a palpable loin mass and a solid enhancing renal mass on CT.", "1": "Pyelonephritis gives fever, rigors and dysuria with pyuria; none are described.\n\n**Would be correct if** he had fever, loin tenderness, rigors and white cells with nitrites in the urine.", "2": "Nephrotic syndrome does not cause hypercalciuria; serum calcium appears low because albumin is low.\n\n**Would be correct if** he had colicky loin-to-groin pain and a stone on non-contrast CT, for example with primary hyperparathyroidism.", "4": "Crescentic change gives a nephritic picture with red cell casts and rapidly rising creatinine, not sudden flank pain.\n\n**Would be correct if** his creatinine doubled over weeks with red cell casts and crescents in over half the glomeruli on biopsy."}'),
  ('MED-0067', 'Medicine', 'Nephrology', 'Minimal change disease', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 4-year-old boy has puffy eyes on waking and swollen legs for one week. Urine dipstick shows protein 4+ with no blood. Serum albumin is 18 g/L, blood pressure and creatinine are normal, and complement levels are normal. What is the most appropriate initial management?', '["Renal biopsy before any treatment", "Cyclophosphamide", "Intravenous albumin and furosemide only", "Plasma exchange", "Oral prednisolone without a renal biopsy"]', 0, 4, '## Childhood nephrotic syndrome

```flow
Child 1 to 10 years + nephrotic syndrome
 + normal BP, normal creatinine, no macroscopic haematuria, normal C3
   -> presume MINIMAL CHANGE (about 80 to 90% in this age)
   -> PREDNISOLONE 60 mg/m2/day for 4 weeks, then alternate-day taper
      -> remission (about 90% steroid-sensitive)
      -> NO remission after 4 weeks = steroid-RESISTANT -> biopsy (FSGS?)
```

| Biopsy in a child is needed when | |
|---|---|
| Age under 1 or over 12 | |
| Hypertension, haematuria, raised creatinine, low complement | |
| Steroid resistance | |

Pathology: normal on light microscopy, podocyte foot process effacement on electron microscopy; selective proteinuria (albumin).

> Key point: a typical young child with nephrotic syndrome is treated with steroids first; the response itself is the diagnostic test.', '{"0": "In a typical child biopsy adds risk without changing management, as nearly all have steroid-sensitive minimal change disease.\n\n**Would be correct if** he were 14 years old, or had hypertension, haematuria, low C3 or failed 4 weeks of prednisolone.", "1": "Cyclophosphamide is a steroid-sparing drug for frequently relapsing or steroid-dependent disease, not first-line.\n\n**Would be correct if** he had relapsed several times a year despite steroids and needed a steroid-sparing agent.", "2": "Albumin and diuretics help symptoms in severe oedema but do not treat the disease.\n\n**Would be correct if** he had severe symptomatic oedema with hypovolaemia, given alongside prednisolone as a supportive measure.", "3": "Plasma exchange has no role in minimal change disease.\n\n**Would be correct if** he had anti-GBM disease or recurrent FSGS after kidney transplantation."}'),
  ('MED-0068', 'Medicine', 'Nephrology', 'Post-streptococcal glomerulonephritis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 9-year-old girl has cola-coloured urine and puffy eyes. She had a sore throat three weeks ago. Blood pressure is 140/92 mmHg. Urine shows red cell casts and mild proteinuria. ASO titre is raised, C3 is low and C4 is normal. What is the expected course?', '["Progression to end-stage kidney disease in most cases", "Immediate pulse methylprednisolone and cyclophosphamide", "Recurrent haematuria with every upper respiratory infection", "Supportive treatment with recovery in most children; C3 normalises within 6 to 8 weeks", "Long-term penicillin to prevent renal relapse"]', 3, 3, '## Post-streptococcal GN versus IgA nephropathy

| | Post-streptococcal GN | IgA nephropathy |
|---|---|---|
| Timing after infection | 1 to 3 weeks (throat), 3 to 6 weeks (skin) | 1 to 2 DAYS (synpharyngitic) |
| C3 | LOW (returns to normal in 6 to 8 weeks) | Normal |
| Age | Children | Young adults |
| Course | Recovery in over 95% of children | Recurrent episodes; 25% ESKD over 20 years |

```flow
Group A strep throat/skin infection
   -> immune complex deposition (subepithelial "humps")
   -> complement activation (ALTERNATIVE pathway: C3 low, C4 normal)
   -> NEPHRITIC: haematuria, red cell casts, oedema, hypertension, oliguria
   => supportive: salt + fluid restriction, loop diuretic, antihypertensive;
      antibiotic only if infection still present
```

If C3 stays low beyond 8 weeks, think of C3 glomerulopathy or lupus and biopsy.

> Key point: nephritis 1 to 3 weeks after strep with low C3 that recovers is post-streptococcal GN; children usually recover fully with supportive care.', '{"0": "Children rarely progress; over 95% recover. Adults, especially with comorbidities, do less well.\n\n**Would be correct if** this were a rapidly progressive crescentic GN with persistent oliguria and rising creatinine, which can lead to ESKD.", "1": "Immunosuppression has no benefit in typical PSGN.\n\n**Would be correct if** biopsy showed crescentic ANCA vasculitis or lupus nephritis class IV with rapidly declining function.", "2": "Haematuria with every infection, within days, is the pattern of IgA nephropathy, not PSGN.\n\n**Would be correct if** a 20-year-old had visible haematuria 1 to 2 days after each sore throat with normal complement.", "4": "PSGN rarely recurs because the nephritogenic strain gives lasting immunity; long-term penicillin prevents rheumatic fever, not nephritis.\n\n**Would be correct if** she had rheumatic fever with carditis, where benzathine penicillin prophylaxis prevents recurrences."}'),
  ('MED-0069', 'Medicine', 'Nephrology', 'IgA nephropathy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old man notices visible blood in his urine the day after developing a sore throat. This has happened twice before. Between episodes he has microscopic haematuria and protein 0.9 g/day. Blood pressure is 138/88 mmHg, creatinine and complement are normal. What is the most appropriate initial treatment?', '["High-dose prednisolone for 6 months", "Tonsillectomy", "No treatment; reassure that it is benign", "ACE inhibitor or ARB titrated to reduce proteinuria and blood pressure", "Cyclophosphamide and plasma exchange"]', 3, 3, '## IgA nephropathy

```flow
Mucosal infection -> galactose-deficient IgA1 + anti-glycan antibodies
   -> immune complexes in MESANGIUM
   -> visible haematuria 1 to 2 days after infection (synpharyngitic)
   Biopsy: mesangial IgA on immunofluorescence (MEST-C score)
   => SUPPORTIVE first for 3 to 6 months:
      ACEi/ARB to maximum dose, BP under 120 to 130 systolic,
      SGLT2 inhibitor, salt restriction, statin, stop smoking
   => persistent proteinuria over 0.75 to 1 g/day despite this
      -> consider steroids (TESTING trial: benefit but infections),
         targeted-release budesonide, sparsentan
```

| Bad prognostic signs | |
|---|---|
| Proteinuria over 1 g/day | |
| Hypertension, raised creatinine at diagnosis | |
| Fibrosis, crescents on biopsy | |

> Key point: IgA nephropathy is first treated with renin-angiotensin blockade to control proteinuria and blood pressure; immunosuppression is for high-risk disease despite that.', '{"0": "Steroids are not first-line; they cause significant infections and are reserved for persistent proteinuria despite optimal supportive care.\n\n**Would be correct if** proteinuria stayed over 1 g/day after 3 to 6 months of maximum RAS blockade with preserved eGFR.", "1": "Tonsillectomy is practised in Japan but lacks strong evidence elsewhere and is not first-line.\n\n**Would be correct if** the question were about recurrent severe tonsillitis meeting criteria (7 episodes in a year), or in some Japanese protocols for IgA.", "2": "Proteinuria near 1 g/day and borderline hypertension are risk factors; leaving it untreated risks progression.\n\n**Would be correct if** he had isolated microscopic haematuria with no proteinuria, normal BP and normal eGFR, when monitoring alone is appropriate.", "4": "This is for crescentic rapidly progressive disease such as anti-GBM, not stable IgA.\n\n**Would be correct if** biopsy showed crescentic anti-GBM disease with rapidly rising creatinine and lung haemorrhage."}'),
  ('MED-0070', 'Medicine', 'Nephrology', 'Anti-GBM disease', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old male smoker has haemoptysis for three days. Creatinine has risen from 90 to 450 micromol/L over two weeks. Urine shows red cell casts. Chest X-ray shows bilateral alveolar shadowing. Anti-GBM antibodies are strongly positive and ANCA is negative. Renal biopsy will most likely show:', '["Granular ''lumpy-bumpy'' IgG and C3 deposits", "Mesangial IgA deposits", "Crescents with linear IgG deposition along the glomerular basement membrane", "Pauci-immune crescentic glomerulonephritis with no immune deposits", "Podocyte foot process effacement only on electron microscopy"]', 2, 2, '## Immunofluorescence patterns in crescentic GN

| Type | IF pattern | Examples |
|---|---|---|
| I: anti-GBM | LINEAR IgG | Goodpasture (anti-type IV collagen alpha-3 NC1) |
| II: immune complex | GRANULAR | Lupus, post-infectious, IgA (mesangial) |
| III: pauci-immune | Little or none | ANCA vasculitis (GPA, MPA) |

```flow
Anti-GBM disease (alpha-3 chain of type IV collagen in GBM and alveolar BM)
   -> smoking/inhaled injury exposes alveolar antigen -> pulmonary haemorrhage
   -> RPGN with crescents
   => URGENT: plasma exchange (removes antibody)
      + prednisolone + cyclophosphamide
   (dialysis-dependent with 100% crescents: renal recovery unlikely)
```

> Key point: anti-GBM disease shows linear IgG along the basement membrane; treat urgently with plasma exchange, steroids and cyclophosphamide.', '{"0": "Granular deposits indicate immune complexes from the circulation or formed in situ.\n\n**Would be correct if** this were post-streptococcal GN or lupus nephritis.", "1": "Mesangial IgA is IgA nephropathy, usually without lung haemorrhage.\n\n**Would be correct if** a young adult had haematuria 1 to 2 days after a sore throat, or a child had Henoch-Schonlein purpura (IgA vasculitis).", "3": "Pauci-immune crescentic GN is the ANCA pattern; here ANCA is negative and anti-GBM positive.\n\n**Would be correct if** he had c-ANCA (PR3) positive granulomatosis with polyangiitis with sinus disease and lung nodules.", "4": "Isolated foot process effacement is minimal change disease, a nephrotic not nephritic disease.\n\n**Would be correct if** a 4-year-old had nephrotic syndrome with bland urine."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0071', 'Medicine', 'Nephrology', 'ANCA-associated vasculitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 48-year-old woman has had chronic sinusitis with bloody nasal crusting for three months, a cough and haemoptysis. CT chest shows cavitating nodules. Creatinine has risen to 320 micromol/L with red cell casts. Which antibody is most likely positive?', '["c-ANCA directed against proteinase 3 (PR3)", "p-ANCA directed against myeloperoxidase (MPO)", "Anti-double-stranded DNA", "Anti-GBM antibody", "Anti-centromere antibody"]', 0, 0, '## Small-vessel vasculitis

| | GPA (Wegener) | MPA | EGPA (Churg-Strauss) |
|---|---|---|---|
| ANCA | c-ANCA / PR3 (about 90%) | p-ANCA / MPO | p-ANCA / MPO (about 40%) |
| Upper airway | Sinusitis, crusting, saddle nose | No | Nasal polyps, allergic rhinitis |
| Lung | Cavitating NODULES | Haemorrhage | Asthma, infiltrates |
| Granulomas | Yes | No | Yes + EOSINOPHILIA |
| Kidney | Pauci-immune crescentic GN | Common | Less common |

```flow
Organ-threatening ANCA vasculitis
   -> induction: high-dose steroids + RITUXIMAB (or cyclophosphamide)
   -> plasma exchange only in selected severe cases
   -> maintenance: rituximab (or azathioprine) 18 to 24+ months
   -> PJP prophylaxis (co-trimoxazole)
```

> Key point: sinus disease plus cavitating lung nodules plus glomerulonephritis is granulomatosis with polyangiitis, which is PR3 (c-ANCA) positive.', '{"1": "MPO-ANCA fits microscopic polyangiitis, which lacks granulomas, sinus disease and cavitating nodules.\n\n**Would be correct if** an older man had RPGN and alveolar haemorrhage without any upper airway disease.", "2": "Lupus nephritis gives immune-complex GN with low complement, rash, arthritis and cytopenias; cavitating nodules are not typical.\n\n**Would be correct if** a young woman had a malar rash, arthritis, low C3/C4 and proteinuria with active sediment.", "3": "Anti-GBM disease causes lung haemorrhage and RPGN but not chronic sinus disease or cavitating nodules.\n\n**Would be correct if** a young smoker had haemoptysis with diffuse alveolar shadowing and linear IgG on biopsy.", "4": "Anti-centromere is the limited cutaneous systemic sclerosis marker (CREST).\n\n**Would be correct if** she had Raynaud''s, calcinosis, sclerodactyly and telangiectasia."}'),
  ('MED-0072', 'Medicine', 'Nephrology', 'Lupus nephritis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old woman with SLE has new oedema and hypertension. Urine protein is 3.2 g/day with red cell casts. Creatinine is 140 micromol/L, C3 and C4 are low and anti-dsDNA is high. Biopsy shows diffuse proliferative glomerulonephritis involving over 50% of glomeruli with subendothelial deposits. What is the most appropriate induction treatment?', '["Hydroxychloroquine alone", "Glucocorticoids plus mycophenolate mofetil", "ACE inhibitor alone and observe", "Oral prednisolone alone for 12 months", "Ciclosporin alone"]', 1, 1, '## Lupus nephritis classes (ISN/RPS)

| Class | Lesion | Treatment |
|---|---|---|
| I, II | Mesangial | Usually no immunosuppression for kidney |
| III (focal, under 50%) / IV (diffuse, 50% or more) | PROLIFERATIVE, subendothelial deposits ("wire loops") | Steroids + MMF or low-dose IV cyclophosphamide (+/- belimumab, voclosporin) |
| V | Membranous, subepithelial | RAS blockade; immunosuppress if nephrotic |
| VI | Over 90% sclerosed | Prepare for dialysis/transplant |

```flow
Class IV lupus nephritis
   -> induction 6 months: steroids (pulse then taper)
      + MYCOPHENOLATE (preferred in women wanting fertility: no ovarian
        failure) or Euro-Lupus IV cyclophosphamide
   -> maintenance: MMF (or azathioprine if planning pregnancy)
   + hydroxychloroquine for ALL, ACEi/ARB, BP control
```

MMF is teratogenic: switch to azathioprine at least 6 weeks before conception.

> Key point: proliferative (class III/IV) lupus nephritis needs induction with steroids plus mycophenolate or cyclophosphamide, with hydroxychloroquine for everyone.', '{"0": "Hydroxychloroquine is given to all lupus patients and lowers flares, but it is not strong enough to induce remission in class IV nephritis.\n\n**Would be correct if** she had mild SLE with skin and joint disease only and a normal urinalysis.", "2": "ACE inhibition reduces proteinuria but cannot control active proliferative inflammation; untreated class IV progresses to ESKD.\n\n**Would be correct if** biopsy showed class II mesangial disease with low-level proteinuria.", "3": "Steroids alone are inferior to combination therapy for proliferative lupus nephritis and cause cumulative toxicity.\n\n**Would be correct if** this were minimal change disease in a child, where steroids alone are standard.", "4": "Calcineurin inhibitors may be added (e.g. voclosporin with MMF) but are not used alone as standard induction for class IV.\n\n**Would be correct if** she had class V membranous lupus nephritis with nephrotic proteinuria, where a calcineurin inhibitor is an accepted option."}'),
  ('MED-0073', 'Medicine', 'Nephrology', 'Diabetic kidney disease', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man with type 2 diabetes has an eGFR of 48 mL/min/1.73 m2 and a urine albumin-to-creatinine ratio of 85 mg/mmol. He takes metformin and ramipril at the maximum dose. Blood pressure is 128/78 mmHg and HbA1c 7.4%. Which drug addition most reduces his risk of kidney failure and cardiovascular death?', '["Adding losartan to ramipril", "Gliclazide", "An SGLT2 inhibitor such as dapagliflozin", "Aliskiren", "Pioglitazone"]', 2, 2, '## Kidney protection in diabetic kidney disease

```flow
Type 2 diabetes + CKD (albuminuria or eGFR under 60)
   -> 1. ACEi OR ARB at maximum tolerated dose (not both)
   -> 2. SGLT2 inhibitor if eGFR 20 or above (DAPA-CKD, CREDENCE, EMPA-KIDNEY)
         - lowers intraglomerular pressure (tubuloglomerular feedback
           -> afferent constriction)
         - slows eGFR decline, cuts ESKD, heart failure and death
   -> 3. finerenone (non-steroidal MRA) if albuminuria persists
   -> 4. GLP-1 agonist for glucose/weight/CV risk (FLOW trial)
   + statin, BP target, stop smoking
```

| Expected after starting SGLT2i | |
|---|---|
| Small early eGFR dip (up to 3 to 5) | Haemodynamic, not harmful |
| Glycosuria, genital mycotic infection | Advise hygiene |
| Euglycaemic DKA | Stop before surgery/acute illness |

> Key point: on top of maximum ACE inhibitor, an SGLT2 inhibitor is the next step in diabetic kidney disease because it lowers kidney failure, heart failure and death.', '{"0": "Dual RAS blockade (ACEi + ARB) increased hyperkalaemia and AKI without benefit (ONTARGET, VA NEPHRON-D).\n\n**Would be correct if** he could not tolerate ramipril because of cough, when an ARB REPLACES the ACE inhibitor.", "1": "Sulphonylureas lower glucose but have no kidney or cardiovascular protection and cause hypoglycaemia, which is more likely in CKD.\n\n**Would be correct if** he had symptomatic hyperglycaemia needing rapid, cheap glucose lowering where SGLT2 inhibitors and GLP-1 agonists were unavailable or unaffordable.", "3": "Aliskiren combined with an ACEi/ARB in diabetes increased stroke, hyperkalaemia and AKI (ALTITUDE).\n\n**Would be correct if** a non-diabetic patient with hypertension could take neither ACEi nor ARB and needed a renin inhibitor as monotherapy.", "4": "Pioglitazone causes fluid retention and heart failure, and does not protect the kidney.\n\n**Would be correct if** a patient without heart failure had biopsy-proven NASH (MASH) with type 2 diabetes, where pioglitazone improves liver histology."}'),
  ('MED-0074', 'Medicine', 'Nephrology', 'CKD mineral and bone disorder', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 52-year-old woman on maintenance haemodialysis has itching and bone pain. Phosphate is 2.6 mmol/L, corrected calcium 2.18 mmol/L and PTH is 9 times the upper limit of normal. What is the most appropriate first step?', '["Urgent parathyroidectomy", "Calcium carbonate between meals as a calcium supplement", "Stop all vitamin D and calcium", "Dietary phosphate restriction and a phosphate binder taken with meals", "Bisphosphonate infusion"]', 3, 3, '## Secondary hyperparathyroidism in CKD

```flow
Falling GFR
   -> phosphate RETAINED -> FGF-23 rises
   -> less 1-alpha-hydroxylase -> LOW calcitriol
   -> low gut calcium absorption -> low/normal calcium
   => PTH rises (SECONDARY hyperparathyroidism)
      -> renal osteodystrophy (osteitis fibrosa), pruritus,
         vascular calcification
   => long-standing autonomous gland -> TERTIARY (high calcium + high PTH)
```

| Step | Treatment |
|---|---|
| 1 | Low-phosphate diet + BINDER with meals (sevelamer, lanthanum, calcium acetate/carbonate) |
| 2 | Active vitamin D (alfacalcidol, calcitriol) |
| 3 | Calcimimetic (cinacalcet) |
| 4 | Parathyroidectomy if refractory or tertiary |

Binders work only with food: they bind dietary phosphate in the gut.

> Key point: in CKD-MBD, lower phosphate first with diet and binders taken with meals, then use active vitamin D and calcimimetics for PTH.', '{"0": "Surgery is for refractory disease or tertiary hyperparathyroidism, after medical therapy has failed.\n\n**Would be correct if** she had persistent hypercalcaemia with very high PTH despite cinacalcet, or after transplantation (tertiary).", "1": "Calcium given between meals does not bind phosphate, and extra calcium load worsens vascular calcification.\n\n**Would be correct if** the aim were to treat symptomatic hypocalcaemia after parathyroidectomy (hungry bone syndrome).", "2": "Her calcium is low-normal and PTH high; active vitamin D is part of the treatment, not something to stop.\n\n**Would be correct if** she had hypercalcaemia with suppressed PTH from vitamin D excess (adynamic bone disease).", "4": "Bisphosphonates are generally avoided in advanced CKD and do not treat high phosphate or high PTH.\n\n**Would be correct if** a patient with normal kidney function had osteoporosis or hypercalcaemia of malignancy."}'),
  ('MED-0075', 'Medicine', 'Nephrology', 'Anaemia of CKD', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old man with stage 4 CKD has a haemoglobin of 8.9 g/dL, normocytic. Ferritin is 60 microgram/L and transferrin saturation 14%. B12 and folate are normal. What is the next step?', '["Start erythropoietin immediately and target haemoglobin 14 g/dL", "Regular blood transfusions", "Bone marrow biopsy", "Oral folic acid", "Iron replacement (intravenous preferred) before considering an erythropoiesis-stimulating agent"]', 0, 4, '## Anaemia of CKD

```flow
CKD -> less EPO from peritubular fibroblasts
     + hepcidin rises (inflammation, low clearance) -> iron blocked
     + blood loss (dialysis, GI), shortened red cell survival
   -> NORMOCYTIC anaemia
   => exclude other causes, CHECK IRON FIRST
      ferritin under 100 (under 200 on HD) or TSAT under 20%
      -> iron (IV in dialysis/advanced CKD)
   => still Hb under 10 -> ESA (epoetin, darbepoetin) or HIF-PH inhibitor
      TARGET Hb 10 to 12 g/dL (NOT normal: higher targets
      raised stroke and thrombosis: TREAT, CHOIR)
```

An ESA does not work properly without adequate iron stores.

> Key point: in CKD anaemia, correct iron deficiency first; then use an ESA targeting haemoglobin 10 to 12, never normal.', '{"0": "Without iron the ESA response is poor, and targeting normal haemoglobin raised strokes and cardiovascular events.\n\n**Would be correct if** his iron stores were replete (ferritin over 200, TSAT over 20%) with Hb still under 10; then start an ESA targeting 10 to 12.", "1": "Transfusions sensitise against HLA antigens, harming future transplant chances, and are for acute or symptomatic severe anaemia.\n\n**Would be correct if** he had acute bleeding or symptomatic Hb under 7 g/dL needing quick correction.", "2": "The normocytic anaemia is explained by CKD plus iron deficiency; there are no features of marrow failure.\n\n**Would be correct if** he also had unexplained leucopenia and thrombocytopenia or blasts on the film.", "3": "Folate is normal and the anaemia is not macrocytic.\n\n**Would be correct if** he had a macrocytic anaemia with low red cell folate, as can happen on dialysis without supplements."}'),
  ('MED-0076', 'Medicine', 'Nephrology', 'Renal tubular acidosis type 4', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old man with long-standing type 2 diabetes and eGFR 45 has potassium 6.0 mmol/L, bicarbonate 17 mmol/L, chloride 112 mmol/L and sodium 138 mmol/L. Urine pH is 5.2. Plasma renin and aldosterone are both low. What is the diagnosis?', '["Type 4 (hyporeninaemic hypoaldosteronism) renal tubular acidosis", "Type 1 (distal) renal tubular acidosis", "Type 2 (proximal) renal tubular acidosis", "Diabetic ketoacidosis", "Lactic acidosis from metformin"]', 0, 0, '## Normal anion gap acidosis: which RTA?

Anion gap = 138 - (112 + 17) = 9: NORMAL (hyperchloraemic).

| | Type 1 (distal) | Type 2 (proximal) | Type 4 |
|---|---|---|---|
| Defect | Cannot secrete H+ | Cannot reabsorb HCO3- | Low aldosterone (or resistance) |
| Potassium | LOW | LOW | HIGH |
| Urine pH | Over 5.5 always | Under 5.5 once HCO3 falls | Under 5.5 |
| Stones | Calcium phosphate stones, nephrocalcinosis | No | No |
| Causes | Sjogren, SLE, amphotericin | Fanconi, myeloma, tenofovir, acetazolamide | DIABETES, ACEi/ARB, NSAIDs, heparin, trimethoprim |

```flow
Diabetic nephropathy -> damaged juxtaglomerular apparatus -> LOW RENIN
   -> LOW ALDOSTERONE -> less K+ and H+ secretion in collecting duct
   -> hyperkalaemia -> less ammoniagenesis -> mild acidosis
   => stop K-raising drugs, low-K diet, loop/thiazide diuretic,
      fludrocortisone if no hypertension/oedema, K binder
```

> Key point: hyperkalaemic normal-gap acidosis in a diabetic with low renin and aldosterone is type 4 RTA.', '{"1": "Distal RTA causes HYPOkalaemia and the urine cannot be acidified below 5.5.\n\n**Would be correct if** a woman with Sjogren syndrome had hypokalaemia, urine pH 6.5 and nephrocalcinosis.", "2": "Proximal RTA causes HYPOkalaemia from bicarbonaturia and often glycosuria, phosphaturia and aminoaciduria (Fanconi).\n\n**Would be correct if** a patient with myeloma or on tenofovir had low potassium, glycosuria with normal blood glucose and low phosphate.", "3": "DKA gives a HIGH anion gap acidosis with ketones; his anion gap is normal.\n\n**Would be correct if** he had hyperglycaemia, positive ketones and an anion gap over 16.", "4": "Lactic acidosis is high anion gap and does not cause hyperkalaemia with low renin.\n\n**Would be correct if** he were septic or in AKI on metformin with a raised lactate and a high anion gap."}'),
  ('MED-0077', 'Medicine', 'Nephrology', 'Hyponatraemia and SIADH', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old woman with small-cell lung cancer has sodium 118 mmol/L. She is clinically euvolaemic, mildly confused but not seizing. Serum osmolality is 250 mOsm/kg, urine osmolality 520 mOsm/kg and urine sodium 55 mmol/L. Thyroid and cortisol tests are normal. Sodium was 132 a month ago. Which is most appropriate?', '["Rapid correction with 3% saline to normal sodium within 12 hours", "Fluid restriction, aiming to raise sodium by no more than 8 to 10 mmol/L in 24 hours", "Intravenous 0.9% saline 2 litres over 8 hours", "Furosemide alone without salt", "Desmopressin"]', 1, 1, '## Euvolaemic hyponatraemia: SIADH

```flow
Low serum osmolality + INAPPROPRIATELY concentrated urine (over 100)
 + urine Na over 30 + euvolaemic + normal TSH and cortisol + no diuretics
   = SIADH (lung cancer, CNS disease, pneumonia, SSRIs, carbamazepine)
   -> SEVERE symptoms (seizures, coma): 150 mL 3% saline bolus,
      repeat to raise Na 4 to 6 mmol/L, then stop
   -> MILD/MODERATE (as here): FLUID RESTRICTION (under 800 mL/day)
      -> then salt tablets + urea, or tolvaptan (caution)
   LIMIT: under 8 to 10 mmol/L in 24 h (under 8 if high ODS risk)
```

| Why limit the rate? | |
|---|---|
| Chronic hyponatraemia (over 48 h) | Brain cells have lost osmolytes to adapt |
| Rapid rise | Water leaves cells -> OSMOTIC DEMYELINATION (pons): dysarthria, quadriparesis, locked-in |
| High-risk groups | Alcohol, malnutrition, hypokalaemia, liver disease, Na under 105 |

> Key point: chronic SIADH without severe symptoms is treated with fluid restriction and slow correction, no more than 8 to 10 mmol/L a day, to avoid osmotic demyelination.', '{"0": "Hypertonic saline is reserved for severe symptoms, and correcting chronic hyponatraemia to normal in 12 hours risks osmotic demyelination.\n\n**Would be correct if** she were seizing or comatose, when 150 mL boluses of 3% saline raise sodium by 4 to 6 mmol/L and then stop.", "2": "In SIADH, isotonic saline is excreted as concentrated urine while the water is retained, so sodium can fall further.\n\n**Would be correct if** she were hypovolaemic from vomiting with low urine sodium (under 30), when normal saline restores volume and switches off ADH.", "3": "Loop diuretics can help in SIADH only when combined with salt intake; alone they may cause volume depletion.\n\n**Would be correct if** she had hypervolaemic hyponatraemia from heart failure with oedema, alongside fluid restriction.", "4": "Desmopressin is an ADH analogue; it would worsen water retention.\n\n**Would be correct if** she had central diabetes insipidus with HYPERnatraemia and dilute urine, or as a ''clamp'' to slow overcorrection."}'),
  ('MED-0078', 'Medicine', 'Nephrology', 'Autosomal dominant polycystic kidney disease', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old man has hypertension and intermittent flank pain. Ultrasound shows bilaterally enlarged kidneys with many cysts and some liver cysts. His father started dialysis at 52 and his uncle died of a subarachnoid haemorrhage. eGFR is 70 and total kidney volume is rising quickly. Which statement is correct?', '["The disease is caused by mutations in the PKHD1 gene", "All patients need routine screening for intracranial aneurysm", "Tolvaptan can slow kidney growth and eGFR decline in rapidly progressive disease", "Liver cysts usually cause liver failure", "Kidney disease is usually present at birth with oligohydramnios"]', 2, 2, '## ADPKD

| Feature | Detail |
|---|---|
| Genes | PKD1 (chromosome 16, 85%, worse) / PKD2 (chromosome 4, milder) |
| Kidney | Bilateral cysts, hypertension early, flank pain, haematuria, stones, infection; ESKD by 50s to 60s (PKD1) |
| Extrarenal | Liver cysts (common, rarely failure), BERRY ANEURYSMS (about 10%), mitral valve prolapse, diverticulosis, hernias |

```flow
Cyst growth driven by cAMP (vasopressin V2 receptor)
   -> TOLVAPTAN (V2 antagonist) slows growth and eGFR decline
      in rapidly progressive disease (TEMPO, REPRISE)
      side-effects: thirst, polyuria, LIVER injury (monthly LFTs)
   + tight BP control with ACEi/ARB, plenty of water, low salt
   Aneurysm screening (MRA): family history of SAH/aneurysm,
      high-risk job, or before major surgery
```

> Key point: ADPKD (PKD1/PKD2) causes enlarged cystic kidneys and berry aneurysms; tolvaptan slows rapidly progressive disease.', '{"0": "PKHD1 (fibrocystin) causes AUTOSOMAL RECESSIVE polycystic kidney disease.\n\n**Would be correct if** the question described a newborn with huge echogenic kidneys, oligohydramnios, Potter sequence and congenital hepatic fibrosis.", "1": "Screening is selective, not universal; it is offered to those at higher risk.\n\n**Would be correct if** applied to THIS man, because his uncle had a subarachnoid haemorrhage: a family history of aneurysm or SAH is an indication for MRA screening.", "3": "Liver cysts are very common but rarely cause liver failure; they cause mass effect symptoms when huge.\n\n**Would be correct if** the question were about congenital hepatic fibrosis in ARPKD, which causes portal hypertension.", "4": "ADPKD usually presents in adulthood; perinatal presentation suggests ARPKD.\n\n**Would be correct if** the condition were autosomal recessive PKD, which presents with oligohydramnios and enlarged kidneys in utero."}'),
  ('MED-0079', 'Medicine', 'Nephrology', 'Renal artery stenosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 72-year-old smoker with peripheral arterial disease has resistant hypertension. He has had two episodes of sudden ''flash'' pulmonary oedema with a normal ejection fraction. Creatinine rose from 110 to 180 micromol/L within a week of starting ramipril. An abdominal bruit is heard. What is the most likely diagnosis?', '["Bilateral atherosclerotic renal artery stenosis", "Fibromuscular dysplasia", "Primary hyperaldosteronism", "Phaeochromocytoma", "Diabetic nephropathy"]', 0, 0, '## Renovascular hypertension

| | Atherosclerotic | Fibromuscular dysplasia |
|---|---|---|
| Who | Older, smokers, vascular disease | Young women |
| Site | Ostium/proximal | Mid-distal, "string of beads" |
| Treatment | Medical first (statin, antiplatelet, BP control) | ANGIOPLASTY (good results) |

```flow
Stenosis -> low glomerular perfusion
   -> RENIN-ANGIOTENSIN activation -> hypertension, sodium retention
   -> GFR depends on angiotensin II constricting the EFFERENT arteriole
   => ACE inhibitor removes efferent tone -> GFR falls
      (creatinine rise over 30% suggests bilateral RAS / single kidney)
   Clues: resistant HTN, FLASH pulmonary oedema, asymmetric kidneys,
          bruit, AKI on ACEi
   Imaging: Doppler ultrasound, CT or MR angiography
   Revascularise (stent) only if flash oedema, rapidly declining
   function or refractory HTN (ASTRAL, CORAL: no routine benefit)
```

> Key point: an old arteriopath with resistant hypertension, flash pulmonary oedema and a creatinine rise on an ACE inhibitor has bilateral renal artery stenosis.', '{"1": "FMD affects young women and causes hypertension without widespread atherosclerosis.\n\n**Would be correct if** a 28-year-old woman had severe hypertension, an epigastric bruit and a ''string of beads'' renal artery on angiography.", "2": "Hyperaldosteronism causes resistant hypertension with HYPOkalaemia, but ACE inhibitors do not cause a sharp creatinine rise or flash oedema.\n\n**Would be correct if** he had hypokalaemia, a high aldosterone-to-renin ratio and an adrenal adenoma.", "3": "Phaeochromocytoma causes paroxysmal headaches, sweating and palpitations with labile hypertension.\n\n**Would be correct if** he had episodic headache, sweating and tachycardia with raised plasma metanephrines.", "4": "There is no mention of diabetes; and ACEi in diabetic nephropathy causes only a small acceptable creatinine rise.\n\n**Would be correct if** he had long-standing diabetes with albuminuria and retinopathy."}'),
  ('MED-0080', 'Medicine', 'Nephrology', 'Acute interstitial nephritis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman was started on omeprazole three weeks ago. She now has fever, a maculopapular rash and joint pains. Creatinine has risen from 70 to 260 micromol/L. Urine shows white cells and white cell casts with a sterile culture. Blood eosinophils are raised. What is the most important first step?', '["Stop the omeprazole", "Start an antibiotic for pyelonephritis", "Start haemodialysis", "Start cyclophosphamide", "Increase the omeprazole dose to treat the underlying gastritis"]', 0, 0, '## Acute interstitial nephritis

| Causes | Examples |
|---|---|
| Drugs (about 70%) | PPIs, penicillins, cephalosporins, NSAIDs, rifampicin, allopurinol, diuretics |
| Infection | Streptococcus, Legionella, leptospira, CMV |
| Systemic | Sarcoidosis, Sjogren, TINU syndrome (with uveitis) |

```flow
Drug (days to weeks; PPIs and NSAIDs can take months)
   -> T-cell mediated hypersensitivity in the INTERSTITIUM
   -> AKI + classic triad: FEVER, RASH, EOSINOPHILIA (all three in under 10%)
   -> sterile pyuria, WHITE CELL CASTS, eosinophiluria (unreliable)
   => STOP THE DRUG (most important)
   => biopsy if diagnosis unclear: interstitial oedema + lymphocytes/eosinophils
   => prednisolone if no improvement within days, best given early
```

NSAID-induced AIN often has no fever or rash and may come with nephrotic-range proteinuria (minimal change).

> Key point: drug-induced interstitial nephritis is treated first by stopping the culprit drug; steroids are considered if function does not recover.', '{"1": "The urine culture is sterile, and fever, rash and eosinophilia point to hypersensitivity, not infection.\n\n**Would be correct if** she had loin pain, rigors and a positive urine culture with E. coli.", "2": "She has no AEIOU indication; most AIN improves after stopping the drug.\n\n**Would be correct if** she developed refractory hyperkalaemia, severe acidosis or diuretic-resistant fluid overload.", "3": "Cyclophosphamide is for vasculitis or lupus nephritis, not drug-induced AIN.\n\n**Would be correct if** she had ANCA vasculitis with crescentic GN.", "4": "Continuing or increasing the culprit drug worsens the hypersensitivity.\n\n**Would be correct if** this were simply uncomplicated peptic ulcer disease not healing on standard-dose PPI, with no reaction to the drug."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0061' AND 'MED-0080';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 80) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 80);
