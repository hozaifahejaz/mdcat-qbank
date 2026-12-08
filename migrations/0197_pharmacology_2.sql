-- PGET Paper I and FCPS Part 1: Pharmacology, Autonomic drugs, 20 questions (PHA-0021 to PHA-0040).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0021', 'Pharmacology', 'Autonomic drugs', 'Cholinergic agonists', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A farm worker is brought in drowsy, with pinpoint pupils, copious salivation, wheeze, bradycardia and muscle fasciculations after spraying a pesticide. Which treatment addresses both the muscarinic and the nicotinic features?', '["Atropine alone in escalating doses until the pupils dilate", "Neostigmine to restore neuromuscular function", "Glycopyrrolate alone, because it does not enter the brain", "Physostigmine, which reverses the central features", "Atropine for the muscarinic features together with pralidoxime for the nicotinic features"]', 0, 4, '## Recognising the poisoning

This is organophosphate poisoning: an irreversible inhibitor of acetylcholinesterase, so acetylcholine accumulates at every cholinergic synapse.

| Receptor | Features | Mnemonic |
|---|---|---|
| Muscarinic | Diarrhoea, Urination, Miosis, Bronchorrhoea/Bradycardia, Emesis, Lacrimation, Salivation | DUMBELS |
| Nicotinic (neuromuscular) | fasciculations, weakness, paralysis, respiratory failure | "MTWtHF": Muscle cramps, Tachycardia, Weakness, Hypertension, Fasciculations |
| Central | agitation, confusion, seizures, coma | - |

```flow
Organophosphate binds cholinesterase
   -> enzyme phosphorylated
   -> "ageing" over hours makes the bond permanent
   -> acetylcholine floods all synapses
Atropine   -> blocks muscarinic receptors only
Pralidoxime -> reactivates the enzyme before ageing
              -> restores nicotinic (and all) function
```

> **Key point:** Atropine does nothing for the fasciculations and respiratory muscle weakness, because the neuromuscular junction is nicotinic. Pralidoxime (or obidoxime) must be given early, before the enzyme ages, and it is the only agent that treats the nicotinic features.

## Dosing in practice

