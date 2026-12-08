-- PGET Paper I and FCPS Part 1: Pharmacology, Autacoids and anti-inflammatory drugs, 20 questions (PHA-0081 to PHA-0100).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0081', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'NSAID mechanisms', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with osteoarthritis and a previous duodenal ulcer needs an anti-inflammatory. Which combination best balances efficacy against gastric risk, and what is the mechanistic basis?', '["A non-selective NSAID alone at a high dose, since gastric injury is purely a local acid effect", "Aspirin at anti-inflammatory doses, since it is the safest NSAID for the stomach", "A COX-1 selective agent, which spares the gastric mucosa", "An NSAID with an H2 receptor antagonist, which gives better protection than a proton pump inhibitor", "A COX-2 selective agent, or a non-selective NSAID with a proton pump inhibitor, because gastric protection depends on COX-1 derived prostaglandins"]', 0, 4, '## Why the stomach is vulnerable

```flow
COX-1 (constitutive, "housekeeping")
   -> gastric mucosal prostaglandins (PGE2, PGI2)
      -> mucus and bicarbonate secretion
      -> mucosal blood flow
      -> reduced acid secretion
   -> platelet thromboxane A2 (aggregation)
   -> renal afferent arteriolar dilatation

COX-2 (induced at sites of inflammation)
   -> prostaglandins causing pain, fever, inflammation
   -> endothelial prostacyclin (antithrombotic)

Blocking COX-1 -> ulceration, bleeding, renal impairment
Blocking COX-2 -> analgesia, but loss of prostacyclin -> thrombosis
```

| Option | Gastric risk | Cardiovascular risk |
|---|---|---|
| Ibuprofen (low dose) | lower | lower |
| Naproxen | moderate | lowest of the NSAIDs |
| Diclofenac | moderate | higher |
| Celecoxib, etoricoxib (COX-2 selective) | lowest | higher |
| Any NSAID + proton pump inhibitor | much reduced | unchanged |

> **Key point:** NSAID ulceration is a systemic prostaglandin effect, not merely local irritation. This is why a rectal or parenteral NSAID still causes gastric ulceration, a point frequently examined.

## Who needs gastroprotection

