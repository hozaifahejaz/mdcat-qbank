-- PGET Paper II and FCPS Part 1: Medicine, Psychiatry, 20 questions (MED-0201 to MED-0220).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0201', 'Medicine', 'Psychiatry', 'Major depression treatment', 'easy', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 34-year-old woman has 2 months of low mood, loss of interest, early morning waking, poor appetite with weight loss, poor concentration and feelings of worthlessness. She has no psychotic features, no history of mania and no active suicidal plans. She has no medical illness. What is the first-line drug treatment, alongside psychological therapy?', '["Lithium", "Diazepam", "Haloperidol", "A monoamine oxidase inhibitor (phenelzine)", "An SSRI such as sertraline"]', 0, 4, '## Depression (DSM-5: 5+ symptoms for 2 weeks, including low mood or anhedonia)

```flow
Moderate to severe depression
   => SSRI (SERTRALINE, citalopram, fluoxetine) + CBT
      - effect in 2 to 4 weeks; review at 2 weeks (under 25s: 1 week,
        early suicidality warning)
      - continue at least 6 months after remission
        (2 years if recurrent)
   => no response at adequate dose after 4 to 6 weeks:
      switch (another SSRI, SNRI venlafaxine, mirtazapine) or augment
      (lithium, antipsychotic)
   => severe with psychosis/catatonia/not eating or drinking -> ECT
   STOP gradually (discontinuation syndrome; paroxetine worst)
```

| SSRI cautions | |
|---|---|
| Hyponatraemia (elderly) | SIADH |
| GI bleeding (with NSAIDs) | Add PPI |
| Citalopram | QT prolongation |
| Serotonin syndrome | With tramadol, triptans, MAOIs |
| Pregnancy | Sertraline often preferred |

