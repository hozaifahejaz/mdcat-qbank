-- PGET Paper I and FCPS Part 1: Community Medicine, Epidemiology, 20 questions (CMD-0041 to CMD-0060).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0041', 'Community Medicine', 'Epidemiology', 'Measures of association', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In a cohort study, 240 of 1,200 smokers and 60 of 1,200 non-smokers develop a disease over ten years. What is the relative risk, and what is the attributable risk per cent among the exposed?', '["Relative risk 4; attributable risk per cent 25%", "Relative risk 0.25; attributable risk per cent 75%", "Relative risk 4; attributable risk per cent 75%", "Relative risk 3; attributable risk per cent 15%", "Relative risk 4; attributable risk per cent 15%"]', 2, 2, '## The arithmetic

| | Disease | No disease | Total | Incidence |
|---|---|---|---|---|
| Smokers | 240 | 960 | 1,200 | 240/1,200 = 0.20 |
| Non-smokers | 60 | 1,140 | 1,200 | 60/1,200 = 0.05 |

**Relative risk** = 0.20 / 0.05 = **4**

**Attributable risk** (risk difference) = 0.20 - 0.05 = 0.15, i.e. 15 excess cases per 100 smokers over ten years.

**Attributable risk per cent** among the exposed = (RR - 1)/RR x 100 = (4-1)/4 x 100 = **75%**, which is the same as 0.15/0.20 x 100.

## What each number answers

| Measure | Question it answers |
|---|---|
| Relative risk 4 | smokers are four times as likely to get the disease: **strength of association** |
| Attributable risk 0.15 | 15 extra cases per 100 exposed: **public health impact in the exposed** |
| Attributable risk per cent 75% | three-quarters of the disease in smokers is due to smoking: **share preventable by removing exposure in the exposed** |
| Population attributable risk | excess in the whole population, which also depends on how common smoking is |

```flow
RR tells you how strong the link is
-> AR tells you how much disease it adds
-> AR% tells you how much you could prevent in the exposed
-> PAR% tells you how much you could prevent in the whole population
```

