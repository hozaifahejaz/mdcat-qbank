-- PGET Paper II and FCPS Part 1: Medicine, Psychiatry, 20 questions (MED-0441 to MED-0460).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0441', 'Medicine', 'Psychiatry', 'Serotonin syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 34-year-old woman on sertraline was given tramadol for back pain 2 days ago. She is now agitated, sweaty and tremulous, with temperature 38.6 C, pulse 124, dilated pupils, diarrhoea, hyperreflexia and inducible clonus that is worse in the legs. What is the most likely diagnosis?', '["Serotonin syndrome", "Neuroleptic malignant syndrome", "Anticholinergic toxicity", "Malignant hyperthermia", "Alcohol withdrawal"]', 0, 0, '## Serotonin syndrome versus NMS

| | SEROTONIN SYNDROME | NMS |
|---|---|---|
| Cause | SSRIs + tramadol, MAOIs, linezolid, triptans, MDMA, St John''s wort | Dopamine ANTAGONISTS (antipsychotics) or stopping levodopa |
| Onset | HOURS (under 24 h) | DAYS to weeks |
| Muscles | HYPERREFLEXIA, CLONUS (legs), myoclonus | "LEAD-PIPE" RIGIDITY, bradyreflexia |
| Pupils | Dilated | Normal |
| GI | DIARRHOEA | Normal |
| Treatment | Stop drugs, benzodiazepines, CYPROHEPTADINE, cooling | Stop drug, cooling, dantrolene, bromocriptine |