> Key point: an SSRI such as sertraline, with psychological therapy, is first-line for moderate to severe depression.', '{"0": "Lithium is an augmenting agent in resistant depression or a mood stabiliser in bipolar disorder, not first-line for unipolar depression.\n\n**Would be correct if** she had bipolar disorder, or depression that had not responded to two antidepressants.", "1": "Benzodiazepines do not treat depression and cause dependence.\n\n**Would be correct if** short-term relief of severe acute anxiety or alcohol withdrawal were needed.", "2": "Antipsychotics are added only if there are psychotic features.\n\n**Would be correct if** she had psychotic depression with mood-congruent delusions, combined with an antidepressant.", "3": "MAOIs are reserved for treatment-resistant or atypical depression because of dietary (tyramine) and drug interactions.\n\n**Would be correct if** she had atypical depression resistant to several other antidepressants, under specialist care."}'),
  ('MED-0202', 'Medicine', 'Psychiatry', 'Neuroleptic malignant syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 28-year-old man with schizophrenia was started on haloperidol 5 days ago. He now has temperature 40 °C, severe ''lead-pipe'' rigidity, fluctuating consciousness, sweating, labile blood pressure and CK of 18,000 U/L. Reflexes are normal and there is no clonus. What is the most likely diagnosis and immediate action?', '["Serotonin syndrome: give cyproheptadine", "Neuroleptic malignant syndrome: stop the antipsychotic, cool, IV fluids, and consider dantrolene or bromocriptine", "Anticholinergic toxicity: give physostigmine", "Catatonic schizophrenia: increase haloperidol", "Acute dystonia: give procyclidine and continue haloperidol"]', 1, 1, '## NMS versus serotonin syndrome

| | NMS | Serotonin syndrome |
|---|---|---|
| Drug | Dopamine ANTAGONISTS (antipsychotics, metoclopramide), or stopping levodopa | Serotonergic: SSRIs, MAOIs, tramadol, triptans, MDMA, linezolid |
| Onset | Days to weeks | HOURS |
| Muscles | LEAD-PIPE RIGIDITY, bradyreflexia | HYPERREFLEXIA, CLONUS (inducible, ocular), tremor |
| Other | High CK, high WCC | Diarrhoea, dilated pupils, agitation |
| Treatment | Stop drug, cool, fluids; DANTROLENE, BROMOCRIPTINE | Stop drug, BENZODIAZEPINES, CYPROHEPTADINE |

```flow
NMS
   => STOP antipsychotic; ICU; cooling; IV fluids (rhabdomyolysis -> AKI)
   => benzodiazepines; DANTROLENE (muscle) and/or BROMOCRIPTINE (D2 agonist)
   => after recovery: wait at least 2 weeks; restart a low-potency
      atypical cautiously
```

> Key point: fever, lead-pipe rigidity, autonomic instability and high CK after starting an antipsychotic is neuroleptic malignant syndrome; stop the drug and support.', '{"0": "Serotonin syndrome causes hyperreflexia and clonus within hours of a serotonergic drug, not lead-pipe rigidity after haloperidol.\n\n**Would be correct if** he had taken tramadol with an SSRI and developed agitation, clonus, hyperreflexia and diarrhoea.", "2": "Anticholinergic toxicity causes hot DRY skin, dilated pupils, urinary retention and absent bowel sounds, without lead-pipe rigidity or a CK of 18,000.\n\n**Would be correct if** he had taken an overdose of an antihistamine or an anticholinergic drug and had delirium with dry flushed skin and mydriasis, where physostigmine can be used in selected cases.", "3": "Increasing haloperidol in NMS can be fatal.\n\n**Would be correct if** he had catatonia without fever, rigidity from NMS or raised CK, though even catatonia is treated first with lorazepam.", "4": "Acute dystonia causes sustained muscle spasms (torticollis, oculogyric crisis) without fever or high CK.\n\n**Would be correct if** he had a painful fixed upward gaze within days of haloperidol but no fever."}'),
  ('MED-0203', 'Medicine', 'Psychiatry', 'Lithium toxicity', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 52-year-old woman on lithium for bipolar disorder was recently started on bendroflumethiazide and ibuprofen. She has vomiting, diarrhoea, coarse tremor, ataxia, slurred speech and confusion. Lithium level is 3.2 mmol/L and creatinine has doubled. What is the best treatment?', '["Activated charcoal", "Stop lithium, IV fluids and arrange haemodialysis", "Continue lithium and give propranolol for the tremor", "Give furosemide to increase lithium excretion", "Sodium bicarbonate to alkalinise the urine"]', 1, 1, '## Lithium

| Level (12 h post-dose) | |
|---|---|
| Therapeutic | 0.4 to 1.0 mmol/L |
| Toxic | Over 1.5 |
| Severe | Over 2.5 |

```flow
Narrow therapeutic index; excreted by the KIDNEY (handled like sodium)
   Toxicity triggers: DEHYDRATION, vomiting/diarrhoea, AKI,
      THIAZIDES, NSAIDs, ACE inhibitors/ARBs, low-salt diet
   -> GI upset, COARSE tremor (fine tremor is a normal side-effect),
      ataxia, dysarthria, confusion, hyperreflexia, seizures, coma
   => STOP lithium (and interacting drugs)
   => IV 0.9% saline
   => HAEMODIALYSIS: level over 4 (or over 2.5 with neuro signs or
      renal impairment)
   => charcoal does NOT bind lithium; whole bowel irrigation for
      modified-release overdose
Long term: hypothyroidism, nephrogenic DI, CKD, hyperparathyroidism,
   weight gain; Ebstein anomaly in pregnancy
```

> Key point: severe lithium toxicity with neurological signs and AKI is treated by stopping lithium, IV fluids and haemodialysis; charcoal does not bind lithium.', '{"0": "Activated charcoal does not adsorb lithium or other metals.\n\n**Would be correct if** she had taken an overdose of a charcoal-binding drug such as a tricyclic within an hour.", "2": "Continuing lithium worsens toxicity.\n\n**Would be correct if** she had a fine tremor at a THERAPEUTIC level, a common side-effect sometimes treated with propranolol.", "3": "Loop diuretics cause volume depletion and increase lithium reabsorption.\n\n**Would be correct if** she were fluid overloaded with normal lithium levels.", "4": "Alkalinisation helps salicylate poisoning, not lithium.\n\n**Would be correct if** she had aspirin poisoning with a high salicylate level."}'),
  ('MED-0204', 'Medicine', 'Psychiatry', 'Treatment-resistant schizophrenia', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 30-year-old man with schizophrenia still has persistent auditory hallucinations and delusions despite adequate trials of risperidone and then olanzapine, each for 6 weeks at therapeutic doses with good adherence. Which drug is indicated, and what monitoring is essential?', '["Haloperidol depot, with lithium level monitoring", "Clozapine, with regular full blood count monitoring for agranulocytosis", "Diazepam, with liver function tests", "Fluoxetine, with sodium monitoring", "Aripiprazole, with no monitoring needed"]', 1, 1, '## Schizophrenia

```flow
Positive symptoms (hallucinations, delusions, thought disorder)
 + negative symptoms (blunted affect, alogia, avolition) for 6 months
   => ANTIPSYCHOTIC (atypical first-line) + CBTp + family intervention
   => adherence poor -> DEPOT (long-acting injection)
   => TREATMENT-RESISTANT: no response to 2 antipsychotics
      (at least one atypical) at adequate dose/duration
      -> CLOZAPINE (most effective; reduces suicide)
```

| Clozapine adverse effects | Monitoring |
|---|---|
| AGRANULOCYTOSIS (about 1%) | FBC WEEKLY for 18 weeks, then 2-weekly to 1 year, then monthly |
| Myocarditis/cardiomyopathy | Troponin, CRP early; ECG |
| Constipation -> ileus (can kill) | Laxatives |
| Seizures, hypersalivation, weight gain/diabetes | Glucose, lipids |
| Smoking changes levels | Stopping smoking raises levels |

> Key point: schizophrenia unresponsive to two antipsychotics is treated with clozapine, which needs regular blood count monitoring for agranulocytosis.', '{"0": "A depot helps poor adherence, not true treatment resistance; lithium monitoring is irrelevant.\n\n**Would be correct if** his symptoms relapsed because he kept stopping oral medication (depot), without lithium.", "2": "Benzodiazepines do not treat psychosis long term.\n\n**Would be correct if** short-term sedation were needed for acute agitation or catatonia.", "3": "Antidepressants do not treat positive psychotic symptoms.\n\n**Would be correct if** he had comorbid depression after psychosis was controlled.", "4": "Aripiprazole is another standard antipsychotic; after two failures, clozapine is indicated. All antipsychotics need metabolic monitoring.\n\n**Would be correct if** he were having a FIRST episode and was concerned about weight gain or hyperprolactinaemia."}'),
  ('MED-0205', 'Medicine', 'Psychiatry', 'Acute mania', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 26-year-old man has a week of not sleeping, pressured speech, flight of ideas, grandiose plans to buy several companies and reckless spending. He was started on sertraline a month ago for depression. He has no psychotic features. What is the best immediate management?', '["Increase sertraline", "Add a second antidepressant", "Lamotrigine alone for acute mania", "Cognitive behavioural therapy alone", "Stop sertraline and start an antipsychotic (e.g. olanzapine or quetiapine)"]', 0, 4, '## Bipolar disorder

```flow
MANIA: 1 week+ elevated/irritable mood, less need for sleep,
   grandiosity, pressured speech, flight of ideas, risk-taking
   (+/- psychosis; HYPOMANIA: 4 days, no psychosis, no marked impairment)
   Antidepressants can SWITCH a bipolar patient into mania
   => STOP ANTIDEPRESSANT
   => ANTIPSYCHOTIC: haloperidol, olanzapine, quetiapine, risperidone
   => add lithium or valproate if inadequate (valproate: not in women
      who may become pregnant)
   => short-term benzodiazepine for agitation/sleep
   LONG TERM: LITHIUM (best evidence, reduces suicide)
   Bipolar depression: quetiapine, olanzapine + fluoxetine, lamotrigine
```

> Key point: acute mania is treated by stopping any antidepressant and starting an antipsychotic; lithium is the main long-term mood stabiliser.', '{"0": "Antidepressants can drive mania further.\n\n**Would be correct if** this were unipolar depression only partly responding to a low dose of sertraline.", "1": "Adding antidepressants worsens mania.\n\n**Would be correct if** he had treatment-resistant unipolar depression, with no history of mania.", "2": "Lamotrigine prevents bipolar DEPRESSION but does not treat acute mania.\n\n**Would be correct if** the question were about preventing depressive relapses in bipolar disorder.", "3": "Acute mania needs medication; therapy alone is ineffective in this state.\n\n**Would be correct if** used for relapse prevention once he is euthymic, alongside a mood stabiliser."}'),
  ('MED-0206', 'Medicine', 'Psychiatry', 'Delirium', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'An 84-year-old woman on a surgical ward 2 days after a hip fracture repair is suddenly agitated at night, pulling at her cannula, and believes the nurses are trying to poison her. In the morning she is drowsy. Her attention is poor (cannot say the months backwards). Her family says she was fully independent and sharp before. What is the most appropriate first step?', '["Start donepezil for dementia", "Give regular haloperidol as the first-line treatment", "Use physical restraints at night", "Look for and treat the underlying causes (infection, pain, urinary retention, constipation, drugs, electrolytes), with non-drug measures", "Diagnose late-onset schizophrenia and refer to psychiatry"]', 3, 3, '## Delirium versus dementia

| | Delirium | Dementia |
|---|---|---|
| Onset | ACUTE (hours to days) | Insidious (months to years) |
| Course | FLUCTUATING, worse at night | Slowly progressive |
| ATTENTION | IMPAIRED (key) | Preserved until late |
| Consciousness | Altered (hyper- or HYPOactive) | Clear |
| Reversible | Usually | Mostly not |

```flow
Screen: 4AT; CAM
   -> causes ("PINCH ME"): Pain, Infection, Nutrition, Constipation,
      Hydration, Medication (opioids, anticholinergics, benzos),
      Environment; urinary retention, hypoxia, electrolytes, alcohol
      withdrawal, sleep
   => TREAT THE CAUSE
   => non-drug: reorientation, glasses/hearing aids, family,
      lighting, sleep, mobilise, avoid catheters and ward moves
   => drugs ONLY if distressed or a danger: low-dose haloperidol
      SHORT term (avoid in Parkinson/Lewy body: use lorazepam/quetiapine)
```

> Key point: delirium (acute, fluctuating, inattention) is managed by finding and treating the cause with supportive non-drug measures; sedatives are a last resort.', '{"0": "Her history is of normal cognition with an acute change; this is delirium, not dementia.\n\n**Would be correct if** she had 2 years of gradually worsening memory with a diagnosis of mild Alzheimer disease.", "1": "Antipsychotics are only for severe distress or danger, short term, at the lowest dose.\n\n**Would be correct if** after addressing causes she remained a danger to herself and others despite non-drug measures.", "2": "Restraints worsen agitation, injuries and delirium.\n\n**Would be correct if** there were an immediate threat to life that could not be managed any other way, briefly and under legal safeguards.", "4": "New psychosis at 84 with fluctuating attention after surgery is delirium until proven otherwise.\n\n**Would be correct if** an older woman had months of persistent persecutory delusions with clear consciousness and intact attention."}'),
  ('MED-0207', 'Medicine', 'Psychiatry', 'Alcohol withdrawal and delirium tremens', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 48-year-old man admitted 2 days ago for a leg fracture drinks a bottle of vodka a day. He is now confused, tremulous, sweaty and seeing insects on the walls. Pulse 124, temperature 38.0 °C. What is the treatment of choice?', '["Haloperidol alone", "Carbamazepine as the main treatment for delirium tremens", "Naltrexone", "Benzodiazepine (oral chlordiazepoxide, or IV lorazepam if severe) plus IV thiamine", "Disulfiram"]', 3, 3, '## Alcohol withdrawal timeline

| Time after last drink | Feature |
|---|---|
| 6 to 12 h | Tremor, sweating, anxiety, tachycardia |
| 12 to 24 h | Alcoholic hallucinosis (clear consciousness) |
| 24 to 48 h | WITHDRAWAL SEIZURES |
| 48 to 72 h | DELIRIUM TREMENS: confusion, tremor, visual hallucinations (insects), fever, autonomic instability (mortality up to 5%) |

```flow
=> BENZODIAZEPINE: chlordiazepoxide reducing regimen (symptom-
   triggered by CIWA-Ar); LORAZEPAM if liver failure or severe/IV
=> HIGH-DOSE IV THIAMINE (Pabrinex) to prevent Wernicke
=> fluids, glucose, electrolytes (K, Mg, phosphate), quiet room
=> long term: acamprosate or naltrexone for relapse prevention;
   disulfiram (aversive) in selected patients
```

> Key point: delirium tremens is treated with benzodiazepines and IV thiamine; antipsychotics alone lower seizure threshold.', '{"0": "Haloperidol alone does not treat the underlying GABA deficit and lowers the seizure threshold.\n\n**Would be correct if** added cautiously for persistent hallucinations or agitation despite adequate benzodiazepine.", "1": "Carbamazepine can treat MILD withdrawal but is not adequate for delirium tremens, which needs rapid benzodiazepine control.\n\n**Would be correct if** he had mild withdrawal symptoms managed in the community where benzodiazepine misuse was a concern, as some guidelines allow.", "2": "Naltrexone reduces cravings for relapse prevention after detox; it does not treat withdrawal.\n\n**Would be correct if** he had completed withdrawal and wanted to prevent relapse.", "4": "Disulfiram is an aversive drug for abstinence maintenance, dangerous during withdrawal.\n\n**Would be correct if** he were abstinent, motivated and supervised, wanting a deterrent to drinking."}'),
  ('MED-0208', 'Medicine', 'Psychiatry', 'Panic disorder', 'easy', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 25-year-old woman has recurrent sudden attacks of palpitations, breathlessness, chest tightness, tingling fingers and fear of dying, peaking within 10 minutes. She now avoids buses and shops fearing another attack. ECG, thyroid function and glucose are normal. What is the best long-term treatment?', '["Cognitive behavioural therapy, with an SSRI if needed", "Regular long-term diazepam", "Propranolol alone as long-term treatment", "Antipsychotic", "Repeated emergency admissions for cardiac monitoring"]', 0, 0, '## Panic disorder

```flow
Recurrent UNEXPECTED panic attacks (peak within minutes) +
   1 month of worry about further attacks or avoidance
   (+/- agoraphobia)
   -> exclude: thyrotoxicosis, arrhythmia, hypoglycaemia,
      phaeochromocytoma, caffeine/stimulants, asthma
   => CBT (first-line; psychoeducation, breathing, exposure)
   => SSRI (start low: initial jitteriness), e.g. sertraline
   => no response in 12 weeks: imipramine or clomipramine
   => AVOID long-term BENZODIAZEPINES (dependence, worse outcomes)
```

| Anxiety disorders | First-line |
|---|---|
| Generalised anxiety | CBT/applied relaxation; SSRI (sertraline) |
| Panic | CBT; SSRI |
| OCD | CBT with exposure and response prevention; SSRI (higher dose) |
| PTSD | Trauma-focused CBT, EMDR; then SSRI/venlafaxine |

> Key point: panic disorder is treated with CBT and an SSRI; long-term benzodiazepines are avoided.', '{"1": "Benzodiazepines cause dependence and worse long-term outcomes in panic disorder.\n\n**Would be correct if** a short course (days) were needed in a crisis while other treatment starts, which is uncommon.", "2": "Propranolol reduces physical symptoms of performance anxiety but does not treat panic disorder.\n\n**Would be correct if** she had situational performance anxiety before an exam or public speaking.", "3": "There are no psychotic features.\n\n**Would be correct if** she had schizophrenia with hallucinations and delusions.", "4": "Repeated cardiac work-up reinforces fear once organic causes are excluded.\n\n**Would be correct if** she had new chest pain with ECG changes or palpitations with documented arrhythmia."}'),
  ('MED-0209', 'Medicine', 'Psychiatry', 'Obsessive-compulsive disorder', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 22-year-old man has intrusive, unwanted thoughts that his hands are contaminated, which he recognises are excessive. He washes his hands over 50 times a day for 3 hours, causing cracked bleeding skin. He wants help. What is the first-line psychological treatment?', '["Psychodynamic psychotherapy", "Hypnotherapy", "Reassurance that his hands are clean each time he asks", "Electroconvulsive therapy", "CBT including exposure and response prevention (ERP)"]', 0, 4, '## OCD

```flow
OBSESSIONS: intrusive, unwanted, ego-dystonic thoughts/images/urges
   (contamination, harm, symmetry, taboo thoughts)
COMPULSIONS: repetitive acts/mental rituals to neutralise anxiety
   (washing, checking, counting, ordering)
   Insight usually present; over 1 hour/day or distress/impairment
   => CBT with EXPOSURE AND RESPONSE PREVENTION (ERP):
      face the trigger, resist the compulsion, anxiety habituates
   => SSRI (fluoxetine, sertraline, often HIGHER doses, 12 weeks to work)
      or CLOMIPRAMINE
   => severe: combine ERP + SSRI; antipsychotic augmentation
   Reassurance-giving is itself a "compulsion" for the family:
   it maintains the cycle
```

> Key point: OCD is treated with CBT including exposure and response prevention, with an SSRI (often at higher doses) for moderate to severe symptoms.', '{"0": "Psychodynamic therapy lacks evidence in OCD.\n\n**Would be correct if** a patient had long-standing relational difficulties and wished to explore them, not OCD.", "1": "Hypnotherapy is not an evidence-based OCD treatment.\n\n**Would be correct if** used as an adjunct in some habit or smoking-cessation programmes.", "2": "Repeated reassurance acts as a compulsion and maintains OCD.\n\n**Would be correct if** a patient without OCD had a single health worry after appropriate assessment.", "3": "ECT is not effective for OCD.\n\n**Would be correct if** he had severe depression with psychosis, catatonia or life-threatening refusal to eat."}'),
  ('MED-0210', 'Medicine', 'Psychiatry', 'Post-traumatic stress disorder', 'easy', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 30-year-old woman survived a bomb blast in a market 4 months ago. She has vivid flashbacks, nightmares, avoids markets, is easily startled and constantly on edge, and sleeps poorly. What is the first-line treatment?', '["Sleep hygiene advice alone", "Long-term benzodiazepines", "Trauma-focused CBT or EMDR (eye movement desensitisation and reprocessing)", "Antipsychotic as first-line", "Watchful waiting for another 2 years"]', 2, 2, '## PTSD

```flow
Exposure to actual/threatened death, injury or sexual violence
   -> over 1 month (under 1 month = acute stress disorder):
      RE-EXPERIENCING (flashbacks, nightmares)
      AVOIDANCE
      NEGATIVE mood/cognitions (guilt, detachment)
      HYPERAROUSAL (startle, hypervigilance, irritability, insomnia)
   => TRAUMA-FOCUSED CBT or EMDR (first-line)
   => drugs if therapy declined/ineffective: SSRI (sertraline) or
      VENLAFAXINE; prazosin for nightmares (some guidelines)
   => AVOID: routine single-session debriefing (may worsen), benzodiazepines
   => in the first month: active monitoring
```

> Key point: PTSD is treated first with trauma-focused CBT or EMDR; routine debriefing and benzodiazepines are not recommended.', '{"0": "Sleep advice alone does not treat the flashbacks, avoidance and hyperarousal of PTSD.\n\n**Would be correct if** she had short-term insomnia without any trauma-related symptoms.", "1": "Benzodiazepines worsen long-term outcomes and cause dependence.\n\n**Would be correct if** a few days of a hypnotic were needed for severe insomnia in an acute crisis, under review.", "3": "Antipsychotics are not first-line in PTSD.\n\n**Would be correct if** she had PTSD with psychotic features or severe refractory symptoms, as specialist augmentation.", "4": "At 4 months with significant impairment she needs treatment now.\n\n**Would be correct if** she were within the first 4 weeks with mild symptoms, when active monitoring is reasonable."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0211', 'Medicine', 'Psychiatry', 'Refeeding syndrome in anorexia nervosa', 'hard', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 19-year-old woman with anorexia nervosa (BMI 12.8) is admitted and started on nasogastric feeding. On day 3 she becomes confused and breathless with ankle oedema. Which electrolyte abnormality is the hallmark of refeeding syndrome?', '["Hypernatraemia", "Hypercalcaemia", "Hyperkalaemia", "Hypophosphataemia", "Hypermagnesaemia"]', 3, 3, '## Refeeding syndrome

```flow
Starvation -> body stores of phosphate, K+, Mg depleted (serum may be normal)
   -> FEEDING -> insulin surge -> cells take up glucose with
      PHOSPHATE, POTASSIUM, MAGNESIUM (+ thiamine used up)
   -> LOW PHOSPHATE (hallmark): weakness, respiratory failure,
      heart failure, arrhythmia, confusion, seizures, haemolysis
   -> low K+, low Mg, thiamine deficiency (Wernicke), sodium/fluid retention
   HIGH RISK: BMI under 16, little intake for 10 days+, weight loss
      over 15%, low baseline electrolytes, alcohol
   => start SLOW (5 to 10 kcal/kg/day in highest risk), increase over days
   => THIAMINE + B vitamins before and during feeding
   => check and replace phosphate, K+, Mg daily
```

Anorexia nervosa (DSM-5): restriction, intense fear of weight gain, distorted body image. Other findings: bradycardia, hypotension, lanugo, amenorrhoea, osteoporosis.

> Key point: hypophosphataemia is the hallmark of refeeding syndrome; feed slowly with thiamine and replace phosphate, potassium and magnesium.', '{"0": "Sodium is usually retained with water, but the defining abnormality is low phosphate.\n\n**Would be correct if** she had diabetes insipidus or water deprivation with dilute urine.", "1": "Refeeding moves minerals into cells; calcium is not typically high.\n\n**Would be correct if** she had primary hyperparathyroidism or malignancy.", "2": "Potassium FALLS in refeeding as it moves into cells.\n\n**Would be correct if** she had AKI or rhabdomyolysis.", "4": "Magnesium FALLS in refeeding.\n\n**Would be correct if** she had received too much IV magnesium (e.g. in pre-eclampsia) with renal impairment."}'),
  ('MED-0212', 'Medicine', 'Psychiatry', 'Lithium monitoring', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 40-year-old man has been stable on lithium for bipolar disorder for 2 years. Which monitoring schedule is correct once stable?', '["Lithium level once a year only", "Full blood count weekly", "Lithium level every 3 months; kidney and thyroid function, calcium and weight every 6 months", "Liver function only every month", "No routine blood tests once stable"]', 2, 2, '## Lithium monitoring

| When | What |
|---|---|
| Before starting | U&E/eGFR, TFT, calcium, weight/BMI, ECG if cardiac risk, pregnancy test |
| After starting/dose change | Level weekly until stable (12 h after last dose) |
| Stable | LEVEL every 3 MONTHS (first year, then 6-monthly if stable and low risk) |
| Every 6 months | eGFR, TFTs, calcium, weight |

```flow
Long-term effects
   -> HYPOTHYROIDISM (and goitre) -> levothyroxine, continue lithium
   -> nephrogenic DIABETES INSIPIDUS (polyuria, thirst)
   -> CKD (interstitial nephritis)
   -> HYPERPARATHYROIDISM (high calcium)
   -> weight gain, tremor, T-wave flattening
Counsel: dehydration, NSAIDs, ACEi, diuretics raise levels;
   PREGNANCY: Ebstein anomaly risk, levels change -> specialist
```

> Key point: stable patients on lithium need levels every 3 months (target 0.4 to 1.0 mmol/L at 12 hours) and kidney, thyroid and calcium checks every 6 months.', '{"0": "Yearly levels are too infrequent for a narrow therapeutic index drug.\n\n**Would be correct if** the question were about HbA1c in a well-controlled, stable type 2 diabetic on diet alone (annual or 6-monthly).", "1": "Weekly FBC is for clozapine (agranulocytosis).\n\n**Would be correct if** he were in the first 18 weeks of clozapine treatment.", "3": "Lithium is renally excreted; liver tests are not the key monitoring.\n\n**Would be correct if** he were on valproate, which can cause hepatotoxicity, particularly early in treatment.", "4": "Lithium toxicity and long-term renal/thyroid effects need regular monitoring.\n\n**Would be correct if** he were on a drug with a wide therapeutic index and no organ toxicity, such as an SSRI."}'),
  ('MED-0213', 'Medicine', 'Psychiatry', 'Suicide risk assessment', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'Which of the following patients, all seen after deliberate self-harm, has the HIGHEST risk of completed suicide?', '["A 17-year-old girl who took 6 paracetamol tablets impulsively after an argument and told her mother within 10 minutes", "A 55-year-old unemployed divorced man with alcohol dependence who took a planned overdose alone, left a note and took steps to avoid being found", "A 30-year-old married woman with a supportive family who superficially scratched her forearm", "A 25-year-old student who took 4 ibuprofen tablets and called an ambulance", "A 40-year-old employed man with no mental illness who took an accidental double dose of his medicine"]', 1, 1, '## Assessing suicide risk after self-harm

| Higher risk | |
|---|---|
| Demographics | MALE, OLDER, single/divorced/widowed, unemployed, living alone |
| Illness | Depression, psychosis, alcohol/drug misuse, chronic pain or illness, personality disorder |
| History | Previous attempts, family history of suicide |
| ACT features | PLANNED, done ALONE, precautions against discovery, FINAL ACTS (note, will), violent method, believed it would be lethal, regrets SURVIVING |
| Now | Hopelessness, ongoing intent, access to means |

```flow
After self-harm: psychosocial assessment by a trained clinician
   -> risk formulation (not a score alone; scales are poor predictors)
   -> safety plan, means restriction, follow-up within days
   -> high risk: admission (voluntary or under the law)
```

> Key point: high suicide risk is shown by being older, male, isolated, with alcohol misuse or depression, and an act that was planned, done alone, with precautions against discovery and a final note.', '{"0": "An impulsive act with early disclosure carries lower immediate risk, though it still needs a full assessment (paracetamol is dangerous even in small staggered doses).\n\n**Would be correct if** she had made a planned attempt, hidden it and regretted surviving.", "2": "Superficial self-injury with good support is lower risk, though repetition raises risk over time.\n\n**Would be correct if** she were also severely depressed, hopeless and had made previous serious attempts.", "3": "Small overdose with immediate help-seeking suggests lower intent.\n\n**Would be correct if** he had planned it, taken a large overdose alone and avoided discovery.", "4": "An accidental double dose is not self-harm and carries no suicidal intent.\n\n**Would be correct if** he had deliberately taken a large overdose with intent to die."}'),
  ('MED-0214', 'Medicine', 'Psychiatry', 'Postpartum psychosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 28-year-old woman with a history of bipolar disorder gave birth 6 days ago. Over 48 hours she has become confused, sleepless, agitated and believes her baby is possessed. Her partner is very worried. What is the most appropriate management?', '["Reassure: these are baby blues and will settle in a few days", "Outpatient CBT in 6 weeks", "Urgent psychiatric admission, ideally to a mother and baby unit", "Start sertraline and review in 1 month", "Advise stopping breastfeeding and review in 2 weeks"]', 2, 2, '## Postpartum mental illness

| | Baby blues | Postnatal depression | POSTPARTUM PSYCHOSIS |
|---|---|---|---|
| Frequency | 50 to 80% | 10 to 15% | 1 to 2 per 1,000 |
| Onset | Days 3 to 5 | Within 1 year (often 1 to 3 months) | First 2 WEEKS (often days) |
| Features | Tearful, labile; mild | Low mood, anhedonia, guilt | Confusion, mania/depression, DELUSIONS about baby, hallucinations |
| Management | Reassure, support | CBT, SSRI (sertraline) | PSYCHIATRIC EMERGENCY: admit (MOTHER AND BABY UNIT) |

```flow
Risk: BIPOLAR DISORDER (risk about 25 to 50%), previous postpartum
   psychosis, family history
   => urgent admission; antipsychotic +/- mood stabiliser; ECT if severe
   => risk to mother (suicide) and baby (infanticide)
   => prevention: perinatal psychiatry plan in pregnancy
```

> Key point: postpartum psychosis is a psychiatric emergency needing urgent admission, ideally to a mother and baby unit; bipolar disorder is the major risk factor.', '{"0": "Baby blues are mild and do not involve delusions or confusion.\n\n**Would be correct if** she were tearful and emotional on day 4 without psychotic symptoms.", "1": "Delay risks suicide and harm to the baby.\n\n**Would be correct if** she had mild postnatal depression without risk.", "3": "Antidepressant alone can worsen mania in bipolar disorder, and a month is too long.\n\n**Would be correct if** she had moderate postnatal depression without psychosis or bipolar history.", "4": "Stopping breastfeeding does not treat psychosis; she needs urgent care now.\n\n**Would be correct if** she needed lithium, which is generally avoided during breastfeeding, as part of a planned treatment decision."}'),
  ('MED-0215', 'Medicine', 'Psychiatry', 'ADHD in children', 'easy', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'An 8-year-old boy has been inattentive, impulsive and hyperactive at home and school since age 5. He cannot stay seated, interrupts others and loses things. Symptoms cause problems in both settings. Parent training has been completed with limited benefit. What is the first-line drug treatment?', '["Methylphenidate, with monitoring of height, weight, pulse and blood pressure", "Haloperidol", "Diazepam", "Fluoxetine", "Lithium"]', 0, 0, '## ADHD

```flow
Onset before 12; symptoms in 2+ settings, 6 months+
   INATTENTION and/or HYPERACTIVITY-IMPULSIVITY
   -> exclude: hearing/vision problems, learning disability, sleep,
      autism, anxiety, conduct disorder
   => under 5: parent training
   => 5+: environmental changes, parent training; then
      METHYLPHENIDATE (first-line drug, stimulant)
      -> lisdexamfetamine if inadequate -> atomoxetine/guanfacine
   => monitor: HEIGHT, WEIGHT (appetite suppression), PULSE, BP,
      sleep, tics, mood; drug holidays considered
   => cardiac history/ECG check before stimulants if risk
```

> Key point: methylphenidate is the first-line drug for ADHD in children over 5, with monitoring of growth, pulse and blood pressure.', '{"1": "Antipsychotics are not ADHD treatments.\n\n**Would be correct if** he had severe tics in Tourette syndrome (though aripiprazole is more commonly used) or psychosis.", "2": "Benzodiazepines may cause paradoxical agitation in children and do not treat ADHD.\n\n**Would be correct if** a child had a prolonged febrile seizure (rectal or buccal benzodiazepine).", "3": "SSRIs treat depression and anxiety, not core ADHD symptoms.\n\n**Would be correct if** he were an adolescent with moderate to severe depression not responding to psychological therapy.", "4": "Lithium is a mood stabiliser for bipolar disorder.\n\n**Would be correct if** he were an adolescent with confirmed bipolar disorder."}'),
  ('MED-0216', 'Medicine', 'Psychiatry', 'Generalised anxiety disorder', 'easy', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 38-year-old man has 8 months of excessive, uncontrollable worry about work, health and family most days, with restlessness, muscle tension, irritability, poor sleep and fatigue. Thyroid function is normal and he drinks little caffeine or alcohol. Self-help has not helped. What is the recommended next step?', '["Long-term alprazolam", "Haloperidol", "Pregabalin as first-line in all patients", "Lithium", "High-intensity psychological therapy (CBT or applied relaxation) or an SSRI such as sertraline"]', 0, 4, '## GAD stepped care

```flow
Excessive worry, hard to control, 6 months+, with 3+ of:
   restlessness, fatigue, poor concentration, irritability,
   muscle tension, sleep disturbance
   -> exclude: hyperthyroidism, caffeine, alcohol/drug withdrawal,
      depression, other anxiety disorders
   STEP 1: education, active monitoring
   STEP 2: low-intensity: guided self-help, psychoeducational groups
   STEP 3: HIGH-INTENSITY: individual CBT or applied relaxation
           OR drug: SSRI (SERTRALINE first-line)
           -> SNRI (venlafaxine, duloxetine) -> PREGABALIN
   STEP 4: specialist; complex/refractory
   AVOID benzodiazepines except short-term crisis
```

> Key point: GAD not responding to low-intensity help is treated with CBT/applied relaxation or an SSRI (sertraline); benzodiazepines are avoided long term.', '{"0": "Long-term benzodiazepines cause tolerance, dependence and withdrawal.\n\n**Would be correct if** a short course were used for a few days in an acute crisis.", "1": "There is no psychosis.\n\n**Would be correct if** he had schizophrenia or acute psychotic agitation.", "2": "Pregabalin is an option after SSRIs and SNRIs, with misuse potential.\n\n**Would be correct if** he had not responded to or tolerated an SSRI and an SNRI.", "3": "Lithium is a mood stabiliser, not an anxiolytic.\n\n**Would be correct if** he had bipolar disorder."}'),
  ('MED-0217', 'Medicine', 'Psychiatry', 'Borderline personality disorder', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 23-year-old woman has a long-standing pattern of unstable intense relationships, fear of abandonment, impulsive spending and binge drinking, recurrent self-cutting, chronic emptiness and rapid mood shifts lasting hours. What is the treatment with the best evidence?', '["Dialectical behaviour therapy (DBT) or mentalisation-based therapy", "Long-term antipsychotic as the main treatment", "Electroconvulsive therapy", "Long-term benzodiazepines", "Lithium as the main treatment"]', 0, 0, '## Personality disorders

| Cluster | Type | Examples |
|---|---|---|
| A "odd" | Paranoid, schizoid, schizotypal | Suspicious, detached, eccentric |
| B "dramatic" | Antisocial, BORDERLINE (emotionally unstable), histrionic, narcissistic | |
| C "anxious" | Avoidant, dependent, obsessive-compulsive (anankastic) | |

```flow
Borderline PD: unstable relationships, identity, mood;
   impulsivity, SELF-HARM, chronic emptiness, intense anger,
   fear of abandonment, transient stress-related paranoia
   => PSYCHOLOGICAL THERAPY: DIALECTICAL BEHAVIOUR THERAPY (DBT),
      mentalisation-based therapy
   => drugs NOT recommended for the disorder itself;
      treat comorbidities; short-term sedation only in crisis
   => crisis plan; consistent team; avoid polypharmacy and
      prescribing large quantities (overdose risk)
```

> Key point: borderline personality disorder is treated with psychological therapies such as DBT; medication does not treat the core disorder.', '{"1": "Drugs are not recommended as the main treatment; antipsychotics may be used briefly in a crisis.\n\n**Would be correct if** she had schizophrenia with persistent hallucinations and delusions.", "2": "ECT is not a treatment for personality disorder.\n\n**Would be correct if** she had severe life-threatening depression with psychosis or catatonia.", "3": "Benzodiazepines can increase disinhibition and dependence in borderline PD.\n\n**Would be correct if** short-term sedation were needed for alcohol withdrawal.", "4": "Lithium is for bipolar disorder; her mood shifts last hours, not days to weeks.\n\n**Would be correct if** she had distinct manic episodes lasting a week or more."}'),
  ('MED-0218', 'Medicine', 'Psychiatry', 'Alzheimer disease treatment', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 76-year-old man has 2 years of gradually progressive memory loss, getting lost in familiar places and difficulty managing money. MMSE is 20/30. Bloods (B12, folate, TSH, calcium, glucose) are normal and MRI shows medial temporal lobe atrophy. He has no cardiac conduction disease. What is the most appropriate drug?', '["Memantine as first-line for mild to moderate disease", "Haloperidol to slow progression", "Diazepam at night", "An acetylcholinesterase inhibitor such as donepezil", "Aspirin to slow progression"]', 3, 3, '## Dementia

| Type | Clues | Treatment notes |
|---|---|---|
| ALZHEIMER | Memory first, gradual; medial temporal atrophy | AChE inhibitors (donepezil, rivastigmine, galantamine) for mild-moderate; MEMANTINE (NMDA antagonist) for severe or if AChEI not tolerated |
| VASCULAR | Stepwise, vascular risks, focal signs | Treat vascular risks; AChEI not recommended unless mixed |
| LEWY BODY | Fluctuation, visual hallucinations, parkinsonism | AChEI (rivastigmine); AVOID ANTIPSYCHOTICS (severe sensitivity) |
| FRONTOTEMPORAL | Younger, personality/behaviour or language first | AChEI not helpful |

```flow
Reversible causes screen: B12, folate, TSH, calcium, glucose, LFT,
   U&E, FBC; +/- HIV, syphilis; imaging
AChE inhibitor cautions: BRADYCARDIA, heart block, syncope, GI upset,
   vivid dreams
```

> Key point: mild to moderate Alzheimer disease is treated with an acetylcholinesterase inhibitor such as donepezil; memantine is for severe disease.', '{"0": "Memantine is used in severe disease, or moderate disease when AChE inhibitors are not tolerated.\n\n**Would be correct if** his MMSE were under 10, or donepezil caused intolerable bradycardia or GI effects.", "1": "Antipsychotics do not slow dementia and increase stroke and death in older people with dementia.\n\n**Would be correct if** he had severe distressing psychotic symptoms or aggression posing a risk, after non-drug measures, short term.", "2": "Benzodiazepines worsen cognition and cause falls.\n\n**Would be correct if** he needed treatment for alcohol withdrawal or status epilepticus.", "4": "Aspirin does not slow Alzheimer disease.\n\n**Would be correct if** he had vascular dementia after an ischaemic stroke, as secondary prevention."}'),
  ('MED-0219', 'Medicine', 'Psychiatry', 'Acute dystonia', 'easy', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'An 18-year-old man was given IM haloperidol in the emergency department for agitation 12 hours ago. He now has his neck twisted to one side and his eyes fixed upwards, and he is distressed. He is alert with normal temperature. What is the treatment?', '["An anticholinergic such as procyclidine (IV or IM)", "Increase the haloperidol", "Dantrolene", "Levodopa", "Cyproheptadine"]', 0, 0, '## Extrapyramidal side-effects of antipsychotics

| Effect | Timing | Treatment |
|---|---|---|
| ACUTE DYSTONIA (torticollis, oculogyric crisis) | Hours to days | ANTICHOLINERGIC (procyclidine, benztropine) |
| Parkinsonism | Days to weeks | Reduce dose, switch; anticholinergic |
| AKATHISIA (inner restlessness) | Days to weeks | Reduce dose, PROPRANOLOL |
| TARDIVE DYSKINESIA (lip smacking, choreiform) | Months to years | Stop/switch (clozapine), tetrabenazine; anticholinergics WORSEN it |
| NMS | Days | Stop drug, supportive, dantrolene/bromocriptine |

Risk: high-potency typical antipsychotics (haloperidol), young men, metoclopramide.

> Key point: acute dystonia after an antipsychotic is treated with an anticholinergic such as procyclidine.', '{"1": "More dopamine blockade worsens dystonia.\n\n**Would be correct if** he had persistent psychotic agitation with no extrapyramidal side-effects.", "2": "Dantrolene is for NMS or malignant hyperthermia, with fever and rigidity.\n\n**Would be correct if** he had fever, lead-pipe rigidity and very high CK.", "3": "Levodopa is for Parkinson disease, not for drug-induced dystonia.\n\n**Would be correct if** he had idiopathic Parkinson disease, or dopa-responsive dystonia (Segawa syndrome).", "4": "Cyproheptadine treats serotonin syndrome.\n\n**Would be correct if** he had clonus, hyperreflexia and agitation after combining serotonergic drugs."}'),
  ('MED-0220', 'Medicine', 'Psychiatry', 'Opioid dependence', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 30-year-old man has injected heroin daily for 5 years. He wants to stop and has been unable to stay abstinent after several detoxes. He shares needles occasionally. What is the best evidence-based treatment?', '["Naloxone tablets daily as maintenance", "Benzodiazepines long term", "Opioid substitution therapy with methadone or buprenorphine, plus psychosocial support and harm reduction", "Abrupt cold-turkey withdrawal alone and discharge", "Disulfiram"]', 2, 2, '## Opioid dependence

```flow
=> OPIOID SUBSTITUTION THERAPY (OST): METHADONE (full agonist, liquid,
   QT prolongation) or BUPRENORPHINE (partial agonist, safer in overdose)
   - reduces illicit use, deaths, crime, HIV/HCV transmission
   - supervised consumption at first
=> HARM REDUCTION: needle and syringe programmes, BBV testing
   (HIV, HBV, HCV), HBV vaccination, take-home NALOXONE for overdose
=> psychosocial interventions
=> after stability, detox if wanted; NALTREXONE (oral antagonist)
   helps maintain abstinence once fully detoxified
WITHDRAWAL: yawning, lacrimation, rhinorrhoea, dilated pupils,
   piloerection, diarrhoea, cramps (unpleasant, rarely dangerous)
OVERDOSE: pinpoint pupils, respiratory depression -> NALOXONE IV/IM
```

> Key point: opioid dependence is best treated with substitution therapy (methadone or buprenorphine) plus psychosocial support and harm reduction, including take-home naloxone.', '{"0": "Oral naloxone has negligible bioavailability; it is used IV/IM/intranasally to reverse overdose. The oral antagonist for abstinence is naltrexone.\n\n**Would be correct if** the question were about reversing an opioid overdose, with IV, IM or intranasal naloxone.", "1": "Benzodiazepines add overdose risk with opioids.\n\n**Would be correct if** he were in alcohol withdrawal needing a short reducing course.", "3": "Unsupported withdrawal has high relapse rates, and loss of tolerance increases overdose deaths.\n\n**Would be correct if** he were a short-term, low-dose user who chose and achieved detox with planned follow-up.", "4": "Disulfiram is for alcohol dependence.\n\n**Would be correct if** he were alcohol-dependent, abstinent and wanted a deterrent."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0201' AND 'MED-0220';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 220) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 220);