> Key point: a large relative risk with a rare exposure may matter little to the population, while a modest relative risk with a very common exposure matters enormously. That is why population attributable risk, which weights by exposure prevalence, drives policy.', '{"0": "The relative risk of 4 is right, but 25% is the reciprocal error. 1/RR = 0.25 is the proportion of disease in the exposed **not** attributable to the exposure, so 75% is attributable.\n\n**Would be correct if** the question had asked what proportion of disease among smokers would still occur without smoking, which is the background fraction.", "1": "0.25 is the relative risk calculated upside down, dividing the unexposed incidence by the exposed. A relative risk below 1 would mean smoking was protective.\n\n**Would be correct if** the exposure genuinely reduced risk, as with a vaccine, where RR below 1 gives vaccine efficacy as (1 - RR) x 100.", "3": "Both figures are wrong. 0.20/0.05 is 4, not 3, and the attributable risk per cent is not the same as the attributable risk, which is 0.15 or 15 per 100 but expressed as a difference, not a percentage of the exposed risk.\n\n**Would be correct if** nothing: these numbers do not arise from this table.", "4": "The relative risk of 4 is right, but 15% confuses the attributable risk (the risk difference, 0.15) with the attributable risk per cent (75%). The two are different quantities with different meanings.\n\n**Would be correct if** the question had asked for the attributable risk expressed as excess cases per 100 exposed persons, which is 15."}'),
  ('CMD-0042', 'Community Medicine', 'Epidemiology', 'Study design', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Investigators want to study whether a rare congenital malformation, affecting about 1 in 8,000 births, is associated with a particular drug taken in early pregnancy. Which study design is most efficient, and what is its chief vulnerability?', '["Prospective cohort study; its chief vulnerability is loss to follow-up", "Randomised controlled trial; its chief vulnerability is lack of equipoise", "Cross-sectional survey; its chief vulnerability is the inability to distinguish incidence from prevalence", "Case-control study; its chief vulnerability is recall bias in reporting exposure during pregnancy", "Ecological study; its chief vulnerability is confounding by indication"]', 3, 3, '## Why case-control for a rare outcome

A cohort study would need to follow an enormous number of pregnancies to accumulate enough cases. At 1 in 8,000, detecting a doubling of risk would need hundreds of thousands of women. A case-control study starts with the cases, so it needs only as many mothers of affected infants as exist, plus suitable controls.

| Design | Best for | Gives |
|---|---|---|
| Case-control | rare **outcomes** | odds ratio |
| Cohort | rare **exposures**, multiple outcomes | relative risk, incidence |
| Cross-sectional | prevalence, correlates | prevalence ratio |
| RCT | efficacy of an intervention | causal effect |
| Ecological | population-level hypotheses | correlation only |

```flow
Rare malformation
-> identify all cases from a registry
-> select controls (unaffected births, matched)
-> ask both groups about first-trimester drug use
-> compare odds of exposure
```

## The vulnerability

Exposure is ascertained **after** the outcome is known. A mother of a malformed infant has searched her memory repeatedly for anything she took, while a mother of a healthy infant has not. This differential accuracy of recall is **recall bias**, and it biases the odds ratio away from 1.

| Bias | How it arises here | How to limit it |
|---|---|---|
| Recall bias | cases remember exposures more completely | use prescription records, not interviews |
| Selection bias | controls not from the same source population | hospital or registry controls from the same base |
| Interviewer bias | interviewer knows case status | blind the interviewer, structured instrument |

> Key point: the single best defence against recall bias in a pregnancy drug study is to take exposure from a pre-existing record, such as a dispensing database or antenatal notes written before the outcome was known.

## Why the odds ratio works here

When the outcome is rare, the odds ratio approximates the relative risk closely, which is why case-control studies of rare diseases can be interpreted as if they estimated risk ratios.', '{"0": "A prospective cohort would be valid but hopelessly inefficient for a 1 in 8,000 outcome, needing a vast sample and years of follow-up. Loss to follow-up is indeed its characteristic weakness, but the design itself is the wrong choice.\n\n**Would be correct if** the exposure were rare and the outcome common, or if a very large existing birth registry with recorded prescriptions were available, which is in effect a retrospective cohort.", "1": "Randomising pregnant women to a potentially teratogenic drug is unethical, so no trial can answer this question. Equipoise is exactly what is absent.\n\n**Would be correct if** the question concerned the efficacy of a treatment where genuine uncertainty existed and the risk of harm was not the outcome of interest.", "2": "A cross-sectional survey measures exposure and outcome at the same moment, so it cannot establish that the drug preceded the malformation, and it would need an enormous sample to capture any cases at all.\n\n**Would be correct if** the aim were to estimate the prevalence of the malformation or of drug use in pregnancy, rather than their association.", "4": "An ecological study comparing drug sales with malformation rates across districts could generate a hypothesis but is open to the ecological fallacy, since the women taking the drug are not known to be the mothers of the affected infants. Confounding by indication is a real problem in drug studies but is not the chief weakness of ecological designs.\n\n**Would be correct if** the question asked which design is most prone to the ecological fallacy."}'),
  ('CMD-0043', 'Community Medicine', 'Epidemiology', 'Screening', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A screening test for a condition with a prevalence of 5% has a sensitivity of 90% and a specificity of 90%. If the programme is extended to a low-risk population where prevalence is 0.5%, what happens to the test''s performance?', '["Sensitivity falls and specificity rises, so fewer cases are found", "Both sensitivity and specificity fall, because the test is less accurate in healthy people", "The positive predictive value stays the same because it depends only on the test", "The negative predictive value falls, so negative results become unreliable", "Sensitivity and specificity stay the same, but the positive predictive value falls sharply"]', 0, 4, '## Which properties depend on prevalence

| Property | Depends on prevalence? |
|---|---|
| Sensitivity | no: it is measured within the diseased |
| Specificity | no: it is measured within the non-diseased |
| Positive predictive value | **yes: falls as prevalence falls** |
| Negative predictive value | yes: rises as prevalence falls |

## The numbers, per 10,000 screened

At 5% prevalence: 500 diseased, 9,500 well.

| | Disease | No disease |
|---|---|---|
| Test + | 450 | 950 |
| Test - | 50 | 8,550 |

PPV = 450 / 1,400 = **32%**

At 0.5% prevalence: 50 diseased, 9,950 well.

| | Disease | No disease |
|---|---|---|
| Test + | 45 | 995 |
| Test - | 5 | 8,955 |

PPV = 45 / 1,040 = **4.3%**

```flow
Prevalence falls tenfold
-> true positives fall tenfold
-> false positives barely change (they come from the well, who now dominate)
-> PPV collapses
```

> Key point: in a low-prevalence population almost every positive is a false positive. This is why screening is targeted at higher-risk groups, and why a positive screen is followed by a confirmatory test rather than acted on directly.

## The harms that follow a low PPV

| Harm |
|---|
| Anxiety in people who are well |
| Cost and risk of confirmatory investigation |
| Overdiagnosis of disease that would never have caused harm |
| Loss of confidence in the programme |

This is the arithmetic behind the WHO screening criteria requiring that the condition be sufficiently frequent and that facilities for diagnosis and treatment be available before a programme begins.', '{"0": "Sensitivity and specificity are properties of the test measured within the diseased and the non-diseased respectively, so neither moves with prevalence. A change in sensitivity would require a change in the test, the cut-off or the spectrum of disease severity.\n\n**Would be correct if** the low-risk population also had milder, earlier disease, where spectrum bias can genuinely lower apparent sensitivity, but that is a separate effect from prevalence itself.", "1": "Accuracy in the diseased and in the well is unchanged. What changes is the mix of people being tested, which affects predictive values rather than the test''s intrinsic properties.\n\n**Would be correct if** the test were being performed by less experienced operators or on poorer-quality specimens in the new setting, which would genuinely degrade both.", "2": "Positive predictive value is the one property that depends heavily on prevalence. It answers the patient''s question, which is what a positive result means for them, and that must depend on how common the disease is.\n\n**Would be correct if** you were asked about the likelihood ratio positive, which is sensitivity divided by (1 - specificity) and is indeed prevalence independent.", "3": "Negative predictive value moves in the opposite direction: it rises as prevalence falls, from about 99.4% to 99.9% in this example, so a negative result becomes more rather than less reassuring.\n\n**Would be correct if** prevalence were rising rather than falling, where NPV does fall."}'),
  ('CMD-0044', 'Community Medicine', 'Epidemiology', 'Bias and confounding', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A study finds that coffee drinkers have a higher rate of lung cancer than non-coffee drinkers. Coffee drinkers are also far more likely to smoke. Adjustment for smoking abolishes the association. What does smoking represent in this study, and what makes a variable capable of doing this?', '["An effect modifier, because the association between coffee and cancer differs between smokers and non-smokers", "A confounder, because it is associated with the exposure, is an independent risk factor for the outcome, and is not a consequence of the exposure", "A mediator, because coffee causes lung cancer through smoking", "A source of information bias, because smokers misreport coffee intake", "A collider, because it is caused by both coffee drinking and lung cancer"]', 1, 1, '## The three criteria for a confounder

A variable confounds an exposure-outcome relationship when all three hold:

| Criterion | Smoking here |
|---|---|
| Associated with the exposure | smokers drink more coffee |
| An independent cause of the outcome | smoking causes lung cancer regardless of coffee |
| Not an intermediate step between exposure and outcome | coffee does not cause lung cancer **by** causing smoking |

```flow
        smoking
       /       \
      v         v
  coffee ---?--- lung cancer
  (the apparent link is borrowed from smoking)
```

Because smoking causes both the appearance of exposure and the outcome, it creates a spurious association that vanishes on adjustment. That disappearance is the signature of confounding.

> Key point: the third criterion is what separates a confounder from a mediator. Adjusting for a mediator removes a real causal pathway and understates the true effect; adjusting for a confounder removes a false one and reveals the truth. You must know the causal structure to tell them apart, which is why a directed acyclic graph is drawn before choosing what to adjust for.

## How to deal with confounding

| Stage | Method |
|---|---|
| Design | randomisation, restriction, matching |
| Analysis | stratification, standardisation, multivariable regression, propensity scores |

Randomisation is uniquely powerful because it balances **unmeasured** confounders too, which no analytical method can do.

## Confounding versus effect modification

| | Confounding | Effect modification |
|---|---|---|
| Nature | a nuisance to be removed | a real finding to be reported |
| Sign | adjusted estimate differs from crude | stratum-specific estimates differ from each other |
| Action | adjust and report the adjusted figure | report each stratum separately |', '{"0": "Effect modification would show as **different** associations in smokers and in non-smokers, with the stratum-specific estimates differing from one another. Here the association disappears in both strata, which is confounding, not modification.\n\n**Would be correct if** coffee were associated with cancer among smokers but not among non-smokers, where you would report the two strata separately rather than a single adjusted figure.", "2": "A mediator lies on the causal path: exposure causes the mediator, which causes the outcome. Drinking coffee does not cause people to smoke in any meaningful causal sense, so smoking is not downstream of coffee.\n\n**Would be correct if** the exposure were, say, a drug that raised blood pressure and the outcome were stroke, where blood pressure is a genuine mediator and should not be adjusted away.", "3": "Information bias is about measurement error in exposure or outcome. Here the reported associations are presumed accurately measured; the problem is the causal structure, not the measurement.\n\n**Would be correct if** smokers systematically under-reported their coffee consumption while non-smokers reported it accurately, producing differential misclassification.", "4": "A collider is a common **effect** of exposure and outcome, and adjusting for a collider introduces bias rather than removing it. Smoking is not caused by coffee drinking or by lung cancer; it causes the latter.\n\n**Would be correct if** the variable were something like hospital admission, which can be caused by both the exposure and the disease, where conditioning on it creates a spurious association (Berkson''s bias)."}'),
  ('CMD-0045', 'Community Medicine', 'Epidemiology', 'Outbreak measures', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'At a wedding, 180 of 300 guests develop vomiting and diarrhoea within six hours. Of those who ate the chicken korma, 160 of 200 fell ill; of those who did not, 20 of 100 fell ill. What is the attack rate among those who ate the korma, and the relative risk of illness associated with it?', '["Attack rate 60%; relative risk 4", "Attack rate 80%; relative risk 0.25", "Attack rate 80%; relative risk 4", "Attack rate 89%; relative risk 8", "Attack rate 80%; relative risk 8"]', 2, 2, '## The food-specific attack rate table

| | Ate korma | Did not eat korma |
|---|---|---|
| Ill | 160 | 20 |
| Well | 40 | 80 |
| Total | 200 | 100 |
| Attack rate | 160/200 = **80%** | 20/100 = **20%** |

Relative risk = 0.80 / 0.20 = **4**

The overall attack rate, 180/300 = 60%, is a distractor: the question asks for the attack rate among korma eaters.

## How an outbreak investigation uses this

```flow
List every dish
-> compute attack rate in those who ate it
-> compute attack rate in those who did not
-> the implicated food has HIGH AR in eaters, LOW AR in non-eaters
-> and the largest difference between the two
```

A food is incriminated by the **combination** of a high attack rate in those who ate it and a low rate in those who did not. A dish everyone ate cannot be distinguished; a dish with a high rate in eaters but an equally high rate in non-eaters is not the vehicle.

> Key point: the 20% attack rate among non-eaters is not noise to be dismissed. It may reflect cross-contamination, a second vehicle, person-to-person spread, or misreporting of what was eaten.

## Fitting the incubation period to the agent

| Agent | Onset after ingestion | Clinical picture |
|---|---|---|
| *Staphylococcus aureus* toxin | 1-6 hours | vomiting predominant, no fever |
| *Bacillus cereus*, emetic toxin | 1-6 hours | vomiting, rice |
| *Clostridium perfringens* | 8-16 hours | cramps, diarrhoea, little vomiting |
| Salmonella | 12-48 hours | fever, diarrhoea |
| Norovirus | 12-48 hours | vomiting and diarrhoea |

Onset within six hours with vomiting points to a **preformed toxin**, most often staphylococcal, from food handled by a carrier and then held warm, which fits a wedding buffet exactly.

## The steps of an outbreak investigation

| Step |
|---|
| Confirm the outbreak and the diagnosis |
| Define a case and count cases |
| Describe by time, place and person (epidemic curve) |
| Generate hypotheses |
| Test them with an analytical study |
| Implement control measures |
| Communicate and write up |', '{"0": "60% is the overall attack rate in all 300 guests, not the rate among those who ate the korma. Mixing the two is the commonest error in reading a food-specific table.\n\n**Would be correct if** the question had asked for the overall attack rate at the wedding.", "1": "0.25 is the relative risk computed the wrong way round, dividing the non-eaters'' rate by the eaters''. That would imply the korma was protective.\n\n**Would be correct if** the exposure under study were protective, such as a vaccine, where a risk ratio of 0.25 means 75% efficacy.", "3": "89% is 160/180, the proportion of **cases** who ate the korma, which is a different quantity: it is the exposure rate among cases and is used in case-control reasoning, not an attack rate. The relative risk of 8 comes from dividing 160 by 20 without using the denominators.\n\n**Would be correct if** you were asked what proportion of the ill had eaten the korma, which is 89%.", "4": "The attack rate of 80% is right, but 8 comes from comparing the raw case counts, 160 versus 20, instead of the rates. Relative risk must always compare incidences, not numerators.\n\n**Would be correct if** the two groups happened to be of equal size, in which case the ratio of counts would equal the ratio of rates."}'),
  ('CMD-0046', 'Community Medicine', 'Biostatistics', 'Sampling', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A researcher wants to estimate immunisation coverage in a province of 20 million people. Travelling to individually selected households scattered across the province is impossible. Which sampling method solves this problem, and what is the statistical penalty it carries?', '["Simple random sampling; it carries no penalty and is always feasible with a good sampling frame", "Quota sampling; it carries the penalty of needing a complete list of the population", "Systematic sampling; it carries the penalty of always overestimating coverage", "Cluster sampling; it carries a design effect, so a larger sample is needed for the same precision", "Convenience sampling; it carries only a small loss of precision"]', 3, 3, '## Why cluster sampling

Instead of selecting individuals scattered across the province, you select **groups** (villages, union councils, enumeration blocks) and then study all or many individuals within each. The field team visits a manageable number of places.

| Method | How | Needs a full list? |
|---|---|---|
| Simple random | each individual drawn at random | yes |
| Systematic | every kth individual from a list | yes, ordered |
| Stratified | population split into strata, sample within each | yes, plus strata |
| Cluster | groups drawn, then individuals within | no, only a list of clusters |
| Multistage | clusters, then sub-clusters, then individuals | no |

## The penalty: the design effect

People within a cluster resemble one another. Children in one village share the same health worker, the same access, the same beliefs. So each extra child from a village you have already visited adds less new information than a child from a fresh village.

```flow
Within-cluster similarity (intracluster correlation)
-> effective sample smaller than actual
-> wider confidence intervals
-> must inflate sample size by the DESIGN EFFECT
```

Design effect = 1 + (m - 1) x ICC, where m is the cluster size and ICC the intracluster correlation.

| Survey | Conventional design effect |
|---|---|
| Immunisation coverage (EPI 30 x 7) | 2 |
| Nutrition anthropometry | 1.5 |

A design effect of 2 means doubling the sample for the same precision. That is the price paid for feasibility, and it is a price worth paying when simple random sampling is impossible.

> Key point: stratification **improves** precision relative to simple random sampling, while clustering worsens it. Most real surveys are stratified multistage cluster samples, combining both.

## Sample size for a proportion

n = Z squared x p x (1-p) / d squared, then multiplied by the design effect.

For 50% coverage, 95% confidence and 5% absolute precision: 1.96 squared x 0.5 x 0.5 / 0.05 squared = 384, and with a design effect of 2 that becomes about 768.', '{"0": "Simple random sampling is the statistical reference standard, but it needs a complete sampling frame of 20 million individuals and sends the team to addresses spread across the whole province. It is the ideal that cluster sampling exists to approximate when the ideal is unaffordable.\n\n**Would be correct if** the population were small and fully listed, such as all staff of one hospital.", "1": "Quota sampling fills preset numbers in each category by whatever means the interviewer chooses, so it is non-probability sampling and needs no list at all. It cannot support valid confidence intervals.\n\n**Would be correct if** the question asked which method is used in market research where speed matters more than unbiased estimation.", "2": "Systematic sampling still requires an ordered list of the whole population, and it does not systematically overestimate anything. Its real risk is periodicity, where the sampling interval coincides with a repeating pattern in the list.\n\n**Would be correct if** the list had a cyclical structure matching the interval, such as sampling every seventh day and always landing on Friday.", "4": "Convenience sampling takes whoever is available, usually those attending a facility, who are systematically more likely to be immunised. The penalty is not a small loss of precision but unquantifiable bias.\n\n**Would be correct if** the aim were an informal, hypothesis-generating pilot with no claim to represent the province."}'),
  ('CMD-0047', 'Community Medicine', 'Biostatistics', 'Normal distribution', 'easy', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Haemoglobin in a population of adult men is normally distributed with a mean of 14.5 g/dL and a standard deviation of 1.2 g/dL. Approximately what proportion of men have a haemoglobin between 12.1 and 16.9 g/dL?', '["68%", "95%", "99.7%", "50%", "90%"]', 1, 1, '## Counting standard deviations

Lower bound: 14.5 - 12.1 = 2.4, which is 2.4 / 1.2 = **2 SD below** the mean.
Upper bound: 16.9 - 14.5 = 2.4, which is **2 SD above** the mean.

So the interval is mean plus or minus 2 SD.

| Interval | Proportion of a normal distribution |
|---|---|
| mean ± 1 SD | 68.3% |
| mean ± 1.96 SD | 95.0% |
| mean ± 2 SD | 95.4% |
| mean ± 2.58 SD | 99.0% |
| mean ± 3 SD | 99.7% |

Two standard deviations captures about **95%**.

```flow
Convert the raw value to a z-score
z = (x - mean) / SD
-> look up the area under the standard normal curve
```

> Key point: 1.96 is the exact multiplier for 95%, and 2 is the working approximation. The habit of defining a "normal range" as mean plus or minus 2 SD is why, by construction, 5% of healthy people fall outside any reference range, and why a panel of twenty independent tests will usually throw up one abnormal result in a perfectly well person.

## Properties of the normal curve

| Property |
|---|
| Symmetrical and bell shaped |
| Mean = median = mode |
| Defined entirely by its mean and standard deviation |
| Total area under the curve = 1 |
| Asymptotic: the tails never touch the axis |', '{"0": "68% corresponds to mean plus or minus **one** standard deviation, which here would be 13.3 to 15.7 g/dL.\n\n**Would be correct if** the interval asked about were 13.3 to 15.7 g/dL.", "2": "99.7% corresponds to mean plus or minus **three** standard deviations, which here would be 10.9 to 18.1 g/dL.\n\n**Would be correct if** the interval asked about were 10.9 to 18.1 g/dL.", "3": "50% is the area on one side of the mean, so it would apply to the proportion above 14.5 g/dL or below it.\n\n**Would be correct if** the question asked what proportion of men have a haemoglobin above the mean.", "4": "90% corresponds to mean plus or minus 1.645 standard deviations, which here would be about 12.5 to 16.5 g/dL. 1.645 is the multiplier used for a 90% confidence interval and for one-tailed testing at 5%.\n\n**Would be correct if** the interval were roughly 12.5 to 16.5 g/dL."}'),
  ('CMD-0048', 'Community Medicine', 'Biostatistics', 'Hypothesis testing', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A trial comparing two antihypertensive drugs finds a mean difference in systolic pressure of 3 mmHg, p = 0.28. The investigators conclude that the two drugs are equally effective. What is wrong with this conclusion?', '["Nothing is wrong; p above 0.05 proves the null hypothesis", "The p value should have been compared with 0.01, not 0.05, for a cardiovascular outcome", "A difference of 3 mmHg is clinically important, so the p value must be miscalculated", "Absence of a statistically significant difference does not demonstrate equivalence; the study may simply have lacked the power to detect a real difference", "The conclusion is wrong because a two-sided test was used when a one-sided test was needed"]', 3, 3, '## Failing to reject is not proving

A hypothesis test can reject the null hypothesis or fail to reject it. It can never prove it. A non-significant result is compatible with:

| Possibility |
|---|
| There really is no difference |
| There is a difference but the study was too small to detect it |
| There is a difference but measurement was too imprecise |
| Chance |

```flow
p = 0.28
-> fail to reject H0
-> "no evidence of a difference"
-> NOT "evidence of no difference"
```

> Key point: "no evidence of a difference" and "evidence of no difference" are different statements. Only a study designed as an equivalence or non-inferiority trial, with a pre-specified margin, can support the second.

## The confidence interval tells you what the p value hides

Suppose the 95% confidence interval for the difference were -2.5 to +8.5 mmHg. That interval includes 8.5 mmHg, a difference most clinicians would consider worth having. The data are therefore compatible with an important difference, and the honest conclusion is that the trial was inconclusive.

| Interval for the difference | Interpretation |
|---|---|
| -1 to +1 mmHg | genuinely equivalent, narrow and centred on zero |
| -2.5 to +8.5 mmHg | inconclusive: an important difference is not excluded |
| +1 to +12 mmHg | significant and possibly important |

This is why journals require confidence intervals and not p values alone.

## Errors and power

| | H0 true | H0 false |
|---|---|---|
| Reject H0 | type I error (alpha) | correct |
| Fail to reject | correct | type II error (beta) |

Power = 1 - beta, conventionally set at 80% or 90%. An underpowered trial has a high type II error rate, which is precisely the situation that produces a misleading claim of equivalence.', '{"0": "A p value is the probability of data this extreme or more so **if** the null hypothesis were true. It is not the probability that the null is true, and no p value can prove the null.\n\n**Would be correct if** nothing: this is the single most common misinterpretation in medical statistics.", "1": "Lowering the threshold to 0.01 would make it **harder** to find a difference, so it would reinforce rather than correct the error. Thresholds are lowered to control multiplicity, not because an outcome is important.\n\n**Would be correct if** many outcomes were being tested and a Bonferroni or similar correction were needed to control the family-wise error rate.", "2": "A p value and a clinical judgement of importance are independent. A 3 mmHg difference can easily be clinically modest and statistically non-significant in a small trial; there is no arithmetic contradiction to point to.\n\n**Would be correct if** the reported confidence interval excluded zero while the p value exceeded 0.05, which would be internally inconsistent.", "4": "A two-sided test is the correct default, because either drug could be superior. Switching to one-sided testing to halve the p value is a recognised form of analytical manipulation.\n\n**Would be correct if** the research question were genuinely and pre-specified as one-directional, which is rare and must be declared in the protocol."}'),
  ('CMD-0049', 'Community Medicine', 'Biostatistics', 'Correlation and regression', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In a study of 300 adults, body mass index and fasting blood glucose have a Pearson correlation coefficient of r = 0.62, p < 0.001. Which interpretation is correct?', '["About 38% of the variation in fasting glucose is statistically explained by variation in BMI, and the association is positive and moderately strong", "About 62% of the variation in fasting glucose is explained by BMI", "A one-unit rise in BMI raises fasting glucose by 0.62 mmol/L", "BMI causes 62% of cases of diabetes in this population", "The relationship is weak because r is below 0.8"]', 0, 0, '## What r and r squared mean

| Quantity | Value | Meaning |
|---|---|---|
| r | 0.62 | direction and strength of the linear association |
| r squared (coefficient of determination) | 0.38 | proportion of variance in one shared with the other |

So 0.62 squared = 0.384, about **38%** of the variance in glucose is accounted for by its linear relationship with BMI, leaving 62% unaccounted for.

| r | Conventional label |
|---|---|
| 0 to 0.25 | negligible |
| 0.25 to 0.50 | weak |
| 0.50 to 0.75 | moderate |
| 0.75 to 1.00 | strong |

```flow
r tells you the strength of the LINEAR association
-> r squared tells you the shared variance
-> the regression COEFFICIENT tells you how much y changes per unit x
-> none of them tells you about causation
```

> Key point: r is unitless and symmetrical; the regression slope has units and is directional. Only the slope answers "how much does glucose rise per unit of BMI", and the slope is not equal to r unless both variables have been standardised.

## What correlation cannot do

| Limitation |
|---|
| Detects only **linear** association; a strong curved relationship can give r near 0 |
| Highly sensitive to outliers |
| Says nothing about causation |
| Cannot be extrapolated outside the observed range |
| A small p value with a huge sample can accompany a trivial r |

With n = 300, p < 0.001 simply says the correlation is unlikely to be zero. It says nothing about whether 0.62 matters clinically.

## Choosing the right coefficient

| Coefficient | Use |
|---|---|
| Pearson r | both variables continuous, roughly normal, linear |
| Spearman rho | ordinal data, or non-normal, or monotonic but non-linear |
| Kendall tau | small samples with many tied ranks |', '{"1": "62% is r, not r squared. The shared variance is always the square of the correlation coefficient, so it is necessarily smaller than r for any r below 1.\n\n**Would be correct if** r were about 0.79, since 0.79 squared is close to 0.62.", "2": "This describes a regression coefficient, which has units and is estimated from a regression model. r is dimensionless and cannot be read as a rate of change.\n\n**Would be correct if** the study reported a linear regression with a slope of 0.62 mmol/L per unit of BMI.", "3": "Correlation does not establish causation, and even if it did, the attributable fraction of a disease is a quite different quantity requiring incidence data and exposure prevalence.\n\n**Would be correct if** the question provided relative risks and exposure prevalence and asked for the population attributable fraction.", "4": "0.62 falls in the moderate band by any conventional scale, and in biological and epidemiological data correlations above 0.8 are uncommon outside measurements of the same quantity.\n\n**Would be correct if** r were around 0.2, which would be a genuinely weak association."}'),
  ('CMD-0050', 'Community Medicine', 'Biostatistics', 'Measures of central tendency and dispersion', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A hospital records the length of stay of 200 patients. Most stay 2 to 5 days, but a handful stay more than 60 days. Which pair of statistics best summarises these data, and why?', '["Mean and standard deviation, because the sample is large enough for the central limit theorem to apply", "Median and interquartile range, because the distribution is right skewed and these are not distorted by the extreme values", "Mode and range, because the mode identifies the commonest stay", "Mean and range, because the range captures the long-stay patients", "Geometric mean and standard error, because the data are multiplicative"]', 1, 1, '## Reading the shape first

Length of stay is bounded below at zero and has a long upper tail: a few patients stay for months. This is a classic **right-skewed (positively skewed)** distribution.

| Distribution | Centre | Spread |
|---|---|---|
| Symmetrical | mean | standard deviation |
| Skewed | **median** | **interquartile range** |
| Nominal categories | mode | - |

In a right-skewed distribution the order is: mode < median < mean, because the mean is dragged toward the tail. A mean length of stay of 9 days would describe almost nobody in this hospital, while a median of 3 days describes the typical patient.

```flow
Few extreme long stays
-> mean pulled upward
-> SD inflated
-> mean ± SD gives an impossible negative lower bound
=> use median and IQR
```

> Key point: if mean minus 2 SD gives a negative value for a quantity that cannot be negative, the distribution is skewed and the mean and SD are the wrong summary.

## Why the interquartile range and not the range

The range uses only the two most extreme observations, so it is determined entirely by the least typical patients and grows with sample size. The interquartile range, the 25th to 75th centile, describes the middle half and is unaffected by how extreme the extremes are.

| Measure of spread | Robust to outliers? | Uses all the data? |
|---|---|---|
| Range | no | no, only two points |
| Interquartile range | yes | no, but describes the middle half |
| Standard deviation | no | yes |
| Variance | no | yes |

## Standard deviation versus standard error

| | Describes |
|---|---|
| Standard deviation | the spread of individuals in the sample |
| Standard error of the mean | the precision of the sample mean as an estimate; SD / square root of n |

Use SD to describe the data and SE or a confidence interval to describe the precision of an estimate. Reporting SE because it looks smaller is a common and misleading practice.', '{"0": "The central limit theorem concerns the sampling distribution of the **mean**, which does become approximately normal in large samples. It does not make the mean a good description of skewed raw data, which is what is being asked for here.\n\n**Would be correct if** the aim were to construct a confidence interval for the mean length of stay, where the central limit theorem does justify normal-based methods in a large sample.", "2": "The mode is useful for nominal data and can be quoted alongside other statistics, but it ignores most of the distribution, and the range is the least robust measure of spread there is.\n\n**Would be correct if** the data were nominal, such as the commonest admitting diagnosis, where the mode is the only available measure of centre.", "3": "The mean is distorted by the long stays and the range is determined by them entirely, so this pair is the worst of both. The point of a summary is to describe the typical patient, not the most extreme one.\n\n**Would be correct if** the specific purpose were to report the maximum observed stay for capacity planning, which is a different question from summarising the distribution.", "4": "The geometric mean does have a role for data that are multiplicative or log-normal, such as antibody titres or viral loads, so it is not absurd. But pairing it with the standard error confuses description with precision, and the median and IQR are the conventional and more transparent choice for length of stay.\n\n**Would be correct if** the data were antibody titres, where the geometric mean titre with a confidence interval is the standard report."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0051', 'Community Medicine', 'Communicable diseases', 'Tuberculosis control', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 30-year-old man has sputum-smear-positive pulmonary tuberculosis and begins treatment at a DOTS centre. His wife and three children under five live in the same two-room house. What is the correct action for the children?', '["Evaluate each child for active tuberculosis, and give isoniazid preventive therapy to those without active disease", "Give all three children the full six-month four-drug treatment regimen", "Repeat BCG vaccination in all three children", "No action is needed until a child develops symptoms", "Isolate the children from the household for the first two months of the father''s treatment"]', 0, 0, '## Contact investigation is part of treating the index case

Children under five living with a smear-positive case are at high risk both of infection and, once infected, of rapid progression to disease, including the disseminated forms that kill: miliary tuberculosis and tuberculous meningitis.

```flow
Smear-positive index case identified
-> screen ALL household contacts
-> symptomatic or signs? -> investigate for ACTIVE TB and treat
-> no active disease, under 5 or immunocompromised?
   -> TB preventive therapy
```

| Contact | Action |
|---|---|
| Under 5 years | screen; if no active TB, preventive therapy |
| 5 years and over, well | screen; preventive therapy per national policy |
| Living with HIV, any age | screen; preventive therapy |
| Any contact with symptoms | full evaluation for active disease |

## Why active disease must be excluded first

Giving isoniazid alone to a child who already has active tuberculosis treats that disease with a single drug, which selects isoniazid resistance. **Exclusion of active disease always precedes preventive therapy.**

| Regimen for preventive therapy | Duration |
|---|---|
| Isoniazid daily | 6 months |
| Isoniazid and rifampicin daily | 3 months |
| Rifapentine and isoniazid weekly | 3 months (12 doses) |

> Key point: the aim of DOTS is not only to cure the patient but to break transmission. Every smear-positive case is a source, and contact tracing of young children is the part most often skipped.

## The five elements of DOTS

| Element |
|---|
| Political commitment with sustained financing |
| Case detection by quality-assured bacteriology |
| Standardised treatment with supervision and patient support |
| Effective drug supply and management |
| Monitoring and evaluation with outcome measurement |

## Why supervision matters

Intermittent, self-interrupted treatment is the mechanism by which multidrug-resistant tuberculosis is created. Directly observed therapy exists because the consequence of poor adherence falls not only on the patient but on everyone they later infect.', '{"1": "Full four-drug treatment is for children who have active tuberculosis. Treating well children as if they had disease exposes them to unnecessary hepatotoxicity, ocular toxicity from ethambutol and a long pill burden.\n\n**Would be correct if** evaluation showed a child with active disease, who would then need the full weight-banded regimen.", "2": "BCG is given once at birth and is not repeated, whatever the scar. It reduces severe childhood forms of tuberculosis but does not prevent infection, and revaccination has no proven benefit.\n\n**Would be correct if** a child had never received BCG at all and were still within the age window for catch-up vaccination.", "3": "Waiting for symptoms in a child under five abandons the one group in whom prevention matters most, because progression to miliary disease or meningitis can be rapid and the first symptom may be the irreversible one.\n\n**Would be correct if** the contact were an immunocompetent adult in a setting where the national policy restricted preventive therapy, although current guidance favours offering it more widely.", "4": "Separating young children from their parents is neither necessary nor humane. Infectiousness falls sharply within about two weeks of effective treatment, and the children have already been exposed for however long the father was ill.\n\n**Would be correct if** the index case had confirmed multidrug-resistant disease and refused treatment, where more stringent infection control would be considered, and even then separation is a last resort."}'),
  ('CMD-0052', 'Community Medicine', 'Communicable diseases', 'Hepatitis control', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Pakistan has a high burden of hepatitis C. Which single transmission route accounts for the largest share of new infections in the country, and what is the most effective control measure against it?', '["Sexual transmission; promoting condom use", "Mother-to-child transmission; offering caesarean section to all infected mothers", "Breastfeeding; replacing breast milk with formula in infected mothers", "Unsafe therapeutic injections and reuse of syringes; ensuring injection safety with auto-disable syringes and reducing unnecessary injections", "Contaminated drinking water; chlorination of the water supply"]', 3, 3, '## The epidemiology in Pakistan

Hepatitis C is a blood-borne virus. In Pakistan the dominant routes, in order, are:

| Route | Contribution |
|---|---|
| Unsafe therapeutic injections, syringe reuse | largest |
| Reuse of unsterilised instruments: barbers, dentists, circumcision | large |
| Unscreened or poorly screened blood transfusion | significant |
| Injecting drug use | significant in specific groups |
| Haemodialysis | significant |
| Sexual and perinatal | small |

Pakistan has one of the highest per capita rates of therapeutic injection in the world, driven by patient expectation that an injection works better than a tablet and by prescriber practice. Each unnecessary injection given with a reused syringe is a transmission event.

```flow
Patient expects an injection
-> injection given, syringe reused
-> HCV transmitted
=> two interventions:
   1. reduce the DEMAND for injections (education, prescriber training)
   2. make each injection safe (auto-disable syringes, sharps disposal)
```

> Key point: injection safety is the intervention with the largest preventable share. Auto-disable syringes cannot be reused mechanically, which removes the problem at source rather than relying on behaviour.

## Comparing the hepatitis viruses

| Virus | Route | Chronicity | Vaccine |
|---|---|---|---|
| A | faeco-oral | no | yes |
| B | blood, sexual, perinatal | yes, high in infants | yes |
| C | blood | yes, about 75% | **no** |
| D | blood, needs HBV | yes | via HBV vaccine |
| E | faeco-oral, water | no (except immunosuppressed) | limited availability |

The absence of a hepatitis C vaccine is exactly why primary prevention of blood-borne exposure carries the whole weight of control, alongside test-and-treat with direct-acting antivirals, which cure over 95% of cases in 8 to 12 weeks.', '{"0": "Sexual transmission of hepatitis C is inefficient, with rates far below those of hepatitis B or HIV, and it is not the driver of the Pakistani epidemic. Condoms are good advice for other reasons.\n\n**Would be correct if** the virus were hepatitis B or HIV, where sexual transmission is a major route.", "1": "Mother-to-child transmission of hepatitis C occurs in roughly 5% of births to viraemic mothers, and caesarean section is **not** recommended to prevent it, as there is no evidence of benefit.\n\n**Would be correct if** the question concerned HIV, where antiretroviral therapy and, in specific circumstances, mode of delivery do affect transmission.", "2": "Breastfeeding is not a route of hepatitis C transmission and should be encouraged, with the usual caution about bleeding or cracked nipples. Replacing breast milk would cause far more harm than it prevents.\n\n**Would be correct if** nothing: breastfeeding is recommended for infants of hepatitis C infected mothers.", "4": "Water-borne transmission applies to hepatitis **A and E**, which are faeco-oral. Hepatitis C is not transmitted by water or food, so chlorination has no effect on it.\n\n**Would be correct if** the question were about hepatitis A or E, where safe water and sanitation are the control measures."}'),
  ('CMD-0053', 'Community Medicine', 'Communicable diseases', 'Malaria control', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In a malaria-endemic district, a programme manager must choose between indoor residual spraying and long-lasting insecticidal nets as the principal vector control measure. On which single entomological or operational characteristic does this choice chiefly depend?', '["Whether Plasmodium falciparum or Plasmodium vivax predominates", "Whether the population has access to artemisinin-based combination therapy", "Whether rapid diagnostic tests or microscopy are used for diagnosis", "Whether the district has a high or low prevalence of G6PD deficiency", "Whether the local Anopheles vector bites and rests indoors at night, and whether structures are suitable and sprayable"]', 0, 4, '## Vector control is chosen on vector behaviour

Both indoor residual spraying and insecticidal nets work only against mosquitoes that come indoors. Their mechanisms differ in a way that matters:

| Measure | Kills mosquitoes that | Needs |
|---|---|---|
| Long-lasting insecticidal nets | bite at night, while the person sleeps under the net | high and sustained coverage, net use |
| Indoor residual spraying | **rest on interior walls** after feeding | sprayable surfaces, repeated cycles, trained teams |

So the key questions are endophily (resting indoors) and endophagy (biting indoors), plus whether the houses have walls that hold insecticide and whether a spray campaign can be mounted on time each transmission season.

```flow
Vector bites indoors at night + rests on walls
-> IRS and LLIN both work; choose on logistics and resistance
Vector bites outdoors or early evening
-> neither works well
-> larval source management, personal protection, housing improvement
```

| Situation | Preferred |
|---|---|
| Stable houses, seasonal transmission, good team capacity | IRS |
| Scattered, hard-to-reach housing, year-round transmission | LLIN |
| Pyrethroid resistance | IRS with a non-pyrethroid, or next-generation nets |

> Key point: both measures also confer a community effect once coverage is high, by killing mosquitoes rather than merely repelling them, so a person without a net benefits from their neighbours having one. This mass effect is why coverage targets are set at 80% and above.

## The whole control package

| Component |
|---|
| Vector control: LLIN or IRS, larval source management where appropriate |
| Prompt parasitological diagnosis: RDT or microscopy, never clinical alone |
| Effective treatment: ACT for falciparum; chloroquine plus primaquine for vivax |
| Intermittent preventive treatment in pregnancy where indicated |
| Surveillance, case notification, and foci investigation as transmission falls |', '{"0": "The species determines the **treatment** regimen and the need for radical cure with primaquine against hypnozoites. It does not determine which vector control measure to use, since both species are transmitted by the same *Anopheles* vectors.\n\n**Would be correct if** the question asked how the choice of antimalarial drug is made, where species identification is decisive.", "1": "Access to artemisinin-based combination therapy is essential for case management and contributes to reducing the human reservoir, but it is a treatment question, not a basis for choosing between spraying and nets.\n\n**Would be correct if** the question asked what determines the choice of first-line antimalarial.", "2": "The diagnostic method affects case detection, surveillance quality and species identification. It has no bearing on vector behaviour or on whether walls can be sprayed.\n\n**Would be correct if** the question concerned the quality of surveillance data or the detection of low-density infections.", "3": "G6PD deficiency prevalence matters a great deal, because primaquine causes haemolysis in deficient individuals, so it shapes radical cure and mass drug administration policy. It is irrelevant to vector control.\n\n**Would be correct if** the question asked what must be considered before giving primaquine for radical cure of *P. vivax* or as a single-dose gametocytocide."}'),
  ('CMD-0054', 'Community Medicine', 'Communicable diseases', 'Disease eradication', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Smallpox was eradicated, polio has not been. Which feature of smallpox, absent in polio, made eradication achievable with the tools of the 1970s?', '["Smallpox had a lower basic reproduction number than polio", "Every infection produced a visible rash, so cases could be found and contacts ringed with vaccination without laboratory support", "The smallpox vaccine was given orally and so was easier to administer in the field", "Smallpox had a non-human reservoir that could be eliminated", "Smallpox conferred no lasting immunity, so repeated vaccination was unnecessary"]', 1, 1, '## The decisive difference: silent infection

| Feature | Smallpox | Polio |
|---|---|---|
| Proportion of infections apparent | essentially 100%, all had rash | about 1 in 200 cause paralysis |
| Case finding | visual, by anyone | needs stool virology |
| Subclinical transmission | none | extensive |
| Animal reservoir | none | none |
| Vaccine | highly effective, single dose, heat-stable freeze-dried | OPV needs multiple doses, cold chain, lower take in tropics |

Because every smallpox infection declared itself, a case could be found, isolated, and every contact vaccinated. **Surveillance and containment**, or ring vaccination, let the programme chase the virus rather than attempt to vaccinate everyone.

```flow
Smallpox: 1 infection = 1 visible case
-> find it, ring-vaccinate contacts
-> chain broken

Polio: 1 paralytic case = ~200 infections already spread
-> by the time you see it, the virus is everywhere
-> must vaccinate whole population repeatedly
```

> Key point: eradication requires that transmission be **detectable**. Silent transmission is the single greatest obstacle to polio eradication and the reason environmental surveillance of sewage has become central to the programme.

## Criteria for eradicability

| Criterion |
|---|
| An effective intervention exists |
| Practical diagnostic tools with adequate sensitivity and specificity |
| No non-human reservoir |
| Humans essential to the life cycle |
| Political commitment and funding |

Polio satisfies the biological criteria, which is why eradication remains feasible, but the diagnostic criterion is weak and the vaccine itself creates complications: oral polio vaccine can revert to vaccine-derived poliovirus in under-immunised populations, so the programme must eventually withdraw the very tool that got it this far.

## The remaining obstacles in Pakistan

| Obstacle |
|---|
| Inaccessible and conflict-affected areas |
| Vaccine refusal and misinformation |
| Large mobile and migrant populations |
| Poor sanitation, which favours faeco-oral transmission |
| Circulating vaccine-derived poliovirus |', '{"0": "Smallpox had a basic reproduction number of roughly 5 to 7, comparable to or higher than polio''s, so a lower R0 was not the advantage. Measles, with an R0 of 12 to 18, is harder on this count than either.\n\n**Would be correct if** the comparison were with measles, whose very high transmissibility raises the herd immunity threshold to 92-95%.", "2": "The direction is reversed: **polio** vaccine (OPV) is the oral one, and smallpox vaccine was given by multiple puncture with a bifurcated needle. The bifurcated needle was a genuine advantage, but because it needed little vaccine and little training, not because it was oral.\n\n**Would be correct if** the question asked which feature of the smallpox vaccine delivery aided the campaign, where the bifurcated needle and heat-stable freeze-dried vaccine are the answer.", "3": "Neither smallpox nor polio has a non-human reservoir, and the absence of one is a **requirement** for eradication, not a difference between them. A disease with an animal reservoir, such as rabies or yellow fever, cannot be eradicated by human vaccination alone.\n\n**Would be correct if** the comparison were with a zoonosis, where the animal reservoir is the barrier.", "4": "Smallpox vaccination conferred solid immunity for years, which is what made ring vaccination work. Lack of lasting immunity would have made eradication far harder, not easier.\n\n**Would be correct if** the disease were one with waning immunity and frequent antigenic change, such as influenza, which is not eradicable for precisely that reason."}'),
  ('CMD-0055', 'Community Medicine', 'Communicable diseases', 'Zoonoses and rabies', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 25-year-old woman is bitten on the hand by a stray dog. There are two deep puncture wounds that bled. She has never been vaccinated against rabies. What is the complete correct management?', '["Rabies vaccine course alone, since immunoglobulin is reserved for bites on the head and neck", "Suture the wound immediately, give tetanus toxoid and observe the dog for ten days before deciding", "Wound washing and a single dose of rabies vaccine, with further doses only if the dog dies", "Rabies immunoglobulin alone, since vaccine takes too long to be useful after a category III bite", "Thorough wound washing with soap and water for 15 minutes, rabies immunoglobulin infiltrated into and around the wound, and a full course of rabies vaccine"]', 0, 4, '## Classifying the exposure

| Category | Exposure | Treatment |
|---|---|---|
| I | touching, feeding, licks on intact skin | none needed |
| II | nibbling of uncovered skin, minor scratches without bleeding | wound care + vaccine |
| III | **transdermal bites or scratches, licks on broken skin, mucosal contact, bat exposure** | wound care + vaccine + **immunoglobulin** |

Deep puncture wounds that bled are **category III**, so all three components are required.

```flow
Category III bite
-> 1. WASH: soap and running water, 15 minutes, then virucidal (povidone iodine)
-> 2. RIG: infiltrate as much as anatomically possible INTO and AROUND the wound
-> 3. VACCINE: full course from day 0
```

## Why each component

| Component | Role |
|---|---|
| Wound washing | mechanically removes and inactivates virus at the inoculation site; alone it substantially reduces risk |
| Rabies immunoglobulin | passive antibody neutralising virus locally during the 7-10 days before active antibody appears |
| Vaccine | active immunity, protective from about day 7-14, lasting |

> Key point: immunoglobulin is infiltrated into the wound, not merely given intramuscularly at a distant site, because its action is local neutralisation at the inoculation site. Any remainder goes intramuscularly away from the vaccine site, and it must never be given in the same syringe or site as the vaccine.

## Vaccine schedules for post-exposure prophylaxis

| Route | Schedule |
|---|---|
| Intramuscular (Essen) | days 0, 3, 7, 14 (and 28 in some regimens) |
| Intramuscular (Zagreb, 2-1-1) | two doses day 0, then days 7 and 21 |
| Intradermal (updated WHO) | 2 sites on days 0, 3, 7 |

The intradermal route uses a fraction of the vaccine and is the dose-sparing option recommended where cost limits access, as in much of Pakistan.

## Why rabies deserves this urgency

Rabies is essentially 100% fatal once symptoms begin, and no treatment alters that. Everything therefore depends on prophylaxis, which is close to 100% effective when given properly and promptly. There is no upper time limit: prophylaxis is given however late the patient presents, as long as symptoms have not begun.', '{"0": "Site does not determine whether immunoglobulin is given; **category** does. All category III exposures in a previously unvaccinated person require it. Bites to the head, neck and hands are indeed higher risk because of rich innervation and short distance to the central nervous system, which makes immunoglobulin more urgent here, not less necessary.\n\n**Would be correct if** the exposure were category II, where vaccine alone suffices.", "1": "Immediate suturing traps virus in the tissue and is avoided; if closure is unavoidable it is delayed and done after immunoglobulin infiltration. Tetanus cover is correct but incomplete, and waiting ten days to observe the dog wastes the window in which prophylaxis works. The ten-day observation rule applies to a healthy, confinable, owned animal, not a stray.\n\n**Would be correct if** the biting animal were a healthy, vaccinated, owned dog available for ten days of observation, where vaccination may be deferred in some national policies, though starting and stopping is safer.", "2": "A single dose does not produce protective antibody. The course must be completed, and it is not made conditional on the animal''s fate when the animal is a stray that cannot be observed.\n\n**Would be correct if** the patient had previously completed a full pre-exposure or post-exposure course, where only two booster doses on days 0 and 3 are needed and no immunoglobulin is required.", "3": "Immunoglobulin alone gives only transient local protection and leaves no lasting immunity, so the virus may still establish infection. The two are complementary: immunoglobulin covers the gap until the vaccine response arrives.\n\n**Would be correct if** nothing: immunoglobulin is never given without vaccine."}'),
  ('CMD-0056', 'Community Medicine', 'Non-communicable diseases', 'Levels of prevention', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A man of 52 has had a myocardial infarction. He is enrolled in a cardiac rehabilitation programme with supervised exercise, smoking cessation support and secondary preventive drugs. Which level of prevention does the rehabilitation programme represent?', '["Primary prevention, because it prevents a future infarction", "Secondary prevention, because it is applied after the disease has begun", "Primordial prevention, because it addresses risk factors in the whole population", "Quaternary prevention, because it protects him from over-medicalisation", "Tertiary prevention, because it limits disability and restores function in established disease"]', 0, 4, '## The levels, with this case placed

| Level | Target | Aim | Example |
|---|---|---|---|
| Primordial | whole population, before risk factors appear | prevent the emergence of risk | tobacco taxation, urban design for walking, school food policy |
| Primary | people with risk factors, no disease | prevent disease onset | treating hypertension, statins in high-risk, immunisation |
| Secondary | people with early, often asymptomatic disease | detect and treat early | screening, early diagnosis |
| **Tertiary** | people with established symptomatic disease | **limit disability, rehabilitate** | cardiac rehabilitation, physiotherapy after stroke, diabetic foot care |

Rehabilitation is the defining activity of tertiary prevention, which has two components: **disability limitation** and **rehabilitation** in the fuller sense of restoring the person to the most useful life they are capable of.

```flow
No risk factors -> PRIMORDIAL
Risk factors, no disease -> PRIMARY
Early/latent disease -> SECONDARY (screening)
Established disease -> TERTIARY (limit disability, rehabilitate)
```

> Key point: the level is defined by **where in the natural history of the disease** the intervention falls, not by what the intervention hopes to achieve. The secondary preventive drugs in this programme are named "secondary prevention" in cardiology, which is a different usage from the public health classification: in public health terms, treating a man who has already infarcted is tertiary.

## The four dimensions of rehabilitation

| Dimension | Content |
|---|---|
| Medical | restore function: exercise training, drugs, revascularisation |
| Vocational | return to work, or retraining if needed |
| Social | restore family and community relationships |
| Psychological | restore confidence, treat the depression that follows infarction |

Cardiac rehabilitation reduces cardiovascular mortality and hospital readmission, which is why it is a recommended component of post-infarct care rather than an optional extra.', '{"0": "Primary prevention acts before disease exists. This man already has coronary disease and has infarcted, so nothing done for him now can be primary prevention, whatever future event it averts.\n\n**Would be correct if** the intervention were offered to his healthy siblings to prevent a first event.", "1": "This is the trap. In clinical cardiology the phrase \"secondary prevention\" is used for drugs after an infarct, but in the public health classification secondary prevention means detecting **early or latent** disease, as screening does. Established symptomatic disease belongs to tertiary prevention.\n\n**Would be correct if** the man had been found to have asymptomatic disease on a screening test and treated at that stage.", "2": "Primordial prevention stops risk factors from ever appearing, usually through population-level policy. Rehabilitating one man with established disease is the opposite end of the natural history.\n\n**Would be correct if** the intervention were a national tobacco tax or a ban on industrially produced trans fats.", "3": "Quaternary prevention is a real concept, meaning protection from unnecessary or excessive medical intervention, but a structured rehabilitation programme is appropriate evidence-based care, not over-medicalisation.\n\n**Would be correct if** the man were being subjected to repeated unnecessary investigation with no prospect of benefit, where quaternary prevention would mean stopping it."}'),
  ('CMD-0057', 'Community Medicine', 'Non-communicable diseases', 'Diabetes epidemiology', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district health team plans a community programme for type 2 diabetes. Which combination of actions constitutes the most cost-effective population strategy, as distinct from a high-risk strategy?', '["Measures that shift the whole population''s weight and activity distribution, such as safe walking spaces, food labelling and taxation of sugar-sweetened beverages", "Screening everyone over 30 with a fasting glucose and treating those found diabetic", "Giving metformin to all adults with a body mass index above 25", "Establishing a specialist diabetes clinic at the district hospital", "Offering annual retinal photography to all adults in the district"]', 0, 0, '## Population strategy versus high-risk strategy

| | Population strategy | High-risk strategy |
|---|---|---|
| Target | everyone | those at greatest individual risk |
| Method | shift the whole distribution of risk | find and treat individuals |
| Benefit per person | small | large |
| Total benefit | **large**, because the many at modest risk generate most cases | smaller, because high-risk individuals are few |
| Cost | low per person, needs policy | high per person, needs services |
| Motivation | weak for the individual | strong for the individual |

This is Rose''s prevention paradox: **a measure that brings large benefit to the population offers little to each participating individual**, which is why population measures must be structural rather than reliant on persuasion.

```flow
Most cases of diabetes arise in the large group at MODEST risk
-> not in the small group at very high risk
=> shifting the whole distribution prevents more cases
   than treating the tail
```

## What a population strategy for diabetes looks like

| Measure | Mechanism |
|---|---|
| Taxation of sugar-sweetened beverages | price reduces consumption |
| Front-of-pack labelling | informs choice, shifts reformulation |
| Safe walking and cycling space, public transport | raises habitual activity |
| School and workplace food standards | changes the default |
| Restriction of marketing to children | reduces demand formation |

These are WHO''s "best buys" for non-communicable disease, chosen because they are cheap, population-wide and do not depend on access to a doctor.

> Key point: the two strategies are complementary, not alternatives. A district needs both the population measures that reduce incidence and the services that detect and treat the cases that still occur. The question asks specifically for the population strategy.

## Why diabetes matters so much in Pakistan

South Asians develop insulin resistance at a lower body mass index and with a more central fat distribution than Europeans, which is why the overweight and obesity cut-offs are lowered for Asian populations and why prevalence has risen so steeply with urbanisation.', '{"1": "Screening and treating is a high-risk, or at best secondary preventive, strategy. It finds existing disease rather than reducing incidence, and screening the whole adult population with fasting glucose is expensive and of debated value.\n\n**Would be correct if** the question asked for a secondary prevention or early detection strategy.", "2": "Metformin does reduce progression from impaired glucose tolerance to diabetes, but prescribing it to everyone overweight medicalises a whole population, carries side effects and cost, and is less effective than lifestyle change in the trials that tested both.\n\n**Would be correct if** the question concerned pharmacological prevention in individuals with documented impaired glucose tolerance who had not responded to lifestyle intervention.", "3": "A specialist clinic is valuable for treating established disease and its complications, and a district needs one, but it is tertiary care: it does nothing to reduce incidence.\n\n**Would be correct if** the question asked how to reduce diabetic complications among people already diagnosed.", "4": "Retinal photography is screening for a complication among people with diabetes and is both appropriate and cost-effective in that group. Offering it to all adults, most of whom do not have diabetes, would be a poor use of resources and would not prevent a single case.\n\n**Would be correct if** it were offered annually to the diagnosed diabetic population, where it prevents blindness."}'),
  ('CMD-0058', 'Community Medicine', 'Non-communicable diseases', 'Tobacco control', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which of the following tobacco control measures has the greatest effect on consumption, particularly among adolescents and the poor, and is therefore placed first among WHO''s recommended interventions on cost-effectiveness grounds?', '["Printing graphic health warnings on packs", "Banning smoking in enclosed public places", "Raising excise taxes so that the real price of tobacco rises", "Offering nicotine replacement therapy through primary care", "Running mass media anti-smoking campaigns"]', 2, 2, '## Why price comes first

Demand for tobacco is price inelastic but not inelastic: a 10% real price rise reduces consumption by roughly 4% in high-income and 5% or more in low- and middle-income countries. Crucially, the response is **greatest in the young and the poor**, because they have least disposable income. That makes taxation simultaneously the most effective and the most equitable measure, and it raises revenue rather than costing money.

| MPOWER measure | Nature |
|---|---|
| **M**onitor tobacco use and prevention policies | surveillance |
| **P**rotect from tobacco smoke | smoke-free laws |
| **O**ffer help to quit | cessation services |
| **W**arn about the dangers | pack warnings, mass media |
| **E**nforce bans on advertising, promotion, sponsorship | marketing |
| **R**aise taxes on tobacco | **price** |

```flow
Excise tax rises
-> real retail price rises
-> adolescents never start (price sensitive, no addiction yet)
-> existing smokers cut down or quit
-> consumption and later mortality fall
-> government revenue rises
```

> Key point: the tax must be **specific excise, indexed to inflation and income growth**. If prices merely keep pace with incomes, tobacco becomes relatively more affordable over time and consumption does not fall. Tiered tax structures also fail, because smokers switch down to cheaper brands rather than quitting.

## The scale of the harm

Tobacco kills roughly half of its long-term users. It is a cause or major contributor to:

| System | Disease |
|---|---|
| Respiratory | COPD, lung cancer, worse tuberculosis outcomes |
| Cardiovascular | coronary disease, stroke, peripheral arterial disease |
| Cancer | lung, larynx, oral, oesophagus, bladder, pancreas, cervix |
| Reproductive | low birth weight, preterm birth, stillbirth |
| Child | sudden infant death, otitis media, asthma from second-hand smoke |

In Pakistan smokeless tobacco (naswar, gutka, paan with areca nut) adds oral cancer and submucous fibrosis to this list, and these products are often outside the tax net, which is a major gap in control.', '{"0": "Graphic pictorial warnings work: they raise awareness, reduce pack appeal and prompt quit attempts, and they cost the government almost nothing. But their measured effect on consumption is smaller than that of price.\n\n**Would be correct if** the question asked which measure is cheapest for a government to implement, where mandated pack warnings paid for by the industry are unbeatable.", "1": "Smoke-free legislation is highly effective at protecting non-smokers from second-hand smoke, and it does prompt some smokers to quit by denormalising smoking. Its primary purpose, though, is protection of others rather than reduction of total consumption.\n\n**Would be correct if** the question asked which measure best protects non-smokers, including children and hospitality workers.", "3": "Cessation support roughly doubles quit rates in those who use it, and it is the right offer to an individual smoker. But it reaches only those who present, it costs money per person, and it does nothing to stop adolescents starting.\n\n**Would be correct if** the question were about the management of an individual motivated smoker in clinic.", "4": "Mass media campaigns do reduce initiation and prompt quitting, and they are part of the W in MPOWER, but they require sustained funding and their effect decays when the campaign stops, unlike a tax, which continues to work every day.\n\n**Would be correct if** the question asked which measure shifts social norms and complements the others."}'),
  ('CMD-0059', 'Community Medicine', 'Non-communicable diseases', 'Cancer screening', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Cervical cancer is a leading cause of cancer death in Pakistani women, yet organised screening coverage is very low. Which screening approach is most appropriate for a low-resource district, and what makes it so?', '["HPV DNA testing, or where unavailable a single-visit visual inspection with acetic acid and immediate treatment, because both avoid the cytology infrastructure and loss to follow-up that defeat Pap-based programmes", "Annual Pap smear for all women from age 18, because annual cytology has the highest sensitivity", "Serum tumour marker screening with CA-125, because it needs only a blood sample", "Opportunistic pelvic examination at any health contact, because it is free and requires no equipment", "Screening with colposcopy for all women over 30, because it visualises the transformation zone directly"]', 0, 0, '## Why cytology fails in low-resource settings

| Requirement of a Pap programme | Why it fails |
|---|---|
| Trained cytotechnologists and laboratories | scarce, concentrated in cities |
| Quality assurance | hard to maintain |
| Return visit for results | large loss to follow-up |
| Further visit for colposcopy and treatment | further loss |
| Repeated rounds every 3 years | needs a call-recall register |

Every extra visit loses women. The single-visit, or "screen and treat", approach solves this.

```flow
Woman attends once
-> HPV test (or VIA if HPV unavailable)
-> positive: ablative treatment (thermal ablation or cryotherapy) THE SAME DAY
-> no return visit needed
```

| Method | Sensitivity for CIN2+ | Needs a lab? | Objective? |
|---|---|---|---|
| HPV DNA | highest, about 90-95% | yes, but automated and robust | yes |
| Cytology (Pap) | 50-70% per test | yes, skilled | no, observer dependent |
| VIA | 60-80% | **no** | no, observer dependent |

WHO now recommends **HPV DNA testing as the primary screen**, starting at 30, every 5 to 10 years, with VIA as the fallback where HPV testing is not yet available. Self-collected vaginal samples for HPV testing further raise uptake, because they remove the barrier of pelvic examination.

> Key point: a less sensitive test used once in a woman''s life prevents more cancer than a highly sensitive test she never receives. Coverage dominates test performance in programme effectiveness, which is the central lesson of cervical screening in low-resource settings.

## The elimination strategy: 90-70-90 by 2030

| Target |
|---|
| 90% of girls fully vaccinated against HPV by age 15 |
| 70% of women screened with a high-performance test at 35 and again at 45 |
| 90% of women with disease receiving treatment |

Primary prevention by HPV vaccination is what will eventually make screening largely unnecessary, since HPV 16 and 18 cause about 70% of cervical cancers.

## Why CA-125 belongs nowhere here

CA-125 is a marker used in ovarian cancer follow-up, not cervical screening, and screening for ovarian cancer with it has repeatedly failed to reduce mortality while generating false positives and unnecessary surgery.', '{"1": "Annual cytology from 18 over-screens young women, in whom HPV infection and low-grade change are common and usually regress, leading to overtreatment of lesions that would never progress, and to cervical incompetence after excessive excision. It also multiplies the laboratory burden many times over.\n\n**Would be correct if** nothing: even well-resourced countries have moved to starting at 25 to 30 and screening every 3 to 5 years.", "2": "CA-125 is not a cervical cancer marker. Screening for ovarian cancer with CA-125 and ultrasound has been tested in large trials and does not reduce mortality.\n\n**Would be correct if** the question concerned monitoring response in a woman already diagnosed with epithelial ovarian cancer.", "3": "Pelvic examination has very poor sensitivity for pre-invasive cervical disease, which is by definition not palpable or grossly visible. It detects advanced cancer, by which time cure rates are low, so it is not screening at all.\n\n**Would be correct if** the aim were to detect symptomatic advanced disease, which is diagnosis, not screening.", "4": "Colposcopy is the diagnostic test applied to women who screen positive. Using it as a primary screen for a whole population is impossible: it requires a colposcope, a trained clinician and considerable time per woman.\n\n**Would be correct if** the woman had a positive HPV test or abnormal cytology, where colposcopy with directed biopsy is the correct next step."}'),
  ('CMD-0060', 'Community Medicine', 'Non-communicable diseases', 'Injury prevention', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Motorcycle riders account for a large share of road traffic deaths in Pakistani cities. Which intervention has the strongest evidence of reducing deaths among riders, and by roughly what magnitude?', '["Mandatory third-party insurance, which reduces deaths by about 50%", "Annual driver education campaigns, which halve collision rates", "Enforced universal helmet wearing, which reduces the risk of death by about 40% and of head injury by about 70%", "Fitting louder horns, which reduces collisions by warning other road users", "Raising the minimum riding age to 21, which eliminates most rider deaths"]', 2, 2, '## Why helmets

Head injury is the mechanism of death in the majority of motorcycle fatalities. A standard helmet absorbs and distributes impact energy, and the evidence from multiple settings is consistent:

| Outcome | Reduction with helmet use |
|---|---|
| Death | about 40% |
| Head injury | about 70% |

```flow
Crash occurs
-> head strikes road or vehicle
-> helmet absorbs and spreads impact energy
-> skull fracture and diffuse axonal injury reduced
-> survival
```

The qualification is **enforced** and **universal**. A law covering only the rider leaves the pillion passenger unprotected, which in Pakistan often means a woman or a child. Helmets must also be standard-certified and correctly fastened; an unfastened helmet leaves the head at impact.

> Key point: helmets are secondary injury prevention. They do not prevent the crash; they reduce the harm when a crash happens. Both halves of the Haddon matrix are needed.

## The Haddon matrix applied to motorcycle injury

| | Human | Vehicle | Environment |
|---|---|---|---|
| Pre-crash | licensing, no alcohol, training, speed choice | brakes, lights, tyres | road design, lane separation, lighting, speed limits |
| Crash | helmet use, protective clothing | crash-protective design | forgiving roadside, barriers |
| Post-crash | first aid knowledge | fuel system integrity | ambulance response, trauma centre, rehabilitation |

The matrix is useful precisely because it stops planners fixating on driver behaviour, which is the hardest thing to change and the least reliable to sustain.

## WHO''s priority road safety risk factors

| Factor |
|---|
| Speed |
| Drink driving |
| Non-use of helmets |
| Non-use of seat belts |
| Non-use of child restraints |

Speed management is the measure with the broadest effect across all road users, because kinetic energy rises with the square of speed, but among motorcyclists specifically the helmet is the intervention with the clearest, largest and best-documented effect.', '{"0": "Third-party insurance distributes the financial consequences of a crash and is socially valuable, but it does not change crash risk or injury severity, and it may marginally reduce caution.\n\n**Would be correct if** the question asked how the economic burden on victims'' families can be reduced.", "1": "Education and awareness campaigns alone have a disappointing record in injury prevention. Knowledge changes more readily than behaviour, and effects decay quickly without enforcement or engineering change.\n\n**Would be correct if** the campaign were paired with visible enforcement, where the combination does change behaviour, as with seat belt campaigns backed by penalties.", "3": "There is no evidence that louder horns reduce collisions, and noise is itself a health hazard, with effects on sleep, hearing and cardiovascular risk. Conspicuity is better improved by daytime running lights and reflective clothing.\n\n**Would be correct if** nothing: this is not a recognised intervention.", "4": "Young riders do have higher crash rates, and graduated licensing has some benefit, but raising the age to 21 would not eliminate most deaths, since motorcycles are the main family transport across all adult ages, and it would be unenforceable and economically punitive.\n\n**Would be correct if** the question concerned graduated driver licensing for novice car drivers, where staged restrictions do reduce crashes."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Community Medicine', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'CMD-0041' AND 'CMD-0060';

INSERT INTO question_counters (prefix, n) VALUES ('CMD', 60) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 60);
