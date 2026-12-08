-- PGET Paper I and FCPS Part 1: Community Medicine, Epidemiology, 20 questions (CMD-0001 to CMD-0020).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0001', 'Community Medicine', 'Epidemiology', 'Study design', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Investigators identify 200 patients with lung cancer and 200 matched controls without it, then ask both groups about past smoking. Which study design is this, and which measure of association can it yield?', '["Cohort study; relative risk", "Case-control study; odds ratio", "Randomised controlled trial; absolute risk reduction", "Cross-sectional study; prevalence ratio", "Ecological study; correlation coefficient"]', 1, 1, 'Selecting people **by outcome** (cases with disease, controls without) and looking **backwards** at exposure defines a **case-control study**. It gives an **odds ratio**; incidence and relative risk cannot be calculated because the sampling fraction of the population is unknown.

## Observational designs
| Design | Selected by | Direction | Measure | Strength |
|---|---|---|---|---|
| **Case-control** | **Outcome** | Retrospective | **Odds ratio** | **Rare diseases**, quick, cheap |
| **Cohort** | **Exposure** | Prospective (or retrospective) | **Relative risk**, incidence | Temporality, multiple outcomes, rare exposures |
| **Cross-sectional** | Neither | One point in time | **Prevalence**, prevalence ratio | Quick; no temporality |
| **Ecological** | Populations | Group level | Correlation | Hypothesis generating; **ecological fallacy** |

## Biases to remember
| Design | Typical bias |
|---|---|
| Case-control | **Recall bias**, selection of controls |
| Cohort | **Loss to follow-up** (attrition) |
| Cross-sectional | Reverse causality, survivor effects |

When disease is **rare**, the odds ratio approximates the relative risk.

