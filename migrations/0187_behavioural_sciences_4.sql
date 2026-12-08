-- PGET Paper I and FCPS Part 1: Behavioural Sciences, Behavioural sciences, 20 questions (BEH-0061 to BEH-0080).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BEH-0061', 'Behavioural Sciences', 'Behavioural sciences', 'Psychiatric disorders', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 24-year-old man has had 6 weeks of elevated mood, reduced need for sleep, rapid speech, grandiose plans and overspending, following two previous episodes of depression. Which treatment is most appropriate for the acute episode?', '["An SSRI alone", "A benzodiazepine alone for several months", "Cognitive behavioural therapy alone", "No treatment, as elevated mood is not harmful", "An antipsychotic or a mood stabiliser such as lithium or valproate, with any antidepressant stopped"]', 0, 4, 'This is a **manic episode** in **bipolar affective disorder** (previous depressive episodes plus mania). Acute treatment uses an **antipsychotic** (olanzapine, quetiapine, risperidone, haloperidol) or a **mood stabiliser** (**lithium**, valproate), and any **antidepressant must be stopped**, as it can prolong or worsen mania.

## Features of mania
Elevated or irritable mood, **reduced need for sleep**, **pressure of speech**, flight of ideas, grandiosity, distractibility, disinhibition, overspending, increased sexual activity, and in severe cases psychotic symptoms; **insight is typically lost**.

## Longer-term management
| Drug | Notes |
|---|---|
| **Lithium** | Best evidence for **relapse prevention and anti-suicidal effect**; narrow therapeutic index; monitor **levels, renal and thyroid function**; toxicity with dehydration, NSAIDs, thiazides, ACE inhibitors; tremor, polyuria, weight gain |
| **Valproate** | Effective but **teratogenic**: avoid in women of childbearing potential |
| **Lamotrigine** | Better for bipolar depression; rash risk |
| Quetiapine, olanzapine, aripiprazole | Maintenance options; metabolic monitoring |

Psychological work (psychoeducation, sleep and routine regulation, relapse signatures, family intervention) reduces relapse but is not sufficient alone in acute mania. Admission may be needed where there is risk from disinhibition, exhaustion or psychosis.

