-- PGET Paper I and FCPS Part 1: Pharmacology, Central nervous system drugs, 20 questions (PHA-0041 to PHA-0060).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0041', 'Pharmacology', 'Central nervous system drugs', 'Antiepileptic drugs', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient taking phenytoin 300 mg daily with a therapeutic level has the dose raised to 400 mg. Two weeks later the level is three times the upper limit and the patient has nystagmus and ataxia. Which property of phenytoin explains this?', '["First-order metabolism, so the level rises in direct proportion to the dose", "Enterohepatic recirculation, which doubles the effective dose", "Saturable (zero-order) metabolism, so a small dose increase produces a disproportionate rise in level", "Active renal reabsorption that increases at higher doses", "Formation of an active metabolite with a much longer half-life"]', 2, 2, '## Zero-order kinetics in practice

Phenytoin is metabolised by CYP2C9 and CYP2C19, which saturate at concentrations within the therapeutic range.

```flow
Low dose      -> first-order: constant fraction cleared per hour
Approaching saturation
   -> enzymes working at maximum
   -> constant AMOUNT cleared per hour, whatever the level
   -> any extra dose simply accumulates
   -> a 25% dose rise can triple the plasma level
```

| Dose | Typical level |
|---|---|
| 300 mg | 10 to 15 mg/L (therapeutic) |
| 350 mg | 20 to 25 mg/L |
| 400 mg | 40 mg/L or more (toxic) |

Toxicity progresses predictably with level:

| Level (mg/L) | Features |
|---|---|
| 10 to 20 | therapeutic |
| over 20 | nystagmus |
| over 30 | ataxia, slurred speech |
| over 40 | lethargy, confusion, coma |
| very high | paradoxical seizures |

> **Key point:** Dose changes in phenytoin are made in 25 to 50 mg steps with a level checked after at least 5 to 7 days, since the half-life also lengthens as the enzymes saturate. Other drugs with zero-order kinetics at therapeutic doses are ethanol, salicylates in overdose and theophylline at the top of its range.

## Chronic adverse effects to recall

