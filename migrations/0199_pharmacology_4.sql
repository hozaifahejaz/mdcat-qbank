-- PGET Paper I and FCPS Part 1: Pharmacology, Cardiovascular and renal drugs, 20 questions (PHA-0061 to PHA-0080).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0061', 'Pharmacology', 'Cardiovascular and renal drugs', 'ACE inhibitors', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with bilateral renal artery stenosis is started on ramipril and the creatinine rises by 60% within a week with a falling urine output. Which mechanism explains this?', '["Direct toxicity of ramipril to the proximal tubular epithelium", "Afferent arteriolar constriction caused by angiotensin II blockade", "An immune-mediated interstitial nephritis provoked by the drug", "Obstruction of the renal tubules by precipitated drug crystals", "Loss of angiotensin II mediated efferent arteriolar constriction, which was maintaining glomerular filtration pressure"]', 0, 4, '## The glomerular haemodynamics

In renal artery stenosis the perfusion pressure reaching the glomerulus is low. Filtration is maintained only because angiotensin II constricts the EFFERENT arteriole, holding up the pressure inside the capillary.

```flow
Renal artery stenosis
   -> low glomerular inflow pressure
   -> renin released
   -> angiotensin II constricts the EFFERENT arteriole
   -> intraglomerular pressure preserved -> GFR maintained

Add an ACE inhibitor
   -> angiotensin II falls
   -> efferent arteriole dilates
   -> intraglomerular pressure collapses
   -> GFR falls sharply -> acute kidney injury
```

| Situation | Effect of an ACE inhibitor on GFR |
|---|---|
| Bilateral renal artery stenosis, or stenosis in a single kidney | sharp fall; contraindicated |
| Severe hypovolaemia or sepsis | fall; hold the drug |
| With NSAID + diuretic ("triple whammy") | marked fall |
| Diabetic nephropathy with proteinuria | small fall, then long-term protection: the drug is indicated |

> **Key point:** A rise in creatinine of up to about 30% after starting an ACE inhibitor is expected and acceptable; it reflects the intended reduction in intraglomerular pressure that gives long-term renal protection. A rise beyond that, or hyperkalaemia, demands that the drug be stopped and renal artery stenosis be considered.

## Other ACE inhibitor effects

