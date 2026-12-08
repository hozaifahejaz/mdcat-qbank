-- PGET Paper I and FCPS Part 1: Behavioural Sciences, Behavioural sciences, 20 questions (BEH-0021 to BEH-0040).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BEH-0021', 'Behavioural Sciences', 'Behavioural sciences', 'Memory and cognition', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient recovering from encephalitis can hold a phone number in mind long enough to dial it but cannot recall anything about his admission a week ago. Which memory system is most affected?', '["Working memory, dependent on the prefrontal cortex", "Procedural memory, dependent on the basal ganglia and cerebellum", "Sensory (iconic) memory", "Semantic memory for language", "Declarative long-term memory, dependent on the hippocampus"]', 0, 4, 'He retains **working (short-term) memory** but cannot form new **declarative (explicit) long-term memories**: this is **anterograde amnesia** from **hippocampal and medial temporal** damage, classically after **herpes simplex encephalitis**.

## Memory systems
| System | Content | Structures |
|---|---|---|
| **Working / short-term** | Seconds, limited span (about 7 items) | **Prefrontal cortex** |
| **Declarative: episodic** | Events in one''s life | **Hippocampus**, medial temporal lobe |
| Declarative: semantic | Facts and meanings | Temporal cortex |
| **Procedural (implicit)** | Skills, habits | **Basal ganglia, cerebellum** |
| Emotional memory | Fear conditioning | **Amygdala** |

## Clinical correlates
| Condition | Pattern |
|---|---|
| **Korsakoff syndrome** (thiamine deficiency) | Anterograde and retrograde amnesia, **confabulation**; mammillary bodies |
| **Alzheimer disease** | Early episodic memory loss (hippocampus) |
| **Transient global amnesia** | Abrupt, self-limiting anterograde amnesia |
| Procedural sparing | Amnesic patients can learn new **motor skills** without recalling the practice |