> Selected by disease and asked about the past = case-control, giving an odds ratio.', '{"0": "A cohort study selects by exposure and follows people forward for outcomes.\n\n**Would be correct if** smokers and non-smokers had been **followed over time** to see who developed cancer.", "2": "A trial allocates the exposure, which would be unethical here.\n\n**Would be correct if** the study **randomised** an intervention such as a smoking cessation programme.", "3": "A cross-sectional study measures exposure and outcome at the same time in a population sample.\n\n**Would be correct if** a **population survey** measured current smoking and current disease together.", "4": "An ecological study compares populations rather than individuals.\n\n**Would be correct if** **national cigarette sales** were compared with national cancer rates."}'),
  ('CMD-0002', 'Community Medicine', 'Epidemiology', 'Measures of disease', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In a town of 50,000 people, 400 currently have tuberculosis and 100 new cases arose during the past year. Which statement is correct?', '["Prevalence is 400 per 50,000 and annual incidence is 100 per 50,000 population at risk", "Both prevalence and incidence are 400 per 50,000", "Incidence is 400 per 50,000 and prevalence is 100 per 50,000", "Prevalence equals incidence multiplied by population size", "Prevalence cannot be calculated from these data"]', 0, 0, '**Prevalence** counts **existing** cases at a point or period: **400 per 50,000 (0.8%)**. **Incidence** counts **new** cases arising over a period in the population at risk: **100 per 50,000 per year (2 per 1,000 per year)**.

## Relationship
**Prevalence ≈ incidence × average duration of disease**

| Change | Effect on prevalence |
|---|---|
| Better treatment that **cures** | Falls (shorter duration) |
| Treatment that **prolongs life without cure** | **Rises** |
| Effective **prevention** (lower incidence) | Falls |
| Faster death from the disease | Falls |

## Related measures
| Measure | Definition |
|---|---|
| **Incidence rate** | New cases per person-time at risk |
| **Cumulative incidence (risk)** | New cases / population at risk over a period |
| **Attack rate** | Incidence during an outbreak |
| **Case fatality rate** | Deaths / cases (severity) |
| **Mortality rate** | Deaths / population |
| **Secondary attack rate** | Cases among contacts of a primary case |

Incidence is used to study **causation and risk**; prevalence measures **burden** for planning services.

> Prevalence is existing cases; incidence is new cases per person-time.', '{"1": "That conflates existing with new cases; only 100 were new.\n\n**Would be correct if** the question asked for **prevalence alone**.", "2": "The two figures are the wrong way round.\n\n**Would be correct if** 400 cases had been **newly diagnosed** this year and only 100 existing cases remained, which the data do not show.", "3": "Prevalence is a proportion, not a product with population size; prevalence relates to incidence multiplied by **duration**.\n\n**Would be correct if** the statement said prevalence ≈ incidence × **duration**.", "4": "Prevalence is readily calculated from existing cases and population.\n\n**Would be correct if** the **population denominator** were unknown."}'),
  ('CMD-0003', 'Community Medicine', 'Epidemiology', 'Screening tests', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A test for a disease with 1% prevalence has sensitivity 90% and specificity 90%. If 10,000 people are screened, what is the approximate positive predictive value?', '["About 90%", "About 50%", "About 8%", "About 99%", "About 1%"]', 2, 2, 'Build a 2 × 2 table for 10,000 people with **100 diseased** and **9,900 healthy**:

| | Disease + | Disease − | Total |
|---|---|---|---|
| **Test +** | 90 (true positive) | **990** (false positive) | 1,080 |
| **Test −** | 10 | 8,910 | 8,920 |
| Total | 100 | 9,900 | 10,000 |

**PPV = 90 / 1,080 ≈ 8.3%**, so more than nine in ten positives are **false positives**. **NPV = 8,910 / 8,920 ≈ 99.9%**.

## Key properties
| Measure | Formula | Depends on prevalence? |
|---|---|---|
| **Sensitivity** | TP / (TP + FN) | **No** |
| **Specificity** | TN / (TN + FP) | **No** |
| **PPV** | TP / (TP + FP) | **Yes**, rises with prevalence |
| **NPV** | TN / (TN + FN) | **Yes**, falls with prevalence |
| Likelihood ratio + | sensitivity / (1 − specificity) | No |

This is why screening a **low-prevalence** population generates many false positives, with consequent anxiety, cost and harm from further investigation, and why tests perform better in **higher-risk** groups.

> At low prevalence, even a good test has a low positive predictive value.', '{"0": "90% is the sensitivity and specificity, not the predictive value.\n\n**Would be correct if** the question asked what proportion of **diseased people test positive**.", "1": "50% would require far higher prevalence or specificity.\n\n**Would be correct if** prevalence were about **10%** with these test characteristics.", "3": "About 99% is the **negative** predictive value here.\n\n**Would be correct if** the question asked the chance that a person with a **negative** test is truly disease-free.", "4": "1% is the prevalence, the probability of disease **before** testing.\n\n**Would be correct if** the question asked for the **pre-test probability**."}'),
  ('CMD-0004', 'Community Medicine', 'Epidemiology', 'Screening programmes', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A health department proposes to screen all adults for a rare, slowly progressive condition for which no effective treatment exists. Which criterion for a screening programme is clearly not met?', '["The test must be inexpensive", "The disease must be rare", "Screening must be offered to everyone", "The test must have 100% sensitivity", "There must be an accepted and effective treatment for the condition detected"]', 0, 4, 'The **Wilson and Jungner criteria** (WHO) set out what a worthwhile screening programme requires:

| Criterion | Detail |
|---|---|
| **Important health problem** | Significant burden |
| **Recognisable latent or early stage** | A window to detect |
| **Natural history understood** | Progression known |
| **Accepted effective treatment** | **Early treatment improves outcome** |
| **Suitable test** | Simple, safe, valid, acceptable |
| **Acceptable to the population** | Uptake achievable |
| **Agreed policy on whom to treat** | Clear thresholds and pathways |
| **Facilities available** | Diagnosis and treatment capacity |
| **Cost-effective** | Balanced against other health spending |
| **Continuing process** | Not a one-off project, with quality assurance |

Without effective treatment, screening only brings forward the diagnosis, causing **anxiety**, **labelling**, cost and the appearance of better survival through **lead-time bias**, without benefit.

## Levels of prevention
| Level | Example |
|---|---|
| **Primordial** | Preventing risk factors arising (urban design, tobacco policy) |
| **Primary** | Immunisation, safe water, health education |
| **Secondary** | **Screening**, early detection and treatment |
| **Tertiary** | Limiting disability, rehabilitation |

> No effective treatment means screening cannot benefit the person screened.', '{"0": "Cost matters but is not the decisive failure here.\n\n**Would be correct if** an effective treatment existed and the obstacle were **affordability**.", "1": "Rarity is a disadvantage for screening, not a requirement; it lowers predictive value.\n\n**Would be correct if** the question asked why PPV would be **low** in this programme.", "2": "Screening is often targeted at defined risk groups rather than everyone.\n\n**Would be correct if** the question concerned **selective** versus mass screening.", "3": "No test has perfect sensitivity; tests are judged on adequate validity and acceptability.\n\n**Would be correct if** the question asked about an unrealistic requirement."}'),
  ('CMD-0005', 'Community Medicine', 'Epidemiology', 'Causation and bias', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A study finds that coffee drinkers have more lung cancer than non-drinkers. Coffee drinkers are also far more likely to smoke. Which problem does this illustrate, and how is it best handled in analysis?', '["Selection bias; use a larger sample", "Recall bias; use a questionnaire", "Random error; repeat the study", "Effect modification; report subgroups only", "Confounding; adjust by stratification or multivariable analysis, or match on smoking"]', 0, 4, '**Smoking** is associated with **coffee drinking** and independently causes lung cancer, so it distorts the apparent coffee-cancer association: this is **confounding**.

## Requirements for a confounder
1. Associated with the **exposure**
2. An **independent risk factor** for the outcome
3. **Not** an intermediate step in the causal pathway

## Dealing with confounding
| Stage | Method |
|---|---|
| **Design** | **Randomisation** (handles unknown confounders), **matching**, restriction |
| **Analysis** | **Stratification** (Mantel-Haenszel), **multivariable regression**, standardisation, propensity scores |

## Distinguish effect modification
**Effect modification (interaction)** means the true effect genuinely **differs** between groups (for example a drug working better in one age group). It is reported, not adjusted away.

## Bradford Hill considerations for causation
**Temporality** (essential), **strength**, **dose-response**, **consistency**, **specificity**, **biological plausibility**, **coherence**, **experimental evidence**, **analogy**, and reversibility on removing the exposure.

> Confounding is handled by design (randomisation, matching) or analysis (stratification, regression).', '{"0": "A larger sample reduces random error but does not remove confounding; it makes the biased estimate more precise.\n\n**Would be correct if** the problem were **imprecision** with wide confidence intervals.", "1": "Recall bias concerns inaccurate reporting of past exposure, not a third causal factor.\n\n**Would be correct if** cases **remembered coffee intake differently** from controls.", "2": "A consistent association from a third factor is not random error.\n\n**Would be correct if** the finding were **unstable and non-significant** in a small sample.", "3": "Effect modification means the effect differs across strata, which is a finding to report rather than a distortion to remove.\n\n**Would be correct if** coffee **genuinely raised risk only in smokers**, with no risk in non-smokers."}'),
  ('CMD-0006', 'Community Medicine', 'Biostatistics', 'Hypothesis testing', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A trial reports that a new drug lowered mean systolic blood pressure by 2 mmHg compared with placebo, with p = 0.01 in 20,000 patients. How should this be interpreted?', '["The difference is statistically significant but probably not clinically important", "The drug is clinically superior and should replace existing treatment", "The result is due to chance", "The study was underpowered", "A p value of 0.01 means there is a 1% chance the drug does not work"]', 0, 0, 'A very large sample can make a **clinically trivial** difference statistically significant. **Statistical significance** answers "is this difference likely to be real?"; **clinical significance** asks "is it large enough to matter to patients?"

## Interpreting a p value
A p value is the probability of observing a result **at least as extreme** as this **if the null hypothesis were true**. It is **not** the probability that the hypothesis is false, nor the size or importance of the effect.

| Concept | Meaning |
|---|---|
| **Type I error (α)** | Rejecting a true null hypothesis (false positive), conventionally 0.05 |
| **Type II error (β)** | Failing to reject a false null hypothesis (false negative) |
| **Power (1 − β)** | Chance of detecting a real effect; rises with sample size and effect size |
| **Confidence interval** | Range of plausible values; shows **precision and effect size**, more informative than p alone |
| **Minimal clinically important difference** | The smallest change patients value |

With 20,000 patients, even a 2 mmHg difference is detectable. Judge importance by the **effect size and its confidence interval**, alongside harms and cost, not by the p value.

> Large studies can make trivial effects significant: look at effect size, not just p.', '{"1": "Superiority requires a clinically meaningful benefit, weighed against harms and cost.\n\n**Would be correct if** the reduction were **large enough to change outcomes**, such as 10 to 15 mmHg.", "2": "A p value of 0.01 makes chance an unlikely explanation.\n\n**Would be correct if** p were **large**, for example 0.6.", "3": "A study of 20,000 patients detecting a 2 mmHg difference is clearly well powered.\n\n**Would be correct if** a **small** trial found no difference with wide confidence intervals.", "4": "That is a common misinterpretation: the p value is conditional on the null hypothesis being true.\n\n**Would be correct if** the question asked which statement **misinterprets** a p value."}'),
  ('CMD-0007', 'Community Medicine', 'Biostatistics', 'Descriptive statistics', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Monthly household income in a district is strongly right-skewed by a few very wealthy households. Which measures best describe the centre and spread?', '["Mean and standard deviation", "Median and interquartile range", "Mode and range", "Mean and standard error", "Geometric mean and variance"]', 1, 1, 'For **skewed** data, the **mean** is pulled towards the long tail, so the **median** better represents the typical value, and the **interquartile range** describes spread without being distorted by outliers.

## Choosing descriptive measures
| Distribution | Centre | Spread |
|---|---|---|
| **Normal (symmetrical)** | **Mean** | **Standard deviation** |
| **Skewed or with outliers** | **Median** | **Interquartile range** |
| Nominal categories | **Mode** | Proportions |

## Normal distribution properties
Mean = median = mode; about **68%** of values within 1 SD, **95%** within 1.96 SD, **99.7%** within 3 SD.

## Standard deviation versus standard error
| Measure | Describes |
|---|---|
| **Standard deviation** | **Variability of individuals** in the sample |
| **Standard error of the mean** | **Precision of the estimated mean** (SD / √n); shrinks as n rises, and underlies the confidence interval |

In a **right (positive) skew**, mean > median > mode; in a left skew the order reverses. Log transformation can normalise right-skewed data such as income or antibody titres, where a **geometric mean** is then useful.

> Skewed data: use the median and interquartile range.', '{"0": "The mean and standard deviation are distorted by the skew and outliers.\n\n**Would be correct if** the distribution were **approximately normal**.", "2": "The mode may not be representative, and the range depends entirely on the two extreme values.\n\n**Would be correct if** the data were **categorical**, where the mode is the natural summary.", "3": "The standard error describes precision of the mean, not the spread of individual incomes.\n\n**Would be correct if** the question asked how **precisely the mean** had been estimated.", "4": "The geometric mean is useful after log transformation, but variance remains outlier-sensitive and is not a preferred descriptive pairing here.\n\n**Would be correct if** the data were **log-normal** and analysis was being done on the log scale."}'),
  ('CMD-0008', 'Community Medicine', 'Biostatistics', 'Statistical tests', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Researchers compare mean haemoglobin between two independent groups of 60 patients each, with approximately normally distributed data. Which test is appropriate?', '["Paired t test", "Independent samples t test", "Chi-squared test", "Analysis of variance for repeated measures", "Mann-Whitney U test as the only valid option"]', 1, 1, 'Two **independent groups**, a **continuous**, approximately **normally distributed** outcome: the **independent samples (unpaired) t test** is appropriate.

## Choosing a test
| Comparison | Parametric | Non-parametric |
|---|---|---|
| **Two independent groups**, continuous | **Unpaired t test** | **Mann-Whitney U** |
| **Two paired measurements** | **Paired t test** | **Wilcoxon signed rank** |
| **More than two groups** | **ANOVA** | Kruskal-Wallis |
| **Two categorical variables** | **Chi-squared** (Fisher exact for small expected counts) | |
| **Correlation of two continuous variables** | **Pearson r** | **Spearman rho** |
| Prediction | Linear or logistic **regression** | |
| Time to event | **Kaplan-Meier** with **log-rank**; Cox regression | |

Non-parametric tests are used when data are **skewed, ordinal** or the sample is small; they are valid but less powerful when parametric assumptions hold.

**Paired** designs (before and after in the same person, matched pairs) must use paired tests, which are more powerful because each person acts as their own control.

> Two independent groups with normal continuous data: unpaired t test.', '{"0": "A paired test applies when the two measurements come from the same or matched individuals.\n\n**Would be correct if** haemoglobin were measured **before and after** treatment in the same patients.", "2": "Chi-squared compares categorical proportions, not means.\n\n**Would be correct if** the outcome were **anaemic or not anaemic** in each group.", "3": "Repeated-measures ANOVA applies to several measurements over time in the same subjects.\n\n**Would be correct if** haemoglobin were measured at **baseline, 1 month and 3 months** in one cohort.", "4": "Mann-Whitney is the non-parametric alternative, valid but unnecessary when the data are normally distributed.\n\n**Would be correct if** the data were **markedly skewed** or ordinal."}'),
  ('CMD-0009', 'Community Medicine', 'Biostatistics', 'Interpreting results', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A trial reports a relative risk of death of 0.85 with a 95% confidence interval of 0.70 to 1.03. How should this be interpreted?', '["A possible 15% relative reduction, but the interval includes 1, so the result is not statistically significant", "A definite 15% reduction in mortality", "The treatment definitely increases mortality", "The result is statistically significant at the 5% level", "Confidence intervals cannot be used to judge significance"]', 0, 0, 'The **point estimate** (RR 0.85) suggests a 15% relative reduction, but the **95% confidence interval crosses 1.0**, the value of no effect, so the result is **not statistically significant** at the 5% level. The data are compatible with anything from a **30% reduction** to a **3% increase** in mortality.

## Reading confidence intervals
| Measure | No-effect value | Significant if |
|---|---|---|
| **Relative risk, odds ratio, hazard ratio** | **1** | Interval excludes 1 |
| **Risk difference, mean difference** | **0** | Interval excludes 0 |

A **narrow** interval indicates a precise estimate; a **wide** one indicates imprecision, usually from a small sample or few events.

## Why intervals are preferred to p values
They show the **size** and **precision** of the effect and the range of values compatible with the data, rather than a single dichotomous verdict. A non-significant result is **not** proof of no effect ("absence of evidence is not evidence of absence"), particularly in a small or underpowered study.

**Equivalence and non-inferiority** trials are judged against a pre-specified margin rather than against the no-effect value.

> An interval crossing 1 means the result is compatible with no effect.', '{"1": "The interval includes the possibility of no benefit and of slight harm, so certainty is unjustified.\n\n**Would be correct if** the interval were **entirely below 1**, for example 0.70 to 0.92.", "2": "Harm is only at the extreme upper end of the interval and the point estimate favours benefit.\n\n**Would be correct if** the interval lay **entirely above 1**.", "3": "An interval that crosses 1 corresponds to p > 0.05.\n\n**Would be correct if** the interval **excluded 1**.", "4": "Confidence intervals both convey significance and add information about effect size and precision.\n\n**Would be correct if** the question asked which statement about intervals is **false**."}'),
  ('CMD-0010', 'Community Medicine', 'Biostatistics', 'Measures of effect', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In a trial, 20% of the control group and 15% of the treated group had a stroke over 5 years. What is the number needed to treat to prevent one stroke?', '["5", "20", "15", "35", "100"]', 1, 1, '**Absolute risk reduction (ARR)** = 20% − 15% = **5% = 0.05**.
**Number needed to treat (NNT)** = 1 / ARR = **1 / 0.05 = 20**.

So **20 patients must be treated for 5 years to prevent one stroke**, and the NNT applies to that **same time period**.

## Related measures
| Measure | Calculation here | Value |
|---|---|---|
| Control event rate | | 20% |
| Treated event rate | | 15% |
| **Absolute risk reduction** | 20 − 15 | **5%** |
| **Relative risk** | 15 / 20 | **0.75** |
| **Relative risk reduction** | (20 − 15) / 20 | **25%** |
| **NNT** | 1 / 0.05 | **20** |
| **NNH** | 1 / absolute risk increase of harm | For adverse effects |

A **lower NNT** means a more effective treatment. NNT depends on the **baseline risk**: the same relative effect gives a much larger NNT in low-risk patients, which is why treatment is targeted at those at higher absolute risk.

Always state the **time frame** and compare NNT with the **number needed to harm**.

> NNT = 1 / absolute risk reduction = 1 / 0.05 = 20.', '{"0": "5 is the absolute risk reduction expressed as a percentage, not the NNT.\n\n**Would be correct if** the question asked for the **absolute risk reduction** in percentage points.", "2": "15% is the event rate in the treated group.\n\n**Would be correct if** the question asked the **treated group''s risk**.", "3": "35 would come from adding the two event rates, which has no meaning here.\n\n**Would be correct if** the question asked the **sum** of the rates, which is not a useful measure.", "4": "100 would correspond to an absolute risk reduction of 1%.\n\n**Would be correct if** the rates were **20% and 19%**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0011', 'Community Medicine', 'Communicable diseases', 'Immunisation', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 6-week-old infant attends for routine immunisation in Pakistan. Apart from BCG and the birth dose of hepatitis B and OPV given earlier, which vaccines are given at this visit under the Expanded Programme on Immunisation?', '["Pentavalent (DTP, hepatitis B, Hib), oral polio, pneumococcal conjugate and rotavirus vaccines", "Measles and rubella vaccine only", "Typhoid conjugate vaccine only", "BCG repeated", "Tetanus toxoid alone"]', 0, 0, 'Pakistan''s **EPI** schedule gives, at **6, 10 and 14 weeks**, the **pentavalent** vaccine (**DTP + hepatitis B + Hib**), **OPV**, and **pneumococcal conjugate (PCV)**, with **rotavirus** at 6 and 10 weeks and **IPV** given with one of these visits.

## Outline of the EPI schedule
| Age | Vaccines |
|---|---|
| **Birth** | **BCG**, **OPV-0**, **hepatitis B birth dose** |
| **6 weeks** | Pentavalent-1, OPV-1, PCV-1, **rotavirus-1** |
| **10 weeks** | Pentavalent-2, OPV-2, PCV-2, rotavirus-2 |
| **14 weeks** | Pentavalent-3, OPV-3, PCV-3, **IPV** |
| **9 months** | **Measles-rubella 1**, **typhoid conjugate** |
| **15 months** | Measles-rubella 2 |
| Pregnancy | **Tetanus-diphtheria** doses to prevent neonatal tetanus |

## Principles
- **Cold chain**: 2 to 8 °C for most vaccines; **vaccine vial monitors** indicate heat exposure
- **Missed doses**: continue the schedule, do not restart
- **Minor illness** is not a contraindication; **live vaccines** are avoided in immunosuppression and pregnancy
- **Herd immunity** protects those who cannot be vaccinated, requiring high coverage (about 95% for measles)
- **AEFI** (adverse events following immunisation) must be reported and investigated

> At 6 weeks: pentavalent, OPV, PCV and rotavirus.', '{"1": "Measles-rubella is given at 9 and 15 months, when maternal antibody has waned.\n\n**Would be correct if** the child were **9 months** old.", "2": "Typhoid conjugate vaccine is given at 9 months in the routine schedule.\n\n**Would be correct if** the visit were the **9-month** visit.", "3": "BCG is a single birth dose and is not repeated routinely.\n\n**Would be correct if** the question asked about a **newborn** who had missed the birth dose.", "4": "Tetanus toxoid alone is given to pregnant women, not to infants, who receive it within pentavalent vaccine.\n\n**Would be correct if** the patient were a **pregnant woman** attending antenatal care."}'),
  ('CMD-0012', 'Community Medicine', 'Communicable diseases', 'Outbreak investigation', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Thirty guests develop vomiting and diarrhoea 4 hours after a wedding meal. What is the first step in investigating this outbreak?', '["Close the catering business immediately", "Send all guests for stool culture before anything else", "Calculate a chi-squared test for each food item", "Confirm the diagnosis and the existence of an outbreak, then define a case and count cases by time, place and person", "Announce the likely organism to the press"]', 3, 3, 'Outbreak investigation follows a standard sequence. The first steps are to **confirm the diagnosis and that an outbreak exists** (cases above the expected level), then **define a case** and **describe** the outbreak by **time, place and person**.

## Steps in outbreak investigation
1. **Prepare** for field work
2. **Confirm the diagnosis** and verify the outbreak
3. **Define a case** (clinical and time, place, person criteria)
4. **Find and count cases**; construct an **epidemic curve**
5. **Describe** by time, place and person; form a hypothesis
6. **Test the hypothesis**: analytical study (usually **retrospective cohort** at a defined event such as a wedding, or **case-control**), calculating **food-specific attack rates**
7. **Refine** the hypothesis and conduct additional studies, including environmental and laboratory investigation
8. **Implement control and prevention measures** (which may begin at any point)
9. **Communicate** findings

## Interpreting the incubation period
| Interval | Suggests |
|---|---|
| **1 to 6 hours** | **Preformed toxin**: **Staphylococcus aureus**, **Bacillus cereus** (emetic) |
| 8 to 16 hours | **Clostridium perfringens**, B. cereus (diarrhoeal) |
| 12 to 72 hours | Salmonella, Shigella, norovirus, Vibrio |
| Days to weeks | Hepatitis A, typhoid, listeriosis |

A 4-hour onset with vomiting points strongly to a **preformed toxin**, typically from food left unrefrigerated.

> First confirm the outbreak and define a case, then describe by time, place and person.', '{"0": "Control measures matter, but closure should follow at least initial confirmation and is a decision for the appropriate authority.\n\n**Would be correct if** an **ongoing immediate hazard** were identified, where control measures are taken without waiting for the full study.", "1": "Specimens are valuable but are collected as part of a structured investigation, not as a first undirected step in everyone.\n\n**Would be correct if** the question asked how to **confirm the organism** once cases are defined.", "2": "Analytical calculations come after case definition and data collection.\n\n**Would be correct if** the question asked how to **test the hypothesis** about a specific food.", "4": "Premature public announcements risk being wrong and causing panic.\n\n**Would be correct if** the question concerned **communication of confirmed findings**."}'),
  ('CMD-0013', 'Community Medicine', 'Communicable diseases', 'Tuberculosis control', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A national tuberculosis programme follows the DOTS strategy. Which element is most essential to prevent the emergence of drug-resistant tuberculosis?', '["Mass BCG vaccination of adults", "Chest X-ray screening of the whole population", "Isolation of all patients for 6 months", "Treating only smear-positive cases", "Standardised regimens with directly observed treatment and uninterrupted drug supply"]', 0, 4, 'Drug resistance arises largely from **interrupted, inadequate or incomplete treatment**. The core of control is **standardised short-course regimens**, **treatment support (directly observed or video-observed therapy)** and a **reliable, uninterrupted drug supply**, with recorded outcomes for every patient.

## The five elements of DOTS
1. **Political commitment** with sustained financing
2. **Case detection** by quality-assured bacteriology (**sputum microscopy, GeneXpert**)
3. **Standardised treatment** with supervision and patient support
4. **Effective drug supply and management** system
5. **Monitoring and evaluation** with outcome measurement (cohort analysis)

## Resistance definitions
| Term | Meaning |
|---|---|
| **MDR-TB** | Resistant to **isoniazid and rifampicin** |
| **Pre-XDR** | MDR plus resistance to a fluoroquinolone |
| **XDR-TB** | MDR plus fluoroquinolone and another group A drug (such as bedaquiline or linezolid) |

Pakistan has a high burden of both TB and MDR-TB. **GeneXpert MTB/RIF** detects the organism and **rifampicin resistance** rapidly, allowing early appropriate regimens.

**BCG** protects infants against **disseminated TB and TB meningitis** but does not reliably prevent adult pulmonary disease, and revaccination is not recommended. **Contact tracing** and **preventive therapy** for child contacts and people with HIV are important additional measures.

> Standardised regimens, treatment support and secure drug supply prevent resistance.', '{"0": "BCG in adults does not reliably prevent pulmonary TB and is not a control strategy.\n\n**Would be correct if** the question asked how to protect **infants** from miliary TB and TB meningitis.", "1": "Mass radiographic screening of whole populations is costly and inefficient; targeted screening of high-risk groups is used.\n\n**Would be correct if** the question concerned **active case finding** among prisoners, contacts or people with HIV.", "2": "Patients become non-infectious within weeks of effective treatment; prolonged isolation is unnecessary and harmful.\n\n**Would be correct if** the question concerned **infection control in hospital** for infectious or MDR cases.", "3": "All diagnosed cases need treatment, including smear-negative and extrapulmonary disease.\n\n**Would be correct if** the question asked which cases are **most infectious**, which are smear-positive pulmonary cases."}'),
  ('CMD-0014', 'Community Medicine', 'Communicable diseases', 'Hospital and emerging infection', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district wants to reduce antimicrobial resistance. Which combination of measures is most effective?', '["Rotating all antibiotics monthly across the hospital", "Giving broad-spectrum antibiotics early in every infection", "Antimicrobial stewardship with infection prevention, surveillance, restriction of over-the-counter sales and action on agricultural antibiotic use", "Relying on new antibiotic development alone", "Prescribing antibiotics for all respiratory infections to prevent complications"]', 2, 2, 'Resistance is driven by **antibiotic use in humans and animals** and spread by **poor infection control**, so control requires a **One Health**, multi-component approach.

## Core components
| Component | Examples |
|---|---|
| **Stewardship** | Guidelines, formulary restriction, **de-escalation** to narrow spectrum on culture results, correct duration, **IV to oral switch**, pre-authorisation and audit with feedback |
| **Infection prevention** | **Hand hygiene**, isolation and contact precautions, device care bundles, environmental cleaning |
| **Surveillance** | Local resistance patterns to guide empirical therapy; consumption monitoring |
| **Diagnostics** | Culture before antibiotics, rapid tests, **procalcitonin** in selected settings |
| **Regulation** | Ending **over-the-counter sales** and unregulated prescribing; quality control of medicines |
| **Agriculture** | Stopping antibiotics as **growth promoters**; veterinary stewardship |
| **Public education** | Antibiotics do not treat viral illness; complete prescribed courses as advised |
| **Vaccination** | Fewer infections means fewer antibiotics |

In Pakistan, unregulated **over-the-counter** antibiotic sales, self-medication and incomplete courses are major contributors, alongside **XDR typhoid** and MDR-TB.

> Resistance needs stewardship, infection control, surveillance, regulation and action in agriculture together.', '{"0": "Scheduled antibiotic cycling has not been shown to control resistance reliably.\n\n**Would be correct if** the question asked about a strategy with **weak evidence**.", "1": "Reflex broad-spectrum use drives resistance; empirical breadth should match severity and be narrowed promptly.\n\n**Would be correct if** the patient had **septic shock**, where broad early cover is appropriate and then de-escalated.", "3": "New drugs are needed but are quickly compromised without stewardship.\n\n**Would be correct if** the question concerned the role of **drug development** as one part of the response.", "4": "Most respiratory infections are viral; antibiotics do not prevent complications and add harm.\n\n**Would be correct if** there were **specific indications** such as confirmed streptococcal pharyngitis or pneumonia."}'),
  ('CMD-0015', 'Community Medicine', 'Communicable diseases', 'Disease surveillance', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A doctor diagnoses a case of suspected cholera in a city. What is the most important immediate public health action?', '["Wait for stool culture confirmation before notifying", "Treat the patient and take no further action", "Notify the health authority at once so that control measures and outbreak response can begin", "Advise the family to avoid talking about it", "Notify only if several cases appear"]', 2, 2, '**Immediate notification** of a suspected case of an epidemic-prone disease allows the health authority to investigate, confirm, trace the source, treat contacts, and prevent further cases. Waiting for culture confirmation loses critical days.

## Surveillance
| Type | Description |
|---|---|
| **Passive** | Routine reporting by clinicians and facilities |
| **Active** | Health workers seek cases out, as in **polio AFP surveillance** |
| **Sentinel** | Selected sites report in detail, for example influenza |
| **Syndromic** | Based on clinical syndromes for rapid signal detection |
| **Laboratory-based** | Confirmed isolates and resistance |

## Notifiable conditions (varies by jurisdiction)
Cholera, plague, yellow fever (the classic International Health Regulations trio), **polio and AFP**, **measles**, **diphtheria**, **neonatal tetanus**, **dengue**, **CCHF**, **rabies**, **tuberculosis**, HIV, viral haemorrhagic fevers, meningococcal disease, and any unusual cluster or event of international concern.

## Cholera control during an outbreak
**Rapid rehydration** (ORS, IV Ringer lactate) in treatment centres, **safe water and sanitation**, hygiene promotion, **oral cholera vaccine** campaigns, antibiotics for severe cases, and prompt reporting under the **International Health Regulations**.

> Notify suspected epidemic-prone disease immediately: do not wait for confirmation.', '{"0": "Waiting for confirmation delays control and allows further transmission.\n\n**Would be correct if** the question asked about **reporting a final laboratory-confirmed** case for records.", "1": "Treating the patient alone ignores the risk to the community.\n\n**Would be correct if** the illness were **non-communicable** and posed no public risk.", "3": "Concealment is unethical and dangerous; communication should be accurate and non-stigmatising.\n\n**Would be correct if** the question asked which approach **worsens** an outbreak.", "4": "A single case of cholera is a sentinel event requiring immediate response.\n\n**Would be correct if** the condition were a **common non-notifiable** illness where clusters alone matter."}'),
  ('CMD-0016', 'Community Medicine', 'Non-communicable diseases', 'Risk factors and prevention', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A provincial health department plans to reduce deaths from non-communicable disease. Which set of interventions addresses the largest share of the burden?', '["Building more tertiary cardiac surgery centres", "Mass screening for all cancers", "Distributing vitamin supplements to all adults", "Tobacco control, reduction of dietary salt, promotion of physical activity and healthy diet, and control of blood pressure and diabetes", "Annual full-body scans for everyone"]', 3, 3, 'Four diseases (**cardiovascular disease, cancer, chronic respiratory disease and diabetes**) cause most non-communicable disease deaths, and they share four modifiable behavioural risk factors: **tobacco use, unhealthy diet, physical inactivity and harmful alcohol use**, acting through **raised blood pressure, raised glucose, raised lipids and obesity**.

## WHO "best buys" (high impact, cost-effective)
| Area | Interventions |
|---|---|
| **Tobacco** | **Taxation**, smoke-free laws, advertising bans, **graphic warnings**, cessation support |
| **Diet** | **Salt reduction**, elimination of industrial **trans fats**, limits on sugar-sweetened drinks, food labelling |
| **Physical activity** | Public awareness, safe walking and cycling environments |
| **Alcohol** | Taxation, restricted availability and advertising |
| **Clinical** | **Hypertension and diabetes** detection and treatment, **cardiovascular risk-based** therapy with aspirin, statins and antihypertensives, cervical screening, hepatitis B vaccination |

**Population-wide (mass) strategies** shift the whole risk distribution and often achieve more total benefit than **high-risk** strategies, which target individuals: this is **Rose''s prevention paradox**, where a measure bringing large benefit to the population offers little to each individual.

> Address tobacco, diet, activity, blood pressure and glucose: the shared drivers.', '{"0": "Tertiary care treats established disease and cannot reduce the incoming burden.\n\n**Would be correct if** the question concerned improving **outcomes of established** coronary disease needing surgery.", "1": "Only a few cancers have effective screening programmes; mass screening for all cancers causes harm and cost.\n\n**Would be correct if** the plan were targeted screening such as **cervical** screening.", "2": "Universal supplementation does not address the main risk factors and is not evidence-based for most adults.\n\n**Would be correct if** a specific **deficiency** were prevalent, such as iron or iodine, where fortification programmes work.", "4": "Whole-body scanning generates incidental findings, anxiety and cost without proven benefit.\n\n**Would be correct if** the question asked which intervention causes **overdiagnosis**."}'),
  ('CMD-0017', 'Community Medicine', 'Non-communicable diseases', 'Tobacco', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which single policy measure has the strongest evidence for reducing tobacco consumption, especially among young people and those on low incomes?', '["Voluntary agreements with the tobacco industry", "Leaflets in clinics", "Allowing designated smoking rooms in restaurants", "Substantial increases in tobacco taxation and price", "Promoting filtered or ''light'' cigarettes"]', 3, 3, '**Price increases through taxation** are the most effective single tobacco control measure. Consumption is price-sensitive, especially among **young people** and **lower-income** smokers, who are more responsive to price. A 10% price rise typically reduces consumption by about 4 to 8% in low- and middle-income countries.

## MPOWER measures (WHO)
| Measure | Content |
|---|---|
| **M** | **Monitor** tobacco use and prevention policies |
| **P** | **Protect** from smoke: comprehensive smoke-free laws |
| **O** | **Offer** help to quit: brief advice, quitlines, nicotine replacement, bupropion, varenicline |
| **W** | **Warn** about dangers: **graphic pictorial warnings**, plain packaging, mass media |
| **E** | **Enforce** bans on advertising, promotion and sponsorship |
| **R** | **Raise** taxes on tobacco |

Pakistan is a party to the **WHO Framework Convention on Tobacco Control**. Local issues include cheap cigarettes, **smokeless tobacco** (naswar, gutka, paan with areca nut, linked to **oral cancer and submucous fibrosis**), **water-pipe (shisha)** use, and sales to minors.

**Voluntary industry agreements, designated smoking rooms and "light" cigarettes** are ineffective and have historically been promoted to delay effective regulation; partial smoking areas do not protect against second-hand smoke.

> Taxation and price increases are the strongest single tobacco control measure.', '{"0": "Voluntary industry agreements have consistently failed to reduce consumption.\n\n**Would be correct if** the question asked which approach the tobacco industry **prefers**.", "1": "Printed material alone has minimal effect compared with price and legislation.\n\n**Would be correct if** leaflets supported **brief advice and cessation services**, which do help individuals.", "2": "Designated smoking areas do not prevent exposure to second-hand smoke; only comprehensive smoke-free laws do.\n\n**Would be correct if** the question asked which measure **fails** to protect non-smokers.", "4": "''Light'' and filtered cigarettes do not reduce harm; smokers compensate by inhaling more deeply.\n\n**Would be correct if** the question asked about a **marketing myth**."}'),
  ('CMD-0018', 'Community Medicine', 'Non-communicable diseases', 'Diabetes and obesity', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A community programme screens adults for type 2 diabetes and finds many with impaired glucose tolerance. Which intervention most effectively prevents progression to diabetes in this group?', '["Starting insulin in everyone", "Annual blood tests alone with no intervention", "Structured lifestyle programme with weight loss, dietary change and at least 150 minutes of activity weekly", "Advising a sugar-free diet as the only measure", "Bariatric surgery for all participants"]', 2, 2, 'Large trials (including the Diabetes Prevention Program and the Finnish Diabetes Prevention Study) show that **intensive lifestyle intervention** reduces progression from **impaired glucose tolerance** to type 2 diabetes by about **58%**, more than metformin (about 31%). Targets are **5 to 7% weight loss**, a reduced-calorie diet lower in saturated fat and refined carbohydrate, and **at least 150 minutes per week** of moderate activity.

## Programme components
| Component | Detail |
|---|---|
| **Diet** | Realistic, culturally appropriate changes; portion size; less sugary drinks and fried food |
| **Activity** | Walking, graded increase, practical and safe options |
| **Weight** | Modest sustained loss is sufficient |
| **Behavioural support** | Goal setting, self-monitoring, group sessions, follow-up |
| **Medication** | **Metformin** considered in high-risk groups, including younger people with high BMI or previous gestational diabetes |

South Asian populations develop diabetes at **lower BMI** and younger ages, with more central adiposity, so BMI thresholds for action are lower (overweight from about 23 kg/m², obesity from about 27.5 kg/m²).

Screening alone, without an intervention pathway, does not improve outcomes.

> Impaired glucose tolerance: structured lifestyle change prevents most progression.', '{"0": "Insulin is not used for prevention and would cause hypoglycaemia and weight gain.\n\n**Would be correct if** a patient had **established type 1 diabetes** or severe uncontrolled type 2 diabetes.", "1": "Testing without intervention leaves risk unchanged and wastes resources.\n\n**Would be correct if** the question asked why screening needs an **effective pathway**.", "3": "Sugar restriction alone is insufficient; total energy, weight and activity matter.\n\n**Would be correct if** the question concerned **sugar-sweetened beverage** taxation as one population measure.", "4": "Surgery is reserved for severe obesity after assessment, not for whole populations.\n\n**Would be correct if** a participant had **severe obesity with comorbidity** unresponsive to other measures."}'),
  ('CMD-0019', 'Community Medicine', 'Non-communicable diseases', 'Injury prevention', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Road traffic injuries are a leading cause of death in young men in Pakistan. Which approach is most likely to reduce deaths substantially?', '["Public awareness campaigns alone", "Punishing injured drivers more severely", "Building more hospitals only", "Combined measures: helmet and seat-belt laws with enforcement, speed control, drink-driving limits, safer road design and improved trauma care", "Leaving road safety to individual responsibility"]', 3, 3, 'Injury prevention works best with a **systems approach** ("Safe System"), combining engineering, enforcement, education and emergency care, rather than relying on awareness alone.

## The Haddon matrix
Phases (pre-crash, crash, post-crash) against factors (host, vehicle, environment):

| Phase | Host | Vehicle | Environment |
|---|---|---|---|
| **Pre-crash** | Licensing, **no drink-driving**, fatigue | Brakes, lights, maintenance | **Speed limits**, road design, lighting, separation of pedestrians |
| **Crash** | **Helmets**, **seat belts**, child restraints | Crumple zones, airbags | Crash barriers, roadside hazards removed |
| **Post-crash** | First aid knowledge | Fire risk, extrication | **Emergency medical services**, trauma centres, rehabilitation |

## Proven measures
**Speed management** (the single most important factor in injury severity), **motorcycle helmets**, **seat belts and child restraints**, **drink-driving limits with random testing**, graduated licensing for young drivers, separating vulnerable road users, and a functioning **prehospital and trauma system**.

Education alone changes knowledge more than behaviour; **legislation with visible enforcement** is what changes behaviour. In Pakistan, motorcyclists, pedestrians and passengers in overloaded vehicles bear much of the burden.

> Reduce road deaths through combined engineering, enforcement, education and trauma care.', '{"0": "Awareness campaigns alone have limited effect on behaviour without enforcement and engineering.\n\n**Would be correct if** campaigns were used to **support new legislation**, where they do help.", "1": "Punitive approaches to the injured do not prevent crashes and deter help-seeking.\n\n**Would be correct if** the question concerned **enforcement of specific offences**, such as drink-driving, applied fairly and visibly.", "2": "Hospitals treat injuries after they occur; prevention and prehospital care matter more for mortality.\n\n**Would be correct if** the question concerned improving **post-crash survival**, which is one element of the system.", "4": "Individual responsibility alone ignores the environmental and vehicle factors that determine risk.\n\n**Would be correct if** the question asked which framing **underestimates** preventability."}'),
  ('CMD-0020', 'Community Medicine', 'Non-communicable diseases', 'Mental health and disability', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district has very few psychiatrists for a population of two million. Which strategy is most likely to improve access to mental health care?', '["Build one large psychiatric hospital", "Train only specialists and wait for numbers to grow", "Restrict treatment to severe psychosis", "Rely on traditional healers alone", "Integrate mental health into primary care, training and supervising general health workers to detect and treat common disorders"]', 0, 4, '**Integration of mental health into primary care**, with training, supervision and a referral pathway, is the recommended strategy where specialists are scarce. **Task sharing** allows trained non-specialist health workers to deliver effective interventions for **depression, anxiety, alcohol use and epilepsy**, with specialists providing supervision and managing complex cases.

## Key points
| Element | Detail |
|---|---|
| **Treatment gap** | A large majority of people with mental disorders in low-resource settings receive no treatment |
| **mhGAP** | WHO intervention guide for non-specialists |
| **Burden** | Depression is a leading cause of **years lived with disability**; mental disorders carry high mortality from suicide and physical comorbidity |
| **Community care** | Preferred over long-stay institutions, which are costly and associated with abuse and stigma |
| **Stigma** | A major barrier; addressed through education, contact-based interventions and involving people with lived experience |
| **Suicide prevention** | Means restriction (**pesticides**, medication pack sizes), responsible media reporting, crisis support, treating depression |
| Essential medicines | A short list (an antidepressant, an antipsychotic, an anticonvulsant, lithium) available at primary level |

Measuring burden uses **DALYs** (years of life lost plus years lived with disability), which reveals the weight of non-fatal conditions such as depression that mortality statistics miss.

> Integrate mental health into primary care with training, supervision and referral.', '{"0": "Large institutions concentrate resources on few patients and are associated with poor outcomes.\n\n**Would be correct if** the question concerned providing a **small acute inpatient unit** within a community-based system.", "1": "Waiting for specialist numbers leaves the treatment gap unaddressed for decades.\n\n**Would be correct if** the question concerned **long-term workforce planning**, which complements task sharing.", "2": "Common disorders cause most of the population burden and are treatable at primary level.\n\n**Would be correct if** resources were so limited that **triage** were needed, which still should not exclude depression.", "3": "Traditional healers are often the first contact and can be engaged and trained to refer, but cannot substitute for treatment.\n\n**Would be correct if** the question concerned **collaboration** with informal providers to improve referral."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Community Medicine', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'CMD-0001' AND 'CMD-0020';

INSERT INTO question_counters (prefix, n) VALUES ('CMD', 20) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 20);