Gum hypertrophy, hirsutism, coarse facies, megaloblastic anaemia from folate interference, osteomalacia from vitamin D metabolism, peripheral neuropathy, and fetal hydantoin syndrome.', '{"0": "If metabolism were first-order, a 33% dose rise would raise the level by about 33%, not by 200%. The disproportionate rise is the hallmark of saturation.\n\n**Would be correct if** the drug had been one with linear kinetics, such as carbamazepine at usual doses or levetiracetam.", "1": "Phenytoin does not undergo significant enterohepatic recirculation, and that process would not produce a sudden threshold effect at a particular dose.\n\n**Would be correct if** the drug had been one with marked recirculation, such as oestrogens or mycophenolate.", "3": "Phenytoin is cleared by hepatic metabolism, not renal excretion, so tubular handling is irrelevant.\n\n**Would be correct if** the drug had been lithium, where sodium depletion increases proximal tubular reabsorption and precipitates toxicity.", "4": "Phenytoin''s metabolites are inactive; the parent drug accumulates.\n\n**Would be correct if** the drug had been carbamazepine, whose 10,11-epoxide metabolite is active and contributes to toxicity."}'),
  ('PHA-0042', 'Pharmacology', 'Central nervous system drugs', 'Benzodiazepines', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient in status epilepticus is given intravenous lorazepam. Which mechanism underlies its anticonvulsant action, and why is it preferred over diazepam for this purpose?', '["It increases the duration of GABA-A channel opening and has a shorter half-life, allowing rapid recovery", "It blocks voltage-gated sodium channels in a use-dependent manner", "It antagonises NMDA receptors, preventing excitotoxic spread", "It increases the frequency of GABA-A chloride channel opening and redistributes less from the brain, giving a longer anticonvulsant effect", "It opens potassium channels, hyperpolarising cortical neurones"]', 3, 3, '## Mechanism and the clinical choice

```flow
Benzodiazepine binds the benzodiazepine site on GABA-A
   -> FREQUENCY of chloride channel opening increases
   -> more chloride influx when GABA is present
   -> hyperpolarisation, reduced neuronal firing
   (needs GABA present: a modulator, not a direct agonist)
```

| Drug | Action at GABA-A | Consequence |
|---|---|---|
| Benzodiazepines | increase frequency of opening | ceiling effect, safer in overdose |
| Barbiturates | increase duration of opening | no ceiling, respiratory arrest in overdose |

Lorazepam is preferred for status epilepticus because of its distribution, not its half-life:

| Drug | Plasma half-life | Brain effect duration | Reason |
|---|---|---|---|
| Diazepam | long (20 to 100 h) | short (20 to 30 min) | highly lipophilic, redistributes out of the brain into fat |
| Lorazepam | shorter (10 to 20 h) | long (6 to 12 h) | less lipophilic, stays in the brain |

> **Key point:** This is a classic exam trap. Diazepam has the longer plasma half-life but the shorter anticonvulsant effect, because redistribution, not elimination, ends its action in the brain. Lorazepam is therefore the benzodiazepine of choice in status, with midazolam used intramuscularly or buccally when there is no intravenous access.

## The status epilepticus sequence

Benzodiazepine (twice), then a second-line agent (levetiracetam, phenytoin or sodium valproate), then anaesthesia with thiopental or propofol under intubation.', '{"0": "Increasing the duration of channel opening is the barbiturate mechanism, and a short half-life is not the reason lorazepam is chosen; the brain duration is what matters.\n\n**Would be correct if** the drug had been phenobarbital, which does prolong channel opening.", "1": "Use-dependent sodium channel blockade is the mechanism of phenytoin, carbamazepine and lamotrigine, not of benzodiazepines.\n\n**Would be correct if** the drug had been phenytoin, given as a second-line agent in the same patient.", "2": "NMDA antagonism is the mechanism of ketamine and memantine; ketamine is sometimes used in refractory status, but it is not how lorazepam works.\n\n**Would be correct if** the drug had been ketamine used for super-refractory status epilepticus.", "4": "Potassium channel opening is the mechanism of retigabine, a now withdrawn antiepileptic, and of minoxidil in the vasculature.\n\n**Would be correct if** the question had asked how retigabine or diazoxide acts."}'),
  ('PHA-0043', 'Pharmacology', 'Central nervous system drugs', 'Antipsychotics', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on haloperidol becomes rigid and mute with a temperature of 39.5 degrees, a pulse of 130, fluctuating blood pressure and a creatine kinase of 8,000. Which treatment combination is correct?', '["Continue the antipsychotic and add procyclidine for the rigidity", "Give cyproheptadine, the specific antidote", "Give intravenous physostigmine to reverse the rigidity", "Give a loading dose of lithium to stabilise the mood state", "Stop the antipsychotic, cool and hydrate, and give dantrolene with bromocriptine"]', 0, 4, '## Neuroleptic malignant syndrome

```flow
Dopamine D2 blockade
   -> in the striatum  -> rigidity
   -> in hypothalamus  -> impaired thermoregulation -> hyperthermia
   -> muscle rigidity   -> rhabdomyolysis -> raised CK -> renal failure
   -> autonomic instability (labile BP, tachycardia, sweating)
   -> altered consciousness
Onset over days; mortality around 10% untreated
```

| Treatment | Rationale |
|---|---|
| Stop the antipsychotic | removes the cause |
| Aggressive cooling and intravenous fluids | prevents renal failure from myoglobin |
| Dantrolene | reduces muscle calcium release and heat production |
| Bromocriptine or amantadine | restores dopaminergic tone |
| Benzodiazepines | for agitation and mild cases |
| Electroconvulsive therapy | refractory cases |

Distinguishing it from serotonin syndrome is a constant exam point:

| Feature | Neuroleptic malignant syndrome | Serotonin syndrome |
|---|---|---|
| Onset | days to weeks | hours |
| Muscle tone | lead-pipe rigidity | clonus, hyperreflexia, tremor |
| Pupils | normal | dilated |
| Gut | normal or slow | hyperactive, diarrhoea |
| Cause | dopamine blockers, or sudden withdrawal of levodopa | SSRIs, MAOIs, tramadol, linezolid combinations |
| Antidote | dantrolene, bromocriptine | cyproheptadine |

> **Key point:** Lead-pipe rigidity with a very high creatine kinase over days points to neuroleptic malignant syndrome; clonus and hyperreflexia over hours point to serotonin syndrome.', '{"0": "Continuing the causative drug is dangerous, and procyclidine (an antimuscarinic) treats drug-induced parkinsonism and acute dystonia, not this hypermetabolic emergency.\n\n**Would be correct if** the patient had had an acute dystonic reaction or drug-induced parkinsonism without fever or a raised creatine kinase.", "1": "Cyproheptadine is the antidote for serotonin syndrome, which this is not: the rigidity is lead-pipe, the onset is over days and there is no clonus.\n\n**Would be correct if** the patient had been on an SSRI with tramadol and had developed clonus, hyperreflexia and diarrhoea within hours.", "2": "Physostigmine is the antidote for antimuscarinic poisoning and would worsen matters here; it is contraindicated where seizures or arrhythmia are a risk.\n\n**Would be correct if** the patient had had antimuscarinic delirium with dry skin, dilated pupils and retention.", "3": "Lithium does not treat this syndrome and in fact increases the risk of it when combined with antipsychotics; it would also be hazardous in a dehydrated patient with developing renal impairment.\n\n**Would be correct if** the question had asked about long-term prophylaxis of bipolar disorder after recovery, where lithium might be considered with care."}'),
  ('PHA-0044', 'Pharmacology', 'Central nervous system drugs', 'Antidepressants', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'An elderly woman started on citalopram for depression becomes confused with a serum sodium of 118 mmol/L, a serum osmolality of 245 mosmol/kg and a urine osmolality of 520 mosmol/kg. What has happened?', '["Diabetes insipidus caused by the antidepressant", "Drug-induced syndrome of inappropriate antidiuretic hormone secretion", "Hypovolaemic hyponatraemia from poor oral intake alone", "Pseudohyponatraemia caused by hyperlipidaemia", "Primary polydipsia precipitated by a dry mouth"]', 1, 1, '## Interpreting the numbers

```flow
Low serum sodium + low serum osmolality  -> true hypotonic hyponatraemia
Urine osmolality 520 (inappropriately concentrated)
   -> ADH is acting when it should be switched off
   -> SIADH
```

| Test | Expected in SIADH | This patient |
|---|---|---|
| Serum osmolality | low | 245 (low) |
| Urine osmolality | over 100, usually high | 520 |
| Urine sodium | over 30 mmol/L | typically raised |
| Volume status | clinically euvolaemic | - |
| Thyroid and cortisol | normal (must be excluded) | - |

Drugs that commonly cause SIADH:

| Class | Examples |
|---|---|
| Antidepressants | SSRIs (especially in the elderly), tricyclics, venlafaxine |
| Antiepileptics | carbamazepine, oxcarbazepine |
| Antipsychotics | haloperidol, phenothiazines |
| Cytotoxics | vincristine, cyclophosphamide, cisplatin |
| Others | opioids, PPIs, thiazides (though these cause a hypovolaemic pattern) |

> **Key point:** SSRIs are among the commonest causes of hyponatraemia in older people, usually within the first few weeks. Sodium should be checked at baseline and about two weeks after starting in anyone elderly or on a diuretic.

## Correcting it safely

Fluid restriction is first-line for chronic SIADH. The rate of correction must not exceed about 8 to 10 mmol/L in 24 hours, or osmotic demyelination (central pontine myelinolysis) can follow. Hypertonic saline is reserved for seizures or severe symptoms.', '{"0": "Diabetes insipidus causes dilute urine and a rising sodium with polyuria, the opposite picture. The urine here is concentrated.\n\n**Would be correct if** the urine osmolality had been very low with a high serum sodium, as with lithium-induced nephrogenic diabetes insipidus.", "2": "Poor intake alone causes hypovolaemic hyponatraemia with concentrated urine but a low urine sodium and clinical signs of volume depletion, and it would not usually drive the sodium this low.\n\n**Would be correct if** the patient had been clinically dehydrated with a urine sodium below 20 mmol/L and had responded to saline.", "3": "Pseudohyponatraemia occurs with severe hyperlipidaemia or paraproteinaemia and gives a NORMAL measured serum osmolality; here the osmolality is genuinely low.\n\n**Would be correct if** the serum osmolality had been normal at around 285 mosmol/kg despite the low sodium.", "4": "Primary polydipsia produces maximally dilute urine, with an osmolality well under 100 mosmol/kg, because ADH is appropriately suppressed.\n\n**Would be correct if** the urine osmolality had been around 60 mosmol/kg with a history of drinking many litres a day."}'),
  ('PHA-0045', 'Pharmacology', 'Central nervous system drugs', 'Opioid analgesics', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with chronic kidney disease (eGFR 18 mL/min) and cancer pain on morphine becomes drowsy with myoclonic jerks and worsening pain. Which explanation and action are correct?', '["Loss of opioid effect from enzyme induction; increase the morphine dose", "Allergy to morphine; give an antihistamine and continue", "Accumulation of morphine 6 and 3 glucuronides; switch to an opioid such as fentanyl or oxycodone", "Accumulation of naloxone from previous doses; stop all antagonists", "Development of true tolerance; add a second opioid at the same dose"]', 2, 2, '## The metabolite problem

Morphine is glucuronidated in the liver to two metabolites, both cleared by the kidney.

| Metabolite | Activity | Accumulates in renal failure |
|---|---|---|
| Morphine 6 glucuronide (M6G) | potent opioid agonist | yes: sedation, respiratory depression |
| Morphine 3 glucuronide (M3G) | not analgesic; neuroexcitatory | yes: myoclonus, allodynia, hyperalgesia, agitation |

```flow
eGFR 18 mL/min
   -> M6G accumulates -> drowsiness, respiratory depression
   -> M3G accumulates -> myoclonus and PARADOXICALLY WORSE pain
   -> raising the dose makes both worse
```

| Opioid in renal failure | Suitability |
|---|---|
| Morphine, codeine, dihydrocodeine | avoid |
| Pethidine | avoid (norpethidine causes seizures) |
| Oxycodone | usable with dose reduction |
| Fentanyl, alfentanil | preferred: hepatic clearance, inactive metabolites |
| Buprenorphine | usable |
| Methadone | usable but needs expertise |

> **Key point:** Worsening pain on an increasing opioid dose should always raise the possibility of opioid-induced hyperalgesia from metabolite accumulation. The remedy is to rotate the opioid, not to escalate the dose.

## Dose conversion caution

When rotating opioids, the equianalgesic dose is reduced by 25 to 50% because cross-tolerance is incomplete.', '{"0": "There is no enzyme induction here, and raising the dose increases the very metabolites causing the problem, deepening sedation and myoclonus.\n\n**Would be correct if** the patient had been on a CYP-inducing drug such as rifampicin with a genuinely inadequate dose and no neurotoxic features.", "1": "Myoclonus and drowsiness are not allergic phenomena. True morphine allergy is rare; histamine release causing itch and flushing is a pharmacological effect, not an allergy.\n\n**Would be correct if** the patient had had urticaria, bronchospasm and hypotension shortly after a dose.", "3": "Naloxone has a short half-life and is not implicated; nothing in the history suggests it was given.\n\n**Would be correct if** the question had asked why a patient reversed with naloxone can become drowsy again after 30 minutes, which reflects naloxone''s short duration relative to the opioid.", "4": "Tolerance causes loss of analgesia without myoclonus or drowsiness, and adding a second opioid at full dose increases the total opioid load and the metabolite burden.\n\n**Would be correct if** the patient had had normal renal function, good analgesia at escalating doses and no neurotoxicity."}'),
  ('PHA-0046', 'Pharmacology', 'Central nervous system drugs', 'Lithium', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient stabilised on lithium for bipolar disorder develops a coarse tremor, vomiting, diarrhoea and ataxia two weeks after starting a new drug for hypertension. Which drug most likely precipitated this?', '["Amlodipine, which has no effect on renal handling of lithium", "Doxazosin, which lowers blood pressure without altering sodium handling", "Hydralazine, which acts directly on vascular smooth muscle", "A thiazide diuretic, which increases proximal tubular reabsorption of lithium", "Minoxidil, which opens potassium channels"]', 3, 3, '## Why thiazides are dangerous with lithium

Lithium is handled by the kidney exactly like sodium: it is freely filtered and reabsorbed in the proximal tubule.

```flow
Thiazide blocks Na-Cl cotransport in the DISTAL tubule
   -> sodium loss -> mild volume depletion
   -> compensatory increase in PROXIMAL sodium reabsorption
   -> lithium reabsorbed with it
   -> lithium level rises, often by 25 to 40%
   -> toxicity
```

| Drug | Effect on lithium level | Mechanism |
|---|---|---|
| Thiazides | marked rise | increased proximal reabsorption |
| ACE inhibitors and ARBs | rise | reduced GFR and sodium depletion |
| NSAIDs | rise | reduced renal prostaglandins, reduced GFR |
| Metronidazole | rise | reduced clearance |
| Loop diuretics | variable, smaller rise | - |
| Theophylline, osmotic diuretics, sodium loading | fall | increased clearance |

| Lithium level (mmol/L) | Features |
|---|---|
| 0.6 to 1.0 | therapeutic |
| 1.5 to 2.0 | coarse tremor, vomiting, diarrhoea, ataxia |
| over 2.0 | confusion, seizures, arrhythmia |
| over 3.0 | coma; haemodialysis indicated |

> **Key point:** Lithium has a very narrow therapeutic index with no safe margin. Anything that causes sodium or water depletion (diuretics, vomiting, diarrhoea, dehydration, a low-salt diet, hot weather) raises the level and can precipitate toxicity.

## Long-term monitoring

Levels every 3 months (12 hours post-dose), with renal and thyroid function every 6 months. Chronic effects include nephrogenic diabetes insipidus, hypothyroidism, hyperparathyroidism with hypercalcaemia, weight gain, fine tremor, and Ebstein anomaly if taken in the first trimester.', '{"0": "Amlodipine is a dihydropyridine calcium channel blocker with no effect on renal sodium or lithium handling, which is why it is a reasonable antihypertensive in a patient on lithium.\n\n**Would be correct if** the question had asked which antihypertensive is safe to combine with lithium.", "1": "Alpha blockers do not alter renal sodium handling meaningfully and are not implicated in lithium toxicity.\n\n**Would be correct if** the question had asked about first-dose postural hypotension.", "2": "Hydralazine is a direct vasodilator; it causes reflex tachycardia, fluid retention and drug-induced lupus, but it does not raise lithium levels.\n\n**Would be correct if** the patient had developed arthralgia, rash and antinuclear antibodies.", "4": "Minoxidil causes marked fluid retention and hirsutism and is reserved for resistant hypertension; it is not a recognised cause of lithium toxicity.\n\n**Would be correct if** the question had asked which antihypertensive causes hypertrichosis."}'),
  ('PHA-0047', 'Pharmacology', 'Central nervous system drugs', 'Parkinson disease drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Why is levodopa always given combined with carbidopa or benserazide, and what does this combination change about its adverse effects?', '["They inhibit central dopa decarboxylase, reducing dyskinesia", "They inhibit peripheral dopa decarboxylase, raising brain delivery and reducing nausea and hypotension, but central effects such as dyskinesia remain or increase", "They are dopamine agonists that add to the effect of levodopa", "They inhibit monoamine oxidase B, prolonging dopamine''s action in the brain", "They block peripheral dopamine receptors, preventing all adverse effects"]', 1, 1, '## The pharmacological logic

Dopamine cannot cross the blood-brain barrier; levodopa can, using the large neutral amino acid transporter. But dopa decarboxylase is abundant in the periphery.

```flow
Levodopa alone
   -> over 95% decarboxylated to dopamine in gut wall and circulation
   -> only a few per cent reaches the brain
   -> peripheral dopamine causes nausea (area postrema), hypotension, arrhythmia

Levodopa + carbidopa (does NOT cross the BBB)
   -> peripheral conversion blocked
   -> brain delivery rises about tenfold
   -> levodopa dose can be cut by around 75%
   -> nausea and hypotension much reduced
   -> but more dopamine reaches the brain, so CENTRAL effects
      (dyskinesia, hallucinations, impulse control problems) are not reduced
```

| Adverse effect | Peripheral or central | Changed by carbidopa? |
|---|---|---|
| Nausea and vomiting | peripheral (area postrema is outside the BBB) | reduced |
| Postural hypotension | peripheral | reduced |
| Cardiac arrhythmia | peripheral | reduced |
| Dyskinesia | central | not reduced, often earlier |
| Hallucinations, confusion | central | not reduced |
| On-off fluctuations, wearing off | central | not reduced |

> **Key point:** Domperidone is the antiemetic of choice if nausea persists, because it blocks D2 receptors in the area postrema without crossing the blood-brain barrier. Metoclopramide and prochlorperazine must be avoided: they cross and block central dopamine receptors, worsening the parkinsonism.

## Protein and timing

Levodopa competes with dietary amino acids for the same transporter, so it is taken 30 to 60 minutes before meals, and a high-protein meal can abolish a dose''s effect.', '{"0": "Carbidopa and benserazide specifically do NOT cross the blood-brain barrier; that is the entire point of their design. If they inhibited central decarboxylase they would prevent levodopa from working at all.\n\n**Would be correct if** a drug existed that selectively blocked central conversion, which would be therapeutically useless here.", "2": "They have no dopamine receptor activity. Dopamine agonists are a separate class (pramipexole, ropinirole, rotigotine, apomorphine).\n\n**Would be correct if** the drug had been pramipexole or ropinirole, which are used as levodopa-sparing agents in younger patients.", "3": "MAO-B inhibition is the mechanism of selegiline, rasagiline and safinamide, which are adjuncts but a different class.\n\n**Would be correct if** the question had asked how rasagiline prolongs the effect of each levodopa dose.", "4": "They are enzyme inhibitors, not receptor blockers, and they do not prevent central adverse effects, which in fact become more prominent.\n\n**Would be correct if** the drug had been domperidone, which does block peripheral dopamine receptors to control nausea."}'),
  ('PHA-0048', 'Pharmacology', 'Central nervous system drugs', 'General anaesthetics', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with a head injury and a raised intracranial pressure needs induction of anaesthesia with a stable blood pressure. Which intravenous agent is most appropriate?', '["Ketamine as a first choice, because it raises blood pressure", "Propofol at a high bolus dose for a rapid onset", "Etomidate repeated as an infusion for sedation", "Thiopental, which lowers cerebral metabolic rate and intracranial pressure", "Nitrous oxide alone for induction"]', 3, 3, '## Matching the agent to the brain

| Agent | Cerebral effects | Cardiovascular | Notes |
|---|---|---|---|
| Thiopental | reduces CMRO2, cerebral blood flow and ICP; anticonvulsant | hypotension, histamine release | classic neuroprotective induction agent |
| Propofol | reduces CMRO2 and ICP | marked hypotension, dose dependent | good but the pressure drop must be controlled |
| Etomidate | reduces ICP | very stable haemodynamics | adrenal suppression: never as an infusion |
| Ketamine | analgesic, dissociative; raises BP | sympathomimetic | traditionally avoided in raised ICP, though modern evidence is reassuring when ventilation is controlled |
| Nitrous oxide | raises cerebral blood flow and expands air spaces | mild | not an induction agent, avoided in head injury and pneumothorax |

```flow
Thiopental
   -> GABA-A: prolongs chloride channel opening
   -> cerebral metabolic rate falls
   -> cerebral blood flow falls (coupled)
   -> cerebral blood volume falls
   -> intracranial pressure falls
   (anticonvulsant too, useful in status epilepticus)
```

> **Key point:** Thiopental redistributes rapidly from brain to muscle and fat, so a single dose wears off in minutes despite a long elimination half-life. Repeated doses saturate the tissues and produce a very prolonged recovery, which is why it is a single-bolus induction agent and not an infusion.

## The hazards of each

Thiopental causes hypotension and is contraindicated in porphyria. Propofol causes injection pain, hypotension and, with prolonged high-dose infusion, propofol infusion syndrome. Etomidate suppresses cortisol synthesis by blocking 11-beta hydroxylase and is avoided as an infusion, particularly in sepsis.', '{"0": "Ketamine raises sympathetic tone and historically was avoided in raised intracranial pressure, and it causes emergence delirium; it is a valuable agent in haemodynamically unstable trauma, but not the first choice here.\n\n**Would be correct if** the patient had been profoundly hypovolaemic from haemorrhage without a head injury.", "1": "A high bolus of propofol gives a rapid onset but a sharp fall in blood pressure, which reduces cerebral perfusion pressure precisely when it must be maintained.\n\n**Would be correct if** the patient had been haemodynamically normal and the question had asked for the most widely used modern induction agent.", "2": "Etomidate is excellent for a single haemodynamically stable induction but must never be given as an infusion because it suppresses adrenal steroid synthesis and increases mortality in critical illness.\n\n**Would be correct if** the question had asked for a single induction dose in a haemodynamically unstable patient.", "4": "Nitrous oxide is far too weak to induce anaesthesia alone (its minimum alveolar concentration exceeds 100%), it raises cerebral blood flow, and it expands any intracranial air.\n\n**Would be correct if** the question had asked about an adjunct for analgesia in labour or as a carrier gas in routine anaesthesia without raised intracranial pressure."}'),
  ('PHA-0049', 'Pharmacology', 'Central nervous system drugs', 'Local anaesthetics', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'During an axillary block a patient develops tinnitus and perioral tingling, then a seizure and a broad-complex cardiac arrest. Which specific treatment is indicated in addition to standard resuscitation?', '["Intravenous lipid emulsion 20% as a bolus and infusion", "Intravenous sodium bicarbonate as the specific antidote", "Intravenous calcium chloride to stabilise the myocardium", "Intravenous flumazenil to reverse the central depression", "Intravenous magnesium as the sole specific antidote"]', 0, 0, '## Local anaesthetic systemic toxicity

```flow
Rising plasma local anaesthetic
   -> CNS first (less protected)
      -> perioral tingling, tinnitus, metallic taste
      -> agitation, then seizures
      -> coma
   -> CARDIAC later and more lethal with bupivacaine
      -> sodium channel block in Purkinje tissue
      -> QRS widening, bradycardia
      -> refractory ventricular arrhythmia and asystole
```

Treatment:

| Step | Action |
|---|---|
| 1 | stop injecting, call for help, airway and 100% oxygen |
| 2 | control seizures with a benzodiazepine (avoid large doses of propofol) |
| 3 | lipid emulsion 20%: 1.5 mL/kg bolus, then 15 mL/kg/h, repeat boluses as needed |
| 4 | prolonged CPR if needed; recovery can take over an hour |
| 5 | avoid lidocaine and other class I antiarrhythmics; use small doses of adrenaline |

> **Key point:** Lipid emulsion works as a "lipid sink", extracting the highly lipophilic anaesthetic from cardiac tissue, and may also provide a metabolic substrate for the myocardium. Bupivacaine is the most cardiotoxic agent, which is why levobupivacaine and ropivacaine were developed, and why bupivacaine must never be used for intravenous regional anaesthesia.

## Preventing it

Use the lowest effective dose, calculate the maximum dose by weight (lidocaine 3 mg/kg, or 7 mg/kg with adrenaline; bupivacaine 2 mg/kg), aspirate before injecting, inject incrementally, and use ultrasound guidance.', '{"1": "Sodium bicarbonate is used for QRS widening in tricyclic and sodium channel blocker poisoning and may be an adjunct, but it is not the specific treatment for local anaesthetic toxicity.\n\n**Would be correct if** the overdose had been with a tricyclic antidepressant showing a wide QRS.", "2": "Calcium is the antidote for calcium channel blocker overdose and for hyperkalaemic cardiac toxicity, not for local anaesthetic toxicity.\n\n**Would be correct if** the patient had taken an overdose of verapamil or had hyperkalaemic electrocardiographic changes.", "3": "Flumazenil reverses benzodiazepines; here the seizure is caused by the local anaesthetic and benzodiazepines are the treatment, so reversing them would be harmful.\n\n**Would be correct if** the patient had been oversedated with midazolam alone with no seizure risk.", "4": "Magnesium is useful in torsades de pointes and eclampsia and may be given as an adjunct in resistant arrhythmia, but it is not the specific antidote.\n\n**Would be correct if** the rhythm had been torsades de pointes from a prolonged QT interval."}'),
  ('PHA-0050', 'Pharmacology', 'Central nervous system drugs', 'Drugs of dependence', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient who drinks heavily is admitted and 48 hours later develops tremor, visual hallucinations, tachycardia and a generalised seizure. Which treatment is first line, and which vitamin must accompany it?', '["An antipsychotic such as haloperidol as the sole treatment", "A long-acting benzodiazepine such as chlordiazepoxide, with parenteral thiamine given before any glucose", "Intravenous glucose first, with oral thiamine when the patient can swallow", "Phenytoin, since the seizure indicates epilepsy", "Disulfiram started immediately to prevent further drinking"]', 1, 1, '## Alcohol withdrawal

```flow
Chronic alcohol
   -> GABA-A down-regulated, NMDA receptors up-regulated
Alcohol stopped
   -> unopposed glutamatergic excitation
   6 to 12 h  -> tremor, sweating, anxiety
   12 to 24 h -> hallucinations (vision usually intact insight)
   24 to 48 h -> withdrawal seizures
   48 to 72 h -> delirium tremens: confusion, fever, autonomic storm (mortality up to 15%)
```

| Treatment | Why |
|---|---|
| Chlordiazepoxide or diazepam (long acting) | cross-tolerant with alcohol at GABA-A; smooth taper; prevents seizures and delirium |
| Lorazepam | preferred in significant liver disease (no active metabolites, glucuronidated) |
| Parenteral thiamine (Pabrinex) | prevents Wernicke encephalopathy |
| Fluids, electrolytes, magnesium | correct deficiencies |
| Antipsychotic (small dose) | adjunct only, for hallucinations; lowers seizure threshold |

> **Key point:** Thiamine must be given BEFORE any glucose-containing fluid. Glucose consumes the remaining thiamine as a cofactor in glycolysis and can precipitate Wernicke encephalopathy (confusion, ataxia, ophthalmoplegia), which if untreated becomes irreversible Korsakoff syndrome.

## Long-term relapse prevention

Disulfiram (aldehyde dehydrogenase inhibitor, causes a severe flushing reaction with alcohol), acamprosate (modulates glutamate), and naltrexone (opioid antagonist, reduces craving and reward). None of these is started during acute withdrawal.', '{"0": "Antipsychotics lower the seizure threshold and do not prevent delirium tremens or withdrawal seizures; they are only an adjunct for hallucinations alongside a benzodiazepine.\n\n**Would be correct if** the patient had had a primary psychotic illness without withdrawal.", "2": "Giving glucose before thiamine can precipitate Wernicke encephalopathy, and oral thiamine is poorly absorbed in alcohol dependence, so the parenteral route is needed.\n\n**Would be correct if** the patient had been hypoglycaemic, in which case glucose is given urgently but with thiamine at the same time.", "3": "Withdrawal seizures are not epilepsy and do not respond well to phenytoin; benzodiazepines are the correct treatment and long-term antiepileptics are not indicated.\n\n**Would be correct if** the patient had had an established epilepsy syndrome independent of alcohol.", "4": "Disulfiram is dangerous in a patient who may still have alcohol on board and has no place in acute withdrawal; it is considered later in abstinence with the patient''s consent.\n\n**Would be correct if** the patient had been abstinent, motivated and seeking relapse prevention."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0051', 'Pharmacology', 'Central nervous system drugs', 'Antiepileptic drug choice', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 24-year-old woman with generalised tonic-clonic seizures who may wish to conceive needs an antiepileptic drug. Which choice is most appropriate?', '["Lamotrigine or levetiracetam, which have the lowest teratogenic risk", "Sodium valproate, because it is the most effective for generalised seizures", "Phenytoin, because levels can be monitored precisely", "Carbamazepine, because it has no fetal risk at all", "Topiramate, because it also helps with weight control"]', 0, 0, '## Teratogenic risk ranked

| Drug | Major malformation rate | Specific risks |
|---|---|---|
| Lamotrigine | about 2 to 3% (near background) | preferred; levels fall in pregnancy |
| Levetiracetam | about 2% | preferred; no significant interactions |
| Carbamazepine | about 3 to 5% | neural tube defects, facial dysmorphism |
| Phenytoin | about 6% | fetal hydantoin syndrome, cleft lip and palate |
| Topiramate | about 4 to 6% | cleft lip and palate, growth restriction |
| Sodium valproate | about 10%, plus 30 to 40% neurodevelopmental impairment | neural tube defects, reduced IQ, autism |

```flow
Woman of childbearing potential with epilepsy
   -> valproate only under the Pregnancy Prevention Programme
      (and effectively avoided in generalised epilepsy where alternatives exist)
   -> lamotrigine or levetiracetam preferred
   -> folic acid 5 mg daily before conception and through pregnancy
   -> monotherapy at the lowest effective dose
   -> never stop treatment abruptly on discovering pregnancy
```

> **Key point:** Valproate is the most effective drug for generalised epilepsy but carries by far the highest fetal risk, including a 30 to 40% rate of neurodevelopmental problems. It must not be used in a woman who could become pregnant unless no alternative works and strict pregnancy prevention is in place.

## Practical points in pregnancy

Lamotrigine clearance rises markedly in pregnancy (oestrogen induces its glucuronidation), so levels fall and seizures can break through; levels are monitored and the dose raised, then reduced after delivery. Lamotrigine must also be titrated very slowly to avoid Stevens-Johnson syndrome, and valproate doubles its level.', '{"1": "Valproate is indeed the most effective drug for generalised seizures, but its teratogenic and neurodevelopmental risks make it unacceptable here when effective alternatives exist.\n\n**Would be correct if** the patient had been a man, or a woman who could not become pregnant, with generalised epilepsy refractory to other agents.", "2": "Monitoring does not make phenytoin safe in pregnancy; it causes fetal hydantoin syndrome and has troublesome chronic adverse effects and non-linear kinetics.\n\n**Would be correct if** the question had asked which drug needs level monitoring because of saturable metabolism.", "3": "Carbamazepine does carry fetal risk, including neural tube defects, and is less safe than lamotrigine or levetiracetam. It is also ineffective or harmful in absence and myoclonic seizures.\n\n**Would be correct if** the patient had had focal seizures and the question had asked for a long-established first-line option.", "4": "Topiramate causes cleft lip and palate and fetal growth restriction and is one of the drugs to avoid in pregnancy, as well as causing cognitive slowing, weight loss, renal stones and glaucoma.\n\n**Would be correct if** the question had asked about migraine prophylaxis in a patient not at risk of pregnancy."}'),
  ('PHA-0052', 'Pharmacology', 'Central nervous system drugs', 'Antipsychotic adverse effects', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on clozapine for treatment-resistant schizophrenia attends for routine monitoring. Which test is mandatory, and what is the most serious adverse effect it detects?', '["Liver function tests, to detect fulminant hepatitis", "Thyroid function tests, to detect hypothyroidism", "Serum creatine kinase, to detect rhabdomyolysis", "Full blood count, to detect agranulocytosis", "Serum prolactin, to detect hyperprolactinaemia"]', 3, 3, '## Clozapine monitoring

Clozapine is the only antipsychotic proven effective in treatment-resistant schizophrenia and the only one that reduces suicidality, but it carries a 0.8 to 1% risk of agranulocytosis.

| Monitoring | Frequency |
|---|---|
| Full blood count | weekly for 18 weeks, then fortnightly to 1 year, then monthly for life |
| Blood pressure and pulse | at each titration step |
| ECG and troponin if symptomatic | myocarditis risk, highest in the first 8 weeks |
| Weight, lipids, glucose | metabolic syndrome |
| Clozapine level | if toxicity or poor response suspected |

```flow
Neutrophils fall below 1.5 x 10^9/L -> "amber", increase monitoring
Neutrophils fall below 0.5 x 10^9/L -> STOP clozapine permanently
   -> never rechallenge
   -> sore throat or fever in any clozapine patient = urgent FBC
```

| Other serious clozapine effects | Note |
|---|---|
| Myocarditis and cardiomyopathy | commonest in the first 2 months; chest pain, tachycardia, fever |
| Severe constipation and ileus | a leading cause of death; prophylactic laxatives |
| Seizures | dose related, above about 600 mg/day |
| Hypersalivation | paradoxical, often troublesome at night |
| Metabolic syndrome | weight gain, diabetes, dyslipidaemia |

> **Key point:** Smoking induces CYP1A2 and lowers clozapine levels. A patient who stops smoking abruptly, for instance on admission to hospital, can develop clozapine toxicity within days with no change in dose.

## Compare the other antipsychotics

Risperidone raises prolactin most; olanzapine causes the greatest weight gain; haloperidol causes the most extrapyramidal effects; quetiapine is the most sedating; all can prolong the QT interval.', '{"0": "Clozapine can raise transaminases but fulminant hepatitis is not its characteristic or mandated monitoring concern.\n\n**Would be correct if** the drug had been sodium valproate, which requires baseline liver function tests, or an antituberculous regimen.", "1": "Thyroid monitoring is required for lithium and for amiodarone, not for clozapine.\n\n**Would be correct if** the drug had been lithium or amiodarone.", "2": "Creatine kinase is measured when neuroleptic malignant syndrome is suspected, which is an acute clinical event rather than a routine screening test for clozapine.\n\n**Would be correct if** the patient had presented with rigidity, fever and altered consciousness.", "4": "Clozapine is notable for NOT raising prolactin, because it binds D2 receptors only loosely. Prolactin is the concern with risperidone, amisulpride and the typical antipsychotics.\n\n**Would be correct if** the drug had been risperidone or amisulpride in a patient with galactorrhoea or amenorrhoea."}'),
  ('PHA-0053', 'Pharmacology', 'Central nervous system drugs', 'Drugs for dementia and neurodegeneration', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with moderate Alzheimer disease is started on donepezil. Which mechanism and which caution apply?', '["NMDA receptor antagonism; caution with renal impairment", "Dopamine agonism; caution with impulse control disorders", "Monoamine oxidase B inhibition; caution with tyramine-rich foods", "Serotonin reuptake inhibition; caution with hyponatraemia", "Central acetylcholinesterase inhibition; caution with bradycardia and peptic ulcer disease"]', 0, 4, '## The cholinergic hypothesis

Alzheimer disease involves loss of cholinergic neurones in the nucleus basalis of Meynert. Inhibiting acetylcholinesterase raises synaptic acetylcholine and gives a modest symptomatic benefit; it does not alter the underlying disease.

| Drug | Class | Stage |
|---|---|---|
| Donepezil | reversible acetylcholinesterase inhibitor, once daily | mild to severe |
| Rivastigmine | acetyl and butyrylcholinesterase inhibitor; patch available | mild to moderate; also Parkinson dementia |
| Galantamine | cholinesterase inhibitor plus nicotinic modulation | mild to moderate |
| Memantine | NMDA receptor antagonist | moderate to severe, or when cholinesterase inhibitors are not tolerated |

```flow
Raised peripheral acetylcholine
   -> bradycardia, syncope, AV block
   -> increased gastric acid -> ulceration, bleeding
   -> nausea, vomiting, diarrhoea, anorexia, weight loss
   -> urinary frequency
   -> vivid dreams and insomnia
   -> muscle cramps
```

> **Key point:** Cholinesterase inhibitors are used with care in bradycardia, sick sinus syndrome, AV block, asthma or COPD, peptic ulcer disease and in patients on beta blockers or rate-limiting calcium channel blockers. An electrocardiogram before starting is good practice in older patients.

## What to avoid in dementia

Antipsychotics increase stroke and mortality in dementia and are used only for severe distress or risk, at the lowest dose and for the shortest time. Antimuscarinics of any kind worsen cognition and directly oppose the cholinesterase inhibitor.', '{"0": "That describes memantine, which is a different drug used in moderate to severe disease; donepezil is a cholinesterase inhibitor.\n\n**Would be correct if** the drug had been memantine, whose dose is reduced in renal impairment.", "1": "Dopamine agonism and impulse control disorders belong to Parkinson disease treatment with pramipexole or ropinirole.\n\n**Would be correct if** the patient had had Parkinson disease treated with a dopamine agonist and had developed gambling or hypersexuality.", "2": "MAO-B inhibition describes selegiline and rasagiline in Parkinson disease, and the tyramine (cheese) reaction belongs to non-selective MAO inhibitors used in depression.\n\n**Would be correct if** the drug had been phenelzine or tranylcypromine.", "3": "Serotonin reuptake inhibition and hyponatraemia describe SSRIs; these are used for depression in dementia but are not donepezil''s mechanism.\n\n**Would be correct if** the patient had been started on sertraline for coexisting depression."}'),
  ('PHA-0054', 'Pharmacology', 'Central nervous system drugs', 'Migraine pharmacology', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with migraine and known ischaemic heart disease needs acute treatment. Which drug must be avoided, and why?', '["Paracetamol, because it reduces coronary perfusion", "Sumatriptan, because 5HT1B mediated vasoconstriction can provoke myocardial ischaemia", "Metoclopramide, because it constricts the coronary arteries", "Naproxen, because it blocks 5HT1B receptors", "Ondansetron, because it is a potent vasoconstrictor"]', 1, 1, '## Triptans and the coronary circulation

```flow
Sumatriptan
   -> 5HT1B agonist on cranial vessels -> vasoconstriction (therapeutic)
   -> 5HT1D agonist on trigeminal nerve endings -> less CGRP release
   -> BUT 5HT1B receptors also sit on CORONARY arteries
      -> coronary vasoconstriction
      -> angina or infarction in established coronary disease
```

Contraindications to triptans:

| Contraindication | Reason |
|---|---|
| Ischaemic heart disease, previous infarction | coronary constriction |
| Uncontrolled hypertension | further pressure rise |
| Previous stroke or transient ischaemic attack | cerebral constriction |
| Peripheral vascular disease | limb ischaemia |
| Hemiplegic or basilar migraine | vascular risk |
| Within 24 h of ergotamine, or 2 weeks of an MAO inhibitor | additive vasoconstriction |

> **Key point:** Ergot alkaloids (ergotamine) are even more strongly vasoconstricting and are contraindicated for the same reasons, as well as in pregnancy, where they cause uterine contraction.

## Safe alternatives and prevention

In coronary disease, use paracetamol or an NSAID with an antiemetic (metoclopramide also helps gastric stasis and absorption). For prevention, propranolol, topiramate, amitriptyline or candesartan are used; CGRP monoclonal antibodies (erenumab, fremanezumab) do not cause the vasoconstriction of triptans and are an option in vascular disease.', '{"0": "Paracetamol has no vascular action and is one of the safest acute treatments in a patient with coronary disease.\n\n**Would be correct if** the question had asked about hepatotoxicity in overdose or in a malnourished patient.", "2": "Metoclopramide is an antiemetic and prokinetic that improves absorption of oral analgesia in migraine; it does not constrict coronary arteries. Its concerns are dystonia and tardive dyskinesia.\n\n**Would be correct if** the patient had been young and had developed an acute dystonic reaction.", "3": "Naproxen is a cyclo-oxygenase inhibitor with no 5HT1B activity. NSAIDs do carry some cardiovascular risk and cause fluid retention, but that is a different mechanism from the one described.\n\n**Would be correct if** the question had asked which NSAID has the most favourable cardiovascular profile, where naproxen is generally regarded as the safest.", "4": "Ondansetron is a 5HT3 antagonist used for nausea; it has no vasoconstrictor action, though it does prolong the QT interval.\n\n**Would be correct if** the question had asked about QT prolongation in a patient on multiple QT-prolonging drugs."}'),
  ('PHA-0055', 'Pharmacology', 'Central nervous system drugs', 'Sedative hypnotics', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'An elderly patient is prescribed zopiclone for insomnia and falls at night, sustaining a hip fracture. Which property of this drug class most contributed, and what is the preferred approach to chronic insomnia in older people?', '["Antimuscarinic blurred vision; an antimuscarinic sedative should be used instead", "Orthostatic hypotension from alpha blockade; fludrocortisone should be added", "Peripheral neuropathy from prolonged use; vitamin B12 should be given", "Extrapyramidal rigidity; procyclidine should be added", "Residual sedation with impaired balance and reaction time; sleep hygiene and cognitive behavioural therapy are preferred"]', 0, 4, '## Why Z-drugs cause falls

Zopiclone, zolpidem and zaleplon act at the benzodiazepine site of the GABA-A receptor (preferentially the alpha 1 subunit). They are not structurally benzodiazepines but share their hazards.

```flow
GABA-A potentiation overnight
   -> sedation persists into the night and early morning
   -> impaired balance, slowed reaction time, confusion
   -> nocturia + poor lighting + sedation
   -> fall -> hip fracture
```

| Hazard | Note |
|---|---|
| Falls and fractures | the dominant risk in older people |
| Daytime drowsiness, driving impairment | legally relevant |
| Tolerance within weeks | effect wanes |
| Dependence and rebound insomnia | withdrawal worse than the original problem |
| Anterograde amnesia | zolpidem particularly |
| Delirium | in the frail and cognitively impaired |
| Respiratory depression | with opioids or alcohol; a recognised fatal combination |

> **Key point:** Hypnotics should be used for no more than 2 to 4 weeks, at the lowest dose, and ideally intermittently. For chronic insomnia, cognitive behavioural therapy for insomnia (CBT-I) is more effective than any drug in the long term and has no fall risk.

## Deprescribing

Benzodiazepines and Z-drugs are tapered slowly, often over weeks to months, converting to an equivalent dose of diazepam where necessary; abrupt withdrawal can cause seizures.', '{"0": "Z-drugs are not antimuscarinic, and sedating antimuscarinics such as diphenhydramine or promethazine are among the worst choices in older people because they cause delirium, retention and constipation.\n\n**Would be correct if** the question had asked which over-the-counter sleep aids should be avoided in the elderly.", "1": "Zopiclone does not block alpha receptors, and fludrocortisone is a treatment for orthostatic hypotension in autonomic failure, not for drug-induced sedation.\n\n**Would be correct if** the patient had had neurogenic orthostatic hypotension confirmed on lying and standing measurements.", "2": "Peripheral neuropathy is not a feature of Z-drugs; it is associated with isoniazid, metronidazole, vincristine, amiodarone and nitrofurantoin.\n\n**Would be correct if** the patient had developed glove-and-stocking sensory loss on one of those drugs.", "3": "Extrapyramidal effects follow dopamine blockade by antipsychotics or metoclopramide, not GABA-A potentiation.\n\n**Would be correct if** the patient had been given an antipsychotic for night-time agitation and had developed rigidity and tremor."}'),
  ('PHA-0056', 'Pharmacology', 'Central nervous system drugs', 'Antidepressant pharmacology', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient taking an SSRI is started on tramadol for back pain and within hours becomes agitated with sustained clonus, hyperreflexia, dilated pupils, diarrhoea and a temperature of 38.8 degrees. Which drug is the specific antidote?', '["Dantrolene, which blocks calcium release from the sarcoplasmic reticulum", "Bromocriptine, a dopamine agonist", "Physostigmine, a central anticholinesterase", "Flumazenil, a benzodiazepine antagonist", "Cyproheptadine, a 5HT2A antagonist"]', 0, 4, '## Serotonin syndrome

```flow
SSRI (reduces serotonin reuptake)
 + tramadol (also inhibits serotonin reuptake and releases serotonin)
   -> excess serotonin at 5HT2A and 5HT1A receptors
   -> ONSET WITHIN HOURS
      Neuromuscular: clonus (especially ocular and inducible), hyperreflexia, tremor, rigidity
      Autonomic: fever, sweating, tachycardia, dilated pupils, DIARRHOEA
      Mental state: agitation, anxiety, confusion
```

Management:

| Step | Action |
|---|---|
| 1 | stop all serotonergic drugs |
| 2 | benzodiazepines for agitation and to reduce tone |
| 3 | active cooling and fluids |
| 4 | cyproheptadine (5HT2A antagonist) in moderate to severe cases |
| 5 | intubation, paralysis with a non-depolarising agent in severe hyperthermia; avoid suxamethonium (hyperkalaemia) |

Drug combinations that cause it:

| Combination | Risk |
|---|---|
| SSRI + MAO inhibitor | highest; a 2-week washout is required (5 weeks for fluoxetine) |
| SSRI or SNRI + tramadol, pethidine, fentanyl | common clinical trap |
| SSRI + linezolid (a weak MAO inhibitor) | often missed |
| SSRI + triptan, St John''s wort, lithium, metoclopramide | additive |

> **Key point:** Inducible or sustained CLONUS is the single most useful sign. Neuroleptic malignant syndrome gives lead-pipe rigidity without clonus, normal pupils and an onset over days.

## Antidepressant discontinuation

Stopping an SSRI abruptly, especially paroxetine or venlafaxine (short half-lives), causes dizziness, electric-shock sensations, insomnia and flu-like symptoms. Fluoxetine''s long half-life makes this least likely.', '{"0": "Dantrolene is used in malignant hyperthermia and in neuroleptic malignant syndrome; it may be used as a last resort for extreme hyperthermia but is not the specific antidote for serotonin excess.\n\n**Would be correct if** the patient had developed masseter spasm and a rising end-tidal carbon dioxide under anaesthesia.", "1": "Bromocriptine restores dopaminergic tone in neuroleptic malignant syndrome and would be actively harmful here, as dopamine agonists can worsen serotonin syndrome.\n\n**Would be correct if** the patient had developed rigidity and fever over days on haloperidol.", "2": "Physostigmine treats antimuscarinic poisoning, which gives dry skin, absent bowel sounds and retention; here the bowel sounds are overactive and there is diarrhoea.\n\n**Would be correct if** the patient had taken datura or an antihistamine overdose with a dry, flushed, delirious presentation.", "3": "Flumazenil reverses benzodiazepines, which are part of the treatment here; giving it would remove useful sedation and could provoke seizures.\n\n**Would be correct if** the presentation had been isolated benzodiazepine oversedation."}'),
  ('PHA-0057', 'Pharmacology', 'Central nervous system drugs', 'Muscle relaxants and spasticity', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with multiple sclerosis has disabling lower limb spasticity. Which drug acts as a GABA-B receptor agonist in the spinal cord, and what must be avoided when stopping it?', '["Baclofen; it must never be stopped abruptly because withdrawal causes rebound spasticity, seizures and autonomic instability", "Dantrolene; it can be stopped abruptly with no consequence", "Tizanidine; it works by blocking GABA-B receptors", "Diazepam; it acts at GABA-B receptors in the muscle itself", "Botulinum toxin; it is a systemic GABA-B agonist"]', 0, 0, '## Drugs for spasticity

| Drug | Site and mechanism |
|---|---|
| Baclofen | GABA-B agonist in the spinal cord; reduces excitatory transmitter release from afferents |
| Tizanidine | central alpha 2 agonist; reduces spinal excitatory transmission; causes sedation, dry mouth, raised transaminases |
| Dantrolene | acts on the MUSCLE: blocks calcium release from the sarcoplasmic reticulum; risk of hepatotoxicity |
| Diazepam | GABA-A potentiation; effective but sedating and dependence forming |
| Botulinum toxin | local: blocks acetylcholine release at the neuromuscular junction (SNAP-25 cleavage) |

```flow
Abrupt baclofen withdrawal (particularly intrathecal)
   -> rebound spasticity far worse than baseline
   -> fever, agitation, hallucinations
   -> seizures, rhabdomyolysis
   -> can be fatal
   => always taper; treat an interrupted intrathecal pump as an emergency
```

> **Key point:** Dantrolene is the only one of these that acts directly on skeletal muscle, which is why it is also the treatment for malignant hyperthermia. It requires monitoring of liver function because of a risk of fatal hepatitis.

## Choosing between them

Baclofen or tizanidine for generalised spasticity; botulinum toxin for focal spasticity or a troublesome single muscle group; intrathecal baclofen for severe spasticity unresponsive to oral treatment.', '{"1": "Dantrolene acts on skeletal muscle rather than GABA-B receptors, and its main safety issue is hepatotoxicity requiring liver monitoring, not a withdrawal syndrome.\n\n**Would be correct if** the question had asked which antispasticity drug acts directly on the muscle and needs liver monitoring.", "2": "Tizanidine is a central alpha 2 agonist, not a GABA-B blocker; blocking GABA-B would increase excitability and worsen spasticity.\n\n**Would be correct if** the question had asked which antispasticity agent shares its mechanism with clonidine.", "3": "Diazepam acts at GABA-A receptors in the central nervous system, not GABA-B receptors in muscle, and muscle has no GABA receptors.\n\n**Would be correct if** the question had asked which drug reduces spasticity by potentiating GABA-A, where diazepam is the answer.", "4": "Botulinum toxin is injected locally and blocks acetylcholine release at the neuromuscular junction; it has no systemic GABA activity.\n\n**Would be correct if** the question had asked about treatment of focal spasticity, cervical dystonia or blepharospasm."}'),
  ('PHA-0058', 'Pharmacology', 'Central nervous system drugs', 'Antiemetics and the vomiting centre', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient receiving cisplatin chemotherapy needs prophylaxis against acute severe vomiting. Which drug combination targets the main mechanism involved?', '["An antimuscarinic patch alone", "An antihistamine such as cyclizine alone", "A 5HT3 antagonist with dexamethasone and an NK1 receptor antagonist", "A D2 antagonist such as prochlorperazine alone", "A benzodiazepine alone, since the vomiting is anticipatory"]', 2, 2, '## Mapping emetogenic pathways to drugs

| Pathway or receptor | Trigger | Drug |
|---|---|---|
| 5HT3 on vagal afferents and in the area postrema | chemotherapy, radiotherapy, postoperative | ondansetron, granisetron, palonosetron |
| NK1 (substance P) | delayed phase of chemotherapy vomiting | aprepitant, fosaprepitant |
| D2 in the chemoreceptor trigger zone | drugs, metabolic causes, opioids | metoclopramide, domperidone, prochlorperazine |
| H1 and muscarinic in the vestibular system | motion sickness, vertigo, middle ear disease | cyclizine, promethazine, hyoscine |
| Corticosteroid (mechanism unclear) | chemotherapy, raised intracranial pressure | dexamethasone |
| Cortical, anticipatory | anxiety | lorazepam |

```flow
Cisplatin (highly emetogenic)
   -> massive serotonin release from gut enterochromaffin cells
      -> 5HT3 receptors on vagal afferents -> ACUTE vomiting (0 to 24 h)
   -> substance P acting at central NK1 receptors -> DELAYED vomiting (24 to 120 h)
Triple therapy: 5HT3 antagonist + dexamethasone + NK1 antagonist
   (olanzapine added for the highest risk regimens)
```

> **Key point:** The acute and delayed phases have different mechanisms, so a 5HT3 antagonist alone leaves the patient unprotected after the first day. An NK1 antagonist is needed for the delayed phase.

## Adverse effects to remember

Ondansetron causes constipation, headache and QT prolongation. Metoclopramide causes acute dystonia in the young and tardive dyskinesia with prolonged use, so it is limited to 5 days. Aprepitant inhibits CYP3A4 and interacts with dexamethasone and warfarin.', '{"0": "Hyoscine patches are for motion sickness and secretions; the vestibular pathway is not the one activated by cisplatin.\n\n**Would be correct if** the patient had had motion sickness or vertigo of vestibular origin.", "1": "Antihistamines act on the vestibular pathway and are weak in chemotherapy-induced vomiting.\n\n**Would be correct if** the patient had had vomiting from labyrinthitis or Meniere disease.", "3": "A D2 antagonist alone is insufficient for highly emetogenic chemotherapy, although metoclopramide has a role in opioid-induced and gastric stasis vomiting.\n\n**Would be correct if** the vomiting had been due to opioids or gastroparesis.", "4": "Benzodiazepines help anticipatory nausea, which is a conditioned response arising before chemotherapy; they do not prevent the acute pharmacological emesis of cisplatin.\n\n**Would be correct if** the patient had vomited on arriving at the day unit before any drug was given."}'),
  ('PHA-0059', 'Pharmacology', 'Central nervous system drugs', 'Drug interactions in neuropsychiatry', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on sodium valproate for epilepsy is started on lamotrigine, and within three weeks develops a widespread rash with mucosal ulceration and fever. Which interaction explains the risk, and how should lamotrigine have been introduced?', '["Valproate inhibits lamotrigine glucuronidation, roughly doubling its level; lamotrigine should be started at half the usual dose and titrated more slowly", "Valproate induces lamotrigine metabolism, so a higher starting dose is needed", "Lamotrigine displaces valproate from albumin, raising valproate toxicity", "The two drugs have no interaction; the rash is coincidental", "Valproate blocks renal excretion of lamotrigine, which is cleared unchanged by the kidney"]', 0, 0, '## The interaction

Lamotrigine is cleared by glucuronidation (UGT1A4). Valproate is a potent inhibitor of glucuronidation.

```flow
Lamotrigine alone               -> start 25 mg daily, double every 2 weeks
Lamotrigine + valproate         -> level roughly DOUBLED
                                -> start 25 mg ALTERNATE days, titrate more slowly
Lamotrigine + enzyme inducer
 (carbamazepine, phenytoin)     -> level roughly HALVED
                                -> start 50 mg daily, faster titration
```

| Risk factor for lamotrigine rash | Effect |
|---|---|
| Rapid dose escalation | strongest risk factor |
| Concurrent valproate | doubles the level |
| Age under 16 years | higher risk |
| Previous antiepileptic rash | higher risk |

| Severity of rash | Action |
|---|---|
| Mild, non-progressive, no systemic features | may continue with close review |
| Any mucosal involvement, fever, blistering, lymphadenopathy, eosinophilia | STOP immediately, never rechallenge |

> **Key point:** This presentation (rash with mucosal ulceration and fever) is Stevens-Johnson syndrome. Lamotrigine must be stopped at once and never restarted. Slow titration is the single most effective way to prevent it.

## The other serious drug rashes

Carbamazepine (strongly linked to HLA-B*1502 in people of Han Chinese and South East Asian descent), allopurinol (HLA-B*5801), sulphonamides, nevirapine and abacavir (HLA-B*5701, hypersensitivity, mandatory testing before use).', '{"1": "Valproate inhibits rather than induces glucuronidation, so the dose must be halved, not raised. Starting higher would make Stevens-Johnson syndrome far more likely.\n\n**Would be correct if** the co-prescribed drug had been carbamazepine or phenytoin, which do induce metabolism and require a higher starting dose.", "2": "Valproate is the highly protein-bound drug of the pair, and displacement is not the mechanism here; the interaction is metabolic. Valproate toxicity would present with tremor, weight gain, hair loss, hyperammonaemia or hepatotoxicity, not this rash.\n\n**Would be correct if** the question had asked why valproate''s free fraction rises in hypoalbuminaemia, for example in liver disease.", "3": "The interaction is well established and clinically important; the timing (three weeks into titration) fits it exactly.\n\n**Would be correct if** the rash had appeared after years of stable treatment with an obvious alternative cause.", "4": "Lamotrigine is cleared by hepatic glucuronidation, not unchanged by the kidney, so renal handling is not the mechanism.\n\n**Would be correct if** the drug had been levetiracetam or gabapentin, which are renally cleared and need dose reduction in renal impairment."}'),
  ('PHA-0060', 'Pharmacology', 'Central nervous system drugs', 'Opioid antagonists and overdose', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient found unresponsive with a respiratory rate of 5 and pinpoint pupils is given intravenous naloxone and wakes immediately. Thirty minutes later the respiratory depression returns. Which explanation is correct?', '["Naloxone has induced tolerance at the opioid receptor", "The patient has taken a second overdose while unobserved", "Naloxone has a much shorter half-life than the opioid taken, so an infusion or repeated doses are needed", "Naloxone has been metabolised into an opioid agonist", "The opioid has been displaced into the cerebrospinal fluid, where it acts for longer"]', 2, 2, '## The half-life mismatch

| Drug | Duration of action |
|---|---|
| Naloxone (IV) | 20 to 90 min |
| Morphine | 3 to 6 h |
| Methadone | 15 to 60 h |
| Modified-release oxycodone or morphine | 12 h or more |
| Fentanyl patch | depot in skin, 24 h or more after removal |

```flow
Naloxone bolus
   -> competitive displacement from mu receptors
   -> immediate reversal
   -> naloxone cleared in under an hour
   -> opioid still present and still bound
   -> RE-NARCOTISATION
   => titrated infusion, usually about two thirds of the effective bolus per hour
   => observe for at least 6 h, far longer for methadone or modified-release preparations
```

> **Key point:** Patients reversed with naloxone must never be discharged straight from the emergency department after a single bolus, particularly after methadone or a long-acting preparation. Death from re-narcotisation after apparent recovery is well documented.

## Dosing in practice

In a dependent patient, naloxone is titrated in small increments (100 to 200 micrograms) aiming to restore adequate respiration rather than full consciousness, because full reversal precipitates an acute withdrawal state with agitation, vomiting and, rarely, pulmonary oedema.', '{"0": "Tolerance develops over days to weeks of agonist exposure and is not produced by a single dose of an antagonist.\n\n**Would be correct if** the question had asked why a long-term opioid user needs escalating doses for the same analgesia.", "1": "The patient was unresponsive and then under observation, so a further self-administered dose does not explain a predictable 30-minute pattern; the pharmacokinetic mismatch does.\n\n**Would be correct if** the patient had been unobserved with access to further drug and a changing clinical picture that did not fit naloxone''s duration.", "3": "Naloxone has no active agonist metabolites; it is a pure competitive antagonist.\n\n**Would be correct if** the drug had been codeine or tramadol, which are prodrugs converted to active agonists.", "4": "Opioid is not displaced into a cerebrospinal fluid reservoir; it remains in plasma and tissues and simply re-occupies the receptors as naloxone is cleared.\n\n**Would be correct if** the question had concerned intrathecal morphine, where rostral spread in cerebrospinal fluid genuinely causes delayed respiratory depression up to 24 hours later."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pharmacology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHA-0041' AND 'PHA-0060';

INSERT INTO question_counters (prefix, n) VALUES ('PHA', 60) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 60);
