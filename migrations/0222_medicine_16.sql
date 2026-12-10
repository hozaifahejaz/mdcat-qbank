-- PGET Paper II and FCPS Part 1: Medicine, Nephrology, 20 questions (MED-0301 to MED-0320).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0301', 'Medicine', 'Nephrology', 'Hypernatraemia correction', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'An 84-year-old woman from a care home is brought in drowsy after a week of poor oral intake during a heatwave. Sodium is 162 mmol/L, urea raised, BP 104/60 mmHg with dry mucosa. Hypernatraemia developed over several days. How should it be corrected?', '["Lower sodium to 140 mmol/L within 6 hours using IV water", "IV 3% saline", "Furosemide to remove sodium", "Restore volume, then give hypotonic fluid aiming to lower sodium by no more than 10 to 12 mmol/L in 24 hours", "Oral desmopressin and fluid restriction"]', 3, 3, '## Hypernatraemia

```flow
Usually WATER deficit (poor access to water, elderly, diabetes insipidus,
 osmotic diuresis, GI losses)
 -> hypovolaemic: 0.9% saline first to restore circulation
 -> then free water: 5% dextrose IV, or water via mouth/NG
 -> CHRONIC (over 48 h): lower Na no faster than 10 to 12 mmol/L per 24 h
    (too fast -> CEREBRAL OEDEMA, seizures)
 -> check Na every 4 to 6 h
```

