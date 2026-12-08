-- PGET Paper I and FCPS Part 1: Behavioural Sciences, Behavioural sciences, 20 questions (BEH-0041 to BEH-0060).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BEH-0041', 'Behavioural Sciences', 'Behavioural sciences', 'Psychiatric disorders', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 32-year-old woman has sudden episodes of palpitations, chest tightness, sweating, dizziness and a fear of dying, peaking within 10 minutes and lasting about 20 minutes. Cardiac and thyroid investigations are normal. She now avoids shopping alone. What is the first-line treatment?', '["Long-term daily benzodiazepines", "Beta blockers alone", "Cognitive behavioural therapy, with an SSRI as an alternative or addition", "Antipsychotic medication", "Reassurance alone with no specific treatment"]', 2, 2, 'This is **panic disorder** with developing **agoraphobia**. First-line treatment is **CBT** (interoceptive exposure, dropping safety behaviours, cognitive work on catastrophic misinterpretation of bodily sensations) and/or an **SSRI**. **Benzodiazepines** may be used very briefly in severe distress but cause **tolerance and dependence** and impede exposure therapy.

## Features of a panic attack
Abrupt onset, peak within **10 minutes**, with palpitations, sweating, trembling, breathlessness, chest pain, nausea, dizziness, paraesthesiae, derealisation, and fear of **dying or losing control**.

## The vicious cycle
```flow
Bodily sensation -> catastrophic interpretation ("heart attack") -> anxiety -> more sensations -> avoidance and safety behaviours -> fear maintained
```

## Differential diagnosis
| Condition | Clue |
|---|---|
| **Arrhythmia, ischaemia** | ECG changes, exertional pattern |
| **Hyperthyroidism** | Weight loss, tremor, high free T4 |
| **Phaeochromocytoma** | Headache, hypertension, raised metanephrines |
| **Hypoglycaemia** | Relief with food, low glucose |
| Alcohol or drug withdrawal | History |
| Asthma, pulmonary embolism | Hypoxia, risk factors |

Avoid repeated unnecessary investigation once the diagnosis is clear, as it reinforces the fear.