> Key point: rapid onset of clonus, hyperreflexia, diarrhoea and hyperthermia after combining serotonergic drugs = serotonin syndrome.', '{"1": "NMS develops over days with lead-pipe rigidity and reduced reflexes, after antipsychotics.\n\n**Would be correct if** she had been started on haloperidol and developed rigidity, fever and very high CK over several days.", "2": "Anticholinergic toxicity gives DRY hot skin, urinary retention and absent bowel sounds, not sweating, diarrhoea and clonus.\n\n**Would be correct if** she had dry flushed skin, retention and confusion after an amitriptyline or antihistamine overdose.", "3": "Malignant hyperthermia happens during anaesthesia with volatile agents or suxamethonium.\n\n**Would be correct if** she had rising temperature, rigidity and high end-tidal CO2 during surgery.", "4": "She has no alcohol history, and the clonus with a serotonergic combination points elsewhere.\n\n**Would be correct if** she drank heavily and became tremulous and sweaty 24 to 48 hours after stopping."}'),
  ('MED-0442', 'Medicine', 'Psychiatry', 'Antipsychotic-induced hyperprolactinaemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 26-year-old woman with schizophrenia, well controlled on risperidone for 6 months, has missed periods for 4 months and has milky nipple discharge. Pregnancy test is negative and prolactin is 2,800 mU/L. She does not want to risk relapse. What is the best management?', '["Add bromocriptine at high dose and keep risperidone", "Stop all antipsychotics", "Urgent pituitary surgery", "Increase risperidone dose", "Switch to a prolactin-sparing antipsychotic such as aripiprazole"]', 0, 4, '## Antipsychotic side effects by drug

| Drug | Main problems |
|---|---|
| RISPERIDONE, amisulpride, haloperidol | HYPERPROLACTINAEMIA (galactorrhoea, amenorrhoea, sexual dysfunction, osteoporosis), EPSE |
| OLANZAPINE, clozapine | WEIGHT GAIN, DIABETES, dyslipidaemia, sedation |
| Quetiapine | Sedation, postural hypotension |
| ARIPIPRAZOLE | Partial D2 agonist: LOWERS prolactin, less weight gain; akathisia |
| Clozapine | Agranulocytosis, myocarditis, constipation, seizures |

```flow
Raised prolactin on an antipsychotic
 -> exclude pregnancy, hypothyroidism, pituitary tumour (MRI if very high
    or headache/visual symptoms)
 -> switch to aripiprazole (or add low-dose aripiprazole)
```

> Key point: risperidone-induced hyperprolactinaemia is managed by switching to (or adding) aripiprazole, a prolactin-sparing antipsychotic.', '{"0": "Dopamine agonists may worsen psychosis.\n\n**Would be correct if** she had a prolactinoma without psychotic illness.", "1": "Stopping all treatment risks relapse of schizophrenia.\n\n**Would be correct if** she had a single brief psychotic episode, had been well for over a year and chose to taper slowly with close follow-up.", "2": "The cause is the drug, not a tumour needing surgery.\n\n**Would be correct if** MRI showed a macroadenoma compressing the optic chiasm not responding to dopamine agonists.", "3": "A higher dose raises prolactin further.\n\n**Would be correct if** she had ongoing psychotic symptoms on a low dose with no side effects."}'),
  ('MED-0443', 'Medicine', 'Psychiatry', 'First-episode psychosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 21-year-old university student has 3 months of hearing voices commenting on his actions, believing his thoughts are being broadcast on the radio, and social withdrawal. Drug screen is negative, bloods and MRI are normal. He agrees to treatment. What is the recommended plan?', '["Clozapine as first-line", "Depot antipsychotic injection as first-line", "Benzodiazepines alone", "Oral antipsychotic with CBT for psychosis and family intervention, via an early intervention team", "Antidepressant alone"]', 3, 3, '## First-episode psychosis (schizophrenia)

```flow
First-rank symptoms (Schneider): THIRD-PERSON / running commentary voices,
 THOUGHT BROADCAST, insertion, withdrawal, delusional perception,
 passivity (made acts/feelings)
 -> exclude organic causes: drugs (cannabis), thyroid, epilepsy, brain lesion
 -> EARLY INTERVENTION IN PSYCHOSIS service
 -> ORAL ANTIPSYCHOTIC (choice shared, by side-effect profile)
    + CBT for psychosis + FAMILY INTERVENTION
 -> baseline weight, BP, glucose, lipids, prolactin, ECG
 -> two antipsychotics failed (one atypical) -> CLOZAPINE
```

> Key point: first-episode psychosis is treated with an oral antipsychotic plus CBT and family intervention via an early intervention team.', '{"0": "Clozapine is for treatment-resistant schizophrenia after two antipsychotics fail.\n\n**Would be correct if** he had not responded to two adequate trials of different antipsychotics.", "1": "Depots are used when adherence is poor or the patient prefers them, not routinely first.\n\n**Would be correct if** he had relapsed repeatedly because he stopped oral medication.", "2": "Benzodiazepines may calm agitation but do not treat psychosis.\n\n**Would be correct if** he were acutely agitated and needed short-term calming alongside an antipsychotic.", "4": "Antidepressants alone do not treat schizophrenia.\n\n**Would be correct if** he had major depression without psychotic features."}'),
  ('MED-0444', 'Medicine', 'Psychiatry', 'Antipsychotic metabolic monitoring', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 30-year-old man started olanzapine 3 months ago for schizophrenia and has gained 9 kg. Which monitoring is recommended for patients on antipsychotics like this?', '["Monthly full blood count only", "Lithium levels every 3 months", "Annual chest X-ray", "Weekly creatine kinase", "Weight, waist, BP, fasting glucose or HbA1c and lipids at baseline, 12 weeks, then at least yearly"]', 0, 4, '## Physical health on antipsychotics

```flow
Baseline -> weight/BMI, waist, BP, pulse, HbA1c or fasting glucose,
 lipids, prolactin, ECG (if cardiac risk or high-risk drug), LFTs, U&E
 -> weight weekly for first 6 weeks
 -> 12 weeks: weight, BP, glucose, lipids
 -> then at least yearly
 -> weight gain: diet/exercise, switch drug, consider METFORMIN
Clozapine: FBC weekly for 18 weeks, then 2-weekly, then monthly
```

People with schizophrenia die 15 to 20 years earlier, mainly from cardiovascular disease.

> Key point: antipsychotics, especially olanzapine and clozapine, need regular metabolic monitoring (weight, BP, glucose, lipids).', '{"0": "Routine blood count monitoring is for clozapine (agranulocytosis), not olanzapine.\n\n**Would be correct if** he were taking clozapine.", "1": "Lithium levels are for patients on lithium.\n\n**Would be correct if** he had bipolar disorder treated with lithium.", "2": "Chest X-ray is not part of antipsychotic monitoring.\n\n**Would be correct if** he had cough and weight loss and TB were suspected.", "3": "Routine CK is not needed; it is checked when NMS or rhabdomyolysis is suspected.\n\n**Would be correct if** he developed fever, rigidity and confusion suggesting neuroleptic malignant syndrome."}'),
  ('MED-0445', 'Medicine', 'Psychiatry', 'Bipolar depression', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 32-year-old woman with bipolar I disorder, stable on lithium, now has 6 weeks of low mood, loss of interest and poor sleep. She has had two manic episodes in the past. Lithium level is therapeutic and thyroid function is normal. What is the best treatment?', '["Add sertraline alone and stop lithium", "Stop lithium and observe", "Add high-dose venlafaxine", "Add quetiapine (or olanzapine-fluoxetine, or lamotrigine)", "Start carbamazepine and stop lithium"]', 3, 3, '## Treating bipolar depression

```flow
Bipolar depression
 -> check adherence, lithium level, thyroid (lithium causes hypothyroidism)
 -> NICE options: QUETIAPINE, OLANZAPINE + FLUOXETINE, LAMOTRIGINE,
    lurasidone
 -> ANTIDEPRESSANT MONOTHERAPY AVOIDED (switch to mania, rapid cycling)
 -> keep the mood stabiliser (lithium)
Mania: stop antidepressant, add antipsychotic (haloperidol, olanzapine,
 quetiapine, risperidone), lithium or valproate
```

> Key point: bipolar depression is treated with quetiapine, olanzapine-fluoxetine or lamotrigine on top of the mood stabiliser, not an antidepressant alone.', '{"0": "An antidepressant alone, without a mood stabiliser, can trigger mania.\n\n**Would be correct if** she had unipolar major depression with no history of mania.", "1": "Stopping lithium raises the risk of relapse and suicide.\n\n**Would be correct if** she had lithium toxicity or severe renal impairment.", "2": "SNRIs carry a higher switch risk in bipolar disorder.\n\n**Would be correct if** she had unipolar depression not responding to an SSRI.", "4": "Carbamazepine is a less effective second-line mood stabiliser and a strong enzyme inducer.\n\n**Would be correct if** she could not tolerate lithium or valproate and had rapid cycling under specialist care."}'),
  ('MED-0446', 'Medicine', 'Psychiatry', 'Electroconvulsive therapy', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 68-year-old man has severe depression with nihilistic delusions that his bowels have rotted. He has stopped eating and drinking for 5 days and is becoming dehydrated. Two antidepressants have failed. What is the most appropriate urgent treatment?', '["Start a third antidepressant and review in 6 weeks", "Psychotherapy alone", "Electroconvulsive therapy", "Benzodiazepines alone", "Discharge with outpatient follow-up"]', 2, 2, '## ECT

```flow
Indications:
 -> SEVERE DEPRESSION that is LIFE-THREATENING (not eating/drinking,
    high suicide risk) or with PSYCHOTIC features
 -> treatment-resistant depression
 -> CATATONIA (after lorazepam)
 -> severe prolonged MANIA
Course: twice weekly, 6 to 12 sessions, general anaesthesia + muscle relaxant
Side effects: short-term memory loss, headache, confusion
Relative contraindications: raised intracranial pressure, recent MI or stroke
```

Psychotic depression otherwise: antidepressant plus antipsychotic.

> Key point: life-threatening depression with psychotic features (refusing food and fluid) is the clearest indication for ECT.', '{"0": "Antidepressants take weeks; he may die of dehydration first.\n\n**Would be correct if** he had moderate depression without psychosis and was eating and drinking.", "1": "Psychotherapy alone does not treat severe psychotic depression.\n\n**Would be correct if** he had mild to moderate depression.", "3": "Benzodiazepines do not treat psychotic depression.\n\n**Would be correct if** he had catatonia (lorazepam is first-line before ECT).", "4": "He is at immediate risk from dehydration.\n\n**Would be correct if** he had mild depression, was eating and drinking, with no suicide risk."}'),
  ('MED-0447', 'Medicine', 'Psychiatry', 'Catatonia', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 25-year-old woman with known schizophrenia has been mute and motionless for 2 days. She holds odd postures for hours, resists being moved, and her arm stays where the examiner places it. She is not eating. Bloods, CK and CT head are normal. What is the first-line treatment?', '["IM haloperidol", "Increase her antipsychotic dose", "Lumbar puncture then observe", "IV or oral lorazepam (lorazepam challenge)", "Sertraline"]', 3, 3, '## Catatonia

```flow
Features: MUTISM, STUPOR, POSTURING, CATALEPSY, WAXY FLEXIBILITY,
 negativism, echolalia/echopraxia
 -> causes: MOOD DISORDERS (commonest), schizophrenia, medical
    (encephalitis, NMDA receptor), drugs
 -> exclude NMS (fever, rigidity, high CK)
 -> LORAZEPAM (test and treatment)
 -> no response or life-threatening (malignant catatonia) -> ECT
 -> AVOID high-potency antipsychotics acutely (risk of NMS)
```

> Key point: catatonia is treated first with lorazepam; ECT if it fails; avoid high-potency antipsychotics.', '{"0": "High-potency antipsychotics can precipitate NMS in catatonia.\n\n**Would be correct if** she were acutely agitated and psychotic without catatonic features.", "1": "Raising the antipsychotic dose risks NMS and does not treat catatonia.\n\n**Would be correct if** she had active positive symptoms on a sub-therapeutic dose.", "2": "LP is needed only if encephalitis is suspected (fever, seizures, abnormal CT).\n\n**Would be correct if** she had fever, confusion and seizures suggesting autoimmune encephalitis.", "4": "Antidepressants take weeks and do not treat catatonia acutely.\n\n**Would be correct if** she had depression without catatonia."}'),
  ('MED-0448', 'Medicine', 'Psychiatry', 'Valproate in women of childbearing potential', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 24-year-old woman with bipolar disorder has had two manic episodes. Her psychiatrist is choosing long-term maintenance treatment. She is sexually active and uses condoms inconsistently. Which drug should be avoided?', '["Lithium", "Sodium valproate", "Quetiapine", "Olanzapine", "Aripiprazole"]', 1, 1, '## Valproate and pregnancy

```flow
Valproate in pregnancy:
 -> NEURAL TUBE DEFECTS (about 10% major malformations)
 -> developmental delay, lower IQ, AUTISM (30 to 40%)
 -> MUST NOT be used in girls/women of childbearing potential
    unless other treatments are ineffective or not tolerated
    AND a PREGNANCY PREVENTION PROGRAMME is in place
 -> also restricted in men starting it (possible neurodevelopmental risk)
```

Bipolar maintenance first-line: LITHIUM; alternatives: quetiapine, olanzapine, aripiprazole. Lithium in pregnancy: small Ebstein anomaly risk; specialist planning.

> Key point: valproate should be avoided in women who could become pregnant because of major birth defects and neurodevelopmental harm.', '{"0": "Lithium is the first-line maintenance drug, with careful pregnancy planning.\n\n**Would be correct if** she had severe kidney disease or could not have levels monitored.", "2": "Quetiapine is an acceptable maintenance option.\n\n**Would be correct if** she had marked postural hypotension or needed to avoid sedation.", "3": "Olanzapine is acceptable, though weight gain is a concern.\n\n**Would be correct if** she had obesity and diabetes, where it would be avoided.", "4": "Aripiprazole is acceptable and weight-neutral.\n\n**Would be correct if** she had troublesome akathisia on it."}'),
  ('MED-0449', 'Medicine', 'Psychiatry', 'Prolonged grief versus depression', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 60-year-old woman''s husband died 2 months ago. She cries often, misses him, sometimes briefly ''hears'' his voice in the house, and has poor sleep, but she still enjoys her grandchildren, looks after herself and has no guilt or thoughts of worthlessness or suicide. What is the most appropriate response?', '["Start an SSRI for major depression", "Start an antipsychotic for hallucinations", "Refer urgently to the crisis team", "Explain this is a normal grief reaction, offer support and review", "Prescribe long-term benzodiazepines for sleep"]', 3, 3, '## Normal grief

| Normal grief | Depression / prolonged grief |
|---|---|
| Waves of sadness linked to the loss | Pervasive low mood, anhedonia |
| Self-esteem intact | WORTHLESSNESS, guilt beyond the loss |
| Brief pseudo-hallucinations of the dead person | Psychotic symptoms, suicidal ideation |
| Improves over months | Prolonged grief disorder: intense yearning over 12 months (6 in ICD-11), impairing function |

Grief stages (Kubler-Ross): denial, anger, bargaining, depression, acceptance (not always in order).

> Key point: sadness, yearning and brief hearing of the dead person''s voice with preserved self-worth and function are normal grief.', '{"0": "She does not meet criteria for depression: she keeps her self-esteem and enjoyment.\n\n**Would be correct if** she had pervasive low mood, anhedonia, worthlessness and weight loss for 2 weeks or more.", "1": "Hearing a dead spouse''s voice briefly is a normal grief experience.\n\n**Would be correct if** she had persistent hallucinations and delusions unrelated to the loss.", "2": "She has no suicidal thoughts or risk.\n\n**Would be correct if** she expressed a plan to end her life to join her husband.", "4": "Long-term benzodiazepines cause dependence and may block normal grieving.\n\n**Would be correct if** she needed a very short course for severe acute distress (a few nights only)."}'),
  ('MED-0450', 'Medicine', 'Psychiatry', 'Bulimia nervosa', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 20-year-old woman with normal BMI has episodes of eating large amounts in a short time with loss of control, followed by self-induced vomiting, several times a week for 6 months. She has calluses on the back of her hand and swollen parotid glands. Which blood abnormality is most likely?', '["Hyperkalaemic metabolic acidosis", "Hypokalaemic, hypochloraemic metabolic alkalosis", "Hypercalcaemia", "Hypernatraemia with high glucose", "High anion gap metabolic acidosis"]', 1, 1, '## Bulimia nervosa

```flow
Recurrent BINGES with loss of control + COMPENSATION
 (vomiting, laxatives, diuretics, fasting, exercise)
 -> weight usually NORMAL (unlike anorexia)
 -> RUSSELL SIGN (knuckle calluses), PAROTID swelling, dental erosion
 -> vomiting -> loss of HCl -> METABOLIC ALKALOSIS, LOW K, LOW Cl
    (laxatives -> acidosis)
 -> arrhythmias from hypokalaemia
 -> treat: bulimia-focused guided self-help, then CBT-ED;
    fluoxetine (higher dose) can help in adults
```

> Key point: self-induced vomiting causes hypokalaemic, hypochloraemic metabolic alkalosis.', '{"0": "Vomiting loses acid and potassium, causing alkalosis with LOW potassium.\n\n**Would be correct if** she had Addison disease or type 4 RTA.", "2": "Hypercalcaemia is not a feature of bulimia.\n\n**Would be correct if** she had primary hyperparathyroidism or sarcoidosis.", "3": "Nothing suggests hyperglycaemic dehydration.\n\n**Would be correct if** she had hyperosmolar hyperglycaemic state.", "4": "High anion gap acidosis comes from ketones, lactate, toxins or kidney failure.\n\n**Would be correct if** she had DKA or methanol poisoning (laxative misuse gives a normal-gap acidosis)."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0451', 'Medicine', 'Psychiatry', 'Alcohol relapse prevention', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 45-year-old man has completed an assisted alcohol withdrawal and wants help to stay abstinent. His liver tests are mildly raised but he has no cirrhosis, and he is not on opioids. Which drug, combined with psychosocial support, is recommended to reduce relapse?', '["Acamprosate (or oral naltrexone)", "Chlordiazepoxide long-term", "Diazepam as needed", "Disulfiram as the only first choice in everyone", "Haloperidol"]', 0, 0, '## Drugs for alcohol dependence after withdrawal

| Drug | Action | Notes |
|---|---|---|
| ACAMPROSATE | Reduces cravings (GABA/glutamate) | Avoid in severe renal impairment |
| NALTREXONE | Opioid antagonist; reduces reward | NOT with opioids; avoid in acute hepatitis/liver failure |
| DISULFIRAM | Blocks aldehyde dehydrogenase; flushing, vomiting if drinks | Second-line; needs supervision; avoid in heart disease |
| Baclofen | Sometimes used | Specialist only |

Thiamine for all; psychosocial support (CBT, mutual-aid groups) with every drug.

> Key point: acamprosate or naltrexone plus psychosocial support are first-line to prevent relapse after alcohol withdrawal.', '{"1": "Chlordiazepoxide is for withdrawal over about a week; long-term use causes dependence.\n\n**Would be correct if** he were starting assisted withdrawal now.", "2": "As-needed benzodiazepines create a new dependence and are dangerous with alcohol.\n\n**Would be correct if** he had a seizure from withdrawal needing a single acute dose.", "3": "Disulfiram is second-line and needs motivation and supervision.\n\n**Would be correct if** acamprosate and naltrexone were unsuitable and he wanted a deterrent, with a supervisor.", "4": "Antipsychotics do not prevent relapse.\n\n**Would be correct if** he had alcoholic hallucinosis or psychosis needing short-term treatment."}'),
  ('MED-0452', 'Medicine', 'Psychiatry', 'Chronic insomnia', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 50-year-old teacher has had difficulty falling and staying asleep at least 4 nights a week for 6 months, despite cutting out caffeine. There is no depression, sleep apnoea or restless legs. She asks for sleeping tablets. What is the recommended first-line treatment?', '["Zopiclone nightly for 6 months", "Temazepam nightly", "Over-the-counter antihistamines long term", "Amitriptyline as first-line", "Cognitive behavioural therapy for insomnia (CBT-I)"]', 0, 4, '## Insomnia

```flow
Exclude causes: depression/anxiety, pain, sleep apnoea, restless legs,
 drugs (steroids, SSRIs, beta-blockers), caffeine/alcohol
 -> CHRONIC (3 months or more, 3 nights/week): CBT-I first-line
    (sleep restriction, stimulus control, sleep hygiene, cognitive therapy)
 -> SHORT-TERM insomnia with severe distress: hypnotic for up to 1 to 2 weeks
    (zopiclone, zolpidem) - dependence, falls, rebound
 -> older adults: melatonin (modified-release) 55+
```

> Key point: chronic insomnia is treated with CBT-I; hypnotics are for short courses only.', '{"0": "Z-drugs cause tolerance and dependence; they are licensed for short-term use.\n\n**Would be correct if** she had severe short-term insomnia after a bereavement, for a few nights.", "1": "Benzodiazepines cause dependence, falls and rebound insomnia.\n\n**Would be correct if** she needed a single short course during an acute crisis under review.", "2": "Sedating antihistamines lose effect and cause next-day drowsiness and anticholinergic effects.\n\n**Would be correct if** she had itchy urticaria disturbing sleep for a few nights.", "3": "Low-dose amitriptyline is not recommended for insomnia alone.\n\n**Would be correct if** she had neuropathic pain or migraine disturbing sleep."}'),
  ('MED-0453', 'Medicine', 'Psychiatry', 'Assessing mental capacity', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 72-year-old man with mild dementia refuses a recommended hip operation. He explains the operation, can repeat the risks of not having it (pain, immobility, possible death), weighs this against his fear of anaesthesia, and clearly states his decision. What is the correct conclusion?', '["He lacks capacity because he has dementia", "He lacks capacity because his decision seems unwise", "He has capacity for this decision, and his refusal must be respected", "His family can consent on his behalf", "Proceed under the Mental Health Act"]', 2, 2, '## Capacity (UK Mental Capacity Act principles, widely used)

```flow
Presume capacity
 -> decision-SPECIFIC and time-specific
 -> two-stage test:
    1. impairment of mind or brain? (e.g. dementia)
    2. because of it, unable to:
       UNDERSTAND the information
       RETAIN it long enough
       USE or WEIGH it
       COMMUNICATE the decision
 -> any one failure = lacks capacity for that decision
 -> UNWISE decisions do not mean lack of capacity
 -> no capacity -> act in BEST INTERESTS (or valid advance decision/attorney)
```

> Key point: a diagnosis of dementia or an unwise choice does not remove capacity; it is decision-specific, and he passes all four parts.', '{"0": "Dementia alone does not prove incapacity; the functional test decides.\n\n**Would be correct if** he could not understand or retain the information about the operation.", "1": "People with capacity may make decisions others think unwise.\n\n**Would be correct if** his refusal came from a delusional belief that doctors wanted to kill him, so he could not weigh information.", "3": "Relatives cannot consent for an adult with capacity.\n\n**Would be correct if** he lacked capacity and a relative held a valid health and welfare lasting power of attorney.", "4": "Mental health legislation treats mental disorder, not physical illness in a capable patient.\n\n**Would be correct if** he had severe depression with psychosis needing compulsory psychiatric treatment."}'),
  ('MED-0454', 'Medicine', 'Psychiatry', 'Functional neurological disorder', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 28-year-old woman develops sudden weakness of her left leg after a stressful event. On examination, hip extension is weak when tested directly, but becomes normal when she flexes the opposite hip against resistance. Reflexes, tone and MRI brain and spine are normal. What is the most likely diagnosis?', '["Malingering", "Functional neurological (conversion) disorder", "Multiple sclerosis", "Stroke", "Guillain-Barre syndrome"]', 1, 1, '## Functional neurological disorder (FND)

```flow
Genuine symptoms from a problem in nervous system FUNCTIONING,
 not structure, and NOT deliberately produced
 -> diagnosis made on POSITIVE SIGNS, not only normal tests:
    HOOVER SIGN (hip extension returns with contralateral hip flexion),
    give-way weakness, entrainment of tremor,
    dissociative seizures with eyes closed, long duration
 -> explain the diagnosis clearly
 -> physiotherapy, psychological therapy (CBT)
```

| | Functional | Factitious | Malingering |
|---|---|---|---|
| Symptoms produced deliberately? | NO | YES | YES |
| Motive | Not conscious | Sick role | External gain (money, avoiding work) |

> Key point: a positive Hoover sign with normal reflexes and imaging indicates functional weakness, which is not deliberate.', '{"0": "Malingering is deliberate symptom production for external gain; there is no evidence of this.\n\n**Would be correct if** she admitted feigning weakness to win a compensation claim.", "2": "MS gives upper motor neurone signs and MRI lesions.\n\n**Would be correct if** she had brisk reflexes, extensor plantar and periventricular lesions on MRI.", "3": "Stroke would cause consistent weakness with UMN signs and imaging changes.\n\n**Would be correct if** she had sudden hemiparesis with facial droop and a lesion on diffusion MRI.", "4": "GBS causes ascending symmetrical weakness with areflexia.\n\n**Would be correct if** both legs became weak over days with lost reflexes after diarrhoea."}'),
  ('MED-0455', 'Medicine', 'Psychiatry', 'Postnatal depression', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 29-year-old woman, 6 weeks after delivery, has had low mood, tearfulness, poor sleep even when her baby sleeps, loss of interest and feelings of being a bad mother for 3 weeks. She has no psychotic symptoms or thoughts of harming herself or the baby. She is breastfeeding. What is the best management?', '["Reassure: this is baby blues and will pass in days", "Admit urgently to a mother and baby unit", "Psychological therapy, and if moderate to severe an SSRI such as sertraline, continuing breastfeeding", "Stop breastfeeding and start lithium", "Start an antipsychotic"]', 2, 2, '## Postpartum mood disorders

| | Baby blues | POSTNATAL DEPRESSION | Postpartum psychosis |
|---|---|---|---|
| How common | Up to 80% | About 10 to 15% | 1 to 2 per 1,000 |
| Onset | Days 3 to 5 | Within the first year (often first months) | First 2 weeks |
| Duration | Under 2 weeks | Weeks to months | Emergency |
| Features | Tearful, labile | Depression, guilt, anhedonia | Delusions, confusion, mania |
| Treatment | Reassure | Psychological therapy; SSRI (sertraline, paroxetine) if moderate-severe | Admit to MOTHER AND BABY UNIT |

Screen with the Edinburgh Postnatal Depression Scale; always ask about thoughts of self-harm or harm to the baby.

> Key point: postnatal depression lasting weeks is treated with psychological therapy and, if needed, sertraline, which is compatible with breastfeeding.', '{"0": "Baby blues last under 2 weeks and peak at days 3 to 5; hers has lasted 3 weeks with depressive features.\n\n**Would be correct if** she had been tearful and labile on day 4 after delivery only.", "1": "Admission is for psychosis or high risk.\n\n**Would be correct if** she had postpartum psychosis or active thoughts of harming herself or the baby.", "3": "Lithium is for bipolar disorder and is usually avoided in breastfeeding.\n\n**Would be correct if** she had known bipolar disorder with postpartum mania under specialist care (and formula feeding).", "4": "She has no psychotic features.\n\n**Would be correct if** she had delusions or hallucinations after delivery."}'),
  ('MED-0456', 'Medicine', 'Psychiatry', 'SSRI-induced hyponatraemia', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'An 82-year-old woman started citalopram for depression 3 weeks ago. She also takes indapamide. She is now confused and unsteady. Sodium is 122 mmol/L (previously 138), she is euvolaemic and urine osmolality is inappropriately high. What is the most likely cause?', '["Primary polydipsia", "SIADH from the SSRI, made worse by the thiazide-like diuretic", "Adrenal insufficiency", "Psychogenic confusion from depression", "Lithium toxicity"]', 1, 1, '## SSRIs and sodium

```flow
SSRIs (and SNRIs, mirtazapine less) -> SIADH
 -> risk: ELDERLY, female, low weight, DIURETICS (thiazides),
    first weeks of treatment
 -> check sodium at baseline and 2 to 4 weeks in high-risk patients
 -> stop/switch drug (mirtazapine lower risk), fluid restriction
SSRIs also: GI BLEEDING (with NSAIDs, anticoagulants -> add PPI),
 QT prolongation (CITALOPRAM, escitalopram: max dose lower in elderly)
```

> Key point: older people starting an SSRI, especially with a thiazide, can develop SIADH; check sodium early.', '{"0": "Primary polydipsia produces DILUTE urine.\n\n**Would be correct if** urine osmolality were under 100 mOsm/kg after drinking large volumes.", "2": "Adrenal insufficiency causes hyponatraemia with high potassium and low BP; the timing with citalopram fits SIADH.\n\n**Would be correct if** she had postural hypotension, high potassium and a low cortisol.", "3": "Her confusion has a measurable metabolic cause.\n\n**Would be correct if** sodium and other tests were normal and she had depressive pseudodementia.", "4": "She is not taking lithium.\n\n**Would be correct if** she were on lithium with tremor, ataxia and a high level."}'),
  ('MED-0457', 'Medicine', 'Psychiatry', 'Antidepressant discontinuation syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 38-year-old woman stopped paroxetine abruptly 3 days ago because she felt better. She now has dizziness, ''electric shock'' sensations, irritability, flu-like symptoms and vivid dreams. Her mood is not low. What is the best management?', '["Restart paroxetine, then taper it slowly over weeks", "Start a different SSRI at a high dose", "Admit for suspected serotonin syndrome", "Start a benzodiazepine for long-term use", "Diagnose relapse of depression and add an antipsychotic"]', 0, 0, '## Discontinuation syndrome

```flow
Abrupt stopping of antidepressants (esp. short half-life: PAROXETINE, venlafaxine)
 -> within days: dizziness, ELECTRIC SHOCK sensations ("brain zaps"),
    anxiety, irritability, flu-like symptoms, nausea, vivid dreams
 -> mild: reassure (settles in 1 to 2 weeks)
 -> severe: RESTART and TAPER slowly (over weeks to months)
 -> fluoxetine (long half-life) has the fewest discontinuation effects
```

| Discontinuation | Relapse |
|---|---|
| Within days | Weeks later |
| New physical symptoms (zaps, dizziness) | Return of original low mood |
| Quick relief on restarting | Slower |

> Key point: brain zaps and dizziness days after stopping paroxetine are discontinuation effects; restart and taper slowly.', '{"1": "Starting another SSRI at high dose is not needed; restarting and tapering the same drug is simpler.\n\n**Would be correct if** paroxetine had caused intolerable side effects and a switch to fluoxetine was planned.", "2": "Serotonin syndrome follows adding serotonergic drugs, not stopping them.\n\n**Would be correct if** she had started tramadol on top of paroxetine and developed clonus and fever.", "3": "Long-term benzodiazepines cause dependence.\n\n**Would be correct if** she had severe acute anxiety needing a very short course.", "4": "Her mood is not low, and the timing fits withdrawal, not relapse.\n\n**Would be correct if** she had psychotic depression weeks after stopping treatment."}'),
  ('MED-0458', 'Medicine', 'Psychiatry', 'Benzodiazepine withdrawal', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 55-year-old woman has taken lorazepam 4 mg daily for 5 years for anxiety and wants to stop. She has no seizure history. What is the safest approach?', '["Stop lorazepam today", "Halve the dose each week for 2 weeks", "Switch to zopiclone", "Start flumazenil", "Switch to an equivalent dose of diazepam and taper gradually over weeks to months"]', 0, 4, '## Stopping long-term benzodiazepines

```flow
Long-term use -> tolerance and physical dependence
 -> ABRUPT stopping: anxiety, insomnia, tremor, perceptual changes,
    SEIZURES, delirium (worse with short-acting drugs: lorazepam, alprazolam)
 -> switch to DIAZEPAM (long half-life) at equivalent dose
 -> reduce by about 1/8 to 1/10 of the dose every 2 weeks (slower at the end)
 -> total often 2 to 6 months or more; CBT support
```

Flumazenil is an antagonist used in iatrogenic overdose only; it can trigger seizures in dependent patients.

> Key point: long-term benzodiazepines are stopped by switching to diazepam and tapering slowly to avoid withdrawal seizures.', '{"0": "Stopping abruptly risks severe withdrawal and seizures.\n\n**Would be correct if** she had taken a benzodiazepine for only 2 or 3 nights.", "1": "This is far too fast after 5 years of use.\n\n**Would be correct if** she had taken it for under 2 weeks.", "2": "Z-drugs act on the same receptor and continue dependence.\n\n**Would be correct if** she had short-term insomnia with no benzodiazepine history (for a few nights).", "3": "Flumazenil reverses overdose and can provoke seizures in dependent users.\n\n**Would be correct if** a non-dependent patient had respiratory depression after midazolam sedation."}'),
  ('MED-0459', 'Medicine', 'Psychiatry', 'Autism spectrum disorder', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 3-year-old boy has few words, rarely points to show things, does not respond to his name, lines up toys repetitively and becomes very distressed with small changes in routine. Hearing test is normal. What is the most likely diagnosis?', '["Attention deficit hyperactivity disorder", "Selective mutism", "Autism spectrum disorder", "Hearing impairment", "Childhood schizophrenia"]', 2, 2, '## Autism spectrum disorder (ASD)

```flow
Onset in early childhood
 -> SOCIAL COMMUNICATION deficits: poor eye contact, no joint attention
    (pointing to share), not responding to name, delayed/unusual speech
 -> RESTRICTED, REPETITIVE behaviour: lining up toys, rigid routines,
    intense interests, SENSORY sensitivities
 -> check HEARING; consider fragile X, tuberous sclerosis, epilepsy
 -> multidisciplinary assessment
 -> support: speech and language therapy, behavioural interventions,
    education; treat comorbid ADHD, sleep problems
```

MMR vaccine does NOT cause autism.

> Key point: impaired social communication plus repetitive behaviour and rigid routines in early childhood = autism spectrum disorder.', '{"0": "ADHD causes inattention, hyperactivity and impulsivity, not absent joint attention and rigid routines.\n\n**Would be correct if** a 7-year-old could not sit still or focus at school and at home, with normal social communication.", "1": "Selective mutism is failure to speak in specific settings despite normal speech elsewhere.\n\n**Would be correct if** she spoke normally at home but never at school.", "3": "His hearing is normal.\n\n**Would be correct if** an audiogram showed hearing loss with delayed speech but normal social interest.", "4": "Childhood schizophrenia is extremely rare at 3 and involves hallucinations and delusions.\n\n**Would be correct if** an adolescent had hallucinations and deteriorating function."}'),
  ('MED-0460', 'Medicine', 'Psychiatry', 'Delusional disorder', 'moderate', 'Davidson''s Principles and Practice of Medicine; DSM-5; Psychiatry by Ten Teachers', 'A 45-year-old woman has believed for a year that a famous television presenter is secretly in love with her and sends coded messages through his broadcasts. She works normally, has no hallucinations, thought disorder or mood symptoms, and otherwise behaves appropriately. What is the most likely diagnosis?', '["Delusional disorder (erotomanic type)", "Schizophrenia", "Bipolar mania", "Obsessive-compulsive disorder", "Borderline personality disorder"]', 0, 0, '## Delusional disorder

```flow
One or more fixed, often PLAUSIBLE-SOUNDING delusions for 3 months or more
 -> function relatively PRESERVED
 -> NO prominent hallucinations, thought disorder or negative symptoms
 -> types: EROTOMANIC (De Clerambault: someone of higher status loves them),
    PERSECUTORY, JEALOUS (Othello: risk of violence), SOMATIC, grandiose
 -> treat: antipsychotic, engagement; insight often poor
```

| | Delusional disorder | Schizophrenia |
|---|---|---|
| Delusions | Non-bizarre, single theme | Often bizarre |
| Hallucinations | Absent or minor | Prominent |
| Function | Preserved | Declines |

> Key point: a single fixed non-bizarre delusion with preserved function and no hallucinations is delusional disorder.', '{"1": "Schizophrenia has hallucinations, thought disorder or negative symptoms and functional decline.\n\n**Would be correct if** she also heard voices discussing her and had withdrawn from work and friends.", "2": "Mania has elevated mood, reduced need for sleep and pressured speech.\n\n**Would be correct if** she had grandiose beliefs with euphoria and no sleep for days.", "3": "Obsessions are recognised as one''s own unwanted thoughts, not fixed false beliefs.\n\n**Would be correct if** she had intrusive thoughts about contamination with hand-washing rituals she knew were excessive.", "4": "BPD involves unstable relationships, self-harm and emotional instability, not a fixed delusion.\n\n**Would be correct if** she had chronic emptiness, impulsive self-harm and fear of abandonment."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0441' AND 'MED-0460';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 460) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 460);