Age over 65, previous ulcer or bleeding, concurrent aspirin, anticoagulant, corticosteroid or SSRI, and high NSAID doses or multiple NSAIDs.', '{"0": "Gastric injury from NSAIDs is mainly a systemic prostaglandin effect, so a high dose increases rather than limits risk, and a previous ulcer makes this especially dangerous.\n\n**Would be correct if** the injury had been purely topical, in which case changing the formulation would solve it, which it does not.", "1": "Aspirin is among the most gastrotoxic NSAIDs, irreversibly inhibits COX-1, and at anti-inflammatory doses also risks salicylate toxicity and Reye syndrome in children.\n\n**Would be correct if** the question had asked about low-dose aspirin for cardiovascular prevention, which is a different indication.", "2": "No clinically used COX-1 selective agent exists, and selectively blocking COX-1 is exactly what damages the stomach; selectivity is sought for COX-2.\n\n**Would be correct if** the question had asked which isoform''s inhibition causes gastric damage, where COX-1 is the answer.", "3": "H2 antagonists are less effective than proton pump inhibitors at preventing NSAID ulceration, particularly in the duodenum, and tolerance develops to them.\n\n**Would be correct if** a proton pump inhibitor had been contraindicated or unavailable."}'),
  ('PHA-0082', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Paracetamol', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient who took 25 g of paracetamol 10 hours ago arrives with nausea. Which mechanism underlies the liver injury, and why does N-acetylcysteine work?', '["Paracetamol directly inhibits mitochondrial respiration, and N-acetylcysteine acts as an alternative electron donor", "Paracetamol is converted to an immunogenic hapten, and N-acetylcysteine is an immunosuppressant", "Paracetamol crystallises in the biliary tree, and N-acetylcysteine dissolves the crystals", "Glutathione is depleted so NAPQI accumulates and binds hepatocyte proteins; N-acetylcysteine replenishes glutathione and provides a sulphydryl substrate", "Paracetamol inhibits cyclo-oxygenase irreversibly in the liver, and N-acetylcysteine restores the enzyme"]', 3, 3, '## The metabolic pathway

```flow
Therapeutic dose
   90%  -> glucuronidation and sulphation (safe)
   5-10% -> CYP2E1 -> NAPQI (toxic)
            -> conjugated with GLUTATHIONE -> harmless

Overdose
   -> glucuronidation and sulphation saturated
   -> more substrate shunted to CYP2E1
   -> NAPQI production rises
   -> glutathione stores exhausted (below about 30% of normal)
   -> NAPQI binds hepatocyte proteins (centrilobular, zone 3)
   -> necrosis -> fulminant hepatic failure
```

N-acetylcysteine is a cysteine precursor: it regenerates glutathione and also acts as a direct NAPQI scavenger and improves microcirculatory oxygen delivery.

| Timing of N-acetylcysteine | Effect |
|---|---|
| Within 8 h | almost completely protective |
| 8 to 24 h | less effective but still clearly beneficial |
| Over 24 h or established liver failure | still given; improves survival |

| Clinical course | Features |
|---|---|
| 0 to 24 h | asymptomatic or nausea and vomiting |
| 24 to 72 h | right upper quadrant pain, rising transaminases |
| 72 to 96 h | peak hepatotoxicity, jaundice, encephalopathy, coagulopathy, acidosis, renal failure |

> **Key point:** Higher risk of toxicity at lower doses occurs with CYP2E1 induction (chronic alcohol, rifampicin, phenytoin, carbamazepine, St John''s wort) and with glutathione depletion (malnutrition, anorexia, HIV, cystic fibrosis, chronic illness).

## Transplant criteria

The King''s College criteria (pH below 7.3 after resuscitation, or the combination of INR above 6.5, creatinine above 300 micromol/L and grade III or IV encephalopathy) identify patients needing transfer for transplantation.', '{"0": "Mitochondrial inhibition is not the mechanism; the injury is caused by covalent binding of the reactive metabolite NAPQI, and N-acetylcysteine works as a glutathione precursor rather than an electron donor.\n\n**Would be correct if** the poison had been cyanide or metformin, where mitochondrial respiration is the target.", "1": "Paracetamol hepatotoxicity is dose-dependent and metabolic, not immunological, and N-acetylcysteine is not an immunosuppressant.\n\n**Would be correct if** the injury had been an idiosyncratic immune-mediated drug reaction, as with halothane hepatitis or flucloxacillin cholestasis.", "2": "Paracetamol does not crystallise; crystal formation is a renal tubular problem with aciclovir, sulphonamides and methotrexate.\n\n**Would be correct if** the question had asked about high-dose intravenous aciclovir without hydration.", "4": "Paracetamol is a weak and reversible cyclo-oxygenase inhibitor acting mainly centrally, and that is unrelated to its hepatotoxicity.\n\n**Would be correct if** the drug had been aspirin, which does inhibit cyclo-oxygenase irreversibly, although that is still not how its overdose kills."}'),
  ('PHA-0083', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Corticosteroids', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient who has taken prednisolone 20 mg daily for eight months stops it abruptly and three days later collapses with hypotension, hyponatraemia, hyperkalaemia and hypoglycaemia. What has happened, and how should the drug have been stopped?', '["A rebound of the original disease, which required a higher dose rather than a taper", "Steroid-induced diabetes, which unmasks itself on withdrawal", "An allergic reaction to the steroid preparation", "Adrenal crisis from suppression of the hypothalamic-pituitary-adrenal axis; the steroid should have been tapered gradually", "Mineralocorticoid excess from accumulated prednisolone metabolites"]', 3, 3, '## Axis suppression

```flow
Exogenous glucocorticoid above physiological replacement
   -> negative feedback on hypothalamus and pituitary
   -> CRH and ACTH suppressed
   -> adrenal cortex atrophies (weeks to months)
Abrupt withdrawal
   -> no exogenous steroid, no endogenous cortisol
   -> ADRENAL CRISIS
      hypotension and shock, hyponatraemia, hyperkalaemia,
      hypoglycaemia, vomiting, abdominal pain, fever
```

| Who is at risk | Threshold |
|---|---|
| Prednisolone above about 5 mg daily for more than 3 weeks | taper needed |
| Repeated short courses | cumulative risk |
| Evening or divided dosing | greater suppression |
| Any dose after a recent stress dose | - |

| Sick day rules | Action |
|---|---|
| Fever or intercurrent illness | double the usual oral dose |
| Vomiting or unable to swallow | parenteral hydrocortisone, seek urgent care |
| Major surgery | intravenous hydrocortisone cover |
| All patients | steroid emergency card and alert bracelet |

> **Key point:** Treatment of an adrenal crisis is intravenous hydrocortisone 100 mg immediately plus intravenous normal saline with glucose; investigations follow treatment, never precede it.

## Other steroid harms

Osteoporosis (bone protection is considered from the start of any long course), weight gain and cushingoid features, diabetes, hypertension, proximal myopathy, cataract and glaucoma, peptic ulceration (especially with an NSAID), infection and masked sepsis, avascular necrosis, poor wound healing, and growth suppression in children.', '{"0": "Disease rebound certainly occurs and can coexist, but it does not explain hyponatraemia with hyperkalaemia and hypoglycaemia, which are the biochemical signature of cortisol deficiency.\n\n**Would be correct if** the patient had relapsed with the features of the original disease and normal electrolytes.", "1": "Steroid-induced diabetes causes hyperglycaemia, and it improves rather than worsens when the steroid is withdrawn; this patient is hypoglycaemic.\n\n**Would be correct if** the glucose had been high during treatment and the question had asked about monitoring.", "2": "The timing and biochemistry fit cortisol deficiency, not allergy; allergy would cause urticaria, bronchospasm or angio-oedema shortly after a dose.\n\n**Would be correct if** the reaction had occurred within minutes of an injection with rash and wheeze.", "4": "Mineralocorticoid excess causes hypertension with hypokalaemia and alkalosis, the mirror image of this picture.\n\n**Would be correct if** the patient had had hypertension with a low potassium, suggesting primary hyperaldosteronism or liquorice ingestion."}'),
  ('PHA-0084', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Antihistamines', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A long-distance lorry driver has seasonal allergic rhinitis. Which antihistamine property makes the second-generation agents preferable, and which first-generation effect is the hazard?', '["Second-generation agents are more potent H1 antagonists, which is why they are less sedating", "Second-generation agents cross the blood-brain barrier poorly, so they avoid the sedation and psychomotor impairment of first-generation drugs", "First-generation agents are H2 antagonists and so cause gastric symptoms", "Second-generation agents cause more antimuscarinic effects but less sedation", "First-generation agents are safer for drivers because they are shorter acting"]', 1, 1, '## Generations compared

| Feature | First generation | Second generation |
|---|---|---|
| Examples | chlorphenamine, promethazine, diphenhydramine, hydroxyzine, cyclizine | cetirizine, loratadine, fexofenadine, desloratadine |
| Blood-brain barrier | crosses readily (lipophilic) | poorly (more polar, P-glycoprotein substrates) |
| Sedation | marked; impairs driving even when the patient feels alert | minimal |
| Antimuscarinic effects | yes: dry mouth, blurred vision, retention, constipation, delirium in the elderly | negligible |
| Antiemetic and antivertigo use | yes (cyclizine, promethazine) | no |
| Duration | short, often 4 to 6 h | 12 to 24 h, once daily |

```flow
First-generation antihistamine in a driver
   -> central H1 blockade
   -> sedation + impaired reaction time and attention
   -> equivalent to alcohol impairment in some studies
   -> patients often do not notice the impairment
   => contraindicated in anyone driving or operating machinery
```

> **Key point:** First-generation antihistamines remain useful precisely because they cross into the brain: cyclizine and promethazine for nausea and vertigo, and sedating properties exploited for itch at night. They are avoided in the elderly because of delirium, falls and retention.

## A historical safety lesson

Terfenadine and astemizole were withdrawn because they blocked cardiac potassium channels, prolonging the QT interval and causing torsades de pointes, particularly with CYP3A4 inhibitors. Current second-generation agents do not share this.', '{"0": "Potency at the H1 receptor is not what determines sedation; brain penetration is. A highly potent drug that enters the brain would be more, not less, sedating.\n\n**Would be correct if** the question had asked which property determines the dose needed rather than the sedation.", "2": "First-generation antihistamines block H1 receptors, not H2. H2 antagonists are ranitidine and famotidine, used for acid suppression.\n\n**Would be correct if** the drugs had been cimetidine or famotidine, where cimetidine also inhibits CYP enzymes.", "3": "Second-generation agents have fewer antimuscarinic effects as well as less sedation; the first-generation drugs are the antimuscarinic ones.\n\n**Would be correct if** the comparison had been reversed.", "4": "A shorter duration does not make a sedating drug safe for driving, and repeated dosing through the day would keep the impairment constant.\n\n**Would be correct if** the question had asked which agents need several doses a day, where the first generation is the answer."}'),
  ('PHA-0085', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Drugs for rheumatoid arthritis', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient starting methotrexate for rheumatoid arthritis is counselled. Which statements about dosing, monitoring and co-prescription are correct?', '["It is given once daily with folic acid at the same time, with no monitoring required", "It is given once weekly with folic acid on a different day; full blood count, liver and renal function need regular monitoring, and trimethoprim must be avoided", "It is given once weekly and folate must be avoided, as it abolishes the drug''s effect", "It is safe in pregnancy and needs no contraception advice", "Co-trimoxazole is routinely co-prescribed to prevent infection"]', 1, 1, '## The three classic methotrexate errors

```flow
1. FREQUENCY: once WEEKLY, never daily
   -> daily dosing has killed patients (pancytopenia, mucositis)
   -> prescriptions state the day of the week
2. FOLIC ACID: 5 mg once weekly, on a DIFFERENT day from the methotrexate
   -> reduces mucositis, nausea, hepatotoxicity
   -> does not abolish efficacy
3. ANTIFOLATE INTERACTION: avoid trimethoprim and co-trimoxazole
   -> additive antifolate effect -> severe pancytopenia
```

| Monitoring | Frequency |
|---|---|
| Full blood count, liver and renal function | every 2 weeks until stable, then every 2 to 3 months |
| Chest symptoms | pneumonitis can be fatal; any new breathlessness or dry cough needs urgent review |
| Alcohol advice | limit intake; additive hepatotoxicity |

| Adverse effect | Note |
|---|---|
| Myelosuppression | with any antifolate, renal impairment, or dosing error |
| Mucositis and oral ulceration | early sign of toxicity |
| Hepatotoxicity and fibrosis | cumulative |
| Pneumonitis | idiosyncratic, can occur at any time |
| Teratogenicity | highly teratogenic; contraception for both sexes and for 3 to 6 months after stopping |

> **Key point:** Other drugs that raise methotrexate levels are NSAIDs and penicillins (both reduce tubular secretion) and probenecid. Methotrexate is renally cleared, so any fall in renal function can precipitate severe toxicity.

## Treating an overdose

Folinic acid (leucovorin), not folic acid, is the rescue agent, because it bypasses the blocked dihydrofolate reductase step.', '{"0": "Daily dosing is the classic fatal prescribing error, and methotrexate always requires monitoring of blood counts and liver and renal function.\n\n**Would be correct if** the drug had been a low-risk agent with no monitoring requirement, which methotrexate certainly is not.", "2": "Folic acid supplementation is standard: it reduces adverse effects without abolishing efficacy, and omitting it increases mucositis and hepatotoxicity.\n\n**Would be correct if** the rescue agent had been under discussion during an overdose, where folinic acid is used deliberately to reverse the drug''s action.", "3": "Methotrexate is one of the most clearly teratogenic drugs in use and is absolutely contraindicated in pregnancy; it is also used to terminate ectopic pregnancy.\n\n**Would be correct if** the drug had been hydroxychloroquine or sulfasalazine, both of which can be continued in pregnancy.", "4": "Co-trimoxazole is an antifolate and is specifically avoided with methotrexate; prophylaxis against Pneumocystis is considered only in particular high-dose immunosuppression regimens, and then with careful specialist planning.\n\n**Would be correct if** the patient had been on high-dose corticosteroids with cyclophosphamide, where Pneumocystis prophylaxis is standard and the agent choice is made with the interaction in mind."}'),
  ('PHA-0086', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Aspirin overdose', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A teenager who took a large quantity of aspirin has a respiratory rate of 32, tinnitus, vomiting, a pH of 7.46, a pCO2 of 2.6 kPa and a bicarbonate of 14 mmol/L. Which acid-base picture is present, and what treatment removes salicylate fastest?', '["A pure metabolic acidosis; treatment is intravenous bicarbonate alone", "A pure respiratory alkalosis; treatment is rebreathing into a bag", "A mixed respiratory alkalosis with metabolic acidosis; haemodialysis removes salicylate fastest, with urinary alkalinisation for less severe cases", "A respiratory acidosis; treatment is intubation and ventilation", "A metabolic alkalosis; treatment is acidification of the urine"]', 2, 2, '## Reading the blood gas

```flow
Salicylate directly stimulates the respiratory centre
   -> hyperventilation -> low pCO2 -> RESPIRATORY ALKALOSIS (early)
Salicylate uncouples oxidative phosphorylation
   + accumulates as an acid
   + ketoacidosis and lactic acidosis
   -> METABOLIC ACIDOSIS
Both together: a high pH with a low pCO2 AND a low bicarbonate
   -> as the patient tires, pCO2 rises and pH falls: a very grave sign
```

| Feature | Significance |
|---|---|
| Tinnitus and deafness | early, characteristic |
| Hyperventilation, vomiting, sweating | early |
| Hyperpyrexia | uncoupled oxidative phosphorylation |
| Confusion, seizures, coma | severe; salicylate has entered the CNS |
| Hypoglycaemia, hypokalaemia | common, must be corrected |
| Non-cardiogenic pulmonary oedema | severe toxicity |

Treatment:

| Severity | Action |
|---|---|
| All | activated charcoal if early, fluids, correct potassium and glucose |
| Moderate (level above 500 mg/L in adults, 350 in children) | urinary alkalinisation with sodium bicarbonate, keeping urine pH 7.5 to 8.5 |
| Severe (level above 700 mg/L, renal failure, seizures, coma, acidosis, pulmonary oedema) | HAEMODIALYSIS |

> **Key point:** Alkalinisation works by ion trapping: alkaline urine keeps salicylate ionised so it cannot be reabsorbed, and alkaline plasma keeps it out of the brain. Potassium must be replaced first, because alkalinisation is impossible in hypokalaemia (the kidney exchanges H+ to conserve K+, producing acid urine).

## Salicylate kinetics

Elimination is zero-order at high levels, so the half-life lengthens as the dose rises; levels must be repeated every 2 to 3 hours because they can continue climbing after admission.', '{"0": "The pH of 7.46 is alkalotic, so this is not a pure metabolic acidosis, and bicarbonate alone does not remove salicylate in severe poisoning.\n\n**Would be correct if** the pH had been low with a normal pCO2, which happens later as the patient tires, and even then dialysis would be needed for severe toxicity.", "1": "There is also a metabolic acidosis, shown by the bicarbonate of 14, and rebreathing would be dangerous because the alkalaemia is protecting the brain from salicylate entry.\n\n**Would be correct if** the hyperventilation had been purely psychogenic with a normal bicarbonate.", "3": "The pCO2 is low, not high, so there is no respiratory acidosis. Intubation is actually hazardous in salicylate poisoning because the compensatory hyperventilation is lost unless high minute volumes are maintained.\n\n**Would be correct if** the patient had been exhausted with a rising pCO2 and falling pH, which is a late and ominous stage.", "4": "The bicarbonate is low, which excludes a metabolic alkalosis, and acidifying the urine would increase salicylate reabsorption and worsen the poisoning.\n\n**Would be correct if** the question had asked what must be avoided, where urinary acidification is the answer."}'),
  ('PHA-0087', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Prostaglandin analogues', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A woman with a postpartum haemorrhage continues to bleed despite oxytocin and uterine massage. Which drug is given next, and in which patient must it be avoided?', '["Indomethacin, which is a potent uterotonic", "Carboprost, a prostaglandin F2 alpha analogue, which must be avoided in asthma", "Salbutamol, which contracts the uterus", "Nifedipine, which is used as a uterotonic", "Magnesium sulphate, which increases uterine tone"]', 1, 1, '## The uterotonic ladder

```flow
Postpartum haemorrhage from uterine atony
   1. Uterine massage and bimanual compression
   2. Oxytocin (infusion)  -> oxytocin receptors; causes water retention at high dose
   3. Ergometrine          -> avoid in hypertension and pre-eclampsia (vasoconstriction)
   4. Carboprost (PGF2alpha) -> AVOID IN ASTHMA (bronchospasm)
   5. Misoprostol (PGE1)   -> can be given rectally or sublingually; causes pyrexia
   6. Tranexamic acid      -> antifibrinolytic, reduces mortality
   7. Surgical: balloon tamponade, B-Lynch suture, hysterectomy
```

| Drug | Mechanism | Specific caution |
|---|---|---|
| Oxytocin | oxytocin receptor | hyponatraemia at high dose, hypotension on rapid bolus |
| Ergometrine | alpha adrenergic and serotonergic uterine contraction | hypertension, pre-eclampsia, cardiac disease |
| Carboprost | PGF2 alpha analogue | ASTHMA |
| Misoprostol | PGE1 analogue | pyrexia, diarrhoea |

> **Key point:** Prostaglandins have opposite effects on different smooth muscle. PGF2 alpha contracts the uterus but also bronchial smooth muscle, which is why carboprost is contraindicated in asthma; PGE2 relaxes the airway. This distinction is a favourite examination point.

## Misoprostol''s other uses

As a PGE1 analogue it also protects the gastric mucosa against NSAID ulceration, and it is used for medical abortion and cervical ripening, which is why it is contraindicated in pregnancy when given for gastric protection.', '{"0": "Indomethacin is an NSAID that INHIBITS prostaglandin synthesis and so relaxes the uterus; it is used as a tocolytic to stop premature labour, the opposite of what is needed.\n\n**Would be correct if** the question had asked about suppressing preterm labour or closing a patent ductus arteriosus.", "2": "Salbutamol is a beta 2 agonist that relaxes the uterus and was historically used as a tocolytic; it would worsen the bleeding.\n\n**Would be correct if** the question had asked which drug relaxes the uterus in preterm labour.", "3": "Nifedipine is a calcium channel blocker used as a tocolytic to relax the uterus, not as a uterotonic.\n\n**Would be correct if** the question had asked about first-line tocolysis in threatened preterm labour.", "4": "Magnesium sulphate relaxes smooth muscle and is used for seizure prophylaxis in pre-eclampsia and for fetal neuroprotection; it reduces rather than increases uterine tone.\n\n**Would be correct if** the patient had had eclampsia or severe pre-eclampsia."}'),
  ('PHA-0088', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Biologic agents', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with rheumatoid arthritis is to start a tumour necrosis factor alpha inhibitor. Which screening is mandatory before treatment, and why?', '["Screening for latent tuberculosis and hepatitis B, because TNF alpha inhibition allows reactivation", "Screening for diabetes alone, since infection risk is driven by glucose", "Screening for thyroid disease, because TNF inhibitors cause thyroiditis", "No screening is needed because these agents are not immunosuppressive", "Screening for glucose 6 phosphate dehydrogenase deficiency"]', 0, 0, '## Why TNF matters for granulomas

```flow
TNF alpha is essential for:
   -> formation and maintenance of GRANULOMAS
   -> containment of Mycobacterium tuberculosis
Block TNF alpha
   -> granulomas break down
   -> latent TB REACTIVATES, often extrapulmonary or disseminated
   -> hepatitis B can reactivate (fulminant hepatitis)
   -> other intracellular infections: Listeria, Salmonella, histoplasmosis
```

| Pre-treatment screening | Detail |
|---|---|
| Latent tuberculosis | history, chest radiograph, interferon gamma release assay or tuberculin test; treat latent TB before starting |
| Hepatitis B and C | surface antigen and core antibody; antiviral cover if positive |
| HIV | - |
| Varicella status | vaccinate before starting if non-immune |
| Vaccinations | give live vaccines BEFORE starting; they are contraindicated afterwards |

| Agent | Type |
|---|---|
| Infliximab | chimeric monoclonal antibody, intravenous |
| Adalimumab, golimumab | fully human monoclonal, subcutaneous |
| Etanercept | soluble receptor fusion protein |
| Certolizumab | pegylated Fab fragment |

> **Key point:** Live vaccines (MMR, BCG, yellow fever, live zoster, oral polio) are contraindicated during biologic treatment. Inactivated vaccines, including annual influenza and pneumococcal, are encouraged and ideally given before starting.

## Other biologic class effects

Demyelination and worsening of multiple sclerosis, drug-induced lupus, heart failure exacerbation (infliximab), injection and infusion reactions, loss of response from anti-drug antibodies, and a small increase in lymphoma and skin cancer risk.', '{"1": "Diabetes does increase infection risk and is worth knowing about, but it is not the specific mandated screen, and it does not explain granuloma breakdown.\n\n**Would be correct if** the question had asked about general perioperative or infection risk assessment.", "2": "Thyroiditis is not a recognised class effect of TNF inhibitors; thyroid monitoring belongs to amiodarone and lithium.\n\n**Would be correct if** the drug had been amiodarone, lithium or interferon alfa.", "3": "TNF inhibitors are potently immunosuppressive and carry a clear risk of serious and opportunistic infection.\n\n**Would be correct if** the agent had been a topical treatment with negligible systemic absorption.", "4": "G6PD screening is relevant to primaquine, dapsone, nitrofurantoin and sulphonamides, which cause oxidative haemolysis, not to biologics.\n\n**Would be correct if** the patient had been about to start primaquine for malaria or dapsone for leprosy."}'),
  ('PHA-0089', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Drugs for asthma', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with asthma using a salbutamol inhaler more than three times a week is reviewed. Which step is correct, and why is a long-acting beta agonist never used alone?', '["Increase the salbutamol dose, since reliever use indicates inadequate bronchodilation", "Start a long-acting beta agonist alone, which is sufficient for mild asthma", "Start oral theophylline as the next step", "Add a regular inhaled corticosteroid; a long-acting beta agonist alone increases asthma deaths because the underlying inflammation is untreated", "Start montelukast alone, replacing the reliever inhaler"]', 3, 3, '## The central principle

Asthma is an inflammatory disease. Bronchodilators relieve symptoms without touching the inflammation.

```flow
Beta agonist alone
   -> symptoms masked
   -> airway inflammation continues unchecked
   -> remodelling and sudden severe attacks
   -> LABA monotherapy increases asthma deaths
   => a LABA is only ever given in a COMBINATION inhaler with a steroid
```

| Marker of poor control | Threshold |
|---|---|
| Reliever use | more than 2 to 3 times a week |
| Night waking | any |
| Exacerbation needing oral steroid | any in the past year |
| Activity limitation | any |

The stepped approach (principles rather than one country''s exact wording):

| Step | Treatment |
|---|---|
| 1 | low-dose inhaled corticosteroid, with a reliever (increasingly a combined steroid and formoterol reliever) |
| 2 | add a long-acting beta agonist as a combination inhaler |
| 3 | increase the steroid dose, or add a leukotriene receptor antagonist or long-acting muscarinic antagonist |
| 4 | specialist referral; biologics for severe eosinophilic or allergic asthma (omalizumab, mepolizumab, dupilumab) |

> **Key point:** Check inhaler technique and adherence before escalating any step. Poor technique and non-adherence explain more apparent treatment failure than true drug resistance.

## Important adverse effects

Inhaled steroids cause oral candidiasis and dysphonia (rinse the mouth, use a spacer) and at high dose adrenal suppression and growth effects in children. Beta agonists cause tremor, tachycardia and hypokalaemia at high dose. Theophylline has a narrow therapeutic index with arrhythmia and seizures.', '{"0": "Increasing the reliever masks worsening inflammation and is a recognised path to a fatal attack; rising reliever use is a signal to add or increase anti-inflammatory treatment.\n\n**Would be correct if** the question had asked what patients mistakenly do and why it is dangerous.", "1": "A long-acting beta agonist alone increases asthma mortality and must never be prescribed without an inhaled corticosteroid.\n\n**Would be correct if** the diagnosis had been COPD, where a long-acting bronchodilator alone is appropriate first-line treatment.", "2": "Theophylline is a late-step option with a narrow therapeutic index, many interactions and significant toxicity; it is not the next step.\n\n**Would be correct if** the patient had reached specialist care with poor control despite high-dose combination therapy.", "4": "Montelukast is an add-on, not a replacement for a reliever, and no patient with asthma should be left without a reliever inhaler.\n\n**Would be correct if** the question had asked about an add-on for exercise-induced or aspirin-sensitive asthma alongside an inhaled steroid."}'),
  ('PHA-0090', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Autacoids: histamine and serotonin', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with a midgut carcinoid tumour has flushing, diarrhoea and wheeze. Which drug controls the symptoms by inhibiting release of the mediators?', '["Ondansetron, a 5HT3 antagonist, which blocks all carcinoid symptoms", "Chlorphenamine, an H1 antagonist", "Aspirin, which blocks serotonin synthesis", "Metoclopramide, which blocks peripheral serotonin receptors", "Octreotide, a somatostatin analogue"]', 0, 4, '## Carcinoid syndrome and its control

Midgut carcinoid tumours secrete serotonin along with kinins, prostaglandins and tachykinins. Hepatic metastases allow mediators to bypass first-pass degradation, producing the syndrome.

```flow
Octreotide (somatostatin analogue)
   -> binds somatostatin receptors on the tumour cells
   -> INHIBITS RELEASE of serotonin and the other mediators
   -> flushing, diarrhoea and wheeze all improve
   (also used for acromegaly, variceal bleeding, VIPoma, fistulae)
```

| Carcinoid feature | Mediator |
|---|---|
| Flushing | kinins, tachykinins, histamine |
| Diarrhoea | serotonin |
| Bronchospasm | serotonin, kinins, histamine |
| Right-sided valve fibrosis (tricuspid, pulmonary) | serotonin reaching the right heart before pulmonary degradation |
| Pellagra-like skin changes | tryptophan diverted to serotonin, so less niacin is made |

> **Key point:** Carcinoid crisis, precipitated by anaesthesia, surgery or tumour handling, causes profound hypotension and bronchospasm and is treated with intravenous octreotide. Octreotide cover is given before any procedure in a patient with carcinoid syndrome.

## Diagnosis

Urinary 5-hydroxyindoleacetic acid (5-HIAA), the serotonin metabolite, plus chromogranin A and imaging. The left side of the heart is spared because the lungs degrade serotonin, unless there is a right-to-left shunt or a bronchial carcinoid.', '{"0": "Ondansetron helps carcinoid diarrhoea by blocking 5HT3 receptors but does not reduce mediator release, so flushing and bronchospasm persist.\n\n**Would be correct if** the question had asked about controlling diarrhoea alone as a symptomatic measure.", "1": "An H1 antagonist may help flushing a little, particularly with foregut tumours that release histamine, but it does not address serotonin release or the bronchospasm.\n\n**Would be correct if** the tumour had been a foregut carcinoid with predominantly histamine-mediated symptoms, where an H1 and H2 blocker combination is used.", "2": "Aspirin inhibits cyclo-oxygenase and has no effect on serotonin synthesis, which proceeds from tryptophan via tryptophan hydroxylase.\n\n**Would be correct if** the question had asked about the drug telotristat, which does inhibit tryptophan hydroxylase and reduces serotonin production.", "3": "Metoclopramide is a dopamine antagonist and 5HT4 agonist that increases gut motility and would worsen the diarrhoea.\n\n**Would be correct if** the patient had had gastroparesis or chemotherapy-induced nausea."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0091', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Immunosuppressants', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A renal transplant patient on ciclosporin develops a rising creatinine, hypertension, gum hypertrophy and hirsutism. Which mechanism underlies the drug''s nephrotoxicity, and what distinguishes it from acute rejection?', '["Direct glomerular immune complex deposition, indistinguishable from rejection", "Acute tubular necrosis from crystal precipitation, diagnosed by urine microscopy alone", "Afferent arteriolar vasoconstriction causing a reversible fall in GFR; a high ciclosporin level favours toxicity whereas rejection shows cellular infiltrate on biopsy", "Interstitial nephritis with eosinophilia, which is the same process as rejection", "Post-renal obstruction from ureteric fibrosis, seen on blood tests"]', 2, 2, '## Calcineurin inhibitor nephrotoxicity

```flow
Ciclosporin (and tacrolimus)
   -> bind cyclophilin / FKBP
   -> inhibit calcineurin
   -> less IL-2 transcription -> T cell proliferation blocked (therapeutic)
   -> ALSO increase endothelin and reduce nitric oxide and prostacyclin
   -> AFFERENT arteriolar vasoconstriction
   -> reversible fall in GFR (acute, dose dependent)
   -> chronic exposure -> striped interstitial fibrosis (irreversible)
```

| Feature | Ciclosporin toxicity | Acute rejection |
|---|---|---|
| Drug level | high | therapeutic or low |
| Graft tenderness and fever | absent | may be present |
| Response to dose reduction | creatinine improves | no change |
| Biopsy | arteriolar hyalinosis, striped fibrosis, isometric vacuolisation | lymphocytic tubulitis, endarteritis |

| Ciclosporin adverse effect | Note |
|---|---|
| Nephrotoxicity | dose dependent |
| Hypertension | very common |
| Gum hypertrophy | characteristic (also with phenytoin and nifedipine) |
| Hirsutism | characteristic (contrast tacrolimus, which causes alopecia) |
| Tremor and neurotoxicity | - |
| Hyperkalaemia, hypomagnesaemia, hyperuricaemia and gout | - |
| Hyperlipidaemia | - |

> **Key point:** Comparing the two calcineurin inhibitors is a standard question: ciclosporin causes gum hypertrophy and hirsutism, while tacrolimus causes more diabetes, alopecia and neurotoxicity. Both are nephrotoxic and both are CYP3A4 substrates, so levels soar with azoles, macrolides and diltiazem and collapse with rifampicin.

## The other immunosuppressant classes

Mycophenolate (inosine monophosphate dehydrogenase inhibition; diarrhoea, myelosuppression, teratogenic), azathioprine (purine synthesis; TPMT, allopurinol interaction), sirolimus (mTOR; mouth ulcers, poor wound healing, pneumonitis), and corticosteroids.', '{"0": "Ciclosporin toxicity is haemodynamic and dose related rather than immune complex mediated, and the two conditions are distinguishable by level, response to dose reduction and biopsy appearance.\n\n**Would be correct if** the diagnosis had been a glomerulonephritis with immune complex deposition, such as post-infectious or lupus nephritis.", "1": "Crystal nephropathy is caused by aciclovir, sulphonamides, methotrexate and indinavir, and urine microscopy alone cannot distinguish toxicity from rejection.\n\n**Would be correct if** the patient had received high-dose intravenous aciclovir for suspected herpes encephalitis without hydration.", "3": "Interstitial nephritis with eosinophilia is caused by penicillins, NSAIDs, proton pump inhibitors and rifampicin, and it is a quite different process from allograft rejection.\n\n**Would be correct if** the patient had had fever, rash, eosinophilia and sterile pyuria on one of those drugs.", "4": "Ureteric obstruction is a surgical complication of transplantation diagnosed by ultrasound, not by blood tests, and it does not explain gum hypertrophy or hirsutism.\n\n**Would be correct if** ultrasound had shown hydronephrosis of the graft."}'),
  ('PHA-0092', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Opioid and non-opioid analgesia', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which principle governs the analgesic ladder in cancer pain, and what must always accompany a strong opioid?', '["Start with the strongest opioid available and reduce as the pain settles", "Use only one drug at a time, never combining classes", "Avoid paracetamol once an opioid is started, as it adds nothing", "Avoid laxatives, because constipation resolves with tolerance", "Non-opioid, then weak opioid, then strong opioid, with adjuvants at every step; a laxative is always co-prescribed and an antiemetic made available"]', 0, 4, '## The WHO analgesic ladder

```flow
Step 1: non-opioid (paracetamol, NSAID) +/- adjuvant
Step 2: weak opioid (codeine, tramadol) + non-opioid +/- adjuvant
Step 3: strong opioid (morphine, oxycodone, fentanyl) + non-opioid +/- adjuvant
   by the MOUTH, by the CLOCK, by the LADDER, for the INDIVIDUAL
   regular background dose + as-needed breakthrough dose (about 1/6 of the 24 h total)
```

| Adjuvant | Pain type |
|---|---|
| Amitriptyline, duloxetine, gabapentin, pregabalin | neuropathic |
| Dexamethasone | nerve or cord compression, raised intracranial pressure, liver capsule pain |
| Bisphosphonate, radiotherapy | bone metastases |
| Hyoscine butylbromide | colic |

Opioid adverse effects and tolerance:

| Effect | Tolerance develops? |
|---|---|
| Nausea and vomiting | yes, within days: give an antiemetic as needed |
| Drowsiness | yes, within days |
| Respiratory depression | yes |
| CONSTIPATION | NO: a regular laxative is mandatory for as long as the opioid continues |
| Miosis | no |

> **Key point:** Tolerance develops to almost every opioid effect except constipation and pupillary constriction. A regular stimulant laxative with a softener (senna plus a macrogol) is prescribed with every strong opioid, not waited for.

## Breakthrough and conversion

Oral morphine to subcutaneous morphine is divided by 2; oral morphine to oral oxycodone is divided by about 1.5 to 2. Doses are reduced on rotation because cross-tolerance is incomplete.', '{"0": "Starting at the top loses the opportunity to control pain with safer agents and can cause avoidable sedation and respiratory depression, though rapid escalation is appropriate in severe pain.\n\n**Would be correct if** the patient had had severe uncontrolled pain, where moving quickly to a strong opioid is correct, but the ladder''s structure and adjuvants still apply.", "1": "Combining a non-opioid with an opioid is deliberately opioid-sparing and improves analgesia; multimodal analgesia is the modern standard.\n\n**Would be correct if** the question had concerned combining two drugs of the SAME class, such as two NSAIDs, which is harmful.", "2": "Paracetamol is continued alongside opioids because it is opioid-sparing and allows a lower opioid dose.\n\n**Would be correct if** the patient had had severe hepatic failure, where paracetamol dosing needs careful reduction.", "3": "Tolerance does not develop to opioid constipation, which is the single most predictable adverse effect and must be treated prophylactically.\n\n**Would be correct if** the effect had been nausea or drowsiness, to which tolerance does develop within days."}'),
  ('PHA-0093', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Drugs for osteoporosis', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A woman starting an oral bisphosphonate is counselled on administration. Which instruction is essential, and what is the mechanism of the drug?', '["Take it with milk to improve absorption, as it works by increasing calcium intake", "Take it at bedtime lying flat, since it stimulates osteoblasts overnight", "Take it on an empty stomach with plain water, sitting or standing upright for 30 minutes; it is taken up by osteoclasts and induces their apoptosis", "Take it with food to avoid nausea; it works by blocking parathyroid hormone receptors", "Take it with calcium tablets at the same time, since the two act together"]', 2, 2, '## Administration and mechanism

```flow
Bisphosphonate binds hydroxyapatite in bone
   -> ingested by osteoclasts during resorption
   -> inhibits farnesyl pyrophosphate synthase
   -> loss of cytoskeletal function
   -> OSTEOCLAST APOPTOSIS
   -> bone resorption falls, bone mineral density rises
```

| Instruction | Reason |
|---|---|
| Empty stomach, 30 min before food | oral bioavailability is under 1% and is abolished by food |
| Plain water only | calcium, milk, antacids, iron and coffee chelate the drug |
| Remain upright 30 min | prevents oesophageal retention, ulceration and stricture |
| Take with adequate calcium and vitamin D, but at a different time | correct deficiency without blocking absorption |
| Dental check before starting | reduces osteonecrosis of the jaw risk |

| Adverse effect | Note |
|---|---|
| Oesophagitis and oesophageal ulceration | the reason for the upright rule; avoid in achalasia or stricture |
| Hypocalcaemia | correct vitamin D deficiency first |
| Osteonecrosis of the jaw | rare orally, more with intravenous use in malignancy |
| Atypical femoral fracture | with long-term use; consider a drug holiday after 5 years |
| Acute phase reaction | flu-like symptoms after intravenous zoledronate |
| Renal impairment | avoid below eGFR about 30 to 35 |

> **Key point:** The 30-minute upright rule and plain water are the examinable practical points, and they follow directly from the drug''s dismal oral bioavailability and its local corrosive effect on the oesophagus.

## Other osteoporosis drugs

Denosumab (RANK ligand monoclonal antibody; rebound fractures if stopped abruptly, so never discontinue without a plan), teriparatide (intermittent PTH analogue, anabolic), romosozumab (sclerostin antibody), and raloxifene (SERM; reduces vertebral fracture and breast cancer risk but increases venous thromboembolism).', '{"0": "Milk and other calcium-containing foods chelate bisphosphonates and abolish their already minimal absorption; the drug does not work by supplying calcium.\n\n**Would be correct if** the drug had been a calcium supplement, which is indeed better absorbed with food.", "1": "Lying flat is exactly what causes oesophageal ulceration, and bisphosphonates act on osteoclasts rather than stimulating osteoblasts.\n\n**Would be correct if** the drug had been teriparatide, which is anabolic, although it is injected and carries no such positional rule.", "3": "Food prevents absorption, and bisphosphonates do not act at the parathyroid hormone receptor.\n\n**Would be correct if** the drug had been cinacalcet, which acts on the calcium-sensing receptor in hyperparathyroidism.", "4": "Calcium taken at the same time chelates the drug; supplements are given but at a separate time of day.\n\n**Would be correct if** the question had asked whether calcium and vitamin D are needed at all, which they are, just not simultaneously."}'),
  ('PHA-0094', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'NSAID adverse effects', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with nasal polyps and asthma takes aspirin for a headache and develops severe bronchospasm and facial flushing. Which mechanism explains this reaction?', '["Cyclo-oxygenase inhibition shunts arachidonic acid down the lipoxygenase pathway, overproducing cysteinyl leukotrienes", "An IgE-mediated allergic reaction to the aspirin molecule", "Direct histamine release from mast cells by the aspirin molecule", "Inhibition of leukotriene synthesis, leaving prostaglandins unopposed", "Accumulation of bradykinin as a result of ACE inhibition"]', 0, 0, '## Aspirin-exacerbated respiratory disease

```flow
Arachidonic acid has two routes:
   cyclo-oxygenase -> prostaglandins and thromboxane
   5-lipoxygenase  -> LEUKOTRIENES (LTC4, LTD4, LTE4)

Aspirin blocks cyclo-oxygenase
   -> arachidonic acid is SHUNTED to 5-lipoxygenase
   -> cysteinyl leukotrienes surge
   -> bronchoconstriction, mucus, vasodilatation and flushing
   -> severe asthma attack within minutes to hours
```

| Samter triad | Component |
|---|---|
| 1 | asthma |
| 2 | nasal polyps and chronic rhinosinusitis |
| 3 | aspirin or NSAID sensitivity |

| Management | Detail |
|---|---|
| Avoid all non-selective NSAIDs | cross-reactivity is pharmacological, so it applies to the whole class |
| Paracetamol | usually tolerated at standard dose |
| Selective COX-2 inhibitors | often tolerated, introduced with caution under supervision |
| Leukotriene receptor antagonists (montelukast) | particularly helpful in this phenotype |
| Aspirin desensitisation | specialist option |

> **Key point:** This reaction is pharmacological, not allergic, so it cross-reacts across every non-selective NSAID regardless of chemical structure, and skin or IgE testing is useless. That distinction is the examinable point.

## Comparing the reaction types

True IgE-mediated NSAID allergy is drug-specific and gives urticaria, angio-oedema or anaphylaxis; the pharmacological reaction described here affects the whole class.', '{"1": "An IgE reaction would be specific to one drug rather than cross-reacting across all non-selective NSAIDs, and the triad of asthma and polyps points firmly to the pharmacological mechanism.\n\n**Would be correct if** the patient had had urticaria and angio-oedema with one particular NSAID and tolerated others.", "2": "Direct mast cell degranulation occurs with vancomycin (red man syndrome), opioids and radiocontrast, but it would not explain the association with polyps and asthma or the class-wide cross-reactivity.\n\n**Would be correct if** the drug had been vancomycin infused rapidly, giving flushing and an itchy rash.", "3": "This reverses the mechanism: aspirin blocks cyclo-oxygenase, so prostaglandins fall and leukotrienes rise.\n\n**Would be correct if** the drug had been zileuton or montelukast, which do act against the leukotriene pathway and actually help this condition.", "4": "Bradykinin accumulation explains ACE inhibitor cough and angio-oedema; aspirin does not inhibit ACE.\n\n**Would be correct if** the patient had been on ramipril and had developed a dry cough or tongue swelling."}'),
  ('PHA-0095', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Antigout drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with an acute gout attack and chronic kidney disease (eGFR 28 mL/min) on warfarin needs treatment. Which option is most appropriate?', '["A full-dose NSAID such as naproxen for seven days", "Standard-dose colchicine for one week", "Starting allopurinol immediately at full dose", "An oral corticosteroid such as prednisolone, or an intra-articular steroid injection", "Aspirin at anti-inflammatory doses"]', 3, 3, '## Choosing by comorbidity

```flow
Acute gout: three options, chosen by what the patient can tolerate
   NSAID      -> avoid in CKD, heart failure, ulcer, on warfarin
   Colchicine -> dose REDUCE in CKD; diarrhoea is dose limiting;
                 avoid with clarithromycin, ciclosporin, statins (myopathy)
   STEROID    -> oral prednisolone or intra-articular injection
                 -> safest here: no renal, bleeding or interaction problem
                 -> watch glucose in diabetes
```

| Comorbidity | Preferred acute treatment |
|---|---|
| Chronic kidney disease | corticosteroid |
| On anticoagulant | corticosteroid |
| Peptic ulcer disease | corticosteroid or colchicine |
| Heart failure | corticosteroid or colchicine |
| Single joint, uncertain diagnosis | aspirate to exclude septic arthritis, then intra-articular steroid |
| Diabetes, poorly controlled | colchicine (reduced dose if renal impairment) |

> **Key point:** Never start or stop urate-lowering therapy during an acute attack: a change in urate level can prolong or precipitate the flare. Allopurinol is begun about two weeks after the attack settles, titrated to a urate target, with colchicine or NSAID cover for up to six months.

## Avoid aspirin

Low-dose aspirin raises serum urate by reducing tubular secretion and can precipitate gout, while anti-inflammatory doses carry significant bleeding and renal risk. Thiazides, loop diuretics, ciclosporin and pyrazinamide also raise urate.', '{"0": "A full-dose NSAID with an eGFR of 28 risks acute kidney injury, and with warfarin it markedly increases gastrointestinal bleeding risk.\n\n**Would be correct if** the patient had had normal renal function, no anticoagulant and no ulcer history.", "1": "Colchicine must be dose reduced in renal impairment because it accumulates and causes severe diarrhoea, myopathy and marrow suppression; standard dosing here would be hazardous.\n\n**Would be correct if** renal function had been normal, where a low-dose colchicine regimen is a good choice.", "2": "Starting allopurinol during an acute attack can prolong or worsen it, and in renal impairment the starting dose must be low and titrated slowly.\n\n**Would be correct if** the attack had resolved two weeks earlier and prophylactic cover had been in place.", "4": "Aspirin raises urate, worsens gout, and at anti-inflammatory doses is dangerous with warfarin and in renal impairment.\n\n**Would be correct if** the question had asked which drug to avoid in gout, where aspirin is a correct answer."}'),
  ('PHA-0096', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Local inflammation and eicosanoids', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A premature neonate has a patent ductus arteriosus with heart failure. Which drug promotes closure, and which drug would be used instead if the duct needed to stay open in a different lesion?', '["Indomethacin or ibuprofen closes the duct by inhibiting prostaglandin synthesis; prostaglandin E1 (alprostadil) keeps it open in duct-dependent lesions", "Prostaglandin E1 closes the duct; indomethacin keeps it open", "Adrenaline closes the duct; atropine keeps it open", "Paracetamol keeps the duct open; aspirin closes it", "Oxygen closes the duct and nitric oxide keeps it open, with no drug needed"]', 0, 0, '## Prostaglandins and the ductus

```flow
Fetal life
   placental PGE2 keeps the ductus arteriosus OPEN
Birth
   placenta removed + rising oxygen
   -> prostaglandin falls -> duct closes

Persistent patency with heart failure
   -> INDOMETHACIN or IBUPROFEN (COX inhibitor)
   -> prostaglandin synthesis blocked -> duct constricts and closes

Duct-dependent lesion (transposition, pulmonary atresia,
critical coarctation, tricuspid atresia)
   -> ALPROSTADIL (PGE1) infusion
   -> duct kept OPEN, maintaining mixing or systemic flow
   -> until surgery
```

| Drug | Effect on duct | Adverse effects |
|---|---|---|
| Indomethacin | closes | renal impairment, necrotising enterocolitis, platelet dysfunction and bleeding |
| Ibuprofen | closes | fewer renal effects than indomethacin |
| Paracetamol | closes (increasingly used) | better tolerated |
| Alprostadil (PGE1) | keeps open | apnoea (ventilation may be needed), fever, hypotension, flushing |

> **Key point:** This pair is a reliable examination question because it shows one physiological mediator used in both directions. An infant with a duct-dependent lesion who becomes cyanosed or shocked as the duct closes needs prostaglandin, not oxygen alone, and apnoea must be anticipated.

## Why maternal NSAIDs matter

NSAIDs taken in the third trimester can close the fetal ductus arteriosus prematurely, causing pulmonary hypertension, which is why they are avoided in late pregnancy.', '{"1": "This reverses both drugs. Prostaglandin keeps the duct open and a cyclo-oxygenase inhibitor closes it.\n\n**Would be correct if** the question had asked which drug maintains ductal patency, where prostaglandin E1 is the answer.", "2": "Neither adrenaline nor atropine has a specific action on the ductus arteriosus.\n\n**Would be correct if** the question had concerned resuscitation drugs or bradycardia.", "3": "Paracetamol actually promotes closure and is an emerging alternative to indomethacin; aspirin is not used for this purpose in neonates and risks Reye syndrome.\n\n**Would be correct if** the question had asked which closure agent is best tolerated, where paracetamol is a reasonable answer.", "4": "Oxygen does contribute to physiological closure, but an established symptomatic patent duct needs pharmacological or surgical treatment, and nitric oxide is used for pulmonary hypertension rather than to maintain ductal patency.\n\n**Would be correct if** the question had asked about the physiological stimulus to normal closure at birth."}'),
  ('PHA-0097', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Drugs and peptic ulcer disease', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with a bleeding duodenal ulcer and Helicobacter pylori infection needs eradication therapy. Which regimen and mechanism combination is correct?', '["An H2 antagonist with one antibiotic for 3 days, acting on the proton pump directly", "A proton pump inhibitor alone, since acid suppression eradicates the organism", "A proton pump inhibitor with two antibiotics for 7 to 14 days; the proton pump inhibitor irreversibly blocks the gastric H+/K+ ATPase", "Two antibiotics without acid suppression, since acid does not affect antibiotic activity", "Sucralfate alone, which eradicates the organism by coating the mucosa"]', 2, 2, '## Why triple therapy

```flow
Proton pump inhibitor
   -> accumulates in the acidic canaliculus of the parietal cell
   -> activated to a sulphenamide
   -> binds the H+/K+ ATPase IRREVERSIBLY
   -> acid output falls until new pumps are synthesised (so once daily works)
   -> raises gastric pH, which:
      - allows the ulcer to heal
      - improves antibiotic stability and activity
      - makes H pylori metabolically active and so susceptible
Plus two antibiotics (commonly amoxicillin + clarithromycin, or metronidazole)
   -> single antibiotics fail because resistance emerges rapidly
```

| Agent | Mechanism |
|---|---|
| Omeprazole, lansoprazole, esomeprazole | irreversible H+/K+ ATPase inhibition |
| Ranitidine, famotidine | reversible H2 receptor blockade; weaker, tolerance develops |
| Misoprostol | PGE1 analogue; mucosal protection; contraindicated in pregnancy |
| Sucralfate | physical barrier over the ulcer base; needs acid to polymerise |
| Bismuth | mucosal protection plus direct activity against H pylori (quadruple therapy) |

> **Key point:** Proton pump inhibitors must be stopped for 2 weeks before urea breath testing or stool antigen testing, because they suppress the organism and cause false negatives. Eradication is confirmed at least 4 weeks after finishing treatment.

## Proton pump inhibitor harms

Hypomagnesaemia, hyponatraemia, Clostridioides difficile and other enteric infection, community-acquired pneumonia, interstitial nephritis, vitamin B12 and iron malabsorption, fracture risk with long use, and reduced clopidogrel activation (omeprazole and esomeprazole are the worst; pantoprazole is preferred).', '{"0": "H2 antagonists block the histamine receptor, not the pump, a 3-day course is far too short, and single-antibiotic regimens fail.\n\n**Would be correct if** the question had asked how ranitidine reduces acid, which is by reversible H2 blockade.", "1": "Acid suppression alone heals the ulcer but does not eradicate the organism, so the ulcer recurs once the drug stops.\n\n**Would be correct if** the ulcer had been NSAID related with no H pylori infection.", "3": "Gastric acid degrades several of the antibiotics used and keeps the organism in a less susceptible state, so acid suppression substantially raises eradication rates.\n\n**Would be correct if** the infection had been at a site where pH was irrelevant.", "4": "Sucralfate forms a protective barrier and has no eradication activity; it also needs an acid environment to work, so it is not combined with a proton pump inhibitor.\n\n**Would be correct if** the question had asked about stress ulcer prophylaxis in a setting where sucralfate is used."}'),
  ('PHA-0098', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Anti-inflammatory drugs in children', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A child of 6 with influenza and fever is brought to the clinic. Which antipyretic must be avoided, and what is the specific risk?', '["Aspirin, because of the risk of Reye syndrome with encephalopathy and fatty liver", "Paracetamol, because children cannot metabolise it", "Ibuprofen, because it is contraindicated under 12 years", "All antipyretics, because fever must never be treated in children", "Paracetamol in combination with ibuprofen, which is always contraindicated"]', 0, 0, '## Reye syndrome

```flow
Aspirin in a child with a viral illness
 (influenza, varicella in particular)
   -> mitochondrial injury in hepatocytes
   -> impaired fatty acid beta oxidation and urea cycle
   -> acute non-inflammatory encephalopathy
      vomiting, irritability, confusion, seizures, coma
   -> MICROVESICULAR FATTY LIVER
   -> hyperammonaemia, raised transaminases, hypoglycaemia
   -> bilirubin usually NORMAL (distinguishing it from hepatitis)
   -> mortality high
```

| Rule | Detail |
|---|---|
| Aspirin is avoided under 16 years | except for specific indications |
| Permitted exceptions | Kawasaki disease, and antiplatelet use after cardiac surgery or in thrombotic disease, under specialist care |
| Safe antipyretics in children | paracetamol and ibuprofen |

> **Key point:** Aspirin''s avoidance in children is one of the clearest and most examined prescribing rules in paediatrics, and Kawasaki disease is the classic exception where aspirin is deliberately used despite the age.

## Fever management

Antipyretics are given for distress rather than to reduce the number itself. Paracetamol and ibuprofen may be alternated if one alone does not settle the child''s distress; ibuprofen is avoided in dehydration, chickenpox (risk of necrotising soft tissue infection) and renal impairment.', '{"1": "Children metabolise paracetamol well, in fact with relatively more sulphation, and paracetamol is a first-line antipyretic in childhood.\n\n**Would be correct if** the child had had a significant paracetamol overdose, where weight-based toxicity thresholds apply.", "2": "Ibuprofen is licensed and widely used in children from 3 months of age; it is avoided in dehydration, chickenpox and renal impairment rather than barred by age.\n\n**Would be correct if** the child had had chickenpox, where NSAIDs are avoided because of necrotising soft tissue infection risk.", "3": "Fever itself is not harmful at these levels, but antipyretics are appropriate when the child is distressed or not drinking; withholding all treatment is not the correct advice.\n\n**Would be correct if** the question had asked whether fever must be treated to prevent febrile convulsions, where antipyretics do not in fact prevent them.", "4": "Paracetamol and ibuprofen may be used together or alternated when a child remains distressed; the combination is not contraindicated.\n\n**Would be correct if** the question had concerned combining two NSAIDs, which is harmful."}'),
  ('PHA-0099', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Antirheumatic drug monitoring', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on hydroxychloroquine for systemic lupus erythematosus attends for annual review. Which screening is specifically required, and what dose rule reduces the risk?', '["Annual chest radiography for pulmonary fibrosis", "Annual thyroid function testing for hypothyroidism", "Annual renal biopsy to detect drug-induced nephropathy", "Annual audiometry for ototoxicity, which is the main risk", "Retinal screening for maculopathy, with the dose kept at or below about 5 mg/kg of actual body weight daily"]', 0, 4, '## Hydroxychloroquine retinopathy

```flow
Hydroxychloroquine binds melanin in the retinal pigment epithelium
   -> cumulative dose dependent damage
   -> bull''s eye maculopathy
   -> paracentral scotoma -> central vision loss
   -> IRREVERSIBLE and can progress after stopping
   => baseline eye assessment, then annual screening after 5 years
      (earlier with renal impairment, high dose, tamoxifen, or pre-existing maculopathy)
```

| Risk factor | Detail |
|---|---|
| Daily dose above 5 mg/kg actual body weight | strongest modifiable factor |
| Duration over 5 years | cumulative |
| Chronic kidney disease | reduced clearance |
| Concurrent tamoxifen | additive retinal risk |
| Pre-existing macular disease | - |

| Hydroxychloroquine benefits in lupus | Why it is continued |
|---|---|
| Reduces flares and organ damage | - |
| Improves survival | - |
| Safe in pregnancy and breastfeeding | continued throughout |
| Reduces thrombosis in antiphospholipid syndrome | - |

> **Key point:** Hydroxychloroquine is one of the few disease-modifying drugs that is continued in pregnancy, and stopping it causes lupus flares. Screening is by optical coherence tomography and visual field testing, not by simple visual acuity.

## Other adverse effects

Nausea and diarrhoea, skin pigmentation and rash, rarely a myopathy or cardiomyopathy with QT prolongation, and haemolysis in G6PD deficiency at higher doses.', '{"0": "Pulmonary fibrosis monitoring belongs to methotrexate (pneumonitis) and amiodarone, not hydroxychloroquine.\n\n**Would be correct if** the drug had been methotrexate or amiodarone with new breathlessness.", "1": "Thyroid monitoring is required for amiodarone and lithium; hydroxychloroquine does not affect the thyroid.\n\n**Would be correct if** the drug had been amiodarone or lithium.", "2": "Hydroxychloroquine is not nephrotoxic, and renal biopsy in lupus is performed to assess lupus nephritis, not drug toxicity.\n\n**Would be correct if** the patient had developed proteinuria and an active urinary sediment suggesting lupus nephritis.", "3": "Ototoxicity is associated with aminoglycosides, loop diuretics, cisplatin and quinine, and although chloroquine can cause tinnitus, the mandated screening for hydroxychloroquine is retinal.\n\n**Would be correct if** the drug had been gentamicin or cisplatin."}'),
  ('PHA-0100', 'Pharmacology', 'Autacoids and anti-inflammatory drugs', 'Anaphylaxis and drug allergy', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient reports that penicillin gave them a mild non-urticarial rash on day 7 of a course as a child. Which conclusion is correct?', '["All beta-lactams must be avoided for life, with no further assessment", "Most such histories do not represent true immediate allergy, so cephalosporins and penicillins can usually be used after proper assessment", "The patient should be rechallenged immediately with intravenous penicillin to test the history", "The history indicates a type I IgE-mediated reaction requiring adrenaline on hand", "Carbapenems are the only safe antibiotic class in such patients"]', 1, 1, '## Sorting out the label

```flow
Immediate (type I, IgE) reaction
   -> within 1 hour
   -> urticaria, angio-oedema, wheeze, hypotension
   -> genuine risk of anaphylaxis on re-exposure
Delayed, non-urticarial maculopapular rash on day 5 to 10
   -> usually a benign T cell mediated or viral-interaction rash
   -> very low risk of anaphylaxis
   -> most of these patients tolerate penicillins
```

| Feature suggesting TRUE serious allergy | Feature suggesting a benign or mislabelled history |
|---|---|
| Within an hour of the dose | days into the course |
| Urticaria, angio-oedema, wheeze, hypotension | flat maculopapular rash |
| Needed adrenaline or admission | settled on its own |
| Severe cutaneous reaction (SJS/TEN, DRESS) — a true bar | childhood rash during a viral illness |

| Why the label matters | Consequence |
|---|---|
| Unnecessary avoidance | broader, more toxic, less effective antibiotics |
| Outcomes | more C difficile, MRSA, surgical site infection, longer stay |
| Cross-reactivity with cephalosporins | far lower than the old "10%" teaching, around 1 to 2%, and lowest with cephalosporins of dissimilar side chains |

> **Key point:** A penicillin allergy label carried from childhood should be reassessed rather than accepted for life. True severe cutaneous adverse reactions (Stevens-Johnson syndrome, toxic epidermal necrolysis, DRESS) are an absolute and permanent bar to rechallenge, and those must be distinguished from a benign rash.

## Who assesses it

Allergy or immunology services use skin prick and intradermal testing and, where appropriate, a supervised oral challenge; the history alone often settles low-risk cases.', '{"0": "Lifelong avoidance of all beta-lactams on the basis of an unassessed childhood rash leads to worse outcomes with broader antibiotics; reassessment is the correct approach.\n\n**Would be correct if** the reaction had been Stevens-Johnson syndrome, toxic epidermal necrolysis or DRESS, which do permanently bar the drug.", "2": "Rechallenge is never done casually or intravenously; where a challenge is indicated it is oral, supervised and in a setting equipped to treat anaphylaxis.\n\n**Would be correct if** a specialist service had assessed the patient as low risk and conducted a graded oral challenge.", "3": "A delayed non-urticarial rash is not an IgE-mediated reaction; type I reactions occur within an hour with urticaria, wheeze or hypotension.\n\n**Would be correct if** the childhood reaction had been facial swelling and wheeze within minutes of the first dose.", "4": "Carbapenems have very low cross-reactivity and are useful in genuine severe penicillin allergy, but they are not the only option, and reserving them unnecessarily drives resistance.\n\n**Would be correct if** the patient had had confirmed severe immediate penicillin allergy and needed broad-spectrum cover."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pharmacology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHA-0081' AND 'PHA-0100';

INSERT INTO question_counters (prefix, n) VALUES ('PHA', 100) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 100);
