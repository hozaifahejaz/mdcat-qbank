-- PGET Paper I and FCPS Part 1: Pharmacology, General pharmacology, 20 questions (PHA-0001 to PHA-0020).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0001', 'Pharmacology', 'General pharmacology', 'First-pass metabolism and bioavailability', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A drug given orally has a bioavailability of 10%, but when given intravenously the same dose produces ten times the plasma concentration. Absorption from the gut is known to be complete. What is the most likely explanation, and what practical consequence follows?', '["Poor water solubility preventing dissolution in the gut", "Extensive first-pass metabolism in the liver and gut wall; the oral dose must be far larger than the intravenous dose, and the oral route is bypassed by sublingual or rectal administration", "Rapid renal clearance of the oral formulation only", "Binding to plasma proteins, which reduces bioavailability", "Enterohepatic recycling, which lowers bioavailability"]', 1, 1, '## The first-pass effect

```flow
Oral dose
-> absorbed across the gut wall (metabolism may begin here)
-> PORTAL VEIN
-> LIVER: metabolised before reaching the systemic circulation
-> only a fraction reaches the arterial blood
=> low bioavailability despite complete absorption
```

Bioavailability (F) is the fraction of an administered dose that reaches the systemic circulation unchanged. It depends on two things: how much is absorbed, and how much survives first pass. Complete absorption with low bioavailability therefore points to first-pass metabolism.

| Drug | Oral bioavailability, roughly |
|---|---|
| Glyceryl trinitrate | very low: given sublingually or transdermally |
| Propranolol | 25-35% |
| Morphine | 25-30% |
| Lidocaine | so low it is never given orally |
| Verapamil | 20-35% |
| Levodopa (without carbidopa) | very low, from peripheral decarboxylation |

## Routes that avoid or reduce first pass

| Route | Why it avoids the liver |
|---|---|
| Intravenous, intramuscular, subcutaneous | enters the systemic circulation directly |
| **Sublingual and buccal** | drains to the superior vena cava, not the portal vein |
| **Rectal (lower rectum)** | drains partly to the inferior vena cava |
| Transdermal | systemic absorption through skin |
| Inhaled | pulmonary absorption |

> Key point: a low bioavailability is not in itself a problem, provided it is **consistent**. The difficulty with high first-pass drugs is variability: liver disease, portal shunting, enzyme induction or inhibition and genetic differences in metabolism all change the fraction surviving, so the same oral dose can produce very different concentrations in different patients.

## The quantities, and how they relate

| Parameter | Meaning | Determines |
|---|---|---|
| Bioavailability (F) | fraction reaching the circulation | the oral-to-intravenous dose ratio |
| Volume of distribution (Vd) | apparent volume needed to contain the dose at the measured plasma concentration | the **loading dose** = Vd × target concentration / F |
| Clearance (CL) | volume of plasma cleared per unit time | the **maintenance dose rate** = CL × target concentration / F |
| Half-life | time for the concentration to halve = 0.693 × Vd / CL | the dosing interval, and the time to steady state |

Steady state is reached after about 4 to 5 half-lives, which is why a loading dose is used when an effect is needed sooner than that: digoxin, amiodarone, phenytoin.

## A high volume of distribution means what

