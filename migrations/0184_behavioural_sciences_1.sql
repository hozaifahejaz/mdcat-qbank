-- PGET Paper I and FCPS Part 1: Behavioural Sciences, Behavioural sciences, 20 questions (BEH-0001 to BEH-0020).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BEH-0001', 'Behavioural Sciences', 'Behavioural sciences', 'Stress and coping', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 45-year-old man under prolonged work stress develops hypertension and poor glycaemic control. Which model best explains how his sustained stress response damages his health over time?', '["Classical conditioning of autonomic reflexes", "Allostatic load from repeated activation of the hypothalamic-pituitary-adrenal axis", "Operant reinforcement of illness behaviour", "Social learning from colleagues", "Secondary gain from being unwell"]', 1, 1, '**Allostasis** is the process of maintaining stability through change. When stressors are **repeated or chronic**, the **HPA axis** and sympathetic system stay activated, and the cumulative cost is called **allostatic load**. Persistently high **cortisol and catecholamines** raise blood pressure, promote **insulin resistance and central obesity**, impair immunity and damage the **hippocampus**.

## Stress response
```flow
Stressor -> appraisal -> hypothalamus (CRH) -> pituitary (ACTH) -> adrenal cortex (cortisol); plus sympathetic -> adrenal medulla (adrenaline)
```

## Selye''s general adaptation syndrome
| Stage | Features |
|---|---|
| **Alarm** | Sympathetic activation, "fight or flight" |
| **Resistance** | Cortisol-driven adaptation |
| **Exhaustion** | Depletion, disease, allostatic load |

## Appraisal (Lazarus and Folkman)
**Primary appraisal** judges the threat; **secondary appraisal** judges one''s resources. **Problem-focused** coping suits controllable stressors; **emotion-focused** coping suits uncontrollable ones.