> Acute mania: antipsychotic or mood stabiliser, and stop antidepressants.', '{"0": "An SSRI alone can precipitate or worsen mania.\n\n**Would be correct if** he had **unipolar depression** with no history of mania.", "1": "Benzodiazepines may help sleep and agitation briefly but do not treat mania and risk dependence.\n\n**Would be correct if** short-term sedation were needed **alongside** definitive treatment.", "2": "Psychological therapy cannot control acute mania, though it helps prevent relapse.\n\n**Would be correct if** he were **euthymic** and working on relapse prevention.", "3": "Mania carries serious risks of financial, social, sexual and physical harm.\n\n**Would be correct if** the question asked about **mild hypomania with no impairment**, which still needs review but not necessarily admission."}'),
  ('BEH-0062', 'Behavioural Sciences', 'Behavioural sciences', 'Psychiatric disorders', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 28-year-old man spends 4 hours a day washing his hands because of intrusive thoughts of contamination that he recognises as his own and senseless, but cannot resist. Which treatment combination has the best evidence?', '["Benzodiazepines", "Exposure and response prevention with an SSRI at higher doses than for depression", "Antipsychotic monotherapy", "Psychoanalysis", "Reassurance that his hands are clean"]', 1, 1, 'This is **obsessive compulsive disorder**. **Obsessions** are intrusive, recognised as one''s own (unlike thought insertion) and resisted; **compulsions** are repetitive acts that temporarily relieve the anxiety and thereby **maintain** the cycle.

```flow
Obsession (contamination thought) -> anxiety rises -> compulsion (washing) -> anxiety falls briefly -> belief reinforced -> cycle repeats
```

## Treatment
| Option | Note |
|---|---|
| **Exposure and response prevention** | The specific behavioural treatment: face the trigger, **do not perform** the compulsion, let anxiety fall naturally |
| **SSRIs** | Effective, often needing **higher doses and longer trials (10 to 12 weeks)** than in depression |
| Clomipramine | Tricyclic with strong evidence; more side effects |
| Antipsychotic augmentation | For partial response |
| Reassurance | **Counterproductive**: acts as a compulsion by proxy |

Family members are advised not to participate in rituals or provide repeated reassurance (**accommodation**), as this maintains the disorder.

## Related
**Body dysmorphic disorder**, hoarding, trichotillomania and skin picking are grouped with OCD. Comorbid depression is common. Tics and streptococcal-associated presentations occur in children.

> OCD: exposure and response prevention plus a higher-dose SSRI; avoid reassurance.', '{"0": "Benzodiazepines relieve anxiety briefly, promote avoidance and risk dependence.\n\n**Would be correct if** the question asked about a drug that **undermines** exposure therapy.", "2": "Antipsychotics are used only as augmentation, not as monotherapy.\n\n**Would be correct if** he had **partial response** to an adequate SSRI trial and augmentation was being considered.", "3": "Psychoanalysis lacks evidence in OCD.\n\n**Would be correct if** the question concerned an approach focused on **unconscious conflict** rather than symptom change.", "4": "Reassurance temporarily relieves anxiety and reinforces the cycle.\n\n**Would be correct if** the question asked what family members should **stop** doing."}'),
  ('BEH-0063', 'Behavioural Sciences', 'Behavioural sciences', 'Child behaviour', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 7-year-old boy cannot stay seated, interrupts constantly, loses his belongings and cannot sustain attention. The problems occur both at school and at home and have lasted over a year, impairing his learning. What is the most appropriate first step in management?', '["Start a stimulant immediately without further information", "Confirm the diagnosis with information from school and home, then start behavioural parent training and classroom strategies", "Advise stricter punishment at home", "Restrict sugar from the diet as the main treatment", "Reassure that all boys behave like this"]', 1, 1, 'This is **attention deficit hyperactivity disorder (ADHD)**: inattention and/or hyperactivity-impulsivity, present **before age 12**, in **more than one setting**, for at least **6 months**, causing **impairment**, and not better explained by another condition.

## Assessment
Information from **parents and teachers** (rating scales), developmental and family history, hearing and vision, screening for **comorbidity** (learning difficulty, oppositional defiant disorder, tics, autism, anxiety, sleep disorder) and for stressors such as abuse or neglect.

## Management
| Step | Detail |
|---|---|
| **Psychoeducation** | For family and school |
| **Behavioural parent training** | First line in younger children; consistent routines, clear instructions, **positive reinforcement** |
| **Classroom strategies** | Front seating, short tasks, movement breaks, written instructions |
| **Medication** | **Methylphenidate** or amphetamines first line in moderate to severe cases; atomoxetine, guanfacine as alternatives |
| Monitoring | Growth, appetite, sleep, blood pressure and pulse, mood |

Diet restriction (such as removing sugar or additives) is **not** an effective primary treatment. Punishment alone worsens behaviour and self-esteem.

> Confirm across settings, then behavioural measures, with medication for moderate to severe impairment.', '{"0": "Medication is considered after diagnosis is confirmed and behavioural measures are in place, and in moderate to severe cases.\n\n**Would be correct if** the diagnosis were **established** with severe impairment despite behavioural measures.", "2": "Punishment alone is ineffective and harms the relationship and self-esteem.\n\n**Would be correct if** the question asked which approach **worsens** outcomes.", "3": "Dietary restriction has little effect and delays effective treatment.\n\n**Would be correct if** a clear, reproducible **food intolerance** had been identified, which is uncommon.", "4": "Normal variation does not cause a year of cross-setting impairment in learning.\n\n**Would be correct if** the behaviour were **developmentally normal, situational and not impairing**."}'),
  ('BEH-0064', 'Behavioural Sciences', 'Behavioural sciences', 'Child development', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 3-year-old has little interest in other children, does not share enjoyment or point to show things, has limited speech with repetitive phrases, lines up toys and is distressed by changes in routine. What is the most likely diagnosis?', '["Isolated hearing impairment", "Selective mutism", "Autism spectrum disorder", "Attention deficit hyperactivity disorder", "Normal variation in development"]', 2, 2, 'This is **autism spectrum disorder**: persistent difficulties in **social communication and interaction** together with **restricted, repetitive behaviours**, present from early development and causing impairment.

## Core features
| Domain | Examples |
|---|---|
| **Social communication** | Reduced eye contact, little **joint attention** (not pointing to show), limited sharing of enjoyment, difficulty with reciprocal conversation |
| **Restricted and repetitive** | Lining up objects, **insistence on sameness**, distress at change, stereotyped movements, intense narrow interests, **sensory** over- or under-responsiveness |

## Assessment
Hearing test (always), developmental history, observation, structured instruments, and screening for comorbidity: **intellectual disability**, **epilepsy**, ADHD, anxiety, sleep and feeding problems, constipation. Look for associated conditions such as **fragile X** and tuberous sclerosis.

## Management
**Early intervention** with structured behavioural and communication programmes, speech and language therapy, **parent-mediated** approaches, educational support, and management of comorbidity. Medication treats specific comorbid symptoms (such as severe irritability or ADHD), not the core condition.

Earlier recognition improves outcome, so "wait and see" is avoided for children with red flags: **no babbling by 12 months, no single words by 16 months, no two-word phrases by 24 months, loss of skills at any age**.

> Social communication difficulty plus repetitive, inflexible behaviour from early childhood = autism spectrum disorder.', '{"0": "Hearing loss impairs speech but not joint attention, social reciprocity or flexibility, and must still be excluded.\n\n**Would be correct if** he had **delayed speech with normal social interaction** and responded poorly to sound.", "1": "Selective mutism is failure to speak in specific settings with normal speech elsewhere.\n\n**Would be correct if** he spoke **freely at home** but not at school, with normal social interest.", "3": "ADHD involves inattention and hyperactivity without the social communication and repetitive features.\n\n**Would be correct if** he were **overactive and inattentive** but socially engaged.", "4": "This cluster is not normal variation and warrants assessment.\n\n**Would be correct if** he had **mild speech delay alone** with normal social and play development."}'),
  ('BEH-0065', 'Behavioural Sciences', 'Behavioural sciences', 'Pain and placebo', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'In a trial, patients given an inert tablet with a confident explanation report significant pain relief. Which statement about this effect is correct?', '["It proves the pain was imaginary", "It occurs only in suggestible or uneducated people", "It has no measurable physiological basis", "It means the patient was lying about the pain", "It is a real psychobiological response involving expectation and endogenous opioid and dopamine pathways, and can be blocked by naloxone"]', 0, 4, 'The **placebo response** is a genuine **psychobiological** phenomenon. Expectation and conditioning activate descending pain-modulating pathways involving **endogenous opioids**, **dopamine** and cannabinoid systems; placebo analgesia can be **partly reversed by naloxone**, and is visible on functional imaging in the periaqueductal grey, anterior cingulate and prefrontal cortex.

## What influences it
| Factor | Effect |
|---|---|
| **Expectation** | Stronger with confident, warm explanation |
| **Conditioning** | Previous experience of relief |
| **Clinician manner** | Empathy and time increase response |
| Route and ritual | Injections and procedures produce larger effects than tablets |
| Outcome type | Larger for **subjective** outcomes (pain, nausea, mood) than for objective ones |

## Nocebo
Negative expectation produces **nocebo** effects: side effects from inert tablets, worse pain after a gloomy explanation, and non-adherence after warnings framed negatively.

## Implications
It does **not** mean the symptom was unreal or the patient dishonest, and it is **not** confined to particular personality types. Clinically, the ethical use is to **maximise the context effects of genuine treatment** (clear explanation, confidence, continuity), not to prescribe deceptive placebos.

> Placebo analgesia is real, mediated by expectation and endogenous opioid pathways.', '{"0": "Placebo response says nothing about whether pain is genuine; real pain responds to placebo.\n\n**Would be correct if** the question asked which inference is a **common error**.", "1": "No consistent personality or education profile predicts placebo response.\n\n**Would be correct if** the question asked about a **myth** regarding placebo.", "2": "Imaging and pharmacological blockade demonstrate a clear physiological basis.\n\n**Would be correct if** the effect were only reporting bias, which it is not.", "3": "Reported relief after placebo is not evidence of deception.\n\n**Would be correct if** the question concerned **malingering**, which requires evidence of deliberate feigning for external gain."}'),
  ('BEH-0066', 'Behavioural Sciences', 'Medical ethics', 'Safeguarding', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 4-year-old presents with a spiral fracture of the humerus. The history changes between tellings, presentation was delayed by 2 days, and there are bruises of different ages on the back. What is the correct action?', '["Accept the parents'' explanation and discharge with follow-up", "Confront the parents with an accusation of abuse", "Discharge and report the family to the police without examination or documentation", "Treat the injury, document findings carefully and refer to the child protection team under local safeguarding procedures", "Take no action unless the child discloses abuse"]', 3, 3, 'The features described are **red flags for physical abuse**: an **inconsistent or changing history**, **delayed presentation**, an injury **not consistent with the stated mechanism or developmental stage**, and **bruises of different ages** in sites unusual for accidental injury.

## The clinician''s duty
| Step | Detail |
|---|---|
| **Treat the child** | Medical needs first |
| **Document** | Verbatim history, body map, measurements, photographs where protocol allows |
| **Examine fully** | Including growth, development, neglect signs, other injuries |
| **Investigate** | Skeletal survey in young children, clotting screen, imaging for head injury as indicated |
| **Refer** | To the designated **child protection** lead or team, under local procedures |
| **Share information** | With relevant agencies; **safeguarding overrides confidentiality** |
| **Communicate honestly** | Explain to parents that further assessment is needed, without accusation |
| **Consider siblings** | They may also be at risk |

The clinician''s role is to **recognise and refer**, not to investigate or determine culpability.

## Other forms of abuse
Neglect (commonest), emotional abuse, sexual abuse, fabricated or induced illness. Similar principles apply to **vulnerable adults** and to **domestic violence**, where routine enquiry should be made privately and never in the presence of the suspected perpetrator.

> Suspected child abuse: treat, document, refer through safeguarding procedures.', '{"0": "Discharging a child with these features risks further serious harm or death.\n\n**Would be correct if** the history, mechanism and findings were **fully consistent** with an accidental injury and there were no other concerns.", "1": "Accusation may place the child at greater risk and compromise the assessment.\n\n**Would be correct if** the question asked which approach is **unsafe and unprofessional**.", "2": "Discharge without assessment and documentation fails the child, and referral should follow local safeguarding procedures.\n\n**Would be correct if** the question asked what **not** to do.", "4": "Young children often cannot disclose; recognition depends on clinical findings.\n\n**Would be correct if** the question concerned the **value of disclosure** as additional evidence, which does not alter the duty to refer."}'),
  ('BEH-0067', 'Behavioural Sciences', 'Medical ethics', 'Confidentiality and records', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A journalist telephones the hospital asking about the condition of a well-known politician admitted after a road accident. What is the appropriate response?', '["Give a brief general update since the admission is already public knowledge", "Confirm the admission but refuse details", "Provide the information if the journalist promises not to publish it", "Ask the nurse in charge to speak instead", "Decline to confirm or discuss any information and refer the enquiry to the hospital''s designated spokesperson"]', 0, 4, 'Confidentiality applies equally to **public figures**. Even confirming an admission discloses personal health information. Enquiries from the media are **declined** and routed to the hospital''s **designated spokesperson**, who releases information only with the **patient''s consent** (or that of a lawful decision-maker) and only what has been agreed.

## Practical confidentiality rules
| Situation | Rule |
|---|---|
| Media enquiries | Refer to the designated spokesperson; no confirmation |
| Relatives by telephone | Verify identity, obtain the patient''s consent, avoid detailed disclosure to unverified callers |
| **Corridors, lifts, canteens** | Do not discuss identifiable patients |
| **Social media** | Never post clinical details or images, even anonymised, without consent |
| Records | Access only for patients in your care; **audit trails** detect browsing out of curiosity |
| Teaching and publication | **Consent** and de-identification |
| Police requests | Disclose only with consent, statutory duty or court order, unless necessary to prevent serious harm |

Breaches harm trust in the whole institution, and curiosity-driven record access is a disciplinary matter.

> Confidentiality applies to public figures: decline and refer to the spokesperson.', '{"0": "Public interest in a person does not create a public interest justification for disclosure.\n\n**Would be correct if** the **patient had consented** to a specific statement being issued.", "1": "Confirming the admission is itself a disclosure of health information.\n\n**Would be correct if** the patient had **authorised** confirmation of admission only.", "2": "Promises of non-publication provide no protection and do not create consent.\n\n**Would be correct if** the question asked which reasoning is **invalid**.", "3": "Delegating the breach to a colleague does not make it acceptable.\n\n**Would be correct if** the question concerned directing the call to the **designated spokesperson**, which is a specific role, not simply another clinician."}'),
  ('BEH-0068', 'Behavioural Sciences', 'Medical ethics', 'Conscientious objection', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A doctor has a conscientious objection to providing emergency contraception. A woman requests it within the effective time window. What must the doctor do?', '["Refuse and give no further information", "Provide a lecture on the moral status of the embryo", "Delay until she consults someone else of her own accord", "Tell her promptly of the objection and ensure she can access the service without delay, for example by immediate referral", "Report her to her family"]', 3, 3, '**Conscientious objection** permits a clinician to decline to provide a specific lawful procedure, but it does **not** permit obstructing the patient''s access. The clinician must:

1. **Tell the patient promptly** that they have an objection, without expressing moral judgement
2. **Not withhold information** about the options available
3. **Arrange prompt alternative access**, which matters especially for **time-critical** treatments such as emergency contraception
4. Provide **emergency care** where no alternative is available in time

## Limits of the objection
| Permitted | Not permitted |
|---|---|
| Declining to perform the procedure | Refusing to refer or inform |
| Declining elective participation | Abandoning a patient in an emergency |
| Holding personal beliefs | **Imposing** them on the patient, moralising or shaming |
| Objecting to a procedure | Objecting to **a person or group** (discrimination) |

The patient''s **autonomy and timely access** take precedence over the clinician''s convenience; the objection is to the **act**, not to the patient.

> Declare the objection, do not obstruct, and ensure prompt access elsewhere.', '{"0": "Withholding information obstructs care and exceeds the scope of conscientious objection.\n\n**Would be correct if** the question asked what makes an objection **unethical**.", "1": "Moralising imposes the clinician''s beliefs on the patient and is prohibited.\n\n**Would be correct if** the patient had **asked** for a discussion of ethical considerations.", "2": "Delay defeats a time-critical treatment, and inaction is itself an obstruction.\n\n**Would be correct if** the treatment were **entirely elective** with no time pressure, where referral is still required.", "4": "Informing her family breaches confidentiality and may expose her to harm.\n\n**Would be correct if** the question asked which action is a **serious breach**."}'),
  ('BEH-0069', 'Behavioural Sciences', 'Medical ethics', 'Professional boundaries', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient being treated for depression tells her doctor she has developed romantic feelings for him and asks him to meet socially. What is the professionally appropriate response?', '["Accept, since she is a consenting adult", "Accept but keep the relationship secret", "Discharge her abruptly from the clinic without explanation", "Decline kindly, explain the professional boundary, and consider transferring her care if the therapeutic relationship cannot continue safely", "Ignore the statement and continue as though it had not been said"]', 3, 3, 'A **sexual or romantic relationship with a current patient** is professional misconduct. The **power imbalance**, access to intimate information, and the patient''s vulnerability (here, depression and possible **transference**) mean consent cannot be assumed to be free of that influence.

## Correct handling
| Step | Detail |
|---|---|
| **Respond kindly and clearly** | Acknowledge her feelings without shaming; state the boundary |
| **Name it as common** | Such feelings occur in therapeutic relationships |
| **Maintain professional conduct** | No social contact, gifts, private messaging or meetings |
| **Seek supervision** | Discuss with a senior colleague; document the conversation |
| **Consider transfer of care** | If the relationship can no longer be therapeutic, arrange continuity with a colleague |
| **Never abandon** | Transfer must ensure ongoing care |

## Other boundary issues
Treating **close family or friends** (impaired objectivity, incomplete history, awkward examinations), accepting valuable **gifts**, financial involvement with patients, social media contact, and self-prescribing. Chaperones should be offered for intimate examinations.

> Decline clearly and kindly, seek supervision, and transfer care if needed without abandoning the patient.', '{"0": "Adult status does not remove the power imbalance and vulnerability inherent in the clinical relationship.\n\n**Would be correct if** the question asked for a **common but invalid** justification.", "1": "Concealment compounds the breach.\n\n**Would be correct if** the question asked what **aggravates** misconduct.", "2": "Abrupt discharge without explanation abandons a patient with depression and may cause harm.\n\n**Would be correct if** care were **transferred with explanation and continuity**.", "4": "Ignoring the disclosure leaves the boundary ambiguous and the patient without a clear answer.\n\n**Would be correct if** the question asked which response **risks escalation**."}'),
  ('BEH-0070', 'Behavioural Sciences', 'Medical ethics', 'Global and local health ethics', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A charitable surgical camp offers free operations in a rural area for 3 days, with no arrangements for postoperative review or complications. Which ethical concern is most important?', '["That the services are free of charge", "That local staff may learn new techniques", "Lack of continuity of care, which may cause harm that outweighs the benefit", "That the camp is publicised locally", "That patients travel long distances to attend"]', 2, 2, 'Short-term surgical or medical camps can bring real benefit, but without **continuity of care** they risk serious harm: complications present after the team leaves, there is no follow-up, no clear responsibility, and local services must manage problems they did not create.

## Ethical requirements for short-term health activities
| Requirement | Detail |
|---|---|
| **Continuity** | Defined arrangements for follow-up and complications, agreed with local providers |
| **Local partnership** | Led by local needs and priorities, not visiting interests |
| **Competence and scope** | Only procedures the team would perform at home, with adequate facilities |
| **Consent** | In the patient''s language, without inducement; realistic expectations |
| **Records** | Documentation left with the patient and the local service |
| **Supplies and sterility** | Equipment, drugs and sterilisation standards maintained |
| **Capacity building** | Training and strengthening local services, not substituting for them |
| **Evaluation** | Outcomes audited, not just numbers operated |

Related concerns include **double standards** (accepting lower standards than at home), **trainees operating beyond competence**, and camps that undermine ongoing local services or distort demand.

> Without follow-up and local partnership, a camp may do more harm than good.', '{"0": "Free care is not itself a problem; the problem is unsupported care.\n\n**Would be correct if** the question concerned **charging** patients unaffordable fees.", "1": "Training local staff is a benefit, provided supervision and competence are maintained.\n\n**Would be correct if** visitors used patients for **unsupervised practice** beyond their competence.", "3": "Publicity is not the ethical issue, though claims must be accurate.\n\n**Would be correct if** advertising made **misleading promises** about outcomes.", "4": "Travel reflects unmet need; it should prompt attention to access, not objection to the camp.\n\n**Would be correct if** the question concerned how to make services **accessible** closer to home."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BEH-0071', 'Behavioural Sciences', 'Communication skills', 'Receiving complaints', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A relative complains angrily that his father was kept waiting and was spoken to rudely. The complaint appears justified. Which response is most appropriate?', '["Listen fully, acknowledge what went wrong, apologise sincerely, explain what will be done and tell him how to take it further if he wishes", "Explain that staff were busy and the ward was short-staffed", "Tell him to put it in writing and end the conversation", "Defend the colleague involved", "Point out that his father was treated free of charge"]', 0, 0, 'Most complaints are driven by **poor communication, feeling dismissed and lack of an apology**, rather than by clinical error. The effective response is **LEARN**-style: **Listen**, **Empathise and apologise**, **Acknowledge**, **Respond** with action, and **Notify** the formal route if he wishes to pursue it.

## Elements of a good response
| Element | Detail |
|---|---|
| **Listen without interrupting** | In a private place, sitting down |
| **Acknowledge** | Name the specific failing: "You are right that a three-hour wait is not acceptable" |
| **Apologise** | A genuine apology is not an admission of legal liability |
| **Explain** | Without excuses; explanation comes after acknowledgement |
| **Act** | What will change, and by whom |
| **Signpost** | The formal complaints process and patient liaison services |
| **Document and feed back** | Use it to improve the service |

A sincere apology **reduces** the likelihood of formal complaint and litigation. Defensiveness, excuses and blame-shifting escalate complaints.

> Listen, acknowledge, apologise, act, and signpost the formal route.', '{"1": "Staffing explanations before any acknowledgement read as excuses.\n\n**Would be correct if** given **after** acknowledgement and apology, as part of explaining what went wrong.", "2": "Deflecting to paperwork avoids the person in front of you and worsens the grievance.\n\n**Would be correct if** he **asked** how to make a formal complaint, where the process is explained helpfully.", "3": "Defending a colleague before the facts are known dismisses the complaint.\n\n**Would be correct if** the question asked what **escalates** a complaint.", "4": "Reminding a relative that care was free is dismissive and irrelevant to the standard owed.\n\n**Would be correct if** the question asked which response causes **offence**."}'),
  ('BEH-0072', 'Behavioural Sciences', 'Communication skills', 'Interprofessional communication', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A nurse telephones a resident at night: ''Bed 12 does not look right.'' Which response best protects the patient?', '["Give a telephone order for intravenous fluids and go back to sleep", "Ask for structured details including observations and the nurse''s main concern, then review the patient in person if any concern remains", "Ask her to call again if the patient deteriorates", "Tell her to document it and inform the day team", "Ask another nurse for a second opinion by telephone"]', 1, 1, 'Experienced nurses'' concern ("does not look right") is a recognised **early warning** that often precedes measurable deterioration. The safe response is to **gather structured information** (airway, breathing, circulation, conscious level, **early warning score** and trend, urine output, pain, new findings) and, if any concern remains, **assess the patient in person**.

## Why this matters
| Factor | Effect |
|---|---|
| **Track and trigger systems** | Early warning scores prompt escalation, but scores can lag behind clinical impression |
| **Nurse concern** | Independently predicts deterioration |
| **Telephone management** | Prone to error; subtle signs are invisible |
| **Failure to rescue** | Deaths often follow unrecognised or unescalated deterioration for hours |

## Good practice
Encourage **SBAR** on the call, ask directly "what worries you most?", give a clear plan with a **time to review**, state the **threshold for calling again**, and escalate to a senior colleague where needed. Never discourage a colleague from calling: that silences the warning system.

> Take the concern seriously, get structured information, and go and see the patient.', '{"0": "Prescribing by telephone without assessment risks missing the actual problem.\n\n**Would be correct if** the diagnosis and plan were already **established** and the order were a minor adjustment within an agreed plan.", "2": "Waiting for deterioration forfeits the chance to intervene early.\n\n**Would be correct if** the patient had been **assessed** and a clear plan with explicit escalation triggers had been set.", "3": "Deferring to the day team leaves an unassessed, possibly deteriorating patient overnight.\n\n**Would be correct if** the issue were a **routine, non-urgent** matter such as a repeat prescription for the morning.", "4": "A second telephone opinion adds delay without examining the patient.\n\n**Would be correct if** a **senior clinician** were asked to attend because the resident needed help."}'),
  ('BEH-0073', 'Behavioural Sciences', 'Communication skills', 'Cross-cultural communication', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient with newly diagnosed diabetes says she will manage it with a spiritual healer and herbal remedies rather than medicine. Which approach is most likely to keep her engaged and safe?', '["Tell her those beliefs are wrong and insist she take medication", "Agree to her plan without comment", "Explore her beliefs respectfully, ask what the remedies involve, explain risks of specific interactions and untreated disease, and negotiate a plan she accepts", "Discharge her for non-compliance", "Tell her she will go blind and lose her feet"]', 2, 2, '**Explanatory models** of illness differ, and many patients use **traditional, spiritual or complementary** practices alongside biomedical care. Dismissing them usually means the patient conceals them and disengages, which is more dangerous than knowing about them.

## A respectful approach (Kleinman''s questions)
What do you call this problem? What do you think caused it? What do you fear most about it? What treatment do you think you need?

| Step | Detail |
|---|---|
| **Ask and listen** | What is she taking, how much, from whom |
| **Identify real risks** | Hepatotoxic or nephrotoxic preparations, heavy-metal contamination, **steroid-containing** remedies, hypoglycaemia with some herbs, interactions with warfarin or antiretrovirals |
| **Name the danger clearly** | Untreated hyperglycaemia, diabetic ketoacidosis, complications |
| **Separate harmless from harmful** | Spiritual support, prayer and dietary practices can be respected and even encouraged |
| **Negotiate** | Agree monitoring and a trial period with review; offer the smallest acceptable first step |
| **Keep the door open** | Follow-up without judgement |

Examples relevant locally include **fasting in Ramadan** (plan dose adjustment rather than forbid), use of unlabelled remedies, and reliance on injections as "stronger" than tablets.

> Explore beliefs, name specific risks, negotiate a plan she will follow.', '{"0": "Confrontation drives concealment and disengagement.\n\n**Would be correct if** the question asked which approach **loses** the patient.", "1": "Silent agreement leaves her at risk of untreated diabetes and unrecognised harm from remedies.\n\n**Would be correct if** the practice were **clearly harmless** and alongside effective treatment.", "3": "Discharge abandons a patient at high risk of complications.\n\n**Would be correct if** care were **transferred** with continuity at her request.", "4": "Fear alone, without negotiation or support, rarely changes behaviour and damages trust.\n\n**Would be correct if** complications were explained **factually within a supportive discussion**."}'),
  ('BEH-0074', 'Behavioural Sciences', 'Communication skills', 'Teaching and feedback', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A consultant wants to give a junior useful feedback after an unsuccessful lumbar puncture. Which approach is most effective?', '["Point out the failure in front of the team to make the lesson memorable", "Say only that it was fine, to protect confidence", "Wait until the end-of-year appraisal", "Give it privately and soon, describe specific observed behaviours, explore the junior''s own view, and agree one or two concrete improvements", "List every error observed over the past month"]', 3, 3, 'Effective feedback is **timely**, **private**, **specific** and **behaviour-focused**, and it involves the learner''s **self-assessment** before the observer''s view, ending with an **agreed plan**.

## Features of good feedback
| Feature | Detail |
|---|---|
| **Timely** | Close to the event, while details are fresh |
| **Private and calm** | Not in front of patients or peers |
| **Specific and descriptive** | "The needle angle drifted cephalad" rather than "you were clumsy" |
| **Behaviour, not personality** | Changeable actions |
| **Learner first** | "How do you think it went? What would you do differently?" |
| **Balanced** | What worked, what to change |
| **Limited** | One or two priorities, not a catalogue |
| **Action plan** | Practice on a model, supervised repetition, reading |
| **Follow-up** | Check progress at the next attempt |

## Models
**Pendleton''s rules**, the **feedback sandwich** (now criticised for diluting the message), **ask-tell-ask**, and **R2C2** (relationship, reaction, content, coaching).

Public criticism humiliates and impairs learning; bland praise denies the learner the information they need. Learning procedural skills also depends on **deliberate practice** with specific goals and repeated feedback.

> Private, prompt, specific, learner-led, with one or two agreed actions.', '{"0": "Public criticism humiliates, damages the team and impairs learning.\n\n**Would be correct if** the question asked which practice **harms** trainees.", "1": "Empty reassurance withholds the information needed to improve.\n\n**Would be correct if** performance were **genuinely good**, where specific praise is appropriate.", "2": "Delaying to an annual appraisal loses the learning opportunity entirely.\n\n**Would be correct if** the question concerned **summative assessment**, which complements ongoing feedback.", "4": "A long list overwhelms and demoralises without changing behaviour.\n\n**Would be correct if** the question concerned a **structured review of persistent concerns**, handled with a documented plan and support."}'),
  ('BEH-0075', 'Behavioural Sciences', 'Communication skills', 'Communication in uncertainty', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient asks how long he has to live after a diagnosis of advanced cancer. Which response is best?', '["Give a precise figure in months to be definite", "Refuse to answer because nobody can know", "Tell him he has years, to protect his hope", "Suggest he ask the oncologist and move on", "Ask what he wants to know and why, then give a realistic range with its uncertainty, and discuss what can be planned for"]', 0, 4, 'Prognostic discussion begins with **why he is asking**: some want to plan practical matters, some want to know whether to travel or see family, some want reassurance. Then give an **honest range with explicit uncertainty**, framed in terms he can use.

## How to phrase it
| Approach | Example |
|---|---|
| **Explore first** | "What would be most helpful to know? Is there something you are planning?" |
| **Ranges, not points** | "Some people in your situation live a few months, some closer to a year; it is hard to be certain" |
| **Time bands** | Hours to days, days to weeks, weeks to months, months to years |
| **Hope with honesty** | "We will hope for the longer end and prepare for the shorter" |
| **Shift to the actionable** | Symptom control, who to involve, affairs, place of care, what to do if he deteriorates |
| **Offer review** | Revisit as the situation changes |

Clinicians generally **overestimate** survival. Precise figures are usually wrong and can damage trust; refusing to answer leaves patients unable to plan, which they often find worse than bad news.

**Advance care planning** flows from these conversations: preferences, resuscitation decisions, preferred place of care, and who should speak for him if he cannot.

> Ask why he wants to know, give an honest range with uncertainty, then plan.', '{"0": "A precise figure is usually inaccurate and can mislead or distress.\n\n**Would be correct if** the question asked which approach **damages** trust.", "1": "Refusing to answer leaves him unable to plan and feels evasive.\n\n**Would be correct if** he **declined** the information, where his choice is respected.", "2": "False optimism prevents planning and destroys trust when events unfold differently.\n\n**Would be correct if** the question asked what **collusion and false reassurance** look like.", "3": "Deflecting the question avoids a conversation he has chosen to have with you.\n\n**Would be correct if** a specific **treatment detail** genuinely required the oncologist, while still addressing his question."}'),
  ('BEH-0076', 'Behavioural Sciences', 'Behavioural sciences', 'Substance use', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 30-year-old man using injected heroin daily wants to stop. He has had several relapses after inpatient detoxification. Which treatment has the strongest evidence for reducing illicit use, infection risk and mortality?', '["Opioid substitution therapy with methadone or buprenorphine, with psychosocial support", "Repeated short inpatient detoxification alone", "Naloxone given daily", "Benzodiazepine maintenance", "Advice to use willpower"]', 0, 0, '**Opioid substitution (agonist) therapy** with **methadone** (full agonist) or **buprenorphine** (partial agonist) is the best-evidenced treatment for opioid dependence: it reduces illicit heroin use, injecting, **HIV and hepatitis C transmission**, crime and **overall mortality**, and retains people in care. **Detoxification alone** has high relapse rates and raises **overdose risk** through lost tolerance.

## Components of care
| Element | Detail |
|---|---|
| **Agonist therapy** | Methadone or buprenorphine, adequate dose, supervised initially |
| **Psychosocial support** | Contingency management, counselling, keyworking |
| **Harm reduction** | **Needle and syringe programmes**, **take-home naloxone**, wound care, safer injecting advice |
| **Infection care** | Testing and treatment for **HIV, hepatitis B and C**, hepatitis B vaccination, TB screening |
| **Relapse prevention** | **Naltrexone** for motivated abstinent patients |
| Social | Housing, employment, family, legal support |

## Key risks
**Overdose** after release from prison or after detoxification (lost tolerance); respiratory depression with concurrent **benzodiazepines or alcohol**; QT prolongation with high-dose methadone.

Dependence is a **chronic relapsing condition**: relapse is treated as part of the course, not as failure.

> Opioid dependence: substitution therapy with psychosocial support and harm reduction.', '{"1": "Detoxification alone is followed by high relapse rates and increased overdose death from lost tolerance.\n\n**Would be correct if** he were entering a **structured abstinence programme** with ongoing support and naltrexone.", "2": "Naloxone is an antagonist for emergency reversal of overdose, not a maintenance treatment; it would precipitate withdrawal.\n\n**Would be correct if** the question asked about **take-home overdose rescue** medication.", "3": "Benzodiazepines add dependence and markedly increase overdose risk with opioids.\n\n**Would be correct if** the question asked which combination **raises mortality**.", "4": "Exhortation alone ignores the neurobiology of dependence and the evidence base.\n\n**Would be correct if** the question asked about an approach that **fails** and stigmatises."}'),
  ('BEH-0077', 'Behavioural Sciences', 'Behavioural sciences', 'Behavioural neuroscience', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'Which neural pathway is central to the reinforcing effects of drugs such as cocaine, nicotine and opioids, despite their different molecular targets?', '["Corticospinal tract", "Mesolimbic dopamine projection from the ventral tegmental area to the nucleus accumbens", "Dorsal column pathway", "Nigrostriatal dopamine pathway as the primary reward route", "Hypothalamic-pituitary-thyroid axis"]', 1, 1, 'All major drugs of dependence, whatever their initial target, converge on increasing **dopamine** in the **nucleus accumbens** via the **mesolimbic pathway** from the **ventral tegmental area**. This system normally signals **reward prediction and salience**, and drugs hijack it.

## Mechanisms converging on dopamine
| Drug | Primary action |
|---|---|
| **Cocaine** | Blocks dopamine (and noradrenaline, serotonin) **reuptake** |
| **Amphetamine** | Promotes dopamine **release**, reverses transporters |
| **Nicotine** | Nicotinic receptors on VTA neurons |
| **Opioids** | Mu receptors inhibit GABA interneurons, **disinhibiting** dopamine neurons |
| **Alcohol** | GABA-A potentiation, NMDA inhibition, indirect dopamine effect |
| **Cannabis** | CB1 receptors modulate the same circuit |

## Related concepts
| Concept | Meaning |
|---|---|
| **Tolerance** | Reduced effect with repeated use (receptor and signalling changes) |
| **Sensitisation** | Increased response, notably drug-seeking |
| **Withdrawal** | Opposite-direction adaptation when the drug stops |
| **Craving and cue reactivity** | Conditioned responses involving amygdala and prefrontal circuits |
| **Loss of control** | Impaired prefrontal regulation of the reward circuit |

Dopamine pathways: mesolimbic (**reward**), mesocortical (cognition, negative symptoms), **nigrostriatal** (movement, Parkinson disease, extrapyramidal side effects), tuberoinfundibular (**prolactin** inhibition).

> The mesolimbic dopamine pathway is the common final route of drug reinforcement.', '{"0": "The corticospinal tract carries voluntary motor commands.\n\n**Would be correct if** the question concerned **upper motor neurone** signs after a stroke.", "2": "The dorsal columns carry proprioception and fine touch.\n\n**Would be correct if** the question concerned **subacute combined degeneration** or tabes dorsalis.", "3": "The nigrostriatal pathway governs movement; its loss causes Parkinson disease and its blockade causes extrapyramidal side effects.\n\n**Would be correct if** the question asked which pathway explains **antipsychotic-induced parkinsonism**.", "4": "The thyroid axis is unrelated to drug reinforcement.\n\n**Would be correct if** the question concerned **lithium''s effect on thyroid function**."}'),
  ('BEH-0078', 'Behavioural Sciences', 'Behavioural sciences', 'Psychiatric emergencies', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient started on haloperidol becomes rigid and confused with a temperature of 40 °C, profuse sweating, labile blood pressure and a creatine kinase of 4,000 U/L. What is the diagnosis and the immediate action?', '["Serotonin syndrome; continue the antipsychotic and add an SSRI", "Malignant hyperthermia; give suxamethonium", "Neuroleptic malignant syndrome; stop the antipsychotic and give supportive care with cooling and fluids", "Catatonia; increase the antipsychotic dose", "Heat stroke; no drug review needed"]', 2, 2, 'This is **neuroleptic malignant syndrome (NMS)**: an idiosyncratic reaction to **dopamine antagonists** (or to abrupt withdrawal of dopamine agonists), with **hyperthermia**, **lead-pipe rigidity**, **autonomic instability**, altered consciousness and **markedly raised creatine kinase** (with risk of rhabdomyolysis and acute kidney injury).

## Immediate management
1. **Stop the antipsychotic** (or restart the withdrawn dopaminergic drug)
2. **Supportive care**: cooling, **aggressive intravenous fluids**, monitoring, often intensive care
3. Treat complications: **rhabdomyolysis**, AKI, arrhythmia, aspiration, **venous thromboembolism**
4. Drugs in severe cases: **dantrolene**, **bromocriptine**; benzodiazepines for agitation; ECT in refractory cases

## NMS versus serotonin syndrome
| Feature | **NMS** | **Serotonin syndrome** |
|---|---|---|
| Trigger | **Dopamine blockers** | **Serotonergic** drugs (SSRIs, tramadol, linezolid, triptans, MAOIs) |
| Onset | Days to weeks | **Hours** |
| Muscles | **Lead-pipe rigidity**, bradyreflexia | **Clonus, hyperreflexia**, tremor |
| Pupils | Normal | **Dilated** |
| Gut | Normal or reduced sounds | **Diarrhoea, hyperactive bowel sounds** |
| Treatment | Stop drug, dantrolene, bromocriptine | Stop drug, **cyproheptadine** |

Rechallenge, if necessary, uses a **different, lower-potency** agent after full recovery.

> NMS: stop the antipsychotic, cool, fluids, supportive care; consider dantrolene or bromocriptine.', '{"0": "Serotonin syndrome follows serotonergic drugs with clonus and hyperreflexia, and adding an SSRI would be dangerous.\n\n**Would be correct if** the patient were on **SSRIs with tramadol** and had clonus, diarrhoea and dilated pupils.", "1": "Malignant hyperthermia follows volatile anaesthetics or suxamethonium, which would worsen matters here.\n\n**Would be correct if** rigidity and hyperthermia began **during general anaesthesia**.", "3": "Increasing the antipsychotic would aggravate NMS; malignant catatonia can resemble it and is treated with benzodiazepines or ECT.\n\n**Would be correct if** the picture were **catatonia without antipsychotic exposure**, where lorazepam is the first step.", "4": "Heat stroke lacks rigidity and the drug exposure history, and ignoring the drug would be dangerous.\n\n**Would be correct if** the patient had **exertional hyperthermia** with no antipsychotic exposure."}'),
  ('BEH-0079', 'Behavioural Sciences', 'Behavioural sciences', 'Learning and professional development', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A resident wants to improve her clinical reasoning. Which pattern of study is most effective according to evidence on learning?', '["Spaced retrieval practice with self-testing and feedback, interleaving different problem types", "Repeated re-reading of notes in long blocks", "Highlighting textbooks extensively", "Studying one topic exhaustively before moving on, with no self-testing", "Passive attendance at lectures only"]', 0, 0, 'Research on learning consistently supports a few techniques:

| Technique | Why it works |
|---|---|
| **Retrieval practice (self-testing)** | Recalling strengthens memory far more than re-reading (the **testing effect**) |
| **Spaced repetition** | Distributed practice beats massing ("cramming") for retention |
| **Interleaving** | Mixing problem types improves discrimination and transfer, though it feels harder |
| **Elaboration and self-explanation** | Linking new material to existing knowledge |
| **Feedback** | Corrects errors before they consolidate |
| **Dual coding** | Combining words with diagrams |

**Re-reading and highlighting** feel productive (they create **fluency illusions**) but produce poor long-term retention. Massed practice gives better performance in the short term and worse retention later.

## Applying it clinically
Question banks with explanations, **case-based reasoning** across specialties, simulation with debriefing, reflective practice, and **deliberate practice** of procedures with specific goals and immediate feedback. **Illness scripts** and pattern recognition build with varied case exposure, which interleaving reproduces deliberately.

> Space it out, test yourself, mix problem types, and get feedback.', '{"1": "Re-reading in long blocks creates a false sense of mastery with poor retention.\n\n**Would be correct if** the question asked which method **feels** effective but is not.", "2": "Highlighting is passive and does little for retention.\n\n**Would be correct if** highlighting were used to select material for **active self-testing** afterwards.", "3": "Blocked study without testing performs worse than interleaved retrieval practice for transfer.\n\n**Would be correct if** the goal were **short-term performance** on a single task type immediately afterwards.", "4": "Passive attendance without retrieval or application yields little durable learning.\n\n**Would be correct if** lectures were combined with **active questioning and later self-testing**."}'),
  ('BEH-0080', 'Behavioural Sciences', 'Behavioural sciences', 'Patient safety', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A hospital analyses a wrong-drug administration using a root cause analysis. Which conclusion reflects a system approach to error?', '["Look-alike ampoules were stored together and the ward was understaffed, so storage, labelling and staffing were changed", "The nurse was careless and was given a written warning", "Such events are unavoidable and no action is needed", "The doctor''s handwriting was poor, so the doctor was blamed alone", "Staff should simply be more careful in future"]', 0, 0, 'A **system approach** (Reason''s model) holds that errors arise from **latent conditions** in the system, and that human error is a **consequence**, not simply a cause. **Root cause analysis** looks beyond the individual to find and fix those conditions.

## Reason''s Swiss cheese model
```flow
Latent conditions (staffing, design, training) -> active failures (slips, lapses, mistakes) -> defences breached (checks, alarms, double-checking) -> patient harm
```

## System fixes versus person fixes
| Weak (person-focused) | Strong (system-focused) |
|---|---|
| "Be more careful", warnings, retraining alone | **Forcing functions**, removing look-alike stock, standard concentrations, **barcode verification**, electronic prescribing, better labelling, adequate staffing, checklists |

## Terminology
| Term | Meaning |
|---|---|
| **Active failure** | The error at the sharp end |
| **Latent condition** | The underlying system weakness |
| **Slip / lapse** | Right plan, wrong execution or memory failure |
| **Mistake** | Wrong plan |
| **Violation** | Deliberate deviation from procedure |
| **Never event** | Wholly preventable serious incident |
| **Just culture** | Accountability without blaming honest error |

Blame suppresses reporting, so the information needed to prevent recurrence is lost.

> System approach: fix the conditions that made the error likely.', '{"1": "Blaming and disciplining an individual leaves the hazard in place and deters reporting.\n\n**Would be correct if** there were evidence of **reckless or deliberate** unsafe behaviour, which is handled differently under a just culture.", "2": "Treating harm as inevitable abandons the duty to improve.\n\n**Would be correct if** the question asked about a **fatalistic** attitude that blocks safety improvement.", "3": "Handwriting is a latent condition to be fixed by electronic prescribing, not an individual''s fault alone.\n\n**Would be correct if** the conclusion were to **introduce electronic prescribing** to remove ambiguity.", "4": "Exhortation is the weakest form of intervention and does not change the system.\n\n**Would be correct if** the question asked which recommendation is **least effective**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Behavioural Sciences', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BEH-0061' AND 'BEH-0080';

INSERT INTO question_counters (prefix, n) VALUES ('BEH', 80) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 80);