A drug confined to plasma has a Vd of about 3 litres in an adult; total body water is about 42 litres. A Vd far above that, as with digoxin at several hundred litres, means extensive tissue binding, and it has a direct clinical consequence: **dialysis will not remove such a drug**, because almost none of it is in the plasma at any moment.', '{"0": "Poor dissolution would reduce **absorption**, but the question states that absorption is complete. A drug that does not dissolve does not cross the gut wall at all.\n\n**Would be correct if** the drug were poorly soluble with incomplete absorption, where formulation changes such as salt forms, micronisation or lipid vehicles are the remedy.", "2": "Renal clearance acts on drug that has already reached the systemic circulation, and it operates identically whichever route was used. It cannot explain a route-dependent difference in peak concentration.\n\n**Would be correct if** the question concerned a short duration of action, where rapid clearance shortens the half-life whatever the route.", "3": "Plasma protein binding affects the **free fraction** and the volume of distribution, not bioavailability. A highly bound drug still reaches the circulation; it is simply mostly bound while there.\n\n**Would be correct if** the question concerned displacement interactions or the interpretation of total versus free drug concentrations, as with phenytoin in hypoalbuminaemia.", "4": "Enterohepatic recycling has the opposite effect: drug excreted in bile is reabsorbed from the gut, which **prolongs** the duration of action and effectively increases exposure. Interrupting it, for example with activated charcoal or an antibiotic that alters gut flora, reduces exposure.\n\n**Would be correct if** the question asked why some drugs have an unexpectedly long duration of action, or why broad-spectrum antibiotics can reduce the efficacy of the combined oral contraceptive pill in some accounts."}'),
  ('PHA-0002', 'Pharmacology', 'General pharmacology', 'Drug metabolism and enzyme interactions', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient stabilised on warfarin is started on rifampicin for tuberculosis. What happens to the INR, over what time course, and why?', '["The INR falls over one to two weeks, because rifampicin induces cytochrome P450 enzymes, increasing warfarin metabolism; the warfarin dose must be increased with close monitoring", "The INR rises immediately, because rifampicin inhibits warfarin metabolism", "The INR is unaffected, since rifampicin and warfarin use different pathways", "The INR falls within minutes, because rifampicin displaces warfarin from albumin", "The INR rises over months, because rifampicin reduces vitamin K absorption"]', 0, 0, '## Induction versus inhibition

| | Enzyme induction | Enzyme inhibition |
|---|---|---|
| Mechanism | increased enzyme synthesis | direct competition or inactivation |
| **Onset** | **slow: days to 2 weeks**, as enzyme protein accumulates | **fast: within hours to days** |
| Offset | slow, as enzyme is degraded after the inducer stops | fast |
| Effect on a substrate drug | metabolism increased, levels fall, effect lost | metabolism reduced, levels rise, toxicity |

Rifampicin is the most powerful enzyme inducer in common clinical use. Warfarin is metabolised by CYP2C9 and CYP3A4, so induction increases its clearance, the plasma concentration falls, and the INR falls over one to two weeks.

```flow
Rifampicin started
-> CYP induction builds over 1-2 weeks
-> warfarin cleared faster
-> INR FALLS -> risk of THROMBOSIS
-> warfarin dose must be increased, often substantially
Rifampicin STOPPED
-> induction wanes over 1-2 weeks
-> warfarin dose must be reduced again, or BLEEDING follows
```

> Key point: the dangerous moment is often when the inducer is **stopped**, because the patient is left on a greatly increased warfarin dose while enzyme activity returns to baseline. Both the start and the stop require a monitoring plan.

## The inducers and inhibitors worth knowing

| Inducers | Inhibitors |
|---|---|
| **R**ifampicin | **S**odium valproate |
| **C**arbamazepine | **I**soniazid |
| **P**henytoin | **C**imetidine |
| **P**henobarbitone | **K**etoconazole and other azoles |
| **G**riseofulvin | **F**luoxetine and other SSRIs |
| **S**t John''s wort | **A**miodarone |
| Chronic alcohol | **C**iprofloxacin and macrolides (not azithromycin) |
| Smoking (CYP1A2) | **E**rythromycin, **S**ulphonamides, Metronidazole |
| | Acute alcohol, grapefruit juice (intestinal CYP3A4) |

## Why this matters beyond warfarin

| Substrate affected by induction | Consequence |
|---|---|
| Combined oral contraceptive | contraceptive failure: an alternative method is required with rifampicin |
| Antiretrovirals, especially protease inhibitors | loss of viral suppression |
| Immunosuppressants: ciclosporin, tacrolimus | graft rejection |
| Corticosteroids | loss of control of the treated disease |
| Phenytoin, carbamazepine | they induce their own metabolism (autoinduction) |

## The phases of metabolism

| Phase | Reactions | Product |
|---|---|---|
| I | oxidation, reduction, hydrolysis, mainly cytochrome P450 | often still active, sometimes more active or toxic |
| II | conjugation: glucuronidation, sulphation, acetylation, methylation, glutathione | usually inactive and water soluble, ready for excretion |

The phase I caveat matters clinically: some drugs are **prodrugs** activated by metabolism (codeine to morphine by CYP2D6, clopidogrel by CYP2C19, enalapril to enalaprilat), so an inhibitor of the activating enzyme causes **loss of effect**, and a poor metaboliser genotype does the same.', '{"1": "Rifampicin is an inducer, not an inhibitor, so the direction is reversed, and induction is never immediate because new enzyme protein must be synthesised.\n\n**Would be correct if** the added drug were an inhibitor such as metronidazole, fluconazole, ciprofloxacin or amiodarone, where the INR rises, although over days rather than instantly.", "2": "Warfarin is a CYP2C9 and CYP3A4 substrate and rifampicin induces both, so the interaction is direct and clinically important. It is one of the best-documented interactions in practice.\n\n**Would be correct if** the antibiotic were one with no significant enzyme effect and no effect on gut flora or platelet function.", "3": "Protein-binding displacement acts within hours, not minutes, and would transiently **raise** the free concentration and the INR rather than lower it. In practice displacement interactions are far less clinically important than was once believed, because the freed drug is also cleared faster.\n\n**Would be correct if** the question concerned a highly bound drug displaced by another, such as the classical warfarin and sulphonamide interaction, which also involves enzyme inhibition.", "4": "Reduced vitamin K availability, as happens with broad-spectrum antibiotics suppressing gut flora, **raises** the INR, so the direction is wrong, and months is the wrong time course for any of these mechanisms.\n\n**Would be correct if** the question concerned a broad-spectrum antibiotic raising the INR partly through reduced vitamin K production by gut bacteria."}'),
  ('PHA-0003', 'Pharmacology', 'General pharmacology', 'Receptor pharmacology', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Two drugs act at the same receptor. Drug A produces the maximal response achievable at that receptor. Drug B occupies the receptor and produces a response that is only 40% of the maximum, and it reduces the response to drug A when given together. What are drug A and drug B?', '["Drug A is a full agonist and drug B is a competitive antagonist", "Drug A is an inverse agonist and drug B is a full agonist", "Drug A is a full agonist and drug B is a partial agonist, which acts as a partial antagonist in the presence of a full agonist", "Both are full agonists with different potencies", "Drug A is a partial agonist and drug B is an allosteric modulator"]', 2, 2, '## The classification by efficacy

| Type | Intrinsic activity | Effect alone | Effect with a full agonist present |
|---|---|---|---|
| **Full agonist** | 1 | maximal response | - |
| **Partial agonist** | between 0 and 1 | **submaximal response, however high the dose** | **reduces** the response: acts as a partial antagonist |
| Antagonist | 0 | no response | blocks |
| Inverse agonist | negative | response **below** baseline, by reducing constitutive activity | blocks |

Drug B produces 40% of maximum, so it has efficacy but not full efficacy: it is a partial agonist. Because it competes for the same receptor while producing less effect per occupied receptor, adding it to a full agonist pulls the overall response down toward its own ceiling.

```flow
Full agonist alone -> 100% response
Partial agonist alone -> 40% response (a CEILING: more drug
                         does not raise it)
Both together -> partial agonist competes for receptors
             -> response falls toward 40%
=> the partial agonist behaves as an antagonist in this setting
```

> Key point: whether a partial agonist acts as an agonist or as an antagonist depends on the **background level of agonist activity**. Given alone to someone with low endogenous tone, it stimulates. Given to someone already maximally stimulated, it reduces. This is not a contradiction but the defining property.

## Clinical examples of the principle

| Drug | Behaviour |
|---|---|
| **Buprenorphine** | partial mu agonist: relieves pain and withdrawal, has a ceiling on respiratory depression (safer in overdose), but **precipitates withdrawal** if given to someone currently on full agonist opioids |
| Pindolol, acebutolol | beta blockers with intrinsic sympathomimetic activity: less bradycardia at rest |
| Aripiprazole | partial dopamine D2 agonist: dampens high dopamine activity, supports low |
| Tamoxifen | tissue-selective: antagonist in breast, partial agonist in endometrium and bone, hence the endometrial cancer risk and the bone benefit |
| Varenicline | partial nicotinic agonist: reduces craving and blocks the reward of smoking |

## The quantities to keep separate

| Term | Meaning | Reflected in |
|---|---|---|
| **Potency** | the amount needed for a given effect | EC50: a leftward curve means more potent |
| **Efficacy** | the maximum effect achievable | Emax: the height of the curve |
| Affinity | how tightly the drug binds | Kd |

Potency is a matter of dose and is usually of limited clinical importance, since the dose can simply be adjusted. **Efficacy matters clinically**, because no dose of a low-efficacy drug will achieve what a high-efficacy drug can: this is why a loop diuretic outperforms a thiazide in severe heart failure, whatever the dose used.

## Competitive versus non-competitive antagonism

| | Competitive (reversible) | Non-competitive or irreversible |
|---|---|---|
| Binding site | same as agonist | same site irreversibly, or a different site |
| Dose-response curve for the agonist | **shifted right, Emax unchanged** | **Emax reduced** |
| Overcome by more agonist | yes | no |
| Example | naloxone, propranolol, atropine | phenoxybenzamine, aspirin on cyclo-oxygenase, omeprazole on the proton pump |', '{"0": "A competitive antagonist has zero intrinsic activity and produces **no** response alone. Drug B produces 40% of the maximum by itself, so it has efficacy and cannot be a pure antagonist.\n\n**Would be correct if** drug B produced no effect at all when given alone while still shifting drug A''s dose-response curve to the right.", "1": "An inverse agonist reduces activity below the unstimulated baseline by suppressing constitutive receptor activity. Drug A produces the maximal positive response, which is the definition of a full agonist.\n\n**Would be correct if** drug A reduced the response below baseline, as some beta blockers and antihistamines do at receptors with constitutive activity.", "3": "Two full agonists both reach the same maximum; they differ only in the dose required, which is potency. Drug B cannot exceed 40%, so its maximum is genuinely lower, which is a difference of efficacy, not potency.\n\n**Would be correct if** both drugs reached 100% of the maximum response at different doses.", "4": "The labels are reversed for drug A, which reaches the maximum and is therefore the full agonist. An allosteric modulator also binds a site distinct from the agonist site and alters the agonist''s effect rather than producing a direct submaximal response of its own, as benzodiazepines do at the GABA-A receptor.\n\n**Would be correct if** drug B bound a separate site and enhanced or reduced drug A''s effect without producing a response alone, which is positive or negative allosteric modulation."}'),
  ('PHA-0004', 'Pharmacology', 'General pharmacology', 'Therapeutic index and monitoring', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which group of drugs requires plasma concentration monitoring in routine practice, and what property do they share that makes monitoring useful?', '["Paracetamol, aspirin and ibuprofen in routine use, because they are commonly taken", "All antibiotics, because resistance depends on concentration", "Antihypertensives, because blood pressure cannot be measured directly", "Drugs with a wide therapeutic index, since small errors matter most in those", "Digoxin, phenytoin, lithium, theophylline, gentamicin, vancomycin and ciclosporin; they have a narrow therapeutic index with a measurable concentration that relates predictably to effect and toxicity"]', 0, 4, '## When therapeutic drug monitoring is worthwhile

Monitoring is useful only when several conditions hold together:

| Condition |
|---|
| A **narrow therapeutic index**: the toxic concentration is close to the effective one |
| The concentration correlates with effect and toxicity better than the dose does |
| There is **wide interindividual variability** in the concentration achieved from a given dose |
| The effect cannot easily be measured directly |
| A validated assay and a defined target range exist |
| The result will change management |

```flow
Dose given
-> variable absorption, metabolism, clearance
-> UNPREDICTABLE plasma concentration
-> narrow gap between effect and toxicity
=> measure the concentration rather than guess from the dose
```

| Drug | Why monitored | Note |
|---|---|---|
| **Digoxin** | narrow index; toxicity worsened by hypokalaemia, renal impairment, age | nausea, visual colour disturbance, arrhythmia |
| **Phenytoin** | **zero-order (saturable) kinetics**: a small dose rise can produce a large concentration rise | nystagmus, ataxia, gum hypertrophy |
| **Lithium** | very narrow index; renally cleared; dehydration, NSAIDs, diuretics and ACE inhibitors raise it | tremor, vomiting, ataxia, seizures |
| **Theophylline** | narrow index; metabolism affected by smoking, heart failure, enzyme interactions | arrhythmia, seizures |
| **Gentamicin, vancomycin** | nephrotoxicity and ototoxicity; concentration-dependent efficacy | trough levels guide safety |
| **Ciclosporin, tacrolimus** | rejection if low, nephrotoxicity if high | numerous interactions |
| Methotrexate (high dose) | guides rescue with folinic acid | - |

> Key point: **phenytoin** is the classic example of why the dose cannot be trusted. Its metabolism saturates within the therapeutic range, so it follows zero-order kinetics: beyond saturation, a small increase in dose produces a disproportionate rise in concentration and sudden toxicity. Phenytoin, ethanol and high-dose aspirin share this behaviour.

## First-order versus zero-order elimination

| | First order | Zero order |
|---|---|---|
| Rate | proportional to concentration | constant, enzyme saturated |
| Half-life | constant | not constant: rises with concentration |
| Graph of concentration against time | exponential decay | straight line |
| Examples | most drugs | **phenytoin, ethanol, high-dose aspirin**, theophylline at high levels |

## Practical points about sampling

| Point |
|---|
| Sample at **steady state**, after 4-5 half-lives, unless toxicity is suspected |
| For most drugs sample at the **trough**, immediately before the next dose |
| Digoxin must be sampled at least 6 hours after a dose, because distribution into tissue is slow and an early sample reads falsely high |
| Record the time of the last dose and the time of sampling, or the result cannot be interpreted |
| Interpret in the light of albumin (for phenytoin), renal function, and the clinical state: **treat the patient, not the number** |', '{"0": "Paracetamol concentration is measured in **overdose**, where it guides acetylcysteine treatment against a treatment line, and salicylate in overdose likewise. Neither is monitored in routine therapeutic use, and ibuprofen is not monitored at all.\n\n**Would be correct if** the question concerned the assessment of acute overdose, where paracetamol and salicylate levels are essential.", "1": "Most antibiotics have a wide therapeutic index and are dosed by weight, indication and renal function without measurement. Only the aminoglycosides, vancomycin and occasionally others require monitoring, and that is for toxicity as much as efficacy.\n\n**Would be correct if** the drugs named were gentamicin, amikacin or vancomycin.", "2": "Blood pressure is directly and easily measurable, which is exactly why antihypertensive concentrations are never monitored: the effect itself is the measure, which is always preferable to a surrogate.\n\n**Would be correct if** nothing: this illustrates the principle that monitoring is unnecessary when the effect can be observed.", "3": "The logic is reversed. A wide therapeutic index means a large margin between the effective and the toxic concentration, so imprecision is tolerable and monitoring is unnecessary.\n\n**Would be correct if** nothing: it is narrowness of the index that creates the need."}'),
  ('PHA-0005', 'Pharmacology', 'General pharmacology', 'Adverse drug reactions and pharmacovigilance', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient develops severe exfoliative dermatitis two weeks after starting a new antiepileptic drug. The reaction is not dose related and was not predictable from the drug''s known pharmacology. How is this reaction classified, and what should the clinician do?', '["A type A reaction; reduce the dose and continue", "A drug interaction; stop the other drug instead", "A therapeutic failure, requiring a dose increase", "An expected effect requiring no action or reporting", "A type B (idiosyncratic) reaction; stop the drug and report it to the national pharmacovigilance centre as a suspected adverse drug reaction"]', 0, 4, '## Classification of adverse drug reactions

| Type | Name | Features | Example |
|---|---|---|---|
| **A** | **Augmented** | dose related, predictable from pharmacology, common, usually mild to moderate, managed by dose reduction | bleeding on warfarin, bradycardia on a beta blocker, hypoglycaemia on insulin, dry mouth on an anticholinergic |
| **B** | **Bizarre** | **not dose related, not predictable**, uncommon, often severe, requires withdrawal | anaphylaxis to penicillin, **Stevens-Johnson syndrome and toxic epidermal necrolysis** with carbamazepine or lamotrigine, aplastic anaemia with chloramphenicol, malignant hyperthermia |
| C | Chronic (continuing) | related to cumulative dose and duration | osteoporosis with steroids, analgesic nephropathy, tardive dyskinesia |
| D | Delayed | appears long after exposure | teratogenesis, carcinogenesis, clear cell vaginal carcinoma after diethylstilboestrol |
| E | End of use | on withdrawal | adrenal insufficiency after stopping steroids, rebound hypertension after stopping clonidine, withdrawal seizures |
| F | Failure | unexpected therapeutic failure | oral contraceptive failure with an enzyme inducer |

Severe exfoliative dermatitis, unrelated to dose and unpredictable, is a **type B** reaction, and with antiepileptics the specific concerns are Stevens-Johnson syndrome and toxic epidermal necrolysis.

```flow
Suspect a type B reaction
-> STOP the drug immediately
-> treat the reaction, including supportive care
-> document in the record, and label the patient''s allergy status
-> never re-expose: rechallenge can be fatal
-> REPORT to the pharmacovigilance centre
```

> Key point: type B reactions are rare, so they are often unknown at the time of licensing, because a pre-marketing trial of a few thousand patients cannot detect a reaction occurring in 1 in 10,000. **Post-marketing surveillance is therefore the only way they are found**, and spontaneous reporting by clinicians is the main instrument. This is why reporting a single suspected case matters.

## Pharmacovigilance

| Method | Strength | Weakness |
|---|---|---|
| **Spontaneous reporting** (yellow card systems) | cheap, covers all drugs and all patients indefinitely, detects rare reactions | gross under-reporting, no denominator, so incidence cannot be calculated |
| Prescription event monitoring | denominator known | resource intensive |
| Cohort and case-control studies | can quantify risk | need a hypothesis first |
| Record linkage databases | large numbers, real-world | confounding, data quality |

## What to report

| Report |
|---|
| All suspected reactions to **new** drugs (under additional monitoring) |
| All **serious** suspected reactions to any drug: fatal, life-threatening, causing admission or prolonged admission, disabling, congenital anomaly |
| Reactions in children, pregnancy and the elderly |
| Suspected interactions |
| Reports of suspected substandard or falsified medicines |

Certainty of causation is not required. The clinician reports a **suspicion**; assessing causality is the centre''s role, using criteria such as temporal relationship, response to withdrawal, response to rechallenge where this occurred inadvertently, the existence of an alternative explanation, and prior reports.

## Assessing causality at the bedside

| Question |
|---|
| Did the reaction follow the drug in a plausible time course? |
| Is the reaction known to occur with this drug or its class? |
| Did it improve on withdrawal? |
| Is there a more likely explanation: the disease itself, another drug, an infection? |
| Were there contributing factors: renal or hepatic impairment, interacting drugs, age? |', '{"0": "A type A reaction is dose related and predictable from the drug''s pharmacology, and it can often be managed by reducing the dose. A severe unpredictable skin reaction is neither, and continuing the drug at any dose risks progression to toxic epidermal necrolysis, which carries a high mortality.\n\n**Would be correct if** the reaction were, for instance, sedation or ataxia on an antiepileptic, which are dose related and resolve on dose reduction.", "1": "Nothing in the history indicates a second drug, and an interaction would still not explain an unpredictable severe skin reaction. Stopping another drug while continuing the culprit would be dangerous.\n\n**Would be correct if** the reaction were explained by a known interaction, such as toxicity from a drug whose metabolism had been inhibited by a newly added agent.", "2": "Therapeutic failure, type F, means the drug did not produce its intended effect. Here the drug has produced an unintended harmful effect, which is the opposite situation, and increasing the dose would worsen it.\n\n**Would be correct if** the patient had continued to have seizures with no adverse effect, where a dose increase or a change of drug would be considered.", "3": "Severe exfoliative dermatitis is never an acceptable expected effect, and it is precisely the kind of reaction that reporting systems exist to detect. Failing to report also deprives other patients of the warning.\n\n**Would be correct if** nothing: both halves of this option are wrong."}'),
  ('PHA-0006', 'Pharmacology', 'General pharmacology', 'Renal excretion and ion trapping', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'In salicylate overdose, urinary alkalinisation with sodium bicarbonate increases salicylate elimination. What is the mechanism, and which property of the drug makes this possible?', '["Salicylate is a weak acid, so in alkaline urine it is largely ionised and cannot be reabsorbed across the tubular membrane, so it is trapped in the urine and excreted", "Bicarbonate chelates salicylate directly in the tubular lumen", "Alkalinisation increases glomerular filtration rate, which increases clearance of all drugs", "Salicylate is a weak base, so alkaline urine makes it un-ionised and more readily excreted", "Bicarbonate inhibits the tubular secretion of salicylate, which reduces its reabsorption"]', 0, 0, '## Ion trapping

Only the **un-ionised** form of a drug is lipid soluble enough to diffuse back across the tubular epithelium. The ionised form is trapped in the urine and excreted.

| Drug type | Urine pH | State | Consequence |
|---|---|---|---|
| Weak **acid** (salicylate, phenobarbitone, methotrexate) | **alkaline** | **ionised** | trapped, excreted |
| Weak acid | acidic | un-ionised | reabsorbed, retained |
| Weak **base** (amphetamine, quinine, phencyclidine) | **acidic** | ionised | trapped, excreted |
| Weak base | alkaline | un-ionised | reabsorbed, retained |

```flow
Salicylate: a weak acid (pKa ~3)
-> alkaline urine (pH 7.5-8.5)
-> almost entirely in the ionised salicylate anion form
-> cannot cross the lipid membrane back into blood
-> trapped in the tubular fluid
-> excreted
```

So: **alkalinise the urine for acidic drugs**, which is the clinically used manoeuvre. The mirror image, acidifying urine to remove basic drugs, is not used in practice because it risks worsening acidosis, rhabdomyolysis-related renal injury and hyperkalaemia.

> Key point: the same chemistry explains absorption elsewhere. Aspirin, a weak acid, is un-ionised in the acid stomach and so is absorbed there; a weak base such as an opioid is ionised in the stomach and absorbed in the small intestine. The rule is that **un-ionised means absorbed, ionised means trapped**, and the pH of the compartment decides which form predominates.

## Salicylate overdose, in brief

| Stage | Features |
|---|---|
| Early | tinnitus, deafness, nausea, vomiting, sweating, hyperventilation |
| Acid-base | respiratory alkalosis first (direct stimulation of the respiratory centre), then **metabolic acidosis** (uncoupling of oxidative phosphorylation, organic acid accumulation) |
| Severe | hyperthermia, confusion, seizures, pulmonary oedema, coma, death |

| Management |
|---|
| Fluid resuscitation and correction of potassium: **hypokalaemia prevents effective urinary alkalinisation**, because the kidney exchanges K+ for H+ |
| Activated charcoal if presentation is early |
| Sodium bicarbonate to alkalinise the urine to pH 7.5-8.5, monitoring urine pH and serum potassium |
| Haemodialysis for severe toxicity: high levels, renal failure, pulmonary oedema, altered consciousness, refractory acidosis |
| Avoid intubation and ventilation where possible, since removing the compensatory hyperventilation worsens acidosis abruptly |

The potassium point is the practical trap: alkalinisation simply fails if the patient is hypokalaemic, so potassium must be replaced alongside.

## Renal handling of drugs: the three processes

| Process | Site | Features |
|---|---|---|
| Glomerular filtration | glomerulus | only **free** drug is filtered; protein-bound drug is not |
| Active tubular secretion | proximal tubule | carrier mediated, saturable, **competitive**: probenecid competes with penicillin, which was once used deliberately to prolong penicillin levels; also the basis of the methotrexate-NSAID interaction |
| Passive reabsorption | distal tubule | pH dependent, as above |

Net renal clearance = filtration + secretion − reabsorption.

| Why renal impairment matters | Example |
|---|---|
| Drugs cleared renally accumulate | digoxin, aminoglycosides, lithium, metformin, methotrexate |
| Doses must be adjusted by eGFR | or the interval lengthened |
| Some drugs become ineffective | nitrofurantoin needs urinary concentration; thiazides lose effect at low GFR |
| Some become dangerous | metformin and lactic acidosis, NSAIDs and further injury |', '{"1": "Bicarbonate does not chelate salicylate. Its entire effect is through raising urine pH and so shifting the ionisation equilibrium.\n\n**Would be correct if** the poison were one treated by a true chelator, such as lead with calcium disodium EDTA or dimercaprol, or iron with desferrioxamine.", "2": "Glomerular filtration rate is not meaningfully increased by alkalinisation, and even if it were, the effect would be non-specific rather than the marked and selective increase in salicylate excretion observed.\n\n**Would be correct if** nothing: the mechanism is tubular, not glomerular.", "3": "Salicylate is a weak **acid**, not a base, and the relationship is stated backwards: an un-ionised drug is reabsorbed rather than excreted, so making a drug un-ionised reduces its elimination.\n\n**Would be correct if** the drug were a weak base and the urine were acidified, where the base becomes ionised and trapped.", "4": "Inhibiting tubular secretion would **reduce** elimination, as probenecid does for penicillin. Bicarbonate acts on passive reabsorption in the distal tubule, not on secretion.\n\n**Would be correct if** the question concerned probenecid, which does inhibit the tubular secretion of penicillin and of urate transport, and is used for both purposes."}'),
  ('PHA-0007', 'Pharmacology', 'General pharmacology', 'Drug use in pregnancy', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which of the following drugs should be avoided in pregnancy because of a specific and well-documented fetal effect, correctly paired with that effect?', '["Paracetamol: neural tube defects", "ACE inhibitors: oligohydramnios, fetal renal failure, skull hypoplasia and limb contractures when used in the second and third trimesters", "Penicillin: deafness", "Insulin: fetal limb reduction defects", "Methyldopa: cleft palate"]', 1, 1, '## The ACE inhibitor and ARB fetopathy

| Trimester | Effect |
|---|---|
| First | some risk of cardiovascular and renal malformation; evidence less certain |
| **Second and third** | **the characteristic fetopathy** |

The fetal kidney depends on angiotensin II for perfusion and development. Blocking the system reduces fetal urine output, and fetal urine is the main source of amniotic fluid.

```flow
ACE inhibitor or ARB in the 2nd/3rd trimester
-> fetal renal hypoperfusion
-> reduced fetal urine output
-> OLIGOHYDRAMNIOS
-> compression effects: limb contractures, pulmonary hypoplasia,
   skull hypoplasia (from lack of fluid cushioning)
-> plus neonatal anuria, hypotension, renal failure, death
```

Methyldopa, labetalol and nifedipine are the antihypertensives of choice in pregnancy.

## The teratogens worth knowing, with their effects

| Drug | Fetal effect |
|---|---|
| **Thalidomide** | limb reduction (phocomelia), the reaction that created modern drug regulation |
| **Isotretinoin and high-dose vitamin A** | craniofacial, cardiac and CNS malformation; pregnancy prevention programme mandatory |
| **Sodium valproate** | neural tube defects, cardiac and facial anomalies, and a substantial risk of impaired cognitive development: to be avoided in girls and women of childbearing potential unless no alternative exists |
| Carbamazepine, phenytoin, phenobarbitone | neural tube and craniofacial defects, fetal hydantoin syndrome, haemorrhagic disease of the newborn |
| **Warfarin** | nasal hypoplasia, stippled epiphyses, CNS abnormality, fetal haemorrhage |
| **Tetracyclines** | staining of teeth, inhibition of bone growth |
| **Aminoglycosides** | **ototoxicity, eighth nerve damage** |
| Fluoroquinolones | cartilage effects in animal studies; generally avoided |
| **Methotrexate** | abortifacient and teratogenic: multiple anomalies |
| Lithium | **Ebstein anomaly** of the tricuspid valve |
| Androgens, danazol | virilisation of a female fetus |
| Diethylstilboestrol | clear cell vaginal adenocarcinoma in the daughter, decades later |
| NSAIDs in the third trimester | **premature closure of the ductus arteriosus**, oligohydramnios, delayed labour |
| Antithyroid drugs | carbimazole: aplasia cutis and other defects; propylthiouracil preferred in the first trimester |
| Chloramphenicol near term | grey baby syndrome |
| Sulphonamides near term | kernicterus, by displacing bilirubin |

> Key point: the critical period for **structural** malformation is organogenesis, roughly weeks 3 to 8 after conception, which is often before the woman knows she is pregnant. This is why the question is not only what to avoid in pregnancy but what to avoid in **any woman who might become pregnant**, and why contraception counselling accompanies the prescription of valproate, isotretinoin and methotrexate.

## The practical rules

| Rule |
|---|
| Prescribe only when the benefit outweighs the risk; many self-limiting conditions need no drug |
| Use drugs with the longest record of safe use in preference to newer agents |
| Use the lowest effective dose for the shortest time |
| Avoid polypharmacy |
| Remember that **untreated maternal illness is itself a risk**: uncontrolled epilepsy, asthma, diabetes, hypertension and infection harm the fetus too |
| Give folic acid 400 micrograms daily before conception, and 5 mg where there is a previous neural tube defect, diabetes, obesity, or treatment with an antiepileptic |

The penultimate rule is the one most often forgotten: stopping an essential drug out of caution can cause more harm than the drug, and status epilepticus or a severe asthma attack endangers both mother and fetus.', '{"0": "Paracetamol is the analgesic and antipyretic of choice in pregnancy and is not associated with neural tube defects. Neural tube defects are prevented by folic acid and are caused by, among other things, sodium valproate.\n\n**Would be correct if** the drug named were sodium valproate or carbamazepine.", "2": "Penicillins are among the safest antibiotics in pregnancy and are first choice for many infections. Deafness is the characteristic fetal effect of **aminoglycosides**, through eighth nerve damage.\n\n**Would be correct if** the drug named were gentamicin, streptomycin or another aminoglycoside.", "3": "Insulin does not cross the placenta in significant amounts and is the treatment of choice for diabetes in pregnancy. Good glycaemic control reduces the congenital malformation, macrosomia and stillbirth that uncontrolled diabetes causes.\n\n**Would be correct if** nothing: insulin is a pregnancy-safe treatment, and withholding it would be harmful.", "4": "Methyldopa has the longest record of safe use of any antihypertensive in pregnancy and is a first-line choice. It is not associated with cleft palate.\n\n**Would be correct if** nothing among the recommended antihypertensives; cleft lip and palate have been associated with antiepileptics and with high-dose corticosteroids in some studies."}'),
  ('PHA-0008', 'Pharmacology', 'General pharmacology', 'Prescribing in renal and hepatic impairment', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with an estimated glomerular filtration rate of 22 mL/min/1.73 m2 and type 2 diabetes is taking metformin, enalapril, gentamicin for a urinary infection, and ibuprofen for knee pain. Which two drugs pose the greatest immediate hazard and why?', '["Enalapril and metformin only; both are absolutely contraindicated at any level of renal impairment", "Gentamicin and ibuprofen; gentamicin is nephrotoxic and accumulates when renally cleared, and ibuprofen reduces renal perfusion by inhibiting prostaglandin-mediated vasodilatation", "Metformin and gentamicin; metformin is nephrotoxic", "Enalapril and ibuprofen; enalapril is nephrotoxic and must always be stopped", "None; all four drugs are safe at this level of renal function"]', 1, 1, '## The immediate hazards

| Drug | Problem at eGFR 22 |
|---|---|
| **Gentamicin** | renally cleared, so it **accumulates**; it is directly nephrotoxic to the proximal tubule and ototoxic; it requires dose and interval adjustment with level monitoring, and an alternative should be sought |
| **Ibuprofen** | NSAIDs inhibit prostaglandin synthesis. In a kidney with reduced perfusion, afferent arteriolar dilatation is prostaglandin dependent, so NSAIDs cause acute-on-chronic injury; they also cause sodium and water retention and hyperkalaemia |
| Metformin | not nephrotoxic, but renally cleared, so it accumulates and raises the risk of **lactic acidosis**; the dose is reduced below eGFR 45 and it is stopped below 30, so it should be stopped here |
| Enalapril | nephroprotective in diabetic nephropathy and should usually be **continued**, with monitoring of creatinine and potassium; a rise in creatinine of up to about 30% after starting is expected and acceptable |

```flow
NSAID + ACE inhibitor + diuretic = the "triple whammy"
-> NSAID constricts the AFFERENT arteriole
-> ACE inhibitor dilates the EFFERENT arteriole
-> glomerular filtration pressure collapses
-> ACUTE KIDNEY INJURY
```

> Key point: the NSAID is the drug to stop, not the ACE inhibitor. Enalapril reduces proteinuria and slows the progression of diabetic nephropathy, so it is doing the kidney good, while ibuprofen is doing it harm. The common clinical error is to stop the nephroprotective drug and leave the nephrotoxic one in place.

## Principles of prescribing in renal impairment

| Principle |
|---|
| Estimate renal function, and remember that eGFR is unreliable in acute illness, extremes of body size, and pregnancy |
| Identify which drugs are renally cleared, and reduce the dose or lengthen the interval |
| Avoid nephrotoxins where possible: NSAIDs, aminoglycosides, contrast, some herbal preparations |
| Monitor: creatinine, potassium, and drug levels where available |
| Remember drugs that lose efficacy: nitrofurantoin, thiazides at low GFR |
| Review the whole list at every change in renal function, and hold relevant drugs during acute illness ("sick day rules") |

| Sick day rules: hold during acute diarrhoea, vomiting or fever |
|---|
| ACE inhibitors and ARBs |
| Diuretics |
| NSAIDs |
| Metformin |
| SGLT2 inhibitors |

## Prescribing in hepatic impairment

| Problem | Consequence |
|---|---|
| Reduced metabolism | accumulation of drugs with high hepatic extraction: opioids, benzodiazepines, many others |
| Reduced albumin | higher free fraction of highly bound drugs: phenytoin, warfarin |
| Reduced clotting factor synthesis | exaggerated response to warfarin; bleeding risk with NSAIDs |
| Portosystemic shunting | reduced first-pass metabolism, so higher bioavailability |
| Ascites and oedema | altered volume of distribution; sodium-containing drugs worsen ascites |
| Hepatic encephalopathy | great sensitivity to sedatives: **avoid benzodiazepines and opioids** |
| Hepatotoxic drugs | paracetamol dose reduced; avoid where alternatives exist |

| Drugs to avoid or use with great care in liver disease |
|---|
| Sedatives and opioids: precipitate encephalopathy |
| NSAIDs: bleeding, fluid retention, renal injury (hepatorenal) |
| Warfarin: unpredictable, already impaired synthesis |
| Methotrexate, isoniazid, pyrazinamide, valproate, amoxicillin-clavulanate: hepatotoxic |
| Diuretics: careful use, since over-rapid diuresis precipitates encephalopathy and renal injury |', '{"0": "Neither is absolutely contraindicated at all levels. Metformin is contraindicated below eGFR 30 and so should be stopped here, but enalapril is nephroprotective in diabetic kidney disease and is usually continued with monitoring.\n\n**Would be correct if** the patient were in acute kidney injury or had severe hyperkalaemia, where both would be held temporarily.", "2": "Gentamicin is correctly identified, but metformin is **not** nephrotoxic. Its danger in renal impairment is accumulation leading to lactic acidosis, which is a metabolic rather than a nephrotoxic hazard.\n\n**Would be correct if** the reason given for metformin were accumulation and lactic acidosis rather than nephrotoxicity, although the greater immediate hazards remain gentamicin and the NSAID.", "3": "Enalapril is not nephrotoxic and should not always be stopped. ACE inhibitors cause a predictable haemodynamic reduction in filtration that is acceptable, and they slow progression of diabetic nephropathy; they are held in acute illness and stopped if creatinine rises excessively or potassium becomes dangerous.\n\n**Would be correct if** the patient had bilateral renal artery stenosis, where ACE inhibitors can precipitate acute kidney injury, or had severe hyperkalaemia.", "4": "An eGFR of 22 is stage 4 chronic kidney disease. Gentamicin accumulation and NSAID-induced injury are both real and immediate hazards, and metformin is contraindicated at this level.\n\n**Would be correct if** nothing: three of the four drugs require action."}'),
  ('PHA-0009', 'Pharmacology', 'General pharmacology', 'Prescribing for children and the elderly', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Why are older people more susceptible to adverse drug reactions, and which prescribing principle follows most directly from it?', '["Reduced renal and hepatic clearance, altered body composition, reduced homeostatic reserve, greater receptor sensitivity and polypharmacy; the principle is to start low, go slow, review regularly and deprescribe what is no longer needed", "Older people absorb drugs faster, so doses must be increased", "Older people metabolise drugs more rapidly, requiring higher doses", "Older people have a larger volume of distribution for all drugs, so loading doses must be doubled", "Susceptibility is unchanged with age; the apparent excess is reporting bias"]', 0, 0, '## Why age changes drug handling and response

| Change | Consequence |
|---|---|
| **Renal function falls** with age, often with a normal-looking creatinine because muscle mass is low | renally cleared drugs accumulate: digoxin, aminoglycosides, metformin, lithium, direct oral anticoagulants |
| Hepatic mass and blood flow fall | reduced first-pass metabolism and reduced clearance of some drugs |
| **Body fat rises, lean mass and water fall** | **lipid-soluble** drugs (diazepam) have a larger Vd and a longer half-life; **water-soluble** drugs (digoxin, lithium) have a smaller Vd, so a standard dose gives a higher concentration |
| Albumin falls | higher free fraction of highly bound drugs |
| **Reduced homeostatic reserve** | baroreceptor response blunted, so postural hypotension; thermoregulation impaired; thirst reduced |
| **Increased CNS sensitivity** | greater effect of benzodiazepines, opioids, antipsychotics and anticholinergics at a given concentration |
| **Polypharmacy and multimorbidity** | interactions, prescribing cascades, poor adherence |
| Sensory and cognitive impairment | errors in taking medicines |

```flow
Start low, go slow
-> monitor for effect and for adverse effects
-> review the whole list at every contact
-> stop what is no longer needed (DEPRESCRIBE)
-> consider whether the new symptom is a drug effect
   BEFORE adding another drug
```

> Key point: the **prescribing cascade** is the characteristic harm. A drug causes a side effect, the side effect is treated as a new disease with a second drug, which causes its own side effect, and so on. An NSAID raises blood pressure, an antihypertensive is added, it causes ankle swelling, a diuretic is added, it causes incontinence, an anticholinergic is added, and the patient becomes confused and falls.

## The drugs that most often cause harm in older people

| Drug group | Harm |
|---|---|
| **Benzodiazepines and Z drugs** | falls, fractures, confusion, dependence |
| **Anticholinergics** (oxybutynin, tricyclics, some antihistamines, antipsychotics) | confusion, urinary retention, constipation, dry mouth, falls; the cumulative anticholinergic burden matters |
| **NSAIDs** | gastrointestinal bleeding, renal injury, heart failure, hypertension |
| Antipsychotics in dementia | stroke and death; used only for severe distress or risk, at the lowest dose, reviewed frequently |
| Opioids | constipation, confusion, falls |
| Antihypertensives and nitrates | postural hypotension and falls |
| Sulphonylureas and insulin | hypoglycaemia, with less warning and more harm |
| Digoxin | narrow index, accumulation |
| Warfarin and anticoagulants | bleeding, although the benefit in atrial fibrillation usually outweighs it |

Explicit criteria such as the Beers list and the STOPP/START tool exist to structure this review, and the START half is a reminder that **under-prescribing** of beneficial drugs, such as anticoagulation in atrial fibrillation or statins where indicated, is also an age-related error.

## Prescribing for children: the parallel issues

| Issue | Point |
|---|---|
| Dose by **weight** or body surface area, not by age alone, with a maximum adult dose cap |
| Neonates have immature hepatic conjugation and low renal clearance | chloramphenicol causes grey baby syndrome; many drugs need longer intervals |
| **Tetracyclines** stain teeth and affect bone growth | avoided under 12 years |
| **Aspirin** and Reye syndrome | avoided under 16 years, except in Kawasaki disease |
| Formulation | liquid preparations, palatability, sugar-free where possible; a tablet a child cannot swallow is not a treatment |
| Carers | clear instructions on volume and frequency, with a measuring device, since household spoons vary several fold |', '{"1": "Absorption is the pharmacokinetic process least changed by age, and gastric emptying is if anything slower. Nothing about ageing calls for routinely higher doses.\n\n**Would be correct if** nothing: the direction of nearly every age-related change is toward greater drug exposure at a given dose.", "2": "Hepatic clearance falls rather than rises with age, through reduced liver mass and blood flow, so doses generally need to be lower.\n\n**Would be correct if** nothing: the premise reverses the physiology.", "3": "The change in volume of distribution is **drug specific**: it rises for lipid-soluble drugs and falls for water-soluble ones. Doubling loading doses across the board would cause toxicity with digoxin and lithium.\n\n**Would be correct if** the drug were highly lipid soluble, where the Vd does rise and the half-life lengthens, although this prolongs the effect rather than justifying a larger dose.", "4": "The excess risk is real and quantified: adverse drug reactions account for a substantial proportion of hospital admissions in older people, and the physiological basis is well established.\n\n**Would be correct if** nothing: reporting bias does not account for the measured excess."}'),
  ('PHA-0010', 'Pharmacology', 'General pharmacology', 'Drug development and regulation', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'What is the purpose of each phase of a clinical trial programme for a new drug, and which phase first establishes efficacy against a comparator in patients?', '["Phase I establishes efficacy; Phase II establishes safety; Phase III is marketing", "Phase I: safety and pharmacokinetics in a small number of volunteers; Phase II: dose finding and preliminary efficacy in patients; Phase III: efficacy and safety against a comparator in a large patient population; Phase IV: post-marketing surveillance", "Phase III is conducted before Phase II, since efficacy must be known before dosing", "All phases are conducted in healthy volunteers, including Phase III", "Phase IV is conducted before licensing to confirm efficacy"]', 1, 1, '## The phases

| Phase | Participants | Purpose | Typical number |
|---|---|---|---|
| Preclinical | animals, cell systems | toxicology, pharmacokinetics, carcinogenicity, teratogenicity | - |
| **I** | usually healthy volunteers (patients for cytotoxics) | **safety, tolerability, pharmacokinetics, maximum tolerated dose** | 20-100 |
| **II** | patients with the disease | **dose finding and preliminary efficacy**; IIa proof of concept, IIb dose ranging | 100-300 |
| **III** | patients, multicentre, randomised against placebo or active comparator | **definitive efficacy and safety**; the basis of licensing | hundreds to thousands |
| **IV** | the licensed population in routine use | **post-marketing surveillance**: rare adverse effects, long-term safety, effectiveness in real practice, new indications | unlimited |

```flow
Preclinical -> I (is it safe in people, and what does the body do to it?)
-> II (does it work at all, and at what dose?)
-> III (does it work better than what we have, and is it safe enough?)
-> LICENSING
-> IV (what did the trials miss?)
```

> Key point: **phase III is where efficacy against a comparator is established**, and it is the phase on which licensing turns. But even a large phase III programme of several thousand patients cannot detect an adverse reaction occurring in 1 in 10,000, nor an effect appearing after years of use. That is the structural reason phase IV exists and the reason spontaneous reporting matters.

## What phase III trials systematically cannot tell you

| Limitation | Consequence |
|---|---|
| Too few patients for rare harms | type B reactions emerge after marketing |
| Too short for long-term harms and benefits | cancer, osteoporosis, cardiovascular outcomes |
| Narrow, selected populations: children, pregnant women, the very old, those with comorbidity and polypharmacy are usually excluded | the licensed population differs from the studied one |
| Surrogate endpoints often used | a drug can lower a marker and worsen outcome |
| Active comparator sometimes absent, or used at a disadvantageous dose | superiority over placebo does not mean superiority over current treatment |
| Publication and outcome-reporting bias | the literature overstates benefit |

The surrogate endpoint problem has a famous illustration: antiarrhythmic drugs that successfully suppressed ventricular ectopics after myocardial infarction were found in the CAST trial to **increase** mortality. The marker improved and the patients died.

## Regulatory concepts

| Term | Meaning |
|---|---|
| Marketing authorisation | licence to sell for stated indications |
| Summary of product characteristics | the authorised information for prescribers |
| **Off-label use** | prescribing outside the licensed indication, age or route; lawful on the prescriber''s responsibility, and unavoidable in paediatrics |
| Generic substitution | a licensed generic must demonstrate **bioequivalence**, generally an AUC and Cmax within 80-125% of the original |
| Essential medicines list | national selection for public sector availability |
| Orphan drug | for a rare disease, with regulatory and financial incentives |
| Biosimilar | a biological product similar to a licensed biological; not identical, so not a simple generic |

## Why regulation looks as it does

Modern drug regulation was built on disasters: the 1937 sulphanilamide elixir poisoning from diethylene glycol, which produced the requirement for safety testing, and **thalidomide** in 1961, which produced the requirements for teratogenicity testing, systematic adverse reaction reporting and proof of efficacy. Each rule in the system is the residue of a specific harm, which is worth remembering when the process appears merely bureaucratic.', '{"0": "The purposes are scrambled. Phase I is primarily safety and pharmacokinetics, not efficacy; phase II begins to address efficacy and dose; phase III is the definitive efficacy and safety study, not a marketing activity.\n\n**Would be correct if** nothing: each label is attached to the wrong phase.", "2": "The phases are sequential by design. Doing phase III before dose finding would mean conducting a very large trial without knowing what dose to use, exposing thousands of participants to a dose that might be ineffective or toxic.\n\n**Would be correct if** nothing: dose finding necessarily precedes the definitive efficacy trial.", "3": "Only phase I ordinarily uses healthy volunteers, and even then not for cytotoxics or other agents too toxic to give to a well person. Phases II, III and IV are conducted in patients with the disease, since efficacy cannot be assessed in people who do not have it.\n\n**Would be correct if** the question concerned phase I alone.", "4": "Phase IV is by definition post-marketing: it studies the drug in routine use after licensing. Confirmatory efficacy before licensing is phase III.\n\n**Would be correct if** the phase named were III."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0011', 'Pharmacology', 'General pharmacology', 'Volume of distribution', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 70 kg man is given a 350 mg loading dose of a drug intravenously. Immediately after distribution is complete, the plasma concentration is 1 mg/L. Which statement best explains this finding?', '["The drug has a large apparent volume of distribution and is extensively taken up by tissues", "The drug is confined to the plasma compartment and is highly protein bound", "The drug has a very short half-life and most of it has already been eliminated", "The drug is poorly absorbed and only a fraction has reached the circulation", "The drug has a very high clearance that is independent of the volume of distribution"]', 0, 0, '## Working it out

Apparent volume of distribution relates the amount of drug in the body to the plasma concentration:

```flow
Vd = dose in body / plasma concentration
Vd = 350 mg / 1 mg/L = 350 L
```

A 70 kg man holds about 42 L of total body water, of which only around 3 L is plasma. A Vd of 350 L is five times body water, so the drug cannot possibly be sitting in water alone. It must be sequestered in tissues, fat or bound to intracellular sites, leaving very little in plasma.

| Compartment | Approximate Vd in a 70 kg adult | Example drug |
|---|---|---|
| Plasma only | 3 to 5 L | Heparin, warfarin |
| Extracellular fluid | 12 to 15 L | Gentamicin, atenolol |
| Total body water | 40 to 42 L | Ethanol, phenytoin |
| Tissue sequestration | over 100 L | Digoxin (around 500 L), chloroquine, amiodarone |

> **Key point:** Vd is an apparent (mathematical) volume, not a real anatomical space. A large Vd means low plasma concentration for a given dose, which is why such drugs are poorly removed by haemodialysis.

## Why it matters clinically

The loading dose is governed by Vd, not by clearance:

```flow
Loading dose = Vd x target concentration / bioavailability
Maintenance dose rate = clearance x target concentration
```

So a drug like digoxin with a huge Vd needs a substantial loading dose to fill the tissue stores before a steady plasma level is reached, and dialysis is almost useless in digoxin overdose.', '{"1": "A plasma-confined, highly protein-bound drug would give a high plasma concentration for this dose, producing a Vd of only 3 to 5 L (350 mg in 3 L would read over 100 mg/L).\n\n**Would be correct if** the measured concentration had been around 100 mg/L rather than 1 mg/L.", "2": "Vd is calculated at the point where distribution is complete, before appreciable elimination. Even with rapid elimination, the distribution phase concentration would not fall this far at the moment of measurement.\n\n**Would be correct if** the sample had been taken several half-lives later during the terminal elimination phase.", "3": "Absorption is irrelevant: the dose was given intravenously, so bioavailability is 100% by definition.\n\n**Would be correct if** the drug had been given orally and the question asked why the peak was lower than expected.", "4": "Clearance determines how fast drug leaves the body and sets the maintenance dose; it does not determine the concentration immediately after distribution.\n\n**Would be correct if** the question had asked what governs the maintenance infusion rate rather than the initial concentration."}'),
  ('PHA-0012', 'Pharmacology', 'General pharmacology', 'Drug binding and displacement', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient stabilised on warfarin is started on a sulphonamide antibiotic and within days develops bleeding with a markedly raised INR. Which mechanism best accounts for the interaction?', '["Increased renal tubular secretion of warfarin, prolonging its action", "Induction of hepatic enzymes, which raises the amount of active warfarin", "Reduced absorption of vitamin K binding proteins from the stomach", "Displacement of warfarin from albumin together with inhibition of its metabolism, raising the free active fraction", "Competition for the same plasma protein transporter that carries warfarin into hepatocytes for activation"]', 3, 3, '## The mechanism

Warfarin is about 99% bound to albumin. Only the 1% that is free is pharmacologically active.

| Free fraction | Free drug available | Effect |
|---|---|---|
| 1% | baseline | therapeutic INR |
| 2% | doubled | marked over-anticoagulation |

Sulphonamides are highly albumin-bound and compete for the same site:

```flow
Sulphonamide binds albumin
   -> warfarin displaced
   -> free warfarin rises sharply
   -> sulphonamide also inhibits CYP2C9
   -> displaced drug is not cleared
   -> sustained rise in INR and bleeding
```

> **Key point:** Pure displacement alone is usually transient, because the extra free drug is simply cleared faster. The interaction becomes clinically dangerous when displacement is combined with inhibition of metabolism, which is exactly the case for sulphonamides, and also for phenylbutazone and some NSAIDs.

## Practical consequence

Any new drug added to warfarin needs an INR check within a few days. Drugs most often implicated are co-trimoxazole, metronidazole, fluconazole, amiodarone and the macrolides.', '{"0": "Warfarin is almost entirely cleared by hepatic metabolism, not by renal tubular secretion, and increased secretion would shorten rather than prolong its action.\n\n**Would be correct if** the drug had been one cleared by tubular secretion, such as methotrexate with probenecid or penicillin with probenecid.", "1": "Enzyme induction accelerates warfarin metabolism and lowers the INR, risking thrombosis, which is the opposite of what happened.\n\n**Would be correct if** the added drug had been rifampicin, carbamazepine or St John''s wort and the INR had fallen.", "2": "Vitamin K is a fat-soluble vitamin absorbed in the small intestine with bile salts; there is no gastric binding protein for it, and warfarin acts by inhibiting vitamin K epoxide reductase, not by blocking absorption.\n\n**Would be correct if** the question concerned broad-spectrum antibiotics suppressing gut flora that synthesise vitamin K, which is a separate and weaker contributor.", "4": "No plasma protein transporter carries warfarin into hepatocytes for activation. Warfarin is already active as given; the liver metabolises and inactivates it.\n\n**Would be correct if** the drug had been a prodrug requiring hepatic activation, such as clopidogrel needing CYP2C19."}'),
  ('PHA-0013', 'Pharmacology', 'General pharmacology', 'Dose response relationships', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Two agonists act at the same receptor. Drug X produces its maximal response at a dose of 5 mg; drug Y needs 50 mg to produce the same maximal response. Which conclusion is correct?', '["Drug X has greater efficacy than drug Y because it works at a lower dose", "Drug Y is a partial agonist because it needs a larger dose", "Drug Y must have a lower therapeutic index because of the larger dose required", "Drug X must have a steeper dose response curve and therefore a wider safety margin", "Drug X is more potent than drug Y, but the two have equal efficacy"]', 0, 4, '## Potency versus efficacy

These two terms are examined constantly and are often confused.

| Term | Meaning | Read from the curve | Clinically |
|---|---|---|---|
| Potency | dose needed for a given effect | position on the x axis (EC50) | matters only for tablet size and cost |
| Efficacy | maximum effect achievable | height of the plateau (Emax) | the property that matters to the patient |

```flow
Same plateau height (Emax)      -> equal efficacy
Curve shifted left (lower EC50) -> greater potency
```

Both drugs reach the same maximal response, so their efficacy is identical. Drug X reaches it at a tenth of the dose, so drug X is ten times more potent.

> **Key point:** A more potent drug is not a better drug. Furosemide has far greater efficacy as a diuretic than bendroflumethiazide even though both are given in milligram doses, whereas fentanyl is enormously more potent than morphine yet has the same maximal analgesic efficacy.

## A worked clinical example

Among loop diuretics, bumetanide is roughly forty times more potent than furosemide (1 mg against 40 mg), but it does not produce a greater maximal diuresis. Choosing between them turns on absorption reliability, not potency.', '{"0": "Working at a lower dose is potency, not efficacy. Efficacy is judged by the height of the plateau, which is the same for both drugs here.\n\n**Would be correct if** drug X had reached a higher maximal response than drug Y could achieve at any dose.", "1": "A partial agonist cannot reach the maximal response of a full agonist however much is given. Drug Y does reach the same maximum, so it is a full agonist that is simply less potent.\n\n**Would be correct if** drug Y had plateaued below the maximum of drug X, as buprenorphine does against morphine.", "2": "Therapeutic index is the ratio of toxic to therapeutic dose, and is unrelated to the absolute size of the dose. A 50 mg drug can be far safer than a 5 mg one.\n\n**Would be correct if** the question had given the toxic doses as well, for example a toxic dose of 6 mg for X against 500 mg for Y.", "3": "Nothing in the stem describes the slope of either curve, and a steep slope actually narrows the safety margin because a small dose increase produces a large effect change.\n\n**Would be correct if** the question had stated the slopes and asked which drug needed more careful titration, where the steeper curve would be the more hazardous."}'),
  ('PHA-0014', 'Pharmacology', 'General pharmacology', 'Drug antagonism', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with phaeochromocytoma is given phenoxybenzamine before surgery. Even very large doses of noradrenaline afterwards fail to restore the previous maximal pressor response. Which type of antagonism explains this?', '["Reversible competitive antagonism, which shifts the dose response curve to the right in parallel", "Physiological antagonism through an opposing receptor system", "Irreversible non-competitive antagonism, which lowers the maximal response and cannot be overcome by more agonist", "Chemical antagonism, in which the antagonist inactivates the agonist in solution", "Partial agonism at the alpha receptor, producing a submaximal ceiling response"]', 2, 2, '## Reading the clue

The decisive words are that a large excess of agonist cannot restore the maximum. That rules out competition.

| Type of antagonism | Effect on curve | Overcome by more agonist? | Example |
|---|---|---|---|
| Competitive, reversible | parallel right shift, same Emax | yes | phentolamine, propranolol, naloxone |
| Non-competitive or irreversible | Emax reduced | no | phenoxybenzamine, aspirin on COX, omeprazole on the proton pump |
| Physiological | opposing effect via another receptor | not applicable | adrenaline against histamine in anaphylaxis |
| Chemical | agonist inactivated outside the receptor | not applicable | protamine with heparin, chelators with metals |

```flow
Phenoxybenzamine forms a covalent bond
   -> alpha receptor permanently inactivated
   -> receptor pool reduced
   -> maximal pressor response falls
   -> recovery only as new receptors are synthesised (days)
```

> **Key point:** Phenoxybenzamine is the classic irreversible (non-equilibrium) alpha blocker. Its action lasts for days because it is undone only by synthesis of new receptors, which is exactly why it is favoured for preoperative blockade in phaeochromocytoma.

## Clinical sequence in phaeochromocytoma

Alpha blockade comes first, then beta blockade. Giving a beta blocker first leaves alpha-mediated vasoconstriction unopposed and can precipitate a hypertensive crisis.', '{"0": "Reversible competition is surmountable by definition: raising the agonist concentration restores the original maximum, which is precisely what failed here.\n\n**Would be correct if** the drug had been phentolamine, whose competitive blockade can be overridden by enough noradrenaline.", "1": "Physiological antagonism uses a different receptor system to produce the opposite effect; phenoxybenzamine acts at the alpha receptor itself.\n\n**Would be correct if** the opposing drug had acted elsewhere, as adrenaline does in reversing histamine-mediated bronchoconstriction and vasodilatation.", "3": "Chemical antagonism inactivates the agonist in solution before it reaches the receptor; noradrenaline is not chemically destroyed by phenoxybenzamine.\n\n**Would be correct if** the pair had been heparin and protamine, or iron and desferrioxamine.", "4": "A partial agonist produces some response of its own and would raise baseline tone, not abolish the response to a full agonist. Phenoxybenzamine has no intrinsic activity.\n\n**Would be correct if** the drug had been something like pindolol, a beta blocker with intrinsic sympathomimetic activity."}'),
  ('PHA-0015', 'Pharmacology', 'General pharmacology', 'Routes of administration', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with severe angina is given glyceryl trinitrate sublingually rather than by mouth. Which property of this route explains the choice?', '["Slower but more complete absorption, giving a prolonged plasma level", "Absorption into the portal vein, where the drug is converted to its active metabolite", "Absorption directly into the systemic venous drainage, bypassing hepatic first-pass metabolism", "Avoidance of gastric acid, which is the only barrier to oral nitrate absorption", "Greater plasma protein binding, which prolongs the duration of action"]', 2, 2, '## Why sublingual works for nitrates

Glyceryl trinitrate is almost completely destroyed on first pass through the liver; oral bioavailability is very low. The sublingual mucosa drains into the lingual and facial veins, then the internal jugular vein and the systemic circulation.

```flow
Sublingual tablet
   -> oral mucosal veins
   -> superior vena cava
   -> heart and coronary circulation
   (liver bypassed entirely)
```

Compare the main routes:

| Route | First pass? | Onset | Typical use |
|---|---|---|---|
| Oral | yes | 30 to 60 min | most maintenance therapy |
| Sublingual or buccal | no | 1 to 3 min | GTN, buprenorphine, some benzodiazepines |
| Rectal | partly (lower rectum bypasses) | 15 to 30 min | diazepam in seizures, antiemetics |
| Intravenous | no | seconds | emergencies |
| Transdermal | no | hours | nitrate patches, fentanyl, hormones |

> **Key point:** Drugs with heavy first-pass metabolism must avoid the portal circulation to be useful. The classic examples are glyceryl trinitrate, buprenorphine, lidocaine, propranolol (which survives orally only in much higher doses) and insulin (which also fails because it is a peptide).

## A practical point

The rapid onset is also why the sublingual route is useless for a drug that must be absorbed slowly, and why the patient must not swallow the tablet.', '{"0": "Sublingual absorption is fast and brief, not slow and prolonged, and the small mucosal area limits the total amount absorbed.\n\n**Would be correct if** the question had described a transdermal nitrate patch or a modified-release oral preparation.", "1": "The sublingual route specifically avoids the portal vein, and glyceryl trinitrate does not need hepatic activation; the liver inactivates it.\n\n**Would be correct if** the drug had been a prodrug needing hepatic conversion, such as enalapril to enalaprilat.", "3": "Gastric acid is not the limiting factor for nitrates; extensive hepatic first-pass metabolism is. Acid lability matters for drugs such as benzylpenicillin and insulin.\n\n**Would be correct if** the drug had been one destroyed by acid, which is why proton pump inhibitors are enteric coated.", "4": "The route of administration does not alter plasma protein binding, which is a property of the drug molecule.\n\n**Would be correct if** the question had compared two different drugs with different binding characteristics."}'),
  ('PHA-0016', 'Pharmacology', 'General pharmacology', 'Pharmacogenetics', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient of South Asian origin is given standard-dose isoniazid and develops a peripheral neuropathy within two months. Genotyping shows a slow acetylator phenotype. Which enzyme is responsible?', '["Cytochrome P450 2D6", "Thiopurine methyltransferase", "Pseudocholinesterase", "N-acetyltransferase 2", "Glucose 6 phosphate dehydrogenase"]', 3, 3, '## The enzyme and the consequence

Isoniazid is inactivated by acetylation, catalysed by N-acetyltransferase 2 (NAT2) in the liver. The gene is polymorphic, so a population splits into fast and slow acetylators. Around half of South Asian and European populations are slow acetylators.

```flow
Slow acetylator
   -> isoniazid not cleared
   -> higher sustained plasma level
   -> pyridoxine depletion
   -> peripheral neuropathy
   (also higher risk of drug-induced hepatitis and lupus-like reactions)
```

| Drug | Fast acetylator risk | Slow acetylator risk |
|---|---|---|
| Isoniazid | treatment failure, higher hepatitis risk via hydrazine | neuropathy, lupus-like syndrome |
| Hydralazine | less effective at usual dose | drug-induced lupus |
| Procainamide | shorter action | drug-induced lupus |
| Dapsone | less toxicity | haemolysis and methaemoglobinaemia |
| Sulphasalazine | - | more adverse effects |

> **Key point:** Pyridoxine (vitamin B6) 10 to 25 mg daily is given with isoniazid to prevent exactly this neuropathy, and is mandatory in malnourished patients, pregnancy, diabetes, chronic kidney disease, alcohol dependence and HIV.

## The other classic polymorphisms

Remembering which enzyme goes with which drug is the examinable point, as the wrong options show.', '{"0": "CYP2D6 polymorphism affects codeine (poor metabolisers get no analgesia, ultrarapid metabolisers risk morphine toxicity), tamoxifen, metoprolol and many antidepressants, but not isoniazid.\n\n**Would be correct if** the patient had taken codeine with no pain relief, or had developed opioid toxicity from a standard codeine dose.", "1": "Thiopurine methyltransferase deficiency causes severe myelosuppression with azathioprine, mercaptopurine and thioguanine.\n\n**Would be correct if** the patient had been started on azathioprine and developed profound neutropenia.", "2": "Pseudocholinesterase (butyrylcholinesterase) deficiency causes prolonged apnoea after suxamethonium or mivacurium.\n\n**Would be correct if** the patient had failed to breathe for hours after a short anaesthetic given with suxamethonium.", "4": "G6PD deficiency causes oxidative haemolysis with primaquine, dapsone, nitrofurantoin, sulphonamides and fava beans, presenting with jaundice and dark urine rather than neuropathy.\n\n**Would be correct if** the patient had developed acute haemolysis after primaquine for malaria."}'),
  ('PHA-0017', 'Pharmacology', 'General pharmacology', 'Drug tolerance and dependence', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on a continuous intravenous nitrate infusion for unstable angina finds that after 24 hours the chest pain returns despite the same infusion rate. What is the best management?', '["Double the infusion rate and continue without interruption", "Switch to a longer-acting oral nitrate given four times daily", "Add a second nitrate preparation by a different route", "Introduce a nitrate-free interval of 8 to 12 hours each day", "Stop nitrates permanently because the loss of effect is irreversible"]', 3, 3, '## What has happened

This is nitrate tolerance, a rapid (tachyphylactic) loss of effect seen within 24 hours of continuous exposure. It is thought to involve depletion of sulphydryl groups needed to generate nitric oxide, together with increased superoxide production and neurohormonal counter-regulation.

```flow
Continuous nitrate exposure
   -> sulphydryl depletion + oxidative stress
   -> less nitric oxide generated
   -> vasodilatation lost
   -> angina returns at the same dose
```

The only reliable remedy is intermittent dosing, so that the vessel wall can recover:

| Preparation | How tolerance is avoided |
|---|---|
| Isosorbide mononitrate | once daily, or twice daily at 8 am and 2 pm (eccentric dosing) |
| Isosorbide dinitrate | asymmetric schedule leaving a long night-time gap |
| GTN patch | removed for 8 to 12 hours each day |
| GTN infusion | interrupted, or the patient moved to intermittent dosing |

> **Key point:** Tolerance differs from tachyphylaxis in the classic transmitter-depletion sense and from dependence. Nitrates lose effect with continuous exposure and regain it with a drug-free interval, so the loss is fully reversible.

## Compare the mechanisms of lost response

Receptor down-regulation (beta agonists in asthma), transmitter depletion (ephedrine, amphetamine), enzyme induction (barbiturates), and antibody formation (some biologics) are all distinct routes to the same clinical problem.', '{"0": "Raising the dose does not restore the response in nitrate tolerance and increases headache and hypotension. Continuous exposure is the cause, so more continuous exposure worsens it.\n\n**Would be correct if** the problem had been simple underdosing with no prior period of effective control.", "1": "A longer-acting nitrate given four times a day maintains continuous levels and so perpetuates tolerance; this is the error that nitrate schedules are designed to avoid.\n\n**Would be correct if** the question had asked for a regimen that deliberately maintains round-the-clock levels, which is not wanted with nitrates.", "2": "Adding a second nitrate by another route simply increases total nitrate exposure and deepens tolerance; there is complete cross-tolerance between nitrate preparations.\n\n**Would be correct if** the added drug had been from a different class, such as a beta blocker or a calcium channel blocker, which is the correct way to intensify anti-anginal therapy.", "4": "Nitrate tolerance reverses within hours of a drug-free interval, so stopping permanently deprives the patient of an effective drug.\n\n**Would be correct if** the loss of effect had been due to a true irreversible change, which does not occur with nitrates."}'),
  ('PHA-0018', 'Pharmacology', 'General pharmacology', 'Pharmacokinetic principles', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A drug with a half-life of 6 hours is started as a regular oral dose without a loading dose. After how long will the plasma concentration be essentially at steady state?', '["About 6 hours, after the first half-life", "About 12 hours, after two half-lives", "About 30 hours, which is close to five half-lives", "About 7 days, regardless of the half-life", "Immediately, because oral dosing reaches steady state after the first dose"]', 2, 2, '## The rule

Steady state is reached after roughly four to five half-lives, whatever the drug and whatever the dose.

```flow
1 half-life  -> 50% of steady state
2 half-lives -> 75%
3 half-lives -> 87.5%
4 half-lives -> 93.75%
5 half-lives -> 96.9% (clinically steady state)
```

With a 6 hour half-life, 5 x 6 = 30 hours.

| Drug | Half-life | Time to steady state |
|---|---|---|
| Gentamicin | 2 to 3 h | about 12 h |
| Phenytoin | 12 to 36 h (dose dependent) | several days |
| Digoxin | 36 to 48 h | about 1 week |
| Amiodarone | several weeks | months |

> **Key point:** The same arithmetic runs in reverse: after stopping a drug, about five half-lives are needed for it to be effectively eliminated. This is why amiodarone''s adverse effects persist for months after it is stopped.

## Why loading doses exist

A loading dose fills the volume of distribution at once and so bypasses the wait. This is essential for drugs with long half-lives where the effect is needed now, such as digoxin in fast atrial fibrillation, amiodarone, and a loading dose of phenytoin in status epilepticus.', '{"0": "One half-life brings the concentration to only about half of the eventual steady state, so the drug is still substantially underdosed.\n\n**Would be correct if** the question had asked when the concentration reaches 50% of steady state.", "1": "Two half-lives give about 75% of steady state, which is closer but still not plateau.\n\n**Would be correct if** the question had asked when three quarters of the steady state level is reached.", "3": "Time to steady state depends entirely on the half-life; it is not a fixed period. Seven days would suit a drug with a half-life of around 36 hours, such as digoxin.\n\n**Would be correct if** the drug had had a half-life of about 36 hours.", "4": "Only a correctly calculated loading dose, or an intravenous bolus, achieves therapeutic concentration immediately. Regular maintenance dosing accumulates gradually.\n\n**Would be correct if** an appropriate loading dose had been given first."}'),
  ('PHA-0019', 'Pharmacology', 'General pharmacology', 'Drug excretion', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with chronic kidney disease and an eGFR of 20 mL/min needs antibiotic treatment. Which drug most requires dose reduction on the basis of its route of elimination?', '["Rifampicin, which is eliminated mainly in the bile", "Metronidazole, which is extensively metabolised in the liver", "Clindamycin, which is hepatically metabolised and biliary excreted", "Gentamicin, which is eliminated almost entirely unchanged by glomerular filtration", "Doxycycline, which is largely excreted in the faeces"]', 3, 3, '## Matching the drug to the organ

Gentamicin is a polar, water-soluble aminoglycoside. It is not metabolised at all: essentially 100% is cleared unchanged by glomerular filtration. Its clearance therefore falls in direct proportion to GFR.

```flow
eGFR 20 mL/min
   -> gentamicin clearance roughly a quarter of normal
   -> half-life rises from about 2 h to 12 h or more
   -> accumulation
   -> ototoxicity (irreversible) and nephrotoxicity
```

Which antibiotics need renal adjustment:

| Needs reduction in renal failure | Safe without adjustment |
|---|---|
| Aminoglycosides (gentamicin, amikacin) | Rifampicin |
| Vancomycin | Metronidazole |
| Most penicillins and cephalosporins at high dose | Clindamycin |
| Fluconazole, aciclovir | Doxycycline (unlike other tetracyclines) |
| Ethambutol | Macrolides (apart from clarithromycin at high dose) |

> **Key point:** Aminoglycosides must be dosed by level, not by guesswork. Extended-interval (once daily) dosing with trough monitoring is standard, and in advanced renal failure the interval is lengthened rather than each dose cut, because the bactericidal effect depends on a high peak.

## The drug to avoid altogether

Among the tetracyclines, only doxycycline is safe in renal impairment. The others accumulate and are anti-anabolic, worsening uraemia. Nitrofurantoin is ineffective and more toxic below an eGFR of about 45 mL/min because it cannot be concentrated in the urine.', '{"0": "Rifampicin is metabolised and excreted largely in bile, so renal impairment has little effect on its clearance and no dose adjustment is needed.\n\n**Would be correct if** the patient had had significant liver disease rather than kidney disease.", "1": "Metronidazole is cleared by hepatic metabolism and standard doses are used in renal failure (only a modest reduction at the very lowest clearances or during dialysis).\n\n**Would be correct if** the patient had had hepatic failure, where metronidazole doses are reduced.", "2": "Clindamycin is hepatically metabolised and excreted in bile; it is one of the antibiotics that needs no renal dose change.\n\n**Would be correct if** the question had asked about a drug requiring adjustment in cholestasis or severe hepatic dysfunction.", "4": "Doxycycline is excreted largely in the faeces and is the tetracycline specifically chosen for patients with renal impairment.\n\n**Would be correct if** the drug had been tetracycline or demeclocycline, which do accumulate and are contraindicated."}'),
  ('PHA-0020', 'Pharmacology', 'General pharmacology', 'Prescription writing and drug safety', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A hospital reviews its medication errors and finds several insulin incidents caused by abbreviations on handwritten charts. Which practice most reliably reduces this type of error?', '["Writing the dose as 10U so that it occupies less space on the chart", "Using a trailing zero, as in 10.0 units, to make the figure clearer", "Writing the brand name only, since brands are shorter than generic names", "Recording the dose in millilitres of the insulin preparation rather than in units", "Writing the dose in full as units, avoiding U or IU, with no trailing zeros"]', 0, 4, '## The specific hazards

Insulin errors are among the commonest serious prescribing errors worldwide, and abbreviation is the main culprit.

| Written as | Misread as | Result |
|---|---|---|
| 10U | 100 | tenfold overdose |
| 4IU | 41 | tenfold overdose |
| 10.0 units | 100 units | tenfold overdose |
| .5 mg | 5 mg | tenfold overdose |

```flow
Write: units in full
   -> no symbol to mistake for a digit
   -> no trailing zero to mistake for a nought
   -> leading zero before a decimal point (0.5, never .5)
   -> dose stated in units, never in mL
```

> **Key point:** Three rules prevent most tenfold errors: spell out "units", never use a trailing zero after a decimal point, and always use a leading zero before one.

## Other high-risk abbreviations

"mcg" is written in full rather than using the Greek mu, which is misread as mg. "OD" is ambiguous between once daily and right eye. "Warfarin 1 mg tablets" needs the strength stated because several strengths exist. Insulin is always prescribed in units with the full product name, since the strengths and devices differ.', '{"0": "10U is exactly the abbreviation that causes the error: the U is readily misread as a nought, turning 10 units into 100 units.\n\n**Would be correct if** the goal had been to save space rather than to prevent harm, which is never an acceptable trade in prescribing.", "1": "A trailing zero makes matters worse, because 10.0 units is misread as 100 units if the decimal point is faint. The rule is no trailing zeros.\n\n**Would be correct if** the figure had needed a leading zero, as in 0.5 mg, which is the opposite rule and is required.", "2": "Generic names are the safer standard, since brands vary between countries and between insulin devices; brand-only prescribing invites substitution errors.\n\n**Would be correct if** the drug had been one of the few where brand prescribing is advised, such as some modified-release preparations or biologic agents, and even then the generic name is written as well.", "3": "Prescribing insulin by volume is dangerous because preparations differ in concentration, so the same millilitre volume delivers different numbers of units. Insulin is always prescribed in units.\n\n**Would be correct if** the preparation had had a single fixed concentration and the chart had still also stated the dose in units."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pharmacology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHA-0001' AND 'PHA-0020';

INSERT INTO question_counters (prefix, n) VALUES ('PHA', 20) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 20);