> Chronic stress harms health through allostatic load on the HPA axis.', '{"0": "Classical conditioning explains learned associations such as anticipatory nausea, not cumulative physiological wear.\n\n**Would be correct if** he felt **nauseated on seeing the clinic** where he once had chemotherapy.", "2": "Operant reinforcement explains how behaviour is shaped by consequences, such as attention for pain complaints.\n\n**Would be correct if** his **pain complaints increased** because they brought attention and rest.", "3": "Social learning explains behaviour acquired by observing others.\n\n**Would be correct if** he **started smoking** after watching admired colleagues smoke.", "4": "Secondary gain refers to external advantages of illness.\n\n**Would be correct if** his symptoms persisted mainly because they let him **avoid an unwanted posting**."}'),
  ('BEH-0002', 'Behavioural Sciences', 'Behavioural sciences', 'Learning theory', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A child receiving chemotherapy begins to vomit as soon as she enters the hospital corridor, before any drug is given. Which learning process explains this?', '["Classical conditioning", "Operant conditioning", "Negative reinforcement", "Punishment", "Extinction"]', 0, 0, 'This is **classical (Pavlovian) conditioning**. The **unconditioned stimulus** (chemotherapy) causes the **unconditioned response** (vomiting). The hospital corridor, repeatedly paired with it, becomes a **conditioned stimulus** that alone triggers **anticipatory nausea and vomiting**, the **conditioned response**.

## Key terms
| Term | Meaning | Example here |
|---|---|---|
| Unconditioned stimulus | Naturally triggers a response | Chemotherapy |
| **Conditioned stimulus** | Learned trigger | **Hospital corridor** |
| **Generalisation** | Similar stimuli trigger it | Any hospital smell |
| **Extinction** | Response fades when the stimulus is unpaired | Visits with no treatment |
| Systematic desensitisation | Graded exposure with relaxation | Treatment of phobias |

## Operant conditioning (Skinner)
| Process | Effect on behaviour |
|---|---|
| **Positive reinforcement** | Increases (reward added) |
| **Negative reinforcement** | Increases (unpleasant state removed) |
| **Punishment** | Decreases |
| Extinction | Decreases (reinforcement withdrawn) |

**Intermittent (variable ratio)** reinforcement is the most resistant to extinction, which is relevant to gambling and to habits.

> Anticipatory vomiting is a conditioned response.', '{"1": "Operant conditioning shapes voluntary behaviour by its consequences, not reflex responses to a paired cue.\n\n**Would be correct if** she **learned to complain** because it delayed the treatment.", "2": "Negative reinforcement increases a behaviour by removing something unpleasant.\n\n**Would be correct if** she took an antiemetic because it **relieved** nausea, making her more likely to take it again.", "3": "Punishment reduces a behaviour by an unpleasant consequence.\n\n**Would be correct if** a behaviour **decreased** after being followed by something aversive.", "4": "Extinction is the weakening of a learned response when the pairing stops.\n\n**Would be correct if** her nausea on entering the hospital **faded** after several visits without treatment."}'),
  ('BEH-0003', 'Behavioural Sciences', 'Behavioural sciences', 'Defence mechanisms', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A surgeon who is angry with a senior colleague goes home and shouts at a junior member of staff over a trivial matter. Which defence mechanism is this?', '["Projection", "Reaction formation", "Displacement", "Sublimation", "Denial"]', 2, 2, '**Displacement** redirects an impulse from its real target, which feels dangerous, onto a **safer substitute**.

## Immature and neurotic defences
| Defence | Description | Example |
|---|---|---|
| **Denial** | Refusing to accept reality | Insisting a cancer diagnosis is a mistake |
| **Projection** | Attributing one''s own feelings to others | "He hates me" when one hates him |
| **Displacement** | Shifting feeling to a safer target | Shouting at a junior instead of the boss |
| **Reaction formation** | Acting the opposite of one''s impulse | Being excessively kind to someone disliked |
| Regression | Reverting to childlike behaviour | Bedwetting during a hospital stay |
| Rationalisation | Inventing acceptable reasons | "I failed because the paper was unfair" |
| **Splitting** | All-good or all-bad views | Common in borderline personality |
| Isolation of affect | Facts without feeling | Describing one''s own grave illness flatly |

## Mature defences
**Sublimation** (channelling into socially useful activity), **suppression**, **altruism**, **humour**, **anticipation**.

> Displacement moves the feeling onto a safer target.', '{"0": "Projection attributes one''s own unacceptable feelings to someone else.\n\n**Would be correct if** he insisted that the **colleague was angry with him**.", "1": "Reaction formation produces the opposite behaviour to the impulse.\n\n**Would be correct if** he became **unusually warm and complimentary** to the colleague he resented.", "3": "Sublimation channels the impulse into something constructive, which is a mature defence.\n\n**Would be correct if** he used his anger to **work on improving the department''s systems**.", "4": "Denial refuses to acknowledge the reality or the feeling.\n\n**Would be correct if** he insisted he felt **no anger at all** despite obvious signs."}'),
  ('BEH-0004', 'Behavioural Sciences', 'Behavioural sciences', 'Human development', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 3-year-old child in hospital insists she became ill because she was naughty last week. Which stage of cognitive development best explains this reasoning?', '["Sensorimotor stage, with object permanence developing", "Concrete operational stage, with conservation achieved", "Formal operational stage, with abstract reasoning", "Stage of industry versus inferiority", "Preoperational stage, with egocentric and magical thinking"]', 0, 4, '**Piaget''s preoperational stage (about 2 to 7 years)** is marked by **egocentrism**, **magical thinking**, **animism** and **lack of conservation**. Children of this age commonly believe illness or hospitalisation is a **punishment** for something they did, which matters when explaining procedures to them.

## Piaget''s stages
| Stage | Age | Features |
|---|---|---|
| **Sensorimotor** | 0 to 2 | **Object permanence**, learning through senses |
| **Preoperational** | 2 to 7 | **Egocentrism**, symbolic play, **magical thinking**, no conservation |
| **Concrete operational** | 7 to 11 | **Conservation**, logic about concrete things |
| **Formal operational** | 11+ | **Abstract and hypothetical** reasoning |

## Erikson''s psychosocial stages (selected)
| Age | Conflict |
|---|---|
| Infancy | Trust vs mistrust |
| 1 to 3 | Autonomy vs shame |
| 3 to 6 | **Initiative vs guilt** |
| 6 to 12 | **Industry vs inferiority** |
| Adolescence | **Identity vs role confusion** |
| Young adult | Intimacy vs isolation |

> Preoperational children think magically and may see illness as punishment.', '{"0": "The sensorimotor stage covers infancy, where object permanence develops; a 3-year-old has passed it.\n\n**Would be correct if** the child were **under 2** and searched for a hidden toy.", "1": "Conservation marks the concrete operational stage from about 7 years.\n\n**Would be correct if** an **8-year-old** understood that a tall thin glass holds the same water as a short wide one.", "2": "Abstract hypothetical reasoning belongs to adolescence.\n\n**Would be correct if** a **teenager** reasoned about hypothetical outcomes of treatment choices.", "3": "Industry versus inferiority is an Erikson psychosocial stage of school age, not a Piaget cognitive stage.\n\n**Would be correct if** the question asked about a **school-aged** child''s sense of competence."}'),
  ('BEH-0005', 'Behavioural Sciences', 'Behavioural sciences', 'Sleep', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient is observed in a sleep laboratory. During one stage the electroencephalogram resembles the awake pattern, the eyes move rapidly, and skeletal muscles are atonic except for the diaphragm and eye muscles. Which statement about this stage is correct?', '["It is the stage in which sleepwalking and night terrors occur", "Growth hormone is secreted mainly during it", "It predominates in the first third of the night", "It shows high-amplitude delta waves", "Most vivid dreaming occurs in it and it is reduced by alcohol and benzodiazepines"]', 0, 4, 'The description is **REM (rapid eye movement) sleep**: a **desynchronised, awake-like EEG**, **rapid eye movements**, **loss of muscle tone** and **vivid dreaming**. REM periods lengthen through the night and dominate the **last third**. **Alcohol, benzodiazepines and many antidepressants suppress REM**, and withdrawal causes **REM rebound** with vivid dreams.

## Sleep stages
| Stage | EEG | Features |
|---|---|---|
| N1 | Theta | Drowsy, hypnic jerks |
| N2 | **Sleep spindles, K complexes** | Largest share of sleep |
| **N3 (slow wave)** | **Delta** | **Growth hormone** release; **sleepwalking, night terrors, bedwetting**; first third of night |
| **REM** | Beta-like, awake pattern | **Dreams**, atonia, penile tumescence, variable pulse and breathing |

## Regulation
**Acetylcholine** promotes REM; **serotonin and noradrenaline** reduce it. In **depression**, REM latency is shortened and slow wave sleep reduced. **Narcolepsy** involves **orexin (hypocretin)** loss, with early REM onset and **cataplexy**.

> REM: awake-like EEG, atonia, vivid dreams, suppressed by alcohol and benzodiazepines.', '{"0": "Sleepwalking and night terrors are parasomnias of slow wave (N3) sleep.\n\n**Would be correct if** the question described **delta waves** in the first third of the night.", "1": "Growth hormone is released mainly during slow wave sleep.\n\n**Would be correct if** the question described **N3 sleep**.", "2": "REM increases through the night and predominates in the last third; slow wave sleep dominates early.\n\n**Would be correct if** the question asked when **slow wave sleep** is greatest.", "3": "High-amplitude delta waves define N3, not REM.\n\n**Would be correct if** the EEG showed **slow, high-voltage** activity."}'),
  ('BEH-0006', 'Behavioural Sciences', 'Medical ethics', 'Autonomy and consent', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 60-year-old man with gangrene of the foot understands that refusing amputation is likely to kill him, can explain the reasoning in his own words, and consistently refuses surgery. His family insists the operation be done. What is the correct course of action?', '["Respect his refusal, continue to support him and document the discussion", "Proceed with surgery because the family has consented", "Declare him incompetent because his decision is unwise", "Obtain a court order to operate", "Sedate him and operate as an emergency"]', 0, 0, 'A **competent adult may refuse any treatment**, even life-saving treatment, and even when others consider the decision unwise. Capacity is judged by the **process** of decision-making, not by whether the outcome is agreeable.

## Elements of capacity
| Element | Question |
|---|---|
| **Understanding** | Can he take in the information? |
| **Retaining** | Can he hold it long enough to decide? |
| **Weighing** | Can he use and balance it? |
| **Communicating** | Can he express a choice? |

Capacity is **decision-specific** and can fluctuate.

## Family''s role
For a **competent** patient, relatives cannot consent or override. Their views matter for support and for **best-interests** decisions only when the patient **lacks** capacity (then an advance directive, a lawful surrogate or best interests applies).

## The four principles
**Autonomy**, **beneficence**, **non-maleficence**, **justice**. Here autonomy is decisive.

> A competent refusal must be respected, however unwise it seems.', '{"1": "Family consent cannot replace that of a competent adult.\n\n**Would be correct if** the patient **lacked capacity** and the family were acting as lawful surrogates or informing a best-interests decision.", "2": "An unwise decision is not evidence of incapacity; capacity concerns the reasoning process.\n\n**Would be correct if** he could **not understand, retain or weigh** the information, for example in delirium.", "3": "Courts are not needed to accept a competent refusal.\n\n**Would be correct if** there were a **genuine dispute about capacity** or about a child''s treatment that could not be resolved.", "4": "Treating a competent refusing patient is assault and is never justified by urgency.\n\n**Would be correct if** an **unconscious** patient needed emergency treatment, where consent is presumed in his best interests."}'),
  ('BEH-0007', 'Behavioural Sciences', 'Medical ethics', 'Confidentiality', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A man newly diagnosed with HIV refuses to tell his wife, who is also your patient, and continues to have unprotected sex with her. You have counselled him repeatedly over several weeks without success. What is the most appropriate action?', '["Disclose to the wife immediately without telling him", "Inform him of your intention and then disclose to the wife as a last resort to prevent serious harm", "Keep the information confidential whatever the risk", "Report him to the police", "Discharge him from your care"]', 1, 1, 'Confidentiality is a strong duty but **not absolute**. Disclosure may be justified to **prevent serious harm to an identifiable third party** when persuasion has failed. Good practice requires:

1. **Repeated counselling and support** to help him disclose, including offers to tell her together
2. **Informing him** of your intention to disclose and the reasons
3. Disclosing **only what is necessary**, to the person at risk
4. **Documenting** the reasoning, and following local law and guidance
5. Offering the partner **testing, counselling and prophylaxis**

## When confidentiality may be broken
| Ground | Example |
|---|---|
| **Patient consent** | Sharing with family at his request |
| **Serious risk to an identifiable person** | This case |
| **Statutory requirement** | Notifiable diseases, birth and death registration |
| Court order | Judicial direction |
| Risk to public safety | An unfit driver who ignores advice |

> Disclose only as a last resort, after telling the patient, and only what is necessary.', '{"0": "Disclosing without first informing the patient removes his chance to tell her and damages trust unnecessarily.\n\n**Would be correct if** telling him first would **place someone in immediate danger**, which is not the case here.", "2": "Absolute confidentiality is not required when a specific person faces serious, preventable harm.\n\n**Would be correct if** the risk were **speculative** or no identifiable person were at risk.", "3": "Transmission risk is a clinical and public health matter, not a police matter, in ordinary practice.\n\n**Would be correct if** the law specifically required reporting, and even then only through the proper channel.", "4": "Abandoning the patient neither protects the wife nor serves him.\n\n**Would be correct if** the relationship broke down for other reasons, where care must still be transferred safely."}'),
  ('BEH-0008', 'Behavioural Sciences', 'Medical ethics', 'Research ethics', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A researcher wants to test a new drug in a district hospital. Illiterate participants will give consent by thumbprint after an oral explanation, and the protocol has not yet been reviewed by any committee. Which requirement is most clearly missing?', '["Written consent in English from every participant", "Approval by an independent institutional review board before recruitment begins", "Payment to participants for their time", "Publication of the results in an international journal", "A sample size of at least 1,000 participants"]', 1, 1, 'Research on human participants requires **prior approval by an independent ethics committee or institutional review board**. Consent by **thumbprint with an impartial witness** after an explanation in the participant''s own language is acceptable for people who cannot read; what is unacceptable is starting **without ethical review**.

## Core requirements (Declaration of Helsinki, CIOMS)
| Principle | Meaning |
|---|---|
| **Independent review** | Protocol approved before recruitment |
| **Informed consent** | Voluntary, in understandable language, with the right to withdraw |
| **Favourable risk-benefit** | Scientific merit, minimised risk |
| **Fair selection** | No exploitation of vulnerable groups |
| **Privacy** | Confidentiality of data |
| **Post-trial provisions** | Access to proven benefit where applicable |

## Vulnerable groups
Children, prisoners, pregnant women, people with impaired capacity, economically or educationally disadvantaged participants need **extra safeguards**.

The **Nuremberg Code** (after unethical wartime experiments) and later the **Tuskegee** and other failures shaped these rules; **reimbursement** of expenses is acceptable, but payment must not be an **inducement**.

> No human research may start before independent ethical approval.', '{"0": "Consent need not be in English; it must be in a language the participant understands, and thumbprint with a witness is acceptable.\n\n**Would be correct if** the question asked whether consent documents must be **translated and understandable**, which they must.", "2": "Payment is permissible for expenses but is not a requirement, and excessive payment is coercive.\n\n**Would be correct if** the question asked about avoiding **undue inducement**.", "3": "Publication is desirable and registration of trials is expected, but it is not the missing prerequisite for recruitment.\n\n**Would be correct if** the question asked about the duty to **report results honestly**, including negative findings.", "4": "Sample size must be scientifically justified, not arbitrarily large.\n\n**Would be correct if** the study were **underpowered**, which is itself an ethical problem because it exposes participants to risk without useful knowledge."}'),
  ('BEH-0009', 'Behavioural Sciences', 'Medical ethics', 'End of life', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient with advanced metastatic cancer has severe pain. The dose of morphine needed for comfort may also shorten his life slightly by depressing respiration. Giving it for pain relief is ethically acceptable under which principle?', '["Double effect, because the intention is to relieve suffering and the harm is foreseen but not intended", "Euthanasia, which is justified in terminal illness", "Paternalism, because the doctor knows best", "Utilitarianism, because it saves resources", "Non-maleficence, which forbids any intervention that may shorten life"]', 0, 0, 'The **doctrine of double effect** permits an action with a **good intended effect** (relief of pain) even though a **harmful effect is foreseen** (possible respiratory depression), provided:

1. The act itself is not wrong
2. The **intention** is the good effect
3. The harmful effect is **not the means** to the good effect
4. There is **proportionate reason**

This is **not euthanasia**, where death is the intended means or end. In practice, careful titration of opioids for cancer pain rarely shortens life and may prolong it by reducing distress.

## Related distinctions
| Term | Meaning |
|---|---|
| **Palliative sedation** | Sedation to relieve refractory symptoms, intention is comfort |
| **Withholding / withdrawing** futile treatment | Permitted; the disease causes death |
| **Euthanasia** | Intentionally causing death; unlawful in most countries, including Pakistan |
| **Physician-assisted suicide** | Providing means for the patient to end life |
| **Advance directive** | Prior refusal of specified treatment |

> Double effect: good intention, proportionate reason, harm foreseen but not intended.', '{"1": "Euthanasia means intentionally causing death, which is not what is happening and is unlawful in most jurisdictions.\n\n**Would be correct if** a drug were given **with the purpose of ending life**.", "2": "Paternalism means overriding the patient''s wishes for his own good, which is not the issue.\n\n**Would be correct if** treatment were imposed **against the patient''s informed refusal**.", "3": "Resource considerations are not the justification for analgesia.\n\n**Would be correct if** the question concerned **distributive justice** in allocating scarce resources.", "4": "Non-maleficence does not forbid proportionate treatment with foreseen side effects; it is weighed against beneficence.\n\n**Would be correct if** the harm were **disproportionate** with no benefit, for example a futile burdensome intervention."}'),
  ('BEH-0010', 'Behavioural Sciences', 'Medical ethics', 'Professionalism', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A pharmaceutical representative offers a resident free registration and travel to an international conference, on condition that she prescribes the company''s new antibiotic. What is the main ethical problem?', '["Breach of patient confidentiality", "A conflict of interest in which the gift is tied to prescribing, risking harm to patients and to trust", "Violation of the principle of justice in research", "Failure to obtain informed consent", "Breach of the duty to maintain competence"]', 1, 1, 'Accepting a benefit **conditional on prescribing** creates a clear **conflict of interest**: a secondary interest (personal gain) risks distorting the primary duty to act in the **patient''s best interest**, and may cause direct harm through inappropriate or unnecessary antibiotic use, driving **resistance**.

## Managing conflicts of interest
| Step | Action |
|---|---|
| **Avoid** | Decline gifts, hospitality or payments tied to prescribing |
| **Disclose** | Declare relevant relationships in teaching, writing and guidelines |
| **Separate** | Base prescribing on evidence and formularies |
| Education funding | Through transparent, institutionally approved routes without product conditions |

## Related professional duties
Honesty in records and reporting, **not accepting or giving commissions for referrals**, respectful treatment of colleagues, maintaining **competence**, and **reporting unsafe practice**.

> A benefit conditional on prescribing is a conflict of interest and should be declined.', '{"0": "No patient information is being shared.\n\n**Would be correct if** the company were given **patient details** or prescription records identifying individuals.", "2": "Justice in research concerns fair selection of participants, which is not involved here.\n\n**Would be correct if** a trial **recruited only poor patients** for a product they could never afford.", "3": "Consent concerns the patient''s agreement to treatment, which is a separate issue.\n\n**Would be correct if** patients were given the new drug **inside a trial without being told**.", "4": "Attending education does not breach the duty of competence; the problem is the condition attached.\n\n**Would be correct if** she **never updated her knowledge** and prescribed outdated regimens."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BEH-0011', 'Behavioural Sciences', 'Communication skills', 'Breaking bad news', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'You must tell a patient that her biopsy shows breast cancer. Which approach follows recognised good practice for breaking bad news?', '["Arrange a private setting, find out what she already knows and wants to know, give a warning shot, then deliver the news in small plain steps and respond to her emotions", "Give the full diagnosis, staging and treatment plan in one detailed explanation so that nothing is missed", "Tell her husband first and let him decide what she should be told", "Avoid the word cancer and describe it only as a growth", "Delay telling her until treatment has already started"]', 0, 0, 'A structured approach such as **SPIKES** is recommended:

| Step | Action |
|---|---|
| **S — Setting** | Private, unhurried, sitting down, no interruptions, companion if wanted |
| **P — Perception** | "What have you been told so far?" |
| **I — Invitation** | How much does she want to know, and in what detail? |
| **K — Knowledge** | **Warning shot** ("I am afraid the results are more serious than we hoped"), then **small chunks** of plain language, pauses, no jargon |
| **E — Emotions** | Allow silence, acknowledge feelings, use **empathic statements** |
| **S — Strategy and summary** | Plan, written information, who to contact, next appointment |

## Common errors
Giving everything at once, using euphemisms that confuse, false reassurance, blocking emotion with facts, talking to relatives instead of the patient, and telling the news in a corridor or on the ward round.

Information is **titrated** to the patient''s wishes; most patients want honest information, and some ask for less.

> Breaking bad news: prepare, ask, warn, inform in small steps, respond to emotion, plan.', '{"1": "A single detailed explanation overwhelms recall and blocks emotional processing.\n\n**Would be correct if** the question asked about a **follow-up discussion** once the news has been absorbed, where fuller detail is appropriate.", "2": "The adult patient, not the relative, decides what she is told and who else knows.\n\n**Would be correct if** she **asked** that her husband be informed or be present.", "3": "Vague euphemisms cause misunderstanding; clear language is kinder.\n\n**Would be correct if** she had explicitly asked **not to be given details**, where information is given more gently and gradually.", "4": "Treatment cannot proceed without informed consent, which requires the diagnosis.\n\n**Would be correct if** the question asked about **urgent stabilisation** of an unconscious patient."}'),
  ('BEH-0012', 'Behavioural Sciences', 'Communication skills', 'Consultation skills', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'In the first minute of a consultation, which technique is most likely to reveal the patient''s main concern?', '["A series of closed questions in a fixed order", "Interrupting to clarify each symptom as it is mentioned", "Starting with the systems review", "An open question followed by uninterrupted listening", "Reading the referral letter aloud"]', 3, 3, 'Beginning with an **open question** ("What has been troubling you?") and then **listening without interrupting** allows the patient to set out the problem. Studies show most patients complete their opening statement in under a minute, yet doctors often interrupt within about 20 seconds, which hides the real concern.

## Useful techniques
| Technique | Purpose |
|---|---|
| **Open questions** | Gather the patient''s own account |
| **Active listening** | Eye contact, nodding, allowing silence |
| **Reflection and paraphrasing** | Shows understanding, invites correction |
| **Clarification** | Fills gaps without leading |
| **Summarising** | Checks accuracy, orders the story |
| **Signposting** | Explains what comes next |
| **Screening question** | "Is there anything else?" before closing |
| **ICE** | Ideas, **concerns**, **expectations** |

**Closed questions** are valuable **later**, to test specific hypotheses, and are necessary in emergencies.

## Models
**Calgary-Cambridge** guide, **Pendleton''s tasks**, patient-centred clinical method; all emphasise eliciting the patient''s perspective alongside the disease.

> Open the consultation with an open question and listen without interrupting.', '{"0": "A fixed list of closed questions gathers only what the doctor thought to ask.\n\n**Would be correct if** the task were to **confirm or exclude a specific diagnosis** after the history is known, or in a time-critical emergency.", "1": "Early interruption loses the narrative and the main concern.\n\n**Would be correct if** the patient were **too unwell** for a full history and needed immediate focused questions.", "2": "A systems review early on misses the presenting concern.\n\n**Would be correct if** the question asked when to do a **systematic enquiry**, which follows the presenting complaint.", "4": "The referral letter is useful background but does not reveal the patient''s own concern.\n\n**Would be correct if** the question asked how to **prepare** before the patient enters."}'),
  ('BEH-0013', 'Behavioural Sciences', 'Communication skills', 'Behaviour change', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 50-year-old smoker says, ''I know I should stop, and I have been thinking about it, but I am not ready yet.'' Which stage of change is he in, and what is the most useful response?', '["Precontemplation; give him a strong warning about lung cancer", "Preparation; set a quit date today", "Action; prescribe nicotine replacement and arrange follow-up", "Maintenance; discuss relapse prevention", "Contemplation; explore his reasons for and against stopping and build motivation"]', 0, 4, 'In the **transtheoretical (stages of change) model**, a person who recognises the problem and is thinking about change but is **not yet committed** is in **contemplation**. The useful approach is **motivational interviewing**: explore **ambivalence**, elicit his own reasons for change, support **self-efficacy** and avoid argument.

## Stages of change
| Stage | Patient''s position | Clinician''s task |
|---|---|---|
| **Precontemplation** | Not considering change | Raise awareness, offer information |
| **Contemplation** | Weighing pros and cons | **Explore ambivalence**, build motivation |
| **Preparation** | Intends to act soon | **Plan**, set a date, arrange support |
| **Action** | Making the change | Practical help, pharmacotherapy, follow-up |
| **Maintenance** | Sustaining change | **Relapse prevention** |
| Relapse | Returned to old behaviour | Normalise, re-engage |

## Motivational interviewing principles
Express **empathy**, develop **discrepancy** between values and behaviour, **roll with resistance**, support **self-efficacy**. Confrontation increases resistance.

**Smoking cessation** treatment combines behavioural support with **nicotine replacement, bupropion or varenicline**; brief advice from a clinician alone measurably increases quit rates.

> "Thinking about it but not ready" = contemplation: build motivation, do not push a quit date.', '{"0": "He is already considering change, so he is past precontemplation, and fear-based warnings often increase resistance.\n\n**Would be correct if** he said he had **no interest in stopping** and saw no problem.", "1": "Setting a date suits someone ready to act; pressing it now may end the conversation.\n\n**Would be correct if** he said he **intended to stop within the month** and wanted help planning.", "2": "Action applies to someone who has already begun changing.\n\n**Would be correct if** he had **stopped smoking last week** and needed support.", "3": "Maintenance applies after sustained change.\n\n**Would be correct if** he had been **abstinent for six months**."}'),
  ('BEH-0014', 'Behavioural Sciences', 'Communication skills', 'Difficult consultations', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient becomes angry in clinic because he has waited 3 hours and shouts that nobody cares. He is not threatening. What is the best initial response?', '["Tell him firmly that shouting is unacceptable and he must leave", "Explain in detail why the clinic is overbooked before anything else", "Acknowledge his anger and the delay, listen without defending, and apologise for the wait", "Ignore the outburst and begin the clinical history", "Call security immediately"]', 2, 2, 'With an angry but **non-threatening** patient, the first step is to **de-escalate**: stay calm, keep a safe and open posture, **acknowledge the feeling** ("I can see you are angry, and a three-hour wait is not acceptable"), **listen** without interrupting or defending, and **apologise** for the delay. Only then move to explanation and the clinical task.

## De-escalation
| Do | Avoid |
|---|---|
| Calm voice, unhurried manner | Raising your voice, arguing |
| **Name and validate** the emotion | Dismissing or minimising it |
| Listen fully, then summarise | Interrupting with justifications |
| **Apologise** for what went wrong | Blaming colleagues or the patient |
| Offer what can be done now | Promises you cannot keep |
| Keep an exit accessible, seek help early if risk rises | Cornering yourself or the patient |

If behaviour becomes **threatening**, personal safety comes first: withdraw and call for help.

Afterwards, **document** the encounter and use the complaint as feedback; many complaints arise from **poor communication** rather than clinical error.

> De-escalate first: acknowledge, listen, apologise, then explain.', '{"0": "Confronting and dismissing him escalates the situation and ignores a legitimate grievance.\n\n**Would be correct if** he became **abusive or threatening** despite de-escalation, where limits must be set and help called.", "1": "Explanations given before the emotion is acknowledged sound like excuses.\n\n**Would be correct if** he had **calmed down** and asked why the delay happened.", "3": "Ignoring strong emotion usually makes it worse and damages the consultation.\n\n**Would be correct if** the question asked about **minor irritation** that the patient himself set aside.", "4": "Security is for threats to safety, not for an angry voice.\n\n**Would be correct if** he **threatened violence** or damaged property."}'),
  ('BEH-0015', 'Behavioural Sciences', 'Communication skills', 'Cultural and language barriers', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A woman speaks only Pashto, and you do not. Her 10-year-old son offers to interpret for a consultation about abnormal vaginal bleeding. What is the most appropriate action?', '["Ask the son to interpret, as he is willing and available", "Proceed with gestures and a physical examination only", "Use a trained interpreter or a professional telephone interpreting service rather than the child", "Postpone indefinitely until she learns Urdu", "Ask another patient in the waiting room to translate"]', 2, 2, 'Using a **child as an interpreter** is poor practice: it burdens the child, risks **inaccurate translation** of clinical terms, and breaches the patient''s **privacy and dignity**, especially for sensitive or gynaecological matters. It may also cause the patient to **withhold information**. A **trained interpreter**, ideally of the patient''s own gender for intimate topics, or a **telephone interpreting service**, should be used.

## Good practice with an interpreter
| Point | Detail |
|---|---|
| Speak to the **patient**, not the interpreter | Maintain eye contact with her |
| Short, plain sentences | Avoid jargon, idiom and double questions |
| Ask for **everything** to be translated | Not summarised or filtered |
| **Check understanding** | Teach-back: ask her to explain the plan |
| Confidentiality | Remind the interpreter of their duty |
| Allow extra time | Consultations take longer |

## Culturally sensitive care
Respect for **gender preferences** in examination, modesty, family roles in decision-making (while the patient''s own consent governs), religious practices such as **fasting** and medication timing, and **health beliefs** about illness causation. Avoid assumptions: ask.

> Never use a child as an interpreter; use a trained interpreter.', '{"0": "Willingness does not make a child an appropriate interpreter for a sensitive consultation.\n\n**Would be correct if** no interpreter were available and the matter were an **immediate emergency**, where any means of communication is used temporarily and documented.", "1": "Gestures cannot support history-taking or valid consent, and examination without explanation is unacceptable.\n\n**Would be correct if** the patient were **unconscious** and emergency treatment were needed.", "3": "Indefinite delay denies care and is not a reasonable expectation.\n\n**Would be correct if** a **non-urgent** appointment were rescheduled by a short interval to secure an interpreter.", "4": "Another patient has no duty of confidentiality and no training.\n\n**Would be correct if** the question asked what **not** to do; a bystander is never an appropriate interpreter."}'),
  ('BEH-0016', 'Behavioural Sciences', 'Behavioural sciences', 'Doctor wellbeing', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A second-year resident feels emotionally drained, has become detached and cynical about patients, and feels she achieves nothing worthwhile. She sleeps and eats normally and enjoys her life outside work. What does this picture represent?', '["Major depressive disorder", "Generalised anxiety disorder", "Adjustment disorder", "Burnout, with emotional exhaustion, depersonalisation and reduced sense of accomplishment", "Normal fatigue requiring no action"]', 3, 3, '**Burnout** is a work-related syndrome with three dimensions (Maslach):

| Dimension | Features |
|---|---|
| **Emotional exhaustion** | Drained, unable to give more |
| **Depersonalisation / cynicism** | Detachment, treating patients as objects |
| **Reduced personal accomplishment** | Feeling ineffective |

It is **context-bound**: symptoms centre on work, and the person usually functions outside it, which separates it from **major depression** (pervasive low mood, anhedonia across life, sleep and appetite change, guilt, suicidal thoughts). The two overlap, so screening for depression is still important.

## Drivers and remedies
| Level | Example |
|---|---|
| **Organisational** | Workload, long shifts, lack of control, poor support, inefficient systems; remedies include rota design, adequate staffing, supervision |
| **Individual** | Sleep, exercise, peer support, supervision, boundaries, help-seeking |

Consequences include **medical errors**, absenteeism, substance use and leaving the profession. **Presenteeism** (working while unwell) and reluctance to seek help are common among doctors.

> Burnout: exhaustion, cynicism and low accomplishment centred on work.', '{"0": "Major depression involves pervasive low mood or anhedonia with somatic symptoms across all areas of life.\n\n**Would be correct if** she also had **persistent low mood, anhedonia at home, sleep and appetite disturbance** and guilt.", "1": "Generalised anxiety involves persistent excessive worry with autonomic symptoms across many domains.\n\n**Would be correct if** she had **uncontrollable worry, restlessness and muscle tension** for over 6 months.", "2": "Adjustment disorder follows an identifiable recent stressor with disproportionate symptoms that resolve as circumstances change.\n\n**Would be correct if** symptoms began **within weeks of a specific life event** such as bereavement or relocation.", "4": "Burnout is not benign; it predicts errors and attrition and needs individual and organisational action.\n\n**Would be correct if** she were **transiently tired after a busy week** and recovered fully with rest."}'),
  ('BEH-0017', 'Behavioural Sciences', 'Behavioural sciences', 'Pain and illness behaviour', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'Two patients have identical knee osteoarthritis on imaging, but one is housebound with severe pain while the other walks daily with mild discomfort. Which model best explains this difference?', '["The biomedical model, in which symptoms map directly onto tissue damage", "The germ theory of disease", "The humoral theory of temperament", "The biopsychosocial model, in which biological, psychological and social factors together shape the experience of illness", "A purely genetic model of pain thresholds"]', 3, 3, 'The **biopsychosocial model (Engel)** holds that illness arises from the interaction of:

| Domain | Examples |
|---|---|
| **Biological** | Joint damage, inflammation, nociception, central sensitisation |
| **Psychological** | **Catastrophising**, fear of movement (kinesiophobia), mood, beliefs about pain, **self-efficacy**, coping style |
| **Social** | Work demands, family responses, income, access to care, cultural meaning of pain |

This explains the weak correlation between **radiographic severity** and **disability**, and why treatment combines analgesia with **exercise, education and cognitive behavioural approaches**.

## Related concepts
- **Gate control theory**: descending pathways and psychological state modulate transmission in the dorsal horn
- **Disease** (pathology) versus **illness** (the lived experience) versus **sickness** (the social role)
- **Illness behaviour**: how symptoms are perceived, interpreted and acted upon; shaped by learning and culture
- **Placebo and nocebo** effects: expectation changes symptoms measurably

> Identical pathology, different illness: biopsychosocial factors explain the gap.', '{"0": "The biomedical model cannot explain identical imaging with very different disability.\n\n**Would be correct if** the question asked which model focuses **only on tissue pathology** and guided twentieth-century medicine.", "1": "Germ theory explains infectious causation.\n\n**Would be correct if** the question asked which framework established that specific organisms cause specific diseases.", "2": "The humoral theory is a historical model of temperament and disease.\n\n**Would be correct if** the question asked about **pre-scientific** explanations of illness.", "4": "Genetic variation influences pain sensitivity but cannot alone explain this contrast.\n\n**Would be correct if** the question asked about inherited conditions such as **congenital insensitivity to pain**."}'),
  ('BEH-0018', 'Behavioural Sciences', 'Behavioural sciences', 'Adherence', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A patient with hypertension takes his medicine only occasionally. Which approach is most likely to improve adherence?', '["Warn him that he will have a stroke if he does not comply", "Add a second drug to compensate for missed doses", "Explore his beliefs and barriers, simplify the regimen and agree a plan with him", "Give him a detailed printed leaflet and no discussion", "Tell his family to supervise every dose without telling him"]', 2, 2, 'Adherence improves when the regimen and the plan **make sense to the patient**. Effective steps:

| Step | Detail |
|---|---|
| **Elicit beliefs** | What does he think the illness and treatment do? Fears of dependence or side effects? |
| **Identify barriers** | Cost, access, forgetting, shift work, side effects, complex schedules |
| **Simplify** | **Once-daily** dosing, fixed-dose combinations, fewer tablets |
| **Shared plan** | Agree goals; **concordance** rather than instruction |
| Reminders | Pill boxes, phone alarms, linking to daily routine |
| Follow-up | Review, home monitoring, involve family **with consent** |

Asymptomatic conditions such as hypertension have notoriously low adherence because the treatment produces no felt benefit, and side effects are the only thing noticed.

## Terminology
**Compliance** implies obedience; **adherence** implies agreement; **concordance** describes a negotiated partnership. Fear-based warnings rarely sustain behaviour change and can damage trust.

> Adherence rises with understanding, simplification and a shared plan.', '{"0": "Fear alone rarely produces lasting change and may increase avoidance.\n\n**Would be correct if** the question asked about a **brief risk discussion** as one element within a supportive consultation.", "1": "Adding drugs to a regimen that is not being taken increases complexity and risk.\n\n**Would be correct if** blood pressure were uncontrolled **despite confirmed good adherence** to an optimised first drug.", "3": "Written information alone, without discussion, has little effect on behaviour.\n\n**Would be correct if** the leaflet **supplemented** a conversation and was matched to his literacy and language.", "4": "Involving family without the patient''s knowledge or consent breaches autonomy and confidentiality.\n\n**Would be correct if** he **agreed** to family support as part of the plan."}'),
  ('BEH-0019', 'Behavioural Sciences', 'Behavioural sciences', 'Psychiatric assessment', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A 28-year-old man is brought to the emergency department after a suicide attempt. Which factor in his assessment most strongly indicates a high risk of a further attempt?', '["He is married with young children", "He has no previous psychiatric contact", "He cried during the interview", "A planned attempt with a violent method, continuing intent and regret that he survived", "He is employed full time"]', 3, 3, 'Risk assessment weighs the **circumstances of the attempt** and the **current mental state**. High-risk features include:

| Feature | Detail |
|---|---|
| **Planning and preparation** | Writing a note, giving away possessions, making arrangements |
| **Violent or highly lethal method** | Hanging, firearms, jumping, high-lethality poisoning |
| **Continuing intent** | Still wishes to die; **regrets surviving** |
| Precautions against discovery | Acting when alone |
| Mental illness | **Depression**, psychosis, **substance misuse**, **hopelessness** |
| **Previous attempts** | Strongest single historical predictor |
| Social | Isolation, recent loss, unemployment, chronic painful illness |
| Demographic | Male sex (higher completion), older age, access to means |

**Protective factors** include social and family support, dependent children, religious belief, engagement with treatment and hope for the future.

## Essentials of management
Ensure **safety** and treat physical sequelae, **remove access to means**, assess and treat the underlying disorder, involve family with consent, and arrange **prompt follow-up** (the weeks after discharge carry the highest risk). Asking directly about suicidal thoughts does **not** increase risk.

> Planning, a lethal method and continuing intent with regret at survival mark high risk.', '{"0": "Dependent children and marriage are generally protective.\n\n**Would be correct if** the question asked for a **protective** factor.", "1": "Absence of previous psychiatric contact is not itself a strong risk marker, though it means no established support.\n\n**Would be correct if** the question asked about **barriers to follow-up**.", "2": "Crying reflects distress and often engagement, and does not by itself predict repetition.\n\n**Would be correct if** the question asked which features suggest the patient may **accept help**.", "4": "Employment is generally protective, whereas unemployment raises risk.\n\n**Would be correct if** the question asked for a **protective** social factor."}'),
  ('BEH-0020', 'Behavioural Sciences', 'Behavioural sciences', 'Health psychology', 'moderate', 'BRS Behavioral Science; Kaplan USMLE Step 1 Behavioral Sciences; Mowadat H. Rana Behavioural Sciences', 'A health promotion team wants to understand why some women attend for cervical screening and others do not, considering their sense of susceptibility, the seriousness of the disease, the benefits and barriers of attending, and prompts such as a reminder letter. Which model are they using?', '["Transtheoretical stages of change model", "Theory of planned behaviour", "Social cognitive theory", "Diffusion of innovations", "Health belief model"]', 0, 4, 'The **health belief model** predicts health behaviour from:

| Component | Question |
|---|---|
| **Perceived susceptibility** | "Could this happen to me?" |
| **Perceived severity** | "How serious would it be?" |
| **Perceived benefits** | "Would acting help?" |
| **Perceived barriers** | "What would it cost me in time, money, embarrassment or fear?" |
| **Cues to action** | Reminder letters, symptoms, a relative''s illness |
| **Self-efficacy** | "Can I do it?" (added later) |

**Perceived barriers** are usually the strongest single predictor, which is why reducing practical obstacles (female staff, convenient timing, no cost, privacy) often raises uptake more than information campaigns.

## Other behaviour models
| Model | Core idea |
|---|---|
| **Stages of change** | Readiness progresses through stages |
| **Theory of planned behaviour** | Attitude + **subjective norm** + perceived control shape **intention** |
| **Social cognitive theory** | Observational learning, **self-efficacy**, reciprocal determinism |
| Diffusion of innovations | Ideas spread through innovators, early adopters and later groups |

> Susceptibility, severity, benefits, barriers and cues to action = health belief model.', '{"0": "The stages of change model describes readiness over time rather than these specific beliefs.\n\n**Would be correct if** the team classified women as **precontemplative, contemplative or prepared** to attend.", "1": "The theory of planned behaviour centres on attitudes, social norms and perceived control forming an intention.\n\n**Would be correct if** the study focused on **what her family and friends think** she should do and her sense of control.", "2": "Social cognitive theory emphasises modelling and self-efficacy.\n\n**Would be correct if** the intervention used **peer role models** demonstrating screening attendance.", "3": "Diffusion of innovations explains how new practices spread through a population.\n\n**Would be correct if** the team studied how a **new vaccine** was taken up by successive groups over time."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Behavioural Sciences', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BEH-0001' AND 'BEH-0020';

INSERT INTO question_counters (prefix, n) VALUES ('BEH', 20) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 20);