Atropine is titrated against drying of secretions and clearing of the chest, not against pupil size or heart rate, and very large cumulative doses may be needed. Decontamination and airway support come first.', '{"0": "Atropine blocks only muscarinic receptors, so however much is given the fasciculations, weakness and respiratory muscle paralysis persist. Pupil dilatation is also the wrong endpoint for titration.\n\n**Would be correct if** the poisoning had been with a purely muscarinic agent, such as muscarine-containing mushrooms or pilocarpine overdose.", "1": "Neostigmine is itself an anticholinesterase and would add to the acetylcholine excess, making the poisoning far worse.\n\n**Would be correct if** the problem had been a myasthenic crisis or reversal of a non-depolarising neuromuscular blocker.", "2": "Glycopyrrolate is a quaternary antimuscarinic that does not cross the blood-brain barrier, so it cannot treat the central features such as seizures and coma, and like atropine it does nothing for nicotinic effects.\n\n**Would be correct if** the aim had been to dry secretions during anaesthesia while avoiding central effects.", "3": "Physostigmine is also an anticholinesterase and is contraindicated here; it is the antidote for antimuscarinic (anticholinergic) poisoning, which is the opposite syndrome.\n\n**Would be correct if** the patient had presented with dry skin, dilated pupils, retention and delirium after datura or tricyclic exposure."}'),
  ('PHA-0022', 'Pharmacology', 'Autonomic drugs', 'Antimuscarinic drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 68-year-old man with benign prostatic hyperplasia and early glaucoma is prescribed a drug for an overactive bladder and develops acute urinary retention and a painful red eye. Which drug class is responsible?', '["Alpha 1 blockers such as tamsulosin", "Antimuscarinics such as oxybutynin", "Beta 3 agonists such as mirabegron", "Loop diuretics such as furosemide", "5 alpha reductase inhibitors such as finasteride"]', 1, 1, '## The mechanism of harm

Antimuscarinics relax the detrusor, which is their therapeutic purpose, but the same receptor blockade causes trouble elsewhere.

```flow
Muscarinic blockade
   -> detrusor relaxes + internal sphincter tone unopposed -> retention
   -> ciliary muscle paralysed + pupil dilates
      -> iris crowds the trabecular meshwork
      -> acute angle closure glaucoma in a predisposed eye
   -> dry mouth, constipation, blurred vision, confusion in the elderly
```

| Antimuscarinic effect | Site | Clinical consequence |
|---|---|---|
| Mydriasis and cycloplegia | eye | blurred near vision, angle closure |
| Reduced secretions | glands | dry mouth, dry eyes |
| Reduced gut motility | GI tract | constipation, ileus |
| Detrusor relaxation | bladder | retention |
| Central blockade | brain | confusion, delirium (tertiary amines) |

> **Key point:** The classic contraindications to antimuscarinics are narrow-angle glaucoma, bladder outflow obstruction and significant cognitive impairment. In an elderly man with prostatism, mirabegron (a beta 3 agonist) is the safer choice for an overactive bladder.

## The toxic picture in overdose

"Hot as a hare, dry as a bone, red as a beet, blind as a bat, mad as a hatter" describes antimuscarinic toxicity; physostigmine is the antidote.', '{"0": "Alpha 1 blockers relax the prostatic and bladder neck smooth muscle and actively improve urinary flow in prostatism. They cause postural hypotension and intraoperative floppy iris syndrome, not retention or angle closure.\n\n**Would be correct if** the patient had presented with dizziness on standing or a first-dose collapse.", "2": "Mirabegron relaxes the detrusor through beta 3 receptors without antimuscarinic effects, and is chosen specifically to avoid retention and glaucoma. Its main problem is a rise in blood pressure.\n\n**Would be correct if** the patient had developed worsening hypertension or tachycardia.", "3": "Loop diuretics increase urine volume and can precipitate retention in severe obstruction, but they have no effect on the eye and would not cause a painful red eye.\n\n**Would be correct if** the question had asked about hypokalaemia, hypovolaemia, gout or ototoxicity.", "4": "Finasteride shrinks the prostate over months and relieves obstruction; its adverse effects are sexual dysfunction, gynaecomastia and a lowered PSA.\n\n**Would be correct if** the patient had complained of loss of libido or breast tenderness."}'),
  ('PHA-0023', 'Pharmacology', 'Autonomic drugs', 'Adrenergic agonists', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient in anaphylaxis is given intramuscular adrenaline. Which combination of receptor actions accounts for its effectiveness in this setting?', '["Pure alpha 1 vasoconstriction, which alone reverses the airway obstruction", "Alpha 1 vasoconstriction with beta 2 bronchodilation and mast cell stabilisation, plus beta 1 inotropy", "Beta 2 stimulation only, since the problem is entirely bronchospasm", "Beta blockade, which prevents further mediator release", "Muscarinic blockade, which dries secretions and opens the airway"]', 1, 1, '## Why adrenaline and nothing else

Anaphylaxis combines vasodilatation with capillary leak, bronchospasm and myocardial depression. Adrenaline is the only drug that addresses all of them at once.

| Receptor | Action | Problem reversed |
|---|---|---|
| Alpha 1 | vasoconstriction, reduced mucosal oedema | hypotension, airway and laryngeal swelling |
| Beta 1 | increased rate and contractility | reduced cardiac output |
| Beta 2 | bronchodilation, reduced mast cell mediator release | bronchospasm, ongoing degranulation |

```flow
IM adrenaline 0.5 mg (1 in 1000) anterolateral thigh
   -> repeat every 5 min if needed
   -> fluid bolus for persisting hypotension
   -> then chlorphenamine and hydrocortisone (adjuncts only)
```

> **Key point:** Adrenaline is given intramuscularly into the anterolateral thigh, not subcutaneously (absorption too slow) and not intravenously outside expert hands with monitoring (risk of arrhythmia and hypertensive crisis). Antihistamines and steroids do not treat the acute event.

## A relevant pitfall

Patients on beta blockers may respond poorly to adrenaline, with unopposed alpha effects; glucagon is the recognised alternative inotrope in that setting.', '{"0": "Alpha 1 stimulation alone raises blood pressure and reduces mucosal oedema but does nothing for bronchospasm or cardiac output; this is the limitation of pure vasopressors such as phenylephrine.\n\n**Would be correct if** the drug had been phenylephrine or noradrenaline used for septic vasodilatation.", "2": "Anaphylaxis is far more than bronchospasm: the dominant killers are distributive shock and laryngeal oedema, neither of which a selective beta 2 agonist treats.\n\n**Would be correct if** the patient had an isolated asthma exacerbation, where salbutamol is the correct choice.", "3": "Beta blockade would worsen bronchospasm and cardiac output and is precisely what makes anaphylaxis harder to treat.\n\n**Would be correct if** the question had asked which concurrent medication makes anaphylaxis more severe and more resistant to treatment.", "4": "Antimuscarinics have a minor role in some airway disease but do not reverse vasodilatation, capillary leak or mediator release.\n\n**Would be correct if** the question had concerned ipratropium as an add-on in acute severe asthma or COPD."}'),
  ('PHA-0024', 'Pharmacology', 'Autonomic drugs', 'Beta blockers', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 58-year-old man with stable angina, type 2 diabetes on insulin and mild asthma needs a beta blocker after a myocardial infarction. Which agent and caution is most appropriate?', '["Propranolol, because non-selective blockade gives better cardiac protection", "A cardioselective agent such as bisoprolol, with warning that it may mask hypoglycaemia awareness", "No beta blocker at all, as asthma is an absolute contraindication to every agent", "Sotalol, because its potassium channel action adds antianginal benefit", "Labetalol, because combined alpha and beta blockade is safest in asthma"]', 1, 1, '## Choosing the agent

Beta 1 selectivity matters when the lungs, the pancreas or the peripheral circulation are at risk.

| Agent | Selectivity | Note |
|---|---|---|
| Bisoprolol, metoprolol, atenolol | beta 1 selective | preferred in asthma, diabetes, peripheral vascular disease |
| Propranolol, timolol, nadolol | non-selective | avoid in asthma; propranolol used in thyrotoxicosis, tremor, migraine, variceal prophylaxis |
| Carvedilol, labetalol | non-selective + alpha 1 block | heart failure (carvedilol), pregnancy (labetalol) |
| Sotalol | non-selective + class III | antiarrhythmic; QT prolongation |
| Nebivolol | beta 1 + nitric oxide release | vasodilating |

```flow
Beta 2 blockade in the diabetic patient
   -> blunts tremor, palpitations and anxiety of hypoglycaemia
   -> sweating is preserved (cholinergic)
   -> impairs hepatic glycogenolysis
   -> slower recovery from hypoglycaemia
```

> **Key point:** After myocardial infarction the mortality benefit of beta blockade is large, so mild or well-controlled asthma is a relative, not absolute, contraindication. A cardioselective agent is started at a low dose with monitoring, and the patient is warned that sweating may be the only remaining warning of a low glucose.

## Other key cautions

Beta blockers are avoided in severe bradycardia or high-grade AV block, decompensated heart failure, and together with verapamil or diltiazem, which can cause profound bradycardia and asystole.', '{"0": "Propranolol is non-selective and blocks beta 2 receptors in the airway, risking a severe asthma attack; there is no evidence it protects the heart better than a cardioselective agent.\n\n**Would be correct if** the indication had been thyrotoxicosis, essential tremor, performance anxiety or prophylaxis of variceal bleeding.", "2": "Withholding a beta blocker after infarction costs lives. Only severe or brittle asthma is an absolute contraindication; mild disease permits a cautious cardioselective agent.\n\n**Would be correct if** the patient had had severe, poorly controlled asthma with previous intubation.", "3": "Sotalol is a non-selective beta blocker with class III activity used for arrhythmia; it prolongs the QT interval, risks torsades, and is not an antianginal of choice, nor is it safe in asthma.\n\n**Would be correct if** the patient had needed maintenance of sinus rhythm in atrial fibrillation with a normal QT and no asthma.", "4": "Labetalol is non-selective at beta receptors and so is not preferred in asthma; its place is hypertension in pregnancy and hypertensive emergencies.\n\n**Would be correct if** the patient had been a pregnant woman with hypertension."}'),
  ('PHA-0025', 'Pharmacology', 'Autonomic drugs', 'Alpha blockers', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'An elderly man started on doxazosin for hypertension and prostatism collapses on standing an hour after the first dose. Which measure best prevents this problem?', '["Give a double dose on the first day to establish a steady state quickly", "Switch immediately to an alpha 2 agonist such as clonidine", "Give the first dose with a loop diuretic to offset the vasodilatation", "Advise a high salt intake to blunt the response permanently", "Give the first dose at bedtime and start with the lowest dose, titrating upwards slowly"]', 0, 4, '## The first-dose phenomenon

Alpha 1 blockade removes sympathetic vasoconstrictor tone in the venous and arteriolar beds. On standing, the normal reflex vasoconstriction cannot occur, so blood pressure falls sharply.

```flow
First dose of doxazosin
   -> arteriolar + venous dilatation
   -> on standing, venous return falls
   -> baroreflex vasoconstriction blocked
   -> syncope ("first-dose effect")
```

| Alpha blocker | Selectivity | Main use |
|---|---|---|
| Prazosin, doxazosin, terazosin | alpha 1 | hypertension, BPH, nightmares in PTSD (prazosin) |
| Tamsulosin, alfuzosin, silodosin | alpha 1A (prostate selective) | BPH, less hypotension |
| Phentolamine | alpha 1 and 2, reversible | phaeochromocytoma crisis, extravasation of noradrenaline |
| Phenoxybenzamine | alpha 1 and 2, irreversible | preoperative phaeochromocytoma |

> **Key point:** Alpha blockers are started at the lowest dose, at bedtime, with slow upward titration. Patients are warned to rise slowly, particularly if they are also on a diuretic, a nitrate or a phosphodiesterase 5 inhibitor.

## One more hazard to remember

Intraoperative floppy iris syndrome complicates cataract surgery in patients on tamsulosin, so the ophthalmologist must be told before the operation.', '{"0": "Doubling the dose intensifies the vasodilatation and makes syncope far more likely; alpha blockers always need low-dose initiation.\n\n**Would be correct if** the drug had been one needing a loading dose to fill a large volume of distribution, such as digoxin, which is a quite different situation.", "1": "Clonidine is a central alpha 2 agonist that also lowers blood pressure and causes sedation, dry mouth and rebound hypertension on withdrawal; it does nothing for prostatism and is not a first-line substitute.\n\n**Would be correct if** the indication had been resistant hypertension, menopausal flushing or opioid withdrawal.", "2": "Adding a diuretic compounds the problem: volume depletion worsens postural hypotension rather than offsetting it.\n\n**Would be correct if** the question had asked which combination most increases the risk of a first-dose collapse.", "3": "A high salt intake raises blood pressure and defeats the purpose of antihypertensive treatment; it is advised only in specific autonomic failure syndromes, not here.\n\n**Would be correct if** the patient had had primary autonomic failure with disabling orthostatic hypotension and no hypertension."}'),
  ('PHA-0026', 'Pharmacology', 'Autonomic drugs', 'Neuromuscular blockers', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'During a rapid sequence induction a patient given suxamethonium develops masseter spasm, a rising end-tidal carbon dioxide, tachycardia and a temperature of 40 degrees. Which treatment is specific?', '["Dantrolene, which blocks calcium release from the sarcoplasmic reticulum", "Neostigmine with glycopyrrolate to reverse the block", "Sugammadex to encapsulate the relaxant", "Calcium gluconate to stabilise the muscle membrane", "Intravenous magnesium to relax the skeletal muscle"]', 0, 0, '## The diagnosis

This is malignant hyperthermia, an autosomal dominant disorder of the ryanodine receptor (RYR1), triggered by suxamethonium and by volatile anaesthetics.

```flow
Trigger agent
   -> RYR1 opens uncontrollably
   -> massive calcium release from sarcoplasmic reticulum
   -> sustained muscle contraction + ATP consumption
   -> heat, CO2 production, lactic acidosis
   -> rhabdomyolysis, hyperkalaemia, myoglobinuric renal failure, DIC
```

Dantrolene blocks the RYR1 channel and is the only specific treatment: 2.5 mg/kg intravenously, repeated to a total of up to 10 mg/kg.

| Step | Action |
|---|---|
| 1 | stop the trigger, change circuit, 100% oxygen, hyperventilate |
| 2 | dantrolene 2.5 mg/kg, repeat as needed |
| 3 | active cooling |
| 4 | treat hyperkalaemia, acidosis and arrhythmia |
| 5 | monitor creatine kinase, myoglobin, coagulation, urine output |

> **Key point:** Masseter spasm with a rising end-tidal carbon dioxide is the earliest and most reliable warning. The rise in temperature is a late sign, so waiting for it costs lives.

## Suxamethonium''s other hazards

Hyperkalaemia (dangerous in burns, crush injury, spinal cord injury and prolonged immobility), raised intraocular and intragastric pressure, bradycardia in children with repeat dosing, prolonged apnoea in pseudocholinesterase deficiency, and postoperative myalgia.', '{"1": "Neostigmine reverses non-depolarising blockade; it has no effect on malignant hyperthermia and will worsen depolarising blockade from suxamethonium.\n\n**Would be correct if** the problem had been residual paralysis after vecuronium or atracurium.", "2": "Sugammadex encapsulates steroidal non-depolarising relaxants (rocuronium, vecuronium). It does not bind suxamethonium and does nothing for the ryanodine receptor.\n\n**Would be correct if** rocuronium had been used and immediate reversal of deep blockade were needed.", "3": "Calcium is exactly the wrong move: the pathology is excess cytosolic calcium. Calcium is given in hyperkalaemic cardiac toxicity or hypocalcaemia, which are separate problems (though hyperkalaemia may complicate this case).\n\n**Would be correct if** the electrocardiogram had shown hyperkalaemic changes needing immediate myocardial protection, as an adjunct alongside dantrolene.", "4": "Magnesium potentiates neuromuscular blockade and is useful in eclampsia and torsades, but it does not close the ryanodine receptor or halt the hypermetabolic state.\n\n**Would be correct if** the patient had had eclamptic seizures or torsades de pointes."}'),
  ('PHA-0027', 'Pharmacology', 'Autonomic drugs', 'Autonomic physiology and pharmacology', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with an acute severe asthma attack is given nebulised ipratropium in addition to salbutamol. Which receptor action explains the added benefit?', '["Stimulation of beta 2 receptors on bronchial smooth muscle", "Blockade of muscarinic M3 receptors, reducing vagally mediated bronchoconstriction and mucus secretion", "Blockade of beta 1 receptors on the heart to reduce tachycardia", "Stimulation of alpha 1 receptors, shrinking the bronchial mucosa", "Blockade of leukotriene receptors on airway smooth muscle"]', 1, 1, '## The two complementary pathways

Airway calibre is set by opposing autonomic influences.

| Pathway | Receptor | Effect on airway |
|---|---|---|
| Sympathetic (circulating adrenaline) | beta 2 | bronchodilation, reduced mediator release |
| Parasympathetic (vagus) | muscarinic M3 | bronchoconstriction, increased mucus |

```flow
Salbutamol  -> beta 2 agonist -> active relaxation
Ipratropium -> M3 antagonist  -> removes vagal constrictor tone
Together    -> greater and longer bronchodilation than either alone
```

> **Key point:** Ipratropium is a quaternary ammonium compound, so it is poorly absorbed from the airway and has few systemic antimuscarinic effects. This is why it is safe even in men with prostatism, unlike oral antimuscarinics.

## Where each drug leads

In acute severe asthma, ipratropium is added to salbutamol. In COPD, long-acting muscarinic antagonists (tiotropium, glycopyrronium) are a cornerstone of maintenance treatment, because vagal tone is the main reversible component in that disease.', '{"0": "That is the action of salbutamol, which was already given; ipratropium has no beta agonist activity.\n\n**Would be correct if** the question had asked how salbutamol or formoterol produces bronchodilation.", "2": "Beta 1 blockade would reduce heart rate but has no bronchodilator effect, and beta blockers are hazardous in asthma.\n\n**Would be correct if** the question had asked about controlling rate in atrial fibrillation.", "3": "Alpha 1 agonists reduce nasal mucosal swelling, which is why they are used as decongestants, but they are not bronchodilators and are not given by nebuliser in asthma.\n\n**Would be correct if** the question had concerned xylometazoline or pseudoephedrine for nasal congestion.", "4": "Leukotriene receptor blockade is the action of montelukast and zafirlukast, which are oral maintenance drugs with no role in the acute attack.\n\n**Would be correct if** the question had asked about add-on preventive therapy in exercise-induced or aspirin-sensitive asthma."}'),
  ('PHA-0028', 'Pharmacology', 'Autonomic drugs', 'Sympathomimetics in shock', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient in septic shock remains hypotensive with a mean arterial pressure of 55 mmHg despite adequate fluid resuscitation. Which vasopressor is first choice and why?', '["Dopamine, because it selectively improves renal perfusion at low doses", "Adrenaline, because beta 2 vasodilatation improves tissue perfusion", "Dobutamine, because it is the most powerful vasoconstrictor available", "Phenylephrine, because beta 1 stimulation supports the failing myocardium", "Noradrenaline, because potent alpha 1 vasoconstriction raises systemic vascular resistance with little tachycardia"]', 0, 4, '## Matching the drug to the haemodynamics

Septic shock is a distributive (vasodilated) state with a low systemic vascular resistance and a usually high cardiac output. The deficit is tone, so the drug needed is a vasoconstrictor.

| Drug | Main receptors | Haemodynamic effect | Place |
|---|---|---|---|
| Noradrenaline | alpha 1 >> beta 1 | marked rise in SVR, modest inotropy | first line in septic shock |
| Adrenaline | alpha 1, beta 1, beta 2 | inotropy + vasoconstriction, lactate rise | anaphylaxis, cardiac arrest, second line in sepsis |
| Dobutamine | beta 1 > beta 2 | inotropy with mild vasodilatation | cardiogenic shock with low output |
| Dopamine | dose dependent D, beta, alpha | arrhythmogenic | largely abandoned |
| Phenylephrine | alpha 1 only | pure vasoconstriction, reflex bradycardia | spinal anaesthesia hypotension |
| Vasopressin | V1 | vasoconstriction independent of adrenoceptors | added to spare noradrenaline |

```flow
Septic shock
   -> fluids first (30 mL/kg crystalloid)
   -> still MAP under 65 -> noradrenaline, target MAP 65
   -> still inadequate -> add vasopressin
   -> low cardiac output as well -> add dobutamine
   -> consider hydrocortisone in refractory shock
```

> **Key point:** "Renal dose" dopamine is obsolete. Trials showed no protection of renal function and more arrhythmia and mortality than noradrenaline.', '{"0": "Low-dose dopamine for renal protection has been disproved; dopamine causes more arrhythmias and worse outcomes than noradrenaline in septic shock.\n\n**Would be correct if** the question had asked which practice has been abandoned on the basis of trial evidence.", "1": "Adrenaline is effective but is second line in sepsis: beta 2 vasodilatation can lower resistance further, and it raises lactate and glucose, which confuses monitoring.\n\n**Would be correct if** the setting had been anaphylaxis or cardiac arrest, where adrenaline is first choice.", "2": "Dobutamine is predominantly an inotrope and a mild vasodilator; given alone in a vasodilated patient it can lower blood pressure further.\n\n**Would be correct if** the patient had had cardiogenic shock with a low cardiac output and adequate filling.", "3": "Phenylephrine is a pure alpha 1 agonist with no beta 1 activity, so it does not support the myocardium and causes reflex bradycardia.\n\n**Would be correct if** the hypotension had followed spinal or epidural anaesthesia in a patient with a tachycardia."}'),
  ('PHA-0029', 'Pharmacology', 'Autonomic drugs', 'Drugs acting on the eye', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with primary open angle glaucoma is prescribed timolol eye drops and develops wheeze and bradycardia. Which measure reduces systemic absorption of topical eye drops?', '["Punctal occlusion with eyelid closure for a few minutes after instillation", "Instilling several drops in quick succession to saturate the cornea", "Rubbing the eyelids vigorously after the drop", "Warming the drops before use", "Instilling the drop directly onto the cornea rather than the conjunctival sac"]', 0, 0, '## How eye drops reach the circulation

The conjunctival sac holds only about 7 to 10 microlitres but a drop is 25 to 50 microlitres. The excess drains through the nasolacrimal duct onto the highly vascular nasal mucosa, which absorbs the drug directly into the systemic circulation, bypassing the liver entirely.

```flow
Eye drop
   -> excess spills into lacrimal punctum
   -> nasolacrimal duct
   -> nasal mucosa
   -> systemic circulation (no first-pass metabolism)
   -> beta blockade in the lungs and heart
```

| Technique | Effect |
|---|---|
| Press the inner canthus (punctal occlusion) 2 to 3 min | blocks drainage, cuts systemic absorption substantially |
| Close the eyelids gently 2 to 3 min | reduces blinking and pumping of tears into the duct |
| Wait 5 min between different drops | prevents washout of the first drug |
| One drop only | a second drop mostly overflows |

> **Key point:** Topical timolol is absorbed enough to cause fatal bronchospasm in asthmatics and significant bradycardia and heart block in the elderly. A non-selective beta blocker in any form is contraindicated in asthma, drops included.

## Safer alternatives in glaucoma

Prostaglandin analogues (latanoprost) are usually first choice and cause iris darkening and lash growth rather than systemic effects; alternatives include topical carbonic anhydrase inhibitors (dorzolamide) and alpha 2 agonists (brimonidine).', '{"1": "Extra drops simply overflow and increase the amount available for nasolacrimal absorption, raising systemic exposure rather than lowering it.\n\n**Would be correct if** the aim had been to deliberately maximise ocular surface contact, which it is not, since the sac cannot hold more than one drop.", "2": "Rubbing the lids pumps tears into the lacrimal drainage system and increases systemic absorption, as well as risking corneal abrasion.\n\n**Would be correct if** the question had asked which action increases systemic absorption.", "3": "Warming improves comfort but has no useful effect on systemic absorption.\n\n**Would be correct if** the question had asked how to reduce stinging on instillation.", "4": "Drops are placed in the lower conjunctival sac, not on the cornea, which is uncomfortable and triggers reflex blinking and tearing that flush the drug into the duct.\n\n**Would be correct if** the question had asked about the correct site for instillation, where the sac is the right answer and the cornea the wrong one."}'),
  ('PHA-0030', 'Pharmacology', 'Autonomic drugs', 'Autonomic drugs in anaesthesia', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'At the end of an operation a patient paralysed with rocuronium is given neostigmine. Why is glycopyrrolate or atropine given at the same time?', '["To potentiate the reversal of the neuromuscular block at the nicotinic receptor", "To prevent malignant hyperthermia triggered by neostigmine", "To block the muscarinic effects of the accumulated acetylcholine, particularly bradycardia and secretions", "To prolong the action of the neuromuscular blocker so that the airway stays protected", "To reverse the sedative effect of the volatile anaesthetic"]', 2, 2, '## The problem with reversal

Neostigmine inhibits acetylcholinesterase, so acetylcholine accumulates everywhere, not only at the neuromuscular junction.

```flow
Neostigmine
   -> acetylcholine rises at nicotinic NMJ -> outcompetes rocuronium -> reversal (wanted)
   -> acetylcholine also rises at muscarinic receptors
      -> bradycardia, even asystole
      -> bronchospasm and secretions
      -> salivation, nausea, gut hypermotility
      (all unwanted)
Antimuscarinic given with it blocks only the muscarinic arm
```

| Antimuscarinic | Onset | Crosses blood-brain barrier? | Usual pairing |
|---|---|---|---|
| Glycopyrrolate | slower, matches neostigmine | no (quaternary) | neostigmine |
| Atropine | rapid | yes (tertiary) | edrophonium, or when immediate effect needed |

> **Key point:** Glycopyrrolate is generally preferred with neostigmine because their time courses match and it does not cause central confusion, which matters particularly in the elderly.

## The modern alternative

Sugammadex encapsulates rocuronium or vecuronium directly, needs no anticholinesterase and therefore needs no antimuscarinic cover.', '{"0": "Antimuscarinics have no action at the nicotinic neuromuscular junction, so they neither help nor hinder the reversal itself.\n\n**Would be correct if** the agent had acted at the nicotinic receptor, which an antimuscarinic by definition does not.", "1": "Neostigmine is not a malignant hyperthermia trigger; the triggers are suxamethonium and volatile anaesthetics, and the treatment is dantrolene.\n\n**Would be correct if** the question had concerned the choice of a trigger-free anaesthetic in a susceptible patient.", "3": "The whole purpose of giving neostigmine is to end the block, not prolong it, and antimuscarinics do not alter the block''s duration.\n\n**Would be correct if** the question had asked why magnesium or an aminoglycoside can prolong neuromuscular blockade.", "4": "Antimuscarinics do not reverse volatile anaesthesia; emergence depends on exhalation of the agent. Central antimuscarinic effects can in fact cause postoperative delirium.\n\n**Would be correct if** the question had asked about flumazenil for benzodiazepine sedation or naloxone for opioid sedation."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0031', 'Pharmacology', 'Autonomic drugs', 'Cholinesterase inhibitors in myasthenia', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with myasthenia gravis on pyridostigmine becomes acutely weak with sweating, salivation, abdominal cramps and small pupils. Which assessment best distinguishes the two possible causes of the weakness?', '["The presence of ptosis, which occurs only in myasthenic crisis", "A rise in acetylcholine receptor antibody titre measured urgently", "The response to intravenous immunoglobulin given as a trial", "The presence of muscarinic excess, which points to cholinergic crisis rather than myasthenic crisis", "The finding of a thymoma on chest imaging"]', 3, 3, '## Two crises, opposite causes

| Feature | Myasthenic crisis (too little drug) | Cholinergic crisis (too much drug) |
|---|---|---|
| Pupils | normal or dilated | small (miosis) |
| Secretions | normal | salivation, lacrimation, bronchorrhoea |
| Gut | normal | cramps, diarrhoea |
| Heart rate | normal or raised | bradycardia |
| Skin | normal | sweating |
| Fasciculations | absent | present |
| Treatment | more anticholinesterase, immunoglobulin or plasma exchange | stop the drug, give atropine, support ventilation |

```flow
Weakness in a treated myasthenic
   -> look for muscarinic excess (DUMBELS)
   -> present    -> cholinergic crisis -> STOP pyridostigmine, atropine
   -> absent     -> myasthenic crisis  -> escalate treatment
Both can need intubation: watch forced vital capacity
```

> **Key point:** Both crises cause weakness and respiratory failure, so the distinction rests on the muscarinic features, not on the weakness itself. The edrophonium (Tensilon) test was historically used but is now largely abandoned because it can precipitate severe bradycardia.

## Drugs that worsen myasthenia

Aminoglycosides, macrolides, fluoroquinolones, beta blockers, magnesium, phenytoin, penicillamine and quinine can all precipitate a myasthenic crisis and must be avoided.', '{"0": "Ptosis occurs in both crises, because both produce weakness of the same muscles; it has no discriminating value.\n\n**Would be correct if** the question had asked which sign is typical of myasthenia in general, rather than which distinguishes the two crises.", "1": "Antibody titres do not change over hours and do not correlate well with disease activity, so they cannot guide an emergency decision.\n\n**Would be correct if** the question had concerned the initial diagnosis of myasthenia gravis rather than the cause of an acute deterioration.", "2": "Immunoglobulin takes days to act and would be dangerous to use as a diagnostic trial while the airway is at risk; it is a treatment for myasthenic crisis once that diagnosis is made.\n\n**Would be correct if** the question had asked how to treat a confirmed myasthenic crisis.", "4": "A thymoma is present in about 10 to 15% of patients with myasthenia and is relevant to long-term management, but it tells you nothing about which crisis is occurring now.\n\n**Would be correct if** the question had asked which patients should be considered for thymectomy."}'),
  ('PHA-0032', 'Pharmacology', 'Autonomic drugs', 'Antimuscarinic therapeutics', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with Parkinson disease develops drooling and a coarse tremor that is worst at rest. A low dose of trihexyphenidyl is considered. In which patient should this be avoided?', '["A young patient with tremor-predominant disease and intact cognition", "A patient troubled mainly by excessive salivation", "An elderly patient with cognitive impairment, in whom central antimuscarinic effects cause confusion", "A patient who has not yet started levodopa", "A patient with coexisting constipation controlled by laxatives"]', 2, 2, '## Why antimuscarinics in Parkinson disease

Striatal dopamine loss leaves cholinergic interneurons relatively overactive. Blocking muscarinic receptors restores the balance and helps tremor and drooling in particular, far more than rigidity or bradykinesia.

```flow
Dopamine falls
   -> relative cholinergic excess in striatum
   -> tremor, drooling
Antimuscarinic restores the balance
   BUT central muscarinic blockade
   -> confusion, hallucinations, memory impairment
   -> worst in the elderly and in those with any cognitive decline
```

| Patient | Suitability |
|---|---|
| Young, tremor-predominant, cognitively intact | reasonable option |
| Elderly, any cognitive impairment | avoid: high risk of delirium |
| Glaucoma, prostatism, severe constipation | avoid or use with great care |

> **Key point:** Antimuscarinics are among the drugs most strongly associated with anticholinergic burden and delirium in older people. Their use in Parkinson disease is now largely restricted to younger patients with troublesome tremor.

## Related point on drug-induced disease

Antimuscarinics are also used for drug-induced parkinsonism and acute dystonic reactions from antipsychotics or metoclopramide, where procyclidine or benztropine given intravenously works within minutes.', '{"0": "This is the group in whom the drug is most appropriate, since tremor responds and the cognitive risk is lowest.\n\n**Would be correct if** the question had asked who is the best candidate rather than who should avoid it.", "1": "Drooling responds well to antimuscarinic treatment; it is one of the specific indications.\n\n**Would be correct if** the drooling had been severe enough to need a different approach such as a glycopyrrolate preparation or botulinum toxin to the salivary glands.", "3": "Not yet being on levodopa is no contraindication; antimuscarinics can be used early in selected patients and were in fact the only treatment available before levodopa existed.\n\n**Would be correct if** the question had asked which patients should start levodopa first, where older patients with disabling symptoms would be the answer.", "4": "Constipation is a caution rather than an absolute bar, and well-controlled constipation would not by itself outweigh the benefit; cognitive risk is the far more serious concern.\n\n**Would be correct if** the patient had had a history of ileus or severe refractory constipation."}'),
  ('PHA-0033', 'Pharmacology', 'Autonomic drugs', 'Nicotinic pharmacology', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient wishes to stop smoking and is offered varenicline. Which mechanism explains how it both reduces craving and blunts the reward of smoking?', '["Full agonism at the alpha 4 beta 2 nicotinic receptor, replacing nicotine entirely", "Irreversible blockade of the nicotinic receptor, abolishing all nicotine effect", "Partial agonism at the alpha 4 beta 2 nicotinic receptor, giving modest dopamine release while blocking nicotine''s full effect", "Inhibition of monoamine oxidase, raising brain dopamine levels", "Blockade of dopamine reuptake in the nucleus accumbens"]', 2, 2, '## Partial agonism put to work

Varenicline is the clearest clinical example of partial agonism solving two problems at once.

```flow
Varenicline binds alpha4beta2 nicotinic receptor
   -> partial activation
      -> some dopamine release in nucleus accumbens
      -> craving and withdrawal reduced
   -> occupies the receptor
      -> nicotine from a cigarette cannot produce its full effect
      -> smoking feels unrewarding
```

| Agent | Mechanism | Note |
|---|---|---|
| Varenicline | alpha4beta2 partial agonist | most effective single agent; neuropsychiatric monitoring advised |
| Nicotine replacement | full agonist, lower peak | patch plus a short-acting form works best |
| Bupropion | noradrenaline and dopamine reuptake inhibition | lowers seizure threshold |
| Cytisine | partial agonist, plant derived | cheaper alternative |

> **Key point:** A partial agonist behaves as an agonist when no full agonist is present (relieving withdrawal) and as an antagonist when one is (blocking the cigarette). The same logic explains buprenorphine in opioid dependence.

## Practical use

Varenicline is started a week before the quit date and continued for 12 weeks. Nausea is the commonest adverse effect, and vivid dreams and sleep disturbance are frequent.', '{"0": "A full agonist would reproduce nicotine''s effect in full and would not blunt the reward of a cigarette; that describes nicotine replacement, which is less effective.\n\n**Would be correct if** the drug had been a nicotine patch, gum or lozenge.", "1": "Irreversible blockade would abolish craving relief as well as reward, producing severe withdrawal, and no such agent is used for smoking cessation.\n\n**Would be correct if** the question had concerned phenoxybenzamine at alpha receptors, which is the classic irreversible antagonist.", "3": "Monoamine oxidase inhibition is not varenicline''s mechanism, though tobacco smoke itself contains weak MAO inhibitors.\n\n**Would be correct if** the drug had been selegiline, phenelzine or moclobemide.", "4": "Dopamine and noradrenaline reuptake inhibition is the mechanism of bupropion, a different cessation aid.\n\n**Would be correct if** the drug had been bupropion, which also carries a seizure risk and is avoided in eating disorders."}'),
  ('PHA-0034', 'Pharmacology', 'Autonomic drugs', 'Drugs for bradycardia', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with an inferior myocardial infarction has a heart rate of 38 beats per minute with hypotension and confusion. Which drug is given first?', '["Adenosine 6 mg as a rapid bolus", "Metoprolol 5 mg intravenously", "Digoxin 500 micrograms intravenously", "Atropine 500 micrograms intravenously, repeated to a maximum of 3 mg", "Verapamil 5 mg intravenously"]', 3, 3, '## Treating symptomatic bradycardia

Inferior infarction often involves the right coronary artery, which supplies the sinoatrial node in most people and the atrioventricular node in about 90%. Increased vagal tone and nodal ischaemia produce bradycardia.

```flow
Bradycardia with adverse signs
 (shock, syncope, myocardial ischaemia, heart failure)
   -> atropine 500 mcg IV
   -> repeat every 3 to 5 min to a maximum of 3 mg
   -> no response -> isoprenaline or adrenaline infusion
                  -> transcutaneous pacing
                  -> transvenous pacing
```

| Drug | Why it works here |
|---|---|
| Atropine | blocks vagal muscarinic receptors at the SA and AV nodes, raising rate and conduction |
| Isoprenaline or adrenaline | beta 1 stimulation of pacemaker cells |
| Pacing | definitive when drugs fail or block is high grade |

> **Key point:** Doses of atropine below 500 micrograms can paradoxically slow the heart through a central effect, so the smallest dose used is 500 micrograms. Atropine is also less reliable in complete heart block with a wide QRS, where the block is below the AV node, and in a transplanted (denervated) heart, where it does not work at all.

## Watch for the reversible causes

Exclude drug causes (beta blockers, verapamil, diltiazem, digoxin), hyperkalaemia, hypothyroidism and hypothermia before committing to a pacemaker.', '{"0": "Adenosine blocks the AV node and would cause profound further bradycardia or asystole; it is used to terminate a supraventricular tachycardia, the opposite problem.\n\n**Would be correct if** the patient had had a regular narrow-complex tachycardia at 180 beats per minute.", "1": "A beta blocker slows the heart and would be dangerous here, although it has a place later in the infarct once the patient is stable and not bradycardic.\n\n**Would be correct if** the patient had been tachycardic and hypertensive with ongoing ischaemia and no heart failure.", "2": "Digoxin increases vagal tone and slows AV conduction, worsening the bradycardia.\n\n**Would be correct if** the patient had had fast atrial fibrillation with heart failure.", "4": "Verapamil is a rate-slowing calcium channel blocker with negative inotropic effect; given in this situation it risks asystole and cardiogenic shock.\n\n**Would be correct if** the patient had had a supraventricular tachycardia with preserved left ventricular function and no accessory pathway."}'),
  ('PHA-0035', 'Pharmacology', 'Autonomic drugs', 'Autonomic receptors and second messengers', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which second messenger pathway is used by the beta 2 adrenoceptor, and how does this explain the bronchodilator effect of salbutamol?', '["Gq protein activating phospholipase C, raising inositol triphosphate and intracellular calcium", "Gi protein inhibiting adenylyl cyclase, lowering cyclic AMP", "Gs protein activating adenylyl cyclase, raising cyclic AMP, which lowers intracellular calcium and relaxes smooth muscle", "Direct opening of a ligand-gated sodium channel", "Activation of intrinsic tyrosine kinase activity leading to gene transcription"]', 2, 2, '## The pathway

```flow
Salbutamol binds beta2 receptor
   -> Gs alpha subunit activated
   -> adenylyl cyclase stimulated
   -> ATP converted to cyclic AMP
   -> protein kinase A activated
   -> myosin light chain kinase inhibited
      + calcium sequestered into stores
   -> smooth muscle relaxation (bronchodilation)
```

The main autonomic receptor families and their couplings:

| Receptor | G protein | Second messenger | Effect |
|---|---|---|---|
| Beta 1, beta 2, beta 3 | Gs | cyclic AMP up | heart rate up, bronchodilation, lipolysis |
| Alpha 1 | Gq | IP3 and DAG, calcium up | vasoconstriction |
| Alpha 2 | Gi | cyclic AMP down | reduced noradrenaline release |
| M1, M3, M5 | Gq | IP3, calcium up | glandular secretion, smooth muscle contraction |
| M2, M4 | Gi | cyclic AMP down, K+ channels open | bradycardia |
| Nicotinic | none (ion channel) | direct Na+ and K+ flux | fast depolarisation |

> **Key point:** Cyclic AMP raises contractility in cardiac muscle but relaxes smooth muscle. The same second messenger therefore produces opposite mechanical effects in the two tissues, which is why theophylline and beta agonists both stimulate the heart and relax the airway.

## Why this matters for drug design

Phosphodiesterase inhibitors (theophylline, milrinone, sildenafil) act downstream by preventing the breakdown of cyclic nucleotides, which is why their effects resemble those of the receptor agonists.', '{"0": "Gq and the phospholipase C pathway raise intracellular calcium and cause smooth muscle contraction; it is the pathway of alpha 1 and M3 receptors, the opposite of what salbutamol does.\n\n**Would be correct if** the question had asked how phenylephrine constricts vessels or how acetylcholine contracts bronchial smooth muscle.", "1": "Gi lowers cyclic AMP and is used by alpha 2 and M2 receptors; this would reduce rather than promote relaxation.\n\n**Would be correct if** the question had asked how clonidine reduces sympathetic outflow or how vagal stimulation slows the heart.", "3": "Ligand-gated ion channels are the nicotinic receptor''s mechanism, giving a response in milliseconds; adrenoceptors are all G protein coupled.\n\n**Would be correct if** the receptor had been the nicotinic receptor at the neuromuscular junction or in autonomic ganglia.", "4": "Intrinsic tyrosine kinase activity belongs to receptors for insulin and growth factors, with effects over hours.\n\n**Would be correct if** the question had concerned the insulin receptor or a growth factor receptor targeted by a kinase inhibitor."}'),
  ('PHA-0036', 'Pharmacology', 'Autonomic drugs', 'Indirect sympathomimetics', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on phenelzine for depression eats mature cheese and develops a severe headache with a blood pressure of 230/130 mmHg. Which mechanism explains this?', '["Tyramine is not destroyed by monoamine oxidase and displaces stored noradrenaline from nerve terminals", "Tyramine directly stimulates alpha 1 receptors on vascular smooth muscle", "Phenelzine blocks noradrenaline reuptake, so dietary noradrenaline accumulates", "Tyramine inhibits catechol O methyltransferase, prolonging adrenaline''s action", "Phenelzine causes a release of renin, and tyramine activates angiotensin II"]', 0, 0, '## The cheese reaction

```flow
Normally
  Dietary tyramine
   -> destroyed by MAO-A in gut wall and liver
   -> little reaches the circulation

On phenelzine (non-selective irreversible MAO inhibitor)
  Tyramine survives the gut and liver
   -> taken up into sympathetic nerve terminals
   -> displaces stored noradrenaline from vesicles
   -> massive noradrenaline release (which MAO also cannot destroy)
   -> hypertensive crisis, headache, intracranial haemorrhage risk
```

| Food or drug to avoid | Why |
|---|---|
| Mature cheese, cured and fermented meats | high tyramine |
| Yeast extract (Marmite), soy sauce, broad bean pods | high tyramine |
| Draught beer, some red wines | high tyramine |
| Pethidine, SSRIs, tramadol, triptans | serotonin syndrome |
| Ephedrine, pseudoephedrine, amphetamine | indirect sympathomimetic crisis |

> **Key point:** Tyramine is an indirectly acting sympathomimetic: it has almost no action of its own at adrenoceptors and works entirely by displacing stored noradrenaline. The same is true of amphetamine and ephedrine, which is why tachyphylaxis develops as stores are depleted.

## Management and the safer alternatives

Treat the crisis with phentolamine (or another rapidly reversible alpha blocker). Moclobemide, a reversible inhibitor of MAO-A, carries much less dietary risk; selegiline at low dose is MAO-B selective and is used in Parkinson disease.', '{"1": "Tyramine has negligible direct receptor activity; if it acted directly, MAO inhibition would not be needed for the crisis to occur, and the reaction would happen in everyone.\n\n**Would be correct if** the agent had been phenylephrine or noradrenaline itself, which are directly acting.", "2": "Phenelzine inhibits monoamine oxidase, an enzyme, not the reuptake transporter, and dietary noradrenaline is not absorbed intact in significant amounts.\n\n**Would be correct if** the drug had been a tricyclic antidepressant or cocaine, which do block reuptake.", "3": "Catechol O methyltransferase inhibition is the action of entacapone and tolcapone, used with levodopa in Parkinson disease; tyramine does not inhibit it.\n\n**Would be correct if** the question had asked how entacapone prolongs the action of levodopa.", "4": "Neither drug acts through the renin angiotensin system, and tyramine cannot activate angiotensin II.\n\n**Would be correct if** the question had concerned renal artery stenosis or a renin-secreting tumour as a cause of severe hypertension."}'),
  ('PHA-0037', 'Pharmacology', 'Autonomic drugs', 'Ganglion blockers and centrally acting drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A pregnant woman at 32 weeks with chronic hypertension is reviewed. Which antihypertensive is a recognised safe choice, and which must be avoided?', '["ACE inhibitors are safe; methyldopa must be avoided", "Thiazide diuretics are first choice; labetalol must be avoided", "Atenolol is preferred over labetalol throughout pregnancy", "All antihypertensives are contraindicated and treatment should be withheld until delivery", "Methyldopa and labetalol are safe; ACE inhibitors and ARBs must be avoided"]', 0, 4, '## Safe and unsafe in pregnancy

| Drug | Status in pregnancy | Reason |
|---|---|---|
| Methyldopa | safe, long record | central alpha 2 agonist; reduces sympathetic outflow |
| Labetalol | safe, often first line | combined alpha and beta blockade |
| Nifedipine (modified release) | safe | calcium channel blocker |
| Hydralazine | safe, used in emergencies | direct vasodilator |
| ACE inhibitors and ARBs | contraindicated | fetopathy: oligohydramnios, renal failure, skull defects, death |
| Atenolol | avoid, especially early | fetal growth restriction |
| Thiazides | avoid | reduce plasma volume, neonatal thrombocytopenia |

```flow
ACE inhibitor in the second or third trimester
   -> fetal renal hypoperfusion
   -> reduced urine output
   -> oligohydramnios
   -> limb contractures, lung hypoplasia, skull hypoplasia
   -> neonatal anuria and death
```

> **Key point:** Methyldopa works centrally: it is converted to alpha methylnoradrenaline, a potent alpha 2 agonist that reduces sympathetic outflow from the brainstem. Its adverse effects are sedation, depression, a positive Coombs test with haemolytic anaemia, and a drug-induced lupus picture.

## Severe hypertension in pregnancy

Oral nifedipine, intravenous labetalol or intravenous hydralazine are used, with magnesium sulphate for eclampsia prophylaxis and treatment.', '{"0": "This reverses the truth: ACE inhibitors are among the clearest teratogens in later pregnancy, while methyldopa has the longest safety record of any antihypertensive in pregnancy.\n\n**Would be correct if** the patient had not been pregnant and had diabetic nephropathy, where an ACE inhibitor is actively preferred.", "1": "Thiazides are avoided in pregnancy because they reduce plasma volume and can cause neonatal thrombocytopenia, and labetalol is one of the safest options rather than one to avoid.\n\n**Would be correct if** the patient had been a non-pregnant older adult with uncomplicated hypertension, where a thiazide-like diuretic is a reasonable choice.", "2": "Atenolol is specifically associated with fetal growth restriction and is avoided; labetalol is the preferred beta blocker in pregnancy.\n\n**Would be correct if** the question had asked which beta blocker is avoided in pregnancy, where atenolol is the answer.", "3": "Untreated severe hypertension in pregnancy causes stroke, placental abruption and death; treatment is essential, with the agents chosen for fetal safety.\n\n**Would be correct if** the blood pressure had been normal and no treatment were indicated, which is not the case in chronic hypertension."}'),
  ('PHA-0038', 'Pharmacology', 'Autonomic drugs', 'Autonomic drug adverse effects', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient taking a beta blocker for hypertension complains of cold hands and feet with worsening calf pain on walking. Which explanation is correct?', '["Beta 1 blockade directly constricts peripheral arterioles", "Beta blockade causes thrombosis in the peripheral arteries", "Beta blockade raises blood viscosity by stimulating erythropoietin", "Beta 2 blockade removes vasodilator tone in skeletal muscle vessels, leaving alpha mediated vasoconstriction unopposed", "Beta blockade causes a reflex rise in angiotensin II that constricts the limb vessels"]', 3, 3, '## The mechanism

Skeletal muscle arterioles carry beta 2 receptors whose stimulation dilates them, as well as alpha 1 receptors that constrict.

```flow
Non-selective beta blocker
   -> beta2 vasodilator tone removed
   -> alpha1 constrictor tone unopposed
   -> peripheral vasoconstriction
   -> cold extremities, worse Raynaud phenomenon
   -> reduced muscle blood flow, worse claudication
```

| Adverse effect of beta blockade | Mechanism |
|---|---|
| Cold extremities, Raynaud | loss of beta 2 vasodilatation |
| Bronchospasm | loss of beta 2 bronchodilatation |
| Masked hypoglycaemia, impaired recovery | loss of beta 2 glycogenolysis and tremor |
| Fatigue, reduced exercise tolerance | reduced cardiac output |
| Bradycardia, AV block | beta 1 blockade at the nodes |
| Vivid dreams, nightmares | lipophilic agents entering the brain (propranolol) |
| Rebound angina or hypertension on abrupt stop | receptor up-regulation |

> **Key point:** The remedy is a cardioselective agent (bisoprolol) or a vasodilating beta blocker (nebivolol, carvedilol), or a different class altogether. Never stop a beta blocker abruptly in a patient with ischaemic heart disease, because receptor up-regulation can precipitate angina, infarction or arrhythmia.

## Sexual and metabolic effects

Beta blockers may cause erectile dysfunction and a modest worsening of triglycerides and glucose tolerance, which is why they are no longer first-line for uncomplicated hypertension in most guidelines.', '{"0": "Beta 1 receptors are concentrated in the heart and kidney; they are not the principal vascular receptor and their blockade does not directly constrict arterioles.\n\n**Would be correct if** the question had asked how beta blockade reduces renin release from the juxtaglomerular cells, which is a genuine beta 1 effect.", "1": "Beta blockers do not cause thrombosis; the symptoms here are functional vasoconstriction and reverse on changing the drug.\n\n**Would be correct if** the patient had developed an acutely pulseless, pale, painful limb suggesting arterial occlusion, which demands urgent imaging.", "2": "Beta blockade reduces rather than raises renin and has no erythropoietic effect that would thicken the blood.\n\n**Would be correct if** the patient had had polycythaemia, where raised haematocrit genuinely impairs flow.", "4": "Beta blockade reduces renin release and therefore lowers angiotensin II, which is part of its antihypertensive action.\n\n**Would be correct if** the question had asked why abruptly stopping an ACE inhibitor raises blood pressure."}'),
  ('PHA-0039', 'Pharmacology', 'Autonomic drugs', 'Autonomic drugs in overdose', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient who took an overdose of propranolol has a heart rate of 32 and a blood pressure of 70/40 mmHg that does not respond to atropine or fluids. Which agent is specifically indicated?', '["Adrenaline alone, in escalating infusion doses", "Naloxone, which reverses the cardiovascular depression", "Calcium chloride, which is the specific antidote for beta blocker overdose", "Glucagon, which raises cardiac cyclic AMP independently of the beta receptor", "Flumazenil, which reverses the central depression"]', 3, 3, '## Bypassing the blocked receptor

The problem is that the beta receptor is occupied, so a beta agonist must compete against a large amount of antagonist. Glucagon acts through its own receptor, which is also Gs coupled.

```flow
Propranolol occupies beta1 receptor
   -> adrenaline cannot act effectively
Glucagon binds its OWN Gs-coupled receptor
   -> adenylyl cyclase stimulated
   -> cyclic AMP rises in myocytes
   -> inotropy and chronotropy restored
   (receptor-independent route to the same second messenger)
```

| Step in beta blocker overdose | Agent |
|---|---|
| 1 | atropine, fluids |
| 2 | glucagon 50 to 150 mcg/kg bolus then infusion |
| 3 | high-dose catecholamine infusion (adrenaline, isoprenaline) |
| 4 | phosphodiesterase inhibitor (milrinone) |
| 5 | pacing, intravenous lipid emulsion for lipophilic agents, extracorporeal support |

> **Key point:** Glucagon is also the recognised inotrope for the patient in anaphylaxis who is taking a beta blocker, for exactly the same reason: it raises cyclic AMP without needing the beta receptor.

## Why propranolol is especially dangerous

Propranolol is lipophilic and has membrane-stabilising (sodium channel blocking) activity, so overdose causes seizures, QRS widening and ventricular arrhythmia as well as bradycardia. Sodium bicarbonate is used for the QRS widening.', '{"0": "Catecholamines are used, but they must compete against the blocker and often fail at tolerable doses; glucagon is the specific receptor-independent option, and in practice both are given.\n\n**Would be correct if** the question had asked for the next step once glucagon has failed, where very high-dose adrenaline or isoprenaline is indeed used.", "1": "Naloxone reverses opioid effects and has no action at adrenoceptors or on cardiac cyclic AMP.\n\n**Would be correct if** the overdose had been with an opioid, giving respiratory depression and pinpoint pupils.", "2": "Calcium is the antidote for calcium channel blocker overdose, not beta blocker overdose, though it may be tried if the picture is mixed or the agent uncertain.\n\n**Would be correct if** the overdose had been with verapamil or diltiazem.", "4": "Flumazenil reverses benzodiazepines and can precipitate seizures; it has no cardiovascular role here, and seizures are already a risk with propranolol.\n\n**Would be correct if** the overdose had been isolated benzodiazepine sedation in a patient with no seizure or tricyclic risk."}'),
  ('PHA-0040', 'Pharmacology', 'Autonomic drugs', 'Drugs for urinary and gastrointestinal motility', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient four days after abdominal surgery has a distended, silent abdomen with no mechanical obstruction on imaging. Which drug acts by increasing cholinergic activity to restore motility?', '["Neostigmine, which raises acetylcholine at muscarinic receptors in the gut wall", "Loperamide, which slows transit and allows coordination to return", "Hyoscine butylbromide, which relaxes the smooth muscle", "Ondansetron, which blocks 5HT3 receptors in the gut", "Octreotide, which reduces splanchnic secretion"]', 0, 0, '## Treating acute colonic pseudo-obstruction

Acute colonic pseudo-obstruction (Ogilvie syndrome) is a functional failure of propulsion, thought to reflect excess sympathetic and deficient parasympathetic drive to the colon.

```flow
Neostigmine 2 mg slow IV
   -> acetylcholinesterase inhibited
   -> acetylcholine rises at M3 receptors in gut wall
   -> colonic contraction and rapid decompression
   REQUIRES cardiac monitoring and atropine at the bedside
   (bradycardia and asystole are recognised risks)
```

| Prokinetic | Mechanism | Use |
|---|---|---|
| Neostigmine | anticholinesterase | acute colonic pseudo-obstruction |
| Metoclopramide | D2 antagonist, 5HT4 agonist | gastroparesis, nausea; risk of dystonia |
| Domperidone | D2 antagonist, does not cross BBB | gastroparesis; QT prolongation |
| Erythromycin | motilin receptor agonist | gastroparesis, pre-endoscopy in GI bleeding |
| Bethanechol | direct muscarinic agonist | urinary retention (rarely used now) |

> **Key point:** Neostigmine must not be given if mechanical obstruction or perforation is possible, because forcing contraction against an obstruction risks rupture. Imaging to exclude mechanical obstruction comes first, as it did here.

## Contraindications to remember

Avoid neostigmine in bradycardia, active bronchospasm, recent myocardial infarction and significant renal impairment.', '{"1": "Loperamide is a peripheral opioid agonist that slows the gut and would deepen the ileus; opioids are a common cause of the problem.\n\n**Would be correct if** the patient had had a high-output ileostomy or non-infective diarrhoea.", "2": "Hyoscine butylbromide is an antimuscarinic antispasmodic that reduces motility further, exactly the wrong direction.\n\n**Would be correct if** the patient had had colicky pain from smooth muscle spasm, such as in irritable bowel syndrome or renal colic.", "3": "Ondansetron controls nausea but slows colonic transit and commonly causes constipation; it is not a prokinetic.\n\n**Would be correct if** the question had asked for an antiemetic that avoids the extrapyramidal effects of metoclopramide.", "4": "Octreotide reduces splanchnic blood flow and secretions and is used in variceal bleeding, fistulae and some neuroendocrine tumours; it does not restore colonic propulsion.\n\n**Would be correct if** the patient had had bleeding oesophageal varices or a high-output pancreatic fistula."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pharmacology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHA-0021' AND 'PHA-0040';

INSERT INTO question_counters (prefix, n) VALUES ('PHA', 40) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 40);