> Key point: chronic hypernatraemia is corrected slowly, about 10 mmol/L a day, to avoid cerebral oedema.', '{"0": "Rapid correction of chronic hypernatraemia causes cerebral oedema as brain cells swell.\n\n**Would be correct if** the hypernatraemia had developed over a few hours (e.g. salt poisoning), where faster correction is safe.", "1": "Hypertonic saline raises sodium further.\n\n**Would be correct if** she had severe symptomatic HYPOnatraemia with seizures.", "2": "She is dehydrated; a diuretic worsens volume depletion.\n\n**Would be correct if** she had hypernatraemia from sodium overload with fluid overload (e.g. hypertonic bicarbonate infusion).", "4": "Fluid restriction worsens water deficit; desmopressin is only for cranial DI.\n\n**Would be correct if** she had cranial diabetes insipidus after pituitary surgery with dilute polyuria (and free access to water)."}'),
  ('MED-0302', 'Medicine', 'Nephrology', 'Refractory hypokalaemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man on long-term omeprazole and bendroflumethiazide has weakness. Potassium is 2.8 mmol/L and stays low despite 3 days of IV and oral potassium replacement. ECG shows U waves. What should be checked and corrected next?', '["Serum magnesium", "Serum phosphate", "Serum calcium", "Thyroid peroxidase antibodies", "Serum amylase"]', 0, 0, '## Hypokalaemia that will not correct

```flow
Low Mg -> loss of Mg inhibition of ROMK channels in the kidney
 -> ongoing renal K loss -> potassium replacement fails
 -> CORRECT MAGNESIUM FIRST, then K rises
Causes of low Mg: PPIs (long-term), thiazide/loop diuretics,
 alcohol, diarrhoea, refeeding
```

| ECG in hypokalaemia |
|---|
| Flat or inverted T waves, prominent U waves, ST depression, long QT (QU) |

> Key point: hypokalaemia resistant to replacement often reflects low magnesium; correct magnesium first.', '{"1": "Low phosphate causes weakness but does not block potassium correction.\n\n**Would be correct if** he had refeeding syndrome with respiratory muscle weakness after starting feeds.", "2": "Calcium is not the reason potassium fails to correct; low magnesium also causes low calcium (PTH resistance).\n\n**Would be correct if** he had tetany and a prolonged QT from hypocalcaemia.", "3": "TPO antibodies help diagnose autoimmune thyroid disease, not refractory hypokalaemia.\n\n**Would be correct if** he had hypothyroid symptoms with a raised TSH.", "4": "Amylase is not related to potassium handling.\n\n**Would be correct if** he had epigastric pain radiating to the back."}'),
  ('MED-0303', 'Medicine', 'Nephrology', 'Gitelman syndrome', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old woman has cramps and fatigue. BP is normal. Potassium 2.9 mmol/L, bicarbonate 32 mmol/L, magnesium low, and 24-hour urinary calcium low. She takes no diuretics or laxatives and urine diuretic screen is negative. What is the most likely diagnosis?', '["Gitelman syndrome", "Bartter syndrome", "Conn syndrome", "Liddle syndrome", "Distal renal tubular acidosis"]', 0, 0, '## Hypokalaemic alkalosis: is BP high?

```flow
Low K + metabolic ALKALOSIS
 -> BP HIGH -> Conn (high aldo, low renin), Liddle (low aldo, low renin),
               Cushing, renal artery stenosis
 -> BP NORMAL -> urine Cl and calcium:
      vomiting (urine Cl low)
      diuretic misuse (screen)
      GITELMAN: thiazide-like (NCC), LOW urine Ca, LOW Mg, adults
      BARTTER: loop-like (NKCC2), HIGH urine Ca, children, nephrocalcinosis
```

> Key point: Gitelman = normotensive hypokalaemic alkalosis with low magnesium and low urinary calcium, like a thiazide.', '{"1": "Bartter behaves like a loop diuretic, so urinary calcium is high, usually presenting in childhood.\n\n**Would be correct if** a child had polyuria, growth failure and high urinary calcium with nephrocalcinosis.", "2": "Conn syndrome causes HYPERtension.\n\n**Would be correct if** she had resistant hypertension with high aldosterone and suppressed renin.", "3": "Liddle syndrome causes early-onset hypertension.\n\n**Would be correct if** she were hypertensive with low renin AND low aldosterone, responding to amiloride.", "4": "Distal RTA causes metabolic ACIDOSIS, not alkalosis.\n\n**Would be correct if** she had hypokalaemia with a normal anion gap acidosis and urine pH above 5.5."}'),
  ('MED-0304', 'Medicine', 'Nephrology', 'Distal renal tubular acidosis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman with Sjogren syndrome has recurrent kidney stones and muscle weakness. Bloods: sodium 140, chloride 115, bicarbonate 14 mmol/L (normal anion gap), potassium 2.9 mmol/L. Urine pH is 6.5 despite the acidosis. What is the most likely diagnosis?', '["Type 2 (proximal) renal tubular acidosis", "Type 4 renal tubular acidosis", "Diabetic ketoacidosis", "Type 1 (distal) renal tubular acidosis", "Chronic diarrhoea"]', 3, 3, '## Renal tubular acidosis

| | Type 1 (distal) | Type 2 (proximal) | Type 4 |
|---|---|---|---|
| Defect | H+ secretion | HCO3 reabsorption | Low aldosterone effect |
| Potassium | LOW | LOW | HIGH |
| Urine pH | Over 5.5 always | Under 5.5 once HCO3 low | Under 5.5 |
| Stones | YES (Ca phosphate, nephrocalcinosis) | No (rickets/osteomalacia) | No |
| Causes | Sjogren, SLE, amphotericin, lithium | Fanconi, myeloma, tenofovir, acetazolamide | Diabetes, ACEi, spironolactone |

Anion gap = Na - (Cl + HCO3) = 140 - 129 = 11 (normal).

> Key point: normal anion gap acidosis with low K, urine pH over 5.5 and stones = distal RTA (think Sjogren).', '{"0": "Proximal RTA does not cause stones, and urine pH can fall below 5.5 once bicarbonate is low.\n\n**Would be correct if** she had Fanconi syndrome with glycosuria, phosphaturia and aminoaciduria.", "1": "Type 4 RTA causes HIGH potassium.\n\n**Would be correct if** a diabetic on an ACE inhibitor had hyperkalaemia with a mild normal-gap acidosis.", "2": "DKA gives a HIGH anion gap acidosis with ketones.\n\n**Would be correct if** she had hyperglycaemia, ketonuria and an anion gap over 20.", "4": "Diarrhoea causes normal-gap acidosis but the kidneys respond correctly with acidic urine (negative urine anion gap).\n\n**Would be correct if** she had profuse diarrhoea with urine pH under 5.5 and no stones."}'),
  ('MED-0305', 'Medicine', 'Nephrology', 'Ureteric colic', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 36-year-old man has sudden severe right loin-to-groin pain and haematuria. Non-contrast CT KUB shows a 4 mm stone in the right distal ureter with mild hydronephrosis. He is afebrile, creatinine normal, and pain is controlled. What is the best management?', '["Emergency nephrostomy", "Extracorporeal shockwave lithotripsy today", "Open ureterolithotomy", "IV antibiotics for 7 days", "Analgesia (NSAID) and watchful waiting for spontaneous passage, with medical expulsive therapy considered"]', 0, 4, '## Ureteric stones

```flow
Renal colic -> CT KUB (non-contrast) within 24 h
 -> analgesia: NSAID first-line (diclofenac IM/PR), paracetamol if NSAID contraindicated
 -> stone under 5 mm, no infection, pain controlled -> pass spontaneously
    (alpha-blocker such as tamsulosin may help distal stones 5 to 10 mm)
 -> stone over 10 mm or not passing -> ureteroscopy or ESWL
 -> OBSTRUCTED + INFECTED (fever) or solitary kidney / AKI
    -> EMERGENCY DECOMPRESSION (nephrostomy or stent) + antibiotics
```

> Key point: a small ureteric stone with no infection or AKI is managed with analgesia and watchful waiting.', '{"0": "Decompression is an emergency only for an infected obstructed kidney, AKI or a solitary kidney.\n\n**Would be correct if** he had fever and rigors with an obstructing stone (pyonephrosis).", "1": "Most 4 mm stones pass on their own; lithotripsy is for larger or persistent stones.\n\n**Would be correct if** he had a 12 mm upper ureteric stone that had not passed.", "2": "Open surgery is rarely needed now.\n\n**Would be correct if** he had a large complex staghorn stone where endoscopic methods had failed.", "3": "There is no sign of infection; antibiotics are not needed.\n\n**Would be correct if** he had fever, positive urine culture and raised inflammatory markers."}'),
  ('MED-0306', 'Medicine', 'Nephrology', 'Focal segmental glomerulosclerosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old man with untreated HIV has heavy proteinuria (10 g/day), oedema and a rapidly rising creatinine. Kidneys are large and echogenic on ultrasound. Biopsy shows collapse of glomerular capillaries with hyperplastic podocytes. What is the diagnosis?', '["Minimal change disease", "Collapsing focal segmental glomerulosclerosis (HIV-associated nephropathy)", "Membranous nephropathy", "IgA nephropathy", "Post-infectious glomerulonephritis"]', 1, 1, '## FSGS

| Type | Causes |
|---|---|
| Primary | Circulating permeability factor; often steroid-resistant |
| Secondary | HIV (COLLAPSING), heroin, obesity, sickle cell, reflux nephropathy, reduced nephron mass |
| Genetic | APOL1 risk variants (African ancestry) |

```flow
HIVAN: Black patients, untreated HIV
 -> nephrotic proteinuria, rapid decline, LARGE echogenic kidneys
 -> biopsy: COLLAPSING FSGS + microcystic tubules
 -> treat: antiretroviral therapy + ACEi/ARB
```

> Key point: HIV with heavy proteinuria and large kidneys = collapsing FSGS (HIVAN); start ART.', '{"0": "Minimal change looks normal on light microscopy and occurs mainly in children.\n\n**Would be correct if** a child had nephrotic syndrome with normal light microscopy and podocyte foot process effacement on electron microscopy.", "2": "Membranous shows thickened basement membranes with subepithelial deposits (PLA2R).\n\n**Would be correct if** biopsy showed spikes on silver stain and he had anti-PLA2R antibodies or hepatitis B.", "3": "IgA nephropathy presents with haematuria after infection, with mesangial IgA deposits.\n\n**Would be correct if** he had visible haematuria 1 to 2 days after a sore throat.", "4": "Post-infectious GN is nephritic, occurring 2 to 3 weeks after infection with low C3.\n\n**Would be correct if** a child had cola urine and hypertension 2 weeks after streptococcal pharyngitis."}'),
  ('MED-0307', 'Medicine', 'Nephrology', 'Renal vein thrombosis in nephrotic syndrome', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old man with membranous nephropathy (albumin 18 g/L) has sudden left flank pain, visible haematuria and a rise in creatinine. Doppler ultrasound shows thrombus in the left renal vein. What is the mechanism behind his clotting tendency?', '["Heparin-induced thrombocytopenia", "Urinary loss of antithrombin III with increased hepatic clotting factors", "Vitamin K deficiency", "Erythropoietin excess causing polycythaemia", "Antiphospholipid antibodies"]', 1, 1, '## Complications of nephrotic syndrome

```flow
Heavy proteinuria (over 3.5 g/day) + low albumin + oedema + high lipids
 -> loss of ANTITHROMBIN III, protein C/S in urine
 -> liver makes more fibrinogen and clotting factors
 -> HYPERCOAGULABLE: renal vein thrombosis (esp. MEMBRANOUS), DVT, PE
 -> loss of IgG -> infection (pneumococcal peritonitis)
 -> loss of thyroid-binding globulin, vitamin D-binding protein
```

Prophylactic anticoagulation is considered in membranous nephropathy with albumin under 20 to 25 g/L.

> Key point: nephrotic syndrome is prothrombotic through urinary loss of antithrombin III; renal vein thrombosis is classic with membranous nephropathy.', '{"0": "He has not been given heparin, and HIT needs a falling platelet count.\n\n**Would be correct if** his platelets had halved 5 to 10 days after starting heparin, with new thrombosis.", "2": "Vitamin K deficiency causes bleeding, not thrombosis.\n\n**Would be correct if** he had prolonged PT and bleeding after long antibiotic use with poor diet.", "3": "Nothing suggests polycythaemia, and his clotting risk is explained by nephrotic losses.\n\n**Would be correct if** he had a renal cell carcinoma secreting erythropoietin with haematocrit over 0.55, which can also invade the renal vein.", "4": "Antiphospholipid syndrome causes thrombosis, but his nephrotic syndrome already explains it.\n\n**Would be correct if** he had SLE, recurrent venous and arterial clots and persistently positive lupus anticoagulant."}'),
  ('MED-0308', 'Medicine', 'Nephrology', 'Alport syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 17-year-old boy has persistent microscopic haematuria, proteinuria and progressive sensorineural hearing loss. His maternal uncle needed dialysis at 30. Eye examination shows anterior lenticonus. What is the underlying defect?', '["Fibrillin-1 mutation", "Type IV collagen (COL4A5) mutation", "Polycystin-1 mutation", "Anti-GBM antibodies", "Type I collagen mutation"]', 1, 1, '## Alport syndrome

```flow
Type IV collagen alpha-3/4/5 chains (COL4A5, X-LINKED in 85%)
 -> basement membranes of kidney, cochlea, eye
 -> haematuria -> proteinuria -> CKD/ESKD in young men
 -> SENSORINEURAL DEAFNESS
 -> eye: ANTERIOR LENTICONUS, retinal flecks
 -> biopsy EM: basket-weave splitting of GBM
 -> ACE inhibitor slows decline; transplant
 -> after transplant: anti-GBM disease can occur (new antigen)
```

> Key point: haematuria + deafness + lenticonus with X-linked family history = Alport syndrome (type IV collagen).', '{"0": "Fibrillin-1 causes Marfan syndrome (lens dislocation upward, aortic root dilatation).\n\n**Would be correct if** he were tall with arachnodactyly and ectopia lentis.", "2": "Polycystin-1 (PKD1) causes ADPKD with large cystic kidneys.\n\n**Would be correct if** ultrasound showed bilateral enlarged cystic kidneys with a dominant family history.", "3": "Anti-GBM disease is acquired, with lung haemorrhage and rapid GN, not deafness.\n\n**Would be correct if** he had haemoptysis and rapidly progressive GN with linear IgG.", "4": "Type I collagen defects cause osteogenesis imperfecta.\n\n**Would be correct if** he had multiple fractures, blue sclerae and conductive deafness."}'),
  ('MED-0309', 'Medicine', 'Nephrology', 'Haemolytic uraemic syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 4-year-old child had bloody diarrhoea a week ago after eating undercooked beef. Now he is pale and passing little urine. Hb 72 g/L with schistocytes on film, platelets 35 x10^9/L, creatinine 310 micromol/L. Clotting is normal. What is the best management?', '["Ciprofloxacin to clear the E. coli", "Platelet transfusion to raise the count", "Supportive care with fluid balance and dialysis if needed; avoid antibiotics", "Loperamide", "High-dose IV steroids"]', 2, 2, '## Typical (STEC) HUS

```flow
Shiga toxin E. coli O157:H7 (undercooked beef, unpasteurised milk)
 -> bloody diarrhoea -> 5 to 10 days later:
 -> TRIAD: microangiopathic haemolytic anaemia (schistocytes)
           + THROMBOCYTOPENIA + AKI
 -> normal PT/APTT (unlike DIC)
 -> SUPPORTIVE: fluids, transfusion of red cells if needed, DIALYSIS
 -> AVOID antibiotics and antimotility drugs (more toxin release)
 -> atypical (complement) HUS -> eculizumab
```

> Key point: post-diarrhoeal HUS in children is treated supportively; antibiotics and antimotility drugs worsen it.', '{"0": "Antibiotics may increase Shiga toxin release and HUS risk.\n\n**Would be correct if** he had bloody diarrhoea from Shigella dysenteriae type 1 with systemic illness and no HUS (azithromycin).", "1": "Platelet transfusion may worsen microthrombi and is given only for bleeding or procedures.\n\n**Would be correct if** he needed a dialysis line inserted with severe thrombocytopenia.", "3": "Antimotility drugs worsen toxin absorption.\n\n**Would be correct if** an adult had non-bloody travellers'' diarrhoea without fever.", "4": "Steroids do not help typical HUS.\n\n**Would be correct if** he had immune thrombocytopenia with low platelets but normal Hb and kidneys."}'),
  ('MED-0310', 'Medicine', 'Nephrology', 'Myeloma cast nephropathy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old man has back pain, fatigue and AKI with creatinine 420 micromol/L. Calcium is 3.0 mmol/L, Hb 88 g/L, urine dipstick protein is only trace but 24-hour urine protein is 4 g. ESR is 110 mm/h. What is the most likely cause of his kidney injury?', '["Diabetic nephropathy", "Minimal change disease", "Post-streptococcal glomerulonephritis", "Light chain (cast) nephropathy from multiple myeloma", "Renal artery stenosis"]', 3, 3, '## Myeloma and the kidney

```flow
Monoclonal plasma cells -> free LIGHT CHAINS (Bence Jones)
 -> filtered, bind Tamm-Horsfall protein -> CASTS block tubules
 -> AKI ("myeloma kidney")
 -> dipstick detects ALBUMIN only -> light chains are MISSED
    (dipstick trace, but quantitative protein high)
 -> also: hypercalcaemia, dehydration, NSAIDs, AL amyloid
 -> serum free light chains, protein electrophoresis, bone marrow
 -> fluids, treat calcium, stop NSAIDs, BORTEZOMIB-based therapy
```

CRAB: Calcium high, Renal failure, Anaemia, Bone lesions.

> Key point: a big gap between dipstick protein (trace) and measured urine protein suggests light chains, pointing to myeloma.', '{"0": "Diabetic nephropathy causes albuminuria detected on dipstick, with slow decline.\n\n**Would be correct if** he had long-standing diabetes with retinopathy and dipstick-positive proteinuria.", "1": "Minimal change causes albuminuria (dipstick strongly positive) and does not explain hypercalcaemia or anaemia.\n\n**Would be correct if** he had sudden nephrotic syndrome after starting an NSAID, with dipstick protein 4+.", "2": "PSGN follows streptococcal infection, mainly in children, with haematuria and low C3.\n\n**Would be correct if** he had cola-coloured urine 2 weeks after impetigo.", "4": "Renal artery stenosis gives hypertension and AKI after ACEi, not hypercalcaemia or anaemia.\n\n**Would be correct if** creatinine rose sharply after starting an ACE inhibitor with asymmetric kidneys."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0311', 'Medicine', 'Nephrology', 'Slowing CKD progression', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 60-year-old man with type 2 diabetes has eGFR 42 mL/min/1.73m2 and urine albumin:creatinine ratio 85 mg/mmol. He takes metformin and maximum-dose ramipril, and BP is 128/78 mmHg. What is the best drug to add to slow kidney decline?', '["Add losartan to ramipril", "Add a sulfonylurea", "Start allopurinol for normal uric acid", "An SGLT2 inhibitor such as dapagliflozin", "Add bendroflumethiazide"]', 3, 3, '## Slowing CKD with albuminuria

```flow
CKD + albuminuria
 -> ACEi or ARB at maximum tolerated dose (not both)
 -> ADD SGLT2 inhibitor (dapagliflozin/empagliflozin) if eGFR 20 or more
    -> cuts kidney failure, CV death (DAPA-CKD, EMPA-KIDNEY)
 -> diabetic: consider finerenone (non-steroidal MRA)
 -> BP target, statin, stop smoking
```

| CKD stage | eGFR |
|---|---|
| G3a | 45 to 59 |
| G3b | 30 to 44 |
| G4 | 15 to 29 |
| G5 | under 15 |

> Key point: in CKD with albuminuria already on an ACEi, an SGLT2 inhibitor further slows progression.', '{"0": "Dual RAS blockade raises hyperkalaemia and AKI risk without benefit.\n\n**Would be correct if** he had a cough on ramipril and needed to SWITCH to losartan.", "1": "Sulfonylureas lower glucose but do not protect the kidney and cause hypoglycaemia in CKD.\n\n**Would be correct if** he needed extra glucose lowering and could not use other agents.", "2": "Allopurinol does not slow CKD in people without gout (CKD-FIX).\n\n**Would be correct if** he had recurrent gout attacks.", "4": "Thiazides help BP, which is already at target; they do not specifically protect the kidneys.\n\n**Would be correct if** his BP stayed above target with oedema."}'),
  ('MED-0312', 'Medicine', 'Nephrology', 'Peritoneal dialysis peritonitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old woman on peritoneal dialysis has abdominal pain and cloudy effluent for a day. Effluent white cell count is 450/mm3 with 80% neutrophils. She is haemodynamically stable. What is the best initial treatment?', '["Remove the PD catheter immediately", "Intraperitoneal antibiotics covering Gram-positive and Gram-negative organisms", "Oral amoxicillin for 5 days", "Switch to haemodialysis and give no antibiotics", "Emergency laparotomy"]', 1, 1, '## PD peritonitis

```flow
Cloudy bag + abdominal pain (+/- fever)
 -> effluent WCC over 100/mm3 with over 50% neutrophils
 -> Gram stain + culture
 -> EMPIRICAL INTRAPERITONEAL antibiotics:
    Gram-positive cover (vancomycin or cephalosporin)
    + Gram-negative cover (aminoglycoside or ceftazidime)
 -> tailor to culture (S. epidermidis, S. aureus commonest)
 -> catheter removal: fungal, refractory (5 days), relapsing, tunnel infection
```

> Key point: PD peritonitis is treated with intraperitoneal broad-spectrum antibiotics; the catheter usually stays.', '{"0": "Most PD peritonitis is cured with antibiotics; removal is for refractory or fungal infection.\n\n**Would be correct if** culture grew Candida, or the effluent was still cloudy after 5 days of correct antibiotics.", "2": "Oral narrow-spectrum antibiotics do not cover likely organisms or reach therapeutic peritoneal levels reliably.\n\n**Would be correct if** she had a minor exit-site infection without peritonitis.", "3": "She still has infection needing treatment, and PD can usually continue.\n\n**Would be correct if** the catheter had been removed for fungal peritonitis, with temporary haemodialysis.", "4": "Surgery is for secondary peritonitis from a perforation.\n\n**Would be correct if** multiple enteric organisms including anaerobes grew, suggesting bowel perforation."}'),
  ('MED-0313', 'Medicine', 'Nephrology', 'Acute kidney transplant rejection', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old man received a deceased-donor kidney 3 months ago and takes tacrolimus, mycophenolate and prednisolone. Creatinine has risen from 110 to 210 micromol/L over a week. Tacrolimus level is in range, ultrasound shows no obstruction and BK virus PCR is negative. Biopsy shows tubulitis and interstitial lymphocytic infiltrate. What is the treatment?', '["Stop all immunosuppression", "Start ganciclovir", "Increase fluid intake only", "Immediate transplant nephrectomy", "Pulsed IV methylprednisolone"]', 0, 4, '## Kidney transplant rejection

| Type | Timing | Mechanism | Treatment |
|---|---|---|---|
| Hyperacute | Minutes | Preformed antibodies (ABO, HLA) | Remove graft |
| Acute T-cell mediated | Weeks to months | Cytotoxic T cells: TUBULITIS | IV METHYLPREDNISOLONE, ATG if severe |
| Acute antibody-mediated | Weeks to months | Donor-specific antibodies, C4d | Plasma exchange, IVIG |
| Chronic | Months to years | Vascular, fibrosis | Optimise, limited |

Differential of rising creatinine: rejection, calcineurin toxicity, BK nephropathy, obstruction, CMV, dehydration.

> Key point: acute T-cell mediated rejection (tubulitis) is treated with pulsed IV methylprednisolone.', '{"0": "Stopping immunosuppression would allow rejection to destroy the graft.\n\n**Would be correct if** the graft had already failed and he had life-threatening infection or post-transplant lymphoma.", "1": "Ganciclovir treats CMV disease.\n\n**Would be correct if** he had fever, leucopenia and high CMV viral load.", "2": "This is immune-mediated rejection, not dehydration.\n\n**Would be correct if** creatinine rose after diarrhoea with low BP and the biopsy were normal.", "3": "Acute cellular rejection is usually reversible.\n\n**Would be correct if** he had hyperacute rejection or a non-viable graft with sepsis."}'),
  ('MED-0314', 'Medicine', 'Nephrology', 'Tacrolimus drug interaction', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old kidney transplant recipient stable on tacrolimus is prescribed clarithromycin for a chest infection. A week later he has tremor, headache and creatinine has risen from 120 to 190 micromol/L. Potassium is 5.8 mmol/L. What is the most likely explanation?', '["Clarithromycin induced CYP3A4, lowering tacrolimus and causing rejection", "Clarithromycin is directly nephrotoxic", "Hyperkalaemia from clarithromycin", "Acute interstitial nephritis from clarithromycin", "Clarithromycin inhibited CYP3A4, raising tacrolimus to toxic levels"]', 0, 4, '## Calcineurin inhibitor interactions

| Raise tacrolimus/ciclosporin (CYP3A4 INHIBITORS) | Lower them (INDUCERS) |
|---|---|
| Clarithromycin, erythromycin | Rifampicin |
| Azoles (fluconazole, voriconazole) | Carbamazepine, phenytoin |
| Diltiazem, verapamil | St John''s wort |
| Grapefruit juice | Phenobarbital |

```flow
Tacrolimus toxicity
 -> NEPHROTOXICITY (afferent vasoconstriction), HYPERKALAEMIA,
    tremor, headache, hypertension, hyperglycaemia (diabetes),
    hypomagnesaemia, PRES
 -> check trough level, reduce dose, choose non-interacting antibiotic
    (e.g. doxycycline or amoxicillin)
```

> Key point: macrolides and azoles inhibit CYP3A4 and cause tacrolimus toxicity: tremor, hyperkalaemia and rising creatinine.', '{"0": "Clarithromycin is a CYP3A4 inhibitor, not an inducer.\n\n**Would be correct if** he had been started on rifampicin for TB, which lowers tacrolimus and risks rejection.", "1": "Clarithromycin itself is not a significant nephrotoxin.\n\n**Would be correct if** the drug were gentamicin or vancomycin with high trough levels.", "2": "Clarithromycin does not directly cause hyperkalaemia; raised tacrolimus does.\n\n**Would be correct if** the drug were trimethoprim, which blocks ENaC and raises potassium.", "3": "AIN causes rash, fever, eosinophilia and white cell casts, not tremor.\n\n**Would be correct if** he developed fever, rash and eosinophiluria after a penicillin or PPI."}'),
  ('MED-0315', 'Medicine', 'Nephrology', 'Lithium-induced nephrogenic diabetes insipidus', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman on lithium for bipolar disorder for 10 years has polyuria of 5 L/day and thirst. Serum sodium is 146 mmol/L and urine osmolality 150 mOsm/kg. After a water deprivation test, urine osmolality rises only to 190, and after desmopressin to 210 mOsm/kg. What is the diagnosis?', '["Nephrogenic diabetes insipidus", "Cranial diabetes insipidus", "Primary polydipsia", "SIADH", "Diabetes mellitus"]', 0, 0, '## Water deprivation test

| Result | After deprivation | After desmopressin |
|---|---|---|
| Normal | Concentrates (over 600) | - |
| Primary polydipsia | Concentrates (partly) | - |
| CRANIAL DI | Stays dilute | RISES (over 50%) |
| NEPHROGENIC DI | Stays dilute | NO meaningful rise |

```flow
Nephrogenic DI causes: LITHIUM (commonest drug), hypercalcaemia,
 hypokalaemia, demeclocycline, inherited (V2 receptor, aquaporin-2)
 -> thiazide diuretic (paradoxical), NSAID, low salt/protein diet
 -> amiloride specifically blocks lithium entry into collecting duct cells
```

> Key point: dilute urine that fails to concentrate even with desmopressin in a patient on lithium is nephrogenic DI.', '{"1": "Cranial DI responds to desmopressin with a big rise in urine osmolality.\n\n**Would be correct if** urine osmolality had risen from 190 to over 600 after desmopressin.", "2": "Primary polydipsia gives LOW sodium and the urine concentrates with deprivation.\n\n**Would be correct if** her sodium were 133 and urine concentrated to 600 with water restriction.", "3": "SIADH causes concentrated urine and LOW sodium.\n\n**Would be correct if** she had hyponatraemia with inappropriately concentrated urine.", "4": "Diabetes mellitus causes osmotic polyuria with glycosuria and high glucose.\n\n**Would be correct if** her glucose were high and urine contained glucose."}'),
  ('MED-0316', 'Medicine', 'Nephrology', 'Obstructive AKI and post-obstructive diuresis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 78-year-old man has a 2-week history of dribbling and a painless, distended bladder. Creatinine is 520 micromol/L and ultrasound shows bilateral hydronephrosis. A urethral catheter drains 1.8 L. Over the next 24 hours he passes 400 mL per hour of urine. What is the main risk now?', '["Hyperkalaemia from ongoing obstruction", "Fluid overload from retained urine", "Dehydration and electrolyte loss from post-obstructive diuresis", "Bladder rupture", "Immediate need for nephrectomy"]', 2, 2, '## Obstructive uropathy

```flow
Chronic retention (BPH) -> bilateral hydronephrosis -> post-renal AKI
 -> catheterise -> relief
 -> POST-OBSTRUCTIVE DIURESIS (urine over 200 mL/h for 2 h):
    accumulated urea + tubular concentrating defect
 -> risk: HYPOVOLAEMIA, low K, low Na/high Na, low Mg
 -> monitor hourly urine, U&E 6 to 12 hourly,
    replace part of output (e.g. 50 to 75%) with IV fluids if needed
```

> Key point: after relieving chronic obstruction, watch for a large post-obstructive diuresis causing dehydration and electrolyte loss.', '{"0": "The obstruction has been relieved; the danger now is losses, often low potassium.\n\n**Would be correct if** the catheter had blocked and he were again anuric.", "1": "He is losing fluid, not retaining it.\n\n**Would be correct if** he had oliguric AKI and was being given large volumes of IV fluid.", "3": "Rupture is a risk of trauma to a full bladder, not of catheter drainage.\n\n**Would be correct if** he had pelvic trauma with a full bladder and suprapubic pain.", "4": "Obstructive AKI usually recovers after drainage.\n\n**Would be correct if** one kidney were non-functioning and chronically infected (xanthogranulomatous pyelonephritis)."}'),
  ('MED-0317', 'Medicine', 'Nephrology', 'Renal cell carcinoma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old male smoker has visible haematuria, left loin pain and a palpable left flank mass. Hb is 182 g/L and calcium 2.9 mmol/L. He also notices a new left-sided varicocele that does not empty on lying down. What is the most likely diagnosis?', '["Transitional cell carcinoma of the bladder", "Wilms tumour", "Angiomyolipoma", "Adult polycystic kidney disease", "Renal cell carcinoma"]', 0, 4, '## Renal cell carcinoma (clear cell)

```flow
Proximal tubule origin; smoking, obesity, VHL (chromosome 3p)
 -> classic triad (only 10%): HAEMATURIA + LOIN PAIN + MASS
 -> PARANEOPLASTIC: polycythaemia (EPO), hypercalcaemia (PTHrP),
    hypertension (renin), Stauffer syndrome (cholestasis), fever
 -> LEFT VARICOCELE that does not drain lying down
    (tumour in left renal vein, into which the left testicular vein drains)
 -> CT; spreads to lung ("cannonball"), bone
 -> nephrectomy; metastatic: immunotherapy + TKIs
```

> Key point: haematuria, flank mass, polycythaemia and a new left varicocele point to renal cell carcinoma.', '{"0": "Bladder cancer causes painless haematuria but not a flank mass, polycythaemia or varicocele.\n\n**Would be correct if** he had painless visible haematuria with a bladder mass on cystoscopy.", "1": "Wilms tumour is a childhood tumour.\n\n**Would be correct if** a 3-year-old had a painless abdominal mass.", "2": "Angiomyolipoma contains fat on CT and is linked to tuberous sclerosis; it can bleed.\n\n**Would be correct if** CT showed a fat-containing mass in someone with facial angiofibromas and seizures.", "3": "ADPKD causes bilateral cystic kidneys with hypertension, not a solid mass with paraneoplastic features.\n\n**Would be correct if** ultrasound showed multiple bilateral cysts with a family history."}'),
  ('MED-0318', 'Medicine', 'Nephrology', 'Genitourinary tuberculosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old man from Khyber Pakhtunkhwa has 4 months of frequency, dysuria and occasional haematuria. Several urine samples show white cells but routine culture is repeatedly sterile. Ultrasound shows a small calcified left kidney and a thick-walled, small-capacity bladder. What is the best test for the likely diagnosis?', '["Midstream urine for routine culture again", "Urine cytology", "Three early-morning urine samples for AFB culture and TB PCR", "Serum PSA", "Chlamydia NAAT only"]', 2, 2, '## Sterile pyuria

```flow
White cells in urine, no growth on standard culture
 -> partially treated UTI
 -> URINARY TB (common in Pakistan)
 -> chlamydia/gonorrhoea urethritis
 -> stones, interstitial nephritis, bladder cancer, papillary necrosis
```

Urinary TB: haematogenous spread from lungs -> kidney -> ureteric strictures -> small contracted "THIMBLE" bladder, calcified "putty" kidney (autonephrectomy), epididymitis.

Diagnosis: THREE EARLY-MORNING URINE samples for AFB culture (+ GeneXpert). Treat with standard 6-month regimen; stent or surgery for strictures.

> Key point: sterile pyuria with a calcified kidney and contracted bladder suggests renal TB; send three early-morning urines for AFB.', '{"0": "Routine culture has already been sterile; mycobacteria need special culture.\n\n**Would be correct if** a woman had a first simple UTI and a sample was not sent before antibiotics.", "1": "Cytology helps detect urothelial cancer, which is less likely with a calcified kidney and pyuria in a young man.\n\n**Would be correct if** a 65-year-old smoker had painless visible haematuria.", "3": "PSA screens for prostate cancer, not urinary infection.\n\n**Would be correct if** a 70-year-old had lower urinary tract symptoms and a hard irregular prostate.", "4": "Chlamydia can cause sterile pyuria but not kidney calcification or bladder contraction.\n\n**Would be correct if** a sexually active young man had urethral discharge with no renal changes."}'),
  ('MED-0319', 'Medicine', 'Nephrology', 'Cholesterol embolism', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 72-year-old man has coronary angiography via the femoral artery. Three weeks later his creatinine has risen from 110 to 300 micromol/L. He has a lacy purple rash on his legs, painful blue toes with good foot pulses, eosinophilia and low complement. What is the most likely diagnosis?', '["Cholesterol crystal embolism", "Contrast-associated AKI", "Acute interstitial nephritis", "Femoral artery thrombosis", "Post-infectious glomerulonephritis"]', 0, 0, '## Atheroembolic renal disease

```flow
Arterial instrumentation (angiography, aortic surgery) or anticoagulation/thrombolysis
 -> cholesterol crystals break off aortic plaque
 -> lodge in small arteries
 -> skin: LIVEDO RETICULARIS, BLUE TOES with PALPABLE pulses
 -> kidneys: AKI over WEEKS (stepwise)
 -> eyes: Hollenhorst plaques
 -> labs: EOSINOPHILIA, eosinophiluria, LOW COMPLEMENT
 -> supportive; statin; avoid further instrumentation
```

| Contrast AKI | Cholesterol emboli |
|---|---|
| Creatinine rises within 48 to 72 h | Rises over weeks |
| No skin signs | Livedo, blue toes |

> Key point: AKI weeks after angiography with livedo, blue toes, eosinophilia and low complement = cholesterol embolism.', '{"1": "Contrast AKI starts within 2 to 3 days and has no rash or eosinophilia.\n\n**Would be correct if** creatinine rose 48 hours after contrast with no skin signs.", "2": "AIN causes eosinophilia and AKI, but not livedo or blue toes, and is drug-triggered.\n\n**Would be correct if** he had started a PPI or penicillin and developed fever, rash and white cell casts.", "3": "Femoral thrombosis causes a pulseless cold leg, not palpable pulses with blue toes and AKI.\n\n**Would be correct if** his foot were cold and pulseless after the procedure.", "4": "Post-infectious GN follows infection with haematuria and oedema; it does not cause blue toes.\n\n**Would be correct if** he had a recent skin infection and cola urine with red cell casts."}'),
  ('MED-0320', 'Medicine', 'Nephrology', 'Fanconi syndrome from tenofovir', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 46-year-old man on tenofovir disoproxil for hepatitis B has bone pain. Blood glucose is normal, but urine dipstick shows glucose 2+. Phosphate is low (0.5 mmol/L), uric acid low, bicarbonate 17 mmol/L with a normal anion gap, and urine contains amino acids. What is the most likely problem?', '["Undiagnosed diabetes mellitus", "Distal renal tubular acidosis", "Proximal tubular dysfunction (Fanconi syndrome)", "Primary hyperparathyroidism", "Minimal change disease"]', 2, 2, '## Fanconi syndrome

```flow
Generalised PROXIMAL TUBULE failure
 -> lose: GLUCOSE (normoglycaemic glycosuria), AMINO ACIDS, PHOSPHATE,
    URATE, BICARBONATE (type 2 RTA)
 -> low phosphate -> osteomalacia / rickets, bone pain
 -> causes: drugs (TENOFOVIR, ifosfamide, expired tetracycline),
    myeloma light chains, Wilson, cystinosis, heavy metals
 -> stop the drug (switch to tenofovir alafenamide or entecavir),
    replace phosphate and bicarbonate
```

> Key point: glycosuria with normal blood glucose, low phosphate and aminoaciduria = Fanconi syndrome; tenofovir is a classic cause.', '{"0": "His blood glucose is normal; glycosuria here comes from tubular loss.\n\n**Would be correct if** blood glucose were 15 mmol/L with glycosuria and thirst.", "1": "Distal RTA does not cause glycosuria, aminoaciduria or phosphate wasting.\n\n**Would be correct if** he had hypokalaemia, urine pH over 5.5 and kidney stones.", "3": "Hyperparathyroidism lowers phosphate but raises calcium and does not cause glycosuria or aminoaciduria.\n\n**Would be correct if** he had high calcium with inappropriately high PTH.", "4": "Minimal change causes nephrotic proteinuria, not proximal tubule losses.\n\n**Would be correct if** he had sudden heavy proteinuria and oedema."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0301' AND 'MED-0320';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 320) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 320);