> New event memories need the hippocampus; working memory is prefrontal.', '{"0": "Working memory is intact, as shown by holding the number long enough to dial.\n\n**Would be correct if** he could not **repeat a short span of digits** at all.", "1": "Procedural memory concerns skills and is typically preserved in hippocampal amnesia.\n\n**Would be correct if** he had lost the ability to perform a **learned motor skill** such as cycling.", "2": "Sensory memory lasts under a second and is not what is being described.\n\n**Would be correct if** the question concerned the brief **visual afterimage** of a display.", "3": "Semantic memory for words and facts is a different store and is not described as lost.\n\n**Would be correct if** he could not **name common objects** or had lost word meanings."}'),
  ('BEH-0022', 'Behavioural Sciences', 'Behavioural sciences', 'Personality and perception', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A doctor forms a strong impression of a patient in the first few seconds and then interprets all later information to fit that impression. Which cognitive bias is this, and what is its main clinical danger?', '["Hindsight bias, which distorts review of past decisions", "Anchoring, which leads to premature diagnostic closure", "Recall bias, which affects retrospective studies", "Attribution error, which misassigns causes of behaviour", "Hawthorne effect, which changes behaviour under observation"]', 1, 1, '**Anchoring** is the tendency to fix on an early impression or first diagnosis and then adjust insufficiently as new information arrives. Combined with **confirmation bias** (seeking data that fit), it produces **premature closure**, a leading cause of diagnostic error.

## Common cognitive biases in clinical reasoning
| Bias | Description |
|---|---|
| **Anchoring** | Sticking to the first impression |
| **Confirmation bias** | Favouring data that support the hypothesis |
| **Availability bias** | Over-weighting recently or vividly seen diagnoses |
| **Representativeness** | Ignoring base rates for a "typical" picture |
| **Premature closure** | Stopping the search once something plausible appears |
| **Framing** | Being swayed by how information is presented |
| **Attribution error** | Blaming the patient''s character rather than circumstances |
| **Hindsight bias** | "It was obvious all along" when reviewing outcomes |

## Reducing error
**Diagnostic timeout** and deliberate reflection, explicit **differential diagnosis**, asking "what else could this be?", checklists, seeking disconfirming data, and **structured handover**. Fatigue and time pressure increase reliance on fast intuitive (System 1) thinking.

> Anchoring plus confirmation bias leads to premature diagnostic closure.', '{"0": "Hindsight bias affects how we judge decisions after the outcome is known.\n\n**Would be correct if** a review panel concluded the diagnosis **should have been obvious** once the outcome was known.", "2": "Recall bias is a methodological problem in case-control studies.\n\n**Would be correct if** cases **remembered exposures differently** from controls in a study.", "3": "Attribution error misassigns the cause of someone''s behaviour to character rather than context.\n\n**Would be correct if** the doctor assumed a late patient was **lazy** rather than facing transport problems.", "4": "The Hawthorne effect is a change in behaviour because people know they are being observed.\n\n**Would be correct if** hand hygiene **improved only while an auditor watched**."}'),
  ('BEH-0023', 'Behavioural Sciences', 'Behavioural sciences', 'Psychiatric disorders', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 70-year-old man admitted with pneumonia becomes confused overnight, with fluctuating attention, visual hallucinations, disturbed sleep-wake cycle and agitation. He was cognitively normal a week ago. What is the diagnosis and the first management step?', '["Dementia; start a cholinesterase inhibitor", "Delirium; identify and treat the underlying cause with supportive measures", "Schizophrenia; start an antipsychotic long term", "Depression; start an antidepressant", "Normal ageing; reassure the family"]', 1, 1, 'This is **delirium (acute confusional state)**: **acute onset**, **fluctuating** course, **impaired attention**, altered consciousness, disturbed **sleep-wake cycle**, often with **visual hallucinations**. It is caused by an underlying physical problem, here **infection**.

## Delirium versus dementia
| Feature | **Delirium** | **Dementia** |
|---|---|---|
| Onset | **Hours to days** | Months to years |
| Course | **Fluctuating**, worse at night | Slowly progressive |
| **Attention** | **Markedly impaired** | Relatively preserved early |
| Consciousness | Altered | Clear until late |
| Hallucinations | Common, **visual** | Less common early |
| Reversibility | **Usually reversible** | Usually not |

## Causes
Infection, **drugs** (anticholinergics, opioids, benzodiazepines, alcohol withdrawal), **hypoxia**, metabolic (sodium, calcium, glucose, uraemia), pain, **urinary retention and constipation**, post-operative state, stroke, **thiamine deficiency**.

## Management
Treat the **cause**; correct hypoxia, dehydration and electrolytes; review and stop culprit drugs; **orientation**, familiar faces, glasses and hearing aids, daylight and sleep hygiene, mobilisation; avoid restraints. Antipsychotics in **low dose and short term** only for severe distress or risk, avoiding them in **Parkinson disease and Lewy body dementia**; **benzodiazepines** are reserved for alcohol or sedative withdrawal.

> Delirium is a medical emergency: find and treat the cause.', '{"0": "Dementia develops over months to years with preserved attention early; he was normal a week ago.\n\n**Would be correct if** memory and function had declined **gradually over years**.", "2": "Schizophrenia begins in young adulthood with chronic psychosis and clear consciousness.\n\n**Would be correct if** a young adult had **persistent delusions and auditory hallucinations** without clouding of consciousness.", "3": "Depression can cause pseudodementia but not fluctuating attention with visual hallucinations in this setting.\n\n**Would be correct if** he had **weeks of low mood**, poor appetite and slowed thinking without impaired consciousness.", "4": "Acute confusion is never a normal part of ageing.\n\n**Would be correct if** the change were **mild slowing of processing speed** over years with intact function."}'),
  ('BEH-0024', 'Behavioural Sciences', 'Behavioural sciences', 'Substance use', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 40-year-old man who drinks heavily every day is admitted after a fracture. On the second day he becomes tremulous, sweaty, tachycardic and agitated, then has a generalised seizure. Which treatment is first line, and which vitamin must be given?', '["Haloperidol with vitamin C", "Benzodiazepines with parenteral thiamine", "Phenytoin with folic acid", "Propranolol with vitamin D", "Naltrexone with vitamin B12"]', 1, 1, 'This is **alcohol withdrawal**, progressing towards **delirium tremens**. **Benzodiazepines** (diazepam, chlordiazepoxide, or **lorazepam** in liver disease) are first line: they are cross-tolerant with alcohol at the **GABA-A** receptor, control autonomic hyperactivity and prevent **seizures**. **Parenteral thiamine** must be given **before glucose** to prevent **Wernicke encephalopathy**.

## Time course of withdrawal
| Time after last drink | Features |
|---|---|
| 6 to 12 h | Tremor, sweating, anxiety, nausea |
| **12 to 48 h** | **Withdrawal seizures**; alcoholic hallucinosis (clear consciousness) |
| **48 to 72 h+** | **Delirium tremens**: confusion, fever, autonomic storm, visual hallucinations; mortality if untreated |

## Wernicke and Korsakoff
| Syndrome | Features |
|---|---|
| **Wernicke encephalopathy** | **Confusion, ataxia, ophthalmoplegia/nystagmus**; a medical emergency, give **IV thiamine** |
| **Korsakoff syndrome** | Irreversible **anterograde amnesia with confabulation** |

## Longer-term management
Brief interventions, **CAGE** or AUDIT screening, motivational work, psychosocial support, and relapse-prevention drugs: **naltrexone**, **acamprosate**, disulfiram (aversive, needs motivation and supervision).

> Alcohol withdrawal: benzodiazepines plus thiamine before glucose.', '{"0": "Haloperidol lowers the seizure threshold and does not treat withdrawal physiology; vitamin C is irrelevant.\n\n**Would be correct if** an agitated patient needed **brief antipsychotic** control of hallucinations in addition to adequate benzodiazepines.", "2": "Phenytoin does not prevent alcohol withdrawal seizures; folate is given as part of general nutrition but is not the key vitamin.\n\n**Would be correct if** the seizures were due to **epilepsy** unrelated to withdrawal.", "3": "Beta blockers mask autonomic signs without preventing seizures or delirium.\n\n**Would be correct if** persistent **tachycardia or tremor** needed adjunctive control alongside benzodiazepines.", "4": "Naltrexone is for relapse prevention after detoxification, not for acute withdrawal.\n\n**Would be correct if** he were **abstinent and stable** and wanted help to avoid relapse."}'),
  ('BEH-0025', 'Behavioural Sciences', 'Behavioural sciences', 'Psychiatric disorders', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 24-year-old woman has had 8 months of hearing voices commenting on her actions, a belief that her thoughts are being broadcast, social withdrawal and declining function. There is no substance use and no mood disorder. Which is the single most important predictor of a better outcome?', '["A gradual insidious onset over years", "Prominent negative symptoms from the start", "Onset in early adolescence", "Absence of any family support", "A short duration of untreated psychosis with early effective treatment"]', 0, 4, 'In **schizophrenia**, a **shorter duration of untreated psychosis** is consistently associated with **better symptomatic and functional outcome**, which is the rationale for **early intervention services**.

## Prognostic factors
| Better outcome | Worse outcome |
|---|---|
| **Acute onset**, clear precipitant | **Insidious onset** |
| Later onset | **Early (adolescent) onset** |
| Female sex | Male sex |
| **Positive symptoms** prominent | **Negative symptoms** prominent |
| Good premorbid function | Poor premorbid adjustment |
| **Good support**, adherence | Isolation, substance misuse, non-adherence |
| **Short untreated psychosis** | Long delay to treatment |

## Diagnosis and treatment
Symptoms must persist (**6 months** in DSM-5, with at least 1 month of active symptoms; **1 month** in ICD-11), with functional decline, and other causes excluded.

Treatment combines **antipsychotics** (dopamine D2 blockade; second-generation agents also act at 5-HT2A) with **psychosocial** measures: family intervention, **cognitive behavioural therapy for psychosis**, supported employment and adherence support. **Clozapine** is used for treatment-resistant illness and needs monitoring for **agranulocytosis**.

> Early treatment, short duration of untreated psychosis: the best modifiable predictor.', '{"0": "Insidious onset predicts a worse outcome.\n\n**Would be correct if** the question asked for a **poor** prognostic feature.", "1": "Prominent negative symptoms predict poorer functional recovery.\n\n**Would be correct if** the question asked which symptoms respond **least** to antipsychotics.", "2": "Earlier onset is associated with worse outcome.\n\n**Would be correct if** the question asked about a factor predicting **greater disability**.", "3": "Lack of support worsens outcome; family support improves it.\n\n**Would be correct if** the question asked which social factor raises **relapse risk**, along with high expressed emotion."}'),
  ('BEH-0026', 'Behavioural Sciences', 'Medical ethics', 'Consent in minors', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 15-year-old girl attends alone and asks for treatment for dysmenorrhoea. She understands the condition, the treatment and its side effects, and asks that her parents not be told. What is the most appropriate approach?', '["Assess her capacity, treat if she understands, and encourage but do not force parental involvement", "Refuse to treat her without a parent present", "Treat her and inform her parents immediately afterwards", "Tell her she must bring her father to sign the consent form", "Refer her to a court for a decision"]', 0, 0, 'A **young person with sufficient understanding** can consent to treatment (the principle behind **Gillick competence** and the **Fraser guidelines**). Capacity is assessed by understanding, retention, weighing and communication, as for adults. Confidentiality applies to competent young people, and clinicians should **encourage** involvement of a trusted adult without compelling it.

## When to breach a young person''s confidentiality
| Ground | Example |
|---|---|
| **Risk of serious harm to the young person** | Suicidal intent, abuse, exploitation |
| Risk to others | Credible threat |
| Legal requirement | Statutory reporting of abuse |

Where disclosure is necessary, tell the young person first and share only what is needed.

## If the young person lacks capacity
Consent comes from a **parent or guardian**, in the child''s **best interests**. Where a parent refuses clearly beneficial, life-saving treatment, the matter may need legal resolution. In an **emergency**, necessary treatment is given without delay.

## Practice points
Assess for **safeguarding concerns**, including coercion and age of partners in sexual health consultations; document the capacity assessment and the advice given.

> A competent young person can consent; encourage, do not force, parental involvement.', '{"1": "Refusing care to a competent young person denies needed treatment and may push her away from services.\n\n**Would be correct if** she **lacked capacity** and no emergency existed, where a guardian''s consent is required.", "2": "Informing parents against her wishes breaches confidentiality without justification.\n\n**Would be correct if** there were a **risk of serious harm**, such as abuse or exploitation.", "3": "Insisting on a specific relative adds an arbitrary barrier and ignores her capacity.\n\n**Would be correct if** a **guardian''s consent** were genuinely required because she lacked capacity.", "4": "Courts are for genuine disputes, not routine competent consent.\n\n**Would be correct if** a **parent refused life-saving treatment** for an incompetent child."}'),
  ('BEH-0027', 'Behavioural Sciences', 'Medical ethics', 'Justice and resources', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A hospital has one ventilator and two patients who need it at the same time. Which basis for allocation is ethically defensible?', '["Ability to pay", "Clinical criteria such as likelihood of benefit and urgency, applied consistently and transparently", "The patient who arrived with the more influential family", "Whichever patient''s relative asks most persistently", "Random choice without any clinical assessment"]', 1, 1, '**Distributive justice** requires that scarce resources be allocated by **relevant, transparent and consistently applied criteria**. The accepted basis is **clinical need and likely benefit**, judged by the same standard for everyone, with decisions made by more than one clinician where possible, documented, and open to review. Where candidates are clinically **equivalent**, a fair procedure such as first come first served or a lottery may be used, but only after clinical assessment.

## Irrelevant considerations
Wealth, social status, influence, ethnicity, religion, gender, disability unrelated to benefit, and the persistence of relatives.

## Theories of justice
| Approach | Allocation principle |
|---|---|
| **Utilitarian** | Greatest overall benefit (for example life-years saved) |
| **Egalitarian** | Equal access, equal moral worth |
| **Need-based** | To those who need it most |
| **Rawlsian** | Arrangements acceptable behind a "veil of ignorance" |

## Practical safeguards
Published criteria, a **triage team** separate from the treating clinician, **no discrimination**, reassessment as circumstances change, and **palliative care** for the patient who does not receive the resource.

> Allocate by clinical benefit and need, consistently and openly.', '{"0": "Allocating by wealth is unjust and undermines trust.\n\n**Would be correct if** the question asked for an example of **unfair** allocation.", "2": "Influence and connections are irrelevant to clinical need.\n\n**Would be correct if** the question asked to identify an **unethical** practice to avoid.", "3": "Persistence of relatives is not a measure of need or benefit.\n\n**Would be correct if** the question concerned how to **support distressed families** while keeping criteria clinical.", "4": "Randomisation without assessment ignores who can actually benefit.\n\n**Would be correct if** patients were **clinically equivalent**, where a fair lottery becomes acceptable."}'),
  ('BEH-0028', 'Behavioural Sciences', 'Medical ethics', 'Truth telling', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'The son of a 70-year-old woman with newly diagnosed inoperable cancer asks you not to tell her the diagnosis, saying it will destroy her hope. She has capacity and has previously asked you to keep her fully informed. What should you do?', '["Follow the son''s wishes and withhold the diagnosis", "Tell her only if she asks again on her own", "Give her a vague explanation that avoids the diagnosis", "Ask the son to break the news himself", "Tell her the diagnosis sensitively, as she has asked to be informed, while supporting the family"]', 0, 4, 'The duty of **truthfulness** is owed to the **patient**. A competent patient who wants to know her diagnosis should be told, with care, at her pace, and with support. **Collusion** with relatives to withhold information damages trust, prevents informed decisions about treatment and about her own affairs, and usually fails because patients sense the truth.

## Balancing honesty and kindness
| Principle | Practice |
|---|---|
| Ask what she wants to know | Some patients choose not to know details |
| **Titrate information** | Small steps, check understanding, revisit |
| Avoid false reassurance | Honest without being brutal |
| Maintain hope realistically | Focus on symptom control, time, goals |
| Support the family | Explain why she must be told; address their fears |

## When information may be delayed
If the patient explicitly **declines** details (a valid choice), or if she temporarily **lacks capacity**, information is shared with the appropriate surrogate; **therapeutic privilege** (withholding to prevent harm) is now very narrowly accepted and must not be used for convenience.

Cultural practice often places families centrally in decisions; the way to respect that is to involve the family **with the patient''s consent**, not to replace her.

> Tell the patient who wants to know; involve family with her consent.', '{"0": "Withholding information from a competent patient who asked to be told overrides her autonomy.\n\n**Would be correct if** **she herself** had asked not to be told, which is a valid choice.", "1": "Waiting for her to ask again leaves her uninformed when she has already stated her wish.\n\n**Would be correct if** she had given **unclear or shifting** signals, where gentle exploration of her wishes is appropriate.", "2": "Vagueness causes confusion and prevents informed decisions.\n\n**Would be correct if** the question asked what **not** to do when breaking bad news.", "3": "Delegating the disclosure to a relative is unfair to both and risks inaccurate information.\n\n**Would be correct if** the family were **supporting** a discussion led by the clinician."}'),
  ('BEH-0029', 'Behavioural Sciences', 'Medical ethics', 'Error and disclosure', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A nurse gives ten times the intended dose of a drug. The patient needs monitoring but is unharmed so far. What is the professional duty?', '["Tell the patient what happened, apologise, treat and monitor, and report the incident so the system can be improved", "Say nothing because the patient was not harmed", "Record it in the notes but do not tell the patient", "Blame the nurse publicly to reassure the patient", "Tell the patient only if harm later becomes apparent"]', 0, 0, 'There is a professional **duty of candour**: patients should be told promptly when something goes wrong, given an **apology**, an explanation of what happened and what will be done, and the clinical consequences managed. Incidents should be **reported** through the hospital''s system so that causes can be analysed.

## Steps after an error
| Step | Action |
|---|---|
| **Patient first** | Treat, monitor, mitigate harm |
| **Disclose** | Honest explanation and apology, as soon as practicable |
| **Document** | Factual account in the record, including the discussion |
| **Report** | Incident reporting, do not hide or alter records |
| **Analyse** | Root cause analysis; look for **system** causes |
| **Support staff** | Errors harm clinicians too ("second victim") |

## System thinking
Most errors arise from **system design**: look-alike packaging, unclear prescriptions, interruptions, fatigue, understaffing, verbal orders. Remedies include **standard concentrations**, double-checking of high-risk drugs, electronic prescribing and barcode checks, and removing concentrated preparations from wards.

A **blame culture** suppresses reporting; a **just culture** separates honest error from recklessness and uses reports to prevent recurrence.

> Be honest, apologise, manage the harm, report and fix the system.', '{"1": "Absence of harm does not remove the duty of candour, and silence prevents learning.\n\n**Would be correct if** the question asked which approach **undermines** patient safety.", "2": "Documenting without telling the patient is concealment.\n\n**Would be correct if** the entry were part of a **full** process that also included disclosure.", "3": "Public blame is unjust, damages teams and reduces future reporting.\n\n**Would be correct if** the question asked what a **blame culture** looks like and why it fails.", "4": "Waiting for harm to appear deprives the patient of information needed now.\n\n**Would be correct if** the event were a **near miss that never reached the patient**, where internal reporting is the priority, though openness is still encouraged."}'),
  ('BEH-0030', 'Behavioural Sciences', 'Medical ethics', 'Public health ethics', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient with infectious pulmonary tuberculosis repeatedly stops treatment and refuses isolation, continuing to live in a crowded hostel. Which approach best balances his rights with public protection?', '["Detain him immediately for the full course of treatment", "Take no action because autonomy is absolute", "Use the least restrictive effective measure: intensive support and directly observed therapy first, with legal measures only as a last resort", "Publicise his identity to warn contacts", "Discharge him from care for non-compliance"]', 2, 2, 'Public health interventions should follow the **least restrictive alternative** principle: start with the **least coercive** measure that can work, and escalate only if necessary, with legal safeguards.

## Graded approach to non-adherence in infectious tuberculosis
| Step | Measure |
|---|---|
| 1 | Explore reasons: side effects, cost, transport, housing, stigma, substance use, mental illness |
| 2 | **Support**: counselling, incentives and enablers, treatment close to home, food support |
| 3 | **Directly observed therapy (DOT)** or video-observed therapy |
| 4 | Housing or social intervention to reduce transmission risk |
| 5 | **Legal measures** (isolation under public health law) as a **last resort**, time-limited, reviewable, with treatment provided |

## Ethical framework for coercive public health action
| Criterion | Question |
|---|---|
| **Effectiveness** | Will it actually reduce harm? |
| **Proportionality** | Is the benefit worth the liberty restriction? |
| **Necessity** | Has the least restrictive option failed? |
| **Transparency and due process** | Is it lawful, reviewable, time-limited? |
| **Fairness** | Is it applied without discrimination? |

Contacts are traced and offered screening **confidentially**: naming the patient publicly is never justified.

> Least restrictive effective measure first; coercion is a last resort with safeguards.', '{"0": "Immediate detention skips effective, less restrictive measures and is disproportionate as a first step.\n\n**Would be correct if** **all supportive measures had failed** and he continued to pose a serious risk, under proper legal process.", "1": "Autonomy is not absolute when a person poses a serious risk of harm to identifiable others.\n\n**Would be correct if** the illness were **non-transmissible**, where refusal must simply be respected.", "3": "Publicising identity breaches confidentiality and deters others from seeking care; contact tracing is done confidentially.\n\n**Would be correct if** the question asked which action is **never** acceptable.", "4": "Discharging him increases transmission and abandons a patient who needs support.\n\n**Would be correct if** care were **transferred** to a service better able to support him, with continuity ensured."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BEH-0031', 'Behavioural Sciences', 'Communication skills', 'Informed consent discussion', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'Before a laparoscopic cholecystectomy, which approach to the consent discussion meets the standard expected today?', '["Ask her to sign the form and say the surgeon will explain later", "List every possible complication from a textbook without prioritising", "Mention only the risks she asks about", "Discuss the nature of the operation, realistic benefits, material risks including rare but serious ones, alternatives including doing nothing, and check her understanding", "Explain the risks to her husband and have him sign"]', 3, 3, 'Valid consent requires **capacity**, **sufficient information** and **voluntariness**. The modern standard is **patient-centred**: disclose the risks a **reasonable patient in her position** would consider **material**, including rare but serious ones (such as **bile duct injury** or conversion to open surgery), as well as benefits, **alternatives** (including conservative management) and the consequences of **no treatment**.

## Elements to cover
| Element | Example |
|---|---|
| Nature and purpose | What is removed and why |
| **Benefits** | Realistic, not guaranteed |
| **Material risks** | Common minor and rare serious; numbers where possible |
| **Alternatives** | Medical management, watchful waiting |
| Who will operate | Named surgeon, role of trainees |
| Recovery | Time off work, drains, scars |
| **Check understanding** | Teach-back; invite questions |
| Time to decide | Avoid signing on the trolley |

## Documentation
Record what was discussed, the numbers given, the questions asked and the information leaflet provided. The **signed form is evidence, not consent itself**: consent is the process.

> Consent is a conversation about nature, benefits, material risks and alternatives, with understanding checked.', '{"0": "Obtaining a signature without information makes the consent invalid.\n\n**Would be correct if** the question asked what makes consent **legally and ethically defective**.", "1": "An undifferentiated list overwhelms the patient and obscures what matters.\n\n**Would be correct if** the question asked what to include in a **written leaflet** as supplementary detail, still organised by importance.", "2": "The duty to disclose material risks does not depend on the patient asking.\n\n**Would be correct if** she had explicitly **declined** detailed information, which must be respected and documented.", "4": "A competent adult consents for herself.\n\n**Would be correct if** she **lacked capacity**, where a lawful surrogate or best-interests process applies."}'),
  ('BEH-0032', 'Behavioural Sciences', 'Communication skills', 'Shared decision making', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 68-year-old man with early prostate cancer faces a choice between surgery, radiotherapy and active surveillance, each with different risks. Which approach best supports his decision?', '["Tell him which option you would choose and advise him to take it", "Give him a leaflet and ask him to decide alone", "Shared decision making: present options with their benefits and harms, explore what matters most to him, and decide together", "Let his family decide since the choice is difficult", "Recommend surgery because it is the most definitive"]', 2, 2, 'Where options have **different trade-offs** and no single best answer (a "preference-sensitive" decision), **shared decision making** is appropriate: the clinician brings evidence about options, and the patient brings values and priorities.

## Three-talk model
| Stage | Content |
|---|---|
| **Team talk** | "There are several reasonable options; let us consider them together" |
| **Option talk** | Describe each option with **benefits and harms**, using absolute numbers and visual aids |
| **Decision talk** | Explore **what matters most** (continence, potency, avoiding surgery, anxiety about waiting), then decide |

## Tools and techniques
**Decision aids**, absolute risk rather than relative risk, **natural frequencies** ("3 in 100" rather than "3%" alone), **teach-back**, and offering time and a second conversation.

## When shared decision making is not the model
In an **emergency**, or where there is only one clinically appropriate option, the clinician recommends and explains. Patients vary in how much they wish to decide: some ask for a clear recommendation, which can be given while still explaining the alternatives.

> Preference-sensitive choices call for shared decision making with the patient''s values at the centre.', '{"0": "A bare directive ignores his values in a decision that depends on them, although an offered recommendation can be part of the discussion.\n\n**Would be correct if** he **asked for your recommendation** after the options were explained, or if only one option were appropriate.", "1": "Handing over information without discussion is abandonment, not autonomy.\n\n**Would be correct if** the leaflet were a **supplement** to a conversation and he had asked for time to read it.", "3": "The decision belongs to the competent patient; family may support him with his consent.\n\n**Would be correct if** he **lacked capacity**.", "4": "Definitiveness is not the only consideration; surgery carries incontinence and erectile dysfunction risks that may matter more to him.\n\n**Would be correct if** his disease were **high risk** and surveillance clinically inappropriate, where options narrow."}'),
  ('BEH-0033', 'Behavioural Sciences', 'Communication skills', 'Telephone and handover', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A night resident hands over a deteriorating patient to the day team. Which structure best reduces the risk of information being lost?', '["A verbal summary of whatever he remembers at the end of the shift", "A written list of patients with diagnoses only", "A structured handover such as SBAR, with the situation, background, assessment and recommendation, plus a clear task list and named responsibility", "Telling the nurse in charge and leaving her to inform the doctors", "Sending a message and leaving without confirming receipt"]', 2, 2, 'Handover is a high-risk moment for error. **Structured handover** reduces omissions:

| **SBAR** | Content |
|---|---|
| **S — Situation** | Who, where, what is happening now |
| **B — Background** | Diagnosis, relevant history, what has been done |
| **A — Assessment** | Observations, trends, your interpretation and concern |
| **R — Recommendation** | What is needed, by when, and who will do it |

## Good practice
- **Face to face** where possible, in a quiet place, with written support
- **Named responsibility** for each outstanding task and a **time frame**
- **Read-back** of critical information (drug doses, results, plans)
- Flag patients who are **sick or deteriorating** first
- Include **ceilings of care** and resuscitation decisions
- Escalation plan: whom to call if the patient worsens

## Related tools
**ISBAR** (adds identification), **I-PASS** (illness severity, patient summary, action list, situation awareness, synthesis by receiver) with **read-back by the receiver**.

> Structured handover with named tasks and read-back protects patients at transitions of care.', '{"0": "An unstructured recollection omits information and depends on memory at the end of a long shift.\n\n**Would be correct if** the question asked what **predisposes** to handover error.", "1": "Diagnoses alone give no assessment, plan or outstanding tasks.\n\n**Would be correct if** the list were an **adjunct** to a structured verbal handover.", "3": "Delegating the handover through a third party invites distortion and leaves responsibility unclear.\n\n**Would be correct if** nursing handover were **in addition** to a direct medical handover.", "4": "Unconfirmed messages are a classic cause of missed critical information.\n\n**Would be correct if** the message were used to **supplement** a conversation whose receipt was confirmed."}'),
  ('BEH-0034', 'Behavioural Sciences', 'Communication skills', 'Patient education', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient with limited literacy is started on insulin. Which technique best confirms that she can manage it safely at home?', '["Giving her a detailed written instruction sheet", "Asking ''Do you understand?'' and accepting a yes", "Explaining quickly and repeating it twice", "Teach-back, asking her to explain and demonstrate the steps in her own words and with the device", "Telling her to call if she has problems"]', 3, 3, '**Teach-back** (the "closing the loop" technique) asks the patient to **explain in her own words** and **demonstrate** the skill, so misunderstandings surface before discharge. It checks the teaching, not the patient''s intelligence, and is framed accordingly: "I want to be sure I explained this clearly: can you show me how you will draw up the dose?"

## Health literacy practices
| Practice | Detail |
|---|---|
| **Plain language** | Short sentences, no jargon, "sugar" rather than "glycaemia" |
| Limit to **three key points** | Prioritise what she must do |
| **Show and demonstrate** | Devices, injection sites, rotation |
| **Teach-back and show-back** | Repeat until correct |
| **Pictorial aids** | Dose diagrams, colour coding |
| Involve a **family member** | With her consent |
| Written material at low reading level | As a reminder, not the main teaching |
| Follow-up | Early review, phone check, contact for problems |

Specific to insulin: recognising and treating **hypoglycaemia**, what to do when unwell or **fasting**, storage, and not stopping insulin abruptly in type 1 diabetes.

> Teach-back and show-back confirm understanding; "do you understand?" does not.', '{"0": "Written instructions are of limited value to someone with limited literacy and do not confirm skill.\n\n**Would be correct if** the question asked for a **memory aid** for a patient who reads comfortably.", "1": "A yes to a closed question often reflects politeness or embarrassment.\n\n**Would be correct if** the question asked which practice **fails** to detect misunderstanding.", "2": "Repetition without checking leaves understanding unverified.\n\n**Would be correct if** the question concerned **reinforcing** information after teach-back has confirmed understanding.", "4": "An open invitation to call is useful but does not establish that she can inject safely tonight.\n\n**Would be correct if** the question asked about **safety netting**, which complements teaching."}'),
  ('BEH-0035', 'Behavioural Sciences', 'Communication skills', 'Working in teams', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A junior doctor believes a senior colleague is about to operate on the wrong side but feels unable to speak up. Which tool is designed to help in this situation?', '["Waiting until after the operation to raise it", "Writing an anonymous complaint", "Graded assertiveness, such as the PACE or CUS approach, within a surgical safety checklist culture", "Leaving the theatre to avoid involvement", "Asking a nurse to mention it casually"]', 2, 2, '**Graded assertiveness** gives junior members a structured way to escalate a concern, overcoming **hierarchy** and **authority gradients**, which are major contributors to error.

| **PACE** | Example |
|---|---|
| **P — Probe** | "Can I check which side we are operating on?" |
| **A — Alert** | "I am concerned the consent says the left side." |
| **C — Challenge** | "We need to stop and check the consent and imaging." |
| **E — Emergency** | "Stop. We must not proceed until this is confirmed." |

The **CUS** phrasing is similar: "I am **Concerned**… I am **Uncomfortable**… this is a **Safety** issue."

## System support
The **WHO surgical safety checklist** builds in a **time out** before incision: identity, site, procedure and consent confirmed aloud, side **marked**, allergies, antibiotic prophylaxis, imaging available, and introductions so everyone can speak by name. **Stop the line** authority means anyone may halt the procedure.

**Wrong-site surgery** is a "never event"; prevention depends on checklists, site marking and a culture where speaking up is expected and welcomed.

> Graded assertiveness plus a checklist culture lets anyone stop an unsafe procedure.', '{"0": "Raising it afterwards cannot prevent the harm.\n\n**Would be correct if** the question asked about **incident reporting and review** after an event.", "1": "An anonymous complaint does nothing for the patient on the table.\n\n**Would be correct if** the concern were about **ongoing cultural or behavioural problems** and other routes had failed.", "3": "Leaving abandons the patient and the team.\n\n**Would be correct if** the question asked what **not** to do when witnessing a safety risk.", "4": "Delegating a serious concern dilutes it and delays action.\n\n**Would be correct if** the nurse were **also** raising it, as part of a shared stop-the-line response."}'),
  ('BEH-0036', 'Behavioural Sciences', 'Behavioural sciences', 'Grief and bereavement', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'Four months after her husband''s death, a woman still weeps often, sometimes feels she hears his voice on the stairs, and has gradually resumed work and social contact. She is eating and sleeping reasonably. What does this represent?', '["Normal grief, needing support rather than medication", "Major depressive disorder requiring antidepressants", "Prolonged grief disorder", "Psychotic depression", "Adjustment disorder requiring psychotherapy"]', 0, 0, '**Normal grief** includes waves of sadness, yearning, tearfulness, and **brief illusions or hallucinations of the deceased** (hearing their voice or glimpsing them), which are culturally common and not psychotic. Function **gradually recovers**, as here.

## Normal grief versus depression
| Feature | **Normal grief** | **Depression** |
|---|---|---|
| Focus | **Loss of the person**, yearning | Pervasive worthlessness, guilt |
| Course | Waves, improving over months | Persistent, unremitting |
| Self-esteem | Preserved | **Globally reduced** |
| Pleasure | Returns in some areas | **Anhedonia** throughout |
| Suicidal ideas | Wishing to join the deceased, without plan | **Active intent** |
| Hallucinations | **Brief, of the deceased**, insight kept | Mood-congruent, no insight |

## Prolonged grief disorder
Persistent intense yearning or preoccupation with marked functional impairment beyond **6 to 12 months** (criteria vary by classification), with identity disruption, disbelief or inability to accept the death. It responds to **specific grief-focused psychotherapy**.

## Management of normal grief
Listening, validation, practical help, information about what to expect, cultural and religious supports, and review. **Routine antidepressants and sedatives are not indicated**; treat depression if it develops.

> Grief with preserved self-esteem, improving function and brief hallucinations of the deceased is normal.', '{"1": "There is no pervasive anhedonia, worthlessness or functional collapse, and she is improving.\n\n**Would be correct if** she had **persistent low mood with anhedonia, guilt, weight loss and suicidal thoughts**.", "2": "Prolonged grief disorder involves persistent, disabling grief beyond 6 to 12 months with impaired function.\n\n**Would be correct if** at **a year** she remained unable to work or accept the death.", "3": "Psychotic depression involves mood-congruent delusions or hallucinations with loss of insight.\n\n**Would be correct if** she believed she was **being punished** or heard voices accusing her, with no insight.", "4": "Adjustment disorder applies to disproportionate reactions to stressors other than normal bereavement.\n\n**Would be correct if** she had **disabling symptoms after a job loss or relocation**."}'),
  ('BEH-0037', 'Behavioural Sciences', 'Behavioural sciences', 'Doctor-patient relationship', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient with newly diagnosed type 2 diabetes is intelligent and wants to manage her condition actively. Which model of the doctor-patient relationship best suits her care?', '["Activity-passivity, with the doctor acting and the patient receiving", "Guidance-cooperation, with the doctor instructing and the patient obeying", "Paternalism, with the doctor deciding in her best interests", "Consumerism, with the patient simply demanding what she wants", "Mutual participation, with the doctor as adviser and the patient as an active partner"]', 0, 4, '**Szasz and Hollender** described three models of the clinical relationship, each suited to different situations:

| Model | Doctor''s role | Patient''s role | Best suited to |
|---|---|---|---|
| **Activity-passivity** | Acts on the patient | Passive | **Unconscious patient, anaesthesia, resuscitation** |
| **Guidance-cooperation** | Instructs | Cooperates | **Acute illness**, for example pneumonia |
| **Mutual participation** | Advises, partners | **Active manager** | **Chronic disease**: diabetes, asthma, hypertension |

Chronic illness is managed mostly by the patient at home: diet, activity, monitoring, dose adjustment, foot care. Outcomes improve with **self-management education**, **agreed goals**, and attention to **self-efficacy**.

## Related ideas
- The **sick role** (Parsons): exemption from duties and expectation to seek help and try to recover; fits acute illness poorly for chronic conditions
- **Empowerment** and **concordance** rather than compliance
- **Chronic care model**: self-management support, decision support, delivery system design, clinical information systems, community resources

> Chronic disease is best served by mutual participation.', '{"0": "Activity-passivity applies when the patient cannot participate at all.\n\n**Would be correct if** the patient were **unconscious** or under anaesthesia.", "1": "Guidance-cooperation suits short acute illness where the patient follows instructions.\n\n**Would be correct if** she were acutely unwell with **pneumonia** needing a course of antibiotics.", "2": "Paternalism overrides the patient''s role and is inappropriate when she wants and can take an active part.\n\n**Would be correct if** urgent action were needed and she **could not participate**.", "3": "A purely consumerist stance omits clinical expertise and the shared reasoning that good care needs.\n\n**Would be correct if** the question asked about the risks of **demand-led** care."}'),
  ('BEH-0038', 'Behavioural Sciences', 'Behavioural sciences', 'Psychological treatment', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 30-year-old woman avoids lifts after a panic attack in one. She is treated with graded exposure to lifts combined with identifying and testing her belief that she will suffocate. Which treatment is this?', '["Psychoanalytic psychotherapy", "Interpersonal therapy", "Electroconvulsive therapy", "Cognitive behavioural therapy", "Motivational interviewing"]', 3, 3, '**Cognitive behavioural therapy (CBT)** combines **behavioural** techniques (graded **exposure**, response prevention, activity scheduling) with **cognitive** work (identifying automatic thoughts and **cognitive distortions**, testing beliefs through behavioural experiments). It is **structured, time-limited, goal-oriented**, present-focused and uses homework.

## Cognitive distortions
**Catastrophising**, all-or-nothing thinking, overgeneralisation, selective abstraction, personalisation, mind-reading.

## Indications with good evidence
| Condition | Note |
|---|---|
| **Panic disorder, phobias** | Exposure central; avoid reassurance-seeking |
| **Obsessive compulsive disorder** | **Exposure and response prevention** |
| Depression | Alone in mild to moderate, with medication in severe |
| **PTSD** | Trauma-focused CBT, EMDR |
| Insomnia, chronic pain, health anxiety, bulimia | Effective |

## Other psychological therapies
| Therapy | Focus |
|---|---|
| **Psychoanalytic / psychodynamic** | Unconscious conflict, transference, early relationships |
| **Interpersonal therapy** | Current relationships and role transitions in depression |
| **Dialectical behaviour therapy** | Emotion regulation, self-harm, borderline personality |
| **Family therapy** | System and interactions, for example in anorexia nervosa |
| **Motivational interviewing** | Resolving ambivalence about change |

> Graded exposure plus belief testing is cognitive behavioural therapy.', '{"0": "Psychoanalytic therapy explores unconscious conflict and transference over a long period rather than using graded exposure.\n\n**Would be correct if** treatment focused on **early relationships and unconscious meaning** of her fear.", "1": "Interpersonal therapy addresses current relationship difficulties and role transitions, mainly in depression.\n\n**Would be correct if** her depression followed a **marital conflict or role change** and therapy targeted that.", "2": "ECT is used for severe or treatment-resistant depression, catatonia and some mania, not for specific phobias.\n\n**Would be correct if** she had **severe depression with psychosis or food refusal** needing rapid treatment.", "4": "Motivational interviewing resolves ambivalence about changing behaviour.\n\n**Would be correct if** she were **unsure whether she wanted to change** a habit such as smoking."}'),
  ('BEH-0039', 'Behavioural Sciences', 'Behavioural sciences', 'Psychopharmacology and behaviour', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient started on a selective serotonin reuptake inhibitor for depression reports after 5 days that nothing has changed and wants to stop. What is the most appropriate advice?', '["Stop the drug as it has failed", "Double the dose immediately", "Switch to a different class today", "Continue, because mood usually takes 2 to 4 weeks to improve, and review for side effects and suicidal thoughts", "Add an antipsychotic"]', 3, 3, '**Antidepressants** take time: some symptoms (sleep, appetite, anxiety) improve earlier, but **mood usually improves over 2 to 4 weeks**, with an adequate trial of **4 to 6 weeks at a therapeutic dose** before concluding failure. Early review matters because **side effects** appear first (nausea, headache, insomnia, sexual dysfunction) and because of the small early increase in **suicidal ideation**, especially in people under 25.

## Practical points
| Point | Detail |
|---|---|
| Explain the **time course** at the start | Prevents early discontinuation |
| Early review | 1 to 2 weeks, sooner if young or at risk |
| **Continue for 6 to 9 months** after remission | Longer if recurrent episodes |
| **Taper** on stopping | Avoid discontinuation symptoms (dizziness, flu-like, electric-shock sensations), worst with paroxetine and venlafaxine |
| Risks | **Hyponatraemia** in the elderly, bleeding risk with NSAIDs, **serotonin syndrome** with other serotonergic drugs, including tramadol and linezolid |
| Bipolar disorder | Antidepressant alone can precipitate **mania** |

Adherence improves markedly when patients are told in advance about the **delay in benefit**, likely early side effects and the planned duration.

> Give an adequate trial: 2 to 4 weeks for mood, 4 to 6 weeks before judging failure.', '{"0": "Stopping at 5 days abandons a treatment that has not had time to work.\n\n**Would be correct if** she had **intolerable side effects** or signs of serotonin syndrome.", "1": "Dose increases are considered after an adequate trial, not at 5 days.\n\n**Would be correct if** there were **partial response after 4 weeks** at a starting dose.", "2": "Switching before an adequate trial wastes effective options.\n\n**Would be correct if** there were **no response after 4 to 6 weeks** at an adequate dose.", "4": "Antipsychotic augmentation is for treatment-resistant or psychotic depression, not first-line at 5 days.\n\n**Would be correct if** she had **psychotic symptoms** or had failed several adequate trials."}'),
  ('BEH-0040', 'Behavioural Sciences', 'Behavioural sciences', 'Behavioural genetics and environment', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A study finds that identical twins reared apart show a high correlation for a trait, while adoptive siblings reared together show little correlation. What does this pattern suggest?', '["A substantial genetic contribution to the trait", "A purely environmental cause", "That the trait is determined entirely by parenting style", "That the trait is caused by a single gene", "That measurement error explains the findings"]', 0, 0, 'Comparing **monozygotic twins reared apart** (sharing genes, not environment) with **adoptive siblings reared together** (sharing environment, not genes) separates genetic from shared environmental influence. High correlation in the first and low in the second indicates a **substantial heritable component**.

## Study designs in behavioural genetics
| Design | What it separates |
|---|---|
| **Twin studies** | Monozygotic (100% of genes) versus dizygotic (50%) concordance |
| **Adoption studies** | Biological versus rearing family resemblance |
| Twins reared apart | Genes without shared environment |
| **Family studies** | Aggregation, but genes and environment confounded |

## Interpreting heritability
- **Heritability** describes variation **within a population**, not the cause in an individual, and is not fixed: it changes with environment
- High heritability does **not** mean unmodifiable: **phenylketonuria** is highly heritable yet managed by diet
- Most behavioural traits are **polygenic**, with **gene-environment interaction** (for example stress interacting with genetic vulnerability) and **epigenetic** effects
- Concordance well below 100% in identical twins, as in schizophrenia (about 40 to 50%), shows that environment matters

> Twins reared apart plus adoption data separate genetic from environmental contributions.', '{"1": "A purely environmental cause would produce resemblance among those reared together, not among separated twins.\n\n**Would be correct if** **adoptive siblings** resembled each other strongly and separated twins did not.", "2": "Parenting style is part of the shared environment, which shows little effect in this pattern.\n\n**Would be correct if** the data showed strong **shared environment** effects.", "3": "These designs estimate overall heritability and cannot identify single-gene inheritance.\n\n**Would be correct if** the study were a **linkage or segregation analysis** showing a Mendelian pattern.", "4": "Systematic measurement error would not produce this specific contrast between designs.\n\n**Would be correct if** correlations were **uniformly low** across all designs because the instrument was unreliable."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Behavioural Sciences', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BEH-0021' AND 'BEH-0040';

INSERT INTO question_counters (prefix, n) VALUES ('BEH', 40) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 40);