Dry cough and angio-oedema from bradykinin accumulation (switch to an ARB for cough; angio-oedema bars both in practice), hyperkalaemia, first-dose hypotension, and fetopathy in pregnancy.', '{"0": "ACE inhibitors are not tubular toxins; the injury is haemodynamic and reverses when the drug is stopped. Direct tubular toxicity is seen with aminoglycosides, cisplatin and amphotericin.\n\n**Would be correct if** the drug had been gentamicin, with granular casts and non-oliguric renal failure after several days.", "1": "ACE inhibitors dilate the efferent arteriole; they do not constrict the afferent. Afferent constriction is what NSAIDs cause by blocking vasodilator prostaglandins.\n\n**Would be correct if** the drug had been an NSAID, which reduces GFR through afferent constriction.", "2": "Interstitial nephritis presents over days to weeks with rash, fever, eosinophilia and white cells in the urine, and is typical of penicillins, NSAIDs, proton pump inhibitors and rifampicin.\n\n**Would be correct if** the patient had had fever, rash, eosinophilia and sterile pyuria.", "3": "Crystal nephropathy occurs with aciclovir, sulphonamides, methotrexate and indinavir, not with ACE inhibitors.\n\n**Would be correct if** the patient had received high-dose intravenous aciclovir without adequate hydration."}'),
  ('PHA-0062', 'Pharmacology', 'Cardiovascular and renal drugs', 'Diuretics', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with decompensated heart failure on high-dose furosemide develops a potassium of 2.9 mmol/L, a bicarbonate of 34 mmol/L and worsening digoxin toxicity. Which addition best addresses all three problems?', '["A thiazide diuretic, which adds to the potassium loss but improves diuresis", "Spironolactone, which conserves potassium, reduces alkalosis and has a mortality benefit in heart failure", "Acetazolamide at high dose as the main diuretic", "Mannitol, an osmotic diuretic", "Stopping all diuretics until the potassium normalises"]', 1, 1, '## Why the potassium and bicarbonate moved together

```flow
Loop diuretic
   -> Na-K-2Cl blocked in thick ascending limb
   -> more sodium delivered distally
   -> aldosterone-driven Na reabsorption in exchange for K+ and H+
   -> hypokalaemia AND metabolic alkalosis ("contraction alkalosis")
   -> hypokalaemia increases digoxin binding to Na/K ATPase
      -> digoxin toxicity at a normal digoxin level
```

Adding an aldosterone antagonist corrects all three:

| Effect of spironolactone | Mechanism |
|---|---|
| Raises potassium | blocks aldosterone-driven K+ secretion |
| Reduces alkalosis | blocks H+ secretion |
| Reduces digoxin toxicity risk | by correcting the potassium |
| Reduces mortality in heart failure | anti-fibrotic effect on the myocardium |

| Diuretic class | Site | Potassium effect |
|---|---|---|
| Carbonic anhydrase inhibitor (acetazolamide) | proximal tubule | loss; causes acidosis |
| Loop (furosemide) | thick ascending limb | loss; alkalosis |
| Thiazide (bendroflumethiazide) | distal convoluted tubule | loss; alkalosis, hyponatraemia, hypercalcaemia |
| Potassium sparing (spironolactone, amiloride) | collecting duct | retention; acidosis |
| Osmotic (mannitol) | whole tubule | variable |

> **Key point:** Spironolactone''s own hazards are hyperkalaemia (particularly with an ACE inhibitor or in renal impairment), gynaecomastia and painful breasts (it is a non-selective steroid receptor antagonist), which eplerenone largely avoids.

## Treating the digoxin toxicity itself

Correct the potassium and magnesium, check the digoxin level, and use digoxin-specific antibody fragments for life-threatening arrhythmia or hyperkalaemia.', '{"0": "A thiazide added to a loop diuretic does produce powerful sequential nephron blockade, but it worsens both the hypokalaemia and the alkalosis, which are the immediate dangers.\n\n**Would be correct if** the potassium had been normal and the problem had been diuretic resistance alone, where sequential blockade with careful monitoring is a recognised strategy.", "2": "Acetazolamide causes a metabolic acidosis and would help the alkalosis, but it is a weak diuretic that also wastes potassium and is not a substitute for the loop diuretic in heart failure.\n\n**Would be correct if** the question had asked how to correct a severe diuretic-induced metabolic alkalosis where potassium-sparing agents were contraindicated, or about altitude sickness or glaucoma.", "3": "Mannitol expands the intravascular volume before it acts and can precipitate pulmonary oedema in heart failure; it is used for raised intracranial pressure, not for fluid overload.\n\n**Would be correct if** the patient had had raised intracranial pressure from cerebral oedema.", "4": "Stopping all diuretics in decompensated heart failure risks worsening pulmonary oedema; the correct move is to add a potassium-sparing agent and replace potassium while continuing decongestion.\n\n**Would be correct if** the patient had been hypovolaemic with a rising creatinine from over-diuresis rather than congested."}'),
  ('PHA-0063', 'Pharmacology', 'Cardiovascular and renal drugs', 'Antiarrhythmic drugs', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on long-term amiodarone for atrial fibrillation develops progressive breathlessness with a restrictive pattern on spirometry and bilateral interstitial shadowing. Which other organ toxicities must be screened for in the same patient?', '["Kidney alone, as amiodarone is renally cleared", "Thyroid, liver, eye and skin, since amiodarone affects all of these", "Bone marrow alone, since agranulocytosis is the main concern", "Adrenal gland, since amiodarone blocks cortisol synthesis", "Pancreas, since amiodarone commonly causes pancreatitis"]', 1, 1, '## Amiodarone toxicity, organ by organ

Amiodarone is iodine-rich, highly lipophilic, concentrated in tissues, and has a half-life of weeks to months.

| Organ | Toxicity | Monitoring |
|---|---|---|
| Lung | pneumonitis and fibrosis (potentially fatal) | symptoms, chest imaging, spirometry |
| Thyroid | both hypo- and hyperthyroidism (iodine load; types 1 and 2 thyrotoxicosis) | TFTs every 6 months |
| Liver | transaminitis, rarely cirrhosis | LFTs every 6 months |
| Eye | corneal microdeposits (very common, usually harmless); rarely optic neuropathy | symptoms, ophthalmology if visual change |
| Skin | photosensitivity, slate-grey discolouration | sun protection advice |
| Nerve | peripheral neuropathy, tremor, ataxia | clinical |
| Heart | bradycardia, AV block, QT prolongation | ECG |

```flow
Half-life 25 to 110 days
   -> steady state takes months
   -> loading dose required
   -> toxicity persists for MONTHS after stopping
```

> **Key point:** Amiodarone is a class III antiarrhythmic with properties of all four Vaughan Williams classes. It is highly effective and, unusually among antiarrhythmics, safe in heart failure, which is why its toxicity is tolerated.

## Interactions

Amiodarone inhibits CYP enzymes and P-glycoprotein: it roughly doubles digoxin levels and markedly potentiates warfarin, so both doses are reduced when it is started.', '{"0": "Amiodarone is cleared by hepatic metabolism, not by the kidney, and renal toxicity is not a recognised feature.\n\n**Would be correct if** the drug had been a renally cleared agent such as sotalol or digoxin, which do accumulate in renal failure.", "2": "Agranulocytosis is not characteristic of amiodarone; it is the concern with clozapine, carbimazole, carbamazepine and co-trimoxazole.\n\n**Would be correct if** the drug had been carbimazole or clozapine.", "3": "Adrenal suppression of this kind is caused by etomidate and by long-term corticosteroids, not amiodarone, although amiodarone does interfere with thyroid hormone metabolism.\n\n**Would be correct if** the drug had been etomidate given as an infusion, or a long-term corticosteroid.", "4": "Pancreatitis is associated with sodium valproate, azathioprine, didanosine, oestrogens and thiazides, not amiodarone.\n\n**Would be correct if** the patient had been on valproate or azathioprine with abdominal pain and a raised amylase."}'),
  ('PHA-0064', 'Pharmacology', 'Cardiovascular and renal drugs', 'Antianginal drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with stable angina on maximal beta blockade and a long-acting nitrate still has symptoms. Which additional drug reduces angina by lowering heart rate without affecting contractility or blood pressure?', '["Verapamil, which has a marked negative inotropic effect", "Nicorandil, which acts mainly as a potassium channel opener and nitric oxide donor", "Ivabradine, which inhibits the funny current in the sinoatrial node", "Ranolazine, which acts on the late sodium current", "Amlodipine, which lowers blood pressure through arteriolar dilatation"]', 2, 2, '## Lowering rate selectively

```flow
Ivabradine blocks the If ("funny") current
   -> HCN channels in the sinoatrial node
   -> slows the rate of spontaneous depolarisation
   -> heart rate falls
   -> NO effect on contractility, conduction or blood pressure
   -> works only in sinus rhythm
```

| Antianginal | Mechanism | Main effect |
|---|---|---|
| Beta blocker | beta 1 blockade | rate and contractility down |
| Verapamil, diltiazem | rate-limiting calcium channel block | rate and contractility down |
| Amlodipine | arteriolar dilatation | afterload down; reflex tachycardia |
| Nitrate | venodilatation | preload down |
| Ivabradine | If current (SA node) | rate down only |
| Nicorandil | K+ channel opener + NO donor | arterial and venous dilatation; causes mouth and GI ulcers |
| Ranolazine | late sodium current inhibition | reduces wall tension; prolongs QT |

> **Key point:** Ivabradine requires sinus rhythm, since it acts on the sinoatrial node: it is useless in atrial fibrillation. Its characteristic adverse effect is visual phosphenes (bright flashes), because the same HCN channels occur in the retina.

## The other add-on options

Verapamil and diltiazem must never be combined with a beta blocker because of the risk of profound bradycardia and heart block. Amlodipine is safe with a beta blocker and is the usual first add-on.', '{"0": "Verapamil lowers heart rate but has strong negative inotropic and hypotensive effects, and it must not be combined with a beta blocker.\n\n**Would be correct if** the patient had been intolerant of beta blockers and had needed rate control with preserved left ventricular function.", "1": "Nicorandil is a vasodilator and does not lower heart rate; it also causes troublesome oral, anal and gastrointestinal ulceration.\n\n**Would be correct if** the question had asked for an antianginal that works by opening potassium channels.", "3": "Ranolazine reduces anginal symptoms without much change in rate or blood pressure, but it works through the late sodium current rather than by slowing the heart, and it prolongs the QT interval.\n\n**Would be correct if** the question had asked for an antianginal with minimal haemodynamic effect at any heart rate, including in atrial fibrillation.", "4": "Amlodipine lowers blood pressure and causes a reflex rise in heart rate, which is the opposite of what is asked.\n\n**Would be correct if** the question had asked for the usual first add-on to a beta blocker in stable angina, where amlodipine is a standard choice."}'),
  ('PHA-0065', 'Pharmacology', 'Cardiovascular and renal drugs', 'Drugs for heart failure', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which four drug classes form the foundation of treatment in heart failure with reduced ejection fraction, each with an independent mortality benefit?', '["A loop diuretic, digoxin, a nitrate and hydralazine", "A calcium channel blocker, an alpha blocker, a thiazide and digoxin", "An antiplatelet, a statin, an ACE inhibitor and a loop diuretic", "Digoxin, amiodarone, a loop diuretic and an ACE inhibitor", "An ACE inhibitor or ARNI, a beta blocker, a mineralocorticoid receptor antagonist and an SGLT2 inhibitor"]', 0, 4, '## The four pillars

```flow
Heart failure with reduced ejection fraction (LVEF 40% or less)
   1. ACE inhibitor / ARB, or sacubitril-valsartan (ARNI)
   2. Beta blocker (bisoprolol, carvedilol, metoprolol succinate, nebivolol)
   3. Mineralocorticoid receptor antagonist (spironolactone, eplerenone)
   4. SGLT2 inhibitor (dapagliflozin, empagliflozin)
   -> all four started early, at low doses, and uptitrated
   -> each reduces mortality independently
```

| Drug | Added benefit | Caution |
|---|---|---|
| ACE inhibitor / ARNI | mortality, hospitalisation | hyperkalaemia, renal function; 36 h washout from ACE inhibitor to ARNI (angio-oedema) |
| Beta blocker | mortality | start only when not acutely decompensated; start low, go slow |
| MRA | mortality | hyperkalaemia, gynaecomastia |
| SGLT2 inhibitor | mortality, works regardless of diabetes | euglycaemic ketoacidosis, genital infection |

Drugs that treat symptoms but do NOT reduce mortality:

| Drug | Role |
|---|---|
| Loop diuretic | congestion relief only; essential for symptoms |
| Digoxin | symptoms and hospitalisation; no mortality benefit |
| Ivabradine | added if heart rate stays above 70 in sinus rhythm |
| Hydralazine with nitrate | mortality benefit in Black patients, or when ACE inhibitors cannot be used |

> **Key point:** Diuretics make patients feel better; the four pillars make them live longer. Drugs to AVOID in heart failure are NSAIDs, verapamil and diltiazem, thiazolidinediones (pioglitazone) and most antiarrhythmics other than amiodarone.', '{"0": "Loop diuretics and digoxin relieve symptoms without reducing mortality; the hydralazine and nitrate combination has a benefit but in a specific population, not as a foundation for all.\n\n**Would be correct if** the question had asked which drugs relieve congestion and reduce hospitalisation without a mortality benefit.", "1": "Calcium channel blockers of the rate-limiting type are contraindicated in reduced ejection fraction, and alpha blockers and thiazides have no role as heart failure therapy.\n\n**Would be correct if** the question had asked about treating hypertension in a patient with preserved ejection fraction, where some of these have a place.", "2": "Antiplatelets and statins treat coronary disease rather than heart failure itself, and a loop diuretic treats only congestion.\n\n**Would be correct if** the question had asked about secondary prevention after myocardial infarction.", "3": "Digoxin and amiodarone are symptomatic or rhythm-control agents with no mortality benefit in heart failure, and amiodarone carries substantial toxicity.\n\n**Would be correct if** the patient had had atrial fibrillation with heart failure needing rate or rhythm control alongside the four pillars."}'),
  ('PHA-0066', 'Pharmacology', 'Cardiovascular and renal drugs', 'Digoxin', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with atrial fibrillation on digoxin presents with nausea, confusion, yellow-green visual halos and an electrocardiogram showing ventricular bigeminy with a potassium of 6.2 mmol/L. Which treatment is indicated?', '["Intravenous calcium gluconate for the hyperkalaemia", "A further dose of digoxin, since the rate is not yet controlled", "Oral potassium replacement to protect the myocardium", "Digoxin-specific antibody fragments, because hyperkalaemia with arrhythmia indicates life-threatening toxicity", "Intravenous magnesium alone as definitive treatment"]', 3, 3, '## Recognising severe digoxin toxicity

```flow
Digoxin inhibits the Na/K ATPase
   -> intracellular Na rises
   -> Na/Ca exchanger works less
   -> intracellular Ca rises -> inotropy (therapeutic)
   -> extracellular K+ rises -> HYPERKALAEMIA in toxicity
   -> increased vagal tone -> AV block, bradycardia
   -> ectopy, bigeminy, bidirectional VT
```

| Feature | Detail |
|---|---|
| Gastrointestinal | nausea, vomiting, anorexia, abdominal pain (often first) |
| Visual | yellow-green halos (xanthopsia), blurred vision |
| Neurological | confusion, delirium, weakness |
| Cardiac | almost any arrhythmia; bradyarrhythmia with ectopy is typical |
| Biochemical | hyperkalaemia, which predicts mortality |

Indications for digoxin-specific antibody fragments (Fab):

| Indication |
|---|
| Life-threatening arrhythmia |
| Potassium above 5.5 mmol/L in acute poisoning |
| Haemodynamic instability or significant bradycardia unresponsive to atropine |
| Massive ingestion (over 10 mg in adults) |

> **Key point:** Calcium must NOT be given for the hyperkalaemia of digoxin toxicity. Intracellular calcium is already high, and calcium can precipitate an inexcitable, contracted myocardium ("stone heart").

## Precipitants of toxicity

Hypokalaemia (increases digoxin binding), hypomagnesaemia, hypercalcaemia, renal impairment, hypothyroidism, and interacting drugs: amiodarone, verapamil, quinine, macrolides and spironolactone all raise the digoxin level.', '{"0": "Calcium is contraindicated in digoxin toxicity, because intracellular calcium is already excessive; it risks fatal myocardial contraction.\n\n**Would be correct if** the hyperkalaemia had been from renal failure or another cause with no digoxin on board.", "1": "More digoxin would deepen the toxicity; the arrhythmia and hyperkalaemia show the drug is already in excess.\n\n**Would be correct if** the patient had had fast atrial fibrillation with a subtherapeutic level and no toxic features.", "2": "Potassium replacement is dangerous when the potassium is already 6.2 mmol/L; hypokalaemia is a precipitant of toxicity, but that is not the present problem.\n\n**Would be correct if** the patient had been hypokalaemic from a diuretic with early toxic features and a normal rhythm.", "4": "Magnesium is a useful adjunct for digoxin-related ventricular arrhythmia, particularly if the magnesium is low, but it is not definitive treatment when the potassium is 6.2 with arrhythmia.\n\n**Would be correct if** the arrhythmia had been torsades de pointes from a prolonged QT interval."}'),
  ('PHA-0067', 'Pharmacology', 'Cardiovascular and renal drugs', 'Anticoagulants', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on warfarin for a metallic mitral valve presents with an INR of 9 and a large gastrointestinal bleed. Which treatment combination is correct?', '["Stop warfarin and give fresh frozen plasma alone", "Stop warfarin, give oral vitamin K and wait for the INR to fall", "Give protamine sulphate to reverse the anticoagulation", "Give idarucizumab, the specific reversal agent", "Stop warfarin, give intravenous vitamin K and four-factor prothrombin complex concentrate"]', 0, 4, '## Reversing warfarin in major bleeding

```flow
Warfarin blocks vitamin K epoxide reductase
   -> factors II, VII, IX, X and proteins C and S are not gamma-carboxylated
Reversal needs TWO things:
   1. Replace the missing factors NOW -> prothrombin complex concentrate (PCC)
   2. Restore synthesis -> intravenous vitamin K 5 to 10 mg (takes 6 to 12 h)
   (vitamin K alone is too slow; PCC alone wears off as it is consumed)
```

| Scenario | Action |
|---|---|
| INR above range, no bleeding | withhold doses, recheck |
| INR above 8, no bleeding or minor bleeding | withhold, oral vitamin K 1 to 5 mg |
| Any major bleeding | stop warfarin, IV vitamin K 5 to 10 mg, plus PCC (fresh frozen plasma only if PCC unavailable) |
| Intracranial bleeding | as above, urgently |

| Anticoagulant | Specific reversal |
|---|---|
| Warfarin | vitamin K + prothrombin complex concentrate |
| Unfractionated heparin | protamine sulphate (full reversal) |
| Low molecular weight heparin | protamine (partial only) |
| Dabigatran | idarucizumab |
| Rivaroxaban, apixaban | andexanet alfa, or PCC if unavailable |

> **Key point:** Prothrombin complex concentrate works within minutes, carries a far smaller volume load than plasma and corrects the INR more reliably. Fresh frozen plasma is a second-best option used only when PCC is not available.

## The mechanical valve problem

A metallic valve needs warfarin, not a direct oral anticoagulant: DOACs increase thromboembolism and bleeding in mechanical valves and are contraindicated. After the bleed is controlled, anticoagulation must be restarted, usually with heparin bridging, balancing valve thrombosis against rebleeding.', '{"0": "Plasma alone is slower, less reliable, needs large volumes that risk fluid overload, and does not replace vitamin K; it is used only if prothrombin complex concentrate is unavailable.\n\n**Would be correct if** no prothrombin complex concentrate had been available in the hospital.", "1": "Oral vitamin K and watchful waiting are appropriate when the INR is high WITHOUT major bleeding; here the patient is actively bleeding and needs immediate factor replacement.\n\n**Would be correct if** the INR had been 9 with no bleeding at all.", "2": "Protamine reverses heparin by binding it electrostatically; it has no effect on warfarin.\n\n**Would be correct if** the patient had been on an unfractionated heparin infusion.", "3": "Idarucizumab is the monoclonal antibody fragment that reverses dabigatran only.\n\n**Would be correct if** the patient had been on dabigatran."}'),
  ('PHA-0068', 'Pharmacology', 'Cardiovascular and renal drugs', 'Antiplatelet drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient having a coronary stent inserted is given aspirin and clopidogrel. Which mechanisms do these two drugs use, and why are both needed?', '["Both inhibit cyclo-oxygenase, so the effect is simply additive", "Aspirin blocks the glycoprotein IIb/IIIa receptor and clopidogrel blocks thromboxane synthesis", "Aspirin inhibits phosphodiesterase and clopidogrel inhibits thrombin", "Aspirin irreversibly inhibits COX-1 and thromboxane A2 synthesis; clopidogrel irreversibly blocks the P2Y12 ADP receptor, so two separate activation pathways are blocked", "Both block the ADP receptor, one reversibly and the other irreversibly"]', 3, 3, '## Two pathways, two drugs

```flow
Platelet activation has several independent amplification loops:
   Thromboxane A2 pathway  -> blocked by ASPIRIN (irreversible COX-1 acetylation)
   ADP / P2Y12 pathway     -> blocked by CLOPIDOGREL (irreversible receptor block)
   Thrombin pathway        -> blocked by anticoagulants
   Final common step: GPIIb/IIIa -> blocked by abciximab, tirofiban
Blocking two pathways gives far more inhibition than doubling either one
```

| Drug | Target | Notes |
|---|---|---|
| Aspirin | COX-1, irreversible for the platelet''s 7 to 10 day life | low dose spares endothelial COX-2 prostacyclin |
| Clopidogrel | P2Y12, irreversible | prodrug needing CYP2C19; poor metabolisers respond less; omeprazole reduces activation |
| Prasugrel, ticagrelor | P2Y12 | faster, more potent; ticagrelor is reversible and causes dyspnoea |
| Dipyridamole | phosphodiesterase, adenosine uptake | used in stroke prevention |
| Abciximab, tirofiban | GPIIb/IIIa | intravenous, used around intervention |

> **Key point:** Because aspirin''s inhibition is irreversible and platelets have no nucleus to make new enzyme, the effect lasts the platelet''s whole lifespan. This is why aspirin is stopped 7 days before surgery where bleeding risk demands it, and why a single daily low dose suffices.

## Duration after a stent

Dual antiplatelet therapy is usually continued for 12 months after an acute coronary syndrome, then aspirin alone indefinitely; the duration is shortened if bleeding risk is high.', '{"0": "Clopidogrel has no effect on cyclo-oxygenase; the two drugs work on quite different receptors, which is precisely why their combination is so much more effective than either alone.\n\n**Would be correct if** the second drug had been another NSAID, which would simply compete for the same enzyme.", "1": "This reverses the two mechanisms. Aspirin acts on COX-1; glycoprotein IIb/IIIa blockers are intravenous agents such as abciximab.\n\n**Would be correct if** the drugs had been tirofiban and aspirin, where one does block GPIIb/IIIa.", "2": "Phosphodiesterase inhibition is dipyridamole''s mechanism and direct thrombin inhibition is dabigatran''s; neither describes these two drugs.\n\n**Would be correct if** the drugs had been dipyridamole and dabigatran.", "4": "Aspirin does not act at the ADP receptor at all. Reversible and irreversible P2Y12 blockade distinguishes ticagrelor from clopidogrel, which are not combined with each other.\n\n**Would be correct if** the comparison had been between ticagrelor (reversible) and clopidogrel or prasugrel (irreversible)."}'),
  ('PHA-0069', 'Pharmacology', 'Cardiovascular and renal drugs', 'Lipid lowering drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on simvastatin 40 mg is started on clarithromycin for a chest infection and develops severe muscle pain with a creatine kinase of 12,000 and dark urine. Which mechanism explains this?', '["Clarithromycin induces CYP3A4, lowering simvastatin levels and causing a rebound effect", "The two drugs compete for renal tubular secretion", "Clarithromycin displaces simvastatin from albumin, which is sufficient alone to cause toxicity", "Clarithromycin inhibits CYP3A4, raising simvastatin levels and precipitating rhabdomyolysis", "Simvastatin inhibits clarithromycin metabolism, causing macrolide toxicity in muscle"]', 3, 3, '## The interaction

Simvastatin, atorvastatin and lovastatin are metabolised by CYP3A4. Clarithromycin is a potent CYP3A4 inhibitor.

```flow
Clarithromycin inhibits CYP3A4
   -> simvastatin level rises several fold
   -> myocyte HMG-CoA reductase inhibition becomes toxic
   -> myopathy -> rhabdomyolysis
   -> myoglobinuria (dark urine) -> acute kidney injury
```

| Raises statin level (CYP3A4 inhibitors) | Lowers statin level (inducers) |
|---|---|
| Clarithromycin, erythromycin | Rifampicin |
| Itraconazole, ketoconazole | Carbamazepine, phenytoin |
| Ritonavir and other protease inhibitors | St John''s wort |
| Diltiazem, verapamil, amiodarone | - |
| Ciclosporin | - |
| Grapefruit juice | - |

| Statin | Metabolism | Interaction risk |
|---|---|---|
| Simvastatin, atorvastatin, lovastatin | CYP3A4 | high |
| Rosuvastatin | minimal CYP (CYP2C9 slightly) | low |
| Pravastatin, fluvastatin | not CYP3A4 | low |

> **Key point:** When a short course of a CYP3A4 inhibitor is needed, the usual advice is to suspend simvastatin for the duration of the antibiotic, or to use a statin that is not CYP3A4 dependent such as pravastatin or rosuvastatin.

## Other statin points

Myopathy risk is also raised by fibrates (particularly gemfibrozil), high statin dose, hypothyroidism, renal impairment, advanced age and alcohol. Statins also cause transaminitis and a small increase in new diabetes, and are contraindicated in pregnancy.', '{"0": "Clarithromycin inhibits rather than induces CYP3A4, and a lower statin level would not cause rhabdomyolysis.\n\n**Would be correct if** the added drug had been rifampicin, which induces CYP3A4 and reduces statin effect, risking inadequate lipid control.", "1": "Neither drug is cleared primarily by renal tubular secretion; the interaction is hepatic and metabolic.\n\n**Would be correct if** the drugs had been methotrexate and probenecid, or penicillin and probenecid.", "2": "Protein displacement alone rarely produces sustained toxicity, because the freed drug is simply cleared faster; the sustained rise here is due to blocked metabolism.\n\n**Would be correct if** displacement had been combined with inhibited clearance, as with warfarin and a sulphonamide.", "4": "The direction is reversed: clarithromycin inhibits simvastatin metabolism, not the other way round, and macrolides do not cause rhabdomyolysis directly.\n\n**Would be correct if** the question had asked which drug is the inhibitor, where clarithromycin is the answer."}'),
  ('PHA-0070', 'Pharmacology', 'Cardiovascular and renal drugs', 'Antihypertensive choice', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 34-year-old man of Pakistani origin with newly diagnosed hypertension and no other illness needs first-line treatment. Which drug class is recommended, and what distinguishes the recommendation for a patient over 55 or of African or Caribbean family origin?', '["A thiazide for everyone regardless of age or origin", "A beta blocker first line for all patients with hypertension", "An ACE inhibitor or ARB for the younger patient; a calcium channel blocker for the older patient or one of African or Caribbean origin, because renin levels tend to be lower", "An alpha blocker for the younger patient and a beta blocker for the older", "A calcium channel blocker for the younger patient and an ACE inhibitor for the older"]', 2, 2, '## The renin-based logic

```flow
Younger patients (under 55)      -> higher renin hypertension
   -> block the renin-angiotensin system: ACE inhibitor or ARB (step 1)

Older patients (55 and over), and patients of African or Caribbean
family origin of any age        -> lower renin, more salt-sensitive
   -> calcium channel blocker (step 1)
```

The stepped approach:

| Step | Younger, non-African/Caribbean | Older, or African/Caribbean origin |
|---|---|---|
| 1 | ACE inhibitor or ARB | calcium channel blocker |
| 2 | add calcium channel blocker or thiazide-like diuretic | add ARB (preferred over ACE inhibitor in this group) or thiazide-like diuretic |
| 3 | ACE inhibitor/ARB + CCB + thiazide-like diuretic | same |
| 4 | add spironolactone if potassium is low-normal, or an alpha or beta blocker | same |

> **Key point:** An ARB is preferred over an ACE inhibitor in patients of African or Caribbean family origin when the renin system is blocked, because the risk of ACE inhibitor induced angio-oedema is substantially higher in that group.

## Conditions that override the age rule

Diabetic or non-diabetic proteinuric kidney disease (ACE inhibitor or ARB regardless of age), heart failure (the four pillars), angina or post-infarction (beta blocker), pregnancy (labetalol, nifedipine or methyldopa), and benign prostatic hyperplasia (an alpha blocker is a useful add-on).', '{"0": "Thiazide-like diuretics are step 2 or 3 agents rather than universal first choice, and they cause hyponatraemia, hypokalaemia, gout and impaired glucose tolerance.\n\n**Would be correct if** the patient had had heart failure with congestion or gout-free resistant hypertension at a later step.", "1": "Beta blockers are no longer first line for uncomplicated hypertension because they are less effective at preventing stroke and worsen metabolic parameters; they are used when there is another indication.\n\n**Would be correct if** the patient had had angina, a previous infarction, heart failure or needed rate control.", "3": "Alpha blockers are step 4 add-ons for resistant hypertension, and beta blockers are not first line; neither pairing reflects the renin logic.\n\n**Would be correct if** the patient had reached step 4 with a potassium too high for spironolactone.", "4": "This reverses the recommendation: the younger patient has higher renin and so benefits from renin-angiotensin blockade, while the older patient does better with a calcium channel blocker.\n\n**Would be correct if** the younger patient had had a specific contraindication to ACE inhibitors and ARBs, such as pregnancy or previous angio-oedema."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0071', 'Pharmacology', 'Cardiovascular and renal drugs', 'Heparins', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on unfractionated heparin for five days develops a platelet count fall from 240 to 65 x 10^9/L with a new deep vein thrombosis. Which action is correct?', '["Stop all heparin including flushes, and start a non-heparin anticoagulant such as argatroban or fondaparinux", "Continue heparin and transfuse platelets to correct the count", "Switch to low molecular weight heparin, which does not cross-react", "Stop heparin and start warfarin immediately as monotherapy", "Stop anticoagulation altogether because of the bleeding risk"]', 0, 0, '## Heparin-induced thrombocytopenia

```flow
Heparin binds platelet factor 4
   -> IgG antibodies form against the heparin-PF4 complex
   -> immune complexes activate platelets via FcgammaRIIa
   -> platelet consumption (thrombocytopenia)
   -> AND massive thrombin generation
   -> PARADOXICAL THROMBOSIS, arterial and venous
```

| Feature | Typical |
|---|---|
| Timing | 5 to 10 days after starting (sooner on re-exposure) |
| Platelet fall | more than 50% from baseline |
| Thrombosis | in 30 to 50%; bleeding is uncommon |
| Risk by heparin type | unfractionated > low molecular weight; higher after surgery |
| Scoring | the 4Ts score (Thrombocytopenia, Timing, Thrombosis, oTher causes) |

Management:

| Do | Do not |
|---|---|
| Stop ALL heparin, including line flushes and heparin-bonded catheters | give low molecular weight heparin (it cross-reacts) |
| Start a non-heparin anticoagulant: argatroban, bivalirudin, danaparoid or fondaparinux | start warfarin alone while platelets are low |
| Send heparin-PF4 antibody and a functional assay | transfuse platelets routinely |
| Wait for platelets above 150 before adding warfarin, with overlap | - |

> **Key point:** Warfarin must not be started while the platelet count is low, because the early fall in protein C causes venous limb gangrene and skin necrosis. It is added only after the platelet count has recovered, overlapping with the non-heparin anticoagulant.

## Not everything is immune HIT

A mild, early, non-immune fall in platelets within the first two days is common with heparin, does not cause thrombosis and resolves without stopping the drug.', '{"1": "Continuing heparin perpetuates the antibody-driven thrombosis, and platelet transfusion is avoided because it provides more substrate for activation, potentially worsening thrombosis.\n\n**Would be correct if** the patient had been actively bleeding with severe thrombocytopenia from another cause, where transfusion is appropriate.", "2": "Low molecular weight heparins cross-react with heparin-PF4 antibodies and are contraindicated in this syndrome.\n\n**Would be correct if** the question had asked which heparin carries the LOWER risk of causing the syndrome in the first place, where low molecular weight heparin is the answer.", "3": "Warfarin alone while the platelet count is low risks venous limb gangrene and skin necrosis because protein C falls first; a non-heparin parenteral agent must be used until platelets recover.\n\n**Would be correct if** the platelet count had already recovered above 150 and a parenteral agent were being overlapped.", "4": "Stopping anticoagulation leaves the patient in a strongly prothrombotic state with an established new thrombosis; the risk is clotting, not bleeding.\n\n**Would be correct if** the patient had had severe active bleeding with no thrombosis, which is not the picture in this syndrome."}'),
  ('PHA-0072', 'Pharmacology', 'Cardiovascular and renal drugs', 'Thrombolysis', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with an acute ischaemic stroke arrives 2 hours after symptom onset. Which finding is an absolute contraindication to intravenous alteplase?', '["A blood glucose of 7.8 mmol/L", "Intracranial haemorrhage on the CT scan", "Age of 79 years", "A blood pressure of 162/94 mmHg", "A history of migraine with aura"]', 1, 1, '## How alteplase works and when it is barred

```flow
Alteplase (recombinant tissue plasminogen activator)
   -> converts plasminogen to plasmin
   -> plasmin degrades fibrin
   -> clot lysis
   -> but also lyses haemostatic plugs anywhere
   -> bleeding risk, above all intracranial
```

| Absolute contraindications | Note |
|---|---|
| Intracranial haemorrhage, now or ever | - |
| Suspected subarachnoid haemorrhage | - |
| Known intracranial neoplasm, aneurysm or arteriovenous malformation | - |
| Recent significant head trauma or stroke (within 3 months) | - |
| Active bleeding or bleeding diathesis; platelets below 100 | - |
| Blood pressure above 185/110 that cannot be lowered | must be controlled first |
| Recent major surgery, or arterial puncture at a non-compressible site | - |
| Glucose below 2.7 mmol/L (treat the hypoglycaemia instead) | mimics stroke |
| Beyond the time window (4.5 h for intravenous alteplase) | thrombectomy may still apply |

> **Key point:** A non-contrast CT head excluding haemorrhage is mandatory before thrombolysis. Blood pressure above 185/110 is a relative bar that is actively treated to allow treatment, whereas haemorrhage on the scan ends the discussion.

## After thrombolysis

No antiplatelet or anticoagulant for 24 hours, neurological observations frequently, and a repeat scan if the patient deteriorates (suggesting haemorrhagic transformation, treated with cryoprecipitate and tranexamic acid).', '{"0": "A glucose of 7.8 mmol/L is normal or mildly raised and is no bar to treatment; only a glucose below 2.7 or a very high level causing a mimic matters.\n\n**Would be correct if** the glucose had been 2.0 mmol/L, where hypoglycaemia must be corrected and may be the whole explanation for the deficit.", "2": "Advanced age is not a contraindication; thrombolysis benefits patients over 80 and age alone must not exclude them.\n\n**Would be correct if** the question had asked which group was excluded from the original trials, which is a historical rather than a clinical answer.", "3": "162/94 is below the 185/110 threshold and needs no intervention before treatment.\n\n**Would be correct if** the blood pressure had been 200/120 and had not responded to treatment.", "4": "A history of migraine is not a contraindication, although hemiplegic migraine can be a stroke mimic and the diagnosis must be reconsidered on clinical grounds.\n\n**Would be correct if** the current episode had been a clear-cut typical migraine aura, where the diagnosis of stroke itself would be in doubt."}'),
  ('PHA-0073', 'Pharmacology', 'Cardiovascular and renal drugs', 'Drugs in renal impairment', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with an eGFR of 25 mL/min and type 2 diabetes is reviewed. Which drug must be stopped because of the risk of lactic acidosis?', '["Gliclazide", "Insulin glargine", "Metformin", "Linagliptin", "Pioglitazone"]', 2, 2, '## Why metformin accumulates

Metformin is cleared unchanged by the kidney and inhibits mitochondrial respiration, promoting anaerobic glycolysis and lactate production.

```flow
eGFR falls
   -> metformin accumulates
   -> hepatic gluconeogenesis from lactate inhibited
   -> lactate production increased
   -> metformin-associated lactic acidosis
      (rare but with high mortality)
```

| eGFR (mL/min/1.73m2) | Metformin |
|---|---|
| above 45 | normal dose |
| 30 to 45 | reduce dose, review |
| below 30 | stop |
| Acute illness, dehydration, sepsis, contrast, surgery | suspend temporarily ("sick day rules") |

| Diabetes drug | Renal consideration |
|---|---|
| Metformin | stop below eGFR 30 |
| Sulphonylureas (gliclazide) | prolonged hypoglycaemia; gliclazide is preferred as it is hepatically metabolised, but use with care |
| Insulin | reduce dose; renal clearance of insulin falls |
| DPP-4 inhibitors | linagliptin needs no adjustment (biliary clearance); others do |
| SGLT2 inhibitors | less glucose-lowering effect at low eGFR but still renoprotective; check current thresholds |
| Pioglitazone | no renal adjustment; avoid in heart failure and bladder cancer history |

> **Key point:** Metformin must be suspended before iodinated contrast in significant renal impairment and around major surgery, and restarted only when renal function is confirmed stable. The clinical picture is a severe high anion gap metabolic acidosis with a raised lactate and a normal or low glucose.

## Managing the acidosis

Supportive care with fluids and haemodialysis, which clears both metformin and the lactate.', '{"0": "Gliclazide is hepatically metabolised and is in fact the preferred sulphonylurea in renal impairment, though hypoglycaemia risk rises; it does not cause lactic acidosis.\n\n**Would be correct if** the question had asked which drug causes prolonged hypoglycaemia in renal impairment, where glibenclamide is the worst offender.", "1": "Insulin needs dose reduction in renal impairment because its clearance falls, but it does not cause lactic acidosis and is often the safest option at low eGFR.\n\n**Would be correct if** the question had asked which treatment needs dose reduction to avoid hypoglycaemia as renal function declines.", "3": "Linagliptin is cleared mainly by the biliary route and needs no dose adjustment at any level of renal function; it does not cause lactic acidosis.\n\n**Would be correct if** the question had asked which oral agent requires no renal dose adjustment.", "4": "Pioglitazone needs no renal adjustment; its problems are fluid retention and heart failure, weight gain, fractures and a possible bladder cancer association.\n\n**Would be correct if** the patient had had heart failure, where pioglitazone is contraindicated."}'),
  ('PHA-0074', 'Pharmacology', 'Cardiovascular and renal drugs', 'Calcium channel blockers', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient taking verapamil for hypertension is given intravenous metoprolol for an arrhythmia and becomes profoundly bradycardic with hypotension. Which pharmacodynamic principle does this illustrate?', '["Competitive antagonism at the same receptor", "Pharmacokinetic antagonism from enzyme induction", "Chemical inactivation of one drug by the other", "Additive negative inotropic and negative chronotropic effects acting on the same physiological endpoints by different mechanisms", "Physiological antagonism, where two drugs oppose each other"]', 3, 3, '## Converging on the same endpoints

```flow
Verapamil blocks L-type calcium channels
   -> less Ca entry into SA and AV nodes -> slower rate and conduction
   -> less Ca in myocytes -> reduced contractility
Beta blocker blocks beta1 receptors
   -> less cyclic AMP -> less Ca entry -> slower rate
   -> reduced contractility
DIFFERENT mechanisms, SAME endpoints -> additive, sometimes synergistic
   -> profound bradycardia, AV block, asystole, cardiogenic shock
```

| Calcium channel blocker | Type | Main site |
|---|---|---|
| Verapamil | phenylalkylamine | heart (rate, conduction, contractility) |
| Diltiazem | benzothiazepine | intermediate |
| Amlodipine, nifedipine, felodipine | dihydropyridine | vascular smooth muscle; reflex tachycardia |

> **Key point:** Verapamil or diltiazem with a beta blocker is one of the most dangerous combinations in cardiology and is avoided, particularly intravenously. A dihydropyridine such as amlodipine is safe with a beta blocker, because its action is vascular and the reflex tachycardia it causes is actually offset by the beta blocker.

## Other verapamil points

Verapamil causes constipation (the commonest reason for stopping it), gum hyperplasia and raised digoxin levels. It is contraindicated in heart failure with reduced ejection fraction and in Wolff-Parkinson-White syndrome with pre-excited atrial fibrillation. Dihydropyridines cause ankle oedema, flushing and headache.', '{"0": "Competitive antagonism requires both drugs to bind the same receptor, which they do not; verapamil acts on a channel and metoprolol on a receptor.\n\n**Would be correct if** the drugs had been salbutamol and propranolol, which compete at the beta 2 receptor.", "1": "Enzyme induction is a pharmacokinetic effect that would reduce drug levels over days; here the effect is immediate and pharmacodynamic.\n\n**Would be correct if** the interaction had involved rifampicin reducing the level of another drug over a week.", "2": "Chemical inactivation means one drug destroys the other in solution, as protamine does to heparin; nothing of that kind occurs here.\n\n**Would be correct if** the pair had been heparin and protamine, or a metal and a chelating agent.", "4": "Physiological antagonism is two drugs with OPPOSING effects; these two reinforce each other, which is why the result is dangerous.\n\n**Would be correct if** the pair had been adrenaline and histamine in anaphylaxis, which oppose each other through different receptors."}'),
  ('PHA-0075', 'Pharmacology', 'Cardiovascular and renal drugs', 'Drugs affecting the renal tubule', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with lithium-induced nephrogenic diabetes insipidus passes 6 litres of dilute urine daily. Which drug paradoxically reduces the urine volume, and by what mechanism?', '["Desmopressin, because the collecting duct will respond normally to extra vasopressin", "Furosemide, because inhibiting the loop increases urine concentration", "Spironolactone, which blocks the vasopressin receptor directly", "Acetazolamide, which increases proximal water reabsorption", "Amiloride, which blocks the epithelial sodium channel through which lithium enters collecting duct cells"]', 0, 4, '## Why amiloride works here

Lithium enters principal cells of the collecting duct through the epithelial sodium channel (ENaC) on the apical membrane, and once inside it downregulates aquaporin 2.

```flow
Lithium enters principal cell via ENaC
   -> interferes with vasopressin signalling (via GSK-3beta)
   -> aquaporin 2 water channels downregulated
   -> collecting duct cannot reabsorb water
   -> nephrogenic diabetes insipidus
Amiloride blocks ENaC
   -> lithium cannot enter the cell
   -> aquaporin 2 expression recovers
   -> urine volume falls
   (and amiloride is potassium sparing, a useful bonus)
```

| Nephrogenic diabetes insipidus | Treatment |
|---|---|
| Lithium induced | stop lithium if possible; amiloride |
| Any cause | thiazide diuretic (paradoxical effect), low-salt and low-protein diet, NSAID (with caution) |
| Central diabetes insipidus | desmopressin (works, because the kidney is normal) |

> **Key point:** Thiazides also paradoxically reduce urine output in nephrogenic diabetes insipidus: they cause mild volume depletion, which increases proximal sodium and water reabsorption, so less fluid reaches the collecting duct. But with lithium a thiazide also raises the lithium level, so amiloride is preferred.

## Distinguishing the two forms

A water deprivation test followed by desmopressin separates them: central diabetes insipidus concentrates the urine after desmopressin, nephrogenic does not.', '{"0": "In NEPHROGENIC diabetes insipidus the collecting duct cannot respond to vasopressin, so desmopressin is ineffective; it is the treatment for the central form.\n\n**Would be correct if** the diabetes insipidus had been central, for instance after pituitary surgery or head injury.", "1": "Furosemide impairs the countercurrent mechanism and increases free water loss, which would worsen the polyuria.\n\n**Would be correct if** the patient had been fluid overloaded and needed diuresis, or had had hypercalcaemia needing saline and a loop diuretic.", "2": "Spironolactone blocks the mineralocorticoid receptor, not the vasopressin receptor, and does not prevent lithium entry through ENaC, which is amiloride''s specific action.\n\n**Would be correct if** the question had asked which drug blocks aldosterone in primary hyperaldosteronism.", "3": "Acetazolamide causes a diuresis with bicarbonate loss and a metabolic acidosis; it does not increase water reabsorption.\n\n**Would be correct if** the question had concerned altitude sickness, glaucoma, or correction of a metabolic alkalosis."}'),
  ('PHA-0076', 'Pharmacology', 'Cardiovascular and renal drugs', 'Direct oral anticoagulants', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with non-valvular atrial fibrillation and an eGFR of 55 mL/min is to start an anticoagulant. Which statement about direct oral anticoagulants compared with warfarin is correct?', '["They need no routine monitoring and cause less intracranial haemorrhage, but are contraindicated with mechanical heart valves and in antiphospholipid syndrome", "They require regular INR monitoring in the same way as warfarin", "They are the drugs of choice for mechanical heart valves", "They have no interactions, because they are not metabolised at all", "They can be reversed only by fresh frozen plasma"]', 0, 0, '## Comparing the two approaches

| Feature | Warfarin | DOACs (apixaban, rivaroxaban, edoxaban, dabigatran) |
|---|---|---|
| Target | vitamin K epoxide reductase (factors II, VII, IX, X) | factor Xa, or thrombin (dabigatran) |
| Monitoring | INR, frequently | none routinely; check renal function |
| Onset and offset | slow (days) | hours |
| Food interactions | vitamin K containing foods | none significant |
| Drug interactions | very many (CYP2C9, protein binding) | fewer: P-glycoprotein and CYP3A4 (rifampicin, carbamazepine, azoles, ritonavir) |
| Intracranial haemorrhage | higher | lower |
| Reversal | vitamin K + PCC | idarucizumab (dabigatran), andexanet alfa (anti-Xa), PCC |
| Renal clearance | minimal | substantial, especially dabigatran (80%) |

```flow
Where DOACs are CONTRAINDICATED or inferior:
   mechanical heart valve        -> warfarin
   moderate to severe mitral stenosis -> warfarin
   antiphospholipid syndrome (triple positive) -> warfarin
   severe renal impairment       -> dose or agent restricted
   pregnancy and breastfeeding   -> low molecular weight heparin
```

> **Key point:** Apixaban is the least renally cleared of the direct oral anticoagulants and is usually preferred when renal function is reduced; dabigatran is the most renally dependent and must be avoided at low eGFR.

## Dose reduction criteria

Apixaban is reduced for any two of: age 80 or over, weight 60 kg or less, creatinine 133 micromol/L or more. These numbers are frequently examined.', '{"1": "Direct oral anticoagulants have predictable kinetics and need no INR monitoring; the INR is unreliable with them and must not be used to judge their effect.\n\n**Would be correct if** the drug had been warfarin.", "2": "They are specifically contraindicated with mechanical valves, where trials showed more thromboembolism and more bleeding than with warfarin.\n\n**Would be correct if** the question had asked about non-valvular atrial fibrillation or venous thromboembolism, where they are first choice.", "3": "They do interact: P-glycoprotein and CYP3A4 inducers such as rifampicin and carbamazepine reduce their effect, and inhibitors such as azole antifungals and ritonavir increase bleeding risk.\n\n**Would be correct if** the question had asked which anticoagulant has fewer interactions than warfarin, which is true but is not the same as none.", "4": "Specific reversal agents exist: idarucizumab for dabigatran and andexanet alfa for the factor Xa inhibitors, with prothrombin complex concentrate as an alternative.\n\n**Would be correct if** no specific agent had been available and the question had asked what to use in that case."}'),
  ('PHA-0077', 'Pharmacology', 'Cardiovascular and renal drugs', 'Drugs for pulmonary hypertension', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient takes sildenafil for erectile dysfunction and, during an episode of chest pain, is given sublingual glyceryl trinitrate by a bystander. He collapses with a blood pressure of 60/30 mmHg. Which mechanism explains this?', '["Sildenafil blocks alpha 1 receptors, and nitrates add to this blockade", "Both drugs raise cyclic GMP, nitrates by generating nitric oxide and sildenafil by blocking its breakdown, producing profound vasodilatation", "Nitrates inhibit the metabolism of sildenafil, raising its plasma level", "Both drugs block calcium channels in vascular smooth muscle", "Sildenafil causes a reflex bradycardia that nitrates intensify"]', 1, 1, '## The convergent pathway

```flow
Nitrate -> nitric oxide
   -> soluble guanylate cyclase
   -> cyclic GMP RISES

Sildenafil blocks phosphodiesterase type 5
   -> cyclic GMP BREAKDOWN PREVENTED
   -> cyclic GMP rises further and stays high

Together:
   -> massive cyclic GMP accumulation
   -> protein kinase G -> smooth muscle relaxation
   -> profound, prolonged vasodilatation
   -> catastrophic hypotension, myocardial ischaemia, death
```

| Rule | Detail |
|---|---|
| Sildenafil, vardenafil | no nitrate within 24 hours |
| Tadalafil (long acting) | no nitrate within 48 hours |
| Any PDE5 inhibitor | absolutely contraindicated with any nitrate or nicorandil |

| PDE5 inhibitor uses | Note |
|---|---|
| Erectile dysfunction | - |
| Pulmonary arterial hypertension | sildenafil, tadalafil |
| Raynaud phenomenon | off-label |
| Benign prostatic hyperplasia | tadalafil |

> **Key point:** This is one of the few absolute drug contraindications in medicine. Every patient presenting with chest pain must be asked about phosphodiesterase inhibitor use before nitrates are given, and this question is frequently examined.

## Managing the hypotension

Lie the patient flat, give intravenous fluids, and use an alpha agonist such as phenylephrine or noradrenaline if needed; the effect may last many hours.', '{"0": "Sildenafil has no alpha blocking activity. It does, however, interact additively with alpha blockers such as tamsulosin, which is a separate caution requiring dose separation.\n\n**Would be correct if** the second drug had been doxazosin or tamsulosin, which do block alpha 1 receptors.", "2": "Nitrates do not inhibit sildenafil''s metabolism; the interaction is pharmacodynamic, acting on the same second messenger pathway. CYP3A4 inhibitors such as ritonavir and erythromycin do raise sildenafil levels.\n\n**Would be correct if** the second drug had been ritonavir or clarithromycin.", "3": "Neither drug blocks calcium channels; both act through the nitric oxide and cyclic GMP pathway.\n\n**Would be correct if** the drugs had been verapamil and amlodipine, which do act on calcium channels.", "4": "Nitrates cause a reflex TACHYCARDIA from the fall in blood pressure, not bradycardia, and the collapse here is from vasodilatation rather than a rate problem.\n\n**Would be correct if** the question had asked why nitrates are combined with a beta blocker in angina, which is to offset the reflex tachycardia."}'),
  ('PHA-0078', 'Pharmacology', 'Cardiovascular and renal drugs', 'Drugs in hyperkalaemia', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with acute kidney injury has a potassium of 7.1 mmol/L with peaked T waves and a widening QRS. Which treatment acts fastest to protect the heart, and which actually removes potassium from the body?', '["Insulin with glucose removes potassium from the body permanently", "Salbutamol nebuliser removes potassium through the lungs", "Calcium gluconate protects the myocardium within minutes; only dialysis, a potassium binder or a diuresis removes potassium from the body", "Sodium bicarbonate is the fastest myocardial protectant", "Calcium gluconate removes potassium by renal excretion"]', 2, 2, '## Three separate jobs

```flow
1. PROTECT the myocardium (minutes)
   Calcium gluconate 10 mL of 10%, or calcium chloride
   -> raises the threshold potential, restores the gradient
   -> does NOT change the potassium level at all
   -> lasts 30 to 60 min; repeat as needed

2. SHIFT potassium into cells (15 to 60 min)
   Insulin 10 units with 50 mL of 50% glucose -> stimulates Na/K ATPase
   Salbutamol nebulised 10 to 20 mg -> beta2 stimulation of Na/K ATPase
   Sodium bicarbonate if acidotic
   -> total body potassium UNCHANGED

3. REMOVE potassium from the body (hours)
   Haemodialysis (definitive and fastest removal)
   Potassium binders: sodium zirconium cyclosilicate, patiromer, calcium resonium
   Loop diuretic with fluids if the patient still passes urine
   Treat the cause: stop ACE inhibitors, ARBs, spironolactone, NSAIDs, trimethoprim
```

| Treatment | Onset | Removes potassium? |
|---|---|---|
| Calcium gluconate | 1 to 3 min | no |
| Insulin and glucose | 15 min | no |
| Salbutamol | 30 min | no |
| Bicarbonate | 30 min, if acidotic | no |
| Binders | hours | yes |
| Dialysis | immediate once started | yes |

> **Key point:** The commonest exam error is to believe insulin and glucose cures hyperkalaemia. It only shifts potassium into cells; without removal, the potassium rebounds as the insulin wears off, so glucose and potassium must be rechecked and a removal strategy planned.

## Watch for rebound hypoglycaemia

Insulin given with glucose causes hypoglycaemia in up to a fifth of patients, often one to two hours later, so glucose is monitored for at least 6 hours.', '{"0": "Insulin shifts potassium into cells; total body potassium is unchanged and the level rebounds as the insulin wears off.\n\n**Would be correct if** the question had asked which treatment lowers the measured serum potassium quickly without removing it.", "1": "Salbutamol drives potassium into cells through beta 2 stimulation of the Na/K ATPase; nothing is excreted through the lungs.\n\n**Would be correct if** the question had asked for a shifting agent that can be given when intravenous access is difficult.", "3": "Bicarbonate works over about 30 minutes and only when there is a metabolic acidosis; it is not the fastest myocardial protectant and it does not stabilise the membrane the way calcium does.\n\n**Would be correct if** the patient had had a severe metabolic acidosis as the dominant problem.", "4": "Calcium stabilises the myocardium but has no effect whatsoever on potassium excretion or on the measured level.\n\n**Would be correct if** the question had asked what protects the heart without changing the potassium, which is exactly calcium''s role."}'),
  ('PHA-0079', 'Pharmacology', 'Cardiovascular and renal drugs', 'Drugs and the kidney', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'An elderly patient on ramipril and furosemide for heart failure takes ibuprofen for knee pain and presents with an acute kidney injury. Which mechanism completes the so-called triple whammy?', '["The NSAID blocks prostaglandin-mediated afferent arteriolar dilatation, while the ACE inhibitor removes efferent constriction and the diuretic reduces renal perfusion", "The NSAID causes an acute interstitial nephritis, which is the only mechanism involved", "The NSAID precipitates crystals in the renal tubules", "The diuretic blocks tubular secretion of the NSAID, causing direct toxicity", "The ACE inhibitor causes rhabdomyolysis, and the NSAID worsens it"]', 0, 0, '## The three hits

```flow
Glomerular filtration depends on the pressure gradient across the capillary:
   AFFERENT arteriole dilated by prostaglandins  -> NSAID blocks this -> inflow falls
   EFFERENT arteriole constricted by angiotensin II -> ACE inhibitor blocks this -> pressure escapes
   Renal PERFUSION depends on volume -> diuretic reduces volume -> inflow falls further
All three at once -> intraglomerular pressure collapses -> acute kidney injury
```

| Hit | Drug | Mechanism |
|---|---|---|
| 1 | NSAID | afferent constriction (loss of vasodilator prostaglandins) |
| 2 | ACE inhibitor or ARB | efferent dilatation |
| 3 | Diuretic | volume depletion |

> **Key point:** The triple whammy is one of the commonest avoidable causes of drug-induced acute kidney injury, especially in older patients. NSAIDs should be avoided altogether in heart failure, chronic kidney disease and in anyone on an ACE inhibitor with a diuretic; paracetamol or topical treatment is used instead.

## Sick day rules

Patients on these drugs are told to suspend the ACE inhibitor, diuretic, metformin and NSAIDs during vomiting, diarrhoea or fever, and to restart when eating and drinking normally. NSAIDs also cause sodium and water retention, hypertension, hyperkalaemia and papillary necrosis with chronic use.', '{"1": "NSAIDs can cause interstitial nephritis, but that is a separate immune-mediated syndrome presenting over days to weeks with rash, fever and eosinophilia. Here the mechanism is haemodynamic and involves all three drugs.\n\n**Would be correct if** the patient had had fever, rash, eosinophilia and white cell casts after weeks of the drug.", "2": "Crystal nephropathy is caused by aciclovir, sulphonamides, methotrexate and indinavir, not by NSAIDs.\n\n**Would be correct if** the patient had received high-dose intravenous aciclovir or methotrexate without hydration and alkalinisation.", "3": "Furosemide does not block NSAID secretion, and NSAIDs are not directly tubulotoxic in this way; the interaction is haemodynamic.\n\n**Would be correct if** the drug pair had been probenecid and methotrexate, where tubular secretion really is blocked.", "4": "ACE inhibitors do not cause rhabdomyolysis; that is a statin and fibrate concern, and it is not the mechanism here.\n\n**Would be correct if** the patient had been on simvastatin with clarithromycin and had presented with muscle pain and a very high creatine kinase."}'),
  ('PHA-0080', 'Pharmacology', 'Cardiovascular and renal drugs', 'Drugs for gout and urate', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with gout on azathioprine for inflammatory bowel disease is started on allopurinol and develops profound pancytopenia. Which mechanism explains this, and what should have been done?', '["Allopurinol blocks xanthine oxidase, which normally inactivates 6-mercaptopurine, so the azathioprine dose must be cut to about a quarter or another urate drug used", "Allopurinol induces azathioprine metabolism, so a higher azathioprine dose was needed", "Allopurinol displaces azathioprine from albumin, which alone causes the toxicity", "Azathioprine blocks renal excretion of allopurinol, causing allopurinol toxicity", "The two drugs have no interaction and the pancytopenia is from the inflammatory bowel disease"]', 0, 0, '## The metabolic interaction

Azathioprine is converted to 6-mercaptopurine, which is then inactivated by two enzymes: xanthine oxidase and thiopurine methyltransferase.

```flow
Azathioprine -> 6-mercaptopurine
   -> inactivated by xanthine oxidase  <-- BLOCKED BY ALLOPURINOL
   -> inactivated by TPMT              (genetically variable)
   -> active 6-thioguanine nucleotides (therapeutic AND myelotoxic)

Allopurinol blocks xanthine oxidase
   -> far more 6-MP shunted to active nucleotides
   -> severe myelosuppression
```

| Action | Detail |
|---|---|
| Avoid the combination if possible | use another urate-lowering drug |
| If unavoidable | reduce azathioprine to 25% of the dose, with close blood count monitoring by a specialist |
| Febuxostat | also a xanthine oxidase inhibitor: the SAME interaction applies |
| Check TPMT activity before starting azathioprine | low activity means high toxicity risk |

> **Key point:** Allopurinol and febuxostat both inhibit xanthine oxidase, so neither escapes this interaction. Allopurinol is also the classic cause of a severe hypersensitivity syndrome, strongly linked to HLA-B*5801 in people of Han Chinese, Thai and Korean descent.

## Gout treatment principles

Treat the acute attack with an NSAID, colchicine or a corticosteroid; never start or stop allopurinol during an acute attack (start it 2 weeks later, with colchicine or NSAID cover for up to 6 months to prevent flares). Avoid aspirin, which raises urate at low doses, and thiazides.', '{"1": "Allopurinol inhibits rather than induces this pathway, so the azathioprine dose must be cut drastically, not raised.\n\n**Would be correct if** the added drug had been a genuine inducer of the relevant pathway, which allopurinol is not.", "2": "Protein displacement is not the mechanism and would not produce sustained severe myelosuppression on its own; the interaction is enzymatic.\n\n**Would be correct if** the question had asked about warfarin displacement by a sulphonamide combined with inhibited metabolism.", "3": "The direction is reversed: allopurinol blocks azathioprine''s inactivation, not the other way round, and allopurinol toxicity would present as a hypersensitivity rash rather than pancytopenia.\n\n**Would be correct if** the question had asked about allopurinol accumulation in renal impairment, where the allopurinol dose does need reducing.", "4": "The interaction is well established and dangerous, and the timing fits it exactly; attributing the pancytopenia to the underlying disease would miss a preventable serious harm.\n\n**Would be correct if** the pancytopenia had arisen years into stable monotherapy with an obvious alternative explanation."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pharmacology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHA-0061' AND 'PHA-0080';

INSERT INTO question_counters (prefix, n) VALUES ('PHA', 80) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 80);