> Panic disorder: CBT and/or an SSRI, not long-term benzodiazepines.', '{"0": "Long-term benzodiazepines cause dependence and prevent the learning that exposure provides.\n\n**Would be correct if** a very short course were needed for **severe acute distress** alongside definitive treatment.", "1": "Beta blockers reduce some somatic symptoms but do not treat the disorder.\n\n**Would be correct if** the problem were **performance anxiety** with prominent tremor and palpitations.", "3": "Antipsychotics are not indicated for panic disorder.\n\n**Would be correct if** she had **psychotic symptoms**.", "4": "Reassurance alone leaves her avoiding activities and the disorder untreated, and repeated reassurance can reinforce health anxiety.\n\n**Would be correct if** she had a **single panic attack** in a clear stressful context with no avoidance or recurrence."}'),
  ('BEH-0042', 'Behavioural Sciences', 'Behavioural sciences', 'Psychiatric disorders', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 26-year-old man was in a bomb blast 4 months ago. He has intrusive images and nightmares of the event, avoids crowded markets, feels constantly on edge and startles at loud noises. Which treatment has the strongest evidence?', '["Routine single-session debriefing for everyone exposed", "Benzodiazepines", "Antipsychotics", "Trauma-focused cognitive behavioural therapy or EMDR", "No treatment, since symptoms always resolve on their own"]', 3, 3, 'This is **post-traumatic stress disorder (PTSD)**, characterised by four symptom clusters:

| Cluster | Examples |
|---|---|
| **Re-experiencing** | Intrusive memories, **nightmares**, flashbacks |
| **Avoidance** | Of reminders, places, conversations |
| **Negative alterations in mood and cognition** | Guilt, numbing, detachment, blame |
| **Hyperarousal** | **Startle**, irritability, poor sleep, hypervigilance |

Symptoms persisting beyond a month with functional impairment make the diagnosis; within a month the picture is **acute stress reaction or disorder**.

## Treatment
| Option | Role |
|---|---|
| **Trauma-focused CBT** | First line; exposure, cognitive restructuring |
| **EMDR** | First line alternative |
| **SSRI / venlafaxine** | Where psychological therapy is unavailable, declined, or in comorbid depression |
| Prazosin | Sometimes used for nightmares |
| **Benzodiazepines** | **Not recommended**: no benefit, risk of dependence, may worsen outcome |
| **Single-session debriefing for all** | **Not recommended**: no benefit and may cause harm |

Early management favours **watchful waiting with practical and social support** for mild symptoms in the first month.

> PTSD: trauma-focused CBT or EMDR; avoid routine debriefing and benzodiazepines.', '{"0": "Universal single-session debriefing does not prevent PTSD and may impair natural recovery.\n\n**Would be correct if** the question asked which intervention is **not** recommended after disasters.", "1": "Benzodiazepines do not treat PTSD and carry dependence risk.\n\n**Would be correct if** the question asked about short-term management of **alcohol withdrawal**.", "2": "Antipsychotics are adjunctive at best in refractory cases.\n\n**Would be correct if** he had **psychotic symptoms** not explained by PTSD.", "4": "Many recover spontaneously in the first month, but symptoms persisting at 4 months with impairment require treatment.\n\n**Would be correct if** he were **2 weeks** after the event with mild symptoms, where watchful waiting and support are appropriate."}'),
  ('BEH-0043', 'Behavioural Sciences', 'Behavioural sciences', 'Psychosomatic medicine', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 38-year-old woman has had 2 years of fatigue, abdominal pain, headaches and dizziness. Extensive investigations are normal. She is distressed, convinced something serious is being missed, and has attended many specialists. Which approach is most helpful?', '["Tell her the symptoms are imaginary and discharge her", "Order further specialist investigations to exclude everything", "Prescribe a strong analgesic and review in a year", "Refer her to a different specialist for each symptom", "Acknowledge that her symptoms are real, offer regular planned reviews with one clinician, limit new investigations and address distress and function"]', 0, 4, 'This is a **somatic symptom disorder** picture: **distressing physical symptoms** with disproportionate thoughts, feelings and behaviour, whether or not a medical condition is present. Repeated negative investigations do not reassure and can **reinforce** illness beliefs and cause **iatrogenic harm**.

## Effective management
| Element | Detail |
|---|---|
| **Validate** | "Your symptoms are real and they are affecting your life" |
| **One coordinating clinician** | Reduces fragmented, duplicated care |
| **Regular scheduled reviews** | Not symptom-triggered, which rewards new symptoms |
| **Limit investigations** | Investigate new objective findings, not repeat reassurance-seeking |
| **Explain positively** | Describe mechanisms (muscle tension, autonomic arousal, central sensitisation) rather than saying "nothing is wrong" |
| **Treat comorbidity** | Depression and anxiety are common |
| **Goals of function** | Graded activity, sleep, work, exercise |
| **CBT** | Good evidence; antidepressants help some symptoms |

## Related terms
| Term | Meaning |
|---|---|
| **Somatic symptom disorder** | Distress and preoccupation with symptoms |
| **Illness anxiety (hypochondriasis)** | Fear of having disease, few symptoms |
| **Functional neurological disorder** | Neurological symptoms with positive clinical signs of a functional cause |
| **Factitious disorder** | Symptoms **deliberately produced** for the sick role |
| **Malingering** | Feigned for **external gain**; not a psychiatric diagnosis |

> Validate, coordinate, review regularly, stop over-investigating, work on function.', '{"0": "Telling a patient the symptoms are imaginary is both inaccurate and harmful, and discharge drives further doctor shopping.\n\n**Would be correct if** the question asked what **damages** the therapeutic relationship.", "1": "Exhaustive investigation cannot deliver certainty and causes harm, cost and reinforcement.\n\n**Would be correct if** a **new objective abnormality** appeared that required explanation.", "2": "Strong analgesics risk dependence without addressing the problem, and a year without contact invites crisis presentations.\n\n**Would be correct if** she had a clear **nociceptive pain condition** needing analgesia with follow-up.", "3": "Fragmented specialist referral is a major source of harm in this group.\n\n**Would be correct if** each symptom had **distinct objective findings** needing specialist input, coordinated by one clinician."}'),
  ('BEH-0044', 'Behavioural Sciences', 'Behavioural sciences', 'Social determinants', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'In a city, infant mortality is three times higher in the poorest district than in the wealthiest, although both have a hospital. Which explanation best accounts for most of this difference?', '["Genetic differences between the populations", "Social determinants such as income, maternal education, nutrition, housing, water and sanitation", "Random variation in a small number of births", "Differences in the quality of hospital equipment alone", "Climate differences within the city"]', 1, 1, 'Most of the variation in health between populations is explained by **social determinants of health**: the conditions in which people are born, grow, live, work and age. Clinical care matters, but it accounts for a minority of the difference in outcomes.

## Key social determinants
| Determinant | Effect on infant mortality |
|---|---|
| **Income and poverty** | Affordability of care, transport, food |
| **Maternal education** | Antenatal attendance, feeding practices, recognition of danger signs |
| **Nutrition** | Low birth weight, anaemia, stunting |
| **Water, sanitation, hygiene** | Diarrhoeal disease |
| **Housing and crowding** | Pneumonia, tuberculosis |
| **Access to skilled birth attendance** | Intrapartum and neonatal deaths |
| Birth spacing and maternal age | Prematurity, low birth weight |
| Health system factors | Immunisation coverage, referral, cost at the point of care |

## Concepts
- The **social gradient**: health worsens stepwise with declining social position, not only at the extremes
- **Inverse care law**: good care tends to be least available where need is greatest
- **Equity** (resources according to need) differs from **equality** (the same for all)
- Action requires **intersectoral** work: education, water, housing, income support, as well as health services

> Social determinants, not genetics or chance, explain most of the gap.', '{"0": "Genetic differences do not explain threefold gaps between neighbouring districts.\n\n**Would be correct if** the question concerned a specific **inherited disorder** with a founder effect in a defined community.", "2": "A consistent threefold difference across a district is not random variation.\n\n**Would be correct if** the difference were **small, unstable** and based on very few events.", "3": "Equipment alone is a minor contributor compared with the social and access factors.\n\n**Would be correct if** the question compared **outcomes of a specific procedure** between two equipped units.", "4": "Climate does not differ meaningfully within a city.\n\n**Would be correct if** comparing **regions** with very different disease ecology, such as malaria transmission zones."}'),
  ('BEH-0045', 'Behavioural Sciences', 'Behavioural sciences', 'Health systems behaviour', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient with chest pain first consults a neighbour, then a local pharmacy, then a traditional healer, and only reaches hospital 12 hours later. Which concept best describes this sequence, and what is its practical importance?', '["The sick role, which exempts him from duties", "Secondary prevention, which detects disease early", "Lay referral system and help-seeking behaviour, which determine delay in reaching care", "The placebo effect, which relieves symptoms", "Iatrogenesis, which is harm caused by medical care"]', 2, 2, 'The **lay referral system** describes the network of family, friends, neighbours, pharmacists and traditional practitioners whom people consult **before** reaching formal services. Together with **health beliefs**, cost, distance, gender norms and previous experience, it determines **help-seeking behaviour** and **delay**.

## Why this matters clinically
Time-critical conditions depend on early presentation:

| Condition | Time-critical treatment |
|---|---|
| **Myocardial infarction** | Reperfusion within hours |
| **Stroke** | Thrombolysis within the treatment window |
| Obstructed labour | Emergency caesarean section |
| **Sepsis** | Early antibiotics |
| Snake bite, poisoning | Antivenom, antidote |

## The three delays model (used in maternal mortality)
| Delay | Example |
|---|---|
| **1. Deciding to seek care** | Not recognising danger signs, cost, permission |
| **2. Reaching care** | Transport, distance, roads |
| **3. Receiving care** | Staffing, blood, theatre, drugs |

Interventions address each delay: **community awareness** of danger signs, ambulance and transport schemes, training pharmacists and informal providers to refer, removing user fees, and strengthening emergency capacity.

> The lay referral system shapes how long patients take to reach care.', '{"0": "The sick role describes the social expectations of being ill, not the path to care.\n\n**Would be correct if** the question concerned **exemption from work** and the duty to seek recovery.", "1": "Secondary prevention is early detection of disease in those without symptoms, such as screening.\n\n**Would be correct if** the question asked about **cervical screening** or blood pressure checks.", "3": "The placebo effect concerns symptom improvement from expectation.\n\n**Would be correct if** symptoms improved after an **inactive treatment**.", "4": "Iatrogenesis is harm from medical care itself.\n\n**Would be correct if** the patient were harmed by a **drug reaction or procedure complication**."}'),
  ('BEH-0046', 'Behavioural Sciences', 'Medical ethics', 'Capacity and surrogates', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'An 80-year-old man with advanced dementia is admitted with pneumonia and cannot express a view. Two years ago, when competent, he wrote and signed a clear statement refusing mechanical ventilation. His son now asks for ventilation if needed. Which should guide the decision?', '["The son''s current request, as the nearest relative", "The opinion of the treating consultant alone", "A majority view of the family", "His written advance refusal, which remains valid and applicable", "Whatever the hospital policy states"]', 3, 3, 'A **valid and applicable advance refusal** made when the person had capacity carries the same weight as a contemporaneous refusal. The clinician must check that it is:

| Test | Question |
|---|---|
| **Valid** | Made with capacity, voluntarily, not withdrawn, and not contradicted by later actions |
| **Applicable** | Covers the treatment and the present circumstances |
| Clear | Specific about what is refused |
| Formality | Meets any local legal requirements (written, signed, witnessed, especially for life-sustaining treatment) |

Relatives cannot override it, though their information may help establish his wishes and whether the document still applies.

## Hierarchy for decisions when capacity is lost
1. A **valid, applicable advance decision**
2. A **lawfully appointed surrogate** (where such appointment exists)
3. **Best interests**, informed by his previously expressed wishes, values and beliefs, and the views of those close to him

Other treatment (antibiotics, oxygen, comfort care) is still given: a refusal of ventilation is not a refusal of all care.

> A valid, applicable advance refusal governs; relatives cannot override it.', '{"0": "A relative''s wish cannot override a valid advance refusal.\n\n**Would be correct if** there were **no advance decision**, where the family''s knowledge of his values informs a best-interests judgement.", "1": "Clinicians must respect a valid refusal; their judgement cannot replace it.\n\n**Would be correct if** the question were whether a particular treatment is **clinically indicated at all**, which doctors do decide.", "2": "Ethical decisions are not settled by family vote.\n\n**Would be correct if** the question asked how to handle **family disagreement** where no advance decision exists, where mediation and best-interests meetings are used.", "4": "Policy cannot authorise overriding a lawful refusal.\n\n**Would be correct if** the question concerned **procedural steps** for documenting and reviewing such decisions."}'),
  ('BEH-0047', 'Behavioural Sciences', 'Medical ethics', 'Organ donation', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A man offers to sell one of his kidneys to a wealthy stranger to pay family debts, and both parties consent. Why is this transaction considered unethical and unlawful in most countries, including Pakistan?', '["Living donation is always medically unacceptable", "It exploits poverty, undermines voluntariness and commodifies the human body, with harm concentrated in the poorest donors", "The donor cannot survive with one kidney", "Only relatives are biologically compatible", "Organ donation itself is prohibited"]', 1, 1, 'Paid organ vending is prohibited because consent given under **economic desperation** is not genuinely voluntary, it **exploits the poor**, exposes them to surgical and long-term risk for money, and treats the body as a commodity. Follow-up studies of paid donors show **poor health and economic outcomes**, with no lasting escape from debt. Pakistan enacted legislation against commercial transplantation after becoming a destination for transplant tourism.

## Ethical requirements for living donation
| Requirement | Detail |
|---|---|
| **Altruistic motive** | No payment beyond reimbursement of expenses |
| **Informed, voluntary consent** | Independent assessment, free from coercion |
| **Independent advocate / committee** | Evaluation apart from the recipient''s team |
| **Medical and psychological assessment** | Donor safety first |
| **Equity in allocation** | Clinical criteria, not wealth |
| Legal compliance | Documented relationship or approved programme |

## Deceased donation
Requires **determination of death** by accepted criteria (including brain death), consent according to law, and separation between the team declaring death and the transplant team.

**Living donation is ethically acceptable** when altruistic and properly assessed; the objection is to **payment and exploitation**, not to donation.

> Paid organ vending exploits poverty and is prohibited; altruistic donation is acceptable.', '{"0": "Living donation is widely accepted when altruistic and properly assessed.\n\n**Would be correct if** the question asked about a donor with **unacceptable medical risk**.", "2": "People live normally with one kidney, though there is a small long-term risk.\n\n**Would be correct if** the donor had **existing renal impairment**, where donation would be unsafe.", "3": "Unrelated donors can be compatible, and modern immunosuppression and matching extend options.\n\n**Would be correct if** the question concerned **HLA matching** and its effect on graft survival.", "4": "Donation is permitted and encouraged; commercial sale is what is banned.\n\n**Would be correct if** the question asked which specific practice the law prohibits."}'),
  ('BEH-0048', 'Behavioural Sciences', 'Medical ethics', 'Beginning of life', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A married couple asks about contraception. The wife wants an intrauterine device; the husband objects and asks you to refuse. The wife is competent and insists. What should you do?', '["Refuse until the husband agrees", "Provide it but inform the husband", "Insist on a method the husband prefers", "Provide the contraception she has chosen, after counselling, respecting her confidentiality", "Refer her away without providing care"]', 3, 3, 'Contraceptive care is the **woman''s own** medical decision. A competent adult consents for herself; a spouse''s consent is **not required** and his objection does not override her autonomy. Her confidentiality must be respected, including about the consultation itself.

## Good practice
| Element | Detail |
|---|---|
| **Counselling** | Efficacy, risks, side effects, reversibility, alternatives, STI protection |
| **Her preference** | Offer the full range; respect her choice |
| **Confidentiality** | Do not inform the husband without her consent; consider records and appointment letters |
| **Safety** | Ask sensitively about coercion or domestic violence |
| **Documentation** | Counselling given and consent recorded |

## Related ethical points
- **Conscientious objection**: a clinician who objects to providing a service must not obstruct care; the patient must be told and referred promptly to someone who will provide it
- **Sterilisation** requires particularly careful consent because it is **permanent**; it must never be a condition of other care, nor performed without the woman''s own informed consent
- **Coerced or incentivised** sterilisation, and sterilisation of people with impaired capacity without lawful safeguards, are serious ethical violations

> A competent woman consents for her own contraception; her husband''s permission is not needed.', '{"0": "Requiring spousal consent has no ethical or legal basis and obstructs care.\n\n**Would be correct if** the **patient herself** asked to involve her husband in the decision.", "1": "Informing the husband without her consent breaches confidentiality.\n\n**Would be correct if** she **asked** that he be informed or counselled with her.", "2": "Imposing a method against her wishes overrides her autonomy and reduces continuation.\n\n**Would be correct if** a method were **medically contraindicated**, where alternatives are explained.", "4": "Turning her away leaves her without care; even a clinician with a conscientious objection must refer promptly.\n\n**Would be correct if** the specific method were **unavailable at that facility**, with immediate referral arranged."}'),
  ('BEH-0049', 'Behavioural Sciences', 'Medical ethics', 'Duties to colleagues', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A resident notices that a colleague repeatedly smells of alcohol on duty and has made two prescribing errors this month. What is the appropriate action?', '["Raise the concern through the proper channel, such as the supervisor or occupational health, so patients are protected and the colleague gets help", "Say nothing out of loyalty", "Confront him publicly in front of staff and patients", "Cover his mistakes quietly and correct the charts", "Post the concern anonymously on social media"]', 0, 0, 'The duty to protect patients comes before collegial loyalty. Concerns about a colleague''s **fitness to practise** should be raised **promptly through the proper channel** (supervisor, clinical director, occupational health or the designated route), documented factually, and handled **confidentially**. Impairment is treated as a **health problem**, and doctors with substance use disorders have good outcomes when treated and monitored.

## Principles
| Principle | Detail |
|---|---|
| **Patient safety first** | Remove from duties where risk is immediate |
| **Factual reporting** | Describe observations, not speculation or rumour |
| **Confidentiality** | Discuss only with those who need to know |
| **Support, not punishment** | Treatment, monitoring, phased return |
| **No retaliation** | Whistleblowers should be protected |
| Escalate if ignored | Follow the chain upward if nothing is done |

## Why doctors fail to report
Fear of damaging a career or being wrong, hierarchy, loyalty, uncertainty about the process. Covering up perpetuates risk and may itself be a breach of professional duty.

Social media disclosure breaches confidentiality, is unverifiable and causes harm without protecting patients.

> Raise it properly and promptly: protect patients and get the colleague help.', '{"1": "Silence leaves patients at risk and denies the colleague treatment.\n\n**Would be correct if** the question asked which response **breaches** professional duty.", "2": "Public confrontation humiliates and does not provide a safe or effective remedy.\n\n**Would be correct if** immediate action were needed to **stop an unsafe act now**, which should still be done discreetly and firmly.", "3": "Covering errors conceals a pattern of risk and may constitute dishonesty.\n\n**Would be correct if** correcting a single clinical error were accompanied by **proper reporting**.", "4": "Social media posting breaches confidentiality and achieves nothing protective.\n\n**Would be correct if** the question asked what is **never** an acceptable route."}'),
  ('BEH-0050', 'Behavioural Sciences', 'Medical ethics', 'Ethical frameworks', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A committee must allocate a scarce medicine: one patient would gain 2 extra years of life, or five patients would each gain 4 extra years. It chooses the five because that produces the greatest total benefit. Which ethical theory does this reasoning reflect?', '["Deontology, which judges actions by duties and rules", "Utilitarianism, which judges actions by their consequences", "Virtue ethics, which focuses on the character of the agent", "Principlism, which balances four mid-level principles", "Ethical relativism, which denies universal standards"]', 1, 1, 'The five patients together gain 20 life-years against 2 for the single patient, so the choice maximises total benefit. Judging an action by the **total good it produces** is **utilitarianism**, a form of **consequentialism**.

## Major ethical theories
| Theory | Basis | Example reasoning |
|---|---|---|
| **Utilitarianism / consequentialism** | **Outcomes**: greatest good for the greatest number | Allocate to maximise life-years or QALYs |
| **Deontology (Kant)** | **Duties and rules**, intentions; treat people as ends, never merely as means | Never lie to a patient, whatever the consequence |
| **Virtue ethics** | **Character**: what a person of integrity, compassion and honesty would do | Cultivating the good doctor |
| **Principlism (Beauchamp and Childress)** | Balancing **autonomy, beneficence, non-maleficence, justice** | Everyday clinical reasoning |
| **Rights-based** | Claims that must be respected | Right to information, to refuse |
| **Care ethics** | Relationships and responsiveness to need | Attention to the particular patient |
| Relativism | Standards vary by culture | Denies universal norms |

Clinical practice usually uses **principlism**, drawing on the others where principles conflict; cost-effectiveness analysis in health policy is explicitly utilitarian.

> Judging by total benefit produced is utilitarian reasoning.', '{"0": "Deontology judges by duties and rules rather than by totalling benefits.\n\n**Would be correct if** the reasoning were **\"I must never deceive a patient, regardless of outcome\"**.", "2": "Virtue ethics asks what a person of good character would do rather than calculating outcomes.\n\n**Would be correct if** the reasoning were **\"what would a compassionate and honest doctor do here?\"**.", "3": "Principlism balances four principles and does not reduce the decision to a benefit total.\n\n**Would be correct if** the reasoning weighed **autonomy, beneficence, non-maleficence and justice** together.", "4": "Relativism denies universal standards and offers no method for this calculation.\n\n**Would be correct if** the claim were that **ethics is purely a matter of local custom**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BEH-0051', 'Behavioural Sciences', 'Communication skills', 'Discussing resuscitation', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A frail 85-year-old woman with metastatic cancer and poor functional status needs a discussion about cardiopulmonary resuscitation. Which approach is best?', '["Explain honestly that CPR would not work for her, place the discussion within overall goals of care, and emphasise what will be done", "Ask ''Do you want us to do everything?'' and act on the answer", "Avoid the discussion because it will upset her", "Tell her CPR is available and let her choose without clinical context", "Decide alone and record it without informing her or her family"]', 0, 0, 'Discussions about **cardiopulmonary resuscitation** should be part of a wider conversation about **goals of care**, held early and sensitively, not as an isolated yes-or-no question. Where CPR would be **futile** (it would not restart the heart or would not produce an outcome of value), that should be explained honestly: the patient is **not being asked to choose** an ineffective treatment, but should be informed of the decision and its reasons.

## How to frame it
| Element | Phrasing |
|---|---|
| **Set context** | "I would like to talk about what matters most to you as your illness progresses" |
| **Explore understanding and values** | "What are you hoping for? What worries you most?" |
| **Explain honestly** | "If her heart stopped, it would be because the body is shutting down; pressing on the chest could not reverse that" |
| **Emphasise positives** | Symptom control, comfort, hospital or home care, family presence |
| **Avoid "doing nothing"** | Everything appropriate will be done |
| **Document and communicate** | Record the decision and tell the team and family with consent |

"**Do you want us to do everything?**" is a poor question: it is vague, implies abandonment if declined, and transfers a clinical judgement to the patient.

A **DNACPR decision does not limit other treatment**: antibiotics, fluids, oxygen and admission continue as appropriate.

> Discuss CPR within goals of care, explain futility honestly, stress what will be provided.', '{"1": "That question is vague and emotionally loaded, and offers an ineffective treatment as a choice.\n\n**Would be correct if** the question asked to identify a **poorly framed** question to avoid.", "2": "Avoidance leaves families unprepared and leads to inappropriate resuscitation attempts.\n\n**Would be correct if** the patient had **explicitly declined** to discuss the future, where her wish is respected and revisited.", "3": "Offering a futile treatment without clinical context misleads the patient.\n\n**Would be correct if** CPR had a **realistic chance of benefit**, where her values should genuinely guide the decision.", "4": "A decision should be explained to the patient (or, if she lacks capacity, to those close to her) unless doing so would cause serious harm.\n\n**Would be correct if** the question asked which practice generates **complaints and loss of trust**."}'),
  ('BEH-0052', 'Behavioural Sciences', 'Communication skills', 'Explaining risk', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A drug reduces the risk of a stroke over 5 years from 4 in 100 to 2 in 100. Which way of presenting this is clearest and least misleading for a patient?', '["''It halves your risk of stroke''", "''It gives a 50% relative risk reduction''", "''The hazard ratio is 0.5''", "''Out of 100 people like you, 4 would have a stroke without it and 2 with it, so 2 are helped'' with a visual aid", "''Most people do well on it''"]', 3, 3, 'Patients understand **absolute numbers** with a **constant denominator** far better than percentages, relative risks or ratios. The clearest presentation is **natural frequencies**: "4 in 100 without treatment, 2 in 100 with treatment", often with a **pictogram** of 100 figures.

## Measures of effect
| Measure | Value here | Comment |
|---|---|---|
| Absolute risk without treatment | **4%** | Baseline risk |
| Absolute risk with treatment | **2%** | |
| **Absolute risk reduction** | **2%** | The clinically meaningful figure |
| **Relative risk reduction** | **50%** | Sounds large regardless of baseline risk |
| **Number needed to treat** | **50** | 1 / ARR = 1 / 0.02 |

**Relative risk reduction is the same** whether risk falls from 40% to 20% or from 0.04% to 0.02%, which is why it exaggerates benefit in low-risk patients.

## Good practice in risk communication
Use a **consistent denominator**, give **both benefits and harms** in the same format, state the **time frame**, avoid verbal descriptors alone ("low risk" means different things to different people), use **visual aids**, and **check understanding with teach-back**.

> Absolute numbers with a constant denominator, plus a visual aid, communicate risk best.', '{"0": "Halving sounds impressive but conceals how small the underlying risk and the absolute gain may be.\n\n**Would be correct if** the question asked which phrasing **exaggerates** apparent benefit.", "1": "Relative risk reduction is the same across very different baseline risks and is poorly understood by patients.\n\n**Would be correct if** reporting an effect **between studies** for a technical audience, alongside absolute figures.", "2": "A hazard ratio is a technical statistic that most patients cannot interpret.\n\n**Would be correct if** the audience were **researchers** reading a survival analysis.", "4": "Vague verbal reassurance conveys no quantitative information.\n\n**Would be correct if** the question asked which statement is **least informative**."}'),
  ('BEH-0053', 'Behavioural Sciences', 'Communication skills', 'Motivational communication', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A woman with type 2 diabetes has not followed dietary advice for a year. She says, ''I have tried everything and nothing works.'' Which response is most likely to help?', '["Repeat the diet sheet and stress the complications of diabetes", "Tell her she must try harder for her children''s sake", "Suggest she will need insulin if she does not comply", "Accept that she will not change and stop raising it", "Reflect her frustration, ask what she has tried and what got in the way, and look for one small change she believes she can make"]', 0, 4, 'Her statement expresses **low self-efficacy** and frustration. Useful responses use **reflective listening**, explore previous attempts and **barriers**, and build confidence by agreeing **one small, achievable change** (an approach consistent with **motivational interviewing** and **goal setting**).

## Building self-efficacy (Bandura)
| Source | Clinical use |
|---|---|
| **Mastery experience** | Set a small goal she can succeed at, then build |
| **Vicarious experience** | Peer groups, others like her who succeeded |
| **Verbal persuasion** | Genuine, specific encouragement |
| Managing physiological state | Address fatigue, mood, pain |

## Setting goals
Make them **specific, measurable, achievable, relevant and time-bound**: "walk 15 minutes after dinner four evenings this week" rather than "exercise more". Review at the next visit, treat setbacks as information rather than failure, and anticipate high-risk situations.

## What tends not to work
Repeating information already given, **fear appeals** without support, moralising, guilt about family, and threats about insulin (which also wrongly frames a useful treatment as a punishment).

> Reflect, explore barriers, agree one small achievable change.', '{"0": "Repeating information and warning of complications ignores the barriers she has just described.\n\n**Would be correct if** she **lacked basic information** and asked for dietary education.", "1": "Appeals to guilt about her family damage trust and rarely change behaviour.\n\n**Would be correct if** the question asked which approach **raises resistance**.", "2": "Framing insulin as a threat is inaccurate and creates later resistance to a necessary treatment.\n\n**Would be correct if** insulin were being discussed as a **positive option** for better control.", "3": "Giving up denies her support, and readiness to change fluctuates.\n\n**Would be correct if** she asked explicitly **not to discuss it today**, where the topic is deferred and revisited."}'),
  ('BEH-0054', 'Behavioural Sciences', 'Communication skills', 'Communication with colleagues and families', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A family meeting is held for a patient in intensive care. Which practice most improves family understanding and satisfaction?', '["Have the most senior doctor present all the information quickly and allow a single question", "Allow the family to speak for most of the meeting, use plain language, summarise, and check understanding", "Give the prognosis in percentages only", "Hold the meeting at the bedside during the ward round", "Avoid mentioning uncertainty"]', 1, 1, 'Research in intensive care shows family satisfaction and comprehension improve when clinicians **talk less and listen more**, with families speaking for a substantial proportion of the meeting, and when **plain language**, **summaries** and **checks of understanding** are used.

## Structure of a family meeting
| Step | Detail |
|---|---|
| **Prepare** | Agree the clinical message among the team first; one spokesperson |
| **Setting** | Private room, seated, phones silent, nurse present, interpreter if needed |
| **Ask first** | What do they understand? What are their main concerns? |
| **Inform plainly** | Short sentences, no jargon, small chunks, pauses |
| **Acknowledge emotion** | Silence, empathic statements, allow tears |
| **Acknowledge uncertainty honestly** | "We cannot be certain, but we are concerned that…" |
| **Explore values** | What would the patient have wanted? |
| **Summarise and plan** | Agreed next steps, review time, who to contact |
| **Document** | Who attended, what was discussed, decisions |

Avoid the bedside ward round for complex or distressing discussions: it offers no privacy and no time, and the patient may be within earshot.

> Let the family speak, use plain language, name uncertainty honestly, check understanding.', '{"0": "A rapid monologue with one question limits comprehension and leaves concerns unaddressed.\n\n**Would be correct if** the question asked which approach **reduces** family satisfaction.", "2": "Percentages alone are poorly understood and feel impersonal; they should accompany plain explanation.\n\n**Would be correct if** the question concerned giving **quantitative** information as part of a fuller discussion.", "3": "Ward round bedside discussions lack privacy and time for serious conversations.\n\n**Would be correct if** the update were a **brief routine progress report** the patient wished to hear.", "4": "Concealing uncertainty misleads families and damages trust when the course changes.\n\n**Would be correct if** the question asked what **undermines** trust in prognostic discussions."}'),
  ('BEH-0055', 'Behavioural Sciences', 'Communication skills', 'Written communication', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient is discharged after a myocardial infarction. Which element of the discharge summary is most important for safe continuing care?', '["A full transcription of every investigation result", "The names of all doctors who saw the patient", "A description of the ward routine", "The patient''s bed number and admission time", "A clear medication list with doses and changes made, including what was stopped and why, plus follow-up arrangements"]', 0, 4, '**Medication discontinuity** is the leading source of harm after discharge. The summary must state the **current medicines with doses and frequency**, the **changes made** (started, stopped, dose altered) and **the reasons**, together with **monitoring requirements** and **follow-up** arrangements.

## Essential content of a discharge summary
| Element | Why |
|---|---|
| Diagnosis and key events | Context for the next clinician |
| **Medication list and changes with reasons** | Prevents reinstatement of stopped drugs and omission of new ones |
| **Results needing follow-up** | Pending cultures, histology, imaging |
| **Monitoring** | For example renal function and potassium after starting an ACE inhibitor |
| **Follow-up plan** | Who, when, where; cardiac rehabilitation |
| **What to do if unwell** | Warning symptoms and whom to contact |
| Information given to the patient | What they were told about diagnosis and prognosis |
| Allergies and adverse reactions | Safety |

**Medicines reconciliation** at every transition of care, a copy to the patient in plain language, and timely transmission to the primary care clinician reduce readmission and error.

> The medication list with changes, reasons and follow-up is the core of a safe discharge summary.', '{"0": "A complete data dump obscures what matters; only results needing action or interpretation are essential.\n\n**Would be correct if** the question asked about the **hospital record**, which holds full results.", "1": "Staff names are useful for contact but do not drive safe continuing care.\n\n**Would be correct if** the question concerned **who to contact** with queries, which should be included briefly.", "2": "Ward routine is irrelevant to continuing care.\n\n**Would be correct if** the question concerned **patient information leaflets** about an admission.", "3": "Administrative details do not affect clinical safety.\n\n**Would be correct if** the question concerned **coding and audit** data."}'),
  ('BEH-0056', 'Behavioural Sciences', 'Behavioural sciences', 'Psychiatric disorders', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 19-year-old woman has a body mass index of 15, amenorrhoea, lanugo hair and dental erosion. She fears gaining weight and sees herself as fat. Which laboratory abnormality is the most immediate threat to life during initial refeeding?', '["Hypercalcaemia", "Hypernatraemia", "Raised serum amylase", "Hyperkalaemia", "Hypophosphataemia from refeeding syndrome"]', 0, 4, 'In **anorexia nervosa**, body stores of **phosphate**, **potassium**, **magnesium** and **thiamine** are depleted. When feeding restarts, the insulin surge drives these ions and glucose **into cells**, causing **refeeding syndrome**: **hypophosphataemia**, hypokalaemia, hypomagnesaemia, fluid retention, and consequent **cardiac failure, arrhythmia, respiratory failure, rhabdomyolysis, seizures and death**.

## Preventing refeeding syndrome
| Measure | Detail |
|---|---|
| **Start low, go slow** | Cautious calorie increase in the highest-risk patients |
| **Check and replace** | **Phosphate**, potassium, magnesium daily at first |
| **Thiamine before feeding** | Prevents Wernicke encephalopathy |
| **Monitor** | Weight, fluid balance, ECG, observations |
| Multidisciplinary care | Physician, psychiatrist, dietitian, family |

## Other complications of anorexia nervosa
Bradycardia and hypotension, **prolonged QT**, **osteoporosis**, amenorrhoea, **lanugo** hair, raised cortisol and growth hormone with low T3, constipation, and **dental erosion and parotid swelling with raised amylase** where there is vomiting (also **Russell sign** on the knuckles).

It has the **highest mortality of any psychiatric disorder**, from medical complications and suicide. Treatment is psychological (**family-based therapy** in adolescents, CBT-E in adults) with medical monitoring; medication has a limited role.

> Refeeding syndrome: watch and replace phosphate, with potassium, magnesium and thiamine.', '{"0": "Calcium is not typically high; low vitamin D and bone loss are the concerns.\n\n**Would be correct if** the question concerned **malignancy or hyperparathyroidism**.", "1": "Sodium is more often low (from water loading or SIADH) than high.\n\n**Would be correct if** the patient were **dehydrated** without access to water.", "2": "Amylase may rise with vomiting or pancreatitis, but it is not immediately life-threatening.\n\n**Would be correct if** the question asked which marker suggests **self-induced vomiting** or pancreatitis.", "3": "Potassium is usually **low**, from vomiting, laxatives, diuretics and refeeding.\n\n**Would be correct if** she had **renal failure** or was taking potassium-sparing drugs."}'),
  ('BEH-0057', 'Behavioural Sciences', 'Behavioural sciences', 'Behavioural neuroscience', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A man sustains a frontal lobe injury. He is disinhibited, makes tactless remarks, cannot plan his day and shows poor judgement, while his memory and language are intact. Which function has been lost?', '["Executive function, mediated by the prefrontal cortex", "Declarative memory, mediated by the hippocampus", "Language production, mediated by Broca area", "Fear processing, mediated by the amygdala", "Procedural learning, mediated by the cerebellum"]', 0, 0, 'The **prefrontal cortex** supports **executive function**: planning, organising, initiating and inhibiting behaviour, working memory, abstraction, set-shifting, judgement and social behaviour. Damage produces the picture described, often with preserved memory, language and intelligence on standard testing, so the deficit is missed by brief cognitive screens.

## Frontal syndromes
| Region | Features |
|---|---|
| **Orbitofrontal** | **Disinhibition**, tactlessness, impulsivity, poor social judgement |
| **Dorsolateral** | Poor planning, **perseveration**, apathy on tasks, impaired working memory |
| **Medial / anterior cingulate** | **Apathy**, abulia, akinetic mutism, incontinence |

**Phineas Gage** is the classical example of personality change after orbitofrontal injury.

## Bedside tests
Verbal fluency, **Luria three-step** sequence, go/no-go tasks, proverb interpretation, similarities, trail making, clock drawing; **primitive reflexes** (grasp, palmomental) may return.

## Causes
Head injury, **frontotemporal dementia**, tumour (meningioma, glioma), **anterior communicating artery aneurysm rupture**, multiple sclerosis, chronic alcohol use, neurosyphilis.

> Executive dysfunction with preserved memory and language points to the prefrontal cortex.', '{"1": "Declarative memory loss would impair recall of recent events, which is intact here.\n\n**Would be correct if** he could not **form new memories** after a medial temporal injury.", "2": "Broca area damage causes non-fluent aphasia with preserved comprehension.\n\n**Would be correct if** his **speech were halting and effortful**.", "3": "Amygdala damage impairs fear recognition and conditioning.\n\n**Would be correct if** he **failed to recognise fearful faces** or showed loss of fear responses.", "4": "Cerebellar damage impairs coordination and motor learning.\n\n**Would be correct if** he had **ataxia, dysmetria and intention tremor**."}'),
  ('BEH-0058', 'Behavioural Sciences', 'Behavioural sciences', 'Sexual health and behaviour', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 55-year-old man with well-controlled hypertension reports erectile dysfunction. Which initial approach is most appropriate?', '["Prescribe sildenafil immediately without assessment", "Tell him it is a normal part of ageing", "Take a full history including drugs, mood, relationship and vascular risk factors, examine and check relevant blood tests before treatment", "Refer directly for penile implant surgery", "Advise that the only cause is psychological"]', 2, 2, 'Erectile dysfunction is often a **marker of vascular disease** and may precede coronary events by years, so it deserves assessment rather than an immediate prescription or dismissal.

## Assessment
| Domain | Points |
|---|---|
| **History** | Onset (sudden suggests psychogenic), **morning erections** (preserved suggests psychogenic), libido, relationship factors, mood |
| **Drugs** | **Thiazides, beta blockers**, SSRIs, antipsychotics, finasteride, alcohol, opioids, recreational drugs |
| **Risk factors** | **Diabetes**, smoking, hypertension, dyslipidaemia, obesity, inactivity |
| Neurological and endocrine | Pelvic surgery or radiotherapy, prostatectomy, spinal disease, **hypogonadism**, hyperprolactinaemia, thyroid disease |
| Examination | Blood pressure, peripheral pulses, genital examination, secondary sexual characteristics |
| Tests | **Fasting glucose or HbA1c**, lipids, morning **testosterone**, with prolactin, LH/FSH and thyroid tests if indicated |

## Management
Treat reversible causes, **modify risk factors**, review contributing drugs, offer psychosexual counselling where indicated, and prescribe a **PDE5 inhibitor** if appropriate. These are **contraindicated with nitrates** and with nicorandil (severe hypotension), and need caution in significant cardiovascular disease.

> Assess first: drugs, mood, relationship and vascular risk; treatment follows.', '{"0": "Prescribing without assessment misses vascular disease, diabetes, hypogonadism and nitrate interactions.\n\n**Would be correct if** assessment were **already complete** and no contraindication existed.", "1": "Dismissing it as ageing ignores treatable causes and a cardiovascular warning sign.\n\n**Would be correct if** the question asked which response **fails** the patient.", "3": "Implants are a last resort after other treatments fail.\n\n**Would be correct if** he had **failed** oral and injectable therapy and wanted definitive treatment.", "4": "Organic causes are common at this age, and most cases are mixed.\n\n**Would be correct if** he were **young** with sudden onset and preserved morning erections, suggesting a predominantly psychogenic cause."}'),
  ('BEH-0059', 'Behavioural Sciences', 'Behavioural sciences', 'Ageing', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'An 82-year-old woman living alone has had two falls, takes nine medicines, has lost weight and feels slowed down. Which assessment approach is most appropriate?', '["Comprehensive geriatric assessment, covering medical, functional, psychological and social domains with a multidisciplinary plan", "Investigate the falls alone and discharge", "Attribute the problems to old age and take no action", "Prescribe a sedative to help her sleep", "Admit her to long-term institutional care immediately"]', 0, 0, 'Older people with multiple problems benefit from **comprehensive geriatric assessment (CGA)**, which improves independence and reduces institutionalisation. It is multidimensional and leads to a **coordinated plan**.

## Domains of CGA
| Domain | Content |
|---|---|
| **Medical** | Diagnoses, **polypharmacy**, nutrition, continence, pain, sensory impairment |
| **Functional** | Activities of daily living, mobility, **gait and balance**, falls risk |
| **Psychological** | **Cognition** (delirium, dementia), **mood** |
| **Social and environmental** | Carers, housing, hazards, finances, isolation, advance care planning |

## Frailty
A state of reduced reserve: **weight loss, weakness, slow gait, exhaustion, low activity**. It predicts falls, delirium, disability and death, and should change how care is planned, including **thresholds for intervention** and **ceilings of treatment**.

## Polypharmacy and prescribing
Review for **anticholinergic burden**, sedatives and drugs causing postural hypotension; use tools such as **STOPP/START**; **deprescribe** where risk exceeds benefit; changes in renal function and body composition alter drug handling.

## Falls
Multifactorial assessment and intervention: **strength and balance training**, medication review, **vision**, footwear, home hazards, vitamin D and calcium where deficient, bone protection for osteoporosis.

> Multiple interacting problems in an older person call for comprehensive geriatric assessment.', '{"1": "Treating the falls in isolation misses medication, nutrition, cognition and social factors.\n\n**Would be correct if** a healthy older person had a **single mechanical trip** with no other concerns.", "2": "These are not normal ageing; they are signs of frailty and of reversible problems.\n\n**Would be correct if** the question asked which attitude **causes harm** in older people''s care.", "3": "Sedatives increase falls, confusion and fractures in older people.\n\n**Would be correct if** the question asked which prescription **worsens** falls risk.", "4": "Institutional care is not a first response; most such patients can remain at home with support.\n\n**Would be correct if** assessment showed needs that **could not be met** at home despite maximal support, and she agreed."}'),
  ('BEH-0060', 'Behavioural Sciences', 'Behavioural sciences', 'Research and critical appraisal', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A trial of a new analgesic reports that patients receiving it had less pain than those receiving no treatment, but patients and assessors knew which group they were in. Which bias most threatens the result?', '["Selection bias from random allocation", "Recall bias from prospective measurement", "Lack of blinding, allowing performance and detection bias and an unmeasured placebo effect", "Lead-time bias", "Publication bias within this single trial"]', 2, 2, 'When patients and assessors know the allocation, three problems arise:

| Bias | Mechanism |
|---|---|
| **Performance bias** | Groups are treated differently in other ways (extra attention, co-interventions) |
| **Detection bias** | Outcome assessment is influenced by knowledge of allocation, especially for **subjective** outcomes such as pain |
| **Placebo effect unaccounted for** | Expectation itself relieves pain; a no-treatment control cannot separate it from the drug effect |

The remedy is a **double-blind, placebo-controlled** design with **concealed allocation** and **blinded outcome assessment**, plus **intention-to-treat analysis**.

## Other biases to know
| Bias | Description |
|---|---|
| **Selection bias** | Groups differ systematically at baseline; **randomisation prevents** it |
| **Recall bias** | Differential recall of past exposure; a problem in **case-control** studies |
| **Lead-time bias** | Screening appears to prolong survival by advancing diagnosis |
| **Length-time bias** | Screening preferentially detects slow-growing disease |
| **Attrition bias** | Differential loss to follow-up |
| **Publication bias** | Positive studies more likely published; assessed across studies with a **funnel plot** |
| **Confounding** | A third factor related to both exposure and outcome |

> Unblinded assessment of a subjective outcome invites performance and detection bias.', '{"0": "Randomisation prevents selection bias rather than causing it.\n\n**Would be correct if** patients had been **allocated by clinician choice** or by day of attendance.", "1": "Recall bias affects retrospective reporting of exposures, not prospective measurement.\n\n**Would be correct if** the design were a **case-control** study asking about past drug use.", "3": "Lead-time bias applies to screening and survival, not to an analgesic trial.\n\n**Would be correct if** the study claimed longer survival after **earlier detection** by screening.", "4": "Publication bias concerns which studies reach the literature and is assessed across studies.\n\n**Would be correct if** the question concerned a **meta-analysis** with asymmetry on a funnel plot."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Behavioural Sciences', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BEH-0041' AND 'BEH-0060';

INSERT INTO question_counters (prefix, n) VALUES ('BEH', 60) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 60);
